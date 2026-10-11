#!/usr/bin/env python3
"""Recover the WildStar client's network message registration table (message_table.csv).

Part of the Bezgelor client-oracle tooling (see docs/community/oracle/README.md).
Needs only Python, pefile and capstone (no Ghidra). Runs in a few seconds.

How it works
------------
At start-up the client registers every network message with a message manager through a virtual
call (vtable slot 0, implementation at RVA 0x3309a0):

    mgr->Register(id, structSize, sizeFn, packFn, unpackFn, flag)

Microsoft x64 calling convention, so the arguments are:

    rcx = mgr   rdx = id   r8 = structSize   r9 = sizeFn
    [rsp+0x20] = packFn   [rsp+0x28] = unpackFn   [rsp+0x30] = flag

All ~1,100 calls sit in two huge static-initialiser functions (RVA 0x6c290 and 0xa8190). Both begin
by pointing the message-name table at its data and setting the maximum message id to 0xd2f, then
make the calls back to back with constants loaded by `mov`/`lea`/`xor` - straight-line code.

So instead of decompiling we walk those two functions instruction by instruction with capstone and
track, symbolically, which constant each register and each outgoing stack slot holds. At every
`call qword ptr [rax]` (the virtual Register call) we record one row. Calls clobber the volatile
registers, so we forget them after each call.

Function bounds come from the PE exception directory (.pdata), which lists every function's
begin/end RVA.

Direction is derived from which functions are present:
    unpack only  -> the client only receives it      (server->client)
    pack only    -> the client only sends it         (client->server)
    both         -> either way
A NULL function pointer is written as an empty cell.

Several ids often share one unpack/pack function (identical layouts), so Ghidra names a shared
function after whichever message labelled it first.

Usage:
    extract_message_table.py <WildStar64.exe> <out.csv> [NexusForever GameMessageOpcode.cs]
The optional NexusForever file only adds an `nf_name` column (names joined by opcode value).

Build-specific: the two RVAs below are for WildStar64.exe 1.7.8.16042. To port to another build,
find the function that calls the Register implementation hundreds of times (xrefs to it in Ghidra,
or find_calls-style scanning for the vtable call pattern) and update STATIC_INIT_RVAS.
"""
import csv
import re
import sys

import capstone
import pefile

STATIC_INIT_RVAS = (0x6C290, 0xA8190)

# 32-bit register names -> the 64-bit register they alias (writes to e.g. ecx zero-extend into rcx).
R64 = {'eax': 'rax', 'ecx': 'rcx', 'edx': 'rdx', 'ebx': 'rbx', 'esi': 'rsi', 'edi': 'rdi', 'ebp': 'rbp'}
VOLATILE = ('rax', 'rcx', 'rdx', 'r8', 'r9', 'r10', 'r11')


def canon(reg):
    if reg in R64:
        return R64[reg]
    m = re.match(r'(r\d+)d$', reg)          # r8d -> r8
    return m.group(1) if m else reg


