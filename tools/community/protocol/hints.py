#!/usr/bin/env python3
"""Stage 2b: hints for unnamed messages (neighbours, shared parsers, strings near the handler).

For every message NexusForever has no name for:
  * nearest named ids below/above;
  * named messages that use the very same client (de)serializer function (identical layout);
  * for server->client messages: whether the client's HandleGameMessage dispatches it, and
    the printable strings referenced by the code of its handler case and the functions that
    case calls directly (one level). Strings are only hints (Lua event names, UI text keys).
Writes <build>/hints.json.  Needs capstone + pefile (the wildstar-re venv has both).
Env: WS_RE_DIR, WS_CLIENT_EXE, WS_PROTO_BUILD (see build_layouts.py).
"""
import collections
import csv
import json
import os
DATA_HOME = os.path.join(os.environ.get('XDG_DATA_HOME') or os.path.expanduser('~/.local/share'), 'bezgelor')  # external inputs live here by default
import re

import capstone
import pefile

HERE = os.path.dirname(os.path.abspath(__file__))
RE_DIR = os.path.expanduser(os.environ.get('WS_RE_DIR') or os.path.join(DATA_HOME, 're', 'ghidra'))
EXE = os.path.expanduser(os.environ.get('WS_CLIENT_EXE') or os.path.join(DATA_HOME, 'client', 'Client64', 'WildStar64.exe'))
BUILD = os.path.expanduser(os.environ.get('WS_PROTO_BUILD', os.path.join(HERE, 'build')))
CASE_EXIT = 0x1403f1320


def main():
    pe = pefile.PE(EXE, fast_load=True)
    base = pe.OPTIONAL_HEADER.ImageBase
    img = pe.get_memory_mapped_image()
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)

    def string_at(va):
        rva = va - base
        if rva < 0 or rva >= len(img) - 4:
            return None
        b = img[rva:rva + 160]
        if len(b) > 3 and b[1] == 0 and 32 <= b[0] < 127:
            t = b.decode('utf-16le', 'ignore').split('\0')[0]
        else:
            t = b.split(b'\0')[0].decode('latin1')
        if len(t) >= 5 and all(32 <= ord(ch) < 127 for ch in t) and re.search(r'[A-Za-z]{3}', t):
            return t
        return None

    def scan(va, max_insn, stop_at_exit):
        calls, strings = [], []
        rva = va - base
        n = 0
        for ins in md.disasm(img[rva:rva + max_insn * 15], va):
            n += 1
            if n > max_insn:
                break
            m = re.search(r'rip \+ (0x[0-9a-f]+)\]', ins.op_str)
            if m:
                s = string_at(ins.address + ins.size + int(m.group(1), 16))
                if s:
                    strings.append(s)
            if ins.mnemonic == 'call' and ins.op_str.startswith('0x'):
                calls.append(int(ins.op_str, 16))
            if ins.mnemonic == 'ret' or ins.mnemonic == 'int3':
                break
            if stop_at_exit and ins.mnemonic == 'jmp' and ins.op_str.startswith('0x') and \
                    int(ins.op_str, 16) == CASE_EXIT:
                break
        return calls, strings

    rows = list(csv.DictReader(open(os.path.join(RE_DIR, 'message_table.csv'))))
    handled = {}
    hs = os.path.join(RE_DIR, 'handler_switch.csv')
    if os.path.exists(hs):
        for r in csv.DictReader(open(hs)):
            handled[int(r['id_hex'], 16)] = int(r['case_addr'], 16)
    case_calls = {}
    freq = collections.Counter()
    for mid, ca in handled.items():
        calls, strs = scan(ca, 80, True)
        case_calls[mid] = (calls, strs)
        for c in set(calls):
            freq[c] += 1
    by_fn = collections.defaultdict(list)
    for r in rows:
        for col in ('unpack_fn', 'pack_fn'):
            if r[col]:
                by_fn[(col, r[col])].append(r)
    named = sorted((int(r['id']), r['nf_name']) for r in rows if r['nf_name'])
    out = {}
    for r in rows:
        if r['nf_name']:
            continue
        mid = int(r['id'])
        h = {}
        lower = [x for x in named if x[0] < mid]
        higher = [x for x in named if x[0] > mid]
        h['prev_named'] = {'id': f'0x{lower[-1][0]:04x}', 'name': lower[-1][1]} if lower else None
        h['next_named'] = {'id': f'0x{higher[0][0]:04x}', 'name': higher[0][1]} if higher else None
        shared = []
        for col in ('unpack_fn', 'pack_fn'):
            if r[col]:
                for o in by_fn[(col, r[col])]:
                    if o['nf_name'] and o['id'] != r['id']:
                        shared.append(o['nf_name'])
        h['same_parser_as'] = sorted(set(shared))
        if mid in handled:
            calls, strs = case_calls[mid]
            h['dispatched'] = True
            strings = list(strs)
            for c in calls:
                if freq[c] > 4:
                    continue
                _, s2 = scan(c, 600, False)
                strings.extend(s2)
            seen, uniq = set(), []
            for s in strings:
                if s not in seen:
                    seen.add(s)
                    uniq.append(s)
            h['strings'] = uniq[:12]
        else:
            h['dispatched'] = False
        out[r['id_hex']] = h
    json.dump(out, open(os.path.join(BUILD, 'hints.json'), 'w'), indent=1)
    print(f'hints for {len(out)} unnamed messages -> {os.path.join(BUILD, "hints.json")}')


if __name__ == '__main__':
    main()
