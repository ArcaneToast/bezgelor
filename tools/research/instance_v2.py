"""One instance data format: bezgelor.instance.v2 (master plan F4b).

The dungeon research (bezgelor.instance.v1, docs/dungeons/README.md), the raid
research and the world boss research (docs/raids/README.md) wrote
apps/bezgelor_data/priv/data/instances/*.json in three shapes. This module
turns any of them into the one shape the server loads
(BezgelorData.Instances), and the generators call it before writing:

    gen_json.py (dungeons, adventures)  -> from_dungeon_v1
    gen_raid.py (raids)                 -> from_raid
    gen_wb.py (world bosses)            -> from_world_bosses

Every label becomes `source` (derived | reference | guess) plus a free-text
`basis` (the table row, URL or reasoning); the raid shape's `label` text and
URL `source` are kept in `basis`. `script` blocks (F3 encounter scripts) are
copied untouched. The format is documented in docs/dungeons/README.md
("Data format v2").

Usage (idempotent; v2 files pass through):

    python3 tools/research/instance_v2.py apps/bezgelor_data/priv/data/instances/*.json
"""
import json
import os as _os
import sys as _sys
_sys.path.insert(0, _os.path.join(_os.path.dirname(_os.path.abspath(__file__)), '..', 'provenance'))
from canon import canonicalise  # noqa: E402  (provenance + basis, docs/design/provenance.md)
import math
import re
import sys

SCHEMA = 'bezgelor.instance.v2'
CLASSES = ('derived', 'reference', 'guess')

# World.tbl `type` -> instance kind (NexusForever MapType names the
# instanced ones: MiniDungeon 1, Adventure 6, Dungeon 11).
KIND_BY_WORLD_TYPE = {1: 'expedition', 6: 'adventure', 9: 'raid', 10: 'micro', 11: 'dungeon'}

GROUP_SIZE = {
    'dungeon': (5, 'reference', 'WildStar dungeons were five-player content (group finder role check: 1 tank, 1 healer, 3 DPS).'),
    'adventure': (5, 'reference', 'Adventures were five-player group content.'),
    'expedition': (5, 'reference', 'Shiphands/expeditions scaled from 1 to 5 players.'),
}

LOCKOUT = {
    'dungeon': ('none', 'reference', 'Dungeons had no lockout: they could be run repeatedly (rewards were gated by medals and daily queue bonuses, not saves).'),
    'adventure': ('none', 'reference', 'Adventures had no lockout.'),
    'expedition': ('none', 'reference', 'Expeditions had no lockout.'),
    'raid': ('weekly', 'reference', 'Raids saved progress weekly (https://wildstar.fandom.com/wiki/Raid).'),
    'world_boss': ('none', 'reference', 'World bosses are open-world public events, not instances; their reward is per kill.'),
}


def classify(text):
    """A free-text label ('derived: ... - guess') -> derived | reference | guess."""
    t = (text or '').lower()
    if 'guess' in t:
        return 'guess'
    if t.startswith('reference'):
        return 'reference'
    if t.startswith('derived'):
        return 'derived'
    return 'guess'


def norm_label(obj):
    """`label` (+ URL `source`) -> `source` class + `basis`, in place; recursive (not into scripts)."""
    if isinstance(obj, list):
        for x in obj:
            norm_label(x)
        return obj
    if not isinstance(obj, dict):
        return obj
    if 'label' in obj and isinstance(obj['label'], str):
        label = obj.pop('label')
        url = obj.get('source')
        cls = classify(label)
        basis = label
        if isinstance(url, str) and url not in CLASSES:
            basis = f'{label} ({url})' if label else url
        if obj.get('basis'):
            basis = f"{obj['basis']}; {basis}"
        obj['source'] = cls
        if basis and basis != cls:
            obj['basis'] = basis
    for k, v in obj.items():
        if k == 'script':
            continue
        if isinstance(v, (dict, list)):
            norm_label(v)
    return obj


def creature_ref(cid, veteran=None):
    if isinstance(cid, dict):
        return {k: v for k, v in cid.items() if k in ('normal', 'veteran') and v}
    out = {'normal': cid}
    if veteran:
        out['veteran'] = veteran
    return out


def yaw_from_quat(q):
    """Degrees about +y from a WorldLocation2 facing quaternion [x, y, z, w]."""
    if not q:
        return 0.0
    x, y, z, w = q
    return round(math.degrees(math.atan2(2 * (x * z + y * w), 1 - 2 * (x * x + y * y))), 1)


