"""Build apps/bezgelor_data/priv/data/instances/<slug>.json from the dump + a hand-written guess file.

usage: gen_json.py <slug> <guesses.py>
The guesses module defines:
  META = {name, kind, level:{...}, difficulties:{...}, notes:[...]}
  ENTRANCES = [ {label, wl or position, yaw, source, basis} ]
  SPAWNS = [ {id, label, creature:{normal:..., veteran:...} or int, wl or position, yaw, offset, source, basis, pack, encounter} ]
  PACKS = [ {id, label, center:wl or [x,y,z], radius, members:[(creature_n, creature_v, count)], source, basis} ]
  ENCOUNTERS = [ {id, name, objective, creature, groups:[regex...], phases:[...], interrupt_armor, enrage, adds:[...], source notes} ]
  DOORS = [ {creature, opens_on_objective, wl or position, source, basis} ]
"""
import os, sys, re, json, math, pickle, importlib.util, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ws import *

slug, gpath = sys.argv[1], sys.argv[2]
spec = importlib.util.spec_from_file_location('g', gpath)
g = importlib.util.module_from_spec(spec)
spec.loader.exec_module(g)

data = pickle.load(open(f"{S}/dump/{slug}.pkl", 'rb'))
eff, tel = pickle.load(open(S + "/idx.pkl", 'rb'))
W = data['world']
wl = tbl('WorldLocation2'); c2 = tbl('Creature2'); s4 = tbl('Spell4'); sb = tbl('Spell4Base'); td = tbl('TelegraphDamage')
SHAPE = {0: 'circle', 1: 'ring', 2: 'square', 3: 'cross', 4: 'cone', 5: 'pie', 7: 'rectangle', 8: 'long_cone'}


def wlpos(i):
    l = wl[i]
    return [round(l['position0'], 2), round(l['position1'], 2), round(l['position2'], 2)]


def wlyaw(i):
    l = wl[i]
    return round(math.degrees(2 * math.atan2(l['facing1'], l['facing3'])), 1)


def resolve_pos(d):
    if 'wl' in d and d['wl']:
        p = wlpos(d['wl'])
        if d.get('offset'):
            o = d['offset']
            p = [round(p[0] + o[0], 2), round(p[1] + (o[1] if len(o) > 2 else 0), 2), round(p[2] + o[-1], 2)]
        return p
    return [round(x, 2) for x in d['position']]


def cid(c):
    if isinstance(c, dict):
        return {k: v for k, v in c.items() if v}
    return {'normal': c}


def cname(c):
    i = c['normal'] if isinstance(c, dict) else c
    return tx(c2[i]['localizedTextIdName']) if i in c2 else ''


out = collections.OrderedDict()
out['schema'] = 'bezgelor.instance.v1'
out['generated_by'] = 'docs/dungeons research pass 2026-10-10 (not wired into code)'
out['slug'] = slug
out.update(g.META)
out['world_id'] = W
out['world_asset'] = tbl('World')[W]['assetPath'].replace('\\', '/')
out['zone_ids'] = data['zones']
out['public_event_ids'] = [e['id'] for e in data['events']]
out['matching_game_map_ids'] = [i for i, r in sorted(tbl('MatchingGameMap').items()) if r['worldId'] == W]
out['coordinate_note'] = 'position = [x, y, z] with y up (WorldLocation2 position0..2); yaw in degrees about +y from the WorldLocation2 facing quaternion'
out['labels'] = {'derived': 'from client tables (table and row cited in basis)', 'reference': 'from a public guide or video (URL in basis)', 'guess': 'extrapolated (reasoning in basis)'}

ents = []
for e in getattr(g, 'ENTRANCES', []):
    d = {'label': e['label'], 'position': resolve_pos(e), 'yaw': e.get('yaw', wlyaw(e['wl']) if e.get('wl') else 0)}
    if e.get('wl'):
        d['world_location_id'] = e['wl']
    d['source'] = e['source']; d['basis'] = e['basis']
    ents.append(d)
out['entrances'] = ents

