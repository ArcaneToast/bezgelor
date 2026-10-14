"""The bosses of the Bay of Betrayal (Level 2): Calidor Antevian, Varmintron and Gopherzoid.

Source of each kit: the spells' own rows (Spell4 casts, telegraphs, effects: derived), the Abilities tab of Calidor's archived Jabbithole page (reference), the
walkthrough [QT] for the mechanics, the interrupt count and the batteries; cadences and thresholds are ours (guess). Health: the archived page (reference);
the canimids have no page, so their health is the creature table's formula (derived, at run time).
"""
from bay_common import *  # noqa: F401,F403
from bay_common import ab, ph, nv, N, V, ids, JH, JHP, QT, A, centroid, off, row, tx  # noqa: E402,F401
from crimelords_common import hazard, signal_map, encounter_block, jh_basis  # noqa: E402
from crimelords_bosses import hz  # noqa: E402

LBL = 'derived (Spell4 casts, telegraphs, effects) / reference (the boss uses it: archived Jabbithole page, walkthrough) / guess (first cast, repeat, thresholds)'

CALIDOR = 67701
ARENA_START = A(48409)       # QuestDirectionEntry 3823 (the last waypoint of the way to the boss)
ARENA_TELEPORT = A(49323)    # Spell4 78140 Teleport's destination (WorldLocation2 49323)
ARENA_C = [round((ARENA_START[i] + ARENA_TELEPORT[i]) / 2, 2) for i in range(3)]
BATTERY = 68997              # "Overcharged Battery - Calidor Antevian - Final Boss"
BATTERY_SPOTS = [off(ARENA_C, dx, dz) for dx, dz in ((20.0, 14.0), (-20.0, 14.0), (20.0, -14.0), (-20.0, -14.0))]
SIDE = 12.0                  # the side ramps of the waltz: half the width of a 16 m strike plus a step

# Fractured Symmetry's three tiers (derived: Spell4 78263 / 78315, 79402 / 79405, 79403 / 79406): the cast bar and the strike's cast shorten with the tier
FRACTURE = {
    '1': {'cast': 78315, 'strike': 78263, 'cast_ms': 9750},
    '2': {'cast': 79405, 'strike': 79402, 'cast_ms': 8850},
    '3': {'cast': 79406, 'strike': 79403, 'cast_ms': 6750},
}


