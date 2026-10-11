W = 'https://wildstaronline-archive.fandom.com/wiki/Ultimate_Protogames'
JHE = 'https://web.archive.org/web/20150317171612/http://www.jabbithole.com/public-events/ultimate-protogames-594'
JHA = 'https://web.archive.org/web/20150416193618/http://www.jabbithole.com/achievements/protogames-expert-5978'
D4 = 'https://web.archive.org/web/20150316193131/https://forums.wildstar-online.com/forums/index.php?/topic/121661-game-update-03-feb-2015-the-protogames-initiative/'

META = {
    'name': 'Ultimate Protogames', 'kind': 'dungeon',
    'level': {'creature_level': 50, 'queue_min': 50},
    'difficulties': {'prime': {'matching_game_map_ids': [71, 126], 'note': 'the client only queues Prime; creature rows exist once, level 50 (derived)'}},
    'expected_completion_minutes': 45,
    'structure': 'randomized event rooms: 6 rooms per run, rooms 1, 3 and 5 random (reference ' + W + '); 11 rooms exist (reference ' + JHA + ')',
}
ENTRANCES = [
    {'label': 'lobby (Start Button)', 'wl': 42236, 'source': 'guess', 'basis': 'WorldLocation2 42236 is the PublicEvent 594 anchor and the TalkTo objective 4535; the run starts in a lobby with a Start Button (reference https://web.archive.org/web/20170705195317/http://www.jabbithole.com/zones/ultimate-protogames-start-160).'},
    {'label': 'open-world entrance portal in Malgrave (world 1061)', 'position': [1468.358, -834.6466, 2533.648], 'yaw': 11.0, 'source': 'derived', 'basis': 'NF world DB capture nf-worlddb/repo/Isigrol/Malgrave.sql line 57517: creature 68506 (InstancePortal 180), area 1933, rotation 0.1923 rad.'},
]
ANCHOR_USE = {42236: 'lobby / event anchor', 46473: 'Cuboar Coterie (Proto-Plunge) r180', 41755: 'The Squirgnasium (Blitzsquirg)', 45907: 'Employee Cafeteria (Slimy Feast) r60',
              41741: 'Protostar Petting Zoo (Pest Control)', 41745: 'Lost and Found Department (crates)', 41714: 'Elemental Hospital r12', 42036: 'objective 2675 Hut-Hut anchor', 41756: 'H.M.S. Phineas (Cosmic Kick)',
              41759: 'The Prototentiary (cage console)', 49824: 'Prototentiary gate console', 49683: 'Prototentiary Warden', 41754: 'Waste Management Facility (tanks)', 46323: 'Waste Management incinerator',
              41743: 'terraformer jump (objective 2679)', 45901: 'The Break Room (Bev-O-Rage) r10', 41747: 'Vend-a-tron (objective 4669)', 46229: 'Intern Disposal Facility 74 (Hut-Hut challenges)'}
ROOMS = [('up-hut-hut', 'Hut-Hut (Intern Disposal Facility 74)', 61417, 46229, 'hut_hut'), ('up-bev-o-rage', 'Bev-O-Rage (The Break Room)', 61463, 45901, 'bev_o_rage'),
         ('up-slimy-feast', 'Slimy Feast (Employee Cafeteria)', 61468, 45907, 'slimy_feast'), ('up-elemental-master', 'Elemental Master (Elemental Hospital)', 63319, 41714, 'elemental_master'),
         ('up-warden', 'Warden (The Prototentiary)', 62324, 49683, 'prototentiary'), ('up-gatekeeper', 'Gatekeeper (The Prototentiary)', 62428, 49824, 'prototentiary'),
         ('up-bubbles', 'Bubbles (The Squirgnasium)', 62010, 41755, 'squirgnasium'), ('up-ruffles', 'Ruffles (Protostar Petting Zoo)', 65794, 41741, 'petting_zoo'),
         ('up-mondo', "Mondo's Monstrosity (Lost and Found)", 62575, 41745, 'lost_and_found'), ('up-incinerator', 'Incinerator (Waste Management Facility)', 62902, 46323, 'destruct_o_derby')]
