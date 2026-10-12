#!/usr/bin/env python3
"""Encounter scripts of the two expeditions' bosses (Evil from the Ether, Outpost M-13).

The scripts are data (BezgelorWorld.Script.EncounterSpec): phases at health
thresholds, abilities with timers, text, hazards, leash. Every value carries
a label:

  derived    from the client tables (the table and row are in the basis)
  reference  from a public guide or footage (the URL is in the basis)
  guess      our extrapolation (the reasoning is in the basis)

What the client tables do and do not hold, found while writing this
(docs/research/2026-10-11-matching.md, "Boss encounters"): Creature2 has no
link to its spells (the server side AI scripts are not in the client), so a
boss's abilities are the Spell4 rows whose developer description names the
encounter ("W3404 PE781 ... Katja Zarkhov", "[Efte] w3404 - Security Guard
...") and, where there is none, the old creature kit of the creature's race and
archetype ("[Brawler] Skug Queen ...", "[Juggernaut] Grund ..."), which is a
guess about which kit a boss used. Cooldowns, cast times, damage multipliers
and telegraphs are the spell's own (derived). The order of the abilities, the
first cast and the health thresholds are not in any table (guess).

    python3 tools/research/expedition_encounters.py        # patches evil-from-the-ether.json

expedition_definitions.py imports ENCOUNTERS_M13 for outpost-m-13.json.
"""
import json
import os as _os
import sys as _sys
_sys.path.insert(0, _os.path.join(_os.path.dirname(_os.path.abspath(__file__)), '..', 'provenance'))
from canon import canonicalise  # noqa: E402  (provenance + basis, docs/design/provenance.md)
import os

ROOT = os.path.join(os.path.dirname(__file__), '..', '..')
DATA = os.path.join(ROOT, 'apps', 'bezgelor_data', 'priv', 'data')


def ability(name, spell, first_ms, every_ms, target, phases=None, jitter_ms=0, hazard=None, label=None, basis=None):
    a = {'name': name, 'spell4_id': spell, 'first_ms': first_ms, 'every_ms': every_ms, 'jitter_ms': jitter_ms,
         'target': target}
    if phases:
        a['phases'] = phases
    if hazard:
        a['hazard'] = hazard
    a['label'] = label
    a['basis'] = basis
    return a


# ---------------------------------------------------------------------------------------
# Evil from the Ether (world 3404, level 23)
# ---------------------------------------------------------------------------------------

KONDOVICH = {
    'id': 'kondovich',
    'name': 'Security Chief Kondovich',
    'objective_id': 4939,
    'creature_id': {'normal': 71287, 'veteran': 71288},
    'role': 'boss',
    'source': 'derived',
    'basis': 'Creature2 71287 \'Security Chief Kondovich - w3404 - D5\' (difficulty 5 = boss tier), veteran 71288; objective 4939 "Kill the Ravenous Security Chief Kondovich, who\'s blocking your way"',
    'abilities': [
        {'name': 'Security Sweep', 'spell4_id': 87229, 'label': 'derived (spell) / guess (that he casts it)',
         'basis': 'Spell4 87229 "[Efte] w3404 - Security Guard - Whirlwind - Base": cooldown 10 s, proxies 87230 (9 s whirlwind, 500 ms damage ticks, 10 m circle telegraph T2435 on the caster) and 87232 (slide, 15 m circle); 87231 knocks back; 88376 "Moment of Opportunity" is its interrupt window. The spell is named for a Security Guard; the only Security creature in the map is Kondovich (the Security Chief), so the attribution is a guess'},
    ],
    'script': {
        'label': 'derived (ability, texts) / guess (cadence, leash)',
        'basis': 'The client tables hold one ability for the Security Chief (the Security Sweep whirlwind) and the Ravenous Mordesh texts (Creature2ActionText 1099). A second phase or further abilities would be invented, so there is one phase. The pull and leash follow the room (a corridor, "blocking your way")',
        'encounter': {
            'leash_range': 60.0,
            'auto_attack': True,
            'on_aggro': [{'yell': [706591, 706592, 706593, 706599]}],
            'on_death': [{'yell': [706594, 706595, 706596, 706598]}],
            'phases': [
                {'id': 1, 'health_below': 100, 'label': 'derived',
                 'basis': 'one phase: the tables have no health thresholds for Kondovich'},
            ],
            'abilities': [
                ability('Security Sweep', 87229, 9000, 20000, 'self', jitter_ms=1500,
                        label='derived (spell, telegraph) / guess (first cast, repeat)',
                        basis='Spell4 87229 cooldown 10000 ms plus the 9000 ms whirlwind of 87230 = a whirlwind every 19 s at best, rounded to 20 s; the first at 9 s after the pull (the length of one whirlwind) is a guess. Cast on himself: the telegraph circle[10] is placed on the caster'),
            ],
            'text_basis': 'Creature2ActionText 1099 "Ravenous Mordesh" (derived): the table says 40% chance per line; the boss always speaks (designed, designed-values.md)',
        },
    },
}

