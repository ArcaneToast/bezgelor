"""The places and public events of War of the Wilds as playable data (Level 2): the map, the intro "The Short Straw" (events 170 / 171), the strategy
objectives (175 / 176), Assist Your Ally (165) and the adventure's own event (158).

The client's tables give the events with their objectives (type, count, failure time, flags, anchors, texts), the creatures and their spells, and a
handful of anchors (the Skeech and Moodie bases, the three shrines, the intro's places). They do not give the 13 control points' places, the lanes,
how big an army is or how it fights: those are ours and labelled guess; the client's own HUD addon (UI/AdventureNorthernWilds) and the guides give the shape.

Written into instances/war-of-the-wilds.json (`adventure`, `spawns`) and public_event_dungeons.json.
"""
import json
import re

from wotw_common import *  # noqa: F401,F403
from wotw_common import A, off, ring, ids, nv, N, V, vet_of, DATA, DOC_PATH, AW, TTH, OC, UI, dist, lerp  # noqa: E402

_doc = json.load(open(DOC_PATH))
OBJ = {(o['event_id'], o['objective_id']): o for o in _doc['objectives']}

# -- the map -----------------------------------------------------------------------------------------------------------------------------------

START = A(20275)                 # WorldLocation2 20275 (zone "Northern Wilds", r7, QuestDirectionEntry 1417): the way in, east of the Coldburrow Cavern
SKEECH_BASE = A(48741)           # QuestDirectionEntry 3694 (zone "Coldburrow Cavern", r8): the Skeech base
MOODIE_BASE = A(19299)           # PublicEvent 158's own anchor, objective 408 / 1659 (r10, zone "Samu-Samu Run"): the Giant Moodie Totem
VILLAGE_GATE = A(45903)          # the cavern's exit to Coldburrow Village
INTRO = dict(cave_npc=A(19180), node=A(38047), observe=A(20285), control_point=A(20336), warrior=A(20341), commander=A(20344))
SHRINE_WL = {'corrupter': 37997, 'hoarfrost': 37995, 'glaciax': 37996}   # the three Ancient Shrines: Icefury Canyon (north), the middle, Glaciax's Rise (south)

# the route from the Skeech base to the Moodie lair: the waypoints the 13 control points are laid along (guess: the terrain is not extracted)
ROUTE = [SKEECH_BASE, VILLAGE_GATE, A(20336), [4640.0, -738.0, -5500.0], [4600.0, -735.0, -5400.0], A(37997), [4450.0, -735.0, -5420.0], [4360.0, -742.0, -5560.0],
         A(37995), [4260.0, -725.0, -5720.0], [4170.0, -710.0, -5800.0], A(37996), [4090.0, -702.0, -5700.0], [4030.0, -698.0, -5560.0], [3985.0, -696.0, -5420.0], MOODIE_BASE]
# the 13 control points, as route positions (guess; the guides' order: 1-6 round the village and the north, the spider's shrine, 8-10 down the canyon to the crossroads
# (flag 9 is "the Xroads", [OC]), the giant's shrine, 12-13, the third boss to the south, then 14-16 to the lair: [TTH] numbers 17 stops, three of them bosses and the last the lair)
TOTEMS = [
    (A(20336), 'WorldLocation2 20336, the intro\'s retake point (derived anchor)'),
    ([4660.0, -737.0, -5560.0], 'on the route north of the village'),
    ([4625.0, -736.0, -5470.0], 'on the route north of the village'),
    ([4600.0, -731.0, -5395.0], 'at the canyon mouth, short of the spider\'s shrine'),
    ([4540.0, -726.0, -5350.0], 'beside Icefury Canyon'),
    ([4505.0, -727.0, -5405.0], 'beside Icefury Canyon'),
    ([4430.0, -735.0, -5455.0], 'the canyon pass after the spider ([TTH] 8-10)'),
    ([4390.0, -742.0, -5520.0], 'the canyon pass after the spider ([TTH] 8-10)'),
    ([4352.0, -745.0, -5572.0], 'the crossroads in the middle (flag 9, [OC]) beside the giant\'s shrine'),
    ([4280.0, -735.0, -5690.0], 'south of the giant ([TTH] 12-13)'),
    ([4215.0, -722.0, -5760.0], 'south of the giant ([TTH] 12-13)'),
    ([4040.0, -700.0, -5600.0], 'toward the lair ([TTH] 14-16)'),
    ([3990.0, -697.0, -5440.0], 'toward the lair ([TTH] 14-16)'),
]
GUARD_OFFSETS = [(5.0, 3.0), (-4.0, 4.5), (3.0, -5.0)]


# -- the intro: "The Short Straw" -----------------------------------------------------------------------------------------------------------------

