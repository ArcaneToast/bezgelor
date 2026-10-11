WF = 'https://wildstar.fandom.com/wiki/Protogames_Academy'
JH = 'https://web.archive.org/web/20150417173034/http://www.jabbithole.com/public-events/protogames-academy-667'
WG = 'https://wsguides.wordpress.com/eine-seite/dungeon-guides/protogames-academy-level-10/'

META = {
    'name': 'Protogames Academy', 'kind': 'dungeon',
    'level': {'normal_creature_level': 10, 'queue_min': 10, 'veteran_creature_level': 50},
    'difficulties': {'normal': {'creature_tier': 1, 'matching_game_map_id': 70}, 'veteran': {'creature_tier': 5}, 'prime': {'matching_game_map_ids': [95, 127]}},
    'expected_completion_minutes': 30, 'timer_bonus_minutes': 23,
}
ENTRANCES = [
    {'label': 'instance start (Basic Confrontation Zone gather point)', 'wl': 48842, 'source': 'guess', 'basis': 'Objective 4490 "Gather in the Basic Confrontation Zone to begin your first assessment" anchors at WorldLocation2 48842 r15.'},
    {'label': 'open-world entrance portals (capital-adjacent zones)', 'position': [4171.57, -1051.77, -4066.244], 'yaw': 98.0, 'source': 'derived',
     'basis': 'NF world DB captures: creature 67845 (InstancePortal 170) in Algoroc (nf-worlddb/repo/Alizar/Algoroc.sql line 29989, world 51), Celestion (line 40599), Ellevar (Olyssia/Ellevar.sql line 31020, world 22) and Deradune (line 31890). Position given is the Algoroc one.'},
]
ANCHOR_USE = {48842: 'Basic Confrontation Zone gather point (r15)', 48843: 'second Basic Confrontation room gather point (r15)', 50173: 'objective 4342 Invulnotron', 48386: 'objective 4496 Gromka', 48385: 'Gromka teleport target (Spell4 76206)', 48346: 'objective 4495 Iruki', 48347: 'Iruki room, quest direction',
              48846: 'Intermediate Survival Seminar gather point (r15)', 50174: 'Seek-N-Slaughter / Icebox / Super-Invulnotron arena (r49)', 48850: 'Mandatory Review Zone meeting point (r15)', 50175: 'objective 4346 Wrathbone (r37)'}
