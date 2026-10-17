#!/usr/bin/env python3
"""Stage 3: join layouts with NexusForever names and render the protocol reference.

Inputs (environment variables, defaults = original workstation layout):
  WS_RE_DIR       $XDG_DATA_HOME/bezgelor/re/ghidra          (message_table.csv, handler_switch.csv)
  WS_PROTO_BUILD  <this dir>/build                   (layouts.json from build_layouts.py, hints.json)
  NF_DIR          $XDG_DATA_HOME/bezgelor/nexusforever                (NexusForever checkout, for names)
  BEZGELOR_DIR    <repo>                    (oracle tests -> "oracle-verified")
Usage: gen_docs.py --out <docs dir>
Only derived layouts are written: no decompiled code, no client data.
"""
import argparse
import collections
import csv
import datetime
import json
import os
DATA_HOME = os.path.join(os.environ.get('XDG_DATA_HOME') or os.path.expanduser('~/.local/share'), 'bezgelor')  # external inputs live here by default
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

import join as J  # noqa: E402
import nf_parse  # noqa: E402

RE_DIR = os.path.expanduser(os.environ.get('WS_RE_DIR') or os.path.join(DATA_HOME, 're', 'ghidra'))
BUILD = os.path.expanduser(os.environ.get('WS_PROTO_BUILD', os.path.join(HERE, 'build')))
NF_DIR = os.path.expanduser(os.environ.get('NF_DIR') or os.path.join(DATA_HOME, 'nexusforever'))
BZ_DIR = os.path.expanduser(os.environ.get('BEZGELOR_DIR', os.path.join(HERE, '..', '..', '..')))

DIR_S2C, DIR_C2S = 'server→client', 'client→server'
ROLE_DIR = {'unpack': DIR_S2C, 'pack': DIR_C2S}
ROLE_KEY = {'unpack': 's2c', 'pack': 'c2s'}
STORE = {'uint': 'u32', 'uint16': 'u16', 'uint8': 'u8', 'uint64': 'u64', 'float32': 'f32'}

