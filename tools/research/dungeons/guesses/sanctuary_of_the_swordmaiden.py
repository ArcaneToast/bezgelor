W = 'https://wildstaronline-archive.fandom.com/wiki/Sanctuary_of_the_Swordmaiden'
RL = 'https://wildstar.fandom.com/wiki/Patch_09/29/2015'
JH = 'https://web.archive.org/web/20140619170338/http://www.jabbithole.com:80/npcs/deadringer-shallaos-85-veteran'

META = {
    'name': 'Sanctuary of the Swordmaiden', 'kind': 'dungeon',
    'level': {'normal_creature_level': 40, 'queue_min': 40, 'portal_level_range': [37, 40], 'veteran_creature_level': 50, 'prime_queue_level': 50},
    'difficulties': {'normal': {'creature_tier': 1, 'matching_game_map_id': 12}, 'veteran': {'creature_tier': 5},
                     'prime': {'matching_game_map_ids': [17, 125], 'note': 'veteran rows scaled by World.primeLevelMax (derived, World 1271)'}},
    'expected_completion_minutes': 45, 'timer_bonus_minutes': 60,
}
ENTRANCES = [
    {'label': 'instance start (Sanctuary\'s Approach, south)', 'wl': 22131, 'offset': [0, 0, -60], 'source': 'guess', 'basis': 'Sanctuary\'s Approach (zone 1553) is the southern area with Shallaos (WL22123) and the zealot objective (WL22131 r160); start placed 60 units further south. No start anchor was identified.'},
    {'label': 'open-world entrance portal in Wilderrun (world 22)', 'position': [549.62, -520.9266, -3800.948], 'yaw': -99.8, 'source': 'derived', 'basis': 'NF world DB capture nf-worlddb/repo/Olyssia/Wilderrun.sql line 30814: creature 52411 (InstancePortal 52), area 2818, rotation -1.7424 rad.'},
]
ANCHOR_USE = {22123: 'objective 479 Shallaos', 22131: 'objective 495 zealous Torine (r160)', 22129: 'objective 493 Edgesmith Torian', 32024: 'objective 1366 Hammerfist Moldjaw',
              22066: 'objective 482 relic holder (inner sanctum)', 22127: 'Spiritual Revival event / objective 655', 22128: 'objective 492 Spiritmother Selene', 43969: 'inner sanctum quest indicator (r50)', 33454: 'teleport target (Spell4 42791)',
              22139: 'objective 613 enter Lifeweaver Terrace', 22136: 'Lifeweaver Terrace objectives (r160)', 22124: 'objective 480 Ondu Lifeweaver', 22130: 'objective 494 Lifecaller Khalee', 22135: 'objective 500 Deathbringer Dareia',
              22140: 'objective 614 reach Moldwood Corruption', 22137: 'Moldwood objectives (r160)', 22133: 'objective 497 Moldwood Gorgers (r160)', 23254: 'objective 639 Elder Moldwood Ravager', 22125: 'objective 483 Skash', 32477: 'objective 1504 Skash prisoner',
              22141: 'objective 615 enter Temple of the Life-Speaker', 22138: 'Temple objectives (r160)', 23256: 'objective 504 Flame-Crazed Demon', 22126: 'objective 486 Rayna Darkspeaker', 23186: 'objective 627 Maulers (r240)'}
DOORS = [{'creature': 39856, 'opens_on_objective': None, 'wl': 22127, 'offset': [0, 0, 40], 'source': 'guess', 'basis': 'Creature2 39856 "[TS] e166 - Torine Route Door"; placement unknown.'}]

def boss(id_, label, n, v, wl, enc, role='boss'):
    return {'id': id_, 'label': label, 'creature': {'normal': n, 'veteran': v}, 'wl': wl, 'encounter': enc, 'role': role, 'source': 'guess', 'basis': f'At the objective anchor WorldLocation2 {wl} (derived).'}