SPAWNS = [{'id': i, 'label': l, 'creature': c, 'wl': w, 'encounter': e, 'role': 'boss', 'source': 'guess', 'basis': f'Room anchor WorldLocation2 {w} (derived, objective anchor); the boss stands on it (guess).'} for i, l, c, w, e in ROOMS]
SPAWNS += [
    {'id': 'up-tank-red', 'label': 'Busted Red Tank', 'creature': 62542, 'wl': 41754, 'offset': [-15, 0, 0], 'role': 'object', 'source': 'guess', 'basis': 'Destruct-O-Derby (e2676) objects around the room anchor.'},
    {'id': 'up-tank-blue', 'label': 'Wrecked Blue Tank', 'creature': 62543, 'wl': 41754, 'offset': [15, 0, 0], 'role': 'object', 'source': 'guess', 'basis': 'See up-tank-red.'},
    {'id': 'up-tank-yellow', 'label': 'Malfunctioning Yellow Tank', 'creature': 62546, 'wl': 41754, 'offset': [0, 0, 15], 'role': 'object', 'source': 'guess', 'basis': 'See up-tank-red.'},
    {'id': 'up-vendatron', 'label': 'Vend-a-tron', 'creature': None, 'wl': 41747, 'role': 'object', 'source': 'derived', 'basis': 'Objective 4669 (ActivateTargetGroup TG12549 "[UP] e2680 - Vend-a-tron") anchored at WorldLocation2 41747; creature id not resolved.'},
]
SPAWNS = [s for s in SPAWNS if s['creature']]
ENCOUNTERS = [
    {'id': 'hut_hut', 'name': 'Hut-Hut (football)', 'objective_id': 2675, 'creature': 61417, 'spell_patterns': [r'e2675', r'Hut-Hut', r'Hut Hut'],
     'notes': 'Final boss (reference https://www.youtube.com/watch?v=wYFwmTgbCR4). Prime 2.4M HP; abilities Going All The Way, Swipe, Tackle, Celebration Dance (reference https://web.archive.org/web/20150418094908/http://www.jabbithole.com/npcs/hut-hut-204-veteran). Players carry the Protostar Intern (61714) to the endzone (61608 player endzone, 61935 boss endzone, derived); Hut-Hut scores if he reaches his.'},
    {'id': 'bev_o_rage', 'name': 'Bev-O-Rage (vending machine)', 'objective_id': 2680, 'creature': 61463, 'spell_patterns': [r'e2680', r'Bev-O', r'Vending'],
     'notes': '~2.5M HP; Carbonated Destruction, Stir, Shake (reference https://web.archive.org/web/20150320062547/http://www.jabbithole.com:80/npcs/bev-o-rage-177-veteran). Invisible units for Spark (61469), Coin (61637), Barrel (61567), Drink (62719), Pool (61764) (derived).'},
    {'id': 'slimy_feast', 'name': 'Slimy Feast', 'objective_id': 2671, 'creature': 61468, 'spell_patterns': [r'Slimy Feast', r'Dracus'],
     'notes': 'Feed or deprive him of food; a bomb makes him purge (derived objectives 3148-3152). Abilities Acid Reflux, Heat Wave, Radioactive Waste, Devour (reference https://web.archive.org/web/20150417024727/http://www.jabbithole.com/npcs/slimy-feast-182-veteran).'},
    {'id': 'elemental_master', 'name': 'Elemental Master (Elemental Hospital)', 'objective_id': 2674, 'creature': 63319, 'spell_patterns': [r'e2674', r'Elemental Master', r'Wave'],
     'notes': '6 waves (derived objective 2674 count 6) of fire/water/earth/air creatures from four beacons (62308-62311), then the Elemental Master in four disguises (67340-67343) (derived).'},
    {'id': 'prototentiary', 'name': 'The Prototentiary (stealth)', 'objective_id': 2678, 'creature': 62324, 'spell_patterns': [r'e2678', r'Warden', r'Gatekeeper', r'Sneaky'],
     'notes': 'Hack the gate console, sneak past Detector Drones (68273), Spotlights, a Sniper and Girrok traps; kill the Warden; free interns (derived objectives 2847, 2864, 4648).'},
    {'id': 'lost_and_found', 'name': 'Lost and Found Department', 'objective_id': 2673, 'creature': 62575, 'spell_patterns': [r'e2673', r'Crate', r'Mondo'],
     'notes': 'Destroy 80 crates (derived objective 2673) in waves; Mondo\'s Monstrosity, Misplaced Mammoth.'},
    {'id': 'destruct_o_derby', 'name': 'Destruct-O-Derby (Waste Management)', 'objective_id': 2676, 'creature': 62902, 'spell_patterns': [r'e2676', r'Tank', r'Incinerat'],
     'notes': 'Destroy three tanks within 180 s (derived objective 2676); the Incinerator turret 62902 sets players On Fire.'},
    {'id': 'hms_phineas', 'name': 'H.M.S. Phineas (Cosmic Kick)', 'objective_id': 2677, 'creature': 61822, 'spell_patterns': [r'e2677', r'Marauder', r'Asteroid', r'Cosmic Kick'],
     'notes': 'Kick Grimvoid marauders off the ship for 300 s (derived objective 2677).'},
    {'id': 'squirgnasium', 'name': 'The Squirgnasium (Blitzsquirg)', 'objective_id': 2670, 'creature': 62010, 'spell_patterns': [r'Squirg', r'Bubbles', r'Blitzsquirg'],
     'notes': 'Survive 6 squirg waves (derived objective 2670); Bubbles the squirg gorganoth.'},
    {'id': 'petting_zoo', 'name': 'Protostar Petting Zoo / Cuboar Coterie', 'objective_id': 2672, 'creature': 65794, 'spell_patterns': [r'Divekick', r'Plunge', r'Critter', r'Cubig', r'Cuboar', r'Jabbit', r'Ruffles'],
     'notes': 'Pest Control (kill jabbits for 180 s) and Proto-Plunge (bounce on cubigs for 180 s) (derived objectives 2672, 2669).'},
]
SOURCES = [W, JHE, JHA, D4, 'https://web.archive.org/web/20150207074138/http://www.wildstar-online.com:80/en/news/2015-02-03-initiate-fun-with-the-protogames-initiative']
