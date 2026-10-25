# Day one: spellslinger (Dominion), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `fd69f22f` |
| Race | human |
| Start | veteran |
| Result | stopped, level 10 of 15 |
| Runtime | 14460.5 s (budget 14400 s) |
| Quests | 99 completed of 102 attempted |
| Deaths | 36 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 9.5 |
| 4 | 957.2 |
| 5 | 4309.4 |
| 6 | 5641.1 |
| 7 | 6662.9 |
| 8 | 8093.1 |
| 9 | 10517.2 |
| 10 | 13254.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 13.8 | 172.2 | 158.4 |
| 5856 | Find Artemis Zin | 3 | completed | 172.8 | 363.3 | 190.5 |
| 5857 | Eldan Insecurity | 3 | completed | 364.0 | 468.2 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 468.7 | 609.3 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 609.8 | 666.9 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 667.5 | 668.9 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 670.1 | 700.9 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 727.0 | 752.0 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 788.1 | 788.7 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 836.2 | 836.7 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 854.3 | 957.0 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 958.5 | 959.1 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 960.2 | 1832.6 | 872.3 |
| 5860 | Automated Repairs | 4 | completed | 1833.3 | 1986.8 | 153.5 |
| 5959 | The Key to Power | 4 | completed | 1987.3 | 2404.2 | 416.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 2404.8 | 2405.6 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 2406.1 | 2407.8 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 2408.9 | 2717.1 | 308.2 |
| 5865 | Lost in the Fog | 5 | accepted | 2737.1 |  |  |
| 8964 | Girrok Ate My Status Report | 5 | completed | 3023.8 | 3024.3 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 4152.7 | 4267.9 | 115.2 |
| 3395 | A Skull Without a Home | 6 | completed | 4269.5 | 4288.7 | 19.2 |
| 3320 | The Bloodfeast | 6 | completed | 4289.3 | 4294.4 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 4301.5 | 4309.4 | 7.9 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4316.6 | 4374.2 | 57.6 |
| 3165 | Bloodrush | 6 | completed | 4379.7 | 4609.9 | 230.2 |
| 6489 | Sanguine Sanctity | 6 | completed | 4632.0 | 4647.7 | 15.7 |
| 5420 | Fights of Passage | 6 | completed | 4648.3 | 4651.3 | 3.0 |
| 3295 | Survival of the Fittest | 6 | completed | 4666.0 | 4711.0 | 45.0 |
| 3167 | Scent of Blood | 6 | completed | 4727.8 | 4849.1 | 121.3 |
| 3170 | Blood for Blood | 6 | completed | 4849.7 | 4880.0 | 30.3 |
| 5600 | The Watchers of Deradune | 6 | completed | 4906.8 | 4931.8 | 25.1 |
| 3177 | Garr Wrestler | 6 | completed | 4960.2 | 5641.1 | 680.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5657.4 | 5659.9 | 2.5 |
| 10073 | Support Training: Healing | 6 | completed | 5663.4 | 5725.9 | 62.5 |
| 9454 | Venture into Ellevar! | 6 | completed | 5727.2 | 5728.4 | 1.2 |
| 6603 | Lightreach Mission | 6 | completed | 5729.0 | 6309.7 | 580.7 |
| 6607 | Heightened Security | 6 | completed | 5744.3 | 5924.4 | 180.1 |
| 6608 | Building Up the Mission | 6 | completed | 5936.0 | 6240.7 | 304.7 |
| 6609 | Mysteries from the Lake | 6 | completed | 6253.2 | 6299.5 | 46.2 |
| 6604 | Vigilance | 6 | completed | 6314.7 | 6403.1 | 88.4 |
| 6605 | Against All Odds | 6 | completed | 6403.8 | 6513.7 | 109.9 |
| 6606 | Recognition of Faith | 6 | completed | 6528.4 | 6638.7 | 110.3 |
| 6610 | Glitterfur Assistance | 6 | completed | 6697.3 | 6954.5 | 257.2 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 6974.0 | 7034.6 | 60.7 |
| 6785 | Boon of Hydris | 6 | completed | 7088.3 | 7110.8 | 22.5 |
| 6587 | All In Good Faith | 7 | completed | 7148.2 | 7560.2 | 412.0 |
| 6592 | Mouths To Feed  | 7 | completed | 7247.7 | 7442.1 | 194.4 |
| 6593 | Spirits To Tend | 7 | completed | 7448.3 | 7501.3 | 53.0 |
| 6594 | Hearts To Grow | 7 | completed | 7519.7 | 7552.0 | 32.4 |
| 6588 | Fair Trade | 7 | completed | 7561.1 | 7733.7 | 172.6 |
| 6779 | No Refunds | 7 | completed | 7773.0 | 7787.0 | 14.0 |
| 6601 | Veggie Launcher | 7 | completed | 7787.6 | 7832.9 | 45.3 |
| 6589 | Treacherous Territory | 7 | completed | 7886.4 | 7888.3 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 7889.0 | 7987.6 | 98.7 |
| 6591 | The Face of Justice | 7 | completed | 7988.3 | 8068.4 | 80.1 |
| 6600 | The Weight of Victory | 7 | completed | 8092.5 | 8093.1 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 8094.3 | 8140.1 | 45.8 |
| 3297 | Eaten! | 7 | completed | 8146.3 | 8220.5 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 8246.3 | 8288.7 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 8289.3 | 9114.9 | 825.6 |
| 3304 | Tamolo's Necromojo | 7 | completed | 9204.8 | 9322.9 | 118.1 |
| 5799 | The Staff and the Shaman | 7 | completed | 9323.7 | 9366.4 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 9410.8 | 9473.6 | 62.7 |
| 6485 | Unstable Accelerite | 7 | completed | 9537.2 | 9607.5 | 70.4 |
| 6334 | Surface-to-Air | 7 | completed | 9667.2 | 9719.8 | 52.6 |
| 3369 | Clanlord Makaza | 8 | completed | 9741.3 | 9759.4 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 9760.0 | 9823.3 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 9823.9 | 10079.8 | 255.9 |
| 5607 | Capture the Mercenary | 8 | completed | 10080.4 | 10130.6 | 50.1 |
| 5608 | What's Mine is Mine | 8 | completed | 10156.6 | 10315.2 | 158.6 |
| 3163 | A Captive Audience | 8 | completed | 10341.5 | 10346.7 | 5.2 |
| 3347 | Arrival of the Luminai | 8 | completed | 10347.3 | 10358.5 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 10369.7 | 10373.4 | 3.7 |
| 3160 | Cornered Prey | 8 | completed | 10374.0 | 10443.8 | 69.8 |
| 5501 | Dark Moodie Magic | 8 | completed | 10470.8 | 10478.3 | 7.5 |
| 6599 | Shrine of the Masters | 8 | completed | 10516.6 | 10517.2 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 10547.3 | 10839.7 | 292.5 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 10841.2 | 10927.1 | 85.8 |
| 6581 | Better Than This | 8 | completed | 10929.1 | 11006.1 | 77.0 |
| 6584 | Tracking Mistclaw | 8 | completed | 11023.1 | 11100.1 | 77.0 |
| 6575 | A Healing Hand | 8 | completed | 11101.6 | 11223.3 | 121.7 |
| 6577 | Unfortunate Force | 8 | accepted | 11223.9 |  |  |
| 6576 | The Storm's Power | 8 | completed | 11224.6 | 11413.0 | 188.4 |
| 6580 | More than Clay Jars | 8 | completed | 11415.1 | 11529.5 | 114.3 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 11531.6 | 11718.4 | 186.7 |
| 6598 | A Bad Snog | 9 | completed | 11719.6 | 12495.7 | 776.1 |
| 6887 | Out For Lunch | 9 | completed | 12507.9 | 12558.6 | 50.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 12568.8 | 13209.6 | 640.8 |
| 6891 | Bug Zapper | 9 | completed | 13210.5 | 13230.4 | 19.9 |
| 6892 | Pincer Business | 9 | completed | 13231.1 | 13254.4 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 13255.2 | 13356.3 | 101.1 |
| 6597 | Raving Ravenok | 9 | completed | 13369.6 | 13451.8 | 82.2 |
| 6890 | Lost In The Woods | 9 | completed | 13479.4 | 13557.7 | 78.3 |
| 6893 | Egg-Septional Coordination | 9 | completed | 13588.1 | 13657.7 | 69.6 |
| 7016 |  | 9 | completed | 13659.0 | 13695.6 | 36.7 |
| 5625 | Small Modifications | 9 | completed | 13696.9 | 13890.8 | 193.9 |
| 5626 | The Carnivorizor | 9 | completed | 13891.4 | 13936.7 | 45.3 |
| 5627 | Rogue Razortails | 9 | completed | 13937.5 | 13972.1 | 34.6 |
| 5628 | Huge Success! | 9 | completed | 13972.8 | 14065.5 | 92.7 |
| 5692 | Terminite Containment | 9 | completed | 14111.8 | 14140.0 | 28.3 |
| 5714 | Turn Up the Heat | 9 | accepted | 14140.6 |  |  |
| 5864 | Unwelcome Guests | 5 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 1/3 after 3 attempts (0 s last) |  |
| accept_refused | 1 | 5864 Unwelcome Guests | the server didn't accept the quest | no ServerQuestStateChange Accepted from Kevo (26081) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 163 (The Iron Sentry (Levian Bay, Greyshore)) joined but not finished in 4 minutes (units [25992]) |  |
| holdout_not_started | 1 |  | a holdout didn't start from its beacon | holdout 1261: activating beacon 26129 sent no ServerPathSoldierHoldoutStatus |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| equip_refused | 1 |  | an equipment move was refused | item 16572 (bag 0) to equipped slot 17: ServerItemError 4E0000000000000023000000 |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |

## Counters

- action_set_updates: 6
- activations: 195
- amps_taken: 7
- bags_equipped: 2
- bags_full: 24
- cast_refused_0xF: 119
- casts: 2926
- client_packets_received: 201759
- combat_log_entries: 10342
- creatures_avoided: 7
- csi_answered: 23
- deaths: 36
- doors: 36
- equipped_upgrades: 15
- events_joined: 1
- events_timeout: 1
- fight_notes: 40
- fight_seconds: 3501
- fight_secs_died: 350
- fight_secs_futile: 276
- fight_secs_killed: 2755
- fight_secs_timeout: 120
- fights_died: 21
- fights_futile: 17
- fights_killed: 194
- fights_timeout: 2
- fights_unfinished: 40
- group_quests_skipped: 7
- heals_cast: 111
- holdouts_ended: 8
- holocrypt_wakes: 27
- items_discarded: 119
- items_sold: 44
- junk_deleted: 81
- kills: 194
- loot_granted: 392
- loot_offered: 395
- objective_attempts: 178
- path_missions_tried: 3
- position_resyncs: 2
- quest_abilities_granted: 3
- quest_abilities_removed: 3
- quest_ability_casts: 8
- quests_completed: 99
- repairs: 6
- repairs_refused: 1
- rest_heals: 33
- retreats: 25
- server_warnings_by_tag: {'Challenge': 3, 'MoveCheck': 2, 'Repair': 1, 'Terrain': 2, 'ZoneMap': 2}
- spells_started: 12668
- teleports: 71
- time_combat_s: 3688
- time_dialog_s: 87
- time_housekeeping_s: 36
- time_loot_s: 172
- time_overhead_s: 326
- time_pump_s: 14276
- time_recover_s: 1454
- time_side_s: 169
- time_stuck_s: 224
- time_travel_s: 8003
- time_using_s: 525
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 194
- xp_kill: 6188
- xp_kill_events: 206
- xp_other: 122
- xp_quest: 21734
- xp_rest_bonus: 0
- zone_changes: 262

## Follow-up findings (bot revision 9 follow-up, commit 9)

- Rests stopped at cap_90_s: 0; of them under 5% health gained: 0. "rest stalled:" notes: 0.
- Quests watched for this batch: 3777 not taken, 4982 not taken, 4944 not taken, 4743 not taken, 4951 not taken, 3769 not taken.
- Holdouts (attempt results, in order): 1261: :not_started / {:failed, 5} / {:failed, 6}; 1356: {:failed, 6} / {:failed, 5} / {:failed, 6}; 1361: {:failed, 6} / {:failed, 5} / {:failed, 6}.
- Final level 10, deaths 36, time_recover_s 1454.
- Blockers: objective_stuck q5865 o8995; accept_refused q5864 oNone; event_not_finished qNone oNone; holdout_not_started qNone oNone; path_mission_stuck qNone oNone; path_mission_stuck qNone oNone; path_mission_stuck qNone oNone; equip_refused qNone oNone; objective_stuck q6577 o10262.
