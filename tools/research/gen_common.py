import sys, re, json
sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from sp import *
from cond import SKIP

CC_NAMES = {r['ID']: tx(r['localizedTextIdName']) for r in T['CCStates']}


def telegraph_obj(tid):
    t = row('TelegraphDamage', tid)
    if not t:
        return None
    o = {'telegraph_damage_id': tid, 'shape': SHAPE.get(t['damageShapeEnum'], t['damageShapeEnum']),
         'params': [round(t['param%02d' % i], 2) for i in range(6)]}
    while o['params'] and o['params'][-1] == 0:
        o['params'].pop()
    if t['telegraphTimeStartMs'] or t['telegraphTimeEndMs']:
        o['time_ms'] = [t['telegraphTimeStartMs'], t['telegraphTimeEndMs']]
    if t['xPositionOffset'] or t['zPositionOffset']:
        o['offset'] = [round(t['xPositionOffset'], 2), round(t['zPositionOffset'], 2)]
    if t['rotationDegrees']:
        o['rotation_deg'] = round(t['rotationDegrees'], 1)
    return o


def spell_obj(s):
    b = row('Spell4Base', s['spell4BaseIdBaseSpell'])
    d = re.sub(r'\s*-\s*Tier \d+$', '', s['description'] or '')
    o = {'spell4_id': s['ID'], 'spell4_base_id': s['spell4BaseIdBaseSpell'], 'name': tx(b['localizedTextIdName']) if b else '',
         'internal': d.strip(), 'label': 'derived'}
    if s['castTime']: o['cast_ms'] = s['castTime']
    if s['channelMaxTime']: o['channel_ms'] = s['channelMaxTime']
    if s['channelPulseTime']: o['channel_pulse_ms'] = s['channelPulseTime']
    if s['spellCoolDown']: o['cooldown_ms'] = s['spellCoolDown']
    if s['spellDuration'] and s['spellDuration'] < 4294967295: o['duration_ms'] = s['spellDuration']
    if s['targetMaxRange']: o['range'] = round(s['targetMaxRange'], 1)
    tl = [telegraph_obj(t) for t in TEL_BY_SPELL.get(s['ID'], [])]
    tl = [t for t in tl if t]
    if tl: o['telegraphs'] = tl
    effs = sorted(EFF_BY_SPELL.get(s['ID'], []), key=lambda e: e['orderIndex'])
    if effs:
        o['effects'] = sorted(set(EFF.get(e['effectType'], 'E%d' % e['effectType']) for e in effs))
    cc = sorted(set(CC_NAMES.get(e['dataBits00'], e['dataBits00']) for e in effs if EFF.get(e['effectType']) == 'CCStateSet'))
    if cc: o['cc'] = cc
    sm = [e['dataBits00'] for e in effs if EFF.get(e['effectType']) == 'SummonCreature']
    if sm: o['summons'] = sm
    px = [e['dataBits00'] for e in effs if EFF.get(e['effectType'], '').startswith('Proxy')]
    if px: o['proxies'] = px
    dt = sorted(set({1: 'physical', 2: 'tech', 3: 'magic'}.get(e['damageType'], e['damageType']) for e in effs if EFF.get(e['effectType']) in ('Damage', 'DistributedDamage', 'DistanceDependentDamage')))
    if dt: o['damage_type'] = dt
    return o


def spells_matching(pattern, skip=True):
    rx = re.compile(pattern)
    out = []
    for s in T['Spell4']:
        d = s['description'] or ''
        if rx.search(d) and not (skip and SKIP.search(d)) and 'DEPRECAT' not in d:
            out.append(spell_obj(s))
    return out


