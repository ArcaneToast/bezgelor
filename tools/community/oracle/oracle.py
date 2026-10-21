#!/usr/bin/env python3
"""WildStar client oracle: run the retail client's own deserializer on bytes your server sends.

Part of the Bezgelor client-oracle tooling (see docs/community/oracle/README.md).

The WildStar client registers an "unpack" function for every server->client message. This script
loads WildStar64.exe (1.7.8.16042) into the Unicorn CPU emulator, builds the client's bit-reader
object around your payload, calls the message's unpack function exactly as the client's dispatcher
does, and reports what came back:

    msg 0x0100 ServerResurrectionState unpack=0x14008e6d0 HRESULT=0x00000000 consumed_bits=9 of 16
    struct(8 bytes): 0000000004000000
    verdict: accepted

  * HRESULT        - the unpack function's return value (0 = S_OK; negative = the client would log
                     "Malformed Packet: unPackFromStreamFn failure" and drop the message).
  * consumed_bits  - how far the client's reader advanced, of the bits you sent.
  * struct         - the C++ message struct the client filled in (raw little-endian bytes).
  * verdict        - the accept/reject rule below.

Accept rule: HRESULT == 0 AND consumed <= total AND total - consumed < 8.
  The emulated buffer is zero-padded past the payload (the reader's fast path needs 64 bits of
  headroom), so a packet that is too SHORT does not fail inside the client code: the reader simply
  reads zeros. "consumed > total" is how truncation shows up, so it must be rejected explicitly.
  "total - consumed >= 8" means a whole byte the client never looked at: the packet is too LONG.

Input: the payload is the message body only - the bits after the 16-bit message id, with no
frame header and no encryption wrapper.

Usage:
    oracle.py <WildStar64.exe> <msg_id_hex> <payload_hex> [--table message_table.csv]
    oracle.py <WildStar64.exe> --batch [--table message_table.csv] < lines
        each stdin line: "<msg_id_hex> <payload_hex>"; one JSON object per line on stdout
        (loads the PE once; each message still gets a fresh emulator)
    oracle.py <WildStar64.exe> <msg_id_hex> --pack <struct_hex> [--table message_table.csv]
        the client->server direction: run the message's pack function on a struct you lay out
        from the decompiled pack function, and print the bytes the client would send
        (JSON: bits, payload) for your reader to decode

Exit status (single mode): 0 accepted, 1 rejected, 2 tool error (unknown id, no unpack function,
emulation fault).

Requires: pip install unicorn pefile   (tested with unicorn 2.1.4, pefile 2024.8.26)
Never distribute the client binary or anything this prints about its internals beyond what you need.
"""
import argparse
import csv
import json
import os
import struct
import sys

import pefile
from unicorn import UC_ARCH_X86, UC_HOOK_CODE, UC_MODE_64, Uc, UcError
from unicorn.x86_const import (UC_X86_REG_R8, UC_X86_REG_RAX, UC_X86_REG_RCX, UC_X86_REG_RDX,
                               UC_X86_REG_RIP, UC_X86_REG_RSP)

# ---------------------------------------------------------------------------------------------
# Build-specific facts (WildStar64.exe 1.7.8.16042, PE TimeDateStamp 1537224357, image base
# 0x140000000). All addresses below are RVAs (offsets from the image base). They were found with
# Ghidra; a different build needs them re-derived (see the README, "Porting to another build").
# ---------------------------------------------------------------------------------------------
EXPECTED_TIMESTAMP = 1537224357

# Message arena allocator: void *alloc(arena *a, size_t size). Unpack functions call it for
# variable-length arrays (and the dispatcher calls it for the message struct itself). We replace
# it with a bump allocator so no real heap is needed.
RVA_ARENA_ALLOC = 0x3374E0

# Bit-reader slow path (refills / reads across the end of the buffer). The inline fast path is
# taken only while >= 64 bits remain before the buffer's end pointer. With 16 bytes (128 bits)
# of zero padding a correct packet never needs the slow path, so reaching it means the client
# tried to read well past the payload: we stop and report it.
RVA_READER_SLOW_PATH = 0x336D60

# Bit-writer slow path (pack functions call it when fewer than 64 bits of room remain).
RVA_WRITER_SLOW_PATH = 0x336470

# These functions live in this RVA window; the code hook only fires inside it (cheap).
HOOK_WINDOW = (0x336000, 0x338000)

