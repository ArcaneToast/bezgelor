#!/usr/bin/env python3
"""Decode the client's NPC-interaction dispatcher: for each InteractionType, which Lua event the
client fires when the window opens and when it closes.

The dispatcher is SetInteraction(ctx, unitId, interactionType, bSendToServer). It
  1. closes the previous interaction (switch on old type -> fires "<X>Close" style events),
  2. if bSendToServer, sends ClientEntityInteract {unitId, type} itself,
  3. opens the new window (switch on new type -> fires "<X>Open" style events).
ServerInteractionChange(unitId) calls it with type 0x65 ("none") when unitId is the current
interaction, i.e. the server *closes* windows; the client opens them locally.

Inputs (env / defaults): WS_EXE, NF_INTERACTION_TYPES (InteractionType.cs), TRACE (trace.json
from trace_client.py, used to resolve events fired one call deeper), OUT.
Addresses below are RVAs for the shipped WildStar64.exe (build used by the community).
"""
import json, os, re, sys
DATA_HOME = os.path.join(os.environ.get('XDG_DATA_HOME') or os.path.expanduser('~/.local/share'), 'bezgelor')  # external inputs live here by default
import pefile, capstone

HERE = os.path.dirname(os.path.abspath(__file__))
EXE = os.path.expanduser(os.environ.get('WS_EXE') or os.path.join(DATA_HOME, 'client', 'Client64', 'WildStar64.exe'))
NFIT = os.path.expanduser(os.environ.get('NF_INTERACTION_TYPES') or os.path.join(DATA_HOME, 'nexusforever', 'Source', 'NexusForever.Game.Static', 'Entity', 'InteractionType.cs'))
TRACE = os.environ.get('TRACE', os.path.join(HERE, 'data', 'trace.json'))
OUT = os.environ.get('OUT', os.path.join(HERE, 'data', 'interactions.json'))

DISPATCHER = 0x3a71f0
# (byte-index table, dword-target table, count) for the close and open switches, value = type - 8
SWITCHES = {'close': (0x3a7b30, 0x3a7ab4, 0x50), 'open': (0x3a7bf0, 0x3a7b80, 0x51)}

pe = pefile.PE(EXE, fast_load=True)
BASE = pe.OPTIONAL_HEADER.ImageBase
img = pe.get_memory_mapped_image()
md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
trace = json.load(open(TRACE)) if os.path.exists(TRACE) else {}
fire = {int(x, 16) - BASE for x in trace.get('fire_helpers', [])} or {0xea3e0}
evsites = {}
for ev, funcs in trace.get('event_fire_sites', {}).items():
    for f in funcs: evsites.setdefault(int(f, 16) - BASE, set()).add(ev)

names = {}
if os.path.exists(NFIT):
    for m in re.finditer(r'(\w+)\s*=\s*0x([0-9A-Fa-f]+)', open(NFIT).read()):
        names[int(m.group(2), 16)] = m.group(1)

def cstr(r):
    e = img.find(b'\0', r, r + 120)
    return img[r:e].decode('latin1') if e > r else None

RIP = re.compile(r'\[rip \+ (0x[0-9a-f]+)\]')
def block_events(t):
    evs, calls = [], []
    rdx = None
    for (a, sz, mn, op) in md.disasm_lite(img[t:t + 0x200], t):
        if mn == 'lea' and op.startswith('rdx,'):
            m = RIP.search(op)
            if m:
                s = cstr(a + sz + int(m.group(1), 16))
                if s and re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*', s): rdx = s
        if mn in ('call', 'jmp') and op.startswith('0x'):
            tgt = int(op, 16)
            if rdx and (tgt in fire or tgt in (0x3a7589,)):
                evs.append(rdx); rdx = None
            elif mn == 'call':
                calls.append(tgt)
                evs += sorted(evsites.get(tgt, ()))
            if mn == 'jmp':
                break
        if mn in ('ret', 'int3') or mn == 'jmp': break
    return evs, calls

res = {}
for kind, (btab, dtab, n) in SWITCHES.items():
    for v in range(n):
        idx = img[btab + v]
        tgt = int.from_bytes(img[dtab + idx * 4: dtab + idx * 4 + 4], 'little')
        evs, calls = block_events(tgt)
        t = v + 8
        ent = res.setdefault(t, dict(type=t, nf_name=names.get(t, ''), open=[], close=[]))
        ent[kind] = sorted(set(evs))
        ent[kind + '_calls'] = ['0x%x' % (BASE + c) for c in calls]
# Lua globals (Event_Cancel*/Event_Close*) that close a given interaction: `if cur_type == T: SetInteraction(0, 0x65, send=1)`
for lf in trace.get('lua_funcs', []):
    a = int(lf['fn'], 16) - BASE
    cur = None; send = None
    for (x, sz, mn, op) in md.disasm_lite(img[a:a + 0x80], a):
        if mn == 'cmp' and '+ 0x6644]' in op and op.split(', ')[-1].startswith('0x'): cur = int(op.split(', ')[-1], 16)
        if op.startswith('r9d, [rdx + 1]') or op == 'r9d, 1': send = True
        if mn in ('call', 'jmp') and op == hex(DISPATCHER):
            if cur is not None and cur in res:
                lst = res[cur].setdefault('lua_close', [])
                if lf['name'] not in lst: lst.append(lf['name'])
                res[cur]['lua_close_sends'] = bool(send)
            break
        if mn in ('ret', 'int3'): break
out = [r for r in sorted(res.values(), key=lambda r: r['type'])]
# drop the default branch (target shared by most values)
from collections import Counter
for kind in ('open', 'close'):
    c = Counter(tuple(r[kind]) for r in out)
    common, cnt = c.most_common(1)[0]
    if cnt > 10:
        for r in out:
            if tuple(r[kind]) == common: r[kind] = []
os.makedirs(os.path.dirname(OUT), exist_ok=True)
json.dump(out, open(OUT, 'w'), indent=1)
for r in out:
    if r['open'] or r['close']:
        print('0x%02x %-26s open=%s close=%s' % (r['type'], r['nf_name'], r['open'], r['close']))
