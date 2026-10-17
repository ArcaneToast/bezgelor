#!/usr/bin/env python3
"""Static trace of the WildStar 64-bit client: which server message handler fires which Lua
event, and which Lua API function sends which client message.

Requires pefile + capstone (e.g. the wildstar-re ghidra venv). Run with -I.

Inputs (env vars / args, defaults are the original author's layout):
  WS_EXE            WildStar64.exe
  WS_LUADOC         UI/LuaDocData/data.xml (event / function names)
  WS_MESSAGE_TABLE  message_table.csv  (id,nf_name,direction,...,pack_fn,unpack_fn,...)
  WS_HANDLER_SWITCH handler_switch.csv (id_hex,nf_name,case_addr) - HandleGameMessage cases
  NF_OPCODES        NexusForever GameMessageOpcode.cs (fills names missing from the table)
  WS_UI_DIR         UI addon directory (extra event names from RegisterEventHandler calls)
  OUT               output JSON (default: data/trace.json next to this script)

Method (no client code is copied into the output, only names/ids/addresses):
  * every .pdata function is linearly disassembled with capstone;
  * Lua events are fired by one C++ helper, FireEvent(ctx, "EventName", "typesig", ...);
    every `lea rdx,[rip+"EventName"]` followed by a call to a fire helper is an event site;
  * client messages are sent via Send(net, msgId, &struct); `mov edx, imm` + call = send site;
  * luaL_Reg tables ({char* name, lua_CFunction fn}[] terminated by NULL) map Lua names to C
    functions;
  * HandleGameMessage switch cases are walked by recursive descent (stopping at the shared tail
    and other cases), then the direct call graph is followed to a bounded depth.
"""
import bisect, collections, csv, json, os, re, struct, sys
DATA_HOME = os.path.join(os.environ.get('XDG_DATA_HOME') or os.path.expanduser('~/.local/share'), 'bezgelor')  # external inputs live here by default
import xml.etree.ElementTree as ET
import pefile, capstone

HERE = os.path.dirname(os.path.abspath(__file__))
RE = os.path.expanduser(os.environ.get('WILDSTAR_RE') or os.path.join(DATA_HOME, 're'))
EXE = os.path.expanduser(os.environ.get('WS_EXE') or os.path.join(DATA_HOME, 'client', 'Client64', 'WildStar64.exe'))
LUADOC = os.environ.get('WS_LUADOC', RE + '/data/ui_addons/UI/LuaDocData/data.xml')
MSGTAB = os.environ.get('WS_MESSAGE_TABLE', RE + '/ghidra/message_table.csv')
SWITCH = os.environ.get('WS_HANDLER_SWITCH', RE + '/ghidra/handler_switch.csv')
NFOPS = os.path.expanduser(os.environ.get('NF_OPCODES') or os.path.join(DATA_HOME, 'nexusforever', 'Source', 'NexusForever.Network', 'Message', 'GameMessageOpcode.cs'))
UIDIR = os.environ.get('WS_UI_DIR', RE + '/data/ui_addons/UI')
OUT = os.environ.get('OUT', os.path.join(HERE, 'data', 'trace.json'))
GUILD_OP_MSG = 0x4b1        # ClientGuildOperation: operation id is stored at [rsp+0x58] before Send
HANDLER = 0x3ec6a0          # HandleGameMessage RVA (handler_switch.csv is relative to it)
MAX_DEPTH_HANDLER = 3
MAX_DEPTH_LUA = 4

pe = pefile.PE(EXE, fast_load=True)
pe.parse_data_directories(directories=[pefile.DIRECTORY_ENTRY['IMAGE_DIRECTORY_ENTRY_EXCEPTION']])
BASE = pe.OPTIONAL_HEADER.ImageBase
img = pe.get_memory_mapped_image()
sec = {s.Name.rstrip(b'\0').decode(): (s.VirtualAddress, s.VirtualAddress + s.Misc_VirtualSize) for s in pe.sections}
TLO, THI = sec['.text']

