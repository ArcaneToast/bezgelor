DU = 'https://web.archive.org/web/2015/http://dulfy.net/2014/07/13/wildstar-veteran-kel-voreth-dungeon-guide/'
KVW = 'https://wildstaronline-archive.fandom.com/wiki/Ruins_of_Kel_Voreth'
JH = 'https://web.archive.org/web/2016/http://www.jabbithole.com/public-events/forging-an-armageddon-161'

META = {
    'name': 'Ruins of Kel Voreth', 'kind': 'dungeon',
    'level': {'normal_creature_level': 25, 'queue_min': 25, 'portal_level_range': [22, 25], 'veteran_creature_level': 50, 'prime_queue_level': 50},
    'difficulties': {'normal': {'creature_tier': 1, 'matching_game_map_id': 11}, 'veteran': {'creature_tier': 5},
                     'prime': {'matching_game_map_ids': [16, 113], 'note': 'no Prime creature rows; veteran rows scaled by World.primeLevelMax=15 (derived, World 1336)'}},
    'expected_completion_minutes': 35, 'timer_bonus_minutes': 40,
}

ENTRANCES = [
    {'label': 'instance start', 'wl': 40297, 'source': 'guess',
     'basis': 'WorldLocation2 40297 (yaw 182, i.e. facing into the dungeon) sits next to the quest receiver anchor 45073 and the public event anchor 18557 at the south end; players drop into the Blood Pit from here (reference: "players drop in, so there is no retreat", ' + KVW + ').'},
]

ANCHOR_USE = {
    40297: 'instance start (guess)', 45073: 'Quest2 9446 receiver', 18557: 'PublicEvent 161 anchor',
    25145: 'objective 444/445 Grond and the Blood Pit', 48144: 'Blood Pit edge, unknown', 25150: 'Blood Pit exit (guess: To Act 2 Gate 32779)', 40751: 'Blood Pit, unknown',
    40680: 'path to the Eldan ruins, unknown', 28078: 'Eldan ruins entrance (guess)', 25607: 'objectives 448/450/456/459 Eldan ruins (r160)', 25604: 'ruins/forge junction, unknown',
    46283: 'QuestObjective 18148 indicator', 25403: 'objective 453 Darkwitch Gurka (r39)', 25460: "objective 454 Gurka's spoils (r160)",
    25324: 'objective 446/847 Slavemaster Drokk', 50122: 'Drokk room approach, unknown', 48145: 'Drokk room, unknown', 40370: 'Drokk room, unknown',
    25603: 'objectives 447/451/461 Exanite Forges (r160)', 25940: 'forge zone, unknown', 50123: 'forge approach (guess)',
    25325: 'objective 449/846 Forgemaster Trogun', 48146: 'Trogun forge (guess)', 51102: 'Trogun forge, unknown',
}
for i in list(range(27821, 27963)):
    ANCHOR_USE.setdefault(i, 'Drokk room grid (guess: Bombshell/Destructo Construct and Homing Barrage points)')
for i in list(range(40804, 41132)):
    ANCHOR_USE.setdefault(i, 'Trogun forge grid (guess: Sphere of Primal Fire, fireball and lava points)')

DOORS = [
    {'creature': 32777, 'opens_on_objective': None, 'wl': 40297, 'offset': [0, 0, 30], 'source': 'guess', 'basis': 'Creature2 32777 "e444 - Blood Pit Gate - Door"; closes behind the group as they drop in.'},
    {'creature': 32779, 'opens_on_objective': 444, 'wl': 25150, 'source': 'guess', 'basis': 'Creature2 32779 "e444 - To Act 2 Gate - Door" opens after Grond; WL25150 is the unassigned anchor on the far side of the pit.'},
    {'creature': 34155, 'opens_on_objective': 446, 'wl': 50122, 'source': 'guess', 'basis': 'Creature2 34155 "[KV] e446 - Drokk - Door".'},
    {'creature': 54221, 'opens_on_objective': 446, 'wl': 48145, 'source': 'guess', 'basis': 'Creature2 54221 "e446 - Drokk - Post Drokk Forcefield".'},
]

