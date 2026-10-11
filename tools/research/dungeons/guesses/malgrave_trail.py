WOA = 'https://wildstaronline-archive.fandom.com/wiki/Malgrave_Trail'
JH = 'http://web.archive.org/web/20140803155904/http://www.jabbithole.com/public-events/the-malgrave-trail-53'
META = {'name': 'The Malgrave Trail', 'kind': 'adventure', 'level': {'creature_level': 45, 'queue_min': 45, 'veteran_creature_level': 50},
        'difficulties': {'normal': {'matching_game_map_id': 9}, 'veteran': {'matching_game_map_id': 50}}, 'votes': list(range(2, 24)) + [55]}
ENTRANCES = [{'label': 'Sim Core entrance (Malgrave Adventure Hub, Southern Grimvault)', 'position': [1885.221, -988.6784, 1258.924], 'yaw': 0, 'source': 'derived',
              'basis': 'NF world DB capture nf-worlddb/repo/Isigrol/SouthernGrimvault.sql line 31981: creature 53083 "Simulation Entrance" (InstancePortal 95), world 1061.'}]
AUTO_SPAWNS = True
SPAWNS = []
ENCOUNTERS = [
    {'id': 'bash_brothers', 'name': 'Gurk and Murk, the Blacksun Bash Brothers (Uboshwa)', 'creature': {'normal': 20828}, 'spell_patterns': [r'Murk|Gurk'],
     'notes': 'Final bosses; veteran 1,663,332 HP each; Smash, Clobber, Sweeping Strike, Directed Rage (reference http://web.archive.org/web/20150416120319/http://www.jabbithole.com/npcs/gurk-24-veteran). Murk is 20814 (derived).'},
    {'id': 'elemental_horror', 'name': 'Elemental Horror (Seaview Plateau)', 'creature': {'normal': 20584}, 'spell_patterns': [r'Horror|Scientist Setpiece 4'],
     'notes': 'Summoned by a Pell; veteran 616,528 HP; Crazy Spinning Attack (interrupt), Split into four copies (reference ' + WOA + ').'},
    {'id': 'dreglord', 'name': 'Blisterbone Dreglord (Blisterbone Staging Grounds)', 'creature': {'normal': 19818}, 'spell_patterns': [r'Dreglord|Blisterbone'],
     'notes': 'Veteran 764,752 HP; Mortar, Longshot, Shell Storm, Plasma Shot (reference http://web.archive.org/web/20150416184441/http://www.jabbithole.com/npcs/blisterbone-dreglord-24-veteran).'},
]
SOURCES = [WOA, JH, 'https://wildstar.fandom.com/wiki/The_Malgrave_Trail', 'https://wildstar.fandom.com/wiki/Patch_09/29/2015']