def in_text(r): return TLO <= r < THI
def cstr(r, n=200):
    e = img.find(b'\0', r, r + n)
    return img[r:e].decode('latin1') if e != -1 else None

# ---------------------------------------------------------------- functions (.pdata)
chunks = []
for e in pe.DIRECTORY_ENTRY_EXCEPTION:
    b, en = e.struct.BeginAddress, e.struct.EndAddress
    parent = b
    ui = getattr(e, 'unwindinfo', None)
    fe = getattr(ui, 'FunctionEntry', None) if ui is not None else None
    if isinstance(fe, int) and fe:          # pefile exposes the chained parent's BeginAddress
        parent = fe
    elif fe is not None:
        parent = getattr(fe, 'BeginAddress', None) or getattr(getattr(fe, 'struct', None), 'BeginAddress', b)
    chunks.append((b, en, parent))
chunks.sort()
cstarts = [c[0] for c in chunks]
def owner(r):
    i = bisect.bisect_right(cstarts, r) - 1
    if i >= 0 and chunks[i][0] <= r < chunks[i][1]:
        p = chunks[i][2]
        # follow chains
        for _ in range(4):
            j = bisect.bisect_right(cstarts, p) - 1
            if j >= 0 and chunks[j][0] == p and chunks[j][2] != p: p = chunks[j][2]
            else: break
        return p
    return None
FUNC_STARTS = set(c[2] for c in chunks)

# ---------------------------------------------------------------- names
doc = ET.parse(LUADOC).getroot()
event_names = set(e.get('Name') for e in doc.iter('Event') if e.get('Name'))
reg_re = re.compile(r'RegisterEventHandler\(\s*"([A-Za-z0-9_]+)"')
for root, _, files in os.walk(UIDIR):
    for f in files:
        if f.endswith('.lua'):
            try: txt = open(os.path.join(root, f), encoding='latin1').read()
            except OSError: continue
            event_names.update(reg_re.findall(txt))

msgs = {}
with open(MSGTAB) as f:
    for row in csv.DictReader(f):
        msgs[int(row['id'])] = dict(id=int(row['id']), name=row['nf_name'] or '', direction=row['direction'],
                                    pack=row['pack_fn'], unpack=row['unpack_fn'])
if os.path.exists(NFOPS):
    for m in re.finditer(r'^\s*(\w+)\s*=\s*0x([0-9A-Fa-f]+)', open(NFOPS).read(), re.M):
        i = int(m.group(2), 16)
        if i in msgs and not msgs[i]['name']: msgs[i]['name'] = m.group(1)
        elif i not in msgs: msgs[i] = dict(id=i, name=m.group(1), direction='nf-only', pack='', unpack='')
client_ids = {i for i, m in msgs.items() if 'client->server' in m['direction'] or m['direction'] == 'both'
              or m['name'].startswith('Client')}

# event string addresses: NUL-terminated, preceded by a non-identifier byte
RLO, RHI = sec['.rdata']
evaddr = {}
for name in event_names:
    pat = name.encode() + b'\0'
    i = img.find(pat, RLO, RHI)
    while i != -1:
        pb = img[i - 1]
        if not (chr(pb).isalnum() or pb == 0x5f):
            evaddr[i] = name
        i = img.find(pat, i + 1, RHI)

# ---------------------------------------------------------------- disassemble everything
md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
IDENT = re.compile(r'[A-Z][A-Za-z0-9_]{3,}')
RIP = re.compile(r'\[rip ([+-]) (0x[0-9a-f]+)\]')
calls = collections.defaultdict(set)      # func -> callee funcs
callers = collections.defaultdict(set)
lea_sites = []                            # (func, addr, reg, target)
insns_by_func = {}

def scan_range(lo, hi):
    out = []
    for (a, sz, mn, op) in md.disasm_lite(img[lo:hi], lo):
        out.append((a, sz, mn, op))
    return out