SPAWNS = [
    {'id': 'kv-grond', 'label': 'Grond the Corpsemaker (boss 1)', 'creature': {'normal': 32534, 'veteran': 32535}, 'wl': 25145, 'encounter': 'grond', 'role': 'boss', 'source': 'guess', 'basis': 'Objective 444 anchor WorldLocation2 25145 (derived); Grond enters after 3 packs (reference ' + KVW + ').'},
    {'id': 'kv-blood-pit-announcer', 'label': 'Blood Pit Announcer', 'creature': 39945, 'wl': 48144, 'role': 'flavour', 'source': 'guess', 'basis': 'Creature2 39945 "e444 - Grond - Blood Pit Announcer".'},
    {'id': 'kv-gurka', 'label': 'Darkwitch Gurka (optional)', 'creature': {'normal': 33049, 'veteran': 33050}, 'wl': 25403, 'encounter': 'gurka', 'role': 'miniboss', 'source': 'guess', 'basis': 'Objective 453 anchor WorldLocation2 25403 r39 (derived); "might not spawn on every run" (reference ' + KVW + ').'},
    {'id': 'kv-drokk', 'label': 'Slavemaster Drokk (boss 2)', 'creature': {'normal': 32536, 'veteran': 32539}, 'wl': 25324, 'encounter': 'drokk', 'role': 'boss', 'source': 'guess', 'basis': 'Objective 446 anchor WorldLocation2 25324 (derived).'},
    {'id': 'kv-drokk-console', 'label': 'Eldan Console', 'creature': 51058, 'wl': 27869, 'encounter': 'drokk', 'role': 'object', 'source': 'guess', 'basis': 'Creature2 51058 "e446 - Drokk - Eldan Console"; WL27869 is the room anchor furthest from the entrance (the green portal side, guess).'},
    {'id': 'kv-trogun', 'label': 'Forgemaster Trogun (final boss)', 'creature': {'normal': 32531, 'veteran': 32533}, 'wl': 25325, 'encounter': 'trogun', 'role': 'boss', 'source': 'guess', 'basis': 'Objective 449 anchor WorldLocation2 25325 (derived); he starts at the forge (reference ' + KVW + ').'},
    {'id': 'kv-exit', 'label': 'Leave the Ruins of Kel Voreth', 'creature': 40771, 'wl': 48146, 'role': 'portal', 'source': 'guess', 'basis': 'Creature2 40771 (InstancePortal 42, type 3); placed at an unassigned forge anchor.'},
]

