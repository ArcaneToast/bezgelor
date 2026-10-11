WOA = 'https://wildstaronline-archive.fandom.com/wiki/Crimelords_of_Whitevale'
JH = 'http://web.archive.org/web/20140803133449/http://www.jabbithole.com/public-events/crimelords-of-whitevale-146'
META = {'name': 'Crimelords of Whitevale', 'kind': 'adventure', 'level': {'creature_level': 40, 'queue_min': 40, 'veteran_creature_level': 50},
        'difficulties': {'normal': {'matching_game_map_id': 25}, 'veteran': {'matching_game_map_id': 51, 'creature_tier': 3}}, 'votes': [24, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37]}
ENTRANCES = [{'label': 'Sim Core entrance (Whitevale Adventure Hub, in Wilderrun)', 'position': [2368.682, -879.3428, -4780.757], 'yaw': 180, 'source': 'derived',
              'basis': 'NF world DB capture nf-worlddb/repo/Olyssia/Wilderrun.sql line 30675: creature 51915 "Simulation Entrance" (InstancePortal 92), world 22.'}]
AUTO_SPAWNS = True
SPAWNS = []
ENCOUNTERS = [
    {'id': 'barugh', 'name': "Cap'n Barugh (Redmoon ending, Clubhouse)", 'creature': {'normal': 40311, 'veteran': 52186}, 'spell_patterns': [r'Barugh|Redmoon Boss'],
     'notes': 'Veteran 422,760 HP; Slice, Slash, Flame Sheath, Wildfire, Burning (reference http://web.archive.org/web/20150416110325/http://www.jabbithole.com/npcs/capn-barugh-35-veteran); waves of troopers, a slow stunnable cross telegraph, Blazing Sword chase; veteran laser (reference ' + WOA + ').'},
    {'id': 'onghr', 'name': "Captain Onghr (I, Captain on Void's Fury)", 'creature': {'normal': 23832, 'veteran': 52102}, 'spell_patterns': [r'Onghr|PE293'],
     'notes': 'Veteran 507,260 HP; Crush, Man the Harpoons; tether mines; veteran add waves (reference ' + WOA + ').'},
    {'id': 'tragg', 'name': 'Tragg (Darkspur, The Meatlocker)', 'creature': {'normal': 23801, 'veteran': 52091}, 'spell_patterns': [r'Tragg|PE290'],
     'notes': 'Veteran 505,440 HP; Quick Shot, Flame Blast, Lightning Dispersion (reference http://web.archive.org/web/20150417025428/http://www.jabbithole.com/npcs/tragg-197-veteran).'},
    {'id': 'goonbot', 'name': 'Goonbot (intro)', 'creature': {'normal': 23843, 'veteran': 52112}, 'spell_patterns': [r'Goonbot|Fuzion'],
     'notes': "Veteran 398,260 HP; Bustin' Kneecaps, Electrostatic Field, Electric Shotgun, Electrostatic Burst (reference http://web.archive.org/web/20150416141847/http://www.jabbithole.com/npcs/goonbot-35-veteran)."},
]
SOURCES = [WOA, JH, 'https://wildstar.fandom.com/wiki/Category:Crimelords_of_Whitevale_achievements']