def walk(md, img, fstart, fend):
    """Symbolically execute one static-init function; return one dict per Register call."""
    regs, stack, rows = {}, {}, []

    def value(src):
        src = src.strip()
        if re.match(r'^-?0x[0-9a-f]+$|^\d+$', src):
            return int(src, 0)               # immediate
        return regs.get(canon(src))          # register copy (None if unknown)

    for ins in md.disasm(img[fstart:fend], fstart):
        mn, ops = ins.mnemonic, ins.op_str

        if mn == 'call':
            if ops == 'qword ptr [rax]':     # mgr->vtable[0](...) == Register
                rows.append(dict(site=ins.address, id=regs.get('rdx'), size=regs.get('r8'),
                                 sizefn=regs.get('r9'), packfn=stack.get(0x20),
                                 unpackfn=stack.get(0x28), flag=stack.get(0x30)))
            for r in VOLATILE:
                regs.pop(r, None)
            continue

        m = re.match(r'([^,]+), (.*)$', ops)

        # xor reg, reg -> 0
        if mn == 'xor' and m and m.group(1) == m.group(2) and '[' not in m.group(1):
            regs[canon(m.group(1))] = 0
            continue

        if mn == 'lea' and m:
            dst, src = canon(m.group(1)), m.group(2)
            mm = re.match(r'\[rip ([+-]) (0x[0-9a-f]+)\]', src)
            if mm:                           # lea reg, [rip+disp] -> absolute RVA of a function
                sign = 1 if mm.group(1) == '+' else -1
                regs[dst] = ins.address + ins.size + sign * int(mm.group(2), 16)
                continue
            mm = re.match(r'\[(\w+) ([+-]) (0x[0-9a-f]+|\d+)\]', src)
            if mm and canon(mm.group(1)) in regs:
                sign = 1 if mm.group(2) == '+' else -1
                regs[dst] = regs[canon(mm.group(1))] + sign * int(mm.group(3), 0)
                continue
            regs.pop(dst, None)
            continue

        if mn == 'mov' and m:
            dst, src = m.group(1), m.group(2)
            mm = re.match(r'(?:dword|qword) ptr \[rsp \+ (0x[0-9a-f]+)\]', dst)
            if mm:                           # outgoing stack argument
                stack[int(mm.group(1), 16)] = value(src)
                continue
            if '[' in src:                   # load from memory: unknown
                regs.pop(canon(dst), None)
                continue
            regs[canon(dst)] = value(src)
            continue

        # Any other instruction writing a register makes it unknown.
        if m and not m.group(1).startswith(('qword', 'dword', 'byte', 'word')):
            regs.pop(canon(m.group(1)), None)
    return rows


def main():
    exe, out = sys.argv[1], sys.argv[2]
    nf = {}
    if len(sys.argv) > 3:
        src = open(sys.argv[3], encoding='utf-8-sig').read()
        for m in re.finditer(r'(\w+)\s*=\s*0x([0-9A-Fa-f]+)', src):
            nf[int(m.group(2), 16)] = m.group(1)

    pe = pefile.PE(exe, fast_load=True)
    pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_EXCEPTION']])
    img = pe.get_memory_mapped_image()
    base = pe.OPTIONAL_HEADER.ImageBase
    func_end = {e.struct.BeginAddress: e.struct.EndAddress for e in pe.DIRECTORY_ENTRY_EXCEPTION}

    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
    rows = []
    for fstart in STATIC_INIT_RVAS:
        rows += walk(md, img, fstart, func_end[fstart])

    def va(v):  # RVA -> absolute address string ('' for NULL)
        return '' if v in (None, 0) else '0x%x' % (base + v if v < base else v)

    seen = {}
    with open(out, 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(['id_hex', 'id', 'nf_name', 'direction', 'struct_size',
                    'size_fn', 'pack_fn', 'unpack_fn', 'flag', 'reg_site'])
        for r in sorted(rows, key=lambda r: (r['id'] or 0, r['site'])):
            if r['packfn'] and r['unpackfn']:
                d = 'both'
            elif r['packfn']:
                d = 'client->server(pack)'
            elif r['unpackfn']:
                d = 'server->client(unpack)'
            else:
                d = '?'
            seen[r['id']] = seen.get(r['id'], 0) + 1
            w.writerow(['0x%04x' % r['id'] if r['id'] is not None else '?', r['id'],
                        nf.get(r['id'], ''), d, r['size'], va(r['sizefn']), va(r['packfn']),
                        va(r['unpackfn']), r['flag'], '0x%x' % (base + r['site'])])

    print('rows', len(rows), 'unique ids', len(seen),
          'dups', sum(1 for v in seen.values() if v > 1),
          'unresolved', sum(1 for r in rows if r['id'] is None),
          'NF matched', sum(1 for k in seen if k in nf), 'NF total', len(nf))


if __name__ == '__main__':
    main()