SIDES = {
    'exile': dict(intro=170, strategy=175, professor=26867, commander=26868, warrior=26961, warrior_faction=170, champions='dominion', champion_faction=170, player_faction=167,
                  objectives=dict(meet=508, rootbrutes=509, build=510, observe=511, moodies=512, follow=513, retake=514, warrior=515, commander=516, briefing=2473),
                  strategy_obj=dict(nodes5=566, champions4=567, moodies20=568, shrine=569, survive=570, targeted=571, nodes3=2219), name='Commander Breza'),
    'dominion': dict(intro=171, strategy=176, professor=27056, commander=27057, warrior=27102, warrior_faction=171, champions='exile', champion_faction=171, player_faction=166,
                     objectives=dict(meet=542, rootbrutes=543, build=544, observe=545, moodies=546, follow=547, retake=549, warrior=550, commander=551, briefing=2474),
                     strategy_obj=dict(nodes5=572, champions4=573, moodies20=574, shrine=575, survive=576, targeted=577, nodes3=2220), name='Colonel Rakaar'),
}
PHASE_BASE = 17000


def phase_of(eid, stage):
    return PHASE_BASE + eid * 10 + stage


def U(stage, cid, n, at, r=0.0, role='npc', note=None, faction=None, entity_type=None):
    return {'stage': stage, 'cid': cid, 'n': n, 'at': list(at), 'r': r, 'role': role, 'note': note, 'faction': faction}


def intro(side):
    """The intro of a side: a chain of ten steps (the objectives in id order, which is also the story's), the units of each step and what credits each."""
    sp = SIDES[side]
    ob = sp['objectives']
    eid = sp['intro']
    order = [ob[k] for k in ('meet', 'rootbrutes', 'build', 'observe', 'moodies', 'follow', 'retake', 'warrior', 'commander', 'briefing')]
    node, totem = (26916, 26889)
    units = [
        U(0, sp['professor'], 1, INTRO['cave_npc'], note='Meet %s in the Skeech cave (%d)' % (cname(sp['professor']), ob['meet'])),
        U(1, 25961, 3, INTRO['node'], 6.0, 'enemy', 'Kill Rootbrutes guarding the mysterious energy source (%d, Exterminate, count designed 3)' % ob['rootbrutes'], faction=892),
        U(2, node, 1, INTRO['node'], note='Build a Skeech Totem on the mysterious energy source (%d, ActivateTargetGroup TG2983): the Energy Node, Control Point - NWADV - Intro' % ob['build'], faction=884),
        U(3, sp['professor'], 1, INTRO['observe'], note='Observe the Skeech outside the cave (%d, TalkTo at WL20285)' % ob['observe']),
        U(4, 26046, 2, INTRO['control_point'], 6.0, 'enemy', 'Kill Moodies guarding the nearby control point (%d, KillTargetGroup TG2991, count 2)' % ob['moodies'], faction=891),
        U(6, totem, 1, INTRO['control_point'], note='Retake the captured Control Point (%d, ActivateTargetGroup TG2983: the Moodie Totem, Captured Control Point - NWADV - Intro)' % ob['retake'], faction=219),
        U(7, sp['warrior'], 1, INTRO['warrior'], note='Kill the %s Warrior (%d, Script at WL20341)' % ('Dominion' if side == 'exile' else 'Exile', ob['warrior']), role='enemy', faction=sp['warrior_faction']),
        U(8, sp['commander'], 1, INTRO['commander'], note='Meet with %s near the cave entrance (%d, TalkTo at WL20344)' % (cname(sp['commander']), ob['commander'])),
    ]
    chain = [[o] for o in order]
    credit = {
        ob['meet']: {'interact': [sp['professor']]},
        ob['build']: {'activate': [node]},
        ob['observe']: {'interact': [sp['professor']]},
        ob['retake']: {'activate': [totem]},
        ob['warrior']: {'kill': [sp['warrior']]},
        ob['commander']: {'interact': [sp['commander']]},
        ob['rootbrutes']: {'kill': [25961, 52511]},
    }
    counts = {ob['meet']: 1, ob['rootbrutes']: 3, ob['observe']: 1}
    return {'chain': chain, 'units': units, 'credit': credit, 'counts': counts, 'order': order}


def intro_spawns(side):
    d = intro(side)
    out = []
    eid = SIDES[side]['intro']
    for ui, u in enumerate(d['units']):
        pts = ring(u['at'], u['r'], u['n'], 23 * ui) if u['n'] > 1 and u['r'] else [list(u['at'])] * u['n']
        for k, p in enumerate(pts):
            cid = u['cid']
            s = {'id': 'wotw-%d-%d-%d' % (eid, ui, k), 'creature_id': ids(cid), 'name': cname(cid), 'position': p, 'yaw': 0, 'provenance': 'guess',
                 'basis': '%s; event %d, step %d of the chain. Creature2 %d (derived). The place is %s (guess)' % (
                     u['note'], eid, u['stage'], cid, 'a derived anchor' if u['at'] in (INTRO['observe'], INTRO['control_point'], INTRO['warrior'], INTRO['commander'], INTRO['cave_npc'], INTRO['node']) else 'ours'),
                 'role': u['role'], 'phase': phase_of(eid, u['stage']), 'event': eid, 'variant': 1}
            if u['faction']:
                s['faction1'] = u['faction']
                s['faction2'] = u['faction']
            out.append(s)
    return out