# ---------------------------------------------------------------------------------------------
# Emulator memory map (arbitrary, just away from the image at 0x140000000).
# ---------------------------------------------------------------------------------------------
STACK = 0x10000000   # 2 MiB; rsp starts in the middle so the callee's home space is mapped
HEAP = 0x20000000    # 2 MiB bump-allocated by the arena-alloc stub
DATA = 0x30000000    # 2 MiB: reader object, buffer object, payload, output struct
RET = 0x40000000     # return sentinel: an int3; emulation stops when the unpack returns here
REGION = 0x200000

BUFOBJ = DATA            # "buffer object": +0x20 holds the end-of-data pointer
READER = DATA + 0x100    # the bit reader passed in rcx (layout below)
ARENA = DATA + 0x800     # arena object passed in rdx (never dereferenced: alloc is stubbed)
PAYLOAD = DATA + 0x1000  # payload bytes + 16 zero bytes
OUT = DATA + 0x100000    # output struct passed in r8 (zeroed)
PAD = 16                 # bytes of zero padding after the payload
MAX_PAYLOAD = OUT - PAYLOAD - PAD
MAX_INSTRUCTIONS = 10_000_000


def load_table(path):
    """message_table.csv (from extract_message_table.py) -> {id: row}."""
    with open(path, newline='') as f:
        return {int(r['id']): r for r in csv.DictReader(f)}


