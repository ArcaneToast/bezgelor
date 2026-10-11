AW = 'https://web.archive.org/web/20230428191319/https://wildstaronline-archive.fandom.com/wiki/War_of_the_Wilds'
TTH = 'https://web.archive.org/web/20250816051647/http://www.tentonhammer.com/guides/wildstar-adventures-war-of-the-wilds-guide'
OC = 'https://web.archive.org/web/20230430113511/https://www.ownedcore.com/forums/mmo/wildstar/wildstar-guides/480220-guide-veteran-war-of-wilds.html'
META = {'name': 'War of the Wilds', 'kind': 'adventure', 'level': {'creature_level': 25, 'queue_min': 25, 'veteran_creature_level': 50},
        'difficulties': {'normal': {'matching_game_map_id': 55}, 'veteran': {'matching_game_map_id': 56, 'creature_tier': 3}}}
ENTRANCES = [{'label': 'Sim Core entrance (Northern Wilds Adventure Hub)', 'position': [3313.879, -1017.572, -907.3703], 'yaw': 180, 'source': 'derived',
              'basis': 'NF world DB capture nf-worlddb/repo/Alizar/Whitevale.sql line 51037: creature 52541 "Simulation Entrance" (InstancePortal 94), world 51, rotation -3.1416 rad.'}]
AUTO_SPAWNS = True
SPAWNS = []
ENCOUNTERS = [
    {'id': 'hoarfrost', 'name': 'Lord Hoarfrost (neutral shrine boss)', 'creature': {'normal': 25967, 'veteran': 52497}, 'spell_patterns': [r'Hoarfrost|Ice Wave|Frost Orb|Frost Ball|Devastation|Unearthing'],
     'notes': 'Rock Throw; Unearthing Smash (frontal knock-up plus 6 rocks on a hexagon); Devastation (interrupt or he gets a snaring aura) (reference ' + AW + ').'},
    {'id': 'corrupter', 'name': 'The Frozen Corrupter', 'creature': {'normal': 25970, 'veteran': 52499}, 'spell_patterns': [r'Corrupter|Strain Overgrowth|Ravager|Call of Darkness|Dark Energy'],
     'notes': 'Frontal double smash; Strain Overgrowth (telegraph follows each player, then 5 s stun roots); Call of Darkness (adds; interrupt) (reference ' + AW + ').'},
    {'id': 'glaciax', 'name': 'Glaciax', 'creature': {'normal': 25968, 'veteran': 52498}, 'spell_patterns': [r'Glaciax|Maelstrom|Heavy Rain|Ground Slam'],
     'notes': 'Ground Slam; Heavy Rain (leap, telegraph grows twice); Maelstrom (interrupt) (reference ' + AW + ').'},
    {'id': 'giant_totem', 'name': 'Giant Moodie Totem and Samu-Samu Chieftain', 'creature': 25952, 'spell_patterns': [r'Totem'],
     'notes': 'Destroying the Giant Moodie Totem (objective 408, a 100-point bar) wins; holding totems weakens the shaman on top (reference ' + AW + ', ' + TTH + ').'},
    {'id': 'champions', 'name': 'Enemy champions', 'creature': {'normal': 25710, 'veteran': 52436}, 'spell_patterns': [r'Stalker|Esper|Warrior|Engineer|Spellslinger|Medic|Healer|Champion'],
     'notes': 'Five AI champions (25703-25714 normal, 52428-52438 veteran); Request Assistance teleports allies and must be interrupted (reference ' + AW + ').'},
]
SOURCES = [AW, TTH, OC, 'https://web.archive.org/web/20250719204507/https://www.jabbithole.com/public-events/war-of-the-wilds-158']