PACKS = [
    {'id': 'kv-pit-1', 'label': 'Blood Pit Gladiator + 4 Blood Pit Slaves', 'wl': 25145, 'offset': [-25, 0, -20], 'radius': 4, 'members': [(51068, 51069, 1), (37119, 37120, 4)],
     'basis': 'Gladiator linked to 4 slaves; 3 packs before Grond (reference ' + KVW + ').'},
    {'id': 'kv-pit-2', 'label': 'Blood Pit Necromancer (+ skeletons she raises)', 'wl': 25145, 'offset': [25, 0, -20], 'radius': 0, 'members': [(50991, 50992, 1)],
     'basis': 'Necromancer with Raise the Dead (reference ' + KVW + ').'},
    {'id': 'kv-pit-3', 'label': 'Blood Pit Gladiator + 4 Blood Pit Slaves', 'wl': 25145, 'offset': [0, 0, 25], 'radius': 4, 'members': [(51068, 51069, 1), (37121, 37122, 4)],
     'basis': 'Third arena pack (reference ' + KVW + ').'},
    {'id': 'kv-ruins-1', 'label': 'Enslaved Augmentor + Voreth Mechano Slaver', 'wl': 25607, 'offset': [-60, 0, -80], 'radius': 3, 'members': [(37113, 37114, 1), (32547, 32549, 1)],
     'basis': 'Objective 448 kills Mechano Slavers and their constructs inside WL25607 r160 (derived); pairing (reference ' + KVW + ').'},
    {'id': 'kv-ruins-2', 'label': 'Enslaved Protector + 2 Enslaved Probes', 'wl': 25607, 'offset': [0, 0, -40], 'radius': 4, 'members': [(37110, 37111, 1), (37791, 37792, 2)],
     'basis': 'Protector with 2 probes (reference ' + KVW + ', ' + DU + ').'},
    {'id': 'kv-ruins-3', 'label': 'Voreth Gladiator + 4 Kel Voreth Slaves', 'wl': 25607, 'offset': [40, 0, 40], 'radius': 4, 'members': [(51453, 51454, 1), (32621, 32622, 2), (32623, 32624, 2)],
     'basis': 'Gladiator with 4 slaves (reference ' + KVW + '); objective 450 counts 18 slaves (derived).'},
    {'id': 'kv-forge-1', 'label': 'Voreth Beastmaster + 2 Warhounds', 'wl': 25603, 'offset': [60, 0, -60], 'radius': 4, 'members': [(32606, 32607, 1), (32727, 32726, 2)], 'basis': 'Reference ' + KVW + '.'},
    {'id': 'kv-forge-2', 'label': 'Voreth Blinded Slaver + 4 Slaves', 'wl': 25603, 'offset': [0, 0, -20], 'radius': 4, 'members': [(32614, 32613, 1), (32626, 32627, 2), (32628, 32629, 2)], 'basis': 'Reference ' + KVW + '.'},
    {'id': 'kv-forge-3', 'label': 'Voreth Darkwitch', 'wl': 25603, 'offset': [-40, 0, 30], 'radius': 0, 'members': [(32618, 32619, 1)], 'basis': 'Objective 447 counts 5 Battlesworn/Darkwitch in WL25603 r160 (derived); abilities (reference ' + KVW + ').'},
    {'id': 'kv-forge-4', 'label': 'Voreth Battlesworn', 'wl': 25603, 'offset': [-80, 0, 80], 'radius': 0, 'members': [(32555, 32556, 1)], 'basis': 'See kv-forge-3.'},
]
for p in PACKS:
    p['source'] = 'guess'