# ------------------------------------------------------------------ families
NF_DIR_FAMILY = {
    'Abilities': 'Abilities & Spells', 'Spell': 'Abilities & Spells', 'AccountInventory': 'Account',
    'GenericUnlock': 'Account', 'Achievement': 'Achievements', 'Challenges': 'Quests & Story',
    'Story': 'Quests & Story', 'GalacticArchive': 'Quests & Story', 'Chat': 'Chat', 'ICComm': 'Chat',
    'Cinematic': 'Cinematics', 'Costume': 'Costumes', 'Crafting': 'Tradeskills', 'Entity': 'Entities',
    'Fortune': 'Rewards', 'Reward': 'Rewards', 'Friendship': 'Friendship', 'Guild': 'Guilds',
    'Hazard': 'World & Map', 'Map': 'World & Map', 'Housing': 'Housing', 'Info': 'Social & Info',
    'Who': 'Social & Info', 'Leaderboard': 'Social & Info', 'Instance': 'Instances', 'Loot': 'Loot',
    'Mail': 'Mail', 'Marketplace': 'Marketplace', 'MatchingGame': 'Matching & PvP', 'Pvp': 'Matching & PvP',
    'Option': 'Options & UI', 'Utility': 'Options & UI', 'Pet': 'Pets', 'PlayerPath': 'Paths',
    'Pregame': 'Login & Realm', 'PublicEvent': 'Public Events', 'Reputation': 'Reputation',
    'Support': 'Support',
}
KEYWORDS = [
    ('Login & Realm', r'Encrypted|Packed|Hello|Auth|Realm|Logout|Login|CharacterList|CharacterCreate|'
                      r'CharacterDelete|CharacterSelect|CharacterRename|Queue|Transfer|Pregame|Rapid'),
    ('Housing', r'Housing|Residence|Decor|Plot|Neighbo|Community'),
    ('Guilds', r'Guild|WarParty|Holomark|Circle|Recruitment'),
    ('Matching & PvP', r'Matching|Pvp|PvP|Arena|Battleground|Warplot|Rated|Match|PveRating'),
    ('Duels', r'Duel'),
    ('Mail', r'Mail'),
    ('Trading', r'P2PTrad|Trade(?!skill)'),
    ('Tradeskills', r'Tradeskill|Craft|Schematic|Rune|Harvest'),
    ('Storefront', r'Store|Offer|Purchase|Promotion'),
    ('Marketplace', r'Auction|Commodity|Marketplace|Credd|CREDD'),
    ('Account', r'Account|Entitlement|Unlock|Premium|Subscription|Currenc|Wallet'),
    ('Friendship', r'Friend|Ignore|Rival'),
    ('Pets', r'Pet'),
    ('Costumes', r'Costume|Wardrobe|Dye'),
    ('Achievements', r'Achievement'),
    ('Reputation', r'Reputation'),
    ('Public Events', r'PublicEvent'),
    ('Instances', r'Instance|Dungeon|Lockout|Raid'),
    ('Paths', r'Path|Settler|Soldier|Scientist|Explorer'),
    ('Quests & Story', r'Quest|Datacube|Lore|Archive|Challenge|Story|Dialog|Communicator|Tutorial'),
    ('Groups', r'Group|Party|ReadyCheck'),
    ('Chat', r'Chat|Emote|Whisper|ICComm'),
    ('Loot', r'Loot|Roll'),
    ('Rewards', r'Reward|Fortune|Experience|Xp\b|XP|Level'),
    ('Abilities & Spells', r'Spell|Ability|Abilities|Buff|Cooldown|Amp|ActionSet|Cast|Proc|Innate|Lockout|Tier'),
    ('Combat', r'Combat|Damage|Heal|Aggro|Threat|Death|Dead|Resurrect|CCState|Interrupt|Kill'),
    ('Items', r'Item|Inventory|Bag|Vendor|Buyback|Bank|Equip|Salvage|Repair|SupplySatchel'),
    ('Cinematics', r'Cinematic'),
    ('World & Map', r'Map|Zone|World|Taxi|Flight|Hazard|Teleport|Bind|Weather|Time|Camera|Subzone|LoadingScreen|Sound'),
    ('Entities', r'Entity|Unit|Movement|Move|Vehicle|Mount|Position|Stat|Property|Player|Title|Faction|Stance|'
                 r'Sprint|Dash|Jump|Fall|Attribute|Appearance|CharacterFlags'),
    ('Social & Info', r'Who|Info|Leaderboard|Inspect|Contact'),
    ('Options & UI', r'Option|Keybinding|Setting|Toggle|Ui|UI|Cvar|Statistics'),
    ('Support', r'Support|Bug|Ticket|Incident|Stuck|Report'),
]
FAMILY_ORDER = ['Login & Realm', 'Entities', 'Abilities & Spells', 'Combat', 'Items', 'Loot', 'Quests & Story',
                'Paths', 'Achievements', 'Reputation', 'Groups', 'Chat', 'Friendship', 'Guilds', 'Housing',
                'Mail', 'Trading', 'Marketplace', 'Storefront', 'Account', 'Tradeskills', 'Costumes', 'Pets',
                'Matching & PvP', 'Duels', 'Public Events', 'Instances', 'Rewards', 'World & Map', 'Cinematics',
                'Social & Info', 'Options & UI', 'Support', 'Miscellaneous', 'Unidentified']


def slug(s):
    return re.sub(r'[^a-z0-9]+', '-', s.lower()).strip('-')


def family_of(name, nf_cls):
    if name is None:
        return 'Unidentified'
    if nf_cls is not None:
        rel = nf_cls.path.split('Message/Model/')[-1]
        if '/' in rel:
            d = rel.split('/')[0]
            if d in NF_DIR_FAMILY:
                return NF_DIR_FAMILY[d]
    core = re.sub(r'^(Server|Client|Bi)', '', name)
    for fam, rx in KEYWORDS:
        if re.search(rx, core):
            return fam
    return 'Miscellaneous'


# ------------------------------------------------------------------ inputs
def oracle_names():
    """Message names exercised by Bezgelor's client-oracle tests (normalised)."""
    d = os.path.join(BZ_DIR, 'apps', 'bezgelor_protocol', 'test', 'client_oracle')
    names = {}
    if not os.path.isdir(d):
        return names
    for fn in sorted(os.listdir(d)):
        if not fn.endswith('.exs'):
            continue
        src = open(os.path.join(d, fn)).read()
        for m in re.finditer(r'\b(Server[A-Z]\w+)', src):
            names.setdefault(m.group(1).lower(), fn)
        for m in re.finditer(r':(server_[a-z0-9_]+)', src):
            names.setdefault(m.group(1).replace('_', ''), fn)
    return names


def norm(n):
    return (n or '').lower().replace('_', '')


class Ctx:
    pass