def fire_and_send_scan(func, ins):
    """Return event sites and send sites inside an instruction list."""
    ev, snd = [], []
    last_rdx = last_r8 = None; last_edx_imm = None; window = 0; last_op = None
    for (a, sz, mn, op) in ins:
        if mn == 'lea':
            m = RIP.search(op)
            if m:
                t = a + sz + (int(m.group(2), 16) * (1 if m.group(1) == '+' else -1))
                reg = op.split(',')[0]
                if reg == 'rdx': last_rdx = (t, a)
                elif reg == 'r8': last_r8 = (t, a)
        elif mn == 'mov' and op.startswith('edx, 0x'):
            try: last_edx_imm = (int(op.split(',')[1], 16), a)
            except ValueError: pass
        elif mn == 'mov' and op.startswith('edx, '):
            last_edx_imm = None
        if mn == 'mov' and op.startswith('dword ptr [rsp + 0x58], 0x') or (mn == 'mov' and re.fullmatch(r'dword ptr \[rsp \+ 0x58\], \d+', op)):
            try: last_op = int(op.split(', ')[1], 0)
            except ValueError: last_op = None
        if mn in ('call', 'jmp') and op.startswith('0x'):
            tgt = int(op, 16)
            if last_rdx and a - last_rdx[1] < 64:
                known = last_rdx[0] in evaddr
                name = evaddr.get(last_rdx[0]) or (cstr(last_rdx[0], 80) if RLO <= last_rdx[0] < RHI else None)
                if name and (known or IDENT.fullmatch(name)):
                    sig = cstr(last_r8[0], 40) if last_r8 and a - last_r8[1] < 64 else None
                    ev.append(dict(event=name, at=a, fire=tgt, sig=sig, known=known))
            if last_edx_imm and a - last_edx_imm[1] < 64:
                d = dict(msg=last_edx_imm[0], at=a, fn=tgt)
                if last_edx_imm[0] == GUILD_OP_MSG and last_op is not None: d['op'] = last_op
                snd.append(d)
            last_rdx = last_r8 = last_edx_imm = None; last_op = None
    return ev, snd

all_ev, all_snd = [], []
for (b, e, p) in chunks:
    if not in_text(b): continue
    ins = scan_range(b, e)
    insns_by_func.setdefault(p, []).extend(ins)
for p, ins in insns_by_func.items():
    lo_hi = None
    for (a, sz, mn, op) in ins:
        if mn in ('call', 'jmp') and op.startswith('0x'):
            t = int(op, 16)
            o = owner(t)
            if o is not None and o != p and (mn == 'call' or t in FUNC_STARTS):
                calls[p].add(o); callers[o].add(p)
    ev, snd = fire_and_send_scan(p, ins)
    for x in ev: x['func'] = p
    for x in snd: x['func'] = p
    all_ev += ev; all_snd += snd

# fire helpers = callees that receive event-name strings most often
fire_tally = collections.Counter(x['fire'] for x in all_ev if x['known'])
PRIMARY_FIRE = fire_tally.most_common(1)[0][0]
def reaches_fire(t):
    """True if code at t calls/jumps to the primary FireEvent helper without touching rdx."""
    if t == PRIMARY_FIRE: return True
    for (a, sz, mn, op) in md.disasm_lite(img[t:t + 0x80], t):
        if mn in ('call', 'jmp') and op == hex(PRIMARY_FIRE): return True
        if op.startswith(('rdx', 'edx', 'dx,')) or mn in ('ret', 'call', 'jmp'): return False
    return False
FIRE = {f for f in fire_tally if reaches_fire(f)}
all_ev = [x for x in all_ev if x['fire'] in FIRE and (x['known'] or x['sig'] is not None)]
undocumented_events = sorted(set(x['event'] for x in all_ev if not x['known']))
# send helpers = callees receiving client-message ids as edx most often
send_tally = collections.Counter(x['fn'] for x in all_snd if x['msg'] in client_ids)
def is_send(f):
    """Session Send(msgId, struct): checks the connection then calls the net vtable slot 0x108."""
    ins = list(md.disasm_lite(img[f:f + 0x60], f))
    return any(mn == 'call' and op == 'qword ptr [rax + 0x108]' for (_, _, mn, op) in ins)
