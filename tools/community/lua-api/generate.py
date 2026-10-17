#!/usr/bin/env python3
"""Generate the WildStar Lua UI API reference (Markdown + api.json).

Pure standard library; run with `python3 -I generate.py [--out DIR]`.

Inputs (environment variables, defaults shown in the code):
  WS_LUADOC        client LuaDocData/data.xml (the client's bundled API documentation)
  WS_UI_DIR        directory of the retail UI addons (.lua/.xml), scanned for usage only
  TRACE_JSON       output of trace_client.py   (server message -> Lua event, Lua fn -> client msg)
  INTERACTIONS_JSON output of trace_interactions.py (NPC interaction type -> open/close events)
  NOTES_DIR        hand-written notes (notes/*.json) about addons and feature flows
  OUT_DIR          output directory for the Markdown/JSON reference

Nothing from the client or the addons is copied except names, short signatures and the short
descriptions that ship in data.xml.
"""
import argparse, collections, glob, json, os, re, sys
DATA_HOME = os.path.join(os.environ.get('XDG_DATA_HOME') or os.path.expanduser('~/.local/share'), 'bezgelor')  # external inputs live here by default
import xml.etree.ElementTree as ET

HERE = os.path.dirname(os.path.abspath(__file__))
RE = os.path.expanduser(os.environ.get('WILDSTAR_RE') or os.path.join(DATA_HOME, 're'))
ap = argparse.ArgumentParser()
ap.add_argument('--luadoc', default=os.environ.get('WS_LUADOC', RE + '/data/ui_addons/UI/LuaDocData/data.xml'))
ap.add_argument('--ui-dir', default=os.environ.get('WS_UI_DIR', RE + '/data/ui_addons/UI'))
ap.add_argument('--trace', default=os.environ.get('TRACE_JSON', os.path.join(HERE, 'data', 'trace.json')))
ap.add_argument('--interactions', default=os.environ.get('INTERACTIONS_JSON', os.path.join(HERE, 'data', 'interactions.json')))
ap.add_argument('--lua-events', default=os.environ.get('LUA_EVENTS_JSON', os.path.join(HERE, 'data', 'lua_events.json')))
ap.add_argument('--notes', default=os.environ.get('NOTES_DIR', os.path.join(HERE, 'notes')))
def default_out():
    # Bezgelor layout: tools/community/lua-api -> docs/community/lua-api; standalone: tools/lua-api -> lua-api
    bz = os.path.join(HERE, '..', '..', '..', 'docs', 'community')
    return os.path.join(bz, 'lua-api') if os.path.isdir(bz) else os.path.join(HERE, '..', '..', 'lua-api')
ap.add_argument('--out', default=os.environ.get('OUT_DIR', default_out()))
args = ap.parse_args()
OUT = os.path.abspath(args.out)
os.makedirs(os.path.join(OUT, 'libraries'), exist_ok=True)
os.makedirs(os.path.join(OUT, 'addons'), exist_ok=True)

def clean(s, n=None):
    if not s: return ''
    s = re.sub(r'\s+', ' ', s).strip()
    if n and len(s) > n: s = s[:n - 1].rstrip() + '…'
    return s.replace('|', '\\|')

def slug(s): return re.sub(r'[^a-z0-9]+', '-', s.lower()).strip('-')
def truthy(e, a): return e.get(a) == 'true'

# =========================================================================== docs model
root = ET.parse(args.luadoc).getroot()

def parse_items(el):
    out = []
    for it in el.findall('Item'):
        out.append(dict(name=it.get('Name'), type=it.get('Type') or '', desc=clean(it.get('Desc'), 300),
                        array=truthy(it, 'Array')))
    return out

def parse_callable(el, kind):
    d = dict(name=el.get('Name'), kind=kind, desc=clean(el.get('Desc'), 600),
             remarks=clean(el.get('Remarks'), 300), dev_note=clean(el.get('InternalNotes'), 240),
             flags=[f for f in ('Deprecated', 'Deleted', 'NotImplemented', 'DevOnly', 'Incomplete', 'NotTested', 'NotStandard')
                    if truthy(el, f)],
             params=[dict(name=p.get('Name'), type=p.get('Type') or '', desc=clean(p.get('Desc'), 300),
                          default=p.get('Default'), array=truthy(p, 'Array'), fields=parse_items(p))
                     for p in el.findall('Param')],
             returns=[dict(type=r.get('Type') or '', desc=clean(r.get('Desc'), 300), array=truthy(r, 'Array'),
                           fields=parse_items(r)) for r in el.findall('ReturnValue')])
    return d

entities = collections.OrderedDict()
KIND = {'Library': 'library', 'Object': 'object', 'WindowControl': 'window control'}
for tag in ('Library', 'Object', 'WindowControl'):
    for e in root.findall(tag):
        name = e.get('Name')
        ent = dict(name=name, kind=KIND[tag], desc=clean(e.get('Desc'), 600), prefix=e.get('Prefix') or '',
                   parent=e.get('Parent') or '', flags=[f for f in ('Deprecated', 'DevOnly', 'Incomplete') if truthy(e, f)],
                   functions=[parse_callable(f, 'function') for f in e.findall('Function')],
                   methods=[parse_callable(f, 'method') for f in e.findall('Method')],
                   events=[parse_callable(f, 'event') for f in e.findall('Event')],
                   enumsets=[dict(name=s.get('Name'), desc=clean(s.get('Desc'), 200),
                                  values=[dict(name=v.get('Name'), desc=clean(v.get('Desc'), 160)) for v in s.findall('Enum')])
                             for s in e.findall('EnumSet')],
                   constants=[c.get('Name') for c in e.findall('ApolloConstant')])
        entities[name] = ent
g = root.find('Global')
entities['Global'] = dict(name='Global', kind='global', desc='Global functions available to every addon, and the global event namespace.',
                          prefix='', parent='', flags=[], functions=[parse_callable(f, 'function') for f in g.findall('Function')],
                          methods=[], events=[], enumsets=[], constants=[])
global_events = [parse_callable(f, 'event') for f in g.findall('Event')]

# libraries the shipped addons use but the bundled docs omit (newer than the docs): synthesize entries
def _undoc_fn(name):
    return dict(name=name, kind='function', desc='', remarks='', dev_note='', flags=['Undocumented'], params=[], returns=[])
_lib_use = collections.defaultdict(set)
for _p in glob.glob(os.path.join(args.ui_dir, '**', '*.lua'), recursive=True):
    try: _src = open(_p, encoding='utf-8', errors='replace').read()
    except OSError: continue
    for _lib, _fn in re.findall(r'\b([A-Z]\w*Lib)\.([A-Za-z_]\w*)\s*\(', _src): _lib_use[_lib].add(_fn)
UNDOC_LIBS = set()
for _lib, _fns in sorted(_lib_use.items()):
    if _lib in entities or len(_fns) < 2: continue
    UNDOC_LIBS.add(_lib)
    entities[_lib] = dict(name=_lib, kind='library', desc='Not in the client\'s bundled docs, which predate this library. Function names come from '
                          'shipped addon usage and the client\'s Lua registration table; signatures are not documented.',
                          prefix='', parent='', flags=['Undocumented'], functions=[_undoc_fn(f) for f in sorted(_fns)],
                          methods=[], events=[], enumsets=[], constants=[])

# all events: name -> record (owner = entity name or 'Global')
events = collections.OrderedDict()
for ev in global_events:
    ev['owner'] = 'Global'; events.setdefault(ev['name'], ev)
for en, ent in entities.items():
    for ev in ent['events']:
        ev['owner'] = en; events.setdefault(ev['name'], ev)

# =========================================================================== addon scan
UI = args.ui_dir
toc_dirs = sorted(os.path.relpath(os.path.dirname(p), UI) for p in glob.glob(os.path.join(UI, '**', 'toc.xml'), recursive=True))
def addon_of(path):
    rel = os.path.relpath(path, UI)
    best = None
    for d in toc_dirs:
        if rel.startswith(d + os.sep) and (best is None or len(d) > len(best)): best = d
    return best or ('(loose) ' + rel)

def strip_lua_comments(src):
    src = re.sub(r'--\[(=*)\[.*?\]\1\]', '', src, flags=re.S)
    return re.sub(r'--[^\n]*', '', src)

ent_names = set(entities) - {'Global'}
call_re = re.compile(r'\b(' + '|'.join(sorted(map(re.escape, ent_names), key=len, reverse=True)) + r')\.([A-Za-z_]\w*)\s*\(')
method_re = re.compile(r':([A-Za-z_]\w*)\s*\(')
global_fn_names = {f['name'] for f in entities['Global']['functions']}
gcall_re = re.compile(r'(?<![\.:\w])(' + '|'.join(sorted(map(re.escape, global_fn_names), key=len, reverse=True)) + r')\s*\(')
reg_re = re.compile(r'RegisterEventHandler\(\s*"([A-Za-z0-9_]+)"')
fire_re = re.compile(r'Event_FireGenericEvent\(\s*"([A-Za-z0-9_]+)"')
xml_ev_re = re.compile(r'<Event\s+Name="([A-Za-z0-9_]+)"')

# method name -> owning entities (objects, window controls, library methods)
method_owners = collections.defaultdict(set)
for en, ent in entities.items():
    for m in ent['methods']: method_owners[m['name']].add(en)