def load_inputs():
    c = Ctx()
    c.lay = json.load(open(os.path.join(BUILD, 'layouts.json')))
    c.hints = {}
    hp = os.path.join(BUILD, 'hints.json')
    if os.path.exists(hp):
        c.hints = json.load(open(hp))
    c.handled = {}
    hs = os.path.join(RE_DIR, 'handler_switch.csv')
    if os.path.exists(hs):
        for r in csv.DictReader(open(hs)):
            c.handled[int(r['id_hex'], 16)] = r['case_addr']
    c.nf, c.interp = nf_parse.load(NF_DIR)
    xp = os.path.join(BUILD, 'crosscheck.json')
    c.crosscheck = json.load(open(xp)) if os.path.exists(xp) else None
    c.oracle = oracle_names()
    return c


# ------------------------------------------------------------------ naming
def nf_leaf_name(n):
    name = n.get('name') or ''
    name = re.split(r'\s*[-+*/|&^]\s*|\s*\?\?\s*', name.strip())[0]
    name = re.sub(r'\.(Length|Count)(\(\))?$', r'\1', name)
    if not name or re.match(r'^-?\d+u?$|^0x[0-9a-fA-F]+u?$|^(true|false|null)$', name):
        return None
    parts = name.split('.')
    if parts[-1] in ('X', 'Y', 'Z', 'W') and len(parts) > 1:
        return parts[-2].split('[')[0] + parts[-1]
    last = parts[-1]
    last = re.sub(r'\[.*?\]', '', last)
    last = re.sub(r'[^\w]', '', last)
    if not last:
        return None
    return last[0].upper() + last[1:]


def count_kind(items, kinds):
    n = 0
    for x in items:
        if x['kind'] in kinds:
            n += 1
        for key in ('items', 'then', 'else'):
            if key in x and isinstance(x[key], list):
                n += count_kind(x[key], kinds)
        if x['kind'] == 'switch':
            for _, b in x['cases']:
                n += count_kind(b, kinds)
        if x['kind'] == 'union':
            for b in x['cases'].values():
                n += count_kind(b, kinds)
    return n


def seq_summary(items, nf=False, depth=0):
    """Compact one-line wire sequence, e.g. 'u32 u6 {..} n:u5 [..]'."""
    parts = []
    for x in items:
        k = x['kind']
        if k == 'field':
            b = x.get('bits')
            nm = (nf_leaf_name(x) + ':') if nf and nf_leaf_name(x) else ''
            parts.append(f'{nm}{b if b is not None else "?"}')
        elif k in ('wstring', 'string', 'wstring_z', 'bytes'):
            parts.append(((nf_leaf_name(x) + ':') if nf and nf_leaf_name(x) else '') + k)
        elif k == 'array':
            parts.append('[' + seq_summary(x['items'], nf, depth + 1) + ']*')
        elif k == 'cond':
            parts.append('if(' + seq_summary(x['then'], nf, depth + 1) + ')')
        elif k == 'union':
            parts.append(f'union({len(x["cases"])} cases)')
        elif k == 'switch':
            parts.append(f'switch({len(x["cases"])} cases)')
        elif k == 'nfstruct_opaque':
            parts.append(f'<{x.get("class")}?>')
        elif k == 'unknown':
            parts.append('<?>')
        elif k == 'align':
            parts.append('align')
        else:
            parts.append('?')
    s = ' '.join(parts)
    return s if len(s) < 600 else s[:600] + ' ...'


def interface_affix(idx, iface):
    impl = [c.name for cl in idx.classes.values() for c in cl if iface in [b.strip() for b in c.bases.split(',')]]
    if len(impl) < 2:
        return impl, None, None
    pre = os.path.commonprefix(impl)
    suf = os.path.commonprefix([x[::-1] for x in impl])[::-1]
    return impl, pre, suf