SPAWNS = [
    boss('ssm-shallaos', 'Deadringer Shallaos', 28600, 28599, 22123, 'shallaos'),
    boss('ssm-ondu', 'Ondu Lifeweaver', 28721, 28720, 22124, 'ondu'),
    boss('ssm-skash', 'Moldwood Overlord Skash', 28727, 28728, 22125, 'skash'),
    boss('ssm-rayna', 'Rayna Darkspeaker', 28733, 28732, 22126, 'rayna'),
    boss('ssm-selene', 'Spiritmother Selene the Corrupted', 28735, 28736, 22128, 'selene'),
    boss('ssm-torian', 'Corrupted Edgesmith Torian (miniboss)', 28985, 28986, 22129, 'minibosses', 'miniboss'),
    boss('ssm-khalee', 'Corrupted Lifecaller Khalee (miniboss)', 28992, 28993, 22130, 'minibosses', 'miniboss'),
    boss('ssm-dareia', 'Corrupted Deathbringer Dareia (miniboss)', 28995, 28996, 22135, 'minibosses', 'miniboss'),
    boss('ssm-moldjaw', 'Hammerfist Moldjaw (miniboss)', 41219, 41220, 32024, 'minibosses', 'miniboss'),
    boss('ssm-ravager', 'Elder Moldwood Ravager (miniboss)', 29198, 29199, 23254, 'minibosses', 'miniboss'),
    {'id': 'ssm-demon', 'label': 'Flame-Crazed Demon (miniboss)', 'creature': 29254, 'wl': 23256, 'encounter': 'minibosses', 'role': 'miniboss', 'source': 'guess', 'basis': 'Objective 504 anchor WorldLocation2 23256 (derived).'},
    {'id': 'ssm-guardian', 'label': 'Lifeweaver Guardian (miniboss)', 'creature': 28774, 'wl': 22136, 'encounter': 'minibosses', 'role': 'miniboss', 'source': 'guess', 'basis': 'Objective 629 is anchored on the Lifeweaver Terrace area WL22136 (derived); exact spot unknown.'},
    {'id': 'ssm-selene-echo', 'label': "Spiritmother Selene's Echo (event NPC)", 'creature': 29562, 'wl': 22127, 'role': 'npc', 'source': 'derived', 'basis': 'Objective 678 (TalkTo) anchored at WorldLocation2 22127; Creature2 29562 "e489 - Spiritmother Selene\'s Echo - Holdout".'},
    {'id': 'ssm-relic-holder', 'label': 'Torine Spirit-Relic Holder', 'creature': 28459, 'wl': 22066, 'role': 'object', 'source': 'derived', 'basis': 'Objective 482 (TG3164 -> 28459) anchored at WorldLocation2 22066.'},
    {'id': 'ssm-exit', 'label': 'Leave the Sanctuary of the Swordmaiden', 'creature': 41148, 'wl': 22128, 'offset': [0, 0, 20], 'role': 'portal', 'source': 'guess', 'basis': 'Creature2 41148 (InstancePortal 53); placed by the final boss.'},
]
PACKS = [
    {'id': 'ssm-approach-1', 'label': 'Zealous Battlemaiden + Lifesinger', 'wl': 22131, 'offset': [-30, 0, 20], 'radius': 3, 'members': [(28580, 28585, 1), (28646, None, 1)], 'basis': 'Objective 495 kills 8 zealous Torine in WL22131 r160 (derived); pairing (reference ' + W + ').'},
    {'id': 'ssm-approach-2', 'label': 'Zealous Clawsister', 'wl': 22131, 'offset': [30, 0, 40], 'radius': 0, 'members': [(28612, 28613, 1)], 'basis': 'See ssm-approach-1.'},
    {'id': 'ssm-moldwood-1', 'label': 'Moldwood Skurge Tactician + Slasher', 'wl': 22137, 'offset': [20, 0, 0], 'radius': 3, 'members': [(28878, 28892, 1), (28929, 28930, 1)], 'basis': 'Objective 502 (Skurge and Crawlers) in WL22137 r160 (derived).'},
    {'id': 'ssm-moldwood-2', 'label': 'Moldwood Corruptors', 'wl': 22137, 'offset': [-20, 0, 40], 'radius': 4, 'members': [(30208, 30209, 2)], 'basis': 'Objective 641 counts 4 Corruptors in WL22137 (derived).'},
    {'id': 'ssm-moldwood-3', 'label': 'Moldwood Maulers', 'wl': 23186, 'radius': 6, 'members': [(29310, 29311, 2)], 'basis': 'Objective 627 counts 5 Maulers in WL23186 r240 (derived).'},
]
for p in PACKS:
    p['source'] = 'guess'