window_methods = {m['name'] for m in entities.get('Window', {}).get('methods', [])}
def method_owner(name):
    o = method_owners.get(name)
    if not o: return None
    if name in window_methods: return 'Window'
    return next(iter(o)) if len(o) == 1 else None

addons = collections.OrderedDict()
def A(key):
    if key not in addons:
        addons[key] = dict(key=key, files=[], calls=collections.Counter(), events=collections.Counter(),
                           fires=collections.Counter(), window_events=collections.Counter(), lua_lines=0)
    return addons[key]
for d in toc_dirs: A(d)
for path in sorted(glob.glob(os.path.join(UI, '**', '*.lua'), recursive=True) + glob.glob(os.path.join(UI, '**', '*.xml'), recursive=True)):
    rel = os.path.relpath(path, UI)
    if rel.startswith('LuaDocData'): continue
    key = addon_of(path)
    if path.endswith('.xml') and key.startswith('(loose)'): continue
    try: src = open(path, encoding='utf-8', errors='replace').read()
    except OSError: continue
    a = A(key); a['files'].append(os.path.relpath(path, os.path.join(UI, key)) if not key.startswith('(loose)') else rel)
    if path.endswith('.xml'):
        if os.path.basename(path).lower() != 'toc.xml':
            a['window_events'].update(xml_ev_re.findall(src))
        continue
    a['lua_lines'] += src.count('\n')
    code = strip_lua_comments(src)
    for lib, fn in call_re.findall(code): a['calls'][(lib, fn)] += 1
    for fn in gcall_re.findall(code): a['calls'][('Global', fn)] += 1
    for m in method_re.findall(code):
        o = method_owner(m)
        if o: a['calls'][(o, m)] += 1
    a['events'].update(reg_re.findall(src))
    a['fires'].update(fire_re.findall(code))
addons = collections.OrderedDict((k, v) for k, v in addons.items() if v['files'])

# usage indexes
fn_usage = collections.defaultdict(collections.Counter)    # (ent, fn) -> addon -> n
ev_registered = collections.defaultdict(collections.Counter)
ev_fired_by_addon = collections.defaultdict(collections.Counter)
for k, a in addons.items():
    for key, n in a['calls'].items(): fn_usage[key][k] += n
    for e, n in a['events'].items(): ev_registered[e][k] += n
    for e, n in a['fires'].items(): ev_fired_by_addon[e][k] += n

# =========================================================================== binary trace
trace = json.load(open(args.trace)) if os.path.exists(args.trace) else None
inter = json.load(open(args.interactions)) if os.path.exists(args.interactions) else []
MSG = {int(k): v for k, v in (trace or {}).get('messages', {}).items()}
def mname(i):
    m = MSG.get(int(i)); n = m['name'] if m and m['name'] else ''
    return n or 'Msg_0x%03X' % int(i)
def mref(i): return '`%s` (0x%03X)' % (mname(i), int(i))

# Lua registration tables -> doc entity
table_owner = {}
USED_NAMES = collections.defaultdict(set)
for (en_, fn_) in fn_usage: USED_NAMES[en_].add(fn_)
if trace:
    for tb in trace['lua_tables']:
        names = set(tb['names']) - {'is', 'new', 'Is', 'New'}
        names = {n for n in names if not n.startswith('__')}
        if not names: continue
        best, bov = None, 0
        for en, ent in entities.items():
            doc_names = {f['name'] for f in ent['functions']} | {m['name'] for m in ent['methods']} | USED_NAMES.get(en, set())
            ov = len(doc_names & names) + (0.5 if en in UNDOC_LIBS and doc_names & names else 0)
            if ov > bov: best, bov = en, ov
        if best and (bov >= 3 and bov / len(names) >= 0.3 or bov / len(names) >= 0.6):
            table_owner[tb['addr']] = best
lua_trace = collections.defaultdict(lambda: dict(sends={}, events={}, ops={}))   # (ent, name) -> merged
GUILD_OPS = {}
_gop = os.path.expanduser(os.environ.get('NF_GUILD_OPERATIONS') or os.path.join(DATA_HOME, 'nexusforever', 'Source', 'NexusForever.Game.Static', 'Guild', 'GuildOperation.cs'))
if os.path.exists(_gop):
    for m in re.finditer(r'(\w+)\s*=\s*(\d+)', open(_gop).read()): GUILD_OPS[int(m.group(2))] = m.group(1)
def ops_text(ops):
    return ', '.join('op %d%s' % (o, (' ' + GUILD_OPS[o]) if o in GUILD_OPS else '') for o in sorted(ops))
undocumented_fns = collections.defaultdict(set)
if trace:
    for lf in trace['lua_funcs']:
        en = table_owner.get(lf['table'])
        if not en: continue
        rec = lua_trace[(en, lf['name'])]
        for k, v in lf['sends'].items():
            if k not in rec['sends'] or rec['sends'][k] > v['depth']: rec['sends'][k] = v['depth']
            if v.get('ops'): rec['ops'].setdefault(k, set()).update(v['ops'])
        for e, d in lf['events'].items():
            if e not in rec['events'] or rec['events'][e] > d: rec['events'][e] = d
        doc_names = {f['name'] for f in entities[en]['functions']} | {m['name'] for m in entities[en]['methods']}
        if lf['name'] not in doc_names and not lf['name'].startswith('__') and lf['name'] not in ('is', 'new'):
            if en in UNDOC_LIBS: entities[en]['functions'].append(_undoc_fn(lf['name']))
            else: undocumented_fns[en].add(lf['name'])
for _lib in UNDOC_LIBS: entities[_lib]['functions'].sort(key=lambda f: f['name'])
# documented libraries: add functions the addons call (or the client registers) that the docs omit
addon_only_undoc = collections.defaultdict(set)
for (en, fn) in list(fn_usage):
    if en in entities and en not in UNDOC_LIBS:
        doc_names = {f['name'] for f in entities[en]['functions']} | {m['name'] for m in entities[en]['methods']}
        if fn not in doc_names: addon_only_undoc[en].add(fn)
for en in set(undocumented_fns) | set(addon_only_undoc):
    for fn in sorted(undocumented_fns.get(en, set()) | addon_only_undoc.get(en, set())):
        if not any(f['name'] == fn for f in entities[en]['functions']):
            entities[en]['functions'].append(_undoc_fn(fn))
    undocumented_fns[en] = undocumented_fns.get(en, set()) | addon_only_undoc.get(en, set())

# event -> server messages (from handler cases)
ev_server = collections.defaultdict(list)    # event -> [(msgid, depth)]
dispatch_msgs = []
if trace:
    for k, h in trace['handlers'].items():
        if h.get('interaction_dispatch'): dispatch_msgs.append(int(k))
        for e, v in h['events'].items(): ev_server[e].append((int(k), v['depth']))
for e in ev_server: ev_server[e].sort(key=lambda x: (x[1], x[0]))
ev_interaction = collections.defaultdict(list)   # event -> [(type, nf_name, 'open'|'close')]
for r in inter:
    for e in r.get('open', []): ev_interaction[e].append((r['type'], r['nf_name'], 'open'))
    for e in r.get('close', []): ev_interaction[e].append((r['type'], r['nf_name'], 'close'))
ev_lua_fired = collections.defaultdict(list)     # event -> [(ent.fn, depth)] fired synchronously by a Lua API call
for (en, fn), rec in lua_trace.items():
    for e, d in rec['events'].items():
        if d <= 1: ev_lua_fired[e].append(('%s.%s' % (en, fn), d))
fire_sites = (trace or {}).get('event_fire_sites', {})
SIG_LEGEND = {'i': 'Integer', 'U': 'Unit', 'S': 'String', 's': 'String', 'b': 'Boolean', 'f': 'Float', 'O': 'Item',
              'o': 'Item', 'M': 'Spell', 'p': 'PathMission', 'T': 'Table', 'Q': 'Quest', 'v': 'Vector3',
              'd': 'CommodityOrder', 'D': 'ItemAuction', 'H': 'ChatChannel', 'Z': 'Guild', 'm': 'Money',
              'N': 'PublicEvent', 'n': 'PublicEventObjective', 'G': 'GalacticArchiveArticle', 'g': 'GalacticArchiveEntry',
              '$': 'Challenge', 'h': 'HexGroups', 'P': 'PathEpisode', 'a': 'Achievement', '#': 'SoldierEvent',
              'R': 'GenericMapNode', '&': 'PetCustomization', 'F': 'userdata'}
sigs = (trace or {}).get('event_sigs', {})
def sig_text(s):
    if s is None: return None
    if s == '': return '`()` (no arguments)'
    return '`%s` → (%s)' % (s, ', '.join(SIG_LEGEND.get(c, '?' + c) for c in s))

DOC2SIG = {'integer': 'i', 'unit': 'U', 'string': 'S', 'boolean': 'b', 'float': 'f', 'item': 'Oo', 'table': 'T', 'guild': 'Z',
           'spell': 'M', 'quest': 'Q', 'publicevent': 'N', 'pathmission': 'p', 'itemauction': 'D', 'commodityorder': 'd',
           'achievement': 'a', 'challenge': '$', 'money': 'm', 'vector3': 'v'}