class Join:
    """Runs the client/NF alignment for every message and accumulates names + layout differences."""

    def __init__(self, c):
        self.c = c
        self.idx = c.nf
        self.field_votes = collections.defaultdict(collections.Counter)   # (role, struct, index) -> names
        self.struct_votes = collections.defaultdict(collections.Counter)  # (role, struct) -> NF class
        self.msg_names = {}        # (id, role) -> {index: name}
        self.msg_paths = {}
        self.disc = {}             # (id, role) -> [records]
        self.stats = {}
        enums = c.nf.enum_values
        self.joiner = J.Joiner(enums)
        self.iface_cache = {}
        self.union_case_models = {}
        self.struct_aliases = {}

    def nf_class(self, name):
        cl = self.idx.by_opcode.get(name or '', [])
        return cl[0] if cl else None

    def run_message(self, msg, role, entry, structs):
        cls = self.nf_class(msg['nf_name'])
        if cls is None:
            return None
        mode = 'write' if role == 'unpack' else 'read'
        ops = self.c.interp.ops(cls, mode)
        if not ops and (cls.write if mode == 'write' else cls.read) is None:
            return None
        self.cur_msg = msg['id']
        cflat = J.flat_client(entry['items'], structs, 'TOP')
        nflat = J.flat_nf(ops)
        res = self.joiner.run(cflat, nflat, msg['nf_name'])
        self.extra_unions(cflat, nflat, res, mode, msg['nf_name'])
        unparsed = count_kind(nflat, ('unknown',)) + max(0, count_kind(nflat, ('nfstruct_opaque',)) - res['opaque_used'])
        types = {d['type'] for d in res['disc']}
        if not res['disc']:
            verdict = 'match'
        elif unparsed:
            verdict = 'nf-unparsed'
        elif types <= {'width', 'order'}:
            verdict = 'width-only'
        else:
            verdict = 'structural'
        names, paths = {}, {}
        for owner, index, name, path, exact in res['names']:
            nm = nf_leaf_name({'name': name})
            if nm is None:
                continue
            if not exact and verdict != 'width-only':
                continue
            if owner == 'TOP':
                if index not in names:
                    names[index] = nm
                    paths[index] = path
            else:
                self.field_votes[(role, owner, index)][nm] += 1
        # disambiguate repeated names with their NF parent ('UnknownA8.Type' -> 'UnknownA8Type')
        def scope(ix):
            return str(ix).rsplit('.', 1)[0] if '.' in str(ix) else ''
        cnt = collections.Counter((scope(ix), nm) for ix, nm in names.items())
        for index, nm in list(names.items()):
            if cnt[(scope(index), nm)] > 1:
                parts = [p for p in (paths.get(index) or '').split('.') if p]
                if len(parts) >= 2:
                    parent = re.sub(r'[^\w]', '', parts[-2].split('[')[0])
                    if len(parent) > 2:
                        names[index] = parent[0].upper() + parent[1:] + nm
        self.msg_names[(msg['id'], role)] = names
        self.struct_naming(cflat, nflat, res, role)
        self.disc[(msg['id'], role)] = res['disc']
        st = {'verdict': verdict, 'nf_unparsed_ops': unparsed, 'notes': res['notes'],
              'client_seq': seq_summary(cflat), 'nf_seq': seq_summary(nflat, nf=True),
              'matched': res['matched'], 'exact': res['exact'], 'client_leaves': res['client_leaves'],
              'nf_leaves': res['nf_leaves'], 'nf_class': cls.name,
              'nf_file': os.path.relpath(cls.path, os.path.join(NF_DIR))}
        self.stats[(msg['id'], role)] = st
        return st

    def extra_unions(self, cflat, nflat, res, mode, where):
        """Polymorphic NF unions: 'Write(Type, 6); Model.Write(writer)' with Model an interface."""
        pairs = J.align(cflat, nflat)
        matched = {}
        for cnode, nnode, cost in pairs:
            if cnode is not None and nnode is not None and cnode['kind'] == 'field' and nnode['kind'] == 'field':
                matched[(cnode['owner'], cnode['index'])] = nnode
            if cnode is not None and nnode is not None and cnode['kind'] == 'array' and nnode['kind'] == 'array':
                self.extra_unions(cnode['items'], nnode['items'], res, mode, where + ' > []')
            if cnode is not None and nnode is not None and cnode['kind'] == 'cond' and nnode['kind'] == 'cond':
                self.extra_unions(cnode['then'], nnode['then'], res, mode, where)
        for cnode, nnode, cost in pairs:
            if cnode is None or nnode is None or cnode['kind'] != 'union' or nnode['kind'] != 'nfstruct_opaque':
                continue
            disc = cnode['item']['discriminant'].get('field')
            dn = matched.get((cnode['owner'], disc))
            if dn is None or not dn.get('nftype'):
                continue
            enum = dn['nftype'].split('.')[-1]
            evals = self.idx.enum_values.get(enum)
            iface = nnode.get('class') or ''
            if not evals or not iface:
                continue
            if iface not in self.iface_cache:
                self.iface_cache[iface] = interface_affix(self.idx, iface)
            impl, pre, suf = self.iface_cache[iface]
            byval = {v: k for k, v in evals.items()}
            for cv, cflat_case in cnode['cases'].items():
                try:
                    member = byval.get(int(cv))
                except ValueError:
                    member = None
                if member is None:
                    continue
                def shared(rem):
                    return rem == '' or sum(1 for x in impl if x.endswith(rem) or x.startswith(rem)) * 2 >= len(impl)
                cand = sorted((len(n) - len(member), n) for n in impl
                              if (n.startswith(member) and shared(n[len(member):]))
                              or (n.endswith(member) and shared(n[:-len(member)])))
                if not cand:
                    continue
                ccls = self.idx.resolve(cand[0][1], None)
                if ccls is None:
                    continue
                ops = self.c.interp.ops(ccls, mode)
                sub = self.joiner.run(cflat_case, J.flat_nf(ops), f'{where} > case {cv} ({ccls.name})')
                res['names'].extend(sub['names'])
                res['disc'].extend(sub['disc'])
                res['opaque_used'] += 0
                key = (self.cur_role, self.cur_msg if cnode['owner'] == 'TOP' else cnode['owner'], cnode['index'])
                self.union_case_models.setdefault(key, {})[cv] = ccls.name
                # name the case structure after the NF class
                case = cnode['item']['cases'].get(cv)
                if isinstance(case, dict):
                    cnt = sum(1 for x in cflat_case if x['kind'] in J.LEAF_KINDS)
                    if cnt and sub['matched'] == cnt and sub['nf_leaves'] == cnt:
                        self.struct_votes[(self.cur_role, case['ref'])][ccls.name] += 3

    def struct_naming(self, cflat, nflat, res, role):
        # Leaves per NF chain prefix, counting only leaves that sit directly in that structure
        # (not inside an array / optional / switch opened within it): those vary per case.
        nf_count = collections.Counter()

        def count_nf(items, gl):
            for n in items:
                ch = tuple(n.get('chain') or ())
                if n['kind'] in J.LEAF_KINDS:
                    for d in range(gl + 1, len(ch) + 1):
                        nf_count[ch[:d]] += 1
                sub_gl = len(ch)
                for key in ('items', 'then', 'else'):
                    if key in n and isinstance(n[key], list):
                        count_nf(n[key], sub_gl)
                if n['kind'] == 'switch':
                    for _, b in n['cases']:
                        count_nf(b, sub_gl)
        count_nf(nflat, 0)
        inst_leaves = collections.defaultdict(list)

        def walk(items, gl):
            for x in items:
                p = tuple(x.get('path') or ())
                if x['kind'] in J.LEAF_KINDS:
                    for d in range(gl + 1, len(p) + 1):
                        inst_leaves[p[:d]].append(x)
                sub_gl = len(p)
                for key in ('items', 'then', 'else'):
                    if key in x and isinstance(x[key], list):
                        walk(x[key], sub_gl)
                if x['kind'] == 'union':
                    for b in x['cases'].values():
                        walk(b, sub_gl)
        walk(cflat, 0)
        pairs = {}

        def collect(cs, ns):
            for a, b, cost in J.align(cs, ns):
                if a is None or b is None:
                    continue
                if a['kind'] in J.LEAF_KINDS and b['kind'] in J.LEAF_KINDS and cost < 3:
                    pairs[id(a)] = b
                elif a['kind'] == 'array' and b['kind'] == 'array':
                    collect(a['items'], b['items'])
                elif a['kind'] == 'cond' and b['kind'] == 'cond':
                    collect(a['then'], b['then'])
                    collect(a['else'], b['else'])
        collect(cflat, nflat)
        for key, leaves in inst_leaves.items():
            ref = key[-1][2]
            nfl = [pairs.get(id(x)) for x in leaves]
            if any(n is None for n in nfl):
                continue
            chains = [tuple(n.get('chain') or ()) for n in nfl]
            common = os.path.commonprefix(chains)
            if not common:
                continue
            common = tuple(common)
            if nf_count[common] != len(leaves):
                continue
            cls = common[-1][0]
            if cls and not (cls.startswith('I') and cls[1:2].isupper()):
                self.struct_votes[(role, ref)][cls] += 1


