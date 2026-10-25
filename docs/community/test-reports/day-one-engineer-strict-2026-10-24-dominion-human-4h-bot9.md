# Day one: engineer (Dominion), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `973098ef` |
| Race | human |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 14442.8 s (budget 14400 s) |
| Quests | 110 completed of 114 attempted |
| Deaths | 15 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.4 |
| 4 | 908.3 |
| 5 | 2802.7 |
| 6 | 4287.8 |
| 7 | 5145.9 |
| 8 | 6608.2 |
| 9 | 8446.5 |
| 10 | 9626.8 |
| 11 | 11077.5 |
| 12 | 14442.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 11.6 | 151.9 | 140.3 |
| 5856 | Find Artemis Zin | 3 | completed | 152.5 | 314.6 | 162.2 |
| 5857 | Eldan Insecurity | 3 | completed | 315.2 | 419.4 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 419.9 | 560.4 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 561.0 | 618.1 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 618.7 | 620.1 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 621.2 | 652.0 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 678.2 | 703.2 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 739.3 | 739.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 787.4 | 787.9 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 805.4 | 908.2 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 909.7 | 910.2 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 911.4 | 1246.2 | 334.8 |
| 5860 | Automated Repairs | 4 | completed | 1246.9 | 1400.4 | 153.5 |
| 5959 | The Key to Power | 4 | completed | 1400.9 | 1761.2 | 360.2 |
| 5861 | Unlocking Knowledge | 4 | completed | 1761.8 | 1762.6 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1763.1 | 1764.8 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1765.9 | 2135.9 | 370.1 |
| 5865 | Lost in the Fog | 5 | accepted | 2137.2 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 2374.7 | 2607.2 | 232.6 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2624.7 | 2644.3 | 19.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3170.1 | 3304.2 | 134.0 |
| 6602 | First Impressions | 6 | completed | 3312.1 | 3331.3 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3331.9 | 3934.6 | 602.7 |
| 6607 | Heightened Security | 6 | completed | 3346.5 | 3525.4 | 178.9 |
| 6608 | Building Up the Mission | 6 | completed | 3537.0 | 3865.5 | 328.5 |
| 6609 | Mysteries from the Lake | 6 | completed | 3878.1 | 3924.3 | 46.2 |
| 6604 | Vigilance | 6 | completed | 3939.5 | 4027.9 | 88.4 |
| 6605 | Against All Odds | 6 | completed | 4028.5 | 4138.5 | 109.9 |
| 6606 | Recognition of Faith | 6 | completed | 4153.2 | 4263.5 | 110.3 |
| 10069 | Support Training: Tanking | 6 | completed | 4309.3 | 4340.8 | 31.5 |
| 6785 | Boon of Hydris | 6 | completed | 4367.9 | 4390.2 | 22.4 |
| 6610 | Glitterfur Assistance | 6 | completed | 4391.6 | 4597.9 | 206.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 4617.2 | 4677.9 | 60.6 |
| 9453 | Venture into Deradune! | 6 | completed | 4679.1 | 4680.5 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 4681.1 | 4871.0 | 189.9 |
| 3167 | Scent of Blood | 6 | completed | 4893.1 | 5011.8 | 118.7 |
| 3170 | Blood for Blood | 6 | completed | 5012.4 | 5043.7 | 31.3 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 5070.3 | 5128.2 | 57.9 |
| 3395 | A Skull Without a Home | 6 | completed | 5132.2 | 5140.2 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 5140.8 | 5145.9 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 5153.2 | 5161.1 | 7.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 5176.6 | 5201.7 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5220.6 | 5223.2 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 5246.4 | 5278.1 | 31.6 |
| 5420 | Fights of Passage | 6 | completed | 5308.3 | 5311.1 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 5329.4 | 5559.3 | 229.8 |
| 3297 | Eaten! | 7 | completed | 5566.1 | 5640.2 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 5666.0 | 5708.4 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 5709.0 | 5985.1 | 276.0 |
| 3304 | Tamolo's Necromojo | 7 | achieved | 5985.7 |  |  |
| 3179 | Totem Raider | 7 | completed | 6197.6 | 6243.6 | 46.0 |
| 5444 | Explosive Mammodin | 7 | completed | 6290.1 | 6348.2 | 58.1 |
| 6485 | Unstable Accelerite | 7 | completed | 6411.8 | 6482.2 | 70.4 |
| 6334 | Surface-to-Air | 7 | completed | 6541.7 | 6594.3 | 52.6 |
| 6593 | Spirits To Tend | 7 | completed | 6644.6 | 6697.4 | 52.8 |
| 6592 | Mouths To Feed  | 7 | completed | 6703.1 | 6865.1 | 162.0 |
| 6594 | Hearts To Grow | 7 | completed | 6878.7 | 6911.2 | 32.5 |
| 6779 | No Refunds | 7 | completed | 6946.0 | 6960.1 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 6960.8 | 7006.1 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 7056.8 | 7069.1 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 7069.7 | 7162.4 | 92.7 |
| 6588 | Fair Trade | 7 | completed | 7163.2 | 7336.0 | 172.7 |
| 6589 | Treacherous Territory | 7 | completed | 7391.7 | 7393.7 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 7394.3 | 7493.0 | 98.7 |
| 6591 | The Face of Justice | 7 | accepted | 7493.6 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 7577.8 | 7578.4 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 7595.0 | 7680.8 | 85.8 |
| 6582 | Dangerous Highlands | 8 | completed | 7681.6 | 7984.7 | 303.1 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 7986.2 | 8065.5 | 79.3 |
| 6581 | Better Than This | 8 | completed | 8067.5 | 8144.5 | 77.0 |
| 6599 | Shrine of the Masters | 8 | completed | 8176.4 | 8177.0 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 8178.3 | 8185.8 | 7.6 |
| 5625 | Small Modifications | 9 | completed | 8197.5 | 8446.5 | 249.0 |
| 5626 | The Carnivorizor | 9 | completed | 8447.2 | 8492.6 | 45.4 |
| 5627 | Rogue Razortails | 9 | completed | 8493.4 | 8528.0 | 34.6 |
| 5628 | Huge Success! | 9 | completed | 8528.6 | 8617.5 | 88.9 |
| 5692 | Terminite Containment | 9 | completed | 8663.8 | 8692.0 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 8692.6 | 8983.2 | 290.5 |
| 5758 | Mitey Infestation | 9 | completed | 8984.5 | 9353.0 | 368.4 |
| 5752 | Breaking Eggs | 9 | completed | 9355.5 | 9432.4 | 76.9 |
| 5751 | Venom Sacs | 9 | completed | 9433.0 | 9689.3 | 256.3 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 9704.1 | 9759.8 | 55.7 |
| 5693 | Into the Lab Below | 9 | completed | 9785.6 | 9839.1 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 9839.9 | 10062.6 | 222.7 |
| 5694 | Fragments of the Past | 9 | completed | 10089.1 | 10161.7 | 72.6 |
| 5695 | Powering the Fail-Safe | 9 | completed | 10162.3 | 10248.4 | 86.1 |
| 5696 | Terminated! | 9 | completed | 10249.1 | 10319.9 | 70.9 |
| 7016 |  | 9 | completed | 10321.3 | 10358.1 | 36.7 |
| 6890 | Lost In The Woods | 9 | completed | 10359.3 | 10437.4 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 10438.0 | 10489.5 | 51.5 |
| 6888 | Kill Them All... for Science | 9 | completed | 10498.9 | 10921.5 | 422.7 |
| 6891 | Bug Zapper | 9 | completed | 10922.4 | 10942.3 | 19.9 |
| 6892 | Pincer Business | 9 | completed | 10943.1 | 10966.4 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 10967.0 | 11068.2 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 11081.6 | 11164.4 | 82.8 |
| 6598 | A Bad Snog | 9 | completed | 11184.6 | 11686.7 | 502.1 |
| 6893 | Egg-Septional Coordination | 9 | completed | 11729.2 | 11798.8 | 69.6 |
| 6908 | Exciting Discoveries | 10 | completed | 11828.9 | 11875.4 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 11876.0 | 12011.2 | 135.2 |
| 6911 | Creepy Origins | 10 | completed | 12012.7 | 12097.1 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 12097.7 | 12251.9 | 154.2 |
| 6913 | Seeing is Believing | 10 | completed | 12252.5 | 12461.2 | 208.7 |
| 6916 | Ultrasonic Barriers | 10 | completed | 12467.0 | 12711.4 | 244.4 |
| 6914 | Security Protocol | 10 | completed | 12712.0 | 12861.2 | 149.2 |
| 6915 | Antiquities Below the Soil | 10 | completed | 12864.2 | 13042.7 | 178.5 |
| 6917 | Power It Up | 10 | completed | 13043.6 | 13168.7 | 125.0 |
| 6918 | Unnatural Selection | 10 | completed | 13226.8 | 13777.3 | 550.4 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 13778.5 | 13779.1 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 13794.4 | 13796.2 | 1.8 |
| 5510 | Diplomatic Preparations | 10 | completed | 13796.8 | 14119.4 | 322.6 |
| 5511 | Hostile Negotiations | 10 | completed | 14120.1 | 14194.7 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 14195.5 | 14214.9 | 19.4 |
| 5517 | Autarka's Response | 10 | accepted | 14215.6 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 1/3 after 3 attempts (0 s last) |  |
| event_not_started | 1 |  | a public event didn't start on arrival | public event 163 (The Iron Sentry (Levian Bay, Greyshore)) didn't start on arrival: its units alive within the radius [25992] (of [25992]); events in the zone %{} |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| equip_refused | 1 |  | an equipment move was refused | item 16572 (bag 3) to equipped slot 17: ServerItemError 710000000000000023000000 |  |
| turn_in_refused | 1 | 3304 Tamolo's Necromojo | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 1
- action_set_updates: 6
- activations: 248
- amps_taken: 8
- bags_equipped: 2
- bags_full: 34
- cast_refused_0x33: 73
- cast_refused_0xD: 106
- casts: 2614
- client_packets_received: 267286
- combat_log_entries: 11049
- csi_answered: 30
- deaths: 15
- doors: 42
- equipped_upgrades: 14
- events_not_started: 1
- fight_notes: 4
- fight_seconds: 2979
- fight_secs_died: 2
- fight_secs_futile: 57
- fight_secs_goal: 14
- fight_secs_killed: 2846
- fight_secs_timeout: 60
- fights_died: 2
- fights_futile: 1
- fights_goal: 2
- fights_killed: 264
- fights_timeout: 1
- fights_unfinished: 6
- group_quests_skipped: 8
- holdouts_ended: 3
- holocrypt_wakes: 6
- items_discarded: 174
- items_sold: 45
- junk_deleted: 128
- kills: 264
- loot_granted: 533
- loot_offered: 538
- objective_attempts: 203
- path_missions_tried: 3
- position_resyncs: 5
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 110
- repairs: 4
- retreats: 3
- server_warnings_by_tag: {'Ability': 2, 'MoveCheck': 3, 'Terrain': 2, 'ZoneMap': 2}
- spells_started: 13267
- teleports: 33
- time_combat_s: 3116
- time_dialog_s: 96
- time_housekeeping_s: 46
- time_loot_s: 225
- time_overhead_s: 346
- time_pump_s: 14258
- time_recover_s: 725
- time_side_s: 70
- time_stuck_s: 93
- time_travel_s: 9136
- time_using_s: 683
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 266
- xp_kill: 11994
- xp_kill_events: 274
- xp_other: 76
- xp_quest: 30687
- xp_rest_bonus: 0
- zone_changes: 236