def sig_mismatch(e):
    rec = events.get(e); sg = sigs.get(e)
    if rec is None or sg is None or not rec['params']: return None
    ps = rec['params']
    if sg == 'T' and len(ps) > 1: return 'the client passes a single table; the documented parameters are presumably its fields'
    if len(ps) != len(sg): return 'docs list %d parameter%s, client passes %d' % (len(ps), 's' * (len(ps) != 1), len(sg))
    for p, c in zip(ps, sg):
        t = (p['type'] or '').lower()
        exp = 'i' if ('codeenum' in t or t == 'integer') else DOC2SIG.get(t)
        if exp and c not in exp: return 'parameter `%s` is documented as %s but the client passes %s' % (p['name'], p['type'], SIG_LEGEND.get(c, c))
    return None

# naming inference: event name equals / is contained in a server message name
srv_names = {i: m['name'] for i, m in MSG.items() if m['name'].startswith('Server')}
def camel_tokens(s):
    return [t.lower() for t in re.findall(r'[A-Z]+(?![a-z])|[A-Z]?[a-z]+|\d+', s)]
srv_tokens = {i: set(camel_tokens(n[6:])) for i, n in srv_names.items()}
def infer_from_name(e):
    """Name-only inference: same word set (any order), or one name contained in the other (>= 8 chars)."""
    el = e.lower(); et = set(camel_tokens(e)) - {'ui', 'update', 'updated', 'result', 'results'}
    hits = []
    for i, n in srv_names.items():
        core = n[6:].lower()
        mt = srv_tokens[i] - {'update', 'updated', 'result', 'results'}
        if core == el or (len(el) >= 10 and len(core) >= 8 and (el in core or core in el)) or (len(et) >= 2 and et == mt):
            hits.append(i)
    return sorted(hits)[:4]

LUA_EVENT_ROWS = {}
if os.path.exists(args.lua_events):
    for r in json.load(open(args.lua_events)).get('rows', []): LUA_EVENT_ROWS.setdefault(r['event'], r)
QUEST_LUA_EVENT_MSG = next((i for i, m in MSG.items() if m['name'] == 'ServerQuestLuaEvent'), 0x359)

all_event_names = set(events) | set(ev_registered) | set(fire_sites) | set(ev_fired_by_addon)
def event_source(e):
    """Classify how an event is triggered. Returns (confidence, text, server_msgs)."""
    if e in ev_server:
        lst = ev_server[e]
        best = min(d for _, d in lst)
        conf = 'traced (direct)' if best <= 1 else 'traced (indirect)'
        return conf, lst
    if e in ev_interaction:
        return 'client (NPC interaction)', []
    if e in LUA_EVENT_ROWS:
        return 'server (ServerQuestLuaEvent by id)', [(QUEST_LUA_EVENT_MSG, None)]
    inf = infer_from_name(e) if e not in ev_fired_by_addon or e in fire_sites else []
    if e in fire_sites and inf: return 'inferred from naming', [(i, None) for i in inf]
    if e in fire_sites: return 'client-internal', []
    if e in ev_fired_by_addon: return 'addon (Lua generic event)', []
    if inf: return 'inferred from naming', [(i, None) for i in inf]
    return 'unknown', []

# =========================================================================== notes
notes = dict(addons={}, features={})
for p in sorted(glob.glob(os.path.join(args.notes, '*.json'))):
    try: d = json.load(open(p))
    except (OSError, ValueError) as ex:
        print('warning: bad notes file', p, ex, file=sys.stderr); continue
    for k, v in d.get('addons', {}).items(): notes['addons'].setdefault(k, v)
    for k, v in d.get('features', {}).items(): notes['features'].setdefault(k, v)

# =========================================================================== helpers for markdown
def ent_page(en): return 'libraries/%s.md' % en
def fn_anchor(kind, name): return ('m-' if kind == 'method' else 'fn-') + slug(name)
def ev_anchor(name): return 'ev-' + slug(name)
def ev_bucket(name):
    c = name[0].upper()
    return c if c.isalpha() else 'other'
def ev_path(name): return 'events/%s.md#%s' % (ev_bucket(name), ev_anchor(name))
def addon_page(k): return 'addons/%s.md' % k.replace('/', '-').replace(' ', '_')
def link_addon(k, pre=''):
    if k.startswith('(loose)'): return '`%s`' % k[8:]
    return '[%s](%s%s)' % (k, pre, addon_page(k))
def sep(en, kind): return ':' if kind == 'method' else '.'

def signature(en, f):
    ps = ', '.join(('%s' % p['name']) + ('?' if p.get('default') else '') for p in f['params'] if p['name'])
    rs = ', '.join((r['type'] or '?') + ('[]' if r['array'] else '') for r in f['returns'])
    owner = '' if en == 'Global' else en + sep(en, f['kind'])
    return '%s%s(%s)%s' % (owner, f['name'], ps, (' → ' + rs) if rs else '')

def usage_line(key, pre='../', limit=12):
    u = fn_usage.get(key)
    if not u: return None
    tot = sum(u.values())
    parts = ['%s (%d)' % (link_addon(k, pre), n) for k, n in u.most_common(limit)]
    more = ' …and %d more' % (len(u) - limit) if len(u) > limit else ''
    return '%d call site%s in %d addon%s: %s%s' % (tot, 's' * (tot != 1), len(u), 's' * (len(u) != 1), ', '.join(parts), more)

def fields_md(fields, indent='  '):
    return [indent + '- `%s`%s %s%s' % (it['name'], (' *' + it['type'] + ('[]' if it['array'] else '') + '*') if it['type'] else '',
                                        '— ' if it['desc'] else '', it['desc']) for it in fields]

def callable_md(en, f, pre='../'):
    L = ['<a id="%s"></a>' % fn_anchor(f['kind'], f['name']), '### %s' % f['name'], '', '`%s`' % signature(en, f), '']
    if f['flags']: L += ['*Docs flags:* ' + ', '.join(f['flags']), '']
    if f['desc']: L += [f['desc'], '']
    if f['params']:
        L += ['| Parameter | Type | Description |', '|---|---|---|']
        for p in f['params']:
            t = (p['type'] or '') + ('[]' if p['array'] else '')
            d = p['desc'] + (' (default: `%s`)' % clean(p['default'], 40) if p.get('default') else '')
            if p['fields']: d += ' Fields: ' + '; '.join('`%s` %s' % (x['name'], x['type']) for x in p['fields'][:20])
            L.append('| `%s` | %s | %s |' % (p['name'], t, d))
        L.append('')
    if f['returns']:
        for r in f['returns']:
            L.append('**Returns** *%s%s*%s' % (r['type'] or '?', '[]' if r['array'] else '', (' — ' + r['desc']) if r['desc'] else ''))
            if r['fields']: L += fields_md(r['fields'][:60])
        L.append('')
    if f.get('remarks'): L += ['*Remarks:* ' + f['remarks'], '']
    if f.get('dev_note'): L += ['*Developer note (from the docs):* ' + f['dev_note'], '']
    tr = lua_trace.get((en, f['name']))
    if tr and (tr['sends'] or tr['events']):
        bits = []
        def snd_txt(k, d):
            return '%s%s%s' % (mref(k), (' with ' + ops_text(tr['ops'][k])) if k in tr['ops'] else '', '' if d <= 1 else ' (%d calls deep)' % d)
        near = sorted((x for x in tr['sends'].items() if x[1] <= 2), key=lambda x: x[1])
        far = sorted((x for x in tr['sends'].items() if x[1] > 2), key=lambda x: x[1])
        if near: bits.append('sends ' + ', '.join(snd_txt(k, d) for k, d in near))
        if far: bits.append('deeper shared call paths (3–4 calls, often conditional or unrelated side effects) also reach ' + ', '.join(mref(k) for k, _ in far))
        evs = sorted((x for x in tr['events'].items() if x[1] <= 1), key=lambda x: x[1])[:8]
        if evs: bits.append('fires ' + ', '.join('[%s](%s%s)' % (e, pre, ev_path(e)) for e, _ in evs))
        if bits: L += ['*Client binary trace:* ' + '; '.join(bits) + '.', '']
    u = usage_line((en, f['name']), pre)
    L += ['*Used by shipped addons:* ' + (u or 'not called by any shipped addon') + '.', '']
    return L

