# Day one: spellslinger (Dominion), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `973098ef` |
| Race | human |
| Start | veteran |
| Result | stopped, level 10 of 15 |
| Runtime | 14428.5 s (budget 14400 s) |
| Quests | 93 completed of 98 attempted |
| Deaths | 28 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.5 |
| 4 | 959.4 |
| 5 | 2926.5 |
| 6 | 3960.1 |
| 7 | 5020.1 |
| 8 | 7098.5 |
| 9 | 9291.2 |
| 10 | 11678.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 11.5 | 175.2 | 163.7 |
| 5856 | Find Artemis Zin | 3 | completed | 175.8 | 365.5 | 189.7 |
| 5857 | Eldan Insecurity | 3 | completed | 366.2 | 470.4 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 471.0 | 611.5 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 612.0 | 669.1 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 669.7 | 671.1 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 672.3 | 703.0 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 729.2 | 754.2 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 790.3 | 790.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 838.4 | 838.9 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 856.4 | 959.2 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 960.7 | 961.2 | 0.6 |
| 5859 | Seizing Control | 4 | accepted | 962.4 |  |  |
| 5860 | Automated Repairs | 4 | completed | 1591.1 | 1744.6 | 153.5 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1783.3 | 1783.8 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2235.1 | 2369.1 | 134.0 |
| 3395 | A Skull Without a Home | 6 | completed | 2370.6 | 2389.9 | 19.2 |
| 3320 | The Bloodfeast | 6 | completed | 2390.4 | 2395.5 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 2402.7 | 2410.5 | 7.8 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2417.5 | 2475.1 | 57.6 |
| 3165 | Bloodrush | 6 | completed | 2480.6 | 2905.0 | 424.4 |
| 6489 | Sanguine Sanctity | 6 | completed | 2927.3 | 2943.0 | 15.7 |
| 5420 | Fights of Passage | 6 | completed | 2943.6 | 2946.5 | 2.9 |
| 3295 | Survival of the Fittest | 6 | completed | 2961.0 | 3006.0 | 45.0 |
| 3167 | Scent of Blood | 6 | completed | 3022.9 | 3144.9 | 122.0 |
| 3170 | Blood for Blood | 6 | completed | 3145.5 | 3175.6 | 30.2 |
| 5600 | The Watchers of Deradune | 6 | completed | 3202.4 | 3227.4 | 25.1 |
| 3177 | Garr Wrestler | 6 | completed | 3255.8 | 3674.6 | 418.9 |
| 6785 | Boon of Hydris | 6 | completed | 3675.8 | 3698.2 | 22.3 |
| 6602 | First Impressions | 6 | completed | 3745.9 | 3765.3 | 19.5 |
| 6603 | Lightreach Mission | 6 | completed | 3765.9 | 4308.1 | 542.2 |
| 6607 | Heightened Security | 6 | completed | 3780.5 | 3954.5 | 174.0 |
| 6608 | Building Up the Mission | 6 | completed | 3966.3 | 4239.0 | 272.7 |
| 6609 | Mysteries from the Lake | 6 | completed | 4251.6 | 4297.8 | 46.2 |
| 6604 | Vigilance | 6 | completed | 4313.1 | 4401.5 | 88.4 |
| 6605 | Against All Odds | 6 | completed | 4402.1 | 4512.0 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 4526.7 | 4637.1 | 110.3 |
| 10074 | Support Training: Healing | 6 | accepted | 4682.7 |  |  |
| 6610 | Glitterfur Assistance | 6 | completed | 4696.2 | 4940.0 | 243.7 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 4959.5 | 5020.1 | 60.6 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5021.5 | 5024.2 | 2.7 |
| 3297 | Eaten! | 7 | completed | 5034.3 | 5107.9 | 73.5 |
| 3316 | Blasphemous Moodies | 7 | completed | 5133.5 | 5175.8 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 5176.4 | 6143.8 | 967.3 |
| 3304 | Tamolo's Necromojo | 7 | completed | 6161.4 | 6301.5 | 140.1 |
| 5799 | The Staff and the Shaman | 7 | completed | 6302.4 | 6345.1 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 6389.5 | 6455.3 | 65.7 |
| 3179 | Totem Raider | 7 | completed | 6464.4 | 6510.6 | 46.2 |
| 6334 | Surface-to-Air | 7 | completed | 6568.2 | 6620.7 | 52.5 |
| 6485 | Unstable Accelerite | 7 | completed | 6694.8 | 6765.0 | 70.2 |
| 6593 | Spirits To Tend | 7 | completed | 6801.4 | 6854.1 | 52.7 |
| 6592 | Mouths To Feed  | 7 | completed | 6859.7 | 7098.3 | 238.6 |
| 6594 | Hearts To Grow | 7 | completed | 7112.0 | 7144.4 | 32.5 |
| 6779 | No Refunds | 7 | completed | 7179.2 | 7193.3 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 7194.0 | 7239.2 | 45.2 |
| 6807 | Before the Storm | 7 | completed | 7289.9 | 7302.2 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 7302.8 | 7395.5 | 92.7 |
| 6588 | Fair Trade | 7 | completed | 7396.4 | 7569.9 | 173.5 |
| 6589 | Treacherous Territory | 7 | completed | 7625.7 | 7627.6 | 1.9 |
| 6590 | The Cruel and the Credulous | 7 | completed | 7628.2 | 7726.9 | 98.7 |
| 6591 | The Face of Justice | 7 | completed | 7727.5 | 7804.9 | 77.4 |
| 6600 | The Weight of Victory | 7 | completed | 7829.0 | 7829.6 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 7845.9 | 7934.9 | 88.9 |
| 6582 | Dangerous Highlands | 8 | completed | 7935.6 | 8233.4 | 297.8 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 8235.3 | 8311.5 | 76.2 |
| 6581 | Better Than This | 8 | completed | 8313.5 | 8390.5 | 77.0 |
| 6599 | Shrine of the Masters | 8 | completed | 8422.4 | 8422.9 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 8424.1 | 8545.8 | 121.7 |
| 6577 | Unfortunate Force | 8 | accepted | 8546.5 |  |  |
| 6576 | The Storm's Power | 8 | completed | 8547.1 | 8735.4 | 188.3 |
| 6580 | More than Clay Jars | 8 | completed | 8737.6 | 8851.9 | 114.3 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 8854.1 | 9037.8 | 183.8 |
| 5501 | Dark Moodie Magic | 8 | completed | 9039.0 | 9046.6 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 9057.6 | 9075.7 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 9076.4 | 9139.6 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 9140.2 | 9317.4 | 177.1 |
| 5607 | Capture the Mercenary | 8 | completed | 9318.0 | 9367.6 | 49.6 |
| 5608 | What's Mine is Mine | 8 | completed | 9393.6 | 9530.0 | 136.4 |
| 3163 | A Captive Audience | 8 | completed | 9556.1 | 9561.1 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 9561.8 | 9573.0 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 9584.2 | 9587.9 | 3.7 |
| 3160 | Cornered Prey | 8 | completed | 9588.5 | 9658.2 | 69.8 |
| 3507 | Chua Troubles | 9 | completed | 9693.3 | 9694.5 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 9697.8 | 9725.9 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 9726.5 | 10028.2 | 301.6 |
| 5758 | Mitey Infestation | 9 | completed | 10029.6 | 10481.5 | 452.0 |
| 5752 | Breaking Eggs | 9 | completed | 10484.0 | 10560.9 | 76.9 |
| 5751 | Venom Sacs | 9 | completed | 10561.5 | 11673.7 | 1112.1 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 11707.7 | 11801.7 | 94.0 |
| 5693 | Into the Lab Below | 9 | completed | 11846.6 | 11938.5 | 91.9 |
| 5698 | Terminite Tissue Trial | 9 | accepted | 11958.5 |  |  |
| 5694 | Fragments of the Past | 9 | completed | 12916.5 | 12989.3 | 72.8 |
| 5695 | Powering the Fail-Safe | 9 | completed | 12990.0 | 13076.8 | 86.7 |
| 5696 | Terminated! | 9 | completed | 13077.5 | 13148.8 | 71.2 |
| 5625 | Small Modifications | 9 | completed | 13150.3 | 14080.9 | 930.6 |
| 5626 | The Carnivorizor | 9 | completed | 14100.7 | 14267.9 | 167.3 |
| 5627 | Rogue Razortails | 9 | completed | 14287.9 | 14361.0 | 73.1 |
| 5628 | Huge Success! | 9 | accepted | 14380.8 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5859 Seizing Control | the objective didn't advance in three tries | {:mixed, [], [25986, 25988, 28883, 50920]}; objective text: "Collect $m(vitem=22) from Eldan Constructs"; progress 1/5 after 3 attempts (0 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| no_heal | 4 |  |  | no healing ability in the action set [27638, 20684, 20325, 20718, 30666] |  |
| objective_stuck | 1 | 10074 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| no_spawn | 3 | 5698  | a creature the quest needs has no spawn in the world data | no spawn of [33082] ("Energized Hillscourge Scratcher") in world 22 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 5698 Terminite Tissue Trial | the objective didn't advance in three tries | {:mixed, [], [33082, 33083, 61558, 61518]}; objective text: "Collect $m(vitem=35)"; progress 8/10 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 44
- action_set_updates: 4
- activations: 175
- amps_taken: 0
- bags_equipped: 1
- bags_full: 25
- cast_refused_0xA7: 104
- cast_refused_0xF: 2
- casts: 3107
- client_packets_received: 184303
- combat_log_entries: 9020
- creatures_avoided: 9
- csi_answered: 25
- deaths: 28
- doors: 35
- equipped_upgrades: 15
- events_finished: 1
- events_joined: 1
- fight_notes: 39
- fight_seconds: 3100
- fight_secs_died: 251
- fight_secs_futile: 231
- fight_secs_killed: 2498
- fight_secs_timeout: 120
- fights_died: 22
- fights_futile: 15
- fights_killed: 169
- fights_timeout: 2
- fights_unfinished: 39
- group_quests_skipped: 6
- heals_cast: 168
- holdouts_ended: 3
- holocrypt_wakes: 22
- items_discarded: 117
- items_sold: 36
- junk_deleted: 76
- kills: 169
- loot_granted: 368
- loot_offered: 374
- objective_attempts: 175
- path_missions_tried: 3
- position_resyncs: 3
- quest_abilities_granted: 3
- quest_abilities_removed: 3
- quest_ability_casts: 9
- quests_completed: 93
- repairs: 5
- repairs_refused: 2
- rest_heals: 494
- retreats: 20
- server_warnings_by_tag: {'Ability': 45, 'Challenge': 2, 'MoveCheck': 3, 'Repair': 2, 'Terrain': 1, 'ZoneMap': 2}
- shields_cast: 84
- spells_started: 11860
- teleports: 60
- time_combat_s: 3210
- time_dialog_s: 60
- time_housekeeping_s: 53
- time_loot_s: 147
- time_overhead_s: 200
- time_pump_s: 14251
- time_recover_s: 2906
- time_side_s: 68
- time_stuck_s: 333
- time_travel_s: 7313
- time_using_s: 472
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 167
- xp_kill: 7021
- xp_kill_events: 172
- xp_other: 502
- xp_quest: 20991
- xp_rest_bonus: 0
- zone_changes: 192
