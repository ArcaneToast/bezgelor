#!/usr/bin/env python3
"""Space Madness (shiphand, world 2149, public event 390): Level 1.

    python3 -I tools/research/shiphand_space_madness.py

Writes apps/bezgelor_data/priv/data/instances/space-madness.json and the event's entry in public_event_expeditions.json
(docs/research/2026-10-13-shiphands.md). The tables give the event's 26 objectives, the Venture Labs station's anchors (the shuttle, the corridor,
the airlock, the observation deck, the research lab, the hazmat storage, the livestock containment, engineering) and the creatures of the
hallucination waves (`Fire Wave 2 .. 6`, `Electric Wave`, `Shadow Wave`, each with a boss) and the lab event boss (`Exact Change 3.0`); the
archived Jabbithole pages give levels, health and abilities. The order of the steps and where the packs stood are ours.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from shiphand_common import *  # noqa: F401,F403
from shiphand_common import Build, definition, wl, facing, ring, off, lerp, ids, N, V, T, VET_OVERRIDE, open_world_portals, cname
import shiphand_kits as K  # noqa: E402

# veteran twins: the descriptions mark them "(Veteran)" after the wave name, which the generic pairing does not normalise
VET_OVERRIDE.update({45724: 69137, 45726: 69138, 45729: 69139, 45730: 69140, 45727: 69171, 45728: 69172,
                     46856: 69145, 46858: 69146, 46882: 69148, 46881: 69147, 46883: 69149, 46884: 69150, 46885: 69151, 46887: 69152, 46889: 69153,
                     48098: 69154, 48099: 69155, 48101: 69156, 48102: 69157, 48103: 69158, 48104: 69159, 48105: 69160, 48106: 69161, 48107: 69162,
                     48345: 69163, 48346: 69164, 48347: 69165, 48349: 69166, 48350: 69167, 48351: 69168, 48352: 69169, 48353: 69170, 48348: 69173,
                     46483: 69204, 46186: 69195, 46714: 69205, 46661: 69199, 46720: 69206, 46721: 69207, 46722: 69208, 46723: 69209, 46724: 69210,
                     46123: 69213, 46124: 69214, 46126: 69215, 46127: 69216, 46128: 69217, 46130: 69218, 46132: 69219, 46133: 69220, 46135: 69221,
                     58798: 69222, 58783: 69223, 46131: 0, 45903: 0, 45904: 0, 46062: 0, 46063: 0})

EV = 390
b = Build('space-madness', 'Space Madness', 2149, 'Map/ShiphandSpaceMadness', EV,
          zones=sorted({r['worldZoneId'] for r in T['WorldLocation2'] if r['worldId'] == 2149 and r['worldZoneId']}),
          matching_maps=[76, 83, 119], level_n=32, level_v=50, entry_level=31,
          level_basis='reference: MatchingGameType 62 "Expeditions - 31+" (derived); the archived Jabbithole pages give the creatures level 32 (Exact Change 3.0, Captain Tero, every nightmare) and the veteran rows are level 50',
          entrance_wl=37466, entrance_basis='NF world DB Instance/Expedition/Space Madness.sql: map_entrance (mapId 2149, team 0, WorldLocation2 37466), aboard the Starchaser shuttle',
          doc_basis='the 26 PublicEventObjective rows of event 390, WorldLocation2 of world 2149, Creature2, TargetGroup and the archived Jabbithole pages')
b.sources = [
    'http://web.archive.org/web/20140804040228/http://www.jabbithole.com/public-events/shiphand-space-madness-390 (event page: objectives and NPCs)',
    'https://web.archive.org/web/20250815110929/https://wildstaronline-archive.fandom.com/wiki/Shiphand_Missions (shiphands: 1 to 5 players, scale with the group)',
    'https://web.archive.org/web/20211021025431/https://wildstaronline-archive.fandom.com/wiki/Patch_notes/2015-05-05 (the Foaming Roandoe and Maddened Roanstag pursue players further) and https://web.archive.org/web/20220120142917/https://wildstaronline-archive.fandom.com/wiki/Patch_notes/Reloaded (security cameras cannot be damaged)',
]
b.portals = open_world_portals({46003}, 'the door "Transport to Space Station Venture" of the Farside and Coralus quests')

LAB = wl(37993)          # the research lab (the stages of madness), r25
OBS = wl(37705)          # the observation deck (r112)
LIVESTOCK = wl(37709)    # r42
HELMS = wl(37710)        # r114
ENGINEERING = wl(40117)  # r30


def pack(phase, center, kinds, radius, basis, prov='guess', start=0.0):
    c = wl(center) if isinstance(center, int) else center
    for cid, p in zip(kinds, ring(c, radius, len(kinds), start)):
        b.add(phase, cid, p, facing(p, c), basis=basis, prov=prov)


# Phase 0 (the station from the start): the people, the consoles, the datapads.
b.add(0, 45900, wl(37670), 0.0, basis='Objective 1579 "Talk to Captain Tero before leaving the shuttle" (TargetGroup 6342 = Creature2 45900) at WorldLocation2 37670 (derived)', prov='derived')
b.add(0, 45812, wl(37703), 0.0, basis='Objective 1588 "Talk to Major Lee Barmy" (TargetGroup 6358 = Creature2 45812) at WorldLocation2 37703 (derived)', prov='derived')
b.add(0, 45972, wl(37704), 0.0, basis='Objective 1589 "Access the Observation Deck Computer" (TargetGroup 6356 = Creature2 45972) at WorldLocation2 37704 (derived)', prov='derived')
b.add(0, 46092, wl(37708), 0.0, basis='Objective 1592 "Open the Hazmat Storage Closet using the nearby control panel" (TargetGroup 12651 = Creature2 46092 "Security Control Panel") at WorldLocation2 37708 (derived)', prov='derived')
b.add(0, 45981, off(wl(37708), 3.0, 0.0), 0.0, basis='Objective 1656 "Equip a Hazmat Suit from the storage closet in the lab" (Script, TargetGroup 5628, at WorldLocation2 37708) (derived); Creature2 45981 "Hazmat Suit" (Space Madness, "Hazmat Suit Human_M"); beside the control panel is a guess')
b.add(0, 45973, wl(37714), 0.0, basis='Objective 1603 "Use the Engineering Computer to report that the lab is safe" (TargetGroup 6372 = Creature2 45973, completes the event) at WorldLocation2 37714 (derived)', prov='derived')
b.add(0, 46437, wl(37657), 0.0, basis='Objective 1595 "Activate Air Scrubber Controls" (TargetGroup 6371 = Creature2 45861 Main Vent Lever / 46437 Air Scrubber Controls "Waves Starter Object") at WorldLocation2 37657 (derived)', prov='derived')
for k, p in enumerate(ring(OBS, 40.0, 6, 15.0)):
    b.add(0, 45993, p, 0.0, basis='Objective 1596 "Access log files contained on crew Datapads" (6, TargetGroup 6384 = Creature2 45993 "Datapad") at WorldLocation2 37705 (r112) (derived); six on a circle of 40 m round the anchor is a guess')

# Phase 1 (active:1590): the panicked workers and the nightmares that attack them.
for k, p in enumerate(ring(OBS, 14.0, 8)):
    b.add(1, 46062 if k % 2 == 0 else 46063, p, facing(p, OBS), basis='Objective 1590 "Save Panicked Workers from the nightmares attacking them" (8, at WorldLocation2 37705) (derived); Creature2 46062 / 46063 "Panicked Worker" (Obj 4: derived); eight round the anchor is a guess')
for k, (cid, p) in enumerate(zip([46131] * 4 + [46721] * 2 + [46720] * 2, ring(OBS, 9.0, 8, 22.5))):
    b.add(1, cid, p, facing(p, OBS), basis='Objective 1590: the nightmares that attack them (Creature2 %d "%s", faction 218, level 32: derived); eight among the workers is a guess' % (cid, cname(cid)))

# Phases 2 to 5 (active:1662 and the stage bosses): the stages of madness in the research lab.
STAGES = {
    2: ('Fire', [46856, 46858, 46856, 46858, 46714, 46714], 46889, 'Fire Wave 2 to 5 (Scorched Mauler / Struther, Burnt Affliction / Brute, Charred Firefang / Brigand, Blazing Succubus / Incubus) and Fire Wave 6 BOSS Inferno Intensity'),
    3: ('Electric', [48098, 48099, 48098, 48099, 48101, 48102], 48107, 'Electric Wave 2 to 5 (Sparkriden Offender / Skitterer, Shockwing Stormer / Slasher, Sparkcharged Rager / Cloudburst, Voltmarked Sparkman / Sparklass) and Electric Wave 6 Boss Thunder Surger'),
    4: ('Shadow', [48345, 48346, 48345, 48346, 48347, 48348], 48353, 'Shadow Wave 2 to 5 (Dark Creeper / Woodheart, Drifting Horror / Stampeding Horror, Wretched Queen / Servant, Smoldering Billow / Bonebeast) and Shadow Wave 6 BOSS Decrepit Atrocity'),
    5: ('Lab event', [46186, 46186, 46186, 46186], 46483, 'the "Lab Event Boss" Exact Change 3.0 (a vending machine) and its Beverage Swarm'),
}
for phase, (nm, kinds, boss, what) in STAGES.items():
    pack(phase, LAB, kinds, 12.0, 'Objective 1662 "Fight off waves of hallucinations as you descend further into madness" (4 stages, at WorldLocation2 37993 r25) (derived); the %s stage: Creature2 rows %s (level 32, faction 218: derived); '
         'a pack round the lab, the waves of the stage as one pack, is a guess' % (nm, what))
    b.add(phase, boss, off(LAB, 0.0, 18.0), facing(off(LAB, 0.0, 18.0), LAB), basis='Objective 1662: the %s stage\'s boss, Creature2 %d "%s" (difficulty 5, level 32: derived); on the far side of the lab is a guess' % (nm, boss, cname(boss)),
          prov='derived', role='boss', encounter={46889: 'inferno_intensity', 48107: 'thunder_surger', 48353: 'decrepit_atrocity', 46483: 'exact_change'}[boss])

# Phase 6 (active:1593): the livestock; the hallucinating workers who need helms (optional 1594).
LIVE = [45724, 45726, 45727, 45728, 45729, 45724, 45726, 45727, 45729, 45730]
pack(6, LIVESTOCK, LIVE, 18.0, 'Objective 1593 "Kill Hallucinating Livestock" (10, KillEventObjectiveUnit, at WorldLocation2 37709 r42) (derived); Creature2 45724 Hallucinating Cubig / 45726 Maddened Roanstag / 45727 Foaming Roandoe / 45728 Raging Oxianbull / 45729 Violent Oxiancow / 45730 Rampaging Oxian (champion) (faction 218, level 32: derived); ten round the anchor is a guess')
for k, p in enumerate(ring(HELMS, 45.0, 6, 30.0)):
    b.add(6, 45903 if k % 2 == 0 else 45904, p, facing(p, HELMS), basis='Objective 1594 "Give emergency air helms to Hallucinating Workers" (6, optional, TargetGroup 6370 = Creature2 45903 / 45904, at WorldLocation2 37710 r114) (derived); six on a circle of 45 m is a guess')

# Phase 7 (active:2115): the air scrubbers' waves in engineering.
for k, p in enumerate(ring(ENGINEERING, 16.0, 6)):
    leader = [46882, 48104, 48349][k % 3]
    b.add(7, leader, p, facing(p, ENGINEERING), basis='Objective 2115 "Fight off waves of Hallucinations until the air-scrubbing is done" (6, Script, at WorldLocation2 40117 r30) (derived); one leader (Creature2 %d "%s", level 32, faction 218: derived) for each of the six waves; the waves as six packs is a guess' % (leader, cname(leader)))
    for j, q in enumerate(ring(p, 3.0, 2, 90.0)):
        b.add(7, [46856, 48098, 48345][k % 3], q, facing(q, p), basis='Objective 2115: two followers of the wave\'s leader (Creature2 %d, level 32: derived); a guess' % [46856, 48098, 48345][k % 3])

# -- the event ----------------------------------------------------------------------------------------------------------------
SEQ = [[1579], [1588], [1602], [1589, 1590], [1591], [1592], [1656], [1662], [1593], [1595], [2115], [1603]]
CREDIT = {
    1590: {'kill': [46131, 46721, 46720]},
    1656: {'activate': [45981]},
    1593: {'kill': [45724, 45726, 45727, 45728, 45729, 45730, 69137, 69138, 69139, 69140, 69171, 69172]},
    1594: {'interact': [45903, 45904]},
    1662: {'kill': [46889, 48107, 48353, 46483, 69153, 69162, 69170, 69204]},
    1595: {'activate': [45861, 46437]},
    2115: {'kill': [46882, 48104, 48349, 69148, 69159, 69166]},
}
PHASE_ON = [{'phase': 1, 'on': 'active:1590'}, {'phase': 2, 'on': 'active:1662'}, {'phase': 6, 'on': 'active:1593'}, {'phase': 7, 'on': 'active:2115'}]
b.definition = definition(
    EV, 'Space Madness (shiphand, world 2149)',
    'designed. The 26 objectives with their texts, flags, counts, target groups and WorldLocation2 areas are the client tables (derived); the order (the captain, the major, the airlock, the observation deck and its workers, the lab, the hazmat suit, the stages of madness, '
    'the livestock, the air scrubbers and their waves, the engineering computer) follows the objective texts and the station\'s geography (the anchors run from the shuttle at z 337 through the airlock at z 270, the deck at z 158, the lab at z 120 and the storage at z 72 '
    'to the livestock at z 232 and engineering at z 322) (guess). The four stages of 1662 are the three coloured stages with their bosses and the lab event boss; each stage boss killed counts one and brings the next stage (the map script). '
    'The veteran-only collect objectives (4709-4712: Creature2 69899-69901), the volatile Rowsdowers (4708) and the duplicate hazmat closet row (4736) are not built; the gold medal needs the helms, the datapads and the 35 minute timer 4705',
    SEQ, CREDIT, PHASE_ON, bonus=[1594, 1596, 4705], hold=[],
    enter=[], counts={1579: 1, 1588: 1, 1589: 1, 1590: 8, 1593: 10, 1662: 4, 2115: 6, 1594: 6, 1596: 6, 1603: 1},
    extra={})

# -- the encounters -------------------------------------------------------------------------------------------------------------
b.encounters = [
    K.boss('inferno_intensity', 'Inferno Intensity', 1662, ids(46889), 'inferno-intensity-121', 'inferno-intensity-121-veteran', level=32, notes='The fire stage\'s wave 6 boss.'),
    K.boss('thunder_surger', 'Thunder Surger', 1662, ids(48107), 'thunder-surger-121', 'thunder-surger-121-veteran', level=32, notes='The electric stage\'s wave 6 boss.'),
    K.boss('decrepit_atrocity', 'Decrepit Atrocity', 1662, ids(48353), 'decrepit-atrocity-121', 'decrepit-atrocity-121-veteran', level=32, notes='The shadow stage\'s wave 6 boss.'),
    K.boss('exact_change', 'Exact Change 3.0', 1662, ids(46483), 'exact-change-30-121', 'exact-change-31-121-veteran', level=32, notes='The lab event boss, a vending machine; the veteran row is "Exact Change 3.1" (Creature2 69204).'),
]
b.notes = [
    'Space Madness is a shiphand (renamed expedition by the 2015 Reloaded patch). Matching maps 76 (normal), 83 (veteran), 119 (Prime); entered through the group finder, the Transport to Space Station Venture doors of the Farside and Coralus quests, or !instance enter 2149.',
    'The retail spawn list does not survive; creatures stand on and round the client\'s anchors of the Venture Labs station. The positions are guesses.',
    'Not built: the sanity meter and the hazmat suit\'s protection (Spell4 44759-44761, 45018), the skybox changes of the stages, the vents (Fire, Vomit, Magic Vent spells), the showers, Rowsdower explosions, the cameras, the web cocoons and the other flavour; the waves of a stage come in as one pack, not wave by wave.',
]

b.extra['shiphand'] = {
    'chain': {'46889': 3, '69153': 3, '48107': 4, '69162': 4, '48353': 5, '69170': 5},
    'provenance': 'guess',
    'basis': ('Objective 1662 "Fight off waves of hallucinations as you descend further into madness" counts 4 (derived) and the tables hold three coloured stages (Fire Wave 2 to 6, Electric Wave 2 to 6, Shadow Wave 2 to 6, each ending in a "BOSS", derived) and a "Lab Event Boss" (Exact Change 3.0, derived): '
              'a stage begins when the boss of the one before it dies (event phases 3 to 5); the order fire, electric, shadow, lab event is ours'),
}


if __name__ == '__main__':
    b.write()