SEND = {f for f, n in send_tally.most_common(20) if n >= 3 and is_send(f)}
all_snd = [x for x in all_snd if x['fn'] in SEND and x['msg'] in msgs]
print('fire helpers', [hex(f) for f in FIRE], 'send helpers', [(hex(f), send_tally[f]) for f in SEND], file=sys.stderr)

ev_by_func = collections.defaultdict(list)
for x in all_ev: ev_by_func[x['func']].append(x)
snd_by_func = collections.defaultdict(list)
for x in all_snd: snd_by_func[x['func']].append(x)
event_sigs = collections.defaultdict(collections.Counter)
for x in all_ev:
    if x['sig'] is not None: event_sigs[x['event']][x['sig']] += 1

def bfs(start_funcs, max_depth, skip=frozenset()):
    """Return {func: (depth, path)} reachable via direct calls."""
    seen = {}
    q = collections.deque()
    for f in start_funcs:
        if f not in seen: seen[f] = (1, [f]); q.append(f)
    while q:
        f = q.popleft(); d, path = seen[f]
        if d >= max_depth: continue
        for c in calls.get(f, ()):
            if c in seen or c in skip: continue
            seen[c] = (d + 1, path + [c]); q.append(c)
    return seen

# hub functions: called from a huge number of places (generic helpers) - don't descend
INTERACTION_DISPATCHER = int(os.environ.get('WS_INTERACTION_DISPATCHER', '0x3a71f0'), 16)  # see trace_interactions.py
HUBS = (frozenset(f for f, cs in callers.items() if len(cs) > 150) | frozenset(FIRE) | frozenset(SEND)
        | {INTERACTION_DISPATCHER})

# ---------------------------------------------------------------- handler cases
cases = collections.defaultdict(list)
with open(SWITCH) as f:
    for row in csv.DictReader(f):
        cases[int(row['case_addr'], 16) - BASE].append(int(row['id_hex'], 16))
case_source = {c: 'HandleGameMessage' for c in cases}

# ---- secondary message handlers: other functions that switch on the message id (3rd argument, r8d)
server_ids = {i for i, m in msgs.items() if 'server->client' in m['direction'] or m['direction'] == 'both'
              or m['name'].startswith('Server')}
SW_IDX = re.compile(r'dword ptr \[(r\w+) \+ (r\w+)\*4 \+ (0x[0-9a-f]+)\]')
def find_switch(f):
    ins = list(md.disasm_lite(img[f:f + 0xa0], f))[:40]
    base = None; idxreg = None; limit = None; btab = None
    for (a, sz, mn, op) in ins:
        m = re.fullmatch(r'(add|sub) (?:r8d|edx|r9d), (0x[0-9a-f]+)', mn + ' ' + op) if mn in ('add', 'sub') else None
        if m:
            v = int(m.group(2), 16)
            base = (-v) & 0xffffffff if mn == 'add' else v
            if base > 0x7fffffff: base = None
            idxreg = 'r8'
        m2 = None
        m3 = re.fullmatch(r'(e\w\w|r\d+d), \[(?:r8|rdx|r9) - (0x[0-9a-f]+)\]', op) if mn == 'lea' else None
        mm = m2 or m3
        if mm: base = int(mm.group(2), 16); idxreg = mm.group(1)
        if base is not None and mn == 'cmp' and limit is None:
            p = op.split(', ')
            if len(p) == 2 and p[1].startswith('0x'): limit = int(p[1], 16)
        if mn == 'movzx' and 'byte ptr' in op and limit is not None:
            mb = re.search(r'\+ (0x[0-9a-f]+)\]', op)
            if mb: btab = int(mb.group(1), 16)
        if limit is not None:
            mt = SW_IDX.search(op)
            if mt and mn == 'mov':
                return base, limit, btab, int(mt.group(3), 16)
        if mn in ('ret', 'int3'): break
    return None