ENCOUNTERS = [
    {'id': 'shallaos', 'name': 'Deadringer Shallaos', 'objective_id': 479, 'creature': {'normal': 28600, 'veteran': 28599}, 'spell_patterns': [r'e479', r'Shallaos'],
     'interrupt_armor': {'normal': 3, 'source': 'reference', 'basis': W},
     'phases': [{'phase': 1, 'rotation': ['Impetuous Rend (42008, 160-degree cleave)', 'Echo (42027: three 20 m cones moving outward, +Resonance 42019); interrupt', 'Torine Chimes (40382) roam; hitting one gives Resonance (+1% damage taken)']},
                {'phase': 2, 'trigger': '75%, 50%, 25%', 'rotation': ['Retreat (42116) to the north shrine, Sonic Barrier (42343) immune', 'Reverberation (42042) waves from the shrines', 'ends with Echo; if not interrupted, group stun and chime detonation (Dissonant Chord 42095)']},
                {'phase': 'final', 'trigger': 'after the 3rd chime phase', 'rotation': ['everything combined']}],
     'notes': 'Targets the player with the most Resonance (launch); Reloaded removed the Acoustic Beacon and she uses threat on normal (' + RL + ').'},
    {'id': 'ondu', 'name': 'Ondu Lifeweaver', 'objective_id': 480, 'creature': {'normal': 28721, 'veteran': 28720}, 'spell_patterns': [r'e480', r'Ondu'],
     'interrupt_armor': {'normal': 2, 'source': 'reference', 'basis': W},
     'phases': [{'phase': 1, 'rotation': ['Plague Smash (42420: 6 m x 60 m lines)', 'Plague Splatter (42424: five 5 m circles)', 'Blight totem: retreats, Creeping Blight (43371, 25 s cast) pulls everyone in and traps all but one, who carries a shield and runs over Blight Bombs (42442)', 'veteran totems: heal (interrupt), enrage (kite), shield (Blighted Ground spam)']}],
     'notes': 'Reference ' + W + '; Reloaded: normal no longer needs the totems killed (' + RL + ').'},
    {'id': 'skash', 'name': 'Moldwood Overlord Skash', 'objective_id': 483, 'creature': {'normal': 28727, 'veteran': 28728}, 'spell_patterns': [r'e483', r'Skash'],
     'interrupt_armor': {'normal': 2, 'source': 'reference', 'basis': W + ' ; Tentacle Wrath infinite IA after ' + RL},
     'phases': [{'phase': 1, 'rotation': ['Tentacle Wrath (42070: 33 15 m squares with gaps)', 'Corruption Heartseeker (42062)', 'Summon the Swarm (42060, 18 s channel)', 'Corruption Siphon (42068): eggs drain players; interrupt or eyeballs cast Death Gaze (42056, 20 m cone)']}],
     'notes': 'Rotation Wrath -> Heartseeker -> Swarm -> Siphon (reference ' + W + '). Challenge 1504: kill him within 1200 s before he corrupts his prisoner (derived).'},
    {'id': 'rayna', 'name': 'Rayna Darkspeaker', 'objective_id': 486, 'creature': {'normal': 28733, 'veteran': 28732}, 'spell_patterns': [r'e486', r'Rayna'],
     'interrupt_armor': {'normal': 2, 'source': 'reference', 'basis': W},
     'phases': [{'phase': 1, 'rotation': ['Lava pools under 3 players (1 on normal)', 'Flame Leash (42087) tether, Raging Lava (42059) at the leashed player']},
                {'phase': 'transition', 'trigger': 'about 900k and 520k HP (veteran)', 'rotation': ['Molten Wave (42155): geysers knock everyone to about 10% HP']},
                {'phase': 2, 'rotation': ['immune; fire walls sweep from the back toward the entrance with one gap (mover 40769)']}]},
    {'id': 'selene', 'name': 'Spiritmother Selene the Corrupted', 'objective_id': 492, 'creature': {'normal': 28735, 'veteran': 28736}, 'spell_patterns': [r'e492', r'e489', r'e655', r'Selene'],
     'phases': [{'phase': 1, 'rotation': ['Malevolent Slash / Vicious Rend', 'Nightmare Ripple (42534), interruptible in P1']},
                {'phase': 2, 'rotation': ['Shadow Meld (42791) immune; darkness damages, light zones (Luminous Sanctuary 56010) move', 'Shadow Whip grip']},
                {'phase': 3, 'rotation': ['Darkness Effigies: interrupt/kill', 'blind, uninterruptible Ripple']},
                {'phase': 4, 'rotation': ['P1 + Shade Prison (42290)', 'then P2 -> P3 again']},
                {'phase': 5, 'rotation': ['Blackout (42540: ring 8-160 m, 9 s cast; only one light zone is safe) + Ripple + Shade Prison']}],
     'notes': 'Reference ' + W + '. Before her: the Spiritual Revival event (PublicEvent 202), 4 waves while the Echo charges totems.'},
    {'id': 'minibosses', 'name': 'Minibosses', 'creature': {'normal': 28985}, 'spell_patterns': [r'Miniboss', r'e493', r'e494', r'e500', r'e504', r'e629', r'e639', r'e1366'],
     'notes': 'Torian, Khalee, Dareia, Moldjaw, Lifeweaver Guardian, Flame-Crazed Demon, Elder Moldwood Ravager; see the doc for each (reference ' + W + ').'},
]
SOURCES = [W, RL, JH, 'https://wildstar.fandom.com/wiki/List_of_Sanctuary_of_the_Swordmaiden_achievements', 'https://wildstar.fandom.com/wiki/Patch_11/11/2015', 'https://wildstar.fandom.com/wiki/Patch_09/06/2017']