# ------------------------------------------------------------------ main assembly
def is_generic(c, jn, role, sname):
    """Tiny structures shared by unrelated messages (the compiler folds identical
    one- or two-field readers into one function): names from one use would mislead."""
    s = c.lay['structs'].get(role, {}).get(sname)
    if s is None:
        return False
    leaves = [i for i in s['items'] if i['kind'] in ('field', 'wstring', 'string', 'wstring_z', 'bytes')]
    if not (len(s['items']) <= 2 and len(leaves) == len(s['items']) and jn.usage.get((role, sname), 0) > 2):
        return False
    # shared tiny structure: trust the names only if the uses agree overwhelmingly
    sv = jn.struct_votes.get((role, sname))
    if not sv or sum(sv.values()) < 3 or sv.most_common(1)[0][1] * 4 < 3 * sum(sv.values()):
        return True
    for it in s['items']:
        fv = jn.field_votes.get((role, sname, it['index']))
        if not fv or fv.most_common(1)[0][1] * 4 < 3 * sum(fv.values()):
            return True
    return False


def load_overlay(c):
    path = os.path.join(HERE, 'name_overlay.json')
    ov = {}
    if os.path.exists(path):
        for k, v in json.load(open(path)).items():
            if k.startswith('_'):
                continue
            role, fn = k.split(':')
            ov[(role, int(fn, 16))] = v
    by_struct = {}
    for role in ('unpack', 'pack'):
        for sname, s in c.lay['structs'].get(role, {}).items():
            fn = int(s['fn'], 16) if isinstance(s.get('fn'), str) else s.get('fn')
            if (role, fn) in ov:
                by_struct[(role, sname)] = ov[(role, fn)]
    return by_struct


