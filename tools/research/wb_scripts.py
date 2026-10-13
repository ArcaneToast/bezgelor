"""Level 2 `script` blocks of the world bosses (Wave E): Metal Maw, Metal Maw Prime, Scorchwing, Dreamspore.

    python3 tools/research/wb_scripts.py [apps/bezgelor_data/priv/data/instances/world-bosses.json]

Adds (or replaces) `encounters[0].script` of those four bosses in the world boss data and keeps the rest of
the file as it is. `gen_wb.py` regenerates the derived data and keeps `script` blocks, so run this after it.

Labels as everywhere (docs/design/provenance.md): the spells, cast times, telegraphs, damage coefficients and
creature ids are **derived** from the client's tables (see `docs/world-bosses/<boss>.md` and
`docs/research/2026-10-13-world-bosses-level-2.md`); no guide gives a cadence, a phase threshold or a kill
time for any of them, so every cadence is a **guess**; the two things sources do say (the Reloaded patch
notes of 2015-09-29 on Metal Maw, the September 2014 patch notes on Scorchwing's phases) are **reference**.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import instance_v2  # noqa: E402  (the one instance data format; canonicalises provenance + basis)

DEFAULT = os.path.join(HERE, '..', '..', 'apps', 'bezgelor_data', 'priv', 'data', 'instances', 'world-bosses.json')

# A hazard unit: a creature that stands where a player stood and casts a spell on itself there
# (Kraggar Cloud, an invisible Creature2 the Kraggar encounter already uses).
HAZARD_UNIT = 26762
TRIGGERED = 3_600_000  # first_ms of an ability a module triggers: it never fires by itself within a fight

PATCH_0929 = 'https://wildstar.fandom.com/wiki/Patch_09/29/2015'
PATCH_0911 = 'https://wildstar.fandom.com/wiki/Patch_09/11/2014'
DULFY_WB = 'http://dulfy.net/2014/07/24/wildstar-world-boss-raid-attunement-guide/ (archive 20140727195600)'
GAISCIOCH = 'https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html'
JH = 'archived Jabbithole (Wayback)'


def ab(name, spell, first, every=None, jitter=0, target='target', basis='', **extra):
    """An ability: spell derived from the Spell4 table, cadence a guess."""
    a = {'name': name, 'spell4_id': spell, 'first_ms': first, 'target': target, 'provenance': 'guess',
         'basis': (basis + '; ' if basis else '') + 'spell, cast time and telegraphs derived (Spell4 %d); the cadence is a guess '
                 '(no guide gives one)' % spell}
    if every is not None:
        a['every_ms'] = every
    if jitter:
        a['jitter_ms'] = jitter
    a.update(extra)
    return a


def triggered(name, spell, by, basis, target='target', **extra):
    """An ability another cast starts (the module asks for it): first_ms is an hour, no repeat."""
    a = ab(name, spell, TRIGGERED, None, 0, target, basis, **extra)
    a['triggered_by'] = by
    a['basis'] = a['basis'].replace('the cadence is a guess (no guide gives one)',
                                    'it is cast as part of %s (the order and the gaps are a guess)' % by)
    return a


def tuning(extra=''):
    return {'normal': {
        'damage_scale': 0.4, 'provenance': 'guess',
        'basis': ('Kraggar is the same creature class (Raid Prime, tier 6, level 50) and the encounter simulator tuned him at 0.4 for a '
                  'group of about 20 (docs/community/test-reports/kraggar-sim-2026-10-12.md: killed in 6:32 with 6 deaths); '
                  'the official 2015 post says world bosses are balanced for 20. Health is the client formula\'s, untouched. '
                  'Not simulated for this boss' + extra)}}


def lifecycle(slug):
    return {'natural_respawn_hours': [24, 48], 'arrival_countdown_ms': 120000, 'provenance': 'reference',
            'basis': 'reference (official post 2015-11-12: bosses return after a day or two; patch 12/09/2015: a two minute delay '
                     'before a world boss spawns) / derived (the countdown objective is 120000 ms)'}


def reset(slug):
    return [{'signal': 'map', 'name': 'boss_reset', 'data': {'boss': slug}}]


# -- Metal Maw ----------------------------------------------------------------------------------------------

def metal_maw():
    reloaded = ('reference: the Reloaded patch (%s) removed Afterburner and the breath attacks, made the laser field last longer, '
                'cast twice in a row and come more often, gave the leap an extra jumpable AE and made Foot Stomps target 5 players '
                'with a grenade that spawns an add' % PATCH_0929)
    return {
        'module': 'MetalMaw',
        'provenance': 'guess',
        'basis': ('Level 2 (docs/research/2026-10-13-world-bosses-level-2.md): the kit is the Reloaded one (%s). The final-game '
                  'spells are the ones with the Reloaded ids (80137 and up) and the rows without Afterburner/Caustic Belch. '
                  'No guide gives a cadence, a phase or an enrage for him; the fight is one phase.' % PATCH_0929),
        'world_boss': lifecycle('metal-maw'),
        'encounter': {
            'creature_id': 24740, 'name': 'Metal Maw', 'leash_range': 100.0, 'despawn_on_reset': True,
            'auto_attack': [63334],
            'on_reset': reset('metal-maw'),
            'phases': [{'id': 1, 'health_below': 100, 'provenance': 'guess',
                        'basis': 'no phase or enrage is documented for Metal Maw; the Reloaded notes list only attacks'}],
            'abilities': [
                ab('Thrust Blitz', 40797, 25000, 45000, 5000, 'random_player',
                   'the leap with its extra jumpable AE (Shockwave 80142, its proxy): ' + reloaded),
                ab('Foot Stomp', 80143, 15000, 40000, 2000, 'target',
                   'right hand; ' + reloaded),
                triggered('Foot Stomp (left hand)', 80144, 'Foot Stomp', 'left hand, 2.6 s after the right (the right\'s cast is 2.0 s)'),
                triggered('Drone Missile', 80146, 'Foot Stomp',
                          '5 players get a grenade (tracking 5 m circle, 3 s) that spawns an add where it lands: ' + reloaded,
                          'random_other', hazard={'creature': HAZARD_UNIT, 'linger_ms': 3500, 'faction': 881},
                          burst={'count': 5, 'every_ms': 300}),
                ab('Plasma Beam', 41304, 30000, 55000, 5000, 'random_player',
                   'the laser field; the module draws a 12 s burning line and casts it twice in a row: ' + reloaded),
                ab('Release Drones', 63374, 45000, 75000, 0, 'self', 'two groups of three Defender Drones (56918), 10 s each'),
                ab('Reckless Bombardment', 40907, 70000, 100000, 0, 'self',
                   'he takes off, fires from both hands for 15 s and crashes (Proxies 40910 / 40991 / 41024)'),
                triggered('Reckless Bombardment (left hand)', 40911, 'Reckless Bombardment',
                          'a 3 m circle under a random player each second for the channel\'s 15 s (40910: channel 15000, pulse 1000)',
                          'random_player', hazard={'creature': HAZARD_UNIT, 'linger_ms': 1500, 'faction': 881},
                          burst={'count': 15, 'every_ms': 1000}),
                triggered('Reckless Bombardment (right hand)', 40992, 'Reckless Bombardment',
                          'the same from the right hand (40991: channel 15000, pulse 1000)',
                          'random_player', hazard={'creature': HAZARD_UNIT, 'linger_ms': 1500, 'faction': 881},
                          burst={'count': 15, 'every_ms': 1000}),
                triggered('Crash', 41024, 'Reckless Bombardment', 'he lands on a player: a 16 m circle and a 15 to 70 m ring (cast 3.0 s)',
                          'random_player'),
            ],
            'tuning': tuning(),
            'provenance': 'guess',
            'basis': 'derived kit (client tables), guessed cadences; leash 100 as for Kraggar (a group dodging fields and lines draws him far)',
        },
    }


# -- Metal Maw Prime ----------------------------------------------------------------------------------------

def metal_maw_prime():
    return {
        'module': 'MetalMawPrime',
        'provenance': 'guess',
        'basis': ('Level 2 (docs/research/2026-10-13-world-bosses-level-2.md): his Spell4 kit (Whitevale - Metal Maw Prime, including the '
                  'post-Reloaded Genetic Transfiguration, Discombobulate and System Upgrade, ids 82983 to 83009). The public record says only '
                  'that he is untargetable when he flies up to fire lasers (%s); no guide gives a cadence or a phase.' % GAISCIOCH),
        'world_boss': lifecycle('metal-maw-prime'),
        'encounter': {
            'creature_id': 26190, 'name': 'Metal Maw Prime', 'leash_range': 100.0, 'despawn_on_reset': True,
            'auto_attack': [83009],
            'on_reset': reset('metal-maw-prime'),
            'phases': [
                {'id': 1, 'health_below': 100, 'provenance': 'guess', 'basis': 'no phase is documented'},
                {'id': 2, 'health_below': 60, 'on_enter': [{'cast': 83006, 'target': 'self'}], 'provenance': 'guess',
                 'basis': 'System Upgrade (Spell4 83006: Scale and +50% to property 142, cast 2.0 s) is cast as a phase change; where, and how often, is a guess'},
                {'id': 3, 'health_below': 30, 'on_enter': [{'cast': 83006, 'target': 'self'}], 'provenance': 'guess',
                 'basis': 'the second System Upgrade (guess, as above)'},
            ],
            'abilities': [
                ab('Thrust Blitz', 69615, 25000, 45000, 5000, 'random_player', 'a 12 m circle round him with a knockback, cast 3.5 s'),
                ab('Tri-Plasma Beam', 66458, 40000, 80000, 5000, 'random_player',
                   'three parallel lines for 30 s (Proxy 66459, Damage 4.0 x assault power a second); the module keeps them as a zone and turns them'),
                ab('Point Blank Plasma Beam', 66604, 18000, 40000, 3000, 'self',
                   'a 270 degree cone round him and a ring, knockdown, and a Destructo Drone (SummonCreature 58649, 3 s)'),
                ab('Genetic Transfiguration', 82983, 32000, 55000, 3000, 'random_player',
                   'a 70 m line (cast 4.0 s) whose hits are deconstructed, and he is reconstructed (82984 / 82985)'),
                ab('Discombobulate', 82997, 55000, 90000, 0, 'self', 'the pull (83002) and the damage (82998) when the 4.0 s cast has run'),
                ab('Deploy Repair Drones', 68529, 45000, 100000, 0, 'self', 'three Repair Drones (58695) for 120 s'),
                ab('Reckless Plasma Barrage', 66606, 75000, 120000, 0, 'self',
                   'he flies up, fires from both hands for 15 s and crashes (Proxies 66607 / 66609 / 66611); reference: untargetable '
                   'while he flies up to fire lasers (%s)' % GAISCIOCH),
                triggered('Reckless Plasma Barrage (left hand)', 66608, 'Reckless Plasma Barrage',
                          'a 4 m circle under a random player every 1.5 s for the channel\'s 15 s (66607: channel 15000, pulse 1500)',
                          'random_player', hazard={'creature': HAZARD_UNIT, 'linger_ms': 800, 'faction': 881},
                          burst={'count': 10, 'every_ms': 1500}),
                triggered('Reckless Plasma Barrage (right hand)', 66608, 'Reckless Plasma Barrage',
                          'the same from the right hand (66609); the right-hand missile row 66610 has no telegraph, so the left\'s circle is drawn',
                          'random_player', hazard={'creature': HAZARD_UNIT, 'linger_ms': 800, 'faction': 881},
                          burst={'count': 10, 'every_ms': 1500}),
                triggered('Astro Drop', 66611, 'Reckless Plasma Barrage', 'he lands on a player: a 16 m circle, 8.25 x assault power (cast 3.0 s)',
                          'random_player'),
            ],
            'tuning': tuning(),
            'provenance': 'guess',
            'basis': 'derived kit (client tables), guessed cadences and phases; leash 100 as for Kraggar',
        },
    }


# -- Scorchwing ---------------------------------------------------------------------------------------------

def scorchwing():
    return {
        'module': 'Scorchwing',
        'provenance': 'guess',
        'basis': ('Level 2 (docs/research/2026-10-13-world-bosses-level-2.md). Reference: %s (added in Drop 1 with 12,500,000 health, '
                  'respawned about every 90 minutes then); %s (damageable "during the Molten Phase", no regeneration "during the Hatching '
                  'Phase"); the archived Jabbithole ability list (Wind Buffet, Wind Buffet (Flames), Peck, Tear, Flame and Ash, Flame Paths, '
                  'Flame Arcs, Fiery Crash). Derived: the spell chain Hatching (60 s) -> Fixated (120 s) -> Molten (60 s) -> Interrupt -> '
                  'Hatching. Guess: reading the chain as Fixated 120 s, then the egg (Hatching and Molten together) 60 s, repeating; the '
                  'first egg at 120 s; every cadence.' % (DULFY_WB, PATCH_0911)),
        'world_boss': lifecycle('scorchwing'),
        'encounter': {
            'creature_id': 53918, 'name': 'Scorchwing', 'leash_range': 100.0, 'despawn_on_reset': True,
            'auto_attack': [76065, 76066],
            'on_reset': reset('scorchwing'),
            'phases': [{'id': 1, 'health_below': 100, 'provenance': 'guess',
                        'basis': 'her phases are the timed Fixated / egg cycle of the module, not health thresholds (none is documented)'}],
            'abilities': [
                ab('Flame and Ash', 69922, 8000, 18000, 2000, 'target',
                   'a 60 degree, 35 m cone (cast 1.5 s); the archived Jabbithole list has it (reference)'),
                ab('Flame Paths', 69980, 14000, 35000, 3000, 'random_player',
                   'a 50 m line (cast 2.5 s) that burns on for 20 s (Proxy 69993); the archived Jabbithole list has it (reference)'),
                ab('Fiery Crash', 69942, 24000, 50000, 0, 'random_player',
                   'a crash onto a player: circles of 5 m growing to 18 m (Proxy 69956); the archived Jabbithole list has it (reference)'),
                ab('Flame Arcs', 69880, 38000, 60000, 0, 'self',
                   '4 m arcs of fire under every player for 4 s (Proxy 69871 -> 69875); the archived Jabbithole list has it (reference)'),
                ab('Wind Buffet', 70073, 55000, 100000, 0, 'self',
                   'a 20 s cast, then a 4 s channel that pushes players out, and a ring of fire from 50 to 75 m for 20 s (Wind Buffet (Flames) '
                   '70067); the archived Jabbithole list has both (reference); the push is not built'),
            ],
            'tuning': tuning(),
            'provenance': 'guess',
            'basis': 'derived kit (client tables), guessed cadences; leash 100 as for Kraggar',
        },
    }


# -- Dreamspore ---------------------------------------------------------------------------------------------

def dreamspore():
    return {
        'module': 'Dreamspore',
        'provenance': 'guess',
        'basis': ('Level 2 (docs/research/2026-10-13-world-bosses-level-2.md). Reference: %s renamed her from the Hoarding Stemdragon and '
                  'gave the encounter "a major update"; %s says to avoid the carrot-like hallucinations her spores cause. Derived: her '
                  'Spell4 rows (Ellevar - Dreamspore), the Spore Pod (57012) and Impossibly Large Vegetable (57055) creatures. Guess: the '
                  'cadences, the pods\' lifetime, what the hallucination does.' % (PATCH_0929, GAISCIOCH)),
        'world_boss': lifecycle('dreamspore'),
        'encounter': {
            'creature_id': 30921, 'name': 'Dreamspore', 'leash_range': 100.0, 'despawn_on_reset': True,
            'auto_attack': [80063, 80064],
            'on_reset': reset('dreamspore'),
            'phases': [{'id': 1, 'health_below': 100, 'provenance': 'guess', 'basis': 'no phase or enrage is documented'}],
            'abilities': [
                ab('Pollinate', 80065, 10000, 24000, 3000, 'target', 'three cones one after the other (100 degrees, 40 m), a knockback each'),
                ab('Spore Pods', 63554, 20000, 45000, 3000, 'random_player',
                   'six pods fall round a player; a pod that is killed (or lives 20 s: a guess) releases spores, poisonous or medicinal'),
                ab('Pollen Cloud', 64815, 32000, 40000, 3000, 'random_player',
                   'an 8 m impact under a player and a 5 m cloud for 30 s whose Allergic Reaction (63816) is 10% more damage taken',
                   hazard={'creature': HAZARD_UNIT, 'linger_ms': 31000, 'faction': 239}, burst={'count': 2, 'every_ms': 3000}),
                ab('Psychotropic Spores', 63652, 40000, 60000, 5000, 'random_player',
                   'a 3 m circle on a player (63653, 3 s), 30 s of magic damage (63326) and a hallucination: the carrot'),
                ab('Net of Thorns', 63705, 28000, 55000, 0, 'self', 'twelve spokes in turn over 6.5 s, a 5 s root (cc 2) and damage'),
            ],
            'tuning': tuning(),
            'provenance': 'guess',
            'basis': 'derived kit (client tables), guessed cadences; leash 100 as for Kraggar',
        },
    }


# -- the others are added below ----------------------------------------------------------------------------

BLOCKS = {'metal-maw': metal_maw, 'metal-maw-prime': metal_maw_prime, 'scorchwing': scorchwing, 'dreamspore': dreamspore}


# Helper creatures the fights use, which the generated `adds` lists (gen_wb.py) must hold.
ADDS = {'scorchwing': [59738, 59744, 59746, 59716, 54666, 63534]}


def with_adds(enc, ids):
    """Add the creatures' rows (derived, like the rest of the generated data) to an encounter's `adds`."""
    import gen_common  # the client tables (tools/research/extract.py)
    have = {a['creature_id'] for a in enc.get('adds', [])}
    for cid in ids:
        if cid not in have:
            row = gen_common.creature_obj(cid)
            row['provenance'] = row.pop('label', 'derived')
            enc.setdefault('adds', []).append(row)


def main(path):
    with open(path) as f:
        data = json.load(f)
    for inst in data['instances']:
        # Kraggar's hand-written block: his wipe signal names him now that two bosses share his world.
        if inst['slug'] == 'kraggar':
            for sig in inst['encounters'][0]['script']['encounter'].get('on_reset', []):
                if sig.get('signal') == 'map':
                    sig.setdefault('data', {'boss': 'kraggar'})
        make = BLOCKS.get(inst['slug'])
        if make:
            enc = inst['encounters'][0]
            enc['script'] = make()
            if inst['slug'] in ADDS:
                with_adds(enc, ADDS[inst['slug']])
            print('script block:', inst['slug'])
    instance_v2.write(path, data)
    import wb_scripts_events  # noqa: E402
    events = os.path.join(os.path.dirname(path), '..', 'public_event_definitions.json')
    wb_scripts_events.append_events(events, data, set(BLOCKS))


if __name__ == '__main__':
    main(sys.argv[1] if len(sys.argv) > 1 else DEFAULT)
