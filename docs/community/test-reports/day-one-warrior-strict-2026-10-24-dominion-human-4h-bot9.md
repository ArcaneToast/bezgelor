# Day one: warrior (Dominion), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `973098ef` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 14421.5 s (budget 14400 s) |
| Quests | 99 completed of 102 attempted |
| Deaths | 20 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 9.0 |
| 4 | 968.8 |
| 5 | 3155.4 |
| 6 | 4290.5 |
| 7 | 5285.0 |
| 8 | 6536.1 |
| 9 | 8471.4 |
| 10 | 10277.4 |
| 11 | 13724.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 13.1 | 172.9 | 159.8 |
| 5856 | Find Artemis Zin | 3 | completed | 173.5 | 375.1 | 201.6 |
| 5857 | Eldan Insecurity | 3 | completed | 375.7 | 479.9 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 480.5 | 620.9 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 621.5 | 678.6 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 679.2 | 680.6 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 681.7 | 712.5 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 738.7 | 763.7 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 799.8 | 800.3 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 847.8 | 848.4 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 865.9 | 968.7 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 970.2 | 970.7 | 0.6 |
| 5859 | Seizing Control | 4 | accepted | 971.9 |  |  |
| 5860 | Automated Repairs | 4 | completed | 1682.4 | 1835.9 | 153.5 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1874.5 | 1875.1 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2490.2 | 2605.2 | 115.0 |
| 3395 | A Skull Without a Home | 6 | completed | 2606.7 | 2625.9 | 19.2 |
| 3320 | The Bloodfeast | 6 | completed | 2626.5 | 2631.6 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 2638.7 | 2646.6 | 7.8 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2653.6 | 2711.2 | 57.6 |
| 3165 | Bloodrush | 6 | completed | 2716.7 | 3133.7 | 417.0 |
| 6489 | Sanguine Sanctity | 6 | completed | 3156.1 | 3171.8 | 15.7 |
| 5420 | Fights of Passage | 6 | completed | 3172.4 | 3175.4 | 2.9 |
| 3295 | Survival of the Fittest | 6 | completed | 3190.0 | 3235.0 | 45.0 |
| 3167 | Scent of Blood | 6 | completed | 3251.8 | 3391.2 | 139.4 |
| 3170 | Blood for Blood | 6 | completed | 3391.9 | 3426.3 | 34.5 |
| 5600 | The Watchers of Deradune | 6 | completed | 3453.2 | 3478.3 | 25.1 |
| 3177 | Garr Wrestler | 6 | completed | 3506.7 | 4001.7 | 495.0 |
| 6785 | Boon of Hydris | 6 | completed | 4002.9 | 4025.2 | 22.3 |
| 6602 | First Impressions | 6 | completed | 4072.9 | 4092.3 | 19.5 |
| 6603 | Lightreach Mission | 6 | completed | 4092.9 | 4636.6 | 543.7 |
| 6607 | Heightened Security | 6 | completed | 4107.5 | 4284.9 | 177.4 |
| 6608 | Building Up the Mission | 6 | completed | 4296.7 | 4567.6 | 270.9 |
| 6609 | Mysteries from the Lake | 6 | completed | 4580.1 | 4626.3 | 46.2 |
| 6604 | Vigilance | 6 | completed | 4641.7 | 4730.1 | 88.4 |
| 6605 | Against All Odds | 6 | completed | 4730.7 | 4840.7 | 109.9 |
| 6606 | Recognition of Faith | 6 | completed | 4855.4 | 4965.7 | 110.3 |
| 10069 | Support Training: Tanking | 6 | completed | 4987.2 | 5017.6 | 30.4 |
| 6610 | Glitterfur Assistance | 6 | completed | 5048.5 | 5268.1 | 219.7 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 5287.6 | 5348.3 | 60.6 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5349.5 | 5352.2 | 2.7 |
| 3297 | Eaten! | 7 | completed | 5362.2 | 5435.7 | 73.5 |
| 3316 | Blasphemous Moodies | 7 | completed | 5461.3 | 5503.7 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 5504.3 | 5717.3 | 213.0 |
| 3304 | Tamolo's Necromojo | 7 | completed | 5717.9 | 5830.3 | 112.4 |
| 5799 | The Staff and the Shaman | 7 | completed | 5831.1 | 5873.8 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 5918.2 | 5982.9 | 64.7 |
| 3179 | Totem Raider | 7 | completed | 5991.9 | 6038.1 | 46.2 |
| 6334 | Surface-to-Air | 7 | completed | 6095.5 | 6148.1 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 6222.2 | 6292.4 | 70.2 |
| 6593 | Spirits To Tend | 7 | completed | 6328.8 | 6381.5 | 52.7 |
| 6592 | Mouths To Feed  | 7 | completed | 6387.1 | 6558.6 | 171.5 |
| 6594 | Hearts To Grow | 7 | completed | 6572.2 | 6604.7 | 32.4 |
| 6779 | No Refunds | 7 | completed | 6639.4 | 6653.6 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 6654.2 | 6699.4 | 45.2 |
| 6807 | Before the Storm | 7 | completed | 6750.1 | 6762.4 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 6763.0 | 6855.7 | 92.7 |
| 6588 | Fair Trade | 7 | completed | 6856.4 | 7028.9 | 172.5 |
| 6589 | Treacherous Territory | 7 | completed | 7084.6 | 7086.6 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 7087.2 | 7185.9 | 98.7 |
| 6591 | The Face of Justice | 7 | completed | 7186.5 | 7258.6 | 72.1 |
| 6600 | The Weight of Victory | 7 | completed | 7282.6 | 7283.2 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 7299.5 | 7389.4 | 89.8 |
| 6582 | Dangerous Highlands | 8 | completed | 7390.1 | 7670.5 | 280.4 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 7672.2 | 7746.9 | 74.8 |
| 6581 | Better Than This | 8 | completed | 7748.9 | 7825.9 | 77.0 |
| 6599 | Shrine of the Masters | 8 | completed | 7857.8 | 7858.4 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 7859.6 | 7981.3 | 121.7 |
| 6577 | Unfortunate Force | 8 | accepted | 7981.9 |  |  |
| 6576 | The Storm's Power | 8 | completed | 7982.5 | 8170.8 | 188.3 |
| 6580 | More than Clay Jars | 8 | completed | 8172.9 | 8287.3 | 114.3 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 8289.4 | 8452.2 | 162.8 |
| 5501 | Dark Moodie Magic | 8 | completed | 8453.4 | 8461.0 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 8472.1 | 8490.2 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 8490.8 | 8554.1 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 8554.7 | 8696.7 | 141.9 |
| 5607 | Capture the Mercenary | 8 | completed | 8697.3 | 8746.2 | 48.9 |
| 5608 | What's Mine is Mine | 8 | completed | 8772.2 | 8873.1 | 100.9 |
| 3163 | A Captive Audience | 8 | completed | 8899.2 | 8904.3 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 8904.9 | 8916.1 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 8927.3 | 8931.0 | 3.7 |
| 3160 | Cornered Prey | 8 | completed | 8931.6 | 9001.3 | 69.7 |
| 3507 | Chua Troubles | 9 | completed | 9036.3 | 9037.4 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 9040.7 | 9068.8 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 9069.4 | 9359.4 | 290.0 |
| 5758 | Mitey Infestation | 9 | completed | 9360.8 | 9632.6 | 271.8 |
| 5752 | Breaking Eggs | 9 | completed | 9635.1 | 9711.9 | 76.9 |
| 5751 | Venom Sacs | 9 | completed | 9712.5 | 10741.9 | 1029.4 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 10757.3 | 10813.3 | 55.9 |
| 5693 | Into the Lab Below | 9 | completed | 10839.1 | 10893.0 | 53.9 |
| 5698 | Terminite Tissue Trial | 9 | completed | 10893.9 | 11636.7 | 742.8 |
| 5694 | Fragments of the Past | 9 | completed | 11682.4 | 11831.5 | 149.2 |
| 5695 | Powering the Fail-Safe | 9 | completed | 11851.3 | 11976.6 | 125.3 |
| 5696 | Terminated! | 9 | completed | 11996.3 | 12124.6 | 128.3 |
| 5625 | Small Modifications | 9 | completed | 12145.2 | 13223.7 | 1078.6 |
| 5626 | The Carnivorizor | 9 | completed | 13243.5 | 13426.1 | 182.6 |
| 5627 | Rogue Razortails | 9 | completed | 13427.1 | 13462.0 | 34.9 |
| 5628 | Huge Success! | 9 | completed | 13462.8 | 13550.2 | 87.4 |
| 7016 |  | 9 | completed | 13607.5 | 13644.1 | 36.6 |
| 6890 | Lost In The Woods | 9 | completed | 13645.5 | 13724.1 | 78.6 |
| 6887 | Out For Lunch | 9 | completed | 13724.9 | 13776.6 | 51.7 |
| 6888 | Kill Them All... for Science | 9 | accepted | 13786.2 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5859 Seizing Control | the objective didn't advance in three tries | {:mixed, [], [25986, 25988, 28883, 50920]}; objective text: "Collect $m(vitem=22) from Eldan Constructs"; progress 1/5 after 3 attempts (0 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 4
- action_set_in_combat: 59
- action_set_updates: 4
- activations: 181
- amps_taken: 0
- bags_equipped: 1
- bags_full: 25
- cast_refused_0x33: 77
- cast_refused_0xD: 15
- cast_refused_0xF: 110
- casts: 4746
- client_packets_received: 164143
- combat_log_entries: 5764
- creatures_avoided: 5
- csi_answered: 25
- deaths: 20
- doors: 30
- equipped_upgrades: 13
- events_finished: 1
- events_joined: 1
- fight_notes: 18
- fight_seconds: 2603
- fight_secs_died: 232
- fight_secs_futile: 13
- fight_secs_goal: 12
- fight_secs_killed: 2166
- fight_secs_timeout: 180
- fights_died: 14
- fights_futile: 1
- fights_goal: 2
- fights_killed: 175
- fights_timeout: 3
- fights_unfinished: 20
- group_quests_skipped: 7
- holdouts_ended: 3
- holocrypt_wakes: 16
- items_discarded: 122
- items_sold: 41
- junk_deleted: 77
- kills: 175
- loot_granted: 363
- loot_offered: 363
- objective_attempts: 177
- path_missions_tried: 3
- position_resyncs: 174
- quest_abilities_granted: 4
- quest_abilities_removed: 3
- quest_ability_casts: 18
- quests_completed: 99
- repairs: 3
- retreats: 14
- server_warnings_by_tag: {'Ability': 63, 'MoveCheck': 2, 'Terrain': 2, 'ZoneMap': 2}
- spells_started: 10999
- teleports: 50
- time_combat_s: 2699
- time_dialog_s: 63
- time_housekeeping_s: 43
- time_loot_s: 148
- time_overhead_s: 221
- time_pump_s: 14263
- time_recover_s: 3460
- time_side_s: 62
- time_stuck_s: 362
- time_travel_s: 7240
- time_using_s: 483
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 169
- xp_kill: 7812
- xp_kill_events: 180
- xp_other: 502
- xp_quest: 23652
- xp_rest_bonus: 0
- zone_changes: 184