# =========================================================================== feature model
FEATURES = [
    ('mail', 'Mail', ['MailSystemLib'], ['Mail'], ['Mail'], ['Mail']),
    ('housing', 'Housing', ['HousingLib', 'Residence', 'Decor', 'HousingPlot'], ['Housing', 'Decor', 'Residence', 'Neighbor', 'Plug', 'CommunityRe', 'CommunityRegistrar'], ['Housing'], ['Housing', 'HousingAlerts', 'NeighborList']),
    ('guilds', 'Guilds, circles, warparties, arena teams and communities', ['GuildLib', 'GuildTypeLib', 'Guild', 'RecruitmentGuildTypeLib'], ['Guild', 'Circle', 'WarParty', 'Warparty', 'ArenaTeam', 'Recruitment'], ['Guild', 'Recruitment'], ['Guild', 'GuildAlerts', 'GuildBank', 'GuildContentInfo', 'GuildContentPerks', 'GuildContentRoster', 'GuildDesigner', 'GuildRegistration', 'Communities', 'Warparty', 'WarpartyBank', 'ArenaTeam', 'Circles']),
    ('crafting', 'Crafting and tradeskills', ['CraftingLib'], ['Craft', 'Tradeskill', 'Schematic', 'Runecraft', 'Engraving', 'MasterCraftsman'], ['Craft', 'Tradeskill'], ['Crafting', 'CraftingGrid', 'CraftingResume', 'CraftingSummaryScreen', 'Tradeskills', 'TradeskillTrainer', 'MasterCraftsman', 'Runecrafting', 'RuneSets']),
    ('marketplace', 'Marketplace: commodity exchange, auction house, CREDD exchange', ['MarketplaceLib', 'CommodityOrder', 'ItemAuction', 'CREDDExchangeLib', 'CREDDExchangeOrder'], ['Commodity', 'Auction', 'Marketplace', 'CREDD'], ['Commodity', 'Auction', 'Credd', 'Marketplace'], ['MarketplaceAuction', 'MarketplaceCommodity', 'MarketplaceCREDD', 'MarketplaceListings']),
    ('matchmaking', 'Matchmaking, PvP and instances', ['MatchingGame', 'MatchingGameLib', 'MatchMakingLib', 'LeaderboardLib'], ['Matching', 'MatchMaking', 'Match', 'Pvp', 'PvP', 'Warplot', 'Battleground', 'InstanceGameMode', 'RoleCheck'], ['Matching', 'Pvp', 'Warplot', 'Battleground', 'Arena', 'InstanceSettings'], ['MatchMaker', 'MatchTracker', 'PvPKillBoard', 'Warplots', 'InstanceSettings', 'Leaderboards', 'DungeonMedals']),
    ('duels', 'Duels', [], ['Duel'], ['Duel'], ['MatchMaker']),
    ('storefront', 'Storefront (in-game store)', ['StorefrontLib'], ['Store', 'Storefront', 'Loyalty', 'Gacha', 'Premium'], ['Store', 'Storefront', 'Premium', 'Lockbox'], ['ProtectedAddons/Storefront', 'ProtectedAddons/Gacha']),
    ('account_items', 'Account items, currencies and entitlements', ['AccountItemLib'], ['Account', 'Entitlement', 'ServiceToken', 'CREDDRedeem', 'Wallet'], ['Account', 'Entitlement', 'Credd', 'Pending'], ['ProtectedAddons/AccountInventory', 'AccountInventory', 'ServiceTokenConfirmation']),
    ('costumes', 'Costumes, mannequins and dyes', ['CostumesLib', 'Costume'], ['Costume', 'Mannequin', 'Dye'], ['Costume', 'Mannequin', 'Dye'], ['Costumes']),
    ('achievements', 'Achievements', ['AchievementsLib', 'Achievement'], ['Achievement'], ['Achievement'], ['Achievements']),
    ('challenges', 'Challenges', ['ChallengesLib', 'Challenges'], ['Challenge'], ['Challenge'], ['Challenges']),
    ('contracts', 'Contracts', ['ContractsLib', 'Contract'], ['Contract'], ['Contract'], ['Contracts', 'ContractTracker']),
    ('reward_track', 'Reward tracks, reward rotations and daily login', ['RewardTrackLib', 'RewardTrack'], ['RewardTrack', 'RewardRotation', 'DailyLogin'], ['RewardTrack', 'RewardRotation', 'DailyLogin'], ['WelcomeWindow']),
    ('public_events', 'Public events', ['PublicEvent', 'PublicEventObjective', 'PublicEventsLib'], ['PublicEvent'], ['PublicEvent'], ['PublicEventStats', 'PubliceventTracker', 'PublicEventVote']),
    ('loot', 'Loot: need vs greed, master loot, loot confirmation', [], ['Loot', 'MasterLoot'], ['Loot'], ['NeedVsGreed', 'MasterLoot', 'LootConfirm', 'LootNotificationWindow', 'RaidFrameMasterLoot']),
    ('friends', 'Friends, account friends and ignore list', ['FriendshipLib'], ['Friend'], ['Friendship'], ['FriendsList', 'SocialPanel']),
    ('groups', 'Groups and raids', ['GroupLib'], ['Group', 'ReadyCheck', 'Mentor'], ['Group'], ['GroupFrame', 'RaidFrameBase', 'RaidFrameReady', 'RaidFrameLeaderOptions']),
    ('trading', 'Player-to-player trading', ['P2PTrading'], ['P2PTrad', 'Trade'], ['P2PTrading'], ['Trading']),
    ('vendor', 'Vendors and buyback', [], ['Vendor', 'Buyback'], ['Vendor', 'Buyback'], ['Vendor']),
    ('quests_dialog', 'NPC dialog and quests', ['QuestLib', 'Quest', 'Episode', 'DialogSys', 'DialogResponse'], ['Quest', 'Dialog', 'Episode'], ['Quest', 'Dialog'], ['Dialog', 'QuestLog', 'QuestTracker']),
    ('character_progression', 'Character progression: titles, paths, AMPs, primal matrix', ['PlayerPathLib', 'CharacterTitle', 'AbilityBook'], ['Path', 'Title', 'Amp', 'PrimalMatrix', 'Ability'], ['Path', 'Title', 'Amp', 'PrimalMatrix'], ['PlayerPath', 'PathFrame', 'AbilityAMPs', 'PrimalMatrix', 'Character']),
]
FEATURE_GAMELIB_KW = {'duels': ['Duel'], 'loot': ['Loot', 'MasterLoot'], 'vendor': ['Vendor', 'Buyback', 'SellJunk'],
                      'matchmaking': ['Pvp', 'Instance', 'Warplot'], 'storefront': ['Store'], 'account_items': ['CREDD', 'Account']}

def kw_match(name, kws):
    return any(re.search(r'(^|[a-z_])' + re.escape(k), name) or name.startswith(k) for k in kws)

def feature_events(feat):
    key, title, libs, ekw, mkw, adds = feat
    s = set(e for e in all_event_names if kw_match(e, ekw))
    for en in libs:
        if en in entities: s.update(ev['name'] for ev in entities[en]['events'])
    return sorted(s)

def feature_messages(feat):
    key, title, libs, ekw, mkw, adds = feat
    return sorted(i for i, m in MSG.items() if m['name'] and kw_match(m['name'][6:] if m['name'].startswith(('Server', 'Client')) else m['name'], mkw))

def event_lib_assoc():
    """Associate global events with library pages: keyword match per feature + events fired by the lib."""
    assoc = collections.defaultdict(set)
    for feat in FEATURES:
        evs = feature_events(feat)
        for en in feat[2]: assoc[en].update(evs)
        if feat[0] in FEATURE_GAMELIB_KW: assoc['GameLib'].update(evs)
    for (en, fn), rec in lua_trace.items():
        for e, d in rec['events'].items():
            if d <= 1: assoc[en].add(e)
    return assoc
EV_ASSOC = event_lib_assoc()

# =========================================================================== write library pages
def w(path, lines):
    with open(os.path.join(OUT, path), 'w') as f: f.write('\n'.join(lines).rstrip() + '\n')

def ev_short(e, pre='../'):
    rec = events.get(e)
    conf, lst = event_source(e)
    srv = ''
    if lst and conf.startswith('traced'):
        srv = ', '.join(mname(i) for i, _ in lst[:3]) + (' …' if len(lst) > 3 else '')
    elif e in ev_interaction:
        srv = 'NPC interaction ' + ', '.join('%s %s' % (n, k) for _, n, k in ev_interaction[e][:2])
    elif lst:
        srv = '(inferred) ' + ', '.join(mname(i) for i, _ in lst[:2])
    desc = clean(rec['desc'], 140) if rec else '*(not in the client docs)*'
    return '| [%s](%s%s) | %s | %s | %s |' % (e, pre, ev_path(e), desc, conf, srv)