def creature_obj(cid):
    c = row('Creature2', cid)
    diff = row('Creature2Difficulty', c['creature2DifficultyId'])
    tier = row('Creature2Tier', c['creature2TierId'])
    arch = row('Creature2ArcheType', c['creature2ArcheTypeId'])
    o = {'creature_id': cid, 'name': tx(c['localizedTextIdName']), 'internal': c['description'], 'label': 'derived',
         'level': [c['minLevel'], c['maxLevel']], 'faction_id': c['factionId'],
         'difficulty_id': c['creature2DifficultyId'], 'difficulty': tx(diff['localizedTextIdTitle']).replace('Rank: ', '') if diff else None,
         'tier_id': c['creature2TierId'], 'archetype_id': c['creature2ArcheTypeId']}
    if diff and tier and arch and c['maxLevel'] == 50:
        # the server's creature formula (BezgelorWorld.CreatureProperties), shared with the ground-truth tools
        hp = _ours().max_health(cid, 50)
        if hp:
            o['est_max_health'] = hp
            o['est_max_health_label'] = ("derived: the creature formula (BaseHealth' + 14 x Stamina', final build tables; "
                                         "docs/design/semantic-registry.md) at level 50")
    return o


_OURS = []


def _ours():
    if not _OURS:
        gt = __import__('os').path.join(__import__('os').path.dirname(__import__('os').path.abspath(__file__)), '..', 'ground_truth')
        sys.path.insert(0, gt)
        import scope  # noqa: E402  (tools/ground_truth/scope.py)
        _OURS.append(scope.Ours())
    return _OURS[0]


def loc_obj(lid):
    l = row('WorldLocation2', lid)
    if not l:
        return None
    z = row('WorldZone', l['worldZoneId'])
    return {'world_location2_id': lid, 'world_id': l['worldId'], 'world_zone_id': l['worldZoneId'],
            'zone': tx(z['localizedTextIdName']) if z else None,
            'position': [round(l['position0'], 2), round(l['position1'], 2), round(l['position2'], 2)],
            'radius': round(l['radius'], 1), 'facing_quat': [round(l['facing%d' % i], 4) for i in range(4)], 'label': 'derived'}


def objectives(peid):
    out = []
    for o in T['PublicEventObjective']:
        if o['publicEventId'] == peid:
            tg = row('TargetGroup', o['objectId']) if o['objectId'] else None
            d = {'objective_id': o['ID'], 'type': o['publicEventObjectiveTypeEnum'], 'count': o['count'],
                 'text': tx(o['localizedTextId']).strip(), 'flags': o['publicEventObjectiveFlags'], 'label': 'derived'}
            if o['objectId']: d['target_group_id'] = o['objectId']
            if tg and tg['type'] == 1: d['creature_ids'] = [tg['data%d' % i] for i in range(7) if tg['data%d' % i]]
            if o['worldLocation2Id']: d['location'] = loc_obj(o['worldLocation2Id'])
            if o['failureTimeMs']: d['timer_ms'] = o['failureTimeMs']
            out.append(d)
    return out


def md_spell_rows(spells, label_note=''):
    rows = []
    for s in spells:
        tel = '; '.join('%s%s%s' % (t['shape'], t['params'], (' %d-%dms' % tuple(t['time_ms'])) if 'time_ms' in t else '') for t in s.get('telegraphs', [])[:3])
        if len(s.get('telegraphs', [])) > 3:
            tel += ' (+%d)' % (len(s['telegraphs']) - 3)
        timing = []
        if 'cast_ms' in s: timing.append('cast %.1fs' % (s['cast_ms'] / 1000))
        if 'channel_ms' in s: timing.append('channel %.1fs' % (s['channel_ms'] / 1000))
        if 'cooldown_ms' in s: timing.append('cd %.0fs' % (s['cooldown_ms'] / 1000))
        notes = ', '.join(s.get('effects', []))
        if s.get('cc'): notes += '; CC ' + '/'.join(map(str, s['cc']))
        if s.get('summons'): notes += '; summons ' + ','.join(map(str, s['summons']))
        rows.append('| %s | %d | %s | %s | %s | derived |' % (s['name'].replace('|', '/'), s['spell4_id'], tel or '-', ', '.join(timing) or '-', (s['internal'] + ' — ' + notes).replace('|', '/')))
    return rows