CREW_CHIEF = {
    'id': 'crew_chief',
    'name': 'Insane Crew Chief',
    'creature_id': {'normal': 71467, 'veteran': 71472},
    'role': 'miniboss',
    'source': 'derived',
    'basis': 'Creature2 71467 \'Zarkhov Crew Chief - w3404 pe781 - D5 Engineer(Normal)\' (difficulty 5, the only boss-tier creature of the power plant phase 9), veteran 71472',
    'abilities': [],
    'script': {
        'label': 'derived (texts) / guess (leash)',
        'basis': 'No Spell4 row names the Zarkhov crew and no kit exists for Mordesh engineers in the tables, so the Crew Chief has no ability of its own: it fights with the default creature AI (auto attacks, chase, leash). The script gives it the lines of its Creature2ActionText 1103 and the encounter events (pull, defeat, reset)',
        'encounter': {
            'leash_range': 50.0,
            'auto_attack': True,
            'on_aggro': [{'yell': [719005, 719006, 719007, 719013]}],
            'on_death': [{'yell': [719030, 719031, 719033, 719037]}],
            'phases': [
                {'id': 1, 'health_below': 100, 'label': 'derived',
                 'basis': 'one phase: no thresholds in the tables'},
            ],
            'abilities': [],
            'text_basis': 'Creature2ActionText 1103 (derived), shared by the Zarkhov Medic, Engineer and Crew Chief',
        },
    },
}