secondary = {}
for f in sorted(FUNC_STARTS):
    if f == HANDLER or not in_text(f): continue
    r = find_switch(f)
    if not r: continue
    base, limit, btab, dtab = r
    if limit > 0x1000: continue
    tg = []
    for v in range(limit + 1):
        idx = img[btab + v] if btab else v
        tg.append(int.from_bytes(img[dtab + idx * 4: dtab + idx * 4 + 4], 'little'))
    common = collections.Counter(tg).most_common(1)[0][0]
    real = [(base + v, t) for v, t in enumerate(tg) if t != common or len(set(tg)) == 1]
    if not real: continue
    hits = sum(1 for i, _ in real if i in server_ids)
    if hits >= max(1, 0.6 * len(real)):
        secondary[f] = real
for f, real in secondary.items():
    for i, t in real:
        if i in server_ids and i not in {x for v in cases.values() for x in v}:
            cases[t].append(i); case_source[t] = '0x%x' % (BASE + f)
print('secondary handlers', len(secondary), 'extra cases', sum(1 for s in case_source.values() if s != 'HandleGameMessage'), file=sys.stderr)
case_starts = set(cases)

def walk_case(start):
    """Recursive descent within HandleGameMessage from a case label."""
    todo, done, ins_out = [start], set(), []
    while todo:
        a = todo.pop()
        if a in done: continue
        steps = 0
        for (ia, sz, mn, op) in md.disasm_lite(img[a:a + 0x400], a):
            if ia in done: break
            if ia != start and ia in case_starts: break
            done.add(ia); ins_out.append((ia, sz, mn, op)); steps += 1
            if mn == 'ret' or mn == 'int3': break
            if mn.startswith('j') and op.startswith('0x'):
                t = int(op, 16)
                if mn == 'jmp':
                    if owner(t) == owner(start): todo.append(t)
                    break
                todo.append(t)
            elif mn == 'jmp': break
            if steps > 300: break
    ins_out.sort()
    return ins_out

# tail blocks shared by many cases are excluded
case_ins = {c: walk_case(c) for c in cases}
blk_count = collections.Counter(a for ins in case_ins.values() for (a, _, _, _) in ins)
handler_map = {}
for c, ids in cases.items():
    ins = [x for x in case_ins[c] if blk_count[x[0]] <= 3]
    ev, snd = fire_and_send_scan(None, ins)
    direct = [x for x in ev if x['fire'] in FIRE]
    callees = set()
    for (a, sz, mn, op) in ins:
        if mn == 'call' and op.startswith('0x'):
            o = owner(int(op, 16))
            if o is not None and o not in HUBS: callees.add(o)
        elif mn == 'jmp' and op.startswith('0x'):
            o = owner(int(op, 16))
            if o is not None and o != owner(c) and o not in HUBS: callees.add(o)
    reach = bfs(callees, MAX_DEPTH_HANDLER, HUBS)
    dispatch = any(c in reach and INTERACTION_DISPATCHER in calls.get(c, ()) and reach[c][0] <= 2 for c in reach) \
        or any(mn == 'call' and op == hex(INTERACTION_DISPATCHER) for (_, _, mn, op) in ins)
    events = {}
    for x in direct:
        events.setdefault(x['event'], dict(depth=0, via=[], sig=x['sig']))
    for f, (d, path) in reach.items():
        for x in ev_by_func.get(f, ()):
            cur = events.get(x['event'])
            if cur is None or cur['depth'] > d:
                events[x['event']] = dict(depth=d, via=['0x%x' % (BASE + p) for p in path], sig=x['sig'])
    # replies sent from the handler (e.g. acks)
    sends = {}
    for f, (d, path) in reach.items():
        for x in snd_by_func.get(f, ()):
            sends.setdefault(x['msg'], d)
    for x in snd:
        if x['fn'] in SEND: sends[x['msg']] = 0
    for i in ids:
        handler_map[i] = dict(case='0x%x' % (BASE + c), handler=case_source.get(c), interaction_dispatch=dispatch, callees=['0x%x' % (BASE + f) for f in sorted(callees)],
                              events=events, sends={str(k): v for k, v in sends.items()})

# ---------------------------------------------------------------- luaL_Reg tables
def is_ident_ptr(v):
    r = v - BASE
    if not (RLO <= r < RHI): return None
    s = cstr(r, 80)
    return s if s and re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*', s) else None