def b_calidor():
    abilities = [
        ab('Variance Protocol', 78674, 9000, 22000, 'random_player',
           'derived (Spell4 78674 "Variance Protocol - Field": 1.87 s cast, a circle r3 with two 20 m beams and four 5 m beams; 78673 is the base) / reference ([QT]: "centres upon one person; they run out of it and the others avoid the tendrils; do not waste your interrupts") / guess (cadence)',
           'Tendrils grow from a player: the player runs out of them, the others stay clear (never interrupted)', hazard=hz(2800), jitter=2000),
        ab('Point of Division', 78677, 17000, 38000, 'self',
           'derived (Spell4 78677: 6.25 s cast, eighteen 5 m x 35 m lines and a circle r5) / reference ([QT]: "needs to be interrupted with those six interrupts; this gives a Moment of Opportunity; if not, very large lines fire constantly until the channel is done") / guess (cadence)',
           'The cast to interrupt: six interrupts break its armor (the module sets it for the cast), the Moment of Opportunity follows; unanswered the lines fire', jitter=2000),
        ab('Fractured Symmetry', None, 28000, 52000, 'self',
           'derived (Spell4 78315 / 79405 / 79406, the cast of 9.75 / 8.85 / 6.75 s; the strike 78263 / 79402 / 79403, a 16 m square that disarms for 12 s) / reference ([QT]: "a waltz: run towards the side ramps for three beats, then back in for three beats; if hit it disarms and does a fair bit of damage") / guess (cadence, the beat length)',
           'Six beats: three strikes in the middle (run to the sides), three on the sides (run in); the module casts the cast of the group\'s tier and places the strikes', actions=[{'signal': CALIDOR, 'name': 'fracture'}], jitter=2000),
    ]
    phases = [
        ph(1, 100, 'derived', 'Opening'),
        ph(2, 75, 'guess', 'First Siphoning Power: [QT] "assign four people to the batteries to drain for a specific phase of Calidor when he drains them to heal himself"; the thresholds are ours',
           on_enter=[{'yell': 'Calidor Antevian: "Power flows to the worthy."'}, {'signal': CALIDOR, 'name': 'siphon'}]),
        ph(3, 50, 'guess', 'Second Siphoning Power', on_enter=[{'signal': CALIDOR, 'name': 'siphon'}]),
        ph(4, 25, 'guess', 'Third Siphoning Power, then Overclock (Buffering: AssaultRating 1.25, Spell4 78675 / 78676)',
           on_enter=[{'signal': CALIDOR, 'name': 'siphon'}, {'cast': 78675, 'target': 'self'}]),
    ]
    hp = JH['calidor-antevian-352-veteran'][1]
    tuning = {N: {'health': hp}, V: {'health': hp}}
    extra = {
        'tuning': tuning,
        'auto_attack': [78137],
        'interrupt_armor': -1,
        'on_aggro': [signal_map('boss_engaged', 'calidor')],
        'on_reset': [signal_map('boss_reset', 'calidor')],
        'on_death': [signal_map('boss_down', 'calidor')],
        'extra': {
            'calidor': {
                'arena_center': ARENA_C, 'start': ARENA_START, 'teleport': ARENA_TELEPORT, 'batteries': BATTERY_SPOTS, 'battery_creature': BATTERY, 'side': SIDE,
                'point': {'spell': 78677, 'armor': 6, 'cast_ms': 6250, 'moo_ms': 4000},
                'fracture': FRACTURE, 'fracture_end': 78316, 'beats': 6, 'beat_lead_ms': 750, 'strike_creature': 56572,
                'siphon': {'spell': 78141, 'cast_ms': 20000, 'heal_pct_per_s': 0.5, 'shield_pct': 5.0, 'restore_ms': 1500},
                'blast': {'cast': 78229, 'delay_ms': 2000, 'by_undrained': ['79529', '79530', '79531', '79532', '78230'], 'coefficient': [0.12, 0.25, 0.5, 0.75, 2.0], 'full_pct_of_health': 90.0},
                'stronger': {'health_pct': 10.0, 'damage_pct': 8.0},
                'provenance': 'guess',
                'basis': ('[QT]: four batteries around the room and four players to drain them for the phase when he "drains them to heal himself" behind a shield (Siphoning Power, Spell4 78141: 20 s cast, range 200); '
                          'six interrupts for Point of Division; the waltz of Fractured Symmetry; Variance Protocol not interrupted. Derived: the Terminus Blast rows (a base 78229 and five damage rows 78230 / 79529-79532 of coefficients 2, 0.12, 0.25, 0.5, 0.75: five states) '
                          'taken for the blast at the end of a completed Siphoning Power by the number of batteries left undrained (4 left: the full 2.0; none left: 0.12); the three tiers of Fractured Symmetry are the tailored difficulty ([DD]). '
                          'Guess: the shield (5 percent of his health), the heal (0.5 percent a second per undrained battery), the battery places, the beat length, the full blast taking 90 percent of a player\'s health'),
            }
        },
    }
    return encounter_block('calidor', 'Calidor Antevian (Security Hub Sigma)', 4359, {N: CALIDOR}, 'Prime, 1,175,000 health (reference: archived Jabbithole calidor-antevian-352-veteran); the last boss of the adventure. Variance Protocol (do not interrupt), Point of Division (six interrupts), Fractured Symmetry (the waltz), Siphoning Power (the batteries) ([QT]); the more rival teams were killed the stronger he is ([QT]).',
                           abilities, phases, extra, LBL,
                           'Ability list: ' + JHP % (JH['calidor-antevian-352-veteran'][6], 'calidor-antevian-352-veteran') + ' (reference); casts, telegraphs and the Terminus Blast rows are the spells\' own (derived); the walkthrough is [QT] = ' + QT + '. '
                           'Health: ' + jh_basis('calidor-antevian-352-veteran'),
                           module='BayOfBetrayal.Calidor', role='boss')


# -- Varmintron and Gopherzoid ---------------------------------------------------------------------------------------------------------------------

BATTERY2 = 68600            # "Overcharged Battery - Setpiece 2" in the middle of the room
CANIMID_LOW = 12.0