KATJA = {
    'id': 'katja',
    'name': 'Katja Zarkhov',
    'objective_id': 4925,
    'creature_id': {'normal': 71037, 'veteran': 71039},
    'role': 'boss',
    'source': 'derived',
    'basis': 'Creature2 71037 \'Katja Zarkhov - W3404 PE781 - PO4925 - Final Boss\'; PublicEventObjective 4925 "Defeat Katja Zarkhov on the Shade\'s Bridge"; veteran 71039',
    'abilities': [
        {'name': 'Turned Ravenous', 'spell4_id': 81706, 'label': 'derived',
         'basis': 'Spell4 81706 "W3404 PE781 - PO4925 - Katja Zarkhov - Turned Ravenous": a 1 s channel, Scale x1.4, Disguise as Creature2 71249 "Ravenous Transform Disguise"; its tooltip text 690850 reads "Katja Zarkhov has turned ravenous, becoming vicious and stronger."'},
        {'name': 'Ravenous Burst', 'spell4_id': 82855, 'label': 'derived',
         'basis': 'Spell4 82855 "Ravenous Burst - Boss Katja Zarkhov Knockback/Disable": 0.5 s cast, circle telegraph T15482 radius 15, ForcedMove (knockback), Knockdown (cc8) 5 s and cc12 5.5 s'},
        {'name': 'Etheric Burst', 'spell4_id': 81986, 'label': 'derived',
         'basis': 'Spell4 81986 "Etheric Burst - Exploding Portal Hazard - Normal" (82773 Veteran): 2.5 s cast, circle telegraph T15351 (1 m) on the portal, Damage, then the portal despawns. It is the "exploding etheric portals" of the medal objective 4942 "Don\'t get hit"'},
    ],
    'script': {
        'label': 'derived (abilities, transformation) / guess (thresholds, cadence)',
        'basis': 'Two phases because the tables have a transformation (Spell4 81706 "Turned Ravenous", Creature2 71249 and the text "has turned ravenous, becoming vicious and stronger"); where it happens is a guess: half health. The exploding portals are the medal hazard; the retail portals came from the ceiling portals of the bridge (Creature2 71881 x9, phase 18) and exploded on the players\' feet, so each burst is a portal spawned on a random player',
        'encounter': {
            'leash_range': 80.0,
            'auto_attack': True,
            'phases': [
                {'id': 1, 'health_below': 100, 'label': 'derived',
                 'basis': 'Katja human: before the transformation'},
                {'id': 2, 'health_below': 50, 'label': 'guess',
                 'basis': 'Turned Ravenous (derived spell, derived text); the health at which she turns is not in any table. Half is the usual midpoint',
                 'on_enter': [
                     {'yell': 690850},
                     {'cast': 81706, 'target': 'self'},
                 ]},
            ],
            'abilities': [
                ability('Etheric Burst', 81986, 8000, 14000, 'random_player', phases=[1], jitter_ms=2000,
                        hazard={'creature': 71132, 'linger_ms': 3300, 'level': 23, 'faction': 218},
                        label='derived (spell, telegraph, cast time) / guess (first cast, repeat, portal creature)',
                        basis='Spell4 81986 cast 2500 ms. The portal creature is Creature2 71132 "Etheric Portal/Void Portal - Small" (the table lists a positional AoE helper creature 4064 instead); cadence 14 s in phase 1 is a guess'),
                ability('Etheric Burst', 81986, 5000, 9000, 'random_player', phases=[2], jitter_ms=1500,
                        hazard={'creature': 71132, 'linger_ms': 3300, 'level': 23, 'faction': 218},
                        label='derived (spell) / guess (cadence)',
                        basis='faster in the ravenous phase ("vicious and stronger"): a guess'),
                ability('Ravenous Burst', 82855, 6000, 25000, 'self', phases=[2], jitter_ms=3000,
                        label='derived (spell, telegraph, knockdown) / guess (first cast, repeat)',
                        basis='Spell4 82855 has no cooldown; 25 s in the ravenous phase is a guess. Cast on herself: the circle[15] is placed on the caster'),
            ],
        },
    },
}

ENCOUNTERS_EFTE = [KONDOVICH, CREW_CHIEF, KATJA]

# ---------------------------------------------------------------------------------------
# Outpost M-13 (world 1319, level 14)
# ---------------------------------------------------------------------------------------

