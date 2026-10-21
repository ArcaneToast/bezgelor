# Day one: stalker (Dominion), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `c6d8bd51` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 14460.9 s (budget 14400 s) |
| Quests | 100 completed of 103 attempted |
| Deaths | 27 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.5 |
| 4 | 163.4 |
| 5 | 886.5 |
| 6 | 1558.1 |
| 7 | 2206.6 |
| 8 | 3448.6 |
| 9 | 6725.9 |
| 10 | 11030.2 |
| 11 | 14133.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 9.2 | 53.8 | 44.6 |
| 5856 | Find Artemis Zin | 3 | completed | 54.4 | 122.1 | 67.7 |
| 5857 | Eldan Insecurity | 3 | completed | 122.6 | 134.8 | 12.1 |
| 5867 | Rerouting Power | 3 | completed | 135.3 | 139.8 | 4.4 |
| 5868 | Enter the Station | 3 | completed | 140.3 | 146.0 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 146.5 | 147.1 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 148.2 | 148.9 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 149.6 | 150.3 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 151.0 | 151.5 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 152.5 | 153.1 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 153.9 | 163.3 | 9.4 |
| 8967 | The Wealthy Bones | 3 | completed | 164.8 | 165.3 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 166.5 | 221.7 | 55.2 |
| 5860 | Automated Repairs | 4 | completed | 222.3 | 263.1 | 40.9 |
| 5959 | The Key to Power | 4 | completed | 263.7 | 477.4 | 213.7 |
| 5861 | Unlocking Knowledge | 4 | completed | 478.0 | 478.6 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 479.1 | 731.9 | 252.8 |
| 8826 | The Elder Cube | 4 | completed | 732.5 | 733.9 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 734.4 | 749.3 | 14.9 |
| 5864 | Unwelcome Guests | 5 | completed | 751.0 | 887.2 | 136.2 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 888.2 | 888.9 | 0.7 |
| 5866 | A Daring Escape | 5 | completed | 890.8 | 912.3 | 21.5 |
| 6602 | First Impressions | 6 | completed | 912.9 | 1297.9 | 385.1 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1298.6 | 1309.7 | 11.1 |
| 6603 | Lightreach Mission | 6 | completed | 1310.3 | 1562.2 | 251.9 |
| 6607 | Heightened Security | 6 | completed | 1311.0 | 1391.1 | 80.1 |
| 6608 | Building Up the Mission | 6 | completed | 1391.9 | 1558.1 | 166.3 |
| 6609 | Mysteries from the Lake | 6 | completed | 1559.0 | 1561.6 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1562.8 | 1570.0 | 7.2 |
| 6605 | Against All Odds | 6 | completed | 1570.6 | 1574.5 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1575.2 | 1578.5 | 3.4 |
| 6610 | Glitterfur Assistance | 6 | completed | 1579.5 | 1678.8 | 99.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1679.4 | 1687.4 | 8.0 |
| 6785 | Boon of Hydris | 6 | completed | 1688.4 | 1690.9 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 1692.1 | 1693.6 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 1694.2 | 2049.7 | 355.5 |
| 3167 | Scent of Blood | 6 | completed | 2069.4 | 2206.6 | 137.2 |
| 3170 | Blood for Blood | 6 | completed | 2226.3 | 2308.7 | 82.3 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2328.5 | 2449.9 | 121.5 |
| 3395 | A Skull Without a Home | 6 | completed | 2469.7 | 2489.5 | 19.8 |
| 3320 | The Bloodfeast | 6 | completed | 2509.3 | 2549.4 | 40.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 2569.2 | 2609.4 | 40.2 |
| 5600 | The Watchers of Deradune | 6 | completed | 2629.5 | 2670.0 | 40.5 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2689.8 | 2729.6 | 39.8 |
| 3295 | Survival of the Fittest | 6 | completed | 2749.7 | 2790.3 | 40.6 |
| 5420 | Fights of Passage | 6 | completed | 2810.2 | 2850.4 | 40.2 |
| 3177 | Garr Wrestler | 6 | completed | 2870.3 | 3228.1 | 357.8 |
| 3297 | Eaten! | 7 | completed | 3228.9 | 3232.0 | 3.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 3232.8 | 3234.0 | 1.1 |
| 3302 | Mojo Moodies | 7 | completed | 3234.7 | 3434.8 | 200.1 |
| 3304 | Tamolo's Necromojo | 7 | completed | 3435.6 | 3446.7 | 11.1 |
| 5799 | The Staff and the Shaman | 7 | completed | 3447.4 | 3448.6 | 1.1 |
| 5444 | Explosive Mammodin | 7 | completed | 3449.8 | 3460.9 | 11.2 |
| 3179 | Totem Raider | 7 | completed | 3461.9 | 3470.9 | 9.0 |
| 6334 | Surface-to-Air | 7 | completed | 3472.1 | 3476.1 | 4.0 |
| 6485 | Unstable Accelerite | 7 | completed | 3477.4 | 3483.3 | 5.9 |
| 6593 | Spirits To Tend | 7 | completed | 3486.1 | 3493.1 | 7.1 |
| 6592 | Mouths To Feed  | 7 | completed | 3493.9 | 4181.7 | 687.7 |
| 6594 | Hearts To Grow | 7 | completed | 4182.6 | 4190.4 | 7.8 |
| 6779 | No Refunds | 7 | completed | 4191.5 | 4194.6 | 3.1 |
| 6601 | Veggie Launcher | 7 | completed | 4195.4 | 4201.8 | 6.3 |
| 6807 | Before the Storm | 7 | completed | 4202.9 | 4203.6 | 0.8 |
| 6587 | All In Good Faith | 7 | completed | 4204.4 | 4211.2 | 6.8 |
| 6588 | Fair Trade | 7 | completed | 4212.0 | 4215.1 | 3.1 |
| 6589 | Treacherous Territory | 7 | completed | 4216.4 | 4218.1 | 1.8 |
| 6590 | The Cruel and the Credulous | 7 | completed | 4218.9 | 4226.7 | 7.8 |
| 6591 | The Face of Justice | 7 | accepted | 4227.5 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 4333.8 | 4334.5 | 0.7 |
| 6584 | Tracking Mistclaw | 8 | completed | 4354.4 | 4518.2 | 163.7 |
| 6582 | Dangerous Highlands | 8 | completed | 4538.0 | 5961.6 | 1423.6 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 5981.4 | 6617.3 | 635.8 |
| 6581 | Better Than This | 8 | completed | 6637.1 | 6685.9 | 48.8 |
| 6599 | Shrine of the Masters | 8 | completed | 6706.1 | 6725.9 | 19.8 |
| 5501 | Dark Moodie Magic | 8 | completed | 6746.4 | 6786.9 | 40.5 |
| 3369 | Clanlord Makaza | 8 | completed | 6806.8 | 6826.7 | 19.8 |
| 5943 | Scout Jagged Rock | 8 | completed | 6846.6 | 6866.9 | 20.3 |
| 5606 | Soften Them Up | 8 | completed | 6886.7 | 7411.7 | 524.9 |
| 5607 | Capture the Mercenary | 8 | completed | 7412.5 | 7417.3 | 4.8 |
| 5608 | What's Mine is Mine | 8 | completed | 7418.1 | 7930.8 | 512.7 |
| 3163 | A Captive Audience | 8 | completed | 7950.6 | 8010.9 | 60.3 |
| 3347 | Arrival of the Luminai | 8 | completed | 8030.7 | 8050.7 | 20.0 |
| 3162 | Communications Blackout | 8 | completed | 8070.7 | 8112.6 | 41.8 |
| 3160 | Cornered Prey | 8 | accepted | 8132.4 |  |  |
| 3507 | Chua Troubles | 9 | completed | 8203.2 | 8204.5 | 1.3 |
| 5692 | Terminite Containment | 9 | completed | 8205.5 | 8206.6 | 1.1 |
| 5714 | Turn Up the Heat | 9 | completed | 8207.3 | 8724.3 | 516.9 |
| 5758 | Mitey Infestation | 9 | completed | 8725.0 | 9736.9 | 1011.9 |
| 5752 | Breaking Eggs | 9 | completed | 9756.7 | 9803.1 | 46.4 |
| 5751 | Venom Sacs | 9 | completed | 9822.9 | 11030.2 | 1207.3 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 11050.0 | 11105.2 | 55.1 |
| 5693 | Into the Lab Below | 9 | completed | 11125.1 | 11166.7 | 41.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 11186.5 | 12212.5 | 1026.0 |
| 5694 | Fragments of the Past | 9 | completed | 12233.2 | 12623.7 | 390.6 |
| 5695 | Powering the Fail-Safe | 9 | completed | 12643.5 | 12727.1 | 83.6 |
| 5696 | Terminated! | 9 | completed | 12746.9 | 12809.5 | 62.6 |
| 5625 | Small Modifications | 9 | completed | 12829.9 | 13820.3 | 990.4 |
| 5626 | The Carnivorizor | 9 | completed | 13840.1 | 13920.5 | 80.4 |
| 5627 | Rogue Razortails | 9 | completed | 13921.2 | 13925.8 | 4.6 |
| 5628 | Huge Success! | 9 | completed | 13926.6 | 14053.9 | 127.3 |
| 7016 |  | 9 | completed | 14074.2 | 14126.8 | 52.6 |
| 6890 | Lost In The Woods | 9 | completed | 14128.2 | 14133.6 | 5.5 |
| 6887 | Out For Lunch | 9 | completed | 14134.4 | 14143.4 | 9.0 |
| 6888 | Kill Them All... for Science | 9 | accepted | 14144.1 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3160 Cornered Prey | the objective didn't advance in three tries | {:mixed, [25419], []}; objective text: "Steal an $(vitem=37)"; progress 0/1 after 3 attempts (1 s last) |  |