tables = []
for (slo, shi) in (sec['.rdata'], sec['.data']):
    a = slo - (slo % 8)
    while a < shi - 16:
        entries = []; p = a
        while p < shi - 16:
            n, fn = struct.unpack_from('<QQ', img, p)
            nm = is_ident_ptr(n)
            if nm and in_text(fn - BASE):
                entries.append((nm, fn - BASE)); p += 16
            else: break
        if (len(entries) >= 2 and struct.unpack_from('<Q', img, p)[0] == 0) or len(entries) >= 6:
            tables.append(dict(addr='0x%x' % (BASE + a), entries=entries)); a = p + 16
        else:
            a += 8

# code-registered functions: luaL_Reg arrays built on the stack
# (`lea rax,[rip+"Name"]; mov [rbp-x],rax; lea rax,[rip+fn]; mov [rbp-y],rax` ...), e.g. Guild methods
for p, ins in insns_by_func.items():
    entries = []; prev = None
    for (a_, sz, mn, op) in ins:
        if mn != 'lea': continue
        m = RIP.search(op)
        if not m: continue
        t = a_ + sz + (int(m.group(2), 16) * (1 if m.group(1) == '+' else -1))
        if prev is not None and in_text(t) and t in FUNC_STARTS:
            entries.append((prev, t)); prev = None; continue
        prev = is_ident_ptr(BASE + t) if RLO <= t < RHI else None
    if len(entries) >= 4:
        tables.append(dict(addr='code:0x%x' % (BASE + p), entries=entries))

lua_funcs = []
for t in tables:
    for (nm, fn) in t['entries']:
        f = owner(fn) or fn
        reach = bfs([f], MAX_DEPTH_LUA, HUBS)
        sends, evs = {}, {}
        for g, (d, path) in reach.items():
            for x in snd_by_func.get(g, ()):
                if x['msg'] not in sends or sends[x['msg']]['depth'] > d - 1:
                    sends[x['msg']] = dict(depth=d - 1, via=['0x%x' % (BASE + q) for q in path])
                if 'op' in x and sends[x['msg']]['depth'] == d - 1:
                    ops = sends[x['msg']].setdefault('ops', [])
                    if x['op'] not in ops: ops.append(x['op'])
            for x in ev_by_func.get(g, ()):
                if x['event'] not in evs or evs[x['event']] > d - 1:
                    evs[x['event']] = d - 1
        lua_funcs.append(dict(table=t['addr'], name=nm, fn='0x%x' % (BASE + fn),
                              sends={str(k): v for k, v in sends.items()}, events=evs))

# events fired anywhere (to tell "client-internal" from "never fired by C++")
fired_anywhere = collections.defaultdict(set)
for x in all_ev: fired_anywhere[x['event']].add('0x%x' % (BASE + x['func']))

out = dict(
    note='Generated by trace_client.py; addresses are image VAs of WildStar64.exe.',
    fire_helpers=['0x%x' % (BASE + f) for f in FIRE], send_helpers=['0x%x' % (BASE + f) for f in SEND],
    messages={str(k): v for k, v in msgs.items()},
    handlers={str(k): v for k, v in handler_map.items()},
    event_sigs={k: v.most_common(1)[0][0] for k, v in event_sigs.items()},
    event_fire_sites={k: sorted(v) for k, v in fired_anywhere.items()},
    undocumented_events=undocumented_events,
    lua_tables=[dict(addr=t['addr'], names=[n for n, _ in t['entries']]) for t in tables],
    lua_funcs=lua_funcs,
)
os.makedirs(os.path.dirname(OUT), exist_ok=True)
json.dump(out, open(OUT, 'w'), indent=1)
print('events with fire sites:', len(fired_anywhere), 'handlers:', len(handler_map),
      'handlers firing events:', sum(1 for h in handler_map.values() if h['events']),
      'lua tables:', len(tables), 'lua funcs:', len(lua_funcs),
      'lua funcs sending:', sum(1 for x in lua_funcs if x['sends']), file=sys.stderr)