RORGH = {
    'id': 'rorgh',
    'name': '"Ransacker" Rorgh',
    'objective_id': 254,
    'creature_id': {'normal': 23455},
    'role': 'boss',
    'source': 'derived',
    'basis': 'Creature2 23455 \'"Ransacker" Rorgh - Boss - 2H Sword - W1319\' (difficulty 5, race 119 Grund, archetype 11), objective 254',
    'abilities': [
        {'name': 'Crushing Blow', 'spell4_id': 24775, 'label': 'derived (spell) / guess (kit)',
         'basis': 'Spell4 24775 "[Juggernaut] Grund - Melee Charge Up" D4-7: 3 s cast, damage x3.0, cooldown 30 s'},
        {'name': 'Bash', 'spell4_id': 24778, 'label': 'derived (spell) / guess (kit)',
         'basis': 'Spell4 24778 "[Juggernaut] Grund - Stun" D4-7: damage x3.0, stun (CCState 0) 4 s, cooldown 30 s'},
        {'name': 'Sunder Armor', 'spell4_id': 24776, 'label': 'derived (spell) / guess (kit)',
         'basis': 'Spell4 24776 "[Juggernaut] Grund - Debuff" D4-7: UnitProperty 159 x1.2 for 12 s, cooldown 15 s'},
        {'name': 'Grab', 'spell4_id': 24777, 'label': 'derived (spell) / guess (kit)',
         'basis': 'Spell4 24777 "[Juggernaut] Grund - Pull to Me": ForcedMove pull, range 30, cooldown 30 s'},
        {'name': 'Sweeping Strike', 'spell4_id': 25713, 'label': 'derived (spell) / guess (kit)',
         'basis': 'Spell4 25713 "[Juggernaut] Grund - Special Telegraph": 3 s cast, damage x4.5, knockback 7 m and knockdown 3 s'},
    ],
    'script': {
        'label': 'derived (spells, texts) / guess (which kit, thresholds, cadence)',
        'basis': 'No Spell4 row names Rorgh. He is a Grund with a two-handed sword ("Boss - 2H Sword"), and the old Grund kit for that weapon is "[Juggernaut] Grund" (D4-7 variants for a difficulty 5 creature): that he used it is a guess. Texts are his Creature2ActionText 44 (derived). The Spell4 "W1319 - Encounter Scaling Buff" 34359 (health x2.25, assault and support power x4, applied by the retail map script to the bosses?) is not applied: what it was applied to is not in the tables',
        'encounter': {
            'leash_range': 50.0,
            'auto_attack': True,
            'on_aggro': [{'yell': [253288, 253289, 253290, 253291]}],
            'on_death': [{'yell': [253292, 253293, 253294, 253295]}],
            'phases': [
                {'id': 1, 'health_below': 100, 'label': 'guess',
                 'basis': 'the opening: Crushing Blow, Sunder Armor, Bash'},
                {'id': 2, 'health_below': 50, 'label': 'guess',
                 'basis': 'a second kit half (Grab, Sweeping Strike) joins at half health; no table gives thresholds',
                 'on_enter': [{'yell': 253291}]},
            ],
            'abilities': [
                ability('Sunder Armor', 24776, 4000, 15000, 'target', jitter_ms=1000,
                        label='derived (spell, cooldown 15 s) / guess (first cast)', basis='cooldown 15000 ms of Spell4 24776'),
                ability('Crushing Blow', 24775, 9000, 30000, 'target', jitter_ms=2000,
                        label='derived (spell, cooldown 30 s) / guess (first cast)', basis='cooldown 30000 ms of Spell4 24775'),
                ability('Bash', 24778, 16000, 30000, 'target', jitter_ms=2000,
                        label='derived (spell, cooldown 30 s) / guess (first cast)', basis='cooldown 30000 ms of Spell4 24778'),
                ability('Grab', 24777, 6000, 30000, 'farthest', phases=[2], jitter_ms=2000,
                        label='derived (spell, cooldown 30 s, range 30) / guess (first cast, target)',
                        basis='pulls the player furthest away (within 40 m) to him'),
                ability('Sweeping Strike', 25713, 12000, 25000, 'target', phases=[2], jitter_ms=2000,
                        label='derived (spell) / guess (cadence)', basis='Spell4 25713 has no cooldown; 25 s is a guess'),
            ],
            'text_basis': 'Creature2ActionText 44 (derived): 100% chance per line in the table, so he always speaks',
        },
    },
}