## Counters

- action_set_dead_retry: 6
- action_set_in_combat: 257
- action_set_updates: 2
- activations: 170
- amps_taken: 0
- bags_full: 175
- cast_refused_0x35: 225
- cast_refused_0xB6: 136
- cast_refused_0xD: 1
- cast_refused_0xF: 5
- casts: 3159
- client_packets_received: 145731
- combat_log_entries: 6138
- creatures_avoided: 5
- csi_answered: 26
- deaths: 27
- doors: 30
- equipped_upgrades: 2
- events_not_started: 1
- fight_notes: 23
- fight_seconds: 1672
- fight_secs_died: 127
- fight_secs_futile: 40
- fight_secs_killed: 1505
- fights_died: 19
- fights_futile: 4
- fights_killed: 222
- fights_unfinished: 23
- group_quests_skipped: 7
- holdouts_ended: 3
- holocrypt_wakes: 20
- junk_deleted: 10
- kills: 222
- loot_granted: 442
- loot_offered: 442
- objective_attempts: 194
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 3
- quest_abilities_removed: 3
- quest_ability_casts: 13
- quests_completed: 100
- repairs: 5
- retreats: 17
- server_warnings_by_tag: {'Ability': 263, 'Terrain': 1}
- spells_started: 6775
- teleports: 50
- time_combat_s: 1801
- time_dialog_s: 64
- time_housekeeping_s: 45
- time_loot_s: 184
- time_overhead_s: 533
- time_pump_s: 14242
- time_recover_s: 11114
- time_side_s: 113
- time_stuck_s: 114
- time_travel_s: 306
- time_using_s: 300
- vacuums: 214
- xp_kill: 7999
- xp_kill_events: 231
- xp_other: 456
- xp_quest: 23155
- xp_rest_bonus: 0
- zone_changes: 175