SPAWNS = [
    {'id': 'pa-invulnotron', 'label': 'Invulnotron (boss 1)', 'creature': {'normal': 67475, 'veteran': 71082}, 'wl': 50173, 'encounter': 'invulnotron', 'role': 'boss', 'source': 'guess', 'basis': 'Objective 4342 anchor (derived).'},
    {'id': 'pa-gromka', 'label': 'Gromka the Flamewitch (boss 2)', 'creature': {'normal': 67594, 'veteran': 71319}, 'wl': 48386, 'encounter': 'gromka', 'role': 'boss', 'source': 'guess', 'basis': 'Objective 4496 anchor (derived).'},
    {'id': 'pa-iruki', 'label': 'Iruki Boldbeard (boss 3)', 'creature': {'normal': 67663, 'veteran': 71538}, 'wl': 48346, 'encounter': 'iruki', 'role': 'boss', 'source': 'guess', 'basis': 'Objective 4495 anchor (derived).'},
    {'id': 'pa-seek-n-slaughter', 'label': 'Seek-N-Slaughter (boss 4)', 'creature': {'normal': 67668, 'veteran': 71203}, 'wl': 50174, 'encounter': 'seek_n_slaughter', 'role': 'boss', 'source': 'guess', 'basis': 'Objective 4497 arena anchor WL50174 r49 (derived); the three Seminar bosses share it, one after another (guess).'},
    {'id': 'pa-icebox', 'label': 'Icebox Mk. 2 (boss 5)', 'creature': {'normal': 67757, 'veteran': 71205}, 'wl': 50174, 'encounter': 'icebox', 'role': 'boss', 'source': 'guess', 'basis': 'Objective 4498, same arena (derived).'},
    {'id': 'pa-super-invulnotron', 'label': 'Super-Invulnotron (boss 6)', 'creature': {'normal': 68096, 'veteran': 71209}, 'wl': 50174, 'encounter': 'super_invulnotron', 'role': 'boss', 'source': 'guess', 'basis': 'Objective 4499, same arena (derived).'},
    {'id': 'pa-wrathbone', 'label': 'Wrathbone (final boss)', 'creature': {'normal': 67944, 'veteran': 71226}, 'wl': 50175, 'encounter': 'wrathbone', 'role': 'boss', 'source': 'guess', 'basis': 'Objective 4346 anchor WL50175 r37 (derived).'},
    {'id': 'pa-exit', 'label': 'Exit Protogames Academy', 'creature': 69790, 'wl': 48850, 'role': 'portal', 'source': 'guess', 'basis': 'Creature2 69790 (InstancePortal 188).'},
]
ENCOUNTERS = [
    {'id': 'invulnotron', 'name': 'Invulnotron', 'objective_id': 4342, 'creature': {'normal': 67475, 'veteran': 71082}, 'spell_patterns': [r'e4342'],
     'notes': '"Defeat Invulnotron by interrupting its abilities" (derived objective text). Shield and Destroy: 30 s cast that wipes unless interrupted; 5 interrupts, 4 after 2016-03-30 (reference ' + WG + ', https://wildstar.fandom.com/wiki/Patch_03/30/2016); second cast adds knockback and tethers, third knockback and disarm.'},
    {'id': 'gromka', 'name': 'Gromka the Flamewitch', 'objective_id': 4496, 'creature': {'normal': 67594, 'veteran': 71319}, 'spell_patterns': [r'e4496', r'Gromka'],
     'notes': 'IA 3; Shield and Destroy (35 s); spinning Fire Totems (67609) with cones; teleports to the far side; Flamethrower, Flame Wave, Fire Bolt (reference ' + WG + ').'},
    {'id': 'iruki', 'name': 'Iruki Boldbeard', 'objective_id': 4495, 'creature': {'normal': 67663, 'veteran': 71538}, 'spell_patterns': [r'e4495', r'Iruki'],
     'notes': 'IA 2; Annihilate (10 s, room red except a safe bubble from the Shield Generator 67690); Meteor Fire follows each player (reference ' + WG + '). Objective: "interrupting him and running to the safe zone" (derived).'},
    {'id': 'seek_n_slaughter', 'name': 'Seek-N-Slaughter', 'objective_id': 4497, 'creature': {'normal': 67668, 'veteran': 71203}, 'spell_patterns': [r'e4497', r'Seek-N'],
     'notes': 'Barrage (8 s, interruptible); filling circle on one player; Bomb-O-Tron adds (67724) explode unless killed (reference ' + WG + ').'},
    {'id': 'icebox', 'name': 'Icebox Mk. 2', 'objective_id': 4498, 'creature': {'normal': 67757, 'veteran': 71205}, 'spell_patterns': [r'e4498', r'Icebox'],
     'notes': 'Frost Machine (67738) hazard and Melee Mech probes (68242) (derived). Jabbithole names this boss "Borerbot" (reference ' + JH + '); the client name is Icebox Mk. 2.'},
    {'id': 'super_invulnotron', 'name': 'Super-Invulnotron', 'objective_id': 4499, 'creature': {'normal': 68096, 'veteran': 71209}, 'spell_patterns': [r'e4499', r'Super-Invulnotron'],
     'notes': 'Botherbots (68101) and Energized Generators (68062) (derived); challenge: nobody hit by Botherbots (derived objective 4519).'},
    {'id': 'wrathbone', 'name': 'Wrathbone', 'objective_id': 4346, 'creature': {'normal': 67944, 'veteran': 71226}, 'spell_patterns': [r'e4346', r'Wrathbone', r'Room 3'],
     'notes': 'Gorganoth; Flamelings (67977), meteor and rock units (derived); Magma Rock and Magma Shard; jumps to the centre after each phase transition (reference https://wildstar.fandom.com/wiki/Patch_09/29/2015).'},
]
SOURCES = [WF, JH, WG, 'https://wildstaronline-archive.fandom.com/wiki/Category:Protogames_achievements', 'https://wildstar.fandom.com/wiki/Patch_11/01/2017']
