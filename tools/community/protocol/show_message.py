"""Print a message's layout (and the structures it uses) as pseudocode, for spot checks.
Usage: show_message.py <messages.json> 0x0262 [0x07f4 ...]"""
import json
import os
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import render  # noqa: E402
d = json.load(open(sys.argv[1]))
by = {m['id_hex']: m for m in d['messages']}
def show_struct(dk, name, seen, depth=0):
    if name in seen or depth > 3: return
    seen.add(name)
    s = d['structs'][dk].get(name)
    if not s: return
    print(f'  -- struct {name} ({s.get("fixed_bits")} bits)')
    for l in render.pseudo(s['fields']): print('     ', l)
    for f in walk(s['fields']):
        if f['type'] == 'struct': show_struct(dk, f['struct'], seen, depth+1)
        if f['type'] == 'union':
            for c in f['cases'].values():
                if isinstance(c, dict): show_struct(dk, c['struct'], seen, depth+1)
def walk(fields):
    for f in fields:
        yield f
        for k in ('element', 'then', 'else'):
            if k in f: yield from walk(f[k])
        if f['type'] == 'union':
            for c in f['cases'].values():
                if isinstance(c, list): yield from walk(c)
for h in sys.argv[2:]:
    m = by[h]
    for dk, lay in m['directions'].items():
        print(f'===== {h} {m["name"]} {dk} {lay["confidence"]} fixed={lay.get("fixed_bits")}')
        for l in render.pseudo(lay['fields']): print('   ', l)
        seen = set()
        for f in walk(lay['fields']):
            if f['type'] == 'struct': show_struct(dk, f['struct'], seen)
            if f['type'] == 'union' and len(f['cases']) < 6:
                for c in f['cases'].values():
                    if isinstance(c, dict): show_struct(dk, c['struct'], seen)