lib_counts = []
for en, ent in entities.items():
    L = ['# %s' % en, '', '[← Index](../index.md) · [Events](../events.md) · [Server feature guide](../server-feature-guide.md)', '']
    L += ['*Kind:* %s%s%s' % (ent['kind'], ('; instance prefix `%s`' % ent['prefix']) if ent['prefix'] else '',
                              ('; inherits ' + ent['parent']) if ent['parent'] else ''), '']
    if ent['flags']: L += ['*Flags:* ' + ', '.join(ent['flags']), '']
    if ent['desc']: L += [ent['desc'], '']
    tot_calls = sum(sum(fn_usage.get((en, f['name']), {}).values()) for f in ent['functions'] + ent['methods'])
    users = set()
    for f in ent['functions'] + ent['methods']: users.update(fn_usage.get((en, f['name']), {}).keys())
    L += ['| Functions | Methods | Events (own) | Enum sets | Addon call sites | Addons using it |', '|---|---|---|---|---|---|',
          '| %d | %d | %d | %d | %d | %d |' % (len(ent['functions']), len(ent['methods']), len(ent['events']), len(ent['enumsets']), tot_calls, len(users)), '']
    lib_counts.append((en, ent['kind'], len(ent['functions']), len(ent['methods']), len(ent['events']), tot_calls, len(users)))
    # contents
    if ent['functions']:
        L += ['## Functions', '', ' · '.join('[%s](#%s)' % (f['name'], fn_anchor('function', f['name'])) for f in ent['functions']), '']
    if ent['methods']:
        L += ['## Methods', '', ' · '.join('[%s](#%s)' % (f['name'], fn_anchor('method', f['name'])) for f in ent['methods']), '']
        L += ['*Method usage counts attribute `obj:Method(...)` calls in addons to this type only when the method name is unique to it '
              '(or defined on the base `Window`), so counts for common names are omitted.*', '']
    if ent['events']:
        L += ['## Events fired by this %s' % ent['kind'], '', '| Event | Description | Trigger confidence | Server message / trigger |', '|---|---|---|---|']
        L += [ev_short(e['name']) for e in ent['events']]
        L.append('')
    rel = sorted(EV_ASSOC.get(en, set()) - {e['name'] for e in ent['events']})
    if rel:
        L += ['## Related global events', '', 'The client documents most events in a single global namespace. These are associated with %s '
              'by name or because one of its functions fires them in the client binary.' % en, '',
              '| Event | Description | Trigger confidence | Server message / trigger |', '|---|---|---|---|']
        L += [ev_short(e) for e in rel]
        L.append('')
    if ent['functions']:
        L += ['## Function reference', '']
        for f in ent['functions']: L += callable_md(en, f)
    if ent['methods']:
        L += ['## Method reference', '']
        for f in ent['methods']: L += callable_md(en, f)
    if ent['events']:
        L += ['## Event reference', '', 'Full entries (registering addons, server trace) are in [events.md](../events.md).', '']
        for e in ent['events']:
            L += ['<a id="%s"></a>' % ev_anchor(e['name']), '### %s' % e['name'], '']
            if e['desc']: L += [e['desc'], '']
            for p in e['params']: L.append('- `%s` *%s* %s' % (p['name'], p['type'], p['desc']))
            L += ['', '[Full entry →](../%s)' % ev_path(e['name']), '']
    if undocumented_fns.get(en):
        L += ['## Undocumented functions', '',
              'These names are missing from the bundled docs but appear in the client binary\'s Lua registration table for %s or are called by shipped addons. '
              'They are listed in the function reference with the *Undocumented* flag; signatures are unknown, so check shipped addon usage.' % en, '',
              ', '.join('[`%s`](#%s)' % (n, fn_anchor('function', n)) for n in sorted(undocumented_fns[en])), '']
    if ent['enumsets']:
        L += ['## Enumerations', '']
        for s in ent['enumsets']:
            L += ['- **%s.%s**%s: %s' % (en, s['name'], (' — ' + s['desc']) if s['desc'] else '',
                                          ', '.join('`%s`' % v['name'] for v in s['values']))]
        L.append('')
    if ent['constants']:
        L += ['## Constants', '', ', '.join('`%s`' % c for c in ent['constants']), '']
    w(ent_page(en), L)

# =========================================================================== events.md
def event_entry(e, pre='../'):
    rec = events.get(e)
    L = ['<a id="%s"></a>' % ev_anchor(e), '### %s' % e, '']
    if rec is None: L += ['*Not in the client\'s bundled docs.*', '']
    else:
        meta = []
        if rec['owner'] != 'Global': meta.append('documented under [%s](%s%s#%s)' % (rec['owner'], pre, ent_page(rec['owner']), ev_anchor(e)))
        if rec['flags']: meta.append('flags: ' + ', '.join(rec['flags']))
        if meta: L += ['*' + '; '.join(meta) + '*', '']
        if rec['desc']: L += [rec['desc'], '']
        if rec['params']:
            L += ['| Parameter | Type | Description |', '|---|---|---|']
            for p in rec['params']:
                d = p['desc']
                if p['fields']: d += ' Fields: ' + '; '.join('`%s` %s' % (x['name'], x['type']) for x in p['fields'][:20])
                L.append('| `%s` | %s | %s |' % (p['name'], p['type'] + ('[]' if p['array'] else ''), d))
            L.append('')
        if rec.get('dev_note'): L += ['*Developer note (from the docs):* ' + rec['dev_note'], '']
    st = sig_text(sigs.get(e))
    if st:
        mm = sig_mismatch(e)
        L += ['*Argument types passed by the client binary:* ' + st + (' — **differs from the documented parameters: %s.**' % mm if mm else ''), '']
    conf, lst = event_source(e)
    L.append('**Trigger:** %s' % conf)
    if conf.startswith('traced'):
        for i, d in lst[:8]:
            L.append('- server message %s — handler fires it %s' % (mref(i), 'directly' if d <= 1 else 'through %d helper calls' % d))
        if len(lst) > 8: L.append('- …and %d more handlers' % (len(lst) - 8))
    elif conf == 'inferred from naming':
        L.append('- probably %s (name match only; no handler path found)' % ', '.join(mref(i) for i, _ in lst))
    if e in ev_interaction:
        for t, n, k in ev_interaction[e]:
            L.append('- fired by the client when an NPC interaction of type `%s` (0x%02X) %s ([table](%sserver-feature-guide.md#npc-interactions))' % (n or '?', t, 'opens (the client also sends `ClientEntityInteract`)' if k == 'open' else 'closes (e.g. `ServerInteractionChange` for the current unit)', pre))
    if e in LUA_EVENT_ROWS:
        r = LUA_EVENT_ROWS[e]
        L.append('- fired when the server sends %s with LuaEvent id **%d** (row of `LuaEvent.tbl`, argument types `%s`). Scripted content (quests, adventures, battlegrounds) uses this to drive custom HUD events.' % (mref(QUEST_LUA_EVENT_MSG), r['id'], r['params'] or '-'))
    if conf == 'client-internal':
        L.append('- fired from client code in %d place%s that the static trace could not connect to a server message handler (UI action, keybinding, timer, per-frame update, or reached through a virtual call).' % (len(fire_sites[e]), 's' * (len(fire_sites[e]) != 1)))
    if e in ev_lua_fired:
        L.append('- also fired synchronously by Lua API call%s: %s' % ('s' * (len(ev_lua_fired[e]) > 1), ', '.join('`%s`' % f for f, _ in ev_lua_fired[e][:6])))
    if e in ev_fired_by_addon:
        L.append('- fired from Lua by shipped addon%s via `Event_FireGenericEvent`: %s' % ('s' * (len(ev_fired_by_addon[e]) > 1), ', '.join(link_addon(k, pre) for k in ev_fired_by_addon[e])))
    L.append('')
    reg = ev_registered.get(e)
    L += ['**Registered by:** ' + (', '.join('%s%s' % (link_addon(k, pre), ' (%d)' % n if n > 1 else '') for k, n in reg.most_common()) if reg else 'no shipped addon'), '']
    return L

conf_counts = collections.Counter()
ev_conf = {}
for e in sorted(all_event_names, key=str.lower):
    c, _ = event_source(e); ev_conf[e] = c; conf_counts[c] += 1
doc_conf = collections.Counter(ev_conf[e] for e in events)

L = ['# Events', '', '[← Index](index.md) · [Server feature guide](server-feature-guide.md)', '',
     'Every event the client documents, plus events that shipped addons register for or that the client binary fires but the docs omit. '
     'Register with `Apollo.RegisterEventHandler("EventName", "HandlerMethod", self)`.', '',
     '## How triggers were determined', '',
     '- **traced (direct)** — in the client binary, the `HandleGameMessage` case for the listed server message fires the event itself or in the function it calls.',
     '- **traced (indirect)** — the handler reaches a function that fires the event through 2–3 levels of direct calls. Very likely, but conditional branches may apply.',
     '- **client (NPC interaction)** — fired by the client\'s interaction dispatcher when the player opens or closes an NPC service window; see the [interaction table](server-feature-guide.md#npc-interactions).',
     '- **server (ServerQuestLuaEvent by id)** — listed in `LuaEvent.tbl`; the server fires it by id with `ServerQuestLuaEvent` (0x359), which scripted content uses for custom HUD events.',
     '- **client-internal** — the client fires it, but no path from a server message handler was found (UI-, input- or timer-driven, or reached through virtual calls).',
     '- **inferred from naming** — no code path found; the event name matches a server message name.',
     '- **addon (Lua generic event)** — only fired by addons through `Event_FireGenericEvent`.',
     '- **unknown** — none of the above.', '',
     '*Argument types passed by the client binary* is the type string the client passes to its event dispatcher (`i` Integer, `S` String, `b` Boolean, `f` Float, `U` Unit, `O` Item, `T` Table, `Z` Guild, …). It is authoritative where the docs are missing or wrong.', '',
     '| Trigger | All events | Documented events |', '|---|---|---|']
for c in ['traced (direct)', 'traced (indirect)', 'client (NPC interaction)', 'server (ServerQuestLuaEvent by id)', 'client-internal', 'inferred from naming', 'addon (Lua generic event)', 'unknown']:
    L.append('| %s | %d | %d |' % (c, conf_counts[c], doc_conf[c]))