ENCOUNTERS = [
    {'id': 'grond', 'name': 'Grond the Corpsemaker', 'objective_id': 444, 'creature': {'normal': 32534, 'veteran': 32535}, 'spell_patterns': [r'e444', r'Grond'],
     'interrupt_armor': {'veteran': 4, 'source': 'reference', 'basis': DU},
     'enrage': {'source': 'reference', 'basis': 'veteran soft enrage: bone cages stop respawning (' + KVW + ')'},
     'phases': [{'phase': 1, 'rotation': ['Bite/Chomp (37281/37282) front cleave, Buck (40118) rear cone', 'Thrash (37315 -> 40109 / Sand Blast 48829): rotating line, knockback and disarm; veteran 1 s cast + 5.5 s interruptible channel (5 interrupts)', 'Scratch Itch (58769) / Bellow (37585): fleas 33837 fixate players; kite them into Bone Cages (60618)', 'Mutilate (37223/63209): leaps to a random player, knockdown, cleaves; below ~40% (normal)'],
                 'source': 'reference', 'basis': KVW + ' ; ' + DU}],
     'adds': [{'creature_id': {'normal': 33837, 'veteran': 56485}, 'name': 'Bloodsucker Flea', 'count': '3 normal, 4 veteran'}, {'creature_id': {'normal': 37200, 'veteran': 56575}, 'name': 'Bloodspawn Flea (split, Bloodburst 63099)'}]},
    {'id': 'gurka', 'name': 'Darkwitch Gurka (optional)', 'objective_id': 453, 'creature': {'normal': 33049, 'veteran': 33050}, 'spell_patterns': [r'e453', r'Gurka', r'Miniboss'],
     'interrupt_armor': {'normal': 2, 'veteran': 4, 'source': 'reference', 'basis': KVW + ' ; ' + DU},
     'phases': [{'phase': 1, 'rotation': ['Deadly Defilement (44305 -> 44304): circle under each player every 2 s, 5 per player', 'Afflicted Ground: 4 lines of pools', 'Blinding Dark (44315, 4 s cast, 60 m, Blind 5 s; veteran below ~30%)'], 'source': 'reference', 'basis': KVW + ' ; ' + DU}]},
    {'id': 'drokk', 'name': 'Slavemaster Drokk', 'objective_id': 446, 'creature': {'normal': 32536, 'veteran': 32539}, 'spell_patterns': [r'e446', r'Drokk'],
     'interrupt_armor': {'normal': 2, 'source': 'derived', 'basis': 'Spell4 39292 "Drokk - Sets Interrupt Armor" InterruptArmor=2 (2 IA on Suppression Wave per ' + DU + ')'},
     'phases': [{'phase': 1, 'from_pct': 100, 'to_pct': 80, 'rotation': ['Smash/Bash autos', 'Deplete Silo (39156 -> Homing Barrage 39342, 3 m circles)']},
                {'phase': 2, 'trigger': '80%', 'rotation': ['vanishes; Bombshell Constructs (35538) pour from the portal: Detonate (39303, 16 m, 6 s)']},
                {'phase': 3, 'from_pct': 80, 'to_pct': 40, 'rotation': ['Enslave (39201 -> 39274): everyone teleported to the edge and tethered (45 s) to Enslavement Units (35418/35535)', 'Suppression Wave (59041 -> 51563 expanding rings 10-45 m)']},
                {'phase': 4, 'trigger': '40%', 'rotation': ['chase: Destructo Constructs (35424) follow the Tracking Beacon holder (63237/39293), Reorient (74965) every ~15 s, Self-Destruct (39202)']},
                {'phase': 5, 'from_pct': 40, 'to_pct': 0, 'rotation': ['Deplete Silo, Suppression Wave, 3 Bombshells at intervals']}],
     'notes': 'Normal phases from ' + KVW + '; veteran has 8 phases (83/63/43/25%) with Lockdown tethers (63143) per ' + DU,
     'adds': [{'creature_id': {'normal': 35538, 'veteran': 56497}, 'name': 'Bombshell Construct'}, {'creature_id': {'normal': 35424, 'veteran': 56496}, 'name': 'Destructo Construct'}]},
    {'id': 'trogun', 'name': 'Forgemaster Trogun', 'objective_id': 449, 'creature': {'normal': 32531, 'veteran': 32533}, 'spell_patterns': [r'e449', r'Trogun'],
     'interrupt_armor': {'veteran': '4 on Volcanic Strike', 'source': 'reference', 'basis': DU},
     'phases': [{'phase': 'opening', 'rotation': ['Exanite Weapon (38802, 17.6 s cast) at the forge, invulnerable; red circles']},
                {'phase': 1, 'from_pct': 100, 'to_pct': 60, 'rotation': ['Clobber/Smash autos', 'Volcanic Strike (51970 N / 63106 V, 5 m circle on the tank, lingering fire Inferno 51991/52014)', "Forgemaster's Call (52512): Spheres of Primal Fire (53854) roll in; each that reaches him gives Essence of Primal Fire (58770, +5%)"]},
                {'phase': 2, 'trigger': '60% (50% per ' + DU + ')', 'rotation': ['back to the forge, invulnerable; Exanite Weapon barrage of blades down the stairs (Exanite Shards 51860, Molten Breath 53077)']},
                {'phase': 3, 'rotation': ['phase 1 kit; Forgemaster\'s Call also fires blades outward']}],
     'notes': 'Phases from ' + KVW + ' and ' + DU,
     'adds': [{'creature_id': 53854, 'name': 'Sphere of Primal Fire'}, {'creature_id': {'normal': 51431, 'veteran': 67360}, 'name': 'Fissure'}, {'creature_id': {'normal': 52572, 'veteran': 67362}, 'name': 'Flame Monument'}, {'creature_id': {'normal': 52573, 'veteran': 67364}, 'name': 'Lava Spout'}]},
]
SOURCES = [DU, KVW, JH, 'https://wildstar.fandom.com/wiki/List_of_Ruins_of_Kel_Voreth_achievements']
