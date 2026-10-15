#!/usr/bin/env python3
"""Designed spawns for the quest creatures the world data does not have (#102).

`creature_spawns.json` is the NexusForever world database: retail captures. Quest
NPCs, objects and monsters that were never captured (phased NPCs, script-spawned
objects) have no spawn, and the quests that need them stop. This tool places them
where the quest says they are, from the client's own tables:

  * receivers: Quest2 WorldLocation2IdReceiver (and the alternate receivers);
  * objective targets: the objective's map markers (QuestObjective
    worldLocationsIdIndicator00-03, WorldLocation2), one per marker, a ring of
    them around a marker when it needs several;
  * with neither: the quest giver's own spawn (labelled so).

Every entry carries a `basis` (and a `provenance`) saying which of those it used. The result,
`apps/bezgelor_data/priv/data/designed_spawns.json`, is checked in so that the
placements can be read, argued with and edited; docs/design/designed-values.md
("Designed spawns") records the rules.

Usage (from the repository root; needs the client tables for display ids):

    python3 tools/designed_spawns/generate.py [--client-db $XDG_DATA_HOME/bezgelor/client-data/DB]
"""
import argparse
import collections
import json
import math
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DATA = os.path.join(ROOT, 'apps/bezgelor_data/priv/data/')
sys.path.insert(0, os.path.join(ROOT, 'tools/tbl_extractor'))

# The quests that matter for levelling a new character (the day-one test): the
# worlds of every faction's start and first levelling zones, up to this level,
# and the quests of the world's own faction or both: Exile Northern Wilds (426),
# Everstar Grove (990) and Alizar (51); Dominion Levian Bay (1387), Crimson Isle
# (870) and the Eastern continent (22).
FACTION_ENUM_OF_WORLD = {426: (0, 2), 990: (0, 2), 51: (0, 2), 1387: (1, 2), 870: (1, 2), 22: (1, 2)}
WORLDS = list(FACTION_ENUM_OF_WORLD)
MAX_LEVEL = 15
# The zones a character levels through (WorldZone names); chain quests of other zones are not placed.
LEVELLING_ZONES = {'Northern Wilds', 'Algoroc', 'Celestion', 'Everstar Grove', 'Crimson Isle', 'Levian Bay', 'Deradune', 'Ellevar', 'Galeras', 'Auroria'}

# Designed values (docs/design/designed-values.md "Designed spawns").
RING_MIN, RING_MAX = 3.0, 12.0   # units from the marker for several spawns on one marker
MAX_SPAWNS_PER_OBJECTIVE = 12
RESPAWN_MS = 60_000              # kill targets and objects to use
NEARBY = 40.0                    # the same creature isn't placed twice this close

# Creatures of the Combat Training Room (an instanced map, #103): placed by its
# instance definition, not in the open world.
TRAINING_ROOM = {70967, 70975, 71386}

KILL = (2, 46)
KILL_GROUP = (8, 16)
ACTIVATE = (5, 9, 12)
ACTIVATE_GROUP = (14, 23)