L += ['| **total** | **%d** | **%d** |' % (sum(conf_counts.values()), len(events)), '']
letters = collections.OrderedDict()
for e in sorted(all_event_names, key=str.lower): letters.setdefault(ev_bucket(e), []).append(e)
os.makedirs(os.path.join(OUT, 'events'), exist_ok=True)
L += ['## All events', '', 'Full entries are split by first letter: ' + ' · '.join('[%s](events/%s.md)' % (k, k) for k in letters), '']
for k, evs in letters.items():
    L += ['### %s' % k, '', '| Event | Trigger | Server message(s) / trigger | Registered by |', '|---|---|---|---|']
    P = ['# Events: %s' % k, '', '[← Events overview](../events.md) · [Index](../index.md) · [Server feature guide](../server-feature-guide.md)', '',
         ' · '.join(('**%s**' % x) if x == k else '[%s](%s.md)' % (x, x) for x in letters), '']
    for e in evs:
        c, lst = event_source(e)
        srv = ', '.join(mname(i) for i, _ in lst[:3]) + (' …' if len(lst) > 3 else '') if lst else ''
        if e in ev_interaction: srv = 'NPC interaction ' + ', '.join('%s %s' % (nn, kk) for _, nn, kk in ev_interaction[e][:2])
        if c == 'inferred from naming': srv = '(inferred) ' + srv
        L.append('| [%s](%s) | %s | %s | %d |' % (e, ev_path(e), c, srv, len(ev_registered.get(e, {}))))
        P += event_entry(e)
    L.append('')
    w('events/%s.md' % k, P)
w('events.md', L)

# =========================================================================== addons
def addon_md(k, a):
    n = notes['addons'].get(k, {})
    L = ['# %s' % k, '', '[← Addon index](../addons.md) · [Index](../index.md) · [Events](../events.md)', '']
    if n.get('purpose'): L += [n['purpose'], '']
    L += ['*Files:* %s · %d lines of Lua' % (', '.join('`%s`' % f for f in sorted(a['files'])), a['lua_lines']), '']
    if n.get('server_state'):
        L += ['## Server-driven state it needs', ''] + ['- ' + x for x in n['server_state']] + ['']
    if n.get('notable_logic'):
        L += ['## Notable logic', ''] + ['- ' + x for x in n['notable_logic']] + ['']
    if a['events']:
        L += ['## Events it listens to', '', '| Event | Trigger | Server message(s) |', '|---|---|---|']
        for e in sorted(a['events']):
            c, lst = event_source(e)
            srv = ', '.join(mname(i) for i, _ in lst[:3]) if lst else ''
            if e in ev_interaction: srv = 'NPC interaction: ' + ', '.join('%s %s' % (nn, kk) for _, nn, kk in ev_interaction[e][:2])
            L.append('| [%s](../%s) | %s | %s |' % (e, ev_path(e), c, srv))
        L.append('')
    if a['fires']:
        L += ['## Events it fires (Event_FireGenericEvent)', '', ', '.join('[%s](../%s)' % (e, ev_path(e)) for e in sorted(a['fires'])), '']
    if a['calls']:
        by = collections.defaultdict(list)
        for (en, fn), c in a['calls'].items(): by[en].append((fn, c))
        L += ['## API calls', '', '| Library / type | Function | Calls | Client message sent (trace) |', '|---|---|---|---|']
        for en in sorted(by):
            for fn, c in sorted(by[en]):
                kind = 'method' if any(m['name'] == fn for m in entities[en]['methods']) and not any(f['name'] == fn for f in entities[en]['functions']) else 'function'
                tr = lua_trace.get((en, fn))
                snd = ', '.join(mname(x) for x in tr['sends']) if tr and tr['sends'] else ''
                L.append('| [%s](../%s) | [%s](../%s#%s) | %d | %s |' % (en, ent_page(en), fn, ent_page(en), fn_anchor(kind, fn), c, snd))
        L.append('')
    if a['window_events']:
        L += ['## Window events used in its forms', '', ', '.join('`%s` (%d)' % (e, c) for e, c in a['window_events'].most_common()), '']
    return L

L = ['# Shipped addons', '', '[← Index](index.md)', '',
     'The retail client ships its whole UI as Lua addons. Each page lists what an addon calls, the events it waits for, and '
     '(for the main gameplay windows) the server-driven state it needs and its notable logic.', '',
     '| Addon | Purpose | Lua lines | API calls | Events |', '|---|---|---|---|---|']
for k, a in addons.items():
    n = notes['addons'].get(k, {})
    L.append('| %s | %s | %d | %d | %d |' % (link_addon(k), clean(n.get('purpose', ''), 160), a['lua_lines'], sum(a['calls'].values()), len(a['events'])))
    if not k.startswith('(loose)'): w(addon_page(k), addon_md(k, a))
w('addons.md', L)

# =========================================================================== server-feature-guide.md
def feature_section(feat):
    key, title, libs, ekw, mkw, adds = feat
    n = notes['features'].get(key, {})
    L = ['<a id="%s"></a>' % slug(key), '## %s' % (n.get('title') or title), '']
    links = [link_addon(a, '') for a in adds if a in addons]
    libl = ['[%s](%s)' % (l, ent_page(l)) for l in libs if l in entities]
    if libl: L.append('*API:* ' + ', '.join(libl))
    if links: L.append('*Addons:* ' + ', '.join(links))
    L.append('')
    if n.get('flow'): L += ['### UI flow', ''] + ['%d. %s' % (i + 1, x) for i, x in enumerate(n['flow'])] + ['']
    if n.get('implementation_notes'): L += ['### Implementation notes', ''] + ['- ' + x for x in n['implementation_notes']] + ['']
    # server -> client
    msgs = feature_messages(feat)
    srv = [i for i in msgs if MSG[i]['name'].startswith('Server') or 'server->client' in MSG[i]['direction']]
    cli = [i for i in msgs if MSG[i]['name'].startswith('Client') and i not in srv]
    if srv and trace:
        L += ['### Server → client messages and the Lua events their handlers fire', '',
              '| Message | Lua events fired by the client handler (depth) |', '|---|---|']
        for i in srv:
            h = trace['handlers'].get(str(i))
            if h is None: cell = '*(no `HandleGameMessage` case — handled elsewhere or unused)*'
            else:
                evs = sorted(h['events'].items(), key=lambda x: (x[1]['depth'], x[0]))
                cell = ', '.join('[%s](%s) (%d)' % (e, ev_path(e), v['depth']) for e, v in evs) or '*(none traced — updates client state read by Lua getters, or fires through a virtual call)*'
                if h.get('interaction_dispatch'): cell += ' · closes the current NPC interaction window'
            L.append('| %s | %s |' % (mref(i), cell))
        L.append('')
    # client -> server
    senders = collections.defaultdict(list)
    for (en, fn), rec in lua_trace.items():
        for k2, d in rec['sends'].items():
            sp = ':' if any(m['name'] == fn for m in entities[en]['methods']) and not any(f['name'] == fn for f in entities[en]['functions']) else '.'
            senders[int(k2)].append(('%s%s%s%s' % (en, sp, fn, (' [' + ops_text(rec['ops'][k2]) + ']') if k2 in rec['ops'] else ''), d))
    if cli:
        L += ['### Client → server messages and the Lua calls that send them', '', '| Message | Sent by (Lua API, call depth) |', '|---|---|']
        for i in cli:
            s = sorted(senders.get(i, []), key=lambda x: x[1])
            if any(d <= 2 for _, d in s): s = [x for x in s if x[1] <= 2]
            lim = 40 if len(s) > 6 and all('[op' in f for f, _ in s[:3]) else 6
            cell = ', '.join('`%s` (%d)' % (f, d) for f, d in s[:lim]) if s else '*(no Lua API path traced — sent by a window control, the interaction dispatcher, or via a virtual call)*'
            L.append('| %s | %s |' % (mref(i), cell))
        L.append('')
    evs = feature_events(feat)
    if evs:
        L += ['### Events in this feature', '', '| Event | Description | Trigger confidence | Server message / trigger |', '|---|---|---|---|']
        L += [ev_short(e, '') for e in evs]
        L.append('')
    if n.get('events_waited_for'): L += ['### What the UI waits for', ''] + ['- ' + x for x in n['events_waited_for']] + ['']
    if n.get('client_actions'): L += ['### Player actions', ''] + ['- ' + x for x in n['client_actions']] + ['']
    return L

L = ['# Server feature guide', '', '[← Index](index.md) · [Events](events.md)', '',
     'For server-emulator developers: per gameplay feature, how the retail UI drives it — what the player does, which Lua API calls send which '
     'client messages, which server messages the client handler turns into which Lua events, and what the window needs before it works. '
     'Message names follow NexusForever\'s `GameMessageOpcode` where known; unnamed ids appear as `Msg_0xNNN`. '
     'Throughout, "NF" means [NexusForever](https://github.com/NexusForever/NexusForever): its message names and models are what this guide '
     'builds on, and a note such as "NF ClientFoo" credits the NexusForever name for a message.', '',
     'Tables marked "(depth)" come from static analysis of the shipped 64-bit client (see [README](README.md#method)). Depth 0–1 means the '
     'handler fires the event itself or in its direct callee; 2–3 means through helper calls.', '',
     '## Contents', '', '- [NPC interactions (how service windows open and close)](#npc-interactions)']
for feat in FEATURES:
    L.append('- [%s](#%s)' % (notes['features'].get(feat[0], {}).get('title') or feat[1], slug(feat[0])))