# objectives straight from the client
objs = []
for ev in data['events']:
    for o in ev['objectives']:
        d = {'event_id': ev['id'], 'objective_id': o['id'], 'type': o['type'], 'count': o['count'] if o['count'] < 100000 else None,
             'target_group_id': o['tg'] or None, 'creature_ids': o['creatures'], 'world_location_id': o['wl'] or None,
             'medal_points': o['medal'], 'category': o['cat'], 'fail_ms': o['failMs'] or None, 'text': o['short'] or o['text'], 'source': 'derived'}
        if o['wl'] and o['wl'] in wl:
            d['position'] = wlpos(o['wl'])
        objs.append(d)
out['objectives'] = objs

anch = []
lines = open(f"{S}/dump/{slug}.txt").read().split('\n')
refs = {}
for ln in lines:
    m = re.match(r'WL(\d+) .* refs=(.*)$', ln)
    if m:
        refs[int(m.group(1))] = m.group(2)
for i in sorted(data['wls']):
    l = wl[i]
    anch.append({'world_location_id': i, 'position': wlpos(i), 'yaw': wlyaw(i), 'radius': round(l['radius'], 1), 'zone_id': l['worldZoneId'],
                 'referenced_by': refs.get(i) or None, 'use': g.ANCHOR_USE.get(i) if hasattr(g, 'ANCHOR_USE') else None, 'source': 'derived'})
out['anchors'] = anch

doors = []
for d in getattr(g, 'DOORS', []):
    doors.append({'creature_id': d['creature'], 'name': cname(d['creature']), 'opens_on_objective': d.get('opens_on_objective'),
                  'position': resolve_pos(d), 'yaw': d.get('yaw', 0), 'source': d['source'], 'basis': d['basis']})
out['doors'] = doors

spawns = []
for s in g.SPAWNS:
    d = collections.OrderedDict()
    d['id'] = s['id']; d['label'] = s['label']
    d['creature_id'] = cid(s['creature']); d['name'] = cname(s['creature'])
    d['position'] = resolve_pos(s)
    d['yaw'] = s.get('yaw', wlyaw(s['wl']) if s.get('wl') else 0)
    for k in ('pack', 'encounter', 'role'):
        if s.get(k):
            d[k] = s[k]
    d['source'] = s['source']; d['basis'] = s['basis']
    spawns.append(d)
if getattr(g, 'AUTO_SPAWNS', False):
    have = set()
    for s in spawns:
        have |= set(s['creature_id'].values())
    for ev in data['events']:
        for o in ev['objectives']:
            if o['type'] in (0, 1, 8, 12, 17, 4) and o['creatures'] and o['wl'] in wl:
                c0 = o['creatures'][0]
                if c0 in have or c0 not in c2:
                    continue
                have.add(c0)
                d = collections.OrderedDict()
                d['id'] = f"{slug}-o{o['id']}"
                d['label'] = (o['short'] or o['text'])[:80]
                d['creature_id'] = {'normal': c0}
                d['name'] = cname(c0)
                d['position'] = wlpos(o['wl'])
                d['yaw'] = wlyaw(o['wl'])
                d['source'] = 'guess'
                d['basis'] = f"First creature of objective {o['id']}'s target group, placed on the objective anchor WorldLocation2 {o['wl']} (derived anchor; placement guess)."
                spawns.append(d)
for p in getattr(g, 'PACKS', []):
    center = resolve_pos(p)
    members = []
    for m in p['members']:
        cn, cv, n = m
        members += [(cn, cv)] * n
    k = len(members)
    for idx, (cn, cv) in enumerate(members):
        ang = 2 * math.pi * idx / max(k, 1)
        r = p.get('radius', 4) if k > 1 else 0
        pos = [round(center[0] + r * math.cos(ang), 2), center[1], round(center[2] + r * math.sin(ang), 2)]
        d = collections.OrderedDict()
        d['id'] = f"{p['id']}-{idx+1}"
        d['label'] = p['label']
        d['creature_id'] = cid({'normal': cn, 'veteran': cv})
        d['name'] = cname(cn)
        d['position'] = pos
        d['yaw'] = p.get('yaw', 0)
        d['pack'] = p['id']
        d['source'] = 'guess'
        d['basis'] = p['basis'] + ' Members are spread evenly on a circle around the pack centre (layout guess).'
        spawns.append(d)
out['spawns'] = spawns