def _world_from_text(*texts):
    for t in texts:
        m = re.search(r'world (\d+)', t or '')
        if m:
            return int(m.group(1))
    return None


def _creature_from_text(*texts):
    for t in texts:
        m = re.search(r'creature (\d+)', t or '')
        if m:
            return int(m.group(1))
    return None


def _portal_from_text(*texts):
    for t in texts:
        m = re.search(r'InstancePortal (\d+)', t or '')
        if m:
            return int(m.group(1))
    return None


def _defaults(out):
    kind = out['kind']
    if 'group_size' not in out and kind in GROUP_SIZE:
        n, src, basis = GROUP_SIZE[kind]
        out['group_size'] = {'max': n, 'source': src, 'basis': basis}
    if 'lockout' not in out and kind in LOCKOUT:
        period, src, basis = LOCKOUT[kind]
        out['lockout'] = {'period': period, 'source': src, 'basis': basis}
    out.setdefault('entrances', [])
    out.setdefault('spawns', [])
    out.setdefault('encounters', [])
    return out


def from_dungeon_v1(d):
    out = dict(d)
    out['schema'] = SCHEMA
    world = d['world_id']
    entrances = []
    for e in d.get('entrances', []):
        e = dict(e)
        text = ' '.join(str(e.get(k, '')) for k in ('label', 'basis'))
        other_world = _world_from_text(e.get('label'), e.get('basis'))
        if 'open-world' in text or (other_world and other_world != world):
            e.setdefault('kind', 'open_world_portal')
            e.setdefault('world_id', other_world)
            cid = _creature_from_text(e.get('basis'))
            if cid:
                e.setdefault('creature_id', cid)
            pid = _portal_from_text(e.get('basis'))
            if pid:
                e.setdefault('instance_portal_id', pid)
        else:
            e.setdefault('kind', 'start')
            e.setdefault('world_id', world)
        entrances.append(e)
    out['entrances'] = entrances
    out['spawns'] = [dict(s, creature_id=creature_ref(s['creature_id'])) for s in d.get('spawns', [])]
    encs = []
    for e in d.get('encounters', []):
        e = dict(e)
        if 'creature_id' in e and e['creature_id'] is not None:
            e['creature_id'] = creature_ref(e['creature_id'])
        encs.append(e)
    out['encounters'] = encs
    return _defaults(norm_label(out))


def from_raid(d):
    w = d.get('world', {})
    out = {
        'schema': SCHEMA,
        'generated_by': 'tools/research/gen_raid.py (raid research, docs/raids/README.md)',
        'slug': d['slug'],
        'name': d['name'],
        'kind': 'raid',
        'world_id': w.get('world_id'),
        'world_asset': (w.get('asset_path') or '').replace('\\', '/'),
        'zone_ids': [w['world_zone_id']] if w.get('world_zone_id') else [],
        'world': w,
        'group_size': {'max': d.get('group_size'), 'source': 'reference',
                       'basis': 'raid size from the raid research (docs/raids/README.md)'},
    }
    meta = d.get('_meta')
    if meta:
        out['meta'] = meta
    ref = d.get('reference') or {}
    lock = ref.get('lockout')
    if lock:
        out['lockout'] = {'period': 'weekly', 'label': lock.get('label', 'reference'),
                          'source': lock.get('source'), 'basis': lock.get('text')}
    pe = d.get('public_event')
    if pe:
        out['public_event_ids'] = [pe['public_event_id']]
        out['public_event'] = pe
    ent = d.get('entrance') or {}
    entrances = []
    if ent.get('portal_creature'):
        ow = ent.get('open_world_spawn') or {}
        e = {'kind': 'open_world_portal', 'label': ow.get('label', 'open-world entrance portal'),
             'creature_id': ent['portal_creature'], 'instance_portal_id': ent.get('instance_portal_id'),
             'world_id': ow.get('world_id'), 'position': ow.get('position'),
             'world_location_id': ow.get('world_location2_id'), 'zone': ow.get('zone')}
        e['source'] = classify(ow.get('label', 'derived'))
        e['basis'] = ow.get('label') or f"Creature2 {ent['portal_creature']} has InstancePortal {ent.get('instance_portal_id')}"
        entrances.append({k: v for k, v in e.items() if v is not None})
    if ent.get('exit_portal_creature'):
        entrances.append({'kind': 'exit_portal', 'label': 'exit portal inside the raid', 'creature_id': ent['exit_portal_creature'],
                          'world_id': w.get('world_id'), 'source': 'derived',
                          'basis': f"Creature2 {ent['exit_portal_creature']} (raid exit portal, docs/raids)"})
    out['entrances'] = entrances

    spawns, encs = [], []
    for e in d.get('encounters', []):
        e = dict(e)
        loc = e.pop('spawn', None)
        creatures = e.get('creatures') or []
        enc = {'id': e.pop('key'), **e}
        if creatures:
            enc['creature_id'] = creature_ref(creatures[0]['creature_id'])
        if loc:
            enc['location'] = loc
            if creatures:
                spawns.append({'id': enc['id'], 'label': f"{enc.get('name')} (boss {enc.get('order', '')})".strip(),
                               'creature_id': creature_ref(creatures[0]['creature_id']),
                               'position': loc['position'], 'yaw': yaw_from_quat(loc.get('facing_quat')),
                               'role': 'boss', 'encounter': enc['id'], 'label_src': loc.get('label', 'derived'),
                               'world_location_id': loc.get('world_location2_id')})
        encs.append(enc)
    for m in d.get('minibosses', []):
        loc = m.get('spawn')
        if loc and m.get('creatures'):
            spawns.append({'id': m['key'], 'label': f"{m.get('objective_text') or m['key']} (miniboss)",
                           'creature_id': creature_ref(m['creatures'][0]['creature_id']), 'position': loc['position'],
                           'yaw': yaw_from_quat(loc.get('facing_quat')), 'role': 'miniboss', 'encounter': m['key'],
                           'label_src': loc.get('label', 'derived'), 'world_location_id': loc.get('world_location2_id')})
    for s in spawns:
        src = s.pop('label_src')
        s['source'] = classify(src)
        s['basis'] = f"objective location WorldLocation2 {s.get('world_location_id')} ({src})"
    out['spawns'] = spawns
    out['encounters'] = encs
    for k in ('minibosses', 'events', 'trash', 'trash_abilities', 'objectives', 'reference'):
        if k in d:
            out[k] = d[k]
    return _defaults(norm_label(out))