class Client:
    def __init__(self, exe):
        pe = pefile.PE(exe, fast_load=True)
        self.base = pe.OPTIONAL_HEADER.ImageBase
        if pe.FILE_HEADER.TimeDateStamp != EXPECTED_TIMESTAMP:
            print('warning: %s is not the 1.7.8.16042 build these addresses were taken from'
                  % exe, file=sys.stderr)
        # Sections laid out at their RVAs, exactly as the Windows loader maps them. We map the image
        # at its preferred base, so no relocations are needed. Imports are NOT resolved: an unpack
        # function that called into a DLL would fault (none of the ones we have exercised do).
        self.image = pe.get_memory_mapped_image()

    def unpack(self, row, payload):
        if not row.get('unpack_fn'):
            raise ValueError('message 0x%04x has no unpack function (client->server only?)'
                             % int(row['id']))
        if len(payload) > MAX_PAYLOAD:
            raise ValueError('payload too large (%d > %d bytes)' % (len(payload), MAX_PAYLOAD))
        fn = int(row['unpack_fn'], 16)
        size = int(row['struct_size'] or 0)
        B = self.base

        uc = Uc(UC_ARCH_X86, UC_MODE_64)
        uc.mem_map(B, (len(self.image) + 0xFFF) & ~0xFFF)
        uc.mem_write(B, self.image)
        for region in (STACK, HEAP, DATA, RET):
            uc.mem_map(region, REGION)
        uc.mem_write(RET, b'\xcc')

        padded = payload + b'\0' * PAD
        uc.mem_write(PAYLOAD, padded)

        # Buffer object: only the end pointer at +0x20 is read by the fast path.
        uc.mem_write(BUFOBJ + 0x20, struct.pack('<Q', PAYLOAD + len(padded)))

        # Bit reader (recovered from the client's read-bits helper and message dispatcher):
        #   +0x00 u64  (unused here)
        #   +0x08 u32  bytes consumed so far (the client updates it; we don't rely on it)
        #   +0x0c u32  (unused here)
        #   +0x10 ptr  buffer object (NULL forces the slow path)
        #   +0x18 ptr  current byte
        #   +0x20 u64  bit offset within the current byte (0..7), LSB-first
        uc.mem_write(READER, struct.pack('<QIIQQQ', 0, 0, 0, BUFOBJ, PAYLOAD, 0))

        heap = [HEAP]

        def hook(uc, addr, _size, _user):
            if addr == B + RVA_ARENA_ALLOC:
                # rcx = arena, rdx = size. Return a 16-byte aligned bump pointer and emulate `ret`.
                n = uc.reg_read(UC_X86_REG_RDX)
                p = heap[0]
                heap[0] += (n + 15) & ~15
                if heap[0] > HEAP + REGION:
                    raise MemoryError('emulated arena exhausted')
                uc.reg_write(UC_X86_REG_RAX, p)
                rsp = uc.reg_read(UC_X86_REG_RSP)
                uc.reg_write(UC_X86_REG_RIP, struct.unpack('<Q', uc.mem_read(rsp, 8))[0])
                uc.reg_write(UC_X86_REG_RSP, rsp + 8)
            elif addr == B + RVA_READER_SLOW_PATH:
                raise OverflowError('reader slow path hit: the client read far past the payload')

        uc.hook_add(UC_HOOK_CODE, hook, begin=B + HOOK_WINDOW[0], end=B + HOOK_WINDOW[1])

        # Microsoft x64 calling convention, as the dispatcher calls it:
        #   HRESULT unpack(Reader *rcx, Arena *rdx, MsgStruct *r8)
        rsp = STACK + 0x100000
        uc.mem_write(rsp, struct.pack('<Q', RET))   # return address -> int3 sentinel
        uc.reg_write(UC_X86_REG_RSP, rsp)
        uc.reg_write(UC_X86_REG_RCX, READER)
        uc.reg_write(UC_X86_REG_RDX, ARENA)
        uc.reg_write(UC_X86_REG_R8, OUT)
        try:
            uc.emu_start(fn, RET, count=MAX_INSTRUCTIONS)
        except UcError as e:
            raise RuntimeError('emulation fault at 0x%x: %s' % (uc.reg_read(UC_X86_REG_RIP), e))
        if uc.reg_read(UC_X86_REG_RIP) != RET:
            raise RuntimeError('unpack did not return within %d instructions' % MAX_INSTRUCTIONS)

        hresult = uc.reg_read(UC_X86_REG_RAX) & 0xFFFFFFFF
        cur, bit = struct.unpack('<QQ', uc.mem_read(READER + 0x18, 16))
        consumed = (cur - PAYLOAD) * 8 + bit
        total = len(payload) * 8
        return {
            'id': int(row['id']),
            'name': row.get('nf_name', ''),
            'unpack_fn': row['unpack_fn'],
            'hresult': hresult,
            'consumed_bits': consumed,
            'total_bits': total,
            # Pointers inside the struct (e.g. to arrays) are emulator addresses (0x2000xxxx).
            'struct': bytes(uc.mem_read(OUT, max(size, 8))).hex(),
            'struct_size': size,
        }


    def pack(self, row, struct_bytes):
        """Run a client->server message's pack function on `struct_bytes` (the client's message
        struct, laid out as the decompiled pack function reads it) and return the bytes it wrote.

        Writer object (verified from the pack functions and the float writer 0x14006bd80):
          +0x08 ptr  buffer object: +0x18 end pointer, +0x20 current byte
          +0x10 u64  bit offset within the current byte (0..7), LSB-first
        The fast path writes in place while >= 64 bits of room remain; the slow path
        (RVA_WRITER_SLOW_PATH) is never needed with the buffer below, so reaching it is an error.
        """
        if not row.get('pack_fn'):
            raise ValueError('message 0x%04x has no pack function (server->client only?)' % int(row['id']))
        fn = int(row['pack_fn'], 16)
        B = self.base

        uc = Uc(UC_ARCH_X86, UC_MODE_64)
        uc.mem_map(B, (len(self.image) + 0xFFF) & ~0xFFF)
        uc.mem_write(B, self.image)
        for region in (STACK, HEAP, DATA, RET):
            uc.mem_map(region, REGION)
        uc.mem_write(RET, b'\xcc')

        room = 0x1000
        uc.mem_write(PAYLOAD, b'\0' * room)
        uc.mem_write(BUFOBJ + 0x18, struct.pack('<QQ', PAYLOAD + room, PAYLOAD))
        uc.mem_write(READER, struct.pack('<QQQ', 0, BUFOBJ, 0))
        uc.mem_write(OUT, bytes(struct_bytes) + b'\0' * 64)

        def hook(uc, addr, _size, _user):
            if addr == B + RVA_WRITER_SLOW_PATH:
                raise OverflowError('writer slow path hit')

        uc.hook_add(UC_HOOK_CODE, hook, begin=B + HOOK_WINDOW[0], end=B + HOOK_WINDOW[1])

        #   void pack(Writer *rcx, MsgStruct *rdx)
        rsp = STACK + 0x100000
        uc.mem_write(rsp, struct.pack('<Q', RET))
        uc.reg_write(UC_X86_REG_RSP, rsp)
        uc.reg_write(UC_X86_REG_RCX, READER)
        uc.reg_write(UC_X86_REG_RDX, OUT)
        try:
            uc.emu_start(fn, RET, count=MAX_INSTRUCTIONS)
        except UcError as e:
            raise RuntimeError('emulation fault at 0x%x: %s' % (uc.reg_read(UC_X86_REG_RIP), e))
        if uc.reg_read(UC_X86_REG_RIP) != RET:
            raise RuntimeError('pack did not return within %d instructions' % MAX_INSTRUCTIONS)

        cur = struct.unpack('<Q', uc.mem_read(BUFOBJ + 0x20, 8))[0]
        bit = struct.unpack('<Q', uc.mem_read(READER + 0x10, 8))[0]
        bits = (cur - PAYLOAD) * 8 + bit
        return {
            'id': int(row['id']),
            'name': row.get('nf_name', ''),
            'pack_fn': row['pack_fn'],
            'bits': bits,
            'payload': bytes(uc.mem_read(PAYLOAD, (bits + 7) // 8)).hex(),
        }


def verdict(r):
    """(accepted?, reason) - the oracle's accept rule."""
    c, t = r['consumed_bits'], r['total_bits']
    if r['hresult'] != 0:
        return False, 'client unpack returned HRESULT 0x%08x' % r['hresult']
    if c > t:
        return False, 'client read %d bits but only %d were sent (packet too short)' % (c, t)
    if t - c >= 8:
        return False, 'client consumed %d of %d bits (packet too long)' % (c, t)
    return True, 'accepted'


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('exe')
    ap.add_argument('msg_id', nargs='?', help='message id, hex (e.g. 6bc)')
    ap.add_argument('payload', nargs='?', help='payload bytes, hex ("" for empty)')
    # Default: $WS_MESSAGE_TABLE, else message_table.csv next to this script or one directory up
    # (the layout Bezgelor's ClientOracle expects: <dir>/scripts/<this> + <dir>/message_table.csv).
    default_table = os.environ.get('WS_MESSAGE_TABLE') or next(
        (p for p in (os.path.join(here, 'message_table.csv'),
                     os.path.join(os.path.dirname(here), 'message_table.csv')) if os.path.exists(p)),
        os.path.join(here, 'message_table.csv'))
    ap.add_argument('--table', default=default_table)
    ap.add_argument('--batch', action='store_true')
    ap.add_argument('--pack', metavar='STRUCT_HEX',
                    help='client->server: run the pack function on this message struct and print '
                         'the bytes it writes (JSON: bits, payload)')
    a = ap.parse_args()

    client = Client(a.exe)
    table = load_table(a.table)

    if a.pack is not None:
        try:
            mid = int(a.msg_id, 16)
            if mid not in table:
                raise KeyError('unknown message id 0x%04x' % mid)
            print(json.dumps(client.pack(table[mid], bytes.fromhex(a.pack))))
        except Exception as e:
            print('error: %s: %s' % (type(e).__name__, e))
            return 2
        return 0

    if a.batch:
        for line in sys.stdin:
            parts = line.split()
            if not parts:
                continue
            try:
                mid = int(parts[0], 16)
                payload = bytes.fromhex(parts[1] if len(parts) > 1 else '')
                if mid not in table:
                    raise KeyError('unknown message id 0x%04x' % mid)
                r = client.unpack(table[mid], payload)
                ok, why = verdict(r)
                r.update(accepted=ok, reason=why)
            except Exception as e:  # report and keep going
                r = {'id_hex': parts[0], 'error': '%s: %s' % (type(e).__name__, e), 'accepted': False}
            print(json.dumps(r), flush=True)
        return 0

    if a.msg_id is None or a.payload is None:
        ap.error('msg_id and payload are required unless --batch')
    try:
        mid = int(a.msg_id, 16)
        if mid not in table:
            raise KeyError('unknown message id 0x%04x' % mid)
        r = client.unpack(table[mid], bytes.fromhex(a.payload))
    except Exception as e:
        print('error: %s: %s' % (type(e).__name__, e))
        return 2
    print('msg 0x%04x %s unpack=%s HRESULT=0x%08x consumed_bits=%d of %d'
          % (r['id'], r['name'], r['unpack_fn'], r['hresult'], r['consumed_bits'], r['total_bits']))
    print('struct(%d bytes): %s' % (r['struct_size'], r['struct']))
    ok, why = verdict(r)
    print('verdict: %s' % ('accepted' if ok else 'rejected: ' + why))
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
