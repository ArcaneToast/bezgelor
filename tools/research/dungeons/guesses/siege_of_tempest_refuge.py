ML = 'https://web.archive.org/web/20260516233708/http://wildstar.mmorpg-life.com/guides/siege-tempest-refuge-adventure-guide/'
GS = 'https://web.archive.org/web/20260316093358/https://www.gameskinny.com/tips/wildstar-adventure-guide-siege-of-the-tempest-refuge/'
META = {'name': 'The Siege of Tempest Refuge', 'kind': 'adventure', 'level': {'creature_level': 30, 'queue_min': 30, 'veteran_creature_level': 50},
        'difficulties': {'normal': {'matching_game_map_id': 52}, 'veteran': {'matching_game_map_id': 53, 'creature_tier': 3}},
        'faction_versions': {'exile_defends': 173, 'dominion_defends': 174}}
ENTRANCES = [{'label': 'Sim Core entrance (Galeras Adventure Hub, in Whitevale)', 'position': [2700.909, -1226.026, 928.4694], 'yaw': 0, 'source': 'derived',
              'basis': 'NF world DB capture nf-worlddb/repo/Alizar/Whitevale.sql line 50911: creature 51593 "Simulation Entrance" (InstancePortal 89), world 51. Under Calmwater Lake: "You\'ll have to dive" (reference ' + ML + ').'}]
AUTO_SPAWNS = True
SPAWNS = []
ENCOUNTERS = [
    {'id': 'division_bosses', 'name': 'Division bosses (5 of 10 per run)', 'creature': {'normal': 22168}, 'spell_patterns': [r'Boss|Vizrek|Berog|Aria|Peale|Vermilius|Blazewood|Moko|Alderblade|Razios|Blackwatch|Decimus|Sparks|Vortec|Dax|Warbot|Face in the Crowd|Shadow Quake'],
     'notes': 'Each attacking division (PublicEvent 57-66 vs Exile defenders, 67-76 vs Dominion) ends with a boss; mirrored kits; HP 153k-265k with shields, 2 IA (reference ' + ML + ').'},
    {'id': 'morale', 'name': 'Morale and fatigue', 'creature': {'normal': 22168}, 'spell_patterns': [r'Morale|Fatigue|Second Wind'],
     'notes': 'Morale drains over time and on deaths; at 60/30/0 players are Exhausted (-5/-10/-15% output) (reference ' + ML + ').'},
]
SOURCES = [ML, GS, 'https://web.archive.org/web/20251207064809/https://www.jabbithole.com/public-events/the-siege-of-tempest-refuge-173']