def load(name):
    d = json.load(open(DATA + name))
    ks = [k for k in d if k != '_comment']
    return d[ks[0]] if len(ks) == 1 else d


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--client-db', default=os.path.expanduser('$XDG_DATA_HOME/bezgelor/client-data/DB'))
    ap.add_argument('--out', default=DATA + 'designed_spawns.json')
    args = ap.parse_args()

    from tbl_extractor import TblExtractor
    entries = collections.defaultdict(list)
    for r in TblExtractor(os.path.join(args.client_db, 'Creature2DisplayGroupEntry.tbl')).extract():
        entries[r['creature2DisplayGroupId']].append(r)

    creatures = {}
    for i in range(1, 5):
        for c in load('creatures_part%d.json' % i):
            creatures[c['ID']] = c
    texts = load('texts.json')
    quests = {q['ID']: q for q in load('quests.json')}
    objectives = {o['ID']: o for o in load('quest_objectives.json')}
    groups = {g['ID']: g for g in load('TargetGroup.json')}
    wl = {w['ID']: w for w in load('world_locations.json')}

    # Spawns the server makes: creatures, and the object kinds Zone.Creatures
    # spawns (8, 12, 19, 14, and HarvestUnits quests are about, which count as
    # spawned here when any exists).
    # (per world: a creature the capture put on another continent is still missing here)
    spawned_ids = collections.defaultdict(set)
    in_world = collections.defaultdict(lambda: collections.defaultdict(list))
    for z in json.load(open(DATA + 'creature_spawns.json'))['zone_spawns']:
        for kind in ('creature_spawns', 'object_spawns', 'resource_spawns'):
            for s in z.get(kind, []):
                cid = s['creature_id']
                in_world[z['world_id']][cid].append(s['position'])
                if kind == 'creature_spawns' or s.get('entity_type') in (8, 12, 19, 14, 5):
                    spawned_ids[z['world_id']].add(cid)

    any_spawned = set().union(*spawned_ids.values())

    def name(cid):
        c = creatures.get(cid)
        return texts.get(str(c.get('localizedTextIdName'))) if c else None

    def members(gid, seen=()):
        g = groups.get(gid)
        if not g or gid in seen:
            return []
        ms = [g.get('data%d' % i, 0) for i in range(7)]
        ms = [m for m in ms if m]
        if g['type'] in (1, 9):
            return ms
        if g['type'] in (10, 11):
            out = []
            for m in ms:
                out += members(m, seen + (gid,))
            return out
        return []

    def named(data, tg):
        if data != 0 and data in creatures and data != tg:
            return [data]
        if tg != 0:
            return members(tg)
        if data != 0:
            return members(data)
        return []

    def targets(o):
        """(role, creature ids) an objective needs, like the day-one bot's plan."""
        t, data, tg = o['type'], o['data'], o.get('targetGroupIdRewardPane', 0)
        if t in KILL:
            return 'kill', [data]
        if t in KILL_GROUP:
            return 'kill', members(data)
        if t == 15:
            # data can be a deleted or "[TEMPLATE]" creature; the objective's TargetGroup then names the targets
            real = data in creatures and not (name(data) or '').startswith('[TEMPLATE]')
            return 'kill', list(dict.fromkeys(([data] if real else members(data)) + members(tg)))
        if t == 5 and tg != 0:
            return 'activate', list(dict.fromkeys(named(data, tg) + members(tg)))
        if t in ACTIVATE and named(data, tg):
            return 'activate', named(data, tg)
        if t in ACTIVATE_GROUP:
            return 'activate', members(data)
        if t == 10:
            return 'activate', [data] if data in creatures else members(data if data else tg)
        if t == 21:
            return 'activate', [data]
        if t == 28 and tg != 0:
            return 'activate', members(tg)
        if t == 32 and tg != 0:
            ms = members(tg)
            return ('activate', ms) if any(has_activate(m) for m in ms) else ('kill', ms)
        if t == 3:
            return 'talk', named(data, tg)
        if t == 18:
            return 'talk', members(data)
        if t == 4 and tg != 0:
            return 'activate', members(tg)
        return None, []

    def has_activate(cid):
        c = creatures.get(cid)
        return bool(c) and any(c.get('spell4IdActivate0%d' % i, 0) for i in range(4))

    def ids_of(c, prefix):
        return [c[k] for k in sorted(c) if k.startswith(prefix) and isinstance(c[k], int) and c[k] > 0]

    givers = collections.defaultdict(list)
    receivers = collections.defaultdict(list)
    for cid, c in creatures.items():
        for q in ids_of(c, 'questIdGiven'):
            givers[q].append(cid)
        for q in ids_of(c, 'questIdReceive'):
            receivers[q].append(cid)

    def quest_objectives(q):
        return [objectives[q[k]] for k in ('objective0', 'objective01', 'objective02', 'objective03', 'objective04', 'objective05')
                if q.get(k) and q[k] in objectives]

    def markers(o):
        out = []
        for i in range(4):
            w = wl.get(o.get('worldLocationsIdIndicator0%d' % i, 0))
            if w:
                out.append(w)
        return out

    def display_info(cid):
        es = sorted(entries.get(creatures[cid].get('creature2DisplayGroupId', 0), []), key=lambda e: e['id'])
        return es[0]['creature2DisplayInfoId'] if es else 0

    placed = collections.defaultdict(list)  # (world, cid) -> [position]
    out = []

    def place(world, cid, pos, zone, quest_id, role, label, respawn):
        for p in placed[(world, cid)]:
            if math.dist(p, pos) < NEARBY and role != 'kill':
                return
        placed[(world, cid)].append(pos)
        spawned_ids[world].add(cid)
        in_world[world][cid].append(list(pos))
        c = creatures[cid]
        level = c.get('maxLevel') or c.get('minLevel') or (quests[quest_id]['conLevel'] if quest_id in quests else 1)
        out.append({
            'world_id': world, 'creature_id': cid, 'position': [round(v, 3) for v in pos],
            'rotation': [0.0, 0.0, 0.0], 'area_id': zone, 'display_info': display_info(cid),
            'faction1': c.get('factionId', 0), 'faction2': c.get('factionId', 0),
            'level': level, 'respawn_time_ms': respawn, 'quest_id': quest_id, 'role': role,
            'name': name(cid), 'basis': label,
            'provenance': 'guess' if label.endswith(': guess') else 'derived',
        })

    def ring(center, radius, j, n):
        if n <= 1:
            return list(center)
        r = max(RING_MIN, min(RING_MAX, radius * 0.5))
        a = 2 * math.pi * j / n
        return [center[0] + r * math.cos(a), center[1], center[2] + r * math.sin(a)]

    def one_pass():
        before = len(out)
        for world in WORLDS:
            offered = {}
            for cid, ps in in_world[world].items():
                c = creatures.get(cid)
                if not c:
                    continue
                for q in ids_of(c, 'questIdGiven'):
                    offered.setdefault(q, []).append((cid, ps[0]))
            for qid in sorted(offered):
                q = quests.get(qid)
                if not q or q['conLevel'] > MAX_LEVEL or q.get('questPlayerFactionEnum') not in FACTION_ENUM_OF_WORLD[world]:
                    continue
                if q['type'] == 5 or q.get('questRepeatPeriodEnum', 0) != 0 or (q.get('flags', 0) & 0x80000):
                    continue
                giver_pos = offered[qid][0][1]
                giver_cid = offered[qid][0][0]

                # receivers
                rec = [r for r in receivers.get(qid, []) if r in creatures and r not in TRAINING_ROOM]
                if rec and not any(r in spawned_ids[world] for r in rec) and not (q.get('flags', 0) & 0x8):
                    locs = [wl.get(q.get('WorldLocation2IdReceiver', 0))] + [wl.get(q.get('worldLocation2IdAltReceiver0%d' % i, 0)) for i in range(3)]
                    locs = [w for w in locs if w and w['worldId'] == world]
                    for cid in rec:
                        if locs:
                            w = locs[0]
                            place(world, cid, (w['position0'], w['position1'], w['position2']), w['worldZoneId'], qid, 'receiver',
                                  'quest %d receiver location (WorldLocation2 %d)' % (qid, w['ID']), 0)
                        elif cid in any_spawned:
                            continue  # handed in on another continent, where it stands
                        else:
                            pos = (giver_pos[0] + 4.0, giver_pos[1], giver_pos[2] + 4.0)
                            place(world, cid, pos, 0, qid, 'receiver',
                                  "beside the quest giver %d (no receiver location in Quest2): guess" % giver_cid, 0)

                # objectives: those with a marker first, so that an objective without
                # one (a checklist of the same creatures) doesn't place them again
                objs = quest_objectives(q)
                objs.sort(key=lambda o: 0 if [m for m in markers(o) if m['worldId'] == world] else 1)
                for o in objs:
                    role, ids = targets(o)
                    if not role or not ids:
                        continue
                    ids = [i for i in dict.fromkeys(ids) if i in creatures and i not in TRAINING_ROOM]
                    if not ids or any(i in spawned_ids[world] for i in ids):
                        continue
                    mk = [m for m in markers(o) if m['worldId'] == world]
                    # Without a marker here the creatures are only invented when they
                    # exist nowhere (a guess beside the quest giver); with one, when
                    # they are missing from this world.
                    if not mk and any(i in any_spawned for i in ids):
                        continue
                    if not mk and all(placed[(world, i)] for i in ids):
                        continue
                    if not mk:
                        ids = [i for i in ids if not placed[(world, i)]]
                    count = max(o.get('count', 1), 1) if role != 'talk' else 1
                    n = max(min(count, MAX_SPAWNS_PER_OBJECTIVE), len(ids)) if role != 'talk' else len(ids)
                    respawn = 0 if role == 'talk' else RESPAWN_MS
                    for j in range(n):
                        cid = ids[j % len(ids)]
                        if mk:
                            m = mk[j % len(mk)]
                            per = sum(1 for k in range(n) if k % len(mk) == j % len(mk))
                            slot = j // len(mk)
                            pos = ring((m['position0'], m['position1'], m['position2']), m['radius'], slot, per)
                            zone = m['worldZoneId']
                            label = 'objective %d marker WorldLocation2 %d (%s of %d)' % (o['ID'], m['ID'], role, n)
                        else:
                            pos = ring((giver_pos[0], giver_pos[1], giver_pos[2]), 20.0, j, n) if n > 1 else (giver_pos[0] + 6.0, giver_pos[1], giver_pos[2])
                            zone = 0
                            label = 'objective %d has no marker: around the quest giver %d: guess' % (o['ID'], giver_cid)
                        place(world, cid, pos, zone, qid, role, label, respawn)
        return len(out) - before

    # Chain quests whose giver is also their receiver and has no spawn in the world (the capture
    # never saw the NPC: "Mender Bender" 6306 and "Save the Keepers" 6304 of Queen Myala Everstar):
    # the NPC stands at the quest's receiver location, the client's own pointer to where it is
    # handed in. Only quests that follow another quest (Quest2 preq_quest0) in a levelling zone.
    zone_rows = {z['id']: z for z in load('zones.json')}

    def zone_family(zid):
        seen = 0
        while zid in zone_rows and seen < 12:
            n = texts.get(str(zone_rows[zid]['name_text_id']))
            if n in LEVELLING_ZONES:
                return n
            zid = zone_rows[zid].get('parent_zone_id')
            seen += 1
        return None

    recv_of = collections.defaultdict(set)
    for cid, c in creatures.items():
        for q in ids_of(c, 'questIdReceive'):
            recv_of[q].add(cid)
    for world in WORLDS:
        for qid in sorted(quests):
            q = quests[qid]
            if (q['conLevel'] > MAX_LEVEL or q.get('questPlayerFactionEnum') not in FACTION_ENUM_OF_WORLD[world] or q['type'] == 5
                    or q.get('questRepeatPeriodEnum', 0) != 0 or not q.get('preq_quest0') or zone_family(q.get('worldZoneId') or 0) is None):
                continue
            gs = [g for g in givers.get(qid, []) if g in recv_of[qid] and g in creatures and g not in TRAINING_ROOM]
            loc = wl.get(q.get('WorldLocation2IdReceiver', 0))
            if not gs or not loc or loc['worldId'] != world or any(g in spawned_ids[world] or g in any_spawned for g in givers.get(qid, [])):
                continue
            place(world, gs[0], (loc['position0'], loc['position1'], loc['position2']), loc['worldZoneId'], qid, 'giver',
                  'quest %d giver is its receiver and has no spawn: at the receiver location (WorldLocation2 %d), after quest %d' % (qid, loc['ID'], q['preq_quest0']), 0)

    # A placed quest giver offers quests of its own, whose receivers and targets
    # may be missing too: go on until nothing new is placed.
    for _ in range(6):
        if one_pass() == 0:
            break

    # Soldier holdouts whose beacon (the unit the player presses F on to start the
    # event) the captures lack: the beacon stands at the mission's location
    # (PathMission target data: WorldLocation2 of the holdout), quest_id 0.
    holdouts = json.load(open(DATA + 'path_mission_targets.json')).get('holdouts', {})
    for mid in sorted(holdouts, key=int):
        h = holdouts[mid]
        world = h['location']['world']
        beacons = [b for b in h.get('beacons', []) if b in creatures]
        if world not in WORLDS or not beacons or any(b in spawned_ids[world] for b in beacons):
            continue
        w = wl.get(h['location'].get('id', 0)) or {}
        place(world, beacons[0], tuple(h['location']['position']), w.get('worldZoneId', 0), 0, 'beacon',
              'holdout path mission %s beacon at the mission location (WorldLocation2 %s)' % (mid, h['location'].get('id')), 0)

    out.sort(key=lambda e: (e['world_id'], e['quest_id'], e['creature_id'], e['position']))
    doc = {
        '_comment': ("Designed spawns for quest creatures the NexusForever world data lacks (#102): "
                     "generated by tools/designed_spawns/generate.py, checked in so the placements can be reviewed and edited. "
                     "Every entry is a designed value (docs/design/designed-values.md, 'Designed spawns'): "
                     "its `basis` says what the position comes from."),
        'worlds': WORLDS, 'max_level': MAX_LEVEL, 'spawns': out,
    }
    json.dump(doc, open(args.out, 'w'), indent=1)
    by_quest = collections.Counter(e['quest_id'] for e in out)
    print('%d spawns for %d quests -> %s' % (len(out), len(by_quest), args.out))
    print(collections.Counter(e['role'] for e in out), collections.Counter(e['basis'].split(':')[-1].strip()[:20] if 'guess' in e['basis'] else 'marker/location' for e in out))


if __name__ == '__main__':
    main()
