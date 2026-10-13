#!/usr/bin/env python3
"""The Siege of Tempest Refuge, Level 1 and Level 2 (docs/research/2026-10-13-siege-of-tempest-refuge.md).

Patches apps/bezgelor_data/priv/data/instances/siege-of-tempest-refuge.json (the research pass is docs/dungeons/siege-of-tempest-refuge.md) and writes the
adventure's public event definitions (public_event_dungeons.json: events 173 and 174 and the sub-events). Every value carries a label: derived (client
tables), reference (an archived public source, the URL in the basis) or guess.

    python3 -I tools/research/siege.py

Needs the research cache (tools/research/q.py; RESEARCH_CACHE=...) for creature rows, spell metadata and factions, and siege_jh.py (the facts of the archived
Jabbithole pages; `siege_jh_build.py` rebuilds it from the page cache).
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from siege_common import *  # noqa: F401,F403,E402
from siege_common import (DOC_PATH, DATA, canonicalise, N, V, A, off, ring, ids, vet_of, faction_of, cname, ML, GS, JHZ, ab, ph, JH)  # noqa: E402
import siege_events as SE  # noqa: E402
import siege_bosses as SB  # noqa: E402
import siege_kits as SK  # noqa: E402
from siege_kits import KINDS, ATTACK_FACTION, trash_kit  # noqa: E402
from crimelords_kits import kit  # noqa: E402
from crimelords_common import hazard  # noqa: E402

PHASE_BASE = 1000
OBJ_COUNT = {o['objective_id']: o['count'] for o in json.load(open(DOC_PATH))['objectives']}
FORUM = 'https://forum.lowyat.net/topic/3279102'


def phase_of(eid, variant, stage):
    return PHASE_BASE + eid * 20 + variant * 10 + stage


# -- spawns -------------------------------------------------------------------------------------------------------------------------

def spawn_entry(sid, cid_ids, name, pos, yaw, basis, faction=None, **extra):
    s = {'id': sid, 'creature_id': cid_ids, 'name': name, 'position': pos, 'yaw': yaw, 'provenance': 'guess', 'basis': basis}
    s.update(extra)
    if faction:
        s['faction1'] = faction
        s['faction2'] = faction
    return s


def division_data(side):
    """{event: [variant 0, variant 1]} of the divisions of `side` (the attackers)."""
    return {eid: [SE.division(eid, side, t) for t in (0, 1)] for eid in SE.SIDES[side]['divisions']}


def event_spawns(side, divisions):
    out = []
    for eid, variants in sorted(divisions.items()):
        for vi, d in enumerate(variants):
            for ui, u in enumerate(d['units']):
                pts = ring(u['at'], u['r'], u['n'], 17 * ui) if u['n'] > 1 and u['r'] else [list(u['at'])] * u['n']
                for k, p in enumerate(pts):
                    cid = u['cid']
                    nm = cname(cid)
                    basis = ('%s; event %d, %s, step %d of the chain. Creature2 %d (derived). The place is %s (guess); the faction names the attackers of this side (Faction2Relationship: '
                             'NPC faction 170 is the Dominion\'s, 171 the Exile\'s)' % (u['note'] or nm, eid, ('the first generator' if vi == 0 else 'the fallback at Skywatch'), u['stage'], cid,
                                                                                         'the lane\'s entrance (a group of three WorldLocation2 anchors in "Western Siege" / "Eastern Siege", derived)'))
                    out.append(spawn_entry('sg-%d-%d-%d-%d' % (eid, vi + 1, ui, k), ids(cid), nm, p, 0, basis, faction=ATTACK_FACTION[side], role=u['role'],
                                           phase=phase_of(eid, vi, u['stage']), event=eid, variant=vi + 1, lane=u['note'] and u['note'].split(' down the ')[-1].split(' ')[0] or None))
    return out


# -- bosses and kits ------------------------------------------------------------------------------------------------------------------

def mine_block(tid, name, cid, mine, note, basis):
    return {
        'id': tid, 'name': name, 'role': 'trash', 'creature_id': ids(cid), 'provenance': 'derived', 'basis': note,
        'script': {'provenance': 'guess', 'basis': basis, 'module': 'HycrestInsurrection.Mine',
                   'encounter': {'leash_range': 60.0, 'auto_attack': False, 'events': False, 'abilities': [],
                                 'phases': [ph(1, 100, 'derived', 'one phase: a mine has no thresholds')], 'stationary': True,
                                 'extra': {'mine': mine, 'basis': basis}}}}


def special_kits():
    out = []
    out.append(mine_block('sg-land-mine', 'Land Mine', 21736, {'mode': 'proximity', 'spell': 72802, 'range': 5.0, 'poll_ms': 500, 'gone_ms': 1500},
                          'Creature2 21736 "Landmine - Galeras Adventure"; Spell4 72802 "Landmine Proximity (at)": 1.2 s cast, circle r10, physical damage, Knockdown 1.5 s, despawn (derived)',
                          'The land mines of "Avoid Land Mines" and of the Warbot\'s Bomb Threat: a player who comes within 5 m sets one off (the trigger range is ours: guess)'))
    out.append(mine_block('sg-shadow-mine', 'Shadow Mine', 45589, {'mode': 'fuse', 'spell': 44544, 'after_ms': 800, 'gone_ms': 6800},
                          'Creature2 45589 "Shadow Mine - Stalker Boss"; Spell4 44544 "Shadow Blast": 6 s cast, circle r8, technology damage, despawn (derived)',
                          'The Stalker boss\'s mine blasts six seconds after it appears; the tether to a player (Spell4 44541) is not built (#296)'))
    out.append(mine_block('sg-shadow-trap', 'Shadow Trap', 51748, {'mode': 'proximity', 'spell': 52915, 'range': 3.0, 'poll_ms': 400, 'gone_ms': 1200},
                          'Creature2 51748 "Shadow Cage Target - Stalker Boss - Galeras Adventure Veteran"; Spell4 52915 "Envelop": 0.75 s cast, circle r2, Stun 8 s (derived)',
                          'A veteran trap stuns a player who steps within 3 m (the trigger range is ours: guess)'))
    out.append(mine_block('sg-med-kit', 'Combat Med Kit', 22314, {'mode': 'fuse', 'spell': 29423, 'after_ms': 6000, 'gone_ms': 2000},
                          'Creature2 22314 "A-Team Medical Kit"; Spell4 29423 "Medpack Heal": despawn and heal (derived)',
                          'The Medic\'s medpack heals the A-team six seconds after it is thrown (the delay is ours: guess); killing it first stops it'))
    # creatures that act through their own spells
    probe_n = kit('sg-assault-probe-exile', 'Exile Assault Probe', ids(51717), 'dominion-assault-probe-23-veteran', None, hp=SK.hp_of('dominion-assault-probe-23-veteran'),
                  note='Creature2 51717 (Exile) / 51718 (Dominion) "Assault Probe - Tank Boss": it runs at the group and detonates (Spell4 52811 "Assault Probe Detonation": 2 s cast, circle r4, technology damage, Blind 4 s, despawn) (derived); the detonation every 3 s is ours (guess)',
                  extra_abilities=[ab('Assault Probe Detonation', 52811, 1500, 3000, 'self', 'derived (Spell4 52811) / guess (cadence)', 'The probe detonates beside its target', jitter=500)])
    probe_n['creature_id'] = {N: 51717}
    probe_d = kit('sg-assault-probe-dominion', 'Dominion Assault Probe', ids(51718), 'dominion-assault-probe-23-veteran', None, note=probe_n['basis'], hp=SK.hp_of('dominion-assault-probe-23-veteran'),
                  extra_abilities=[ab('Assault Probe Detonation', 52811, 1500, 3000, 'self', 'derived (Spell4 52811) / guess (cadence)', 'The probe detonates beside its target', jitter=500)])
    out += [probe_n, probe_d]
    # the Hellfire probes (no ability list exists; the detonation 45844 has no effects in the table)
    for cid in (47163, 47164):
        out.append(kit('sg-%d' % cid, cname(cid), ids(cid), 'exile-hellfire-probe-23', None, hp=SK.hp_of('dominion-hellfire-probe-23'),
                       note='Creature2 %d "%s - Hellfire Tank": a melee probe the tank releases (Spell4 45840); its detonation 45844 has no effects in the table, so it only strikes (derived / guess)' % (cid, cname(cid))))
    # the Sonic Tunnellers of the Sonic boss (veteran)
    for cid, slug in ((51719, 'sonic-tunneller-23'), (51731, 'sonic-tunneller-23')):
        out.append(kit('sg-%d' % cid, 'Sonic Tunneller', ids(cid), slug, None, hp=SK.hp_of(slug),
                       note='Creature2 %d (the Sonic boss\'s veteran add); ability list: the archived page %s (reference): Sound Tunnel 52850 and Sound Blast 52871, the proxies of the base spells 52847 / 52851 (derived)' % (cid, slug),
                       extra_abilities=[ab('Sound Tunnel', 52847, 3000, 14000, 'target', 'derived (Spell4 52847: 10 s channel, a 4 m x 2 m lane, 52850 proxy: technology damage 2 and a push) / reference (the page lists the proxy) / guess (cadence)', 'A lane of sound', jitter=1500)]))
    # the Engineer's turrets and bots
    for cid in (30711, 30718):
        out.append(kit('sg-%d' % cid, "Engineer's Turret", ids(cid), 'engineers-turret-23', None, stationary=True, hp=SK.hp_of('engineers-turret-23'),
                       note='Creature2 %d "Engineer\'s Turret - Galeras Adventure": built by Construct Turret (Spell4 34369); its Turret Blast is Spell4 29412 (a 3 m x 30 m lane, 3 s channel) (derived / guess that it is the turret\'s own)' % cid,
                       extra_abilities=[ab('Turret Blast', 29412, 2000, 5000, 'target', 'derived (Spell4 29412) / guess (that the turret uses it)', 'The turret fires down a lane', jitter=500)]))
    for cid, slug in ((22402, 'sparks-23'), (22403, 'hack-23')):
        out.append(kit('sg-%d' % cid, cname(cid), ids(cid), slug, slug + '-veteran', hp=SK.hp_of(slug), note='Creature2 %d (the Uplink bot the Engineer boss calls); ability list: archived page %s (reference)' % (cid, slug)))
    out.append(SB.projections('dominion'))
    out.append(SB.projections('exile'))
    return out


def kits_for_both():
    out = []
    seen = set()
    for side in ('dominion', 'exile'):
        for kind in ('rocket', 'rifle', 'saboteur', 'sniper', 'specialist', 'shock', 'enforcer', 'assault', 'hellfire', 'buster', 'guardian'):
            cid = KINDS[side][kind]
            if cid in seen:
                continue
            seen.add(cid)
            k = trash_kit(cid)
            if k:
                out.append(k)
    return out


def all_bosses():
    out = []
    for side in ('dominion', 'exile'):
        out += SB.bosses_for(side) + SB.ateam_for(side)
    return out


# -- the behaviour table for the map script ----------------------------------------------------------------------------------------------

def behaviours():
    """Creature2 id (normal and veteran) -> how the map script moves it and what it does to the defence (kinds are ours: guess)."""
    out = {}
    per_kind = {
        'rocket': dict(mode='flag', stand=24.0, dps=240, gen=0.05, range=26.0),
        'rifle': dict(mode='flag', stand=24.0, dps=220, gen=0.05, range=26.0),
        'sniper': dict(mode='flag', stand=34.0, dps=300, gen=0.05, range=40.0),
        'specialist': dict(mode='flag', stand=3.0, dps=260, gen=0.06, range=6.0),
        'shock': dict(mode='flag', stand=3.0, dps=280, gen=0.06, range=6.0),
        'enforcer': dict(mode='flag', stand=3.0, dps=280, gen=0.06, range=6.0),
        'guardian': dict(mode='flag', stand=3.0, dps=200, gen=0.04, range=6.0),
        'saboteur': dict(mode='saboteur', stand=10.0, dps=120, gen=0.0, range=20.0),
        'assault': dict(mode='tank', stand=22.0, dps=520, gen=0.45, range=30.0),
        'hellfire': dict(mode='tank', stand=18.0, dps=420, gen=0.40, range=22.0),
        'buster': dict(mode='buster', stand=4.0, dps=0, gen=0.0, range=6.0),
    }
    for side, kinds in KINDS.items():
        for kind, cid in kinds.items():
            if kind in per_kind:
                for c in SE.both([cid]):
                    out[str(c)] = dict(per_kind[kind], kind=kind, side=side)
    for key, name, c_ex, c_do, *_ in SB.PAIRS:
        for cid, side in ((c_ex, 'exile'), (c_do, 'dominion')):
            for c in SE.both([cid]):
                out[str(c)] = dict(mode='boss', stand=14.0, dps=1100, gen=0.8, range=30.0, kind='boss', side=side)
    for key, name, c_ex, c_do, *_ in SB.ATEAM:
        for cid, side in ((c_ex, 'exile'), (c_do, 'dominion')):
            for c in SE.both([cid]):
                out[str(c)] = dict(mode='boss', stand=12.0, dps=520, gen=0.3, range=26.0, kind='miniboss', side=side)
    return out


def adventure(divisions_by_side):
    sides = {}
    for side, spec in SE.SIDES.items():
        defenders = spec['defenders']
        sides[side] = {
            'defenders': defenders, 'attackers_faction': ATTACK_FACTION[side], 'defenders_faction': ATTACK_FACTION[defenders],
            'main_event': spec['main'], 'divisions': spec['divisions'], 'bridge_event': spec['bridge'], 'debrief_event': spec['debrief'],
            'waves_objective': spec['waves_objective'], 'integrity_objective': spec['integrity'], 'fall_back_objective': spec['fall_back'], 'hold_out_objective': spec['hold_out'],
            'medal_objectives': dict(zip(('bronze', 'silver', 'gold'), spec['medals'])), 'bridge_objective': 182 if spec['bridge'] == 83 else 183, 'challenge_objective': spec['challenge'], 'survive_objectives': {str(k): v for k, v in spec['survive'].items()},
            'kinds': KINDS[side], 'player_faction': 167 if defenders == 'exile' else 166,
        }
    d = {
        'rounds': 5, 'rounds_provenance': 'reference',
        'rounds_basis': 'Five of the ten divisions are played in a run, each four waves and a boss ([ML], reference); the objective "Defeat waves of ... attackers" counts 5 (PublicEventObjective 564 / 565, derived).',
        'position_event': SE.POSITION_EVENT, 'regroup_event': SE.REGROUP_EVENT, 'position_objectives': {'deploy': 685, 'command': 1515}, 'regroup_objective': 173,
        'places': {
            'theatres': SE.THEATRES, 'start': SE.START, 'bridge': SE.BRIDGE, 'bridge_wl': 15788, 'generator_radius': 8.0,
            'provenance': 'guess',
            'basis': ('The generator is WorldLocation2 16199 (derived: "Report to Commander Kriton at the generator", objective 216) and QuestDirectionEntry 3690 (r 8) at 15 m from it; the second generator is '
                      'QuestDirectionEntry 3691 (r 8) at Skywatch, which the guides\' "first generator" implies (derived / reference: [ML]). The three entrances are the three groups of three '
                      'WorldLocation2 anchors in the zone "Western Siege" (4122) and the fallback\'s two are the two groups in "Eastern Siege" (4127) (derived anchors, guess that they are entrances); '
                      'the flags are 32 m from the generator toward each entrance (guess); the troopers wait on the five anchors beside the generator (44031-44035, derived anchors) and, at Skywatch, 44036-44040; '
                      'the opening stands at Kit Brinny\'s place (WorldLocation2 49783). The guides name only "North, Mid and South" ([ML]).')},
        'sides': sides, 'divisions': {},
        'behaviour': behaviours(),
        'behaviour_provenance': 'guess',
        'behaviour_basis': ('How the attackers move and what they do to the defence is our design: the infantry march to the flag of their lane and stand at their weapon\'s range; Assault and Hellfire Tanks rush the '
                            'generator ([ML]: "rush the generator") and fire at it; Saboteurs run to it and plant a bomb ([ML]: "plant bombs on the generator; defusable"); a Bunker Buster, slow, '
                            'destroys the generator when it arrives ([ML]: "destroy the generator on arrival"); bosses come down the middle lane and hold the line. The numbers (damage per second, '
                            'generator damage per two seconds) are guesses, listed in docs/design/designed-values.md.'),
        'combat': {'tick_ms': 2000, 'march_speed': 5.5, 'buster_travel_s': 75, 'difficulty_scale': {'normal': 1.0, 'veteran': 1.5}, 'turret_damage': 520, 'turret_range': 42.0,
                   'sabotage_ms': 30000, 'sabotage_range': 24.0, 'buster_range': 12.0, 'provenance': 'guess',
                   'basis': 'Troopers and turrets hit the nearest attacker in range every two seconds; attackers within their range hit the nearest trooper or turret (and the generator, when they have arrived). Sabotaged! (Spell4 44807, Stun 30 s) is the saboteurs\' hit on a turret (derived: "Sabotaged! - GalerasAdv - Saboteur - Defense Turrets").'},
        'turrets': {'exile': 30746, 'dominion': 21633, 'per_flag': 2, 'provenance': 'derived',
                    'basis': 'Creature2 30746 "Exile Laser Defense Turret" / 21633 "Dominion Laser Defense Turret", Group Fodder (derived); Turret Blast 29412 / 63430 (a 3 m x 30 m lane); two at each flag (guess)'},
        'saboteur': {'cloak': 29232, 'charge': 22105, 'setup_spell': 29237, 'setup_ms': 8000, 'plant_range': 14.0, 'fuse_ms': 10000, 'bomb_spell': 29218, 'defuse_spell': 29217, 'bomb_damage': 6.0, 'provenance': 'derived',
                     'basis': 'Set Up the Bomb 29237 (8 s cast: a Saboteur that dies or is stopped plants nothing) summons Creature2 22105 Saboteur\'s Explosive Charge, whose Time Bomb 29218 is a 10 s cast, circle r15; Diffuse Bomb 29217 (4 s cast) stops it (derived). A defused bomb costs nothing; an exploded one 6 percent of the generator (guess).'},
        'generator': {'creature': 21642, 'start': 100.0, 'gold': 90.0, 'gold_veteran': 95.0, 'silver': 1.0, 'creature_health': 69298, 'provenance': 'reference',
                      'basis': ('Gold: the first generator above 90 percent; silver above 1 percent; bronze: completion ([ML], [GS]); veteran gold above 95 percent (' + FORUM + ', unconfirmed); '
                                'Creature2 21642 Generator, 55,331 - 69,298 health on the archived page (reference; the integrity bar is 100 points, PublicEventObjective 1701 / 1702, derived).')},
        'hazards': {
            'artillery': {'spell': 29023, 'caster': 56572, 'faction': 691, 'every_ms': 1800, 'count': 2, 'linger_ms': 6600, 'radius': 70.0, 'provenance': 'derived',
                          'basis': 'Spell4 29023 "Artillery Strike": 2 s cast, 4.3 s channel, circle r10, physical damage and a push (derived); "Avoid the Artillery Barrage" is a 30 s timed win (derived: objectives 76, 87, ...). Two strikes every 1.8 s on random players (guess).'},
            'mines': {'creature': 21736, 'every_ms': 3000, 'count': 2, 'cap': 8, 'radius': 24.0, 'provenance': 'derived',
                      'basis': 'Creature2 21736 Land Mine (Detonate 72802); "Avoid Land Mines" is a 30 s timed win (derived: objectives 78, 82, 95, ...). Two mines every 3 s near random players, eight at most (guess).'}},
        'morale': {'start': 100.0, 'drain_per_s': 0.04, 'death_cost': 4.0, 'tiers': [60.0, 30.0, 0.0], 'weary': {'normal': 53269, 'veteran': 53261}, 'haggard': {'normal': 53270, 'veteran': 53262},
                   'exhausted': {'normal': 53271, 'veteran': 53263}, 'provenance': 'guess',
                   'basis': ('Morale drains over time and faster on deaths; at 60, 30 and 0 the group is Weary, Haggard and Exhausted: -5 / -10 / -15 percent output and -20 / -30 / -40 percent dash regeneration '
                             '(reference: [ML]; derived: Spell4 44645 / 44657 / 44667 and their normal and veteran effects 53269-53271 / 53261-53263). The drain (0.04 a second: Exhausted after about 42 minutes) and '
                             'four points a death are ours.')},
        'fatigue': {'spells': [44992, 44993, 44994], 'second_wind': [63704, 63706, 63707], 'provenance': 'derived',
                    'basis': 'Combat Fatigue (Rez Limiter) T1-T3, Stun 8 / 16 / 24 s, and Second Wind, a heal, with the death count of the player (derived: Spell4 44992-44994, 63704-63707); applied when a dead player is back on their feet. "No resurrection during boss fights" ([ML]) is not enforced (#296).'},
        'finale': {'airstrike': {'every_ms': 1200, 'count': 3, 'fall_back_count': 1, 'every_fall_back_ms': 2000}, 'ships': {'exile': 21495, 'dominion': 22163, 'cast': {'exile': 29397, 'dominion': 29375}},
                   'ship_height': 40.0, 'ship_radius': 70.0, 'provenance': 'guess',
                   'basis': ('"Fall back to the Generator" (20 s) and "Hold out against the Assault" (25 s) are timed wins (derived: objectives 1703 / 1704 and 2204 / 2205). The airstrike is Artillery Strikes on players '
                             '(a few more in the second half) with the attackers\' attack ships overhead casting Aerial Bombardment 29375 / 29397 (derived: Creature2 22163 / 21495); the rate is ours.')},
        'troops': troops(),
        'training': {'spells': [34332, 34333, 34334, 34335, 34336, 34337, 34338, 34340, 34342], 'bars': [34343, 34344, 34345, 34346], 'command_aura': 43992, 'provenance': 'derived',
                     'basis': 'Spell4 34332-34342 "L2/L3 ... Minion Training" are the level-up spells the player casts, 34343-34346 the action bars, 43992 "Commanding Troops" (derived). That the client shows the bars from the aura is not known (#297).'},
        'ateam': {'in_memoriam': SB.IN_MEMORIAM, 'ids': {s: [m[2] if s == 'exile' else m[3] for m in SB.ATEAM] for s in ('exile', 'dominion')}, 'provenance': 'derived',
                  'basis': 'Enraged In Memoriam (Spell4 52873 "ATeam"): AssaultRating x1.25 for the survivors when a member falls (derived; that it is the A-team\'s reaction to a death is a guess)'},
        'debrief': {'exile': {'talk': 22266, 'intro': 22276, 'scout_objective': 1513, 'talk_objective': 216, 'listen_objective': 2203},
                    'dominion': {'talk': 22268, 'intro': 22471, 'scout_objective': 1514, 'talk_objective': 217, 'listen_objective': 2202}, 'listen_ms': 34000, 'provenance': 'derived',
                    'basis': 'Debriefing events 90 / 91: report to Commander Kriton / Colonel Audax at the generator, talk to Kit Brinny / Lieutenant Feraakh, listen for 34 s (derived: objectives 216, 217, 1513, 1514, 2202, 2203; TargetGroup 6070 / 6071)'},
        'timeout_ms': 5_400_000,
    }
    events = {}
    for side, divisions in divisions_by_side.items():
        for eid, variants in sorted(divisions.items()):
            vs = []
            for vi, dd in enumerate(variants):
                stages = sorted({u['stage'] for u in dd['units']})
                vs.append({'label': 'at the first generator' if vi == 0 else 'at Skywatch (the fallback)', 'chain': dd['chain'], 'phases': {str(s): phase_of(eid, vi, s) for s in stages}})
            events[str(eid)] = {'name': division_names[eid], 'side': side, 'variants': vs, 'deadline_ms': {}, 'provenance': 'guess',
                                'basis': 'Chain: the division\'s objectives in id order, four waves then the boss; units and credit: tools/research/siege_events.py (' + variants[0]['text'] + ')'}
            d['divisions'][str(eid)] = {'side': side, 'name': division_names[eid], 'steps': variants[0]['steps'], 'boss_objective': variants[0]['boss_objective'],
                                        'survive_objective': SE.SIDES[side]['survive'][eid], 'boss_stage': variants[0]['boss_stage']}
    d['events'] = events
    d['provenance'] = 'guess'
    d['basis'] = ('The tables give the events, their objectives (counts, failure times, texts), the creatures and their spells; the guides give the shape (waves, a boss through the middle, morale, '
                  'the generator, the bridge). Where the flags are, how the troopers fight and how big a wave is, nobody published: those are ours and labelled.')
    return d


division_names = {}


def troops():
    sp = {'exile': dict(vanguard=34372, commando=34374, grenadier=34375, engineer=34376, shock_troop=34379, sniper=34380, demolitionist=34381, pyro=34382, medic=34383),
          'dominion': dict(vanguard=34387, commando=34388, grenadier=34389, engineer=34390, shock_troop=34391, sniper=34392, demolitionist=34393, pyro=34394, medic=34395)}
    training = dict(vanguard=34332, commando=34333, grenadier=34334, engineer=34335, shock_troop=34336, pyro=34337, medic=34338, sniper=34340, demolitionist=34342)
    tiers = {
        'grunt': dict(level=1, mult=1.0, hp=1.0, range=22.0, class_='melee', parent=None),
        'vanguard': dict(level=2, mult=1.5, hp=1.15, range=6.0, class_='melee', parent='grunt'),
        'commando': dict(level=2, mult=2.0, hp=1.15, range=32.0, class_='ranged', parent='grunt'),
        'grenadier': dict(level=2, mult=1.6, hp=1.15, range=26.0, class_='tech', parent='grunt'),
        'engineer': dict(level=3, mult=1.8, hp=1.6, range=6.0, class_='melee', parent='vanguard'),
        'shock_troop': dict(level=3, mult=2.2, hp=1.6, range=6.0, class_='melee', parent='vanguard'),
        'sniper': dict(level=3, mult=3.0, hp=1.6, range=44.0, class_='ranged', parent='commando'),
        'demolitionist': dict(level=3, mult=2.4, hp=1.6, range=36.0, class_='ranged', parent='commando', anti_vehicle=2.0),
        'pyro': dict(level=3, mult=2.3, hp=1.6, range=14.0, class_='tech', parent='grenadier'),
        'medic': dict(level=3, mult=1.2, hp=1.6, range=26.0, class_='tech', parent='grenadier', heal=0.08),
    }
    return {
        'grunts': {'exile': [30725, 45995], 'dominion': [30738, 45997]}, 'rally': {'exile': 30713, 'dominion': 30714}, 'count': 5,
        'base_health': JH['tempest-refuge-grunt-23'][1], 'base_dps': 300, 'tiers': tiers, 'spells': sp, 'training': training, 'default_next': {'grunt': 'vanguard', 'vanguard': 'engineer', 'commando': 'sniper', 'grenadier': 'pyro'},
        'provenance': 'guess',
        'basis': ('Five troopers (the objectives count 5: PublicEventObjective 685 / 1515, derived) of Creature2 30725 / 45995 (Exile) or 30738 / 45997 (Dominion) Tempest Refuge Grunt, 9,535 health '
                  '(archived Jabbithole tempest-refuge-grunt-23, reference). The tree is the training spells\': Vanguard (melee), Commando (ranged), Grenadier (technical), then Engineer or Shock Troop, '
                  'Sniper or Demolitionist, Pyro or Medic (derived: Spell4 34372-34395; [ML] names the same classes). The health multiplier is the spells\' prop42 (1.15, 1.6); the damage multipliers '
                  'follow their AssaultRating and property values (1.5-3.0 times a Grunt\'s 300 damage a second, ours: guess). Fighting is scripted (the creature AI does not fight creatures).'),
    }


def event_definitions(divisions_by_side):
    """public_event_dungeons.json entries."""
    out = []
    flags = {r['ID']: r.get('publicEventObjectiveFlags', 0) for r in json.load(open(os.path.join(DATA, 'public_event_objectives.json')))['publiceventobjective']}
    BASIS = ('Objectives, counts and failure times: PublicEventObjective rows (derived). Creatures: read from the objective texts ("Kill Dominion Rocket Troopers") and the creature table (derived); '
             'the sizes of the waves and the lanes are designed (guess): see the adventure block of siege-of-tempest-refuge.json and docs/research/2026-10-13-siege-of-tempest-refuge.md. ')
    BASIS_OTHER = ('Objectives, counts, failure times, flags and texts: PublicEventObjective rows (derived); the way the script drives them is designed (guess): see the adventure block of '
                   'siege-of-tempest-refuge.json and docs/research/2026-10-13-siege-of-tempest-refuge.md. ')
    for side, divisions in divisions_by_side.items():
        spec = SE.SIDES[side]
        medals = spec['medals']
        out.append({
            'id': spec['main'], 'name': 'The Siege of Tempest Refuge (%s defend)' % spec['defenders'].capitalize(), 'start': {'kind': 'script'}, 'scope': 'instance', 'cooldown_ms': 0, 'idle_reset_ms': 3_600_000,
            'medal': 'points', 'thresholds': [1000, 2000, 3000], 'bonus': list(medals), 'hold_unless_failed': list(medals), 'may_fail': list(medals), 'points': {str(m): 1000 for m in medals},
            'provenance': 'guess',
            'basis': ('The adventure\'s own event. The three unnamed initial objectives %d-%d (derived: flags 0x2000205, no text, no target) are taken for the bronze, silver and gold medal (guess, as the '
                      'Malgrave Trail\'s 5222-5224): gold holds unless the first generator drops to 90 percent (95 on veteran) or less, silver unless it falls, bronze unless the adventure is lost; each is worth 1000 points '
                      'against the thresholds 1000 / 2000 / 3000 (designed). The reference: gold above 90 percent, silver above 1 percent, bronze for completion ([ML], [GS]).' % (medals[0], medals[2]))})
        for eid, variants in sorted(divisions.items()):
            d = variants[0]
            e = {'id': eid, 'name': '%s (Siege of Tempest Refuge)' % division_names[eid], 'start': {'kind': 'script'}, 'scope': 'instance', 'cooldown_ms': 0, 'idle_reset_ms': 3_600_000, 'provenance': 'guess',
                 'basis': BASIS + 'Order: four waves and the boss, as the guides describe ([ML]). ' + d['text']}
            credit = {}
            counts = {}
            for v in variants:
                credit.update(v['credit'])
                counts.update(v['counts'])
            for step in d['steps']:
                # a timed window whose table count is 0 (the land mines) gets one, so that a script (the GM's skip) can end it early; the timer ends it anyway
                if step['kind'] in ('artillery', 'mines') and OBJ_COUNT.get(step['objective']) == 0:
                    counts[step['objective']] = 1
            e['credit'] = {str(k): v for k, v in sorted(credit.items())}
            e['counts'] = {str(k): v for k, v in sorted(counts.items())}
            e['bonus'] = [spec['survive'][eid]]
            out.append(e)
        # position your troops, regroup, bridge, debrief are defined once below
    out.append({'id': 204, 'name': 'Position Your Troops (Siege of Tempest Refuge)', 'start': {'kind': 'script'}, 'scope': 'instance', 'cooldown_ms': 0, 'idle_reset_ms': 3_600_000, 'provenance': 'guess',
                'credit': {'1515': {'activate': [30725, 45995, 30738, 45997, 51543, 51594, 51544, 51595]}},
                'basis': BASIS_OTHER + 'The five troopers are commanded (activated) and sent to a flag: both objectives count the five (derived: 685 "Deploy your Forces" completes the event, 1515 "Command your Troops" is ActivateTargetGroup TG7703).'})
    out.append({'id': 78, 'name': 'Regroup (Siege of Tempest Refuge)', 'start': {'kind': 'script'}, 'scope': 'instance', 'cooldown_ms': 0, 'idle_reset_ms': 3_600_000, 'provenance': 'guess',
                'basis': BASIS_OTHER + '"Level up surviving Troopers and redeploy your forces" (derived: 173, a Script objective of count 5 that completes the event): the script advances it with every trooper levelled and redeployed.'})
    for eid, wl in ((83, 15788), (84, 15788)):
        out.append({'id': eid, 'name': 'Cross the Bridge to Skywatch (Siege of Tempest Refuge)', 'start': {'kind': 'script'}, 'scope': 'instance', 'cooldown_ms': 0, 'idle_reset_ms': 3_600_000, 'provenance': 'guess',
                    'basis': BASIS_OTHER + 'The first generator has fallen: every member crosses the bridge (WorldLocation2 15788, derived: objective 182 / 183 "Cross the bridge to Skywatch", a gather objective) while a barrage falls (30 s timed win, 221 / 222).'})
    for eid, talk, scout, objs in ((90, 22266, 22276, (216, 1513)), (91, 22268, 22471, (217, 1514))):
        out.append({'id': eid, 'name': 'Debriefing (Siege of Tempest Refuge)', 'start': {'kind': 'script'}, 'scope': 'instance', 'cooldown_ms': 0, 'idle_reset_ms': 3_600_000, 'provenance': 'guess',
                    'credit': {str(objs[0]): {'interact': [talk]}, str(objs[1]): {'interact': [scout]}},
                    'basis': BASIS_OTHER + 'Report to the commander at the generator, talk to the scout, listen for 34 s (derived: TalkTo 216 / 217 and 1513 / 1514, TimedWin 2203 / 2202 completes the event).'})
    return out


def write_definitions(divisions_by_side):
    path = os.path.join(DATA, 'public_event_dungeons.json')
    doc = json.load(open(path))
    new = event_definitions(divisions_by_side)
    new_ids = {e['id'] for e in new}
    keep = [e for e in doc['events'] if e['id'] not in new_ids]
    doc['events'] = sorted(keep + new, key=lambda e: e['id'])
    json.dump(canonicalise(doc), open(path, 'w'), indent=2)
    return len(new)


EXIT_BASIS = ('Creature2 36869 "Exit Simulation - Adventure - Exits Instance" (derived: the exit that every adventure shares): beside the start at Kit Brinny\'s place and beside the generator, '
              'where the debriefing ends (guess)')


def main():
    doc = json.load(open(DOC_PATH))
    from crimelords_common import row as _row, tx as _tx
    for eid in range(57, 77):
        r = _row('PublicEvent', eid)
        division_names[eid] = _tx(r['localizedTextIdName']) if r else str(eid)
    doc['level']['normal_creature_level'] = 30
    doc['level']['veteran_creature_level'] = 50
    dom, exi = division_data('dominion'), division_data('exile')
    by_side = {'dominion': dom, 'exile': exi}
    bosses = all_bosses()
    doc['encounters'] = bosses
    doc['trash'] = kits_for_both() + special_kits()
    exits = [('sg-exit-start', SE.START, 'start'), ('sg-exit-generator', off(SE.GENERATOR, 12.0, 6.0), 'the generator')]
    spawns = event_spawns('dominion', dom) + event_spawns('exile', exi) + [
        {'id': sid, 'creature_id': {N: 36869}, 'name': 'Exit Simulation', 'position': pos, 'yaw': 0.0, 'provenance': 'guess', 'basis': EXIT_BASIS, 'role': 'portal', 'phase': 0,
         'entity_type': 14, 'display_info': 22237, 'faction1': 219, 'faction2': 219} for sid, pos, _ in exits]
    doc['spawns'] = spawns
    doc['adventure'] = adventure(by_side)
    doc['entrances'] = [e for e in doc['entrances'] if e.get('kind') not in ('start', 'exit_portal')] + [
        {'kind': 'start', 'position': SE.START, 'yaw': 0.0, 'world_location_id': 49783, 'world_id': 1233, 'provenance': 'guess',
         'basis': 'Kit Brinny\'s place (WorldLocation2 20717 and the formation round it, 49783, derived): the opening "Position Your Troops" happens there (guess that it is where the group arrives)'}] + [
        {'kind': 'exit_portal', 'label': 'Exit Simulation (%s)' % where, 'world_id': 1233, 'creature_id': 36869, 'position': pos, 'yaw': 0.0, 'provenance': 'guess', 'basis': EXIT_BASIS}
        for _, pos, where in exits]
    doc['medals'] = {'event_id': {'exile_defends': 173, 'dominion_defends': 174}, 'provenance': 'guess', 'timer_minutes': None,
                     'basis': ('Bronze: completion; silver: the first generator above 1 percent; gold: above 90 percent (veteran 95: unconfirmed) ([ML], [GS], ' + FORUM + '); implemented as the three held bonus objectives '
                               '5231-5233 / 5234-5236 of the adventure\'s event.')}
    doc['expected_completion_minutes'] = 35
    doc['expected_completion_basis'] = 'Five divisions of four waves and a boss with a regroup between: our estimate (guess); no guide gives a time'
    doc['expected_completion_provenance'] = 'guess'
    doc['generated_by'] = 'tools/research/siege.py (Level 2, docs/research/2026-10-13-siege-of-tempest-refuge.md)'
    notes = [n for n in doc.get('notes', []) if not n.startswith('Level 2')]
    notes.append('Level 2 (docs/research/2026-10-13-siege-of-tempest-refuge.md): bosses, kits, events, the defence: tools/research/siege.py')
    doc['notes'] = notes
    json.dump(canonicalise(doc), open(DOC_PATH, 'w'), indent=1, ensure_ascii=False)
    n = write_definitions(by_side)
    print('patched siege-of-tempest-refuge.json: %d spawns, %d bosses, %d kits; wrote %d event definitions' % (len(spawns), len(bosses), len(doc['trash']), n))


if __name__ == '__main__':
    main()