def from_world_bosses(d, existing=None):
    """The world-bosses file: `instances[]`, one world_boss entry each. `existing`
    (the current v2 file) keeps hand-written `script` blocks across regeneration."""
    scripts = {}
    for inst in (existing or {}).get('instances', []):
        for e in inst.get('encounters', []):
            if 'script' in e:
                scripts[inst['slug']] = e['script']
    out = {'schema': SCHEMA, 'generated_by': 'tools/research/gen_wb.py (world boss research)', 'meta': d.get('_meta'), 'instances': []}
    for b in d.get('world_bosses', []):
        w = b.get('world', {})
        boss = b.get('boss') or {}
        enc = {'id': b['slug'], 'name': b.get('name'), 'creature_id': creature_ref(boss.get('creature_id')),
               'creatures': [boss] if boss else [], 'adds': b.get('adds', []), 'abilities': b.get('abilities', []),
               'location': b.get('boss_location')}
        script = b.get('script') or scripts.get(b['slug'])
        if script:
            enc['script'] = script
        inst = {'schema': SCHEMA, 'slug': b['slug'], 'name': b.get('name'), 'kind': 'world_boss',
                'world_id': w.get('world_id'), 'world_asset': (w.get('asset_path') or '').replace('\\', '/'),
                'zone_ids': [z['world_zone_id'] for z in b.get('zones', [])], 'zones': b.get('zones', []),
                'public_event_ids': [b['public_event']['public_event_id']] if b.get('public_event') else [],
                'public_event': b.get('public_event'), 'encounters': [enc], 'spawns': [],
                'respawn_controller': b.get('respawn_controller'), 'data_cache': b.get('data_cache'),
                'arrival_countdown_ms': b.get('arrival_countdown_ms'), 'objectives': b.get('objectives', [])}
        if 'reference' in b:
            inst['reference'] = b['reference']
        out['instances'].append(_defaults(norm_label(inst)))
    return out


def convert(d, existing=None):
    if d.get('schema') == SCHEMA:
        return d
    if d.get('schema') == 'bezgelor.instance.v1':
        return from_dungeon_v1(d)
    if 'world_bosses' in d:
        return from_world_bosses(d, existing)
    if d.get('type') == 'raid':
        return from_raid(d)
    raise ValueError('unknown instance data shape')


def write(path, d):
    with open(path, 'w') as f:
        json.dump(canonicalise(d), f, indent=1)
        f.write('\n')


if __name__ == '__main__':
    for p in sys.argv[1:]:
        with open(p) as f:
            d = json.load(f)
        v2 = convert(d)
        write(p, v2)
        print(p, 'v2' if d.get('schema') == SCHEMA else 'converted')
