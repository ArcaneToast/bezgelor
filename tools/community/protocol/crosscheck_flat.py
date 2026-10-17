#!/usr/bin/env python3
"""Independent cross-check: for every server->client message whose reader is a flat list of
integer/float reads (no loops, no nested calls), extract the read widths straight from the
decompiled text with a regex and compare them with the extracted layout.
Writes <build>/crosscheck.json. Env: WS_RE_DIR, WS_PROTO_BUILD."""
import csv
import json
import os
DATA_HOME = os.path.join(os.environ.get('XDG_DATA_HOME') or os.path.expanduser('~/.local/share'), 'bezgelor')  # external inputs live here by default
import re

HERE = os.path.dirname(os.path.abspath(__file__))
RE_DIR = os.path.expanduser(os.environ.get('WS_RE_DIR') or os.path.join(DATA_HOME, 're', 'ghidra'))
BUILD = os.path.expanduser(os.environ.get('WS_PROTO_BUILD', os.path.join(HERE, 'build')))
FIXED = {'14006c120': 64, '14006c1c0': 32, '14006bff0': 16, '14006bec0': 8, '1400a80f0': 32}
VAR = {'14006c090', '14006bf60', '14006be30'}
PRIMS = '|'.join(sorted(FIXED) + sorted(VAR))


def args_of(src, i):
    depth, j = 1, i
    while depth:
        depth += {'(': 1, ')': -1}.get(src[j], 0)
        j += 1
    parts, dep, cur = [], 0, ''
    for ch in src[i:j - 1]:
        dep += {'(': 1, ')': -1}.get(ch, 0)
        if ch == ',' and dep == 0:
            parts.append(cur)
            cur = ''
        else:
            cur += ch
    return parts + [cur]


def main():
    lay = json.load(open(os.path.join(BUILD, 'layouts.json')))
    rows = {r['id_hex']: r for r in csv.DictReader(open(os.path.join(RE_DIR, 'message_table.csv')))}
    ok, bad, mism = 0, 0, []
    for m in lay['messages']:
        e = m['roles'].get('unpack')
        if not e or e.get('parse') != 'full' or any(i['kind'] != 'field' for i in e['items']):
            continue
        src = open(os.path.join(BUILD, 'tree', 'fn', rows[m['id_hex']]['unpack_fn'] + '.c')).read()
        body = src.split('{', 1)[1]
        if re.search(r'\bdo\b|\bwhile\b|\bfor\b', body) or \
                re.search(rf'(?:Msg_\w+|FUN_(?!(?:{PRIMS})\()[0-9a-f]+)\(', body):
            continue
        got = []
        for mm in re.finditer(rf'FUN_({PRIMS})\(', body):
            a = mm.group(1)
            got.append(FIXED[a] if a in FIXED else int(args_of(body, mm.end())[2].strip(), 0))
        if got == [i['bits'] for i in e['items']]:
            ok += 1
        else:
            bad += 1
            mism.append(m['id_hex'])
    json.dump({'flat_checked': ok + bad, 'flat_agree': ok, 'flat_mismatch': mism},
              open(os.path.join(BUILD, 'crosscheck.json'), 'w'))
    print(f'flat-reader cross-check: {ok} agree, {bad} differ {mism}')


if __name__ == '__main__':
    main()