HIVE_QUEEN = {
    'id': 'hive_queen',
    'name': 'Hive Queen',
    'objective_id': 257,
    'creature_id': {'normal': 23513, 'veteran': 69078},
    'role': 'boss',
    'source': 'derived',
    'basis': 'Creature2 23513 \'Hive Queen - Standard - W1319 Shiphand\' (difficulty 5, race 203 = the Skug Queen model, archetype 31), objective 257; the veteran row 69078',
    'abilities': [
        {'name': 'Belly Flop', 'spell4_id': 24543, 'label': 'derived (spell) / guess (kit)',
         'basis': 'Spell4 24543 "[Brawler] Skug Queen - PBAE Melee" D4-7: damage x1.5, cooldown 20 s'},
        {'name': 'Toxic Spew', 'spell4_id': 24544, 'label': 'derived (spell) / guess (kit)',
         'basis': 'Spell4 24544 "[Brawler] Skug Queen - Cone Damage" D4-7: 3 s cast, damage x3.0, cooldown 30 s'},
        {'name': 'Toxic Sludge', 'spell4_id': 24545, 'label': 'derived (spell) / guess (kit)',
         'basis': 'Spell4 24545 "[Brawler] Skug Queen - Stacking DOT Cone" D4-7: 3 s cast, damage x0.75 per 2 s for 4 s, cooldown 45 s'},
        {'name': 'Royal Flop', 'spell4_id': 24551, 'label': 'derived (spell) / guess (kit)',
         'basis': 'Spell4 24551 "[Brawler] Skug Queen - PBAE Knockback" D4-7: damage x1.75, knockback 5-10 m, cc 4 s, cooldown 40 s'},
    ],
    'script': {
        'label': 'derived (spells, adds) / guess (which kit, thresholds, cadence)',
        'basis': 'No Spell4 row names the Hive Queen. Her model is the Skug Queen and the old Skug Queen kit that matches a difficulty 5 boss is "[Brawler] Skug Queen" (D4-7): that she used it is a guess. The adds are derived: the mine\'s Hive Pods grow into Infected Miners (Spell4 30225 "Growing - Hive Pods - Scale - W1319 - Cast" summons Creature2 23500), so each phase after the first calls three more',
        'encounter': {
            'leash_range': 60.0,
            'auto_attack': True,
            'on_reset': [{'despawn': 'adds'}],
            'on_death': [{'despawn': 'adds'}],
            'phases': [
                {'id': 1, 'health_below': 100, 'label': 'guess', 'basis': 'melee phase: Belly Flop and Toxic Spew'},
                {'id': 2, 'health_below': 66, 'label': 'guess',
                 'basis': 'thirds are a guess; three Infected Miners (Spell4 30225) and Toxic Sludge join',
                 'on_enter': [{'spawn': 23500, 'count': 3, 'radius': 8.0, 'tag': 'adds', 'attack': True, 'faction': 513, 'level': 14}]},
                {'id': 3, 'health_below': 33, 'label': 'guess',
                 'basis': 'three more Infected Miners and Royal Flop join',
                 'on_enter': [{'spawn': 23500, 'count': 3, 'radius': 8.0, 'tag': 'adds', 'attack': True, 'faction': 513, 'level': 14}]},
            ],
            'abilities': [
                ability('Belly Flop', 24543, 8000, 20000, 'target', jitter_ms=2000,
                        label='derived (spell, cooldown 20 s) / guess (first cast)', basis='cooldown 20000 ms of Spell4 24543'),
                ability('Toxic Spew', 24544, 14000, 30000, 'target', jitter_ms=3000,
                        label='derived (spell, cooldown 30 s) / guess (first cast)', basis='cooldown 30000 ms of Spell4 24544'),
                ability('Toxic Sludge', 24545, 10000, 45000, 'target', phases=[2, 3], jitter_ms=3000,
                        label='derived (spell, cooldown 45 s) / guess (first cast)', basis='cooldown 45000 ms of Spell4 24545'),
                ability('Royal Flop', 24551, 12000, 40000, 'self', phases=[3], jitter_ms=3000,
                        label='derived (spell, cooldown 40 s) / guess (first cast)', basis='cooldown 40000 ms of Spell4 24551'),
            ],
        },
    },
}

ENCOUNTERS_M13 = [RORGH, HIVE_QUEEN]


def _sources():
    """The instance schema wants `source` (derived/reference/guess) on each listed ability;
    the longer `label` stays on the script's own abilities."""
    for e in ENCOUNTERS_EFTE + ENCOUNTERS_M13:
        for a in e['abilities']:
            a['source'] = 'derived' if a.pop('label') == 'derived' else 'guess'


_sources()


def patch_efte():
    path = os.path.join(DATA, 'instances', 'evil-from-the-ether.json')
    doc = json.load(open(path))
    doc['encounters'] = ENCOUNTERS_EFTE
    notes = [n for n in doc.get('notes', []) if not n.startswith('Encounter scripts')]
    notes.append('Encounter scripts (script blocks of the encounters): tools/research/expedition_encounters.py, docs/research/2026-10-11-matching.md "Boss encounters".')
    doc['notes'] = notes
    json.dump(canonicalise(doc), open(path, 'w'), indent=1, ensure_ascii=False)
    print('patched evil-from-the-ether.json: %d encounters' % len(doc['encounters']))


if __name__ == '__main__':
    patch_efte()