# -- event definitions ---------------------------------------------------------------------------------------------------------------------------------

BASIS = ('Objectives, counts, failure times, flags and texts: PublicEventObjective rows (derived). Creatures and places: ours where the tables give none (guess); the way the '
         'map script drives the events is designed: see the adventure block of war-of-the-wilds.json and docs/research/2026-10-13-war-of-the-wilds.md. ')


def event_definitions():
    out = []
    medals = (5228, 5229, 5230)
    out.append({
        'id': 158, 'name': 'War of the Wilds (adventure)', 'start': {'kind': 'script'}, 'scope': 'instance', 'cooldown_ms': 0, 'idle_reset_ms': 3_600_000,
        'medal': 'points', 'thresholds': [1000, 2000, 3000], 'bonus': list(medals), 'hold_unless_failed': list(medals), 'may_fail': list(medals),
        'points': {str(m): 1000 for m in medals}, 'counts': {'462': 1}, 'provenance': 'guess',
        'basis': ('The adventure\'s own event: the three resource bars (408 "Destroy the Giant Moodie Totem", 1658 "Skeech Totem Health", 1659 "Moodie Totem Health", ResourcePool of 100; derived) driven '
                  'by the map script, the optional "Request Assistance" (462), the rookie challenge (5185, not built) and three unnamed initial objectives 5228-5230 (derived: flags 0x2000205, no text, no target) '
                  'taken for the bronze, silver and gold medal (guess, as the Malgrave Trail\'s 5222-5224): bronze holds for completion, silver unless the conditions below are missed, gold unless the second '
                  'optional is missed; each is worth 1000 points against the thresholds 1000 / 2000 / 3000 (designed). The reference: bronze completion, silver 5 more champion kills than team deaths, all 13 totems '
                  'and one optional objective, gold two ([OC]; [AW] words the bronze differently)')})
    out.append({'id': 165, 'name': 'Assist Your Ally! (War of the Wilds)', 'start': {'kind': 'script'}, 'scope': 'instance', 'cooldown_ms': 0, 'idle_reset_ms': 3_600_000, 'provenance': 'guess',
                'counts': {'443': 1}, 'basis': BASIS + '"An Ally has requested your assistance" (derived: objective 443, a Script objective of count 1 with a 25 s limit): started when a player requests assistance (Spell4 31967), advanced when one answers (Spell4 31962).'})
    for side, sp in SIDES.items():
        d = intro(side)
        e = {'id': sp['intro'], 'name': 'The Short Straw (War of the Wilds, %s)' % side, 'start': {'kind': 'script'}, 'scope': 'instance', 'cooldown_ms': 0, 'idle_reset_ms': 3_600_000, 'provenance': 'guess',
             'basis': BASIS + 'Order: the objectives in id order, which is the story\'s: meet the professor, kill the rootbrutes, build the first totem, observe, kill the Moodies, follow, retake the control point, kill the warrior, meet the commander, the 41 s briefing. ' + UI,
             'credit': {str(k): v for k, v in sorted(d['credit'].items())}, 'counts': {str(k): v for k, v in sorted(d['counts'].items())}, 'enter': [sp['objectives']['follow']]}
        out.append(e)
        so = sp['strategy_obj']
        out.append({'id': sp['strategy'], 'name': '(Optional) Execute %s\'s Strategy (War of the Wilds)' % sp['name'], 'start': {'kind': 'script'}, 'scope': 'instance', 'cooldown_ms': 0, 'idle_reset_ms': 3_600_000,
                    'provenance': 'guess', 'sequence': [], 'counts': {str(so['survive']): 1, str(so['champions4']): 4, str(so['targeted']): 1},
                    'basis': BASIS + 'The seven strategy objectives (derived: %s; every one has the completes-the-event flag 0x10 and a failure time) are started one at a time by the map script (the '
                             'order is designed: [AW], [OC]); the Script objectives (kill champions, the targeted champion) are advanced by the map script, the others are credited by the engine (the Energy Node '
                             'and shrine activations, Moodie kills).' % ', '.join(str(v) for v in so.values())})
    return out


def write_definitions():
    path = os.path.join(DATA, 'public_event_dungeons.json')
    doc = json.load(open(path))
    new = event_definitions()
    new_ids = {e['id'] for e in new}
    keep = [e for e in doc['events'] if e['id'] not in new_ids]
    doc['events'] = sorted(keep + new, key=lambda e: e['id'])
    json.dump(canonicalise(doc), open(path, 'w'), indent=2)
    return len(new)
