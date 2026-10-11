EL = 'https://www.elijaa.org/gaming_subdomain/2014/05/wildstar-hycrect-insurrection-adventure-guide.html'
GS = 'https://web.archive.org/web/20260308110901/https://www.gameskinny.com/tips/wildstar-adventure-guide-hycrest-insurrection-exiles/'
ML = 'https://web.archive.org/web/20260411085314/http://wildstar.mmorpg-life.com/guides/wildstar-hycrest-insurrection-adventure-guide/'
JH = 'https://web.archive.org/web/20251011222445/http://www.jabbithole.com/public-events/the-hycrest-insurrection-419'
META = {'name': 'The Hycrest Insurrection', 'kind': 'adventure', 'level': {'creature_level': 15, 'queue_min': 15},
        'difficulties': {'normal': {'matching_game_map_id': 57, 'note': 'Exile only; no veteran (reference ' + EL + ')'}},
        'faction': 'Exile', 'votes': [45, 46, 47, 48, 49, 54]}
ENTRANCES = [{'label': 'Sim Core entrance (Hycrest Adventure Hub)', 'position': [4397.598, -952.0789, -2127.171], 'yaw': 0, 'source': 'derived',
              'basis': 'NF world DB capture nf-worlddb/repo/Alizar/Galeras.sql line 33290: creature 53117 "Simulation Entrance" (InstancePortal 96 "The Hycrest Insurrection"), world 51.'},
             {'label': 'start: the abandoned barn (Exile safehouse)', 'wl': 13091, 'source': 'guess', 'basis': 'Objectives 189 (meet Vesna Taranoft), 2171 and 1956 (return to the safehouse) share WorldLocation2 13091; the run starts and regroups there.'}]
AUTO_SPAWNS = True
SPAWNS = [
    {'id': 'hyc-arsenax', 'label': 'Arsenax Severus (Priority Target final boss)', 'creature': 17928, 'wl': 45046, 'encounter': 'arsenax', 'role': 'boss', 'source': 'guess', 'basis': 'Objectives 195/196 "Confront/Assassinate Arsenax Severus in the Church" anchored at WorldLocation2 45046 (derived).'},
    {'id': 'hyc-rhadman', 'label': 'Major Rhadman (Coup de Grace)', 'creature': 48613, 'wl': 38946, 'encounter': 'coup_de_grace', 'role': 'boss', 'source': 'guess', 'basis': 'Objectives 1826/1827 anchored at WorldLocation2 38946 (derived).'},
    {'id': 'hyc-feraakh', 'label': 'Lieutenant Feraakh (Coup de Grace final boss)', 'creature': 48617, 'wl': 39437, 'encounter': 'coup_de_grace', 'role': 'boss', 'source': 'guess', 'basis': 'Objective 1829 anchored at WorldLocation2 39437 (derived).'},
    {'id': 'hyc-groo', 'label': '"Twitchy" Groo', 'creature': 23503, 'wl': 40368, 'encounter': 'groo', 'role': 'miniboss', 'source': 'guess', 'basis': 'Objective 1947 anchored at WorldLocation2 40368 (derived).'},
    {'id': 'hyc-suppressionbot', 'label': 'Suppressionbot Mk. II (All Aboard final boss)', 'creature': 50758, 'wl': 13143, 'encounter': 'all_aboard', 'role': 'boss', 'source': 'guess', 'basis': 'All Aboard objectives 1887 (checkpoint, WorldLocation2 13143); the bot is the last of three waves (reference ' + ML + ').'},
]
ENCOUNTERS = [
    {'id': 'arsenax', 'name': 'Arsenax Severus', 'creature': 17928, 'spell_patterns': [r'Arsenax|Severus'], 'notes': 'Prime, 58,900 HP; Slash, Onslaught, Slice (reference https://web.archive.org/web/20170902050855/https://www.jabbithole.com/npcs/arsenax-severus-33); ambusher adds, dispel his buffs (reference ' + ML + '). Client: The Severus Special, Severus Mine Explosion (derived).'},
    {'id': 'coup_de_grace', 'name': 'Major Rhadman and Lieutenant Feraakh', 'creature': 48613, 'spell_patterns': [r'Rhadman|Feraakh|T5 Riot'], 'notes': 'Rhadman Prime 108,900 HP (Shot, Precision Blast, Wild Barrage, Blast); Feraakh Superior 61,020 HP (Dice, Slicing Arcs, Wallop, Feet of Fury); a blinding AoE (reference Jabbithole npcs pages, ' + ML + ').'},
    {'id': 'all_aboard', 'name': 'Suppressionbot Mk. II', 'creature': 50758, 'spell_patterns': [r'Suppressionbot|T5 Mercy'], 'notes': '64k HP, last of three waves of 7k Guardbots; many telegraphs (reference ' + ML + ', ' + GS + ').'},
    {'id': 'groo', 'name': '"Twitchy" Groo', 'creature': 23503, 'spell_patterns': [r'Groo|PE421'], 'notes': 'Superior 60,383 HP: Mortar Barrage, Plasma Shot, Shell Storm, Electric Flechettes, Longshot (reference https://web.archive.org/web/20170901194626/http://www.jabbithole.com/npcs/twitchy-groo-33).'},
]
SOURCES = [EL, GS, ML, JH]
