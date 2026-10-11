"""Merge reference/guess facts into the generated instance JSON. Usage: overlay.py <slug> <json>"""
import sys, json

RC = 'https://github.com/Immemor/RaidCore/blob/master/Encounters/'
W = 'https://wildstar.fandom.com/wiki/'

O = {
 'genetic-archives': {
  '_raid': {'entrance': {'zone': 'Biomech Facility Alpha, Western Grimvault', 'label': 'reference', 'source': W + 'Biomech_Facility_Alpha'},
            'attunement': {'text': 'Genesis Key; final step ATTUNEMENT: Over the Gorge (kill Kythria, Veteran Kel Voreth)', 'label': 'reference', 'source': W + 'ATTUNEMENT:_Over_the_Gorge'},
            'lockout': {'text': 'weekly, Wednesday 2am PST; any boss or miniboss kill saves', 'label': 'reference', 'source': W + 'Raid'},
            'order': {'text': 'Act 1: X-89 and Kuralak (either order; X-89 first advised); Fetid Miscreation unlocks Act 2. Act 2: Phage Maw, Prototypes, Convergence (any order). Four Malfunctioning minibosses unlock Ohmna.',
                      'label': 'reference', 'source': W + 'Genetic_Archives'}},
  'experiment_x89': {'reference_health': 23170014, 'phases': [{'name': 'single', 'label': 'reference'}],
                     'enrage': {'type': 'soft', 'text': 'loss of floor hexes', 'label': 'reference', 'source': W + 'Experiment_X-89'},
                     'timers': [{'ability': 'Strain Bomb', 'note': 'every 4th targets the tank', 'label': 'reference', 'source': W + 'Experiment_X-89'},
                                {'ability': 'all', 'note': 'no published cadence; guess Shout 30s, Spew 25s, Shockwave 12s, Globule 15s, Strain Bomb 40s', 'label': 'guess'}],
                     'hex_count': {'value': 36, 'label': 'guess (challenge objective 2702 counts 36)'}},
  'kuralak': {'reference_health': 29001722,
              'phases': [{'name': 'P1', 'text': 'Tainted Ventilation lasers + 2x Vanish into Darkness', 'label': 'reference'},
                         {'name': 'P2', 'at_health_pct': 70, 'text': 'pillars explode; Outbreak, Chromosome Corruption, eggs, DNA Siphon', 'label': 'guess (RaidCore warns P2 at 74%)'}],
              'timers': [{'ability': 'Vanish into Darkness', 'spell4_id': 60121, 'repeat_s': 47, 'label': 'reference', 'source': RC + 'GA/Kuralak.lua'},
                         {'ability': 'Outbreak', 'spell4_id': 60623, 'first_s': 15, 'repeat_s': 45, 'label': 'reference', 'source': RC + 'GA/Kuralak.lua'},
                         {'ability': 'Cultivate Corruption', 'spell4_id': 60446, 'first_s': 73, 'repeat_s': 66, 'label': 'reference', 'source': RC + 'GA/Kuralak.lua'},
                         {'ability': 'DNA Siphon', 'spell4_id': 56589, 'first_s': 37, 'repeat_s': 88, 'label': 'reference', 'source': RC + 'GA/Kuralak.lua'}],
              'enrage': {'type': 'mechanic', 'text': '16 cocoons', 'label': 'reference', 'source': W + 'Kuralak_the_Defiler'},
              'pillars_inner': {'E': [194.44, -110.80, -483.20], 'S': [165.79, -110.80, -464.84], 'W': [144.20, -110.80, -494.38], 'N': [175.00, -110.80, -513.31],
                                'label': 'reference', 'source': RC + 'GA/Kuralak.lua'}},
  'phagetech_prototypes': {'reference_health': 8501722,
                           'rotation': {'order': ['Commander', 'Augmentor', 'Protector', 'Fabricator'], 'second_active_s': 20, 'swap_every_s': 60, 'active_count': 2,
                                        'label': 'reference', 'source': RC + 'GA/Prototypes.lua'},
                           'enrage': {'type': 'berserk', 'seconds': 585, 'label': 'reference', 'source': RC + 'GA/Prototypes.lua'}},
  'phage_maw': {'reference_health': 18351722,
                'timers': [{'ability': 'Detonation Bombs', 'spell4_id': 60612, 'waves_s': [20, 49, 78], 'timeout_s': 104, 'after': 'augmented shield destroyed',
                            'label': 'reference', 'source': RC + 'GA/Phagemaw.lua'}],
                'phases': [{'name': 'ground', 'label': 'reference'}, {'name': 'air', 'text': 'Aerial Bombardment then Crater; shield bubble is the safe zone', 'label': 'reference'}],
                'enrage': {'type': 'soft', 'text': 'Crater kills everyone outside the shield', 'label': 'guess'},
                'note': 'RaidCore Phagemaw.lua pillar coordinates are copied from Y-83; ignore'},
  'phageborn_convergence': {'reference_health_each': 10000000,
                            'roster': {'text': '4 of 5 bosses, weekly', 'label': 'reference', 'source': W + 'Phageborn_Convergence'},
                            'roles': {'Golgox the Lifecrusher': 'Tank', 'Fleshmonger Vratorg': 'DPS', 'Terax Blightweaver': 'Healer', 'Ersoth Curseform': 'Controller', 'Noxmind the Insidious': 'Leader',
                                      'label': 'reference (wiki behaviour) matched to derived TMNS role tags'},
                            'timers': [{'ability': 'midphase', 'first_s': 87, 'repeat_s': 60, 'timeout_s': 29.5, 'label': 'reference', 'source': RC + 'GA/PhageCouncil.lua'},
                                       {'ability': 'Equalize', 'spell4_id': 57232, 'first_s': 31.5, 'repeat_s': 37, 'label': 'reference', 'source': RC + 'GA/PhageCouncil.lua'}],
                            'interrupt_armor': {'Golgox midphase': 20, 'Ersoth midphase': 10, 'Terax Stitching Strain': 4, 'label': 'reference', 'source': W + 'Phageborn_Convergence'},
                            'enrage': {'type': 'closing ring', 'spells': [58494, 58476], 'text': 'Impending Demise after two bosses die', 'label': 'reference + derived'}},
  'dreadphage_ohmna': {'reference_health': 24500000,
                       'phases': [{'name': 'P1', 'until_pct': 50, 'label': 'reference'}, {'name': 'P2 tentacles', 'at_pct': 50, 'label': 'reference'},
                                  {'name': 'P3 Ravenous Maws', 'at_pct': 15, 'label': 'reference'}, {'name': 'final (Might of the Dreadphage)', 'label': 'reference'}],
                       'timers': [{'ability': 'Genetic Torrent', 'spell4_id': 47364, 'repeat_s': 60, 'final_phase_repeat_s': 40, 'label': 'reference', 'source': RC + 'GA/Ohmna.lua'},
                                  {'ability': 'threat reset (bored)', 'repeat_s': 45, 'label': 'reference', 'source': RC + 'GA/Ohmna.lua'},
                                  {'ability': 'plasma leech drain', 'repeat_s': 25, 'label': 'reference', 'source': RC + 'GA/Ohmna.lua'},
                                  {'ability': 'tentacles (P2)', 'repeat_s': 20, 'label': 'reference', 'source': RC + 'GA/Ohmna.lua'}],
                       'interrupt_armor': {'Devour': 4, 'label': 'reference'},
                       'enrage': {'type': 'unknown', 'text': 'none published; guess core drain is the fail condition', 'label': 'guess'}},
 },
 'datascape': {
  '_raid': {'size_history': {'text': '40 at launch; 20 from 2015-02-03 (Drop 4)', 'label': 'reference', 'source': W + 'Patch_02/03/2015'},
            'order': {'text': 'System Daemons; one of Limbo/Lattice/Gloomclaw (Maelstrom on the Limbo branch); 3 elemental pairs (Earth/Water/Life fixed, Fire/Air/Logic float weekly); Avatus', 'label': 'reference',
                      'source': 'https://web.archive.org/web/20171128114710/https://www.origination-jabbit.com/index.php/Guides/--ds/-ds-short/'}},
  'system_daemons': {'reference_health_each_40man': 24230000, 'phases': [{'name': 'enhancement/pillars', 'at_pct': [70, 30], 'label': 'reference'}],
                     'timers': [{'ability': 'Disconnect', 'spell4_id': 43377, 'first_s': 41, 'repeat_s': 60, 'after_enhancement_s': 85, 'label': 'reference', 'source': RC + 'DS/SystemDaemons.lua'},
                                {'ability': 'Purge', 'spell4_id': 44006, 'repeat_s': 27, 'label': 'reference', 'source': RC + 'DS/SystemDaemons.lua'},
                                {'ability': 'add waves', 'first_s': 15, 'then_s': [50, '90-110'], 'label': 'reference', 'source': RC + 'DS/SystemDaemons.lua'}]},
  'maelstrom_authority': {'timers': [{'ability': 'Weather Station', 'first_s': 25, 'after_cycle_s': 13, 'label': 'reference', 'source': RC + 'DS/Maelstrom.lua'}]},
  'gloomclaw': {'reference_health_40man': 48000000, 'shield_thresholds_pct': [100, 85, 65, 45, 25, 16, 0],
                'timers': [{'ability': 'Rupture', 'spell4_id': 44171, 'first_s': 35, 'repeat_s': '39-43', 'interrupt_armor': 8, 'label': 'reference', 'source': RC + 'DS/Gloomclaw.lua'}]},
  'volatility_lattice': {'enrage': {'type': 'timer', 'seconds': 576, 'label': 'reference', 'source': RC + 'DS/VolatilyLattice.lua'},
                         'timers': [{'ability': 'Null and Void pillars', 'spell4_id': 69485, 'repeat_s': '45-75', 'label': 'reference'}]},
  'elemental_pairs': {'avatus_incoming_s': {'earth_air': 280, 'earth_logic': 310, 'water_fire': 380, 'water_logic': 421, 'earth_fire': 425, 'life_logic': 480, 'air_life': 500,
                                            'label': 'reference (RaidCore/LUI Ep*.lua)'},
                      'enrage': {'type': 'Avatus incoming + 34s', 'spell4_ids': [78363, 78370, 78371], 'label': 'reference; spell mapping guess'},
                      'fixed': {'Megalith': 'Vortex Alpha', 'Hydroflux': 'Vortex Beta', 'Visceralus': 'Vortex Delta', 'label': 'reference', 'source': W + 'Elemental_Guardians'}},
  'avatus': {'reference_health': 72000016, 'phases': [{'name': 'portals', 'at_pct': [75, 50], 'label': 'reference'}, {'name': 'final showdown', 'at_pct': 25, 'label': 'reference'}],
             'timers': [{'ability': 'Obliteration Beam', 'spell4_id': 45892, 'first_s': 26, 'repeat_s': 37, 'label': 'reference', 'source': RC + 'DS/Avatus.lua'},
                        {'ability': 'Gun Grid', 'first_s': 21, 'repeat_s_by_phase': [112, 112, 81], 'label': 'reference', 'source': RC + 'DS/Avatus.lua'}],
             'room_centre': {'position_xz': [618.21, -174.2], 'label': 'reference', 'source': RC + 'DS/Avatus.lua'}},
 },
 'initialization-core-y83': {
  '_raid': {'released': {'text': 'Invasion: Nexus, 2015-05-05', 'label': 'reference', 'source': W + 'Patch_05/05/2015'},
            'attunement': {'text': 'none (optional Defile prologue)', 'label': 'reference'}},
  'prime_evolutionary_operants': {
     'spawns': {'operant_north': [1268.16, -800.51, 830.32], 'operant_west': [1227.63, -800.51, 900.47], 'operant_east': [1308.60, -800.51, 900.56], 'organic_incinerator': [1268, -800, 876],
                'label': 'reference', 'source': 'https://github.com/laserloui/LUI-BossMods/blob/master/Encounters/Y83/Augmentors.lua'},
     'phases': [{'name': 'distributor switch', 'at_pct': [60, 20], 'label': 'reference', 'source': RC + 'Y83/PrimeEvolutionaryOperant.lua'}],
     'timers': [{'ability': 'Radiation Bath', 'spell4_id': 71164, 'first_s': 27, 'repeat_s': 26, 'after_transmission_s': 40, 'label': 'reference', 'source': RC + 'Y83/PrimeEvolutionaryOperant.lua'}],
     'hard_mode': {'activator_creature': 65932, 'buff_spell4_id': 79895, 'text': '+60% HP, Disintegrate beam', 'label': 'reference + derived'},
     'enrage': {'type': 'unknown', 'guess_s': 600, 'label': 'guess'}},
 },
 'redmoon-terror': {
  '_raid': {'released': {'text': 'phase 1 2016-08-17 (Swabbie, Robomination, Engineers, Mordechai); phase 2 2016-11-16 (Star-Eater, Starmap, Laveka, minibosses)', 'label': 'reference', 'source': W + 'Redmoon_Rising'}},
  'swabbie_skili': {'path': {'start': [-20.05, 597.66, -809.43], 'end': [-20.50, 597.89, -973.21], 'add_waves_pct_of_walk': [11, 45, 66], 'label': 'reference', 'source': RC + 'RMT/Shredder.lua'}},
  'robomination': {'phases': [{'name': 'maze midphase', 'at_pct': [75, 50], 'label': 'reference'}],
                   'timers': [{'ability': 'Crush', 'first_s': 7.5, 'repeat_s': 17.5, 'label': 'reference'}, {'ability': 'Incineration Laser', 'after_midphase_s': 18.5, 'repeat_s': 42.5, 'label': 'reference'},
                              {'ability': 'Noxious Belch', 'first_s': 15.6, 'repeat_s': 31.75, 'label': 'reference'}, {'ability': 'arms', 'repeat_s': 45, 'label': 'reference'}], 'source': RC + 'RMT/Robomination.lua'},
  'engineers': {'timers': [{'ability': 'Electroshock', 'first_s': 11, 'repeat_s': 18, 'label': 'reference'}, {'ability': 'Liquidate', 'first_s': 12, 'repeat_s': 22, 'label': 'reference'},
                           {'ability': 'Discharged Plasma', 'after_fusion_core_s': 21, 'repeat_s': 24, 'label': 'reference'}], 'source': RC + 'RMT/Engineers.lua'},
  'mordechai_redmoon': {'phases': [{'name': 'airlock', 'at_pct': [85, 60, 35, 10], 'label': 'reference'}],
                        'anchors': [[93.85, 353.87, 209.71], [93.85, 353.87, 179.71], [123.85, 353.87, 209.71], [123.85, 353.87, 179.71]],
                        'timers': [{'ability': 'Shatter Shock', 'first_s': 11, 'repeat_s': 22}, {'ability': 'Vicious Barrage', 'first_s': 19, 'repeat_s': 44}, {'ability': 'Kinetic Orb', 'first_s': 22, 'repeat_s': 27}],
                        'label': 'reference', 'source': RC + 'RMT/Mordechai.lua'},
  'star_eater': {'phases': [{'name': 'Supernova midphase', 'at_pct': [65, 35, 5], 'label': 'reference'}],
                 'timers': [{'ability': 'Hookshot', 'first_s': 10, 'repeat_s': 30}, {'ability': 'Flamethrower', 'repeat_s': 40}], 'spawn_guess': [-82, 351, 393], 'label': 'reference; spawn guess', 'source': RC + 'RMT/Octog.lua'},
  'starmap': {'phases': [{'name': 'Catastrophic Solar Event', 'at_pct': [75, 45, 12], 'label': 'reference'}],
              'orbits': {'Aldinari': [16, 23], 'Cassus': [36, 44], 'Vulpes Nix': [53, 65], 'outer': 84, 'centre': [-76.78, -95, 356.81]}, 'label': 'reference', 'source': RC + 'RMT/Starmap.lua'},
  'laveka': {'phases': [{'name': 'Barrier of Souls midphase', 'at_pct': [75, 50, 25], 'label': 'reference'}], 'room_centre': [-723.72, 186.83, -265.19],
             'timers': [{'ability': 'Soul Eater', 'first_s': 76, 'repeat_s': 61}, {'ability': 'Risen Titan', 'first_s': 35, 'repeat_s': 90}], 'label': 'reference', 'source': RC + 'RMT/Laveka.lua'},
 },
}


def main(slug, path):
    import instance_v2  # the one instance data format (F4b)
    d = json.load(open(path))
    o = O.get(slug, {})
    if '_raid' in o:
        d['reference'] = instance_v2.norm_label(dict(o['_raid']))
    for e in d.get('encounters', []):
        key = e.get('id') or e.get('key')
        if key in o:
            e['reference'] = instance_v2.norm_label(json.loads(json.dumps(o[key])))
    instance_v2.write(path, d)


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