def assign_names(c, jn):
    """Final names: message fields per message; struct fields and struct names per role."""
    struct_names = {}
    jn.overlay = load_overlay(c)
    for role in ('unpack', 'pack'):
        used = collections.Counter()
        cand = {}
        for sname in c.lay['structs'].get(role, {}):
            votes = jn.struct_votes.get((role, sname))
            if (role, sname) in jn.overlay:
                cand[sname] = jn.overlay[(role, sname)]['name']
            elif sname == 'Vector3':
                cand[sname] = 'Vector3'
            elif votes and not is_generic(c, jn, role, sname):
                top, n = votes.most_common(1)[0]
                if len(votes) > 1:
                    jn.struct_aliases[(role, sname)] = sorted(votes)
                if n * 4 >= 3 * sum(votes.values()):
                    cand[sname] = top
        for sname, nm in cand.items():
            used[nm] += 1
        seen = collections.Counter()
        for sname in sorted(c.lay['structs'].get(role, {})):
            nm = cand.get(sname)
            if nm is None:
                struct_names[(role, sname)] = 'Struct_' + sname[2:] if sname.startswith('S_') else sname
                continue
            if used[nm] > 1:
                seen[nm] += 1
                nm = f'{nm}_{seen[nm]}' if nm != 'Vector3' else nm
            struct_names[(role, sname)] = nm
    return struct_names


def item_label(idx):
    return str(idx).replace('?', '.then.').replace(':', '.else.')


def build_named(c, jn, struct_names, role, items, names, structs, owner_key=None):
    """Return items with resolved 'name' and named references (deep copy, JSON friendly)."""
    out = []
    used = collections.Counter()
    index_name = {}

    def gen_name(it, base):
        ix = str(it.get('index', ''))
        sc = ix.rsplit('.', 1)[0] if '.' in ix else ''
        used[(sc, base)] += 1
        n = used[(sc, base)]
        return base if n == 1 else f'{base}{n}'

    # first pass: names for indices (also inside groups) so references resolve
    def pass1(its):
        for it in its:
            k = it['kind']
            idx = it.get('index')
            nm = names.get(idx)
            if k == 'align':
                continue
            if nm is None:
                nm = it.get('name_hint')
            if nm is None:
                if k == 'struct':
                    nm = struct_names.get((role, it['ref']), it['ref'])
                elif k in ('array',):
                    nm = 'Entries'
                elif k == 'union':
                    nm = 'Variant'
                elif k == 'cond':
                    nm = 'Optional'
                else:
                    nm = 'Field' + item_label(idx).replace('.', '_')
            index_name[idx] = gen_name(it, nm)
            for key in ('items', 'then', 'else'):
                if key in it and isinstance(it[key], list):
                    pass1(it[key])
            if k == 'union':
                for cv, case in it['cases'].items():
                    if isinstance(case, list):
                        pass1(case)
    pass1(items)

    def ref(r):
        if r is None:
            return None
        if 'field' in r:
            d = {'field': index_name.get(r['field'], r['field'])}
            if 'times' in r:
                d['times'] = r['times']
            if 'minus' in r:
                d['minus'] = r['minus']
            return d
        return dict(r)

    def conv(its):
        res = []
        for it in its:
            k = it['kind']
            d = {'name': index_name.get(it.get('index')), 'index': item_label(it.get('index', ''))}
            if k == 'align':
                res.append({'type': 'align_to_byte'})
                continue
            if k == 'field':
                d['type'] = it['type']
                d['bits'] = it['bits']
                if it.get('const') is not None:
                    d['const'] = it['const']
                if it.get('bool'):
                    d['bool'] = True
                if it.get('aligned'):
                    d['aligned'] = True
            elif k in ('wstring', 'string', 'wstring_z'):
                d['type'] = k
                if k == 'wstring_z' and it.get('max'):
                    d['max_chars'] = it['max']
            elif k == 'bytes':
                d['type'] = 'bytes'
                d['count'] = ref(it['count'])
                d['aligned'] = bool(it.get('aligned'))
            elif k == 'struct':
                d['type'] = 'struct'
                d['struct'] = struct_names.get((role, it['ref']), it['ref'])
            elif k == 'array':
                d['type'] = 'array'
                d['count'] = ref(it['count'])
                d['element'] = conv(it['items'])
            elif k == 'union':
                d['type'] = 'union'
                d['discriminant'] = ref(it['discriminant'])
                cases = {}
                for cv, case in it['cases'].items():
                    if isinstance(case, dict):
                        cases[cv] = {'struct': struct_names.get((role, case['ref']), case['ref'])}
                    else:
                        cases[cv] = conv(case)
                d['cases'] = cases
                models = jn.union_case_models.get((role, owner_key, it.get('index')))
                if models:
                    d['nf_case_models'] = dict(models)
            elif k == 'cond':
                d['type'] = 'optional'
                d['when'] = {'field': ref(it['ref']).get('field') if it.get('ref') else None,
                             'test': it.get('test'), 'op': it.get('op'), 'value': it.get('val'),
                             'mask': it.get('mask'), 'negate': it.get('neg', False)}
                d['then'] = conv(it['then'])
                d['else'] = conv(it['else'])
            else:
                d['type'] = 'unparsed'
                d['note'] = it.get('note')
            res.append(d)
        return res
    return conv(items), index_name