def _canimid(eid, name, cid, objective, notes, abilities, boss_key):
    phases = [ph(1, 100, 'derived', 'One phase until the life bar runs low; then it can no longer be killed and waits to be controlled (the module)')]
    extra = {
        'auto_attack': [77624, 77625],
        'leash_range': 80.0,
        'on_aggro': [signal_map('boss_engaged', boss_key)],
        'on_reset': [signal_map('boss_reset', boss_key)],
        'extra': {
            'canimid': {
                'low_pct': CANIMID_LOW, 'susceptible': 77378, 'susceptible_ms': 10000, 'recuperate': 77295, 'recuperate_ms': 15000, 'recuperate_to_pct': 40.0,
                'dig': 77266, 'dig_ms': 5000, 'partner': 68207 if cid == 68206 else 68206,
                'provenance': 'guess',
                'basis': ('[QT]: "burn down both simultaneously and then mind-control both simultaneously to have them dig a hole"; "DPS them down until you get the group warning that they are able to be controlled". '
                          'Derived: Susceptible (Spell4 77378: 10 s cast, Vulnerability 10 s), Recuperating (77295: 15 s channel that heals), Digging Tunnel (77266: 5 s cast), Clear Head / End Mind Control (78324). '
                          'Guess: they stop at 12 percent, are controlled in the 10 s the susceptible cast lasts, and recuperate to 40 percent when the other was not ready in time'),
            }
        },
    }
    return encounter_block(eid, name, objective, {N: cid}, notes, abilities, phases, extra, LBL,
                           'Spell rows: Spell4 77621-77790 "... - Setpiece 2 - Levian Bay Adventure" (derived); the mechanics: [QT] = ' + QT + '. No archived page survives for the pair: the health is the creature table\'s formula (derived)',
                           module='BayOfBetrayal.Canimid', role='boss')


def b_varmintron():
    abilities = [
        ab('The Canimid Express', 77621, 9000, 18000, 'target',
           'derived (Spell4 77621: 1.5 s cast, 16 s cooldown, a circle r5 then rings 5-8 and 6-10: he burrows, comes up and shoots a line of dirt and rocks) / reference ([QT]: "burrows underground, comes back up, then shoots a line of dirt and rocks out in front of him; fairly easy to dodge") / guess (cadence)',
           'Burrows and shoots a line in front of him', jitter=1500),
        ab('Eldan Excavation', 77626, 16000, 26000, 'self',
           'derived (Spell4 77626: 7.9 s cast, 8.4 s channel, 24 s cooldown, sixteen circles r8 through 77627-77651) / reference ([QT]: "the group will get a warning that says Varmintron is tearing apart the terrain; huge circles ... didn\'t do too much damage if you got out in a reasonable amount of time") / guess (cadence)',
           'Sixteen large circles tear up the floor; the group is warned', actions=[{'yell': 'Varmintron is tearing apart the terrain!'}], jitter=2000),
        ab('Rock Barrage', 77668, 24000, 30000, 'self',
           'derived (Spell4 77668: 7.3 s cast and channel, 8 s cooldown, three 6 m x 30 m beams with circles r3: 77677-77679) / guess (cadence: the guide names no barrage; the pair\'s spell list has it)',
           'Three beams sweep out of him for seven seconds', jitter=2000),
    ]
    return _canimid('varmintron', 'Varmintron (Trial of Cunning)', 68206, 4366,
                    'Canimid boss of the Star-Comm room (Group Superior): The Canimid Express, Eldan Excavation, Rock Barrage ([QT], Spell4 rows). Burn both down with Gopherzoid, drain the battery in the middle and control both at once.',
                    abilities, 'varmintron')


def b_gopherzoid():
    abilities = [
        ab('Earthen Wave', 77707, 8000, 16000, 'target',
           'derived (Spell4 77707: 2.9 s cast, 8 s cooldown, a 4 m x 48 m line; 77708 hits with a forced move) / reference ([QT]: "sent out lines every so often, not as frequent as Varmintron") / guess (cadence)',
           'A line of earth along the floor', jitter=1500),
        ab('Augmented Tempest', 77738, 18000, 30000, 'random_player',
           'derived (Spell4 77738: 4 s cast, two circles r10, a forced move and a slow of 0.2) / reference ([QT]: "casts Whirlwind ... he will focus on one member and slowly walk towards them; run out of the group, keep to the edges of the open quadrant") / guess (cadence)',
           'A whirlwind that follows one player slowly; the group is warned', actions=[{'yell': 'Gopherzoid is creating a whirlwind!'}], jitter=2000),
    ]
    return _canimid('gopherzoid', 'Gopherzoid (Trial of Cunning)', 68207, 4366,
                    'Canimid boss of the Star-Comm room (Group Superior): Earthen Wave, Augmented Tempest ([QT], Spell4 rows). Burn both down with Varmintron, drain the battery in the middle and control both at once.',
                    abilities, 'gopherzoid')


def all_bosses():
    return [b_calidor(), b_varmintron(), b_gopherzoid()]