# encounters with abilities from Spell4
used = set()
encs = []
for e in g.ENCOUNTERS:
    d = collections.OrderedDict()
    for k in ('id', 'name', 'objective_id'):
        if k in e:
            d[k] = e[k]
    d['creature_id'] = cid(e['creature'])
    for k in ('phases', 'interrupt_armor', 'enrage', 'adds', 'mechanics', 'notes', 'implementation'):
        if k in e:
            d[k] = e[k]
    abil = []
    pats = [re.compile(x) for x in e.get('spell_patterns', [])]
    seen_base = set()
    for sid in data['spells']:
        r = s4[sid]
        desc = r['description']
        if sid in used or not any(p.search(desc) for p in pats):
            continue
        name = tx(sb.get(r['spell4BaseIdBaseSpell'], {}).get('localizedTextIdName', 0))
        if 'essaging' in desc or 'MESSAGING' in desc or 'Messaging' in name:
            continue
        if r['spell4BaseIdBaseSpell'] in seen_base and r['tierIndex'] > 1:
            continue
        seen_base.add(r['spell4BaseIdBaseSpell'])
        used.add(sid)
        tels = []
        for tid in tel.get(sid, []):
            t = td.get(tid)
            if t:
                tels.append({'telegraph_damage_id': tid, 'shape': SHAPE.get(t['damageShapeEnum'], t['damageShapeEnum']),
                             'params': [round(t[f'param0{k}'], 2) for k in range(4)], 'start_ms': t['telegraphTimeStartMs'], 'end_ms': t['telegraphTimeEndMs'],
                             'offset_xz': [t['xPositionOffset'], t['zPositionOffset']], 'rotation': t['rotationDegrees']})
        a = collections.OrderedDict()
        a['name'] = name; a['spell4_id'] = sid; a['spell4_base_id'] = r['spell4BaseIdBaseSpell']
        a['client_description'] = desc
        a['cast_ms'] = r['castTime']; a['channel_max_ms'] = r['channelMaxTime'] if r['channelMaxTime'] != 4294967295 else None
        a['cooldown_ms'] = r['spellCoolDown']; a['range'] = [r['targetMinRange'], r['targetMaxRange']]
        if tels:
            a['telegraphs'] = tels
        proxies = sorted(set((x['dataBits00'] or x['dataBits01']) for x in eff.get(sid, []) if x['effectType'] in (25, 26, 19, 94, 96)))
        if proxies:
            a['proxies_spell4_ids'] = proxies
        summons = sorted(set(x['dataBits00'] for x in eff.get(sid, []) if x['effectType'] == 21))
        if summons:
            a['summons_creature_ids'] = summons
        ann = e.get('ability_notes', {}).get(sid)
        if ann:
            a.update(ann)
        a['source'] = a.get('source', 'derived')
        abil.append(a)
    d['abilities'] = abil
    d['sources'] = e.get('sources', [])
    encs.append(d)
out['encounters'] = encs
out['sources'] = getattr(g, 'SOURCES', [])
path = f"{REPO}/apps/bezgelor_data/priv/data/instances/{slug}.json"
import os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
import instance_v2  # noqa: E402  (the one instance data format, F4b)
os.makedirs(os.path.dirname(path), exist_ok=True)
out = instance_v2.from_dungeon_v1(out)
# Keep hand-written encounter `script` blocks (Stormtalon's Lair's bosses,
# docs/research/2026-10-12-stormtalons-lair.md) and spawn `phase`s across regeneration.
if os.path.exists(path):
    import json as _json
    with open(path) as _f:
        old = _json.load(_f)
    scripts = {e.get('id'): e['script'] for e in old.get('encounters', []) if 'script' in e}
    for e in out.get('encounters', []):
        if e.get('id') in scripts:
            e['script'] = scripts[e['id']]
    phases = {s.get('id'): s['phase'] for s in old.get('spawns', []) if 'phase' in s}
    for s in out.get('spawns', []):
        if s.get('id') in phases:
            s['phase'] = phases[s['id']]
instance_v2.write(path, out)
print('wrote', path, len(spawns), 'spawns', len(encs), 'encounters', sum(len(e['abilities']) for e in encs), 'abilities')