L += ['', '<a id="npc-interactions"></a>', '## NPC interactions: how service windows open and close', '',
      'The client owns the interaction state. When the player activates an NPC, the client\'s interaction dispatcher '
      '`SetInteraction(unit, type, sendToServer)` closes whatever interaction was open (firing its close event), sends '
      '`ClientEntityInteract` (0x7EA) `{unitId, type}` to the server, and then **opens the window itself** by firing the open event below. '
      'The server does not have to send anything for these windows to appear. It only has to supply the data the window reads (bank contents, '
      'mail list, commodity info, and so on) and answer the window\'s requests.', '',
      '`ServerInteractionChange` (0x237, a single unit id) makes the client call the dispatcher with type 0x65 (none) **if that unit is the current '
      'interaction**. It closes the window. ' + ('The same close path is also reached from: %s.' % ', '.join(mref(i) for i in sorted(dispatch_msgs) if mname(i) != 'ServerInteractionChange') if dispatch_msgs else ''), '',
      'Types with no open event (vendor, quest/talk-to dialogs, crafting station, settler improvement) wait for a server reply before anything opens. '
      'Vendors open on `ServerVendorItemsUpdated` (`InvokeVendorWindow`), dialogs on `ServerDialogStart` (`Dialog_ShowState`).', '',
      'Closing from the UI goes through Lua globals such as `Event_CancelMail()` (the window\'s close button or Escape). Each checks that the current '
      'interaction has its type and then calls the dispatcher with type 0x65 and sendToServer set. The close event fires and the client sends '
      '**`ClientEntityInteract` with unit id 0 and type 0x65**. A server should treat that as "interaction ended" rather than as an interaction with unit 0.', '',
      '| Type | NexusForever `InteractionType` | Open event (fired by client) | Close event | Lua close function |', '|---|---|---|---|---|']
for r in inter:
    if r.get('open') or r.get('close') or r.get('lua_close'):
        L.append('| 0x%02X | %s | %s | %s | %s |' % (r['type'], r['nf_name'], ', '.join('[%s](%s)' % (e, ev_path(e)) for e in r['open']) or '*(server reply opens it)*',
                                               ', '.join('[%s](%s)' % (e, ev_path(e)) for e in r['close']),
                                               ', '.join('[`%s`](libraries/Global.md#%s)' % (n, fn_anchor('function', n)) for n in r.get('lua_close', []))))
L.append('')
for feat in FEATURES: L += feature_section(feat)
w('server-feature-guide.md', L)

# =========================================================================== index.md
L = ['# WildStar Lua UI API: index', '', '[README](README.md) · [Events](events.md) · [Addons](addons.md) · [Server feature guide](server-feature-guide.md) · [api.json](api.json)', '']
for kind, title in (('library', 'Libraries'), ('object', 'Object types'), ('window control', 'Window controls'), ('global', 'Globals')):
    rows = [x for x in lib_counts if x[1] == kind]
    if not rows: continue
    L += ['## %s' % title, '', '| Name | Functions | Methods | Own events | Related events | Addon call sites | Addons |', '|---|---|---|---|---|---|---|']
    for en, k, nf, nm, ne, calls, users in sorted(rows, key=lambda x: x[0].lower()):
        rel = len(EV_ASSOC.get(en, set()))
        L.append('| [%s](%s) | %d | %d | %d | %d | %d | %d |' % (en, ent_page(en), nf, nm, ne, rel, calls, users))
    L.append('')
L += ['Global events (%d documented in the global namespace) are listed in [events.md](events.md).' % len(global_events), '']
tot_f = sum(1 for e in entities.values() for f in e['functions'] if 'Undocumented' not in f['flags'])
tot_m = sum(len(e['methods']) for e in entities.values())
tot_undoc = sum(1 for e in entities.values() for f in e['functions'] if 'Undocumented' in f['flags'])
L += ['**Totals:** %d documented functions plus %d undocumented ones, %d methods, %d documented events (%d event names overall including undocumented ones), %d shipped addons.' % (tot_f, tot_undoc, tot_m, len(events), len(all_event_names), len([k for k in addons if not k.startswith('(loose)')])), '']
L += ['## Alphabetical index: functions and methods', '']
allf = []
for en, ent in entities.items():
    for f in ent['functions'] + ent['methods']: allf.append((f['name'], en, f['kind']))
allf.sort(key=lambda x: (x[0].lower(), x[1].lower()))
cur = None
for name, en, kind in allf:
    l = name[0].upper()
    if l != cur: L += ['', '### %s' % l, '']; cur = l
    L.append('- [%s%s%s](%s#%s)' % ('' if en == 'Global' else en, '' if en == 'Global' else sep(en, kind), name, ent_page(en), fn_anchor(kind, name)))
L += ['', '## Alphabetical index: events', '']
cur = None
for e in sorted(all_event_names, key=str.lower):
    l = e[0].upper()
    if l != cur: L += ['', '### %s' % l, '']; cur = l
    L.append('- [%s](%s) — %s' % (e, ev_path(e), ev_conf[e]))
w('index.md', L)

# =========================================================================== api.json
def jcall(en, f):
    d = {k: f[k] for k in ('name', 'kind', 'desc', 'flags', 'params', 'returns') if f.get(k) not in (None, '', [])}
    tr = lua_trace.get((en, f['name']))
    if tr and tr['sends']: d['client_messages'] = [dict(id=int(k), name=mname(k), depth=v, **({'guild_operations': sorted(tr['ops'][k])} if k in tr['ops'] else {})) for k, v in tr['sends'].items()]
    if tr and tr['events']: d['fires_events'] = sorted(tr['events'])
    u = fn_usage.get((en, f['name']))
    if u: d['addon_usage'] = dict(u)
    return d
api = dict(
    generator='tools/lua-api/generate.py',
    sources=dict(docs='client LuaDocData/data.xml', addons='retail UI addons (usage scan only)', binary='WildStar64.exe static trace'),
    entities={en: dict(kind=ent['kind'], desc=ent['desc'], prefix=ent['prefix'], parent=ent['parent'], flags=ent['flags'],
                       functions=[jcall(en, f) for f in ent['functions']], methods=[jcall(en, f) for f in ent['methods']],
                       events=[e['name'] for e in ent['events']], enumsets=ent['enumsets'], constants=ent['constants'],
                       undocumented_registered=sorted(undocumented_fns.get(en, ())))
              for en, ent in entities.items()},
    events={},
    addons={k: dict(purpose=notes['addons'].get(k, {}).get('purpose', ''), files=sorted(a['files']), events=sorted(a['events']),
                    fires=sorted(a['fires']), calls={'%s.%s' % kk: c for kk, c in sorted(a['calls'].items())},
                    server_state=notes['addons'].get(k, {}).get('server_state', []))
            for k, a in addons.items()},
    npc_interactions=inter,
    messages={str(i): dict(name=mname(i), direction=m['direction']) for i, m in sorted(MSG.items())},
)
for e in sorted(all_event_names, key=str.lower):
    rec = events.get(e)
    c, lst = event_source(e)
    d = dict(documented=rec is not None, owner=rec['owner'] if rec else None, desc=rec['desc'] if rec else '',
             params=rec['params'] if rec else [], flags=rec['flags'] if rec else [], binary_signature=sigs.get(e),
             binary_signature_differs_from_docs=sig_mismatch(e), trigger=c, server_messages=[dict(id=i, name=mname(i), depth=dd) for i, dd in lst],
             npc_interactions=[dict(type=t, name=nn, action=kk) for t, nn, kk in ev_interaction.get(e, [])],
             fired_by_lua_api=[f for f, _ in ev_lua_fired.get(e, [])], fired_by_addons=sorted(ev_fired_by_addon.get(e, {})),
             registered_by=dict(ev_registered.get(e, {})))
    api['events'][e] = d
with open(os.path.join(OUT, 'api.json'), 'w') as f: json.dump(api, f, indent=1, sort_keys=False)