def fixed_bits(fields, struct_defs, depth=0):
    total = 0
    for f in fields:
        t = f['type']
        if t == 'align_to_byte':
            return None
        if t == 'struct':
            s = struct_defs.get(f['struct'])
            if s is None or depth > 20:
                return None
            b = fixed_bits(s['fields'], struct_defs, depth + 1)
            if b is None:
                return None
            total += b
        elif t == 'array' and f['count'] and 'const' in f['count']:
            b = fixed_bits(f['element'], struct_defs, depth + 1)
            if b is None:
                return None
            total += b * f['count']['const']
        elif t == 'bytes' and f['count'] and 'const' in f['count'] and not f.get('aligned'):
            total += 8 * f['count']['const']
        elif t not in ('uint', 'uint8', 'uint16', 'uint64', 'float32'):
            return None
        else:
            total += f['bits'] or 0
    return total


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', required=True)
    args = ap.parse_args()
    import render
    c = load_inputs()
    jn = Join(c)
    msgs = c.lay['messages']
    # pass 1: join
    for m in msgs:
        for role, e in m['roles'].items():
            jn.cur_role = role
            structs = c.lay['structs'].get(role, {})
            if e.get('parse') in ('failed', 'manual'):
                continue
            jn.run_message(m, role, e, structs)
    jn.usage = collections.Counter()
    for m in msgs:
        for role, e in m['roles'].items():
            for sref in set(e.get('structs', [])):
                jn.usage[(role, sref)] += 1
    struct_names = assign_names(c, jn)
    # struct definitions with names
    struct_defs = {'unpack': {}, 'pack': {}}
    struct_used_by = collections.defaultdict(set)
    for role in ('unpack', 'pack'):
        for sname, s in c.lay['structs'].get(role, {}).items():
            votes = {}
            for it_idx in set(k[2] for k in jn.field_votes if k[0] == role and k[1] == sname):
                votes[it_idx] = jn.field_votes[(role, sname, it_idx)].most_common(1)[0][0]
            if (role, sname) in jn.overlay:
                votes = dict(jn.overlay[(role, sname)]['fields'])
            elif is_generic(c, jn, role, sname):
                votes = {}
            fields, _ = build_named(c, jn, struct_names, role, s['items'], votes, c.lay['structs'][role],
                                    owner_key=sname)
            nm = struct_names[(role, sname)]
            struct_defs[role][nm] = {'fields': fields, 'source': sname, 'parse': s['status'],
                                     'nf_aliases': jn.struct_aliases.get((role, sname), []),
                                     'names_from': jn.overlay.get((role, sname), {}).get('source'),
                                     'issues': s.get('issues', []), 'nf_named': sname in
                                     {k[1] for k in jn.struct_votes if k[0] == role} or sname == 'Vector3'}
    for role in ('unpack', 'pack'):
        for nm, s in struct_defs[role].items():
            s['fixed_bits'] = fixed_bits(s['fields'], struct_defs[role])
    # messages
    out_msgs = []
    for m in msgs:
        nf_cls = jn.nf_class(m['nf_name'])
        name = m['nf_name'] or f'Unknown_{m["id_hex"]}'
        fam = family_of(m['nf_name'], nf_cls)
        om = {'id': m['id'], 'id_hex': m['id_hex'], 'name': name, 'nf_name': m['nf_name'],
              'family': fam, 'directions': [], 'layouts': {}, 'client_struct_size': m['struct_size'],
              'handled_by_client_dispatch': m['id'] in c.handled, 'registration_flag': m['flag']}
        for role, e in m['roles'].items():
            key = ROLE_KEY[role]
            om['directions'].append(key)
            names = jn.msg_names.get((m['id'], role), {})
            other = 'pack' if role == 'unpack' else 'unpack'
            if not names and other in m['roles'] and jn.msg_names.get((m['id'], other)):
                sig = lambda its: [(i['kind'], i.get('bits')) for i in its]  # noqa: E731
                if sig(m['roles'][other]['items']) == sig(e['items']):
                    names = jn.msg_names[(m['id'], other)]
            fields, index_name = build_named(c, jn, struct_names, role, e['items'], names,
                                             c.lay['structs'].get(role, {}), owner_key=m['id'])
            conf = confidence(c, m, role, e)
            lay = {'fields': fields, 'confidence': conf, 'parse': e.get('parse'), 'verify': e.get('verify'),
                   'verify_detail': e.get('verify_detail'), 'emulation_runs': e.get('verify_runs'),
                   'issues': e.get('issues', []), 'manual_note': e.get('manual')}
            for f in fields:
                pass
            lay['fixed_bits'] = fixed_bits(fields, struct_defs[role])
            st = jn.stats.get((m['id'], role))
            if st:
                lay['nf'] = st
            ds = jn.disc.get((m['id'], role), [])
            lay['nf_discrepancies'] = clean_disc(ds, index_name, struct_names, role)
            om['layouts'][key] = lay
            for sref in e.get('structs', []):
                struct_used_by[(role, struct_names.get((role, sref), sref))].add(name)
        out_msgs.append(om)
    # NF-only messages (in NexusForever but not registered by this client build)
    ids = {m['id'] for m in msgs}
    nf_only = []
    for opname, val in sorted(c.nf.opcodes.items(), key=lambda x: x[1]):
        if val in ids or opname in ('State', 'State2'):
            continue
        cls = jn.nf_class(opname)
        nf_only.append({'id': val, 'id_hex': f'0x{val:04x}', 'name': opname, 'nf_name': opname,
                        'family': family_of(opname, cls), 'directions': [], 'layouts': {},
                        'nf_only': True, 'nf_file': os.path.relpath(cls.path, NF_DIR) if cls else None})
    for role in ('unpack', 'pack'):
        for nm, s in struct_defs[role].items():
            s['used_by'] = sorted(struct_used_by.get((role, nm), []))
    data = {
        'schema_version': 1,
        'generated': datetime.date.today().isoformat(),
        'source': 'WildStar retail client (WildStar64.exe, build 16042) message (de)serializers; '
                  'names from the NexusForever project (https://github.com/NexusForever/NexusForever) where they align',
        'messages': out_msgs + nf_only,
        'structs': {'s2c': struct_defs['unpack'], 'c2s': struct_defs['pack']},
    }
    os.makedirs(args.out, exist_ok=True)
    render.render_all(data, c, jn, args.out)


def confidence(c, m, role, e):
    if e.get('parse') == 'manual':
        return 'manual'
    if role == 'unpack' and m['nf_name'] and norm(m['nf_name']) in c.oracle and e.get('verify') == 'verified':
        return 'oracle-verified'
    if e.get('verify') == 'verified':
        return 'emulator-verified'
    if e.get('parse') == 'failed':
        return 'unparsed'
    return 'decompile-derived'


def clean_disc(ds, index_name, struct_names, role):
    out = []
    for d in ds:
        r = dict(d)
        if r.get('owner') == 'TOP' and r.get('index') is not None:
            r['field'] = index_name.get(r['index'])
        elif r.get('owner'):
            r['struct'] = struct_names.get((role, r['owner']), r['owner'])
        r.pop('owner', None)
        out.append(r)
    return out


if __name__ == '__main__':
    main()