# =========================================================================== README.md
n_inter = sum(1 for r in inter if r.get('open') or r.get('close'))
R = ['# WildStar Lua UI API reference', '',
     '*A Bezgelor community resource for the WildStar emulation and addon community.*', '',
     'This is a reference for the Lua API that the WildStar client exposes to UI addons: %d libraries, object types and window controls, with '
     '%d functions, %d methods and %d documented events. It also covers how the %d retail addons use that API, and which server messages make the client fire each event. '
     'Bezgelor is an Elixir WildStar server emulator; we built this while implementing gameplay systems and are publishing it for anyone writing a server, '
     'an addon or a tool.' % (len(entities), tot_f, tot_m, len(events), len([k for k in addons if not k.startswith('(loose)')])), '',
     '## Contents', '',
     '| Page | What it covers |', '|---|---|',
     '| [index.md](index.md) | Libraries with counts, and an alphabetical index of every function, method and event |',
     '| [libraries/](libraries/) | One page per library, object type or window control: signatures, parameters, returns, descriptions, related events, which shipped addons call each function and how often, and the client message a call sends where traced |',
     '| [events.md](events.md) | Every event: parameters, the argument types the client actually passes, which addons register for it, and the server message whose handler fires it, with a confidence level |',
     '| [addons.md](addons.md) and [addons/](addons/) | Every shipped addon: purpose, API calls, events, the server-driven state it needs, and notable logic |',
     '| [server-feature-guide.md](server-feature-guide.md) | **For server developers.** Per gameplay feature: the UI flow, the messages in each direction, the events the UI waits for, and implementation notes |',
     '| [api.json](api.json) | Everything above in machine-readable form |', '',
     '## Who it is for', '',
     '**Addon authors.** Use the library pages as an API reference. They follow the client\'s bundled documentation, and add real usage counts from the shipped UI, '
     'functions the client registers or the shipped UI calls that were never documented (%d of them, including %d whole libraries), and the argument types the client really passes to each event.' % (tot_undoc, len(UNDOC_LIBS)), '',
     '**Server-emulator developers.** Start with the [server feature guide](server-feature-guide.md). It tells you what the stock UI expects from the server: '
     'which message makes a window update, which event a dialog waits for before it unblocks, which windows the client opens by itself, '
     'and which client message each button sends. The addon pages list the state each window reads, so you can tell what a server must send before a window works.', '',
     '## Provenance', '',
     '- **Client documentation.** Function, method, event, parameter and enum names and descriptions come from the documentation file the client ships for addon '
     'developers (`UI/LuaDocData/data.xml`). Only short signatures and the short descriptions from that file are reproduced. Its code examples are omitted.',
     '- **Shipped addons.** Usage counts, event registrations and the addon pages come from scanning the retail UI addons. No addon source is reproduced. '
     'The purpose, server-state and notable-logic notes are summaries written by contributors who read the addons.',
     '- **Client binary analysis.** Server-message→event and Lua-function→client-message mappings come from static analysis of the shipped 64-bit client (see [Method](#method)). '
     'Only names, message ids and the derived mapping are published. No client code is reproduced.',
     '- **LuaEvent ids.** The id, name and argument-type string of each server-fireable scripted event come from the client\'s `LuaEvent.tbl`. They are stored as the small derived table `data/lua_events.json`.',
     '- **Message names** follow [NexusForever](https://github.com/NexusForever/NexusForever)\'s `GameMessageOpcode`, with ids from the client\'s message registration table. Ids without a community name appear as `Msg_0xNNN`.', '',
     'This reference builds on the years of work the NexusForever project has put into WildStar\'s network protocol: the message names used '
     'here, and the `InteractionType` and `GuildOperation` names, are theirs. We are grateful for it.', '',
     'No client binaries, game data files or addon files are redistributed. You need your own WildStar client to regenerate the reference.', '',
     '<a id="method"></a>', '## Method', '',
     '1. **Event dispatch.** The client fires every C++-originated Lua event through a single dispatcher called as `FireEvent(ctx, "EventName", "typesig", args...)`. '
     'Each call site with a constant event-name string is an event site. The `typesig` string gives the argument types the event really receives, '
     'for example `i` integer, `S` string, `U` Unit, `O` Item, `T` table.',
     '2. **Server message handlers.** Server messages are dispatched by `HandleGameMessage`, a switch on the message id (%d cases), and by %d smaller handler switches '
     'found by pattern, which cover account items, storefront and similar messages. Each case is walked by recursive descent. The direct call graph is then followed '
     'up to 3 levels, skipping generic helpers with more than 150 callers, to the event sites it reaches. Depth 0–1 is reported as **traced (direct)** and depth 2–3 as **traced (indirect)**.' % (
         sum(1 for h in (trace or {}).get('handlers', {}).values() if h.get('handler') == 'HandleGameMessage'),
         len({h.get('handler') for h in (trace or {}).get('handlers', {}).values()} - {'HandleGameMessage', None})),
     '3. **NPC interactions.** The interaction dispatcher\'s two switch tables were decoded, giving the event fired when each interaction type opens and closes (%d types).' % n_inter,
     '4. **Lua functions to client messages.** `luaL_Reg` registration tables (name→C function, static or built on the stack) were matched to the documented libraries by name overlap. '
     'From each C function, the call graph is followed up to 4 levels to calls of the session `Send(msgId, struct)` helpers. The constant message id passed is the client message that the call sends. For `ClientGuildOperation` the constant operation id is recorded too, and shown with NexusForever\'s `GuildOperation` names.',
     '5. **Data-driven events.** `LuaEvent.tbl` lists the events the server can fire by id with `ServerQuestLuaEvent`. Events in it that have no traced handler are labelled accordingly.',
     '6. **Naming inference.** Events with no code path are matched to server messages with the same name or word set, and are labelled **inferred from naming**.', '',
     '**Limits.** The analysis follows only direct calls. Work done through virtual calls, deferred to the next frame, or driven by window controls (for example the mail '
     'window\'s Send button, an `ActionConfirmButton` of type `SendMail`) is not traced. Those events show as *client-internal* or *unknown*, and those sends as "no Lua API path traced". '
     'A traced path proves that the code can fire the event, not that it does so on every message: handlers branch on message contents. '
     'Pre-game (realm, character select) messages use a separate dispatcher that is not covered.', '',
     '## Coverage', '',
     '| | Count |', '|---|---|',
     '| Libraries / object types / window controls | %d / %d / %d |' % tuple(sum(1 for e in entities.values() if e['kind'] == k) for k in ('library', 'object', 'window control')),
     '| Functions / methods (documented) | %d / %d |' % (tot_f, tot_m),
     '| Documented events | %d |' % len(events),
     '| Event names overall (docs + addon registrations + binary) | %d |' % len(all_event_names),
     '| Server message handler cases analysed | %d (%d fire at least one event) |' % (len((trace or {}).get('handlers', {})), sum(1 for h in (trace or {}).get('handlers', {}).values() if h['events'])),
     '| Events mapped to a server message, traced | %d (%d of the documented events): %d direct, %d indirect |' % (
         sum(1 for e in all_event_names if ev_conf[e].startswith('traced')), sum(1 for e in events if ev_conf[e].startswith('traced')),
         conf_counts['traced (direct)'], conf_counts['traced (indirect)']),
     '| Events fired by the client on NPC interaction | %d |' % conf_counts['client (NPC interaction)'],
     '| Events the server fires by id via `ServerQuestLuaEvent` (LuaEvent.tbl) | %d |' % conf_counts['server (ServerQuestLuaEvent by id)'],
     '| Events inferred from naming only | %d |' % conf_counts['inferred from naming'],
     '| Events fired by client code with no traced server path | %d |' % conf_counts['client-internal'],
     '| Events only fired by addons (`Event_FireGenericEvent`) | %d |' % conf_counts['addon (Lua generic event)'],
     '| Events with unknown trigger | %d |' % conf_counts['unknown'],
     '| Client messages traced to a Lua API call | %d |' % len({k for rec in lua_trace.values() for k in rec['sends']}),
     '| Undocumented functions (client registration tables + addon usage) | %d, including the undocumented libraries %s |' % (tot_undoc, ', '.join(sorted(UNDOC_LIBS))), '',
     '## Regenerating', '',
     'The generator lives in [`tools/community/lua-api/`](../../../tools/community/lua-api/) in the Bezgelor repository. It needs Python 3; the binary trace also needs `pefile` and `capstone`.', '',
     '1. `trace_client.py` analyses `WildStar64.exe` and writes `data/trace.json`.',
     '2. `trace_interactions.py` decodes the NPC interaction table and writes `data/interactions.json`.',
     '3. `generate.py` combines `data.xml`, the addon scan, the two trace files, `data/lua_events.json` and `notes/*.json` into this directory. '
     '(`data/lua_events.json` was produced from `LuaEvent.tbl` with Bezgelor\'s `tools/tbl_extractor`.)', '',
     'Input paths are set with environment variables (`WS_EXE`, `WS_LUADOC`, `WS_UI_DIR`, `WS_MESSAGE_TABLE`, `WS_HANDLER_SWITCH`, `NF_OPCODES`, '
     '`NF_INTERACTION_TYPES`, `OUT_DIR`) or with `generate.py --luadoc/--ui-dir/--trace/--interactions/--notes/--out`. The derived trace files are committed, '
     'so the docs can be regenerated from `data.xml` and the addons without the binary.', '',
     '## Contributing', '',
     'Corrections are welcome, especially confirmations or refutations of event triggers from packet captures or from running servers. '
     'The hand-written notes are in `notes/*.json`, keyed by addon directory and by feature.', '']
w('README.md', R)

stats = dict(entities=len(entities), functions=tot_f, methods=tot_m, documented_events=len(events), all_events=len(all_event_names),
             addons=len(addons), conf_all=dict(conf_counts), conf_documented=dict(doc_conf),
             events_mapped_to_server=sum(1 for e in all_event_names if ev_conf[e].startswith('traced')),
             documented_events_mapped=sum(1 for e in events if ev_conf[e].startswith('traced')),
             handlers=len((trace or {}).get('handlers', {})), sig_mismatches=sum(1 for e in events if sig_mismatch(e)),
             handlers_with_events=sum(1 for h in (trace or {}).get('handlers', {}).values() if h['events']),
             client_msgs_from_lua=len({k for rec in lua_trace.values() for k in rec['sends']}),
             undocumented_functions=tot_undoc, undocumented_libs=sorted(UNDOC_LIBS),
             notes_addons=len(notes['addons']), notes_features=len(notes['features']))
os.makedirs(os.path.join(HERE, 'work'), exist_ok=True)
json.dump(stats, open(os.path.join(HERE, 'work', 'stats.json'), 'w'), indent=1)
print(json.dumps(stats, indent=1))
