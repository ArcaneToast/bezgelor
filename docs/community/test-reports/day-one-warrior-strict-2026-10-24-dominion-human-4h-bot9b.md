# Day one: warrior (Dominion), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `fd69f22f` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 14416.9 s (budget 14400 s) |
| Quests | 109 completed of 113 attempted |
| Deaths | 26 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.1 |
| 4 | 972.4 |
| 5 | 4655.3 |
| 6 | 5868.0 |
| 7 | 6901.1 |
| 8 | 8130.5 |
| 9 | 10024.8 |
| 10 | 11341.2 |
| 11 | 12553.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 12.3 | 177.6 | 165.3 |
| 5856 | Find Artemis Zin | 3 | completed | 178.1 | 378.3 | 200.2 |
| 5857 | Eldan Insecurity | 3 | completed | 378.9 | 483.1 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 483.6 | 624.1 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 624.7 | 681.8 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 682.4 | 683.8 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 684.9 | 715.7 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 741.9 | 766.9 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 803.0 | 803.6 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 851.1 | 851.8 | 0.7 |
| 5858 | Eldan Excavation | 3 | completed | 869.4 | 972.2 | 102.9 |
| 8967 | The Wealthy Bones | 3 | completed | 973.8 | 974.3 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 975.5 | 1815.3 | 839.8 |
| 5860 | Automated Repairs | 4 | completed | 1816.8 | 1970.4 | 153.6 |
| 5959 | The Key to Power | 4 | completed | 1971.0 | 2650.7 | 679.7 |
| 5861 | Unlocking Knowledge | 4 | completed | 2651.3 | 2652.1 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 2652.7 | 2654.3 | 1.7 |
| 5960 | Skeech Incursion  | 4 | accepted | 2655.4 |  |  |
| 5865 | Lost in the Fog | 5 | accepted | 3311.1 |  |  |
| 8964 | Girrok Ate My Status Report | 5 | completed | 3596.1 | 3596.7 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 4825.0 | 4940.2 | 115.3 |
| 6602 | First Impressions | 6 | completed | 4948.2 | 4967.4 | 19.3 |
| 6603 | Lightreach Mission | 6 | completed | 4968.1 | 5663.3 | 695.2 |
| 6607 | Heightened Security | 6 | completed | 4982.7 | 5162.6 | 179.9 |
| 6608 | Building Up the Mission | 6 | completed | 5174.3 | 5594.0 | 419.7 |
| 6609 | Mysteries from the Lake | 6 | completed | 5606.6 | 5653.0 | 46.4 |
| 6604 | Vigilance | 6 | completed | 5668.4 | 5757.2 | 88.7 |
| 6605 | Against All Odds | 6 | completed | 5757.8 | 5868.0 | 110.1 |
| 6606 | Recognition of Faith | 6 | completed | 5882.7 | 5993.1 | 110.4 |
| 10069 | Support Training: Tanking | 6 | completed | 6039.3 | 6076.5 | 37.2 |
| 6785 | Boon of Hydris | 6 | completed | 6109.7 | 6132.4 | 22.7 |
| 6610 | Glitterfur Assistance | 6 | completed | 6133.7 | 6346.1 | 212.4 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 6365.6 | 6426.5 | 60.9 |
| 9453 | Venture into Deradune! | 6 | completed | 6427.7 | 6429.4 | 1.6 |
| 3165 | Bloodrush | 6 | completed | 6430.0 | 6625.2 | 195.2 |
| 3167 | Scent of Blood | 6 | completed | 6647.6 | 6765.8 | 118.2 |
| 3170 | Blood for Blood | 6 | completed | 6766.5 | 6798.6 | 32.1 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 6825.1 | 6883.2 | 58.1 |
| 3395 | A Skull Without a Home | 6 | completed | 6887.2 | 6895.3 | 8.1 |
| 3320 | The Bloodfeast | 6 | completed | 6896.0 | 6901.1 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 6908.5 | 6916.4 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 6932.1 | 6957.2 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6976.2 | 6978.9 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 7002.3 | 7034.0 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 7064.3 | 7067.2 | 2.9 |
| 3177 | Garr Wrestler | 6 | completed | 7085.6 | 7268.0 | 182.3 |
| 3297 | Eaten! | 7 | completed | 7274.7 | 7349.0 | 74.3 |
| 3316 | Blasphemous Moodies | 7 | completed | 7374.9 | 7417.4 | 42.5 |
| 3302 | Mojo Moodies | 7 | completed | 7418.2 | 7679.7 | 261.5 |
| 3304 | Tamolo's Necromojo | 7 | completed | 7680.3 | 7796.2 | 115.9 |
| 5799 | The Staff and the Shaman | 7 | completed | 7797.1 | 7839.8 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 7884.2 | 7950.6 | 66.3 |
| 3179 | Totem Raider | 7 | completed | 7959.6 | 8006.2 | 46.6 |
| 6334 | Surface-to-Air | 7 | completed | 8063.9 | 8116.5 | 52.7 |
| 6485 | Unstable Accelerite | 7 | completed | 8190.7 | 8261.0 | 70.3 |
| 6593 | Spirits To Tend | 7 | completed | 8297.5 | 8350.4 | 52.8 |
| 6592 | Mouths To Feed  | 7 | completed | 8356.1 | 8528.8 | 172.8 |
| 6594 | Hearts To Grow | 7 | completed | 8542.6 | 8575.1 | 32.5 |
| 6779 | No Refunds | 7 | completed | 8609.9 | 8624.1 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 8624.7 | 8670.0 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 8720.8 | 8733.1 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 8733.7 | 8826.5 | 92.8 |
| 6588 | Fair Trade | 7 | completed | 8827.3 | 9000.3 | 173.0 |
| 6589 | Treacherous Territory | 7 | completed | 9056.2 | 9058.1 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 9058.8 | 9157.7 | 98.9 |
| 6591 | The Face of Justice | 7 | accepted | 9158.4 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 9237.9 | 9238.5 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 9255.3 | 9338.8 | 83.5 |
| 6582 | Dangerous Highlands | 8 | completed | 9339.7 | 9630.7 | 291.0 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 9632.5 | 9708.6 | 76.1 |
| 6581 | Better Than This | 8 | completed | 9710.7 | 9787.9 | 77.3 |
| 6599 | Shrine of the Masters | 8 | completed | 9819.8 | 9820.4 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 9821.7 | 9829.3 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 9840.3 | 9858.4 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 9859.1 | 9922.4 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 9923.1 | 10052.6 | 129.5 |
| 5607 | Capture the Mercenary | 8 | completed | 10053.3 | 10102.8 | 49.6 |
| 5608 | What's Mine is Mine | 8 | completed | 10129.1 | 10232.1 | 103.0 |
| 3163 | A Captive Audience | 8 | completed | 10259.2 | 10264.3 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 10265.0 | 10276.3 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 10287.5 | 10291.3 | 3.8 |
| 3160 | Cornered Prey | 8 | completed | 10292.0 | 10361.9 | 69.9 |
| 3507 | Chua Troubles | 9 | completed | 10396.9 | 10398.1 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 10401.4 | 10429.5 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 10430.2 | 10702.2 | 272.0 |
| 5758 | Mitey Infestation | 9 | completed | 10703.6 | 10963.0 | 259.3 |
| 5752 | Breaking Eggs | 9 | completed | 10965.6 | 11042.5 | 76.9 |
| 5751 | Venom Sacs | 9 | completed | 11043.1 | 11336.9 | 293.8 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 11351.9 | 11407.5 | 55.7 |
| 5693 | Into the Lab Below | 9 | completed | 11433.2 | 11486.8 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 11487.6 | 11703.9 | 216.4 |
| 5694 | Fragments of the Past | 9 | completed | 11730.4 | 11803.0 | 72.6 |
| 5695 | Powering the Fail-Safe | 9 | completed | 11803.6 | 11889.8 | 86.1 |
| 5696 | Terminated! | 9 | completed | 11890.4 | 11961.2 | 70.8 |
| 5625 | Small Modifications | 9 | completed | 11962.6 | 12146.9 | 184.2 |
| 5626 | The Carnivorizor | 9 | completed | 12147.5 | 12192.8 | 45.3 |
| 5627 | Rogue Razortails | 9 | completed | 12193.6 | 12228.3 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 12228.9 | 12320.0 | 91.1 |
| 7016 |  | 9 | completed | 12377.2 | 12413.6 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 12414.9 | 12492.9 | 78.0 |
| 6887 | Out For Lunch | 9 | completed | 12493.5 | 12545.1 | 51.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 12554.7 | 12944.7 | 390.0 |
| 6891 | Bug Zapper | 9 | completed | 12945.6 | 12965.5 | 19.9 |
| 6892 | Pincer Business | 9 | completed | 12966.3 | 12989.6 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 12990.2 | 13091.3 | 101.1 |
| 6597 | Raving Ravenok | 9 | completed | 13104.5 | 13187.2 | 82.7 |
| 6598 | A Bad Snog | 9 | completed | 13207.4 | 13763.8 | 556.4 |
| 6893 | Egg-Septional Coordination | 9 | completed | 13806.3 | 13875.9 | 69.6 |
| 6908 | Exciting Discoveries | 10 | completed | 13905.9 | 13952.4 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 13953.1 | 14081.7 | 128.6 |
| 6911 | Creepy Origins | 10 | completed | 14082.3 | 14166.7 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 14167.3 | 14321.4 | 154.1 |
| 6913 | Seeing is Believing | 10 | accepted | 14322.0 |  |  |
| 5864 | Unwelcome Guests | 5 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5960 Skeech Incursion  | the objective didn't advance in three tries | kill [26047, 26049, 26620]; objective text: "Kill Skeech"; progress 142/1000 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 1/3 after 3 attempts (0 s last) |  |
| accept_refused | 1 | 5864 Unwelcome Guests | the server didn't accept the quest | no ServerQuestStateChange Accepted from Kevo (26081) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| equip_refused | 1 |  | an equipment move was refused | item 16572 (bag 5) to equipped slot 17: ServerItemError 6B0000000000000023000000 |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_updates: 6
- activations: 207
- amps_taken: 8
- bags_equipped: 2
- bags_full: 33
- cast_refused_0x33: 109
- cast_refused_0xD: 19
- cast_refused_0xF: 134
- casts: 5620
- client_packets_received: 193812
- combat_log_entries: 7357
- creatures_avoided: 7
- csi_answered: 31
- deaths: 26
- doors: 43
- equipped_upgrades: 15
- events_finished: 1
- events_joined: 1
- fight_notes: 21
- fight_seconds: 3541
- fight_secs_died: 221
- fight_secs_futile: 511
- fight_secs_goal: 14
- fight_secs_killed: 2735
- fight_secs_timeout: 60
- fights_died: 13
- fights_futile: 7
- fights_goal: 2
- fights_killed: 253
- fights_timeout: 1
- fights_unfinished: 23
- group_quests_skipped: 8
- holdouts_ended: 7
- holocrypt_wakes: 18
- items_discarded: 143
- items_sold: 55
- junk_deleted: 84
- kills: 253
- loot_granted: 530
- loot_offered: 536
- objective_attempts: 197
- path_missions_completed: 1
- path_missions_tried: 3
- position_resyncs: 201
- quest_abilities_granted: 3
- quest_abilities_removed: 3
- quest_ability_casts: 8
- quests_completed: 109
- repairs: 4
- repairs_refused: 1
- retreats: 16
- server_warnings_by_tag: {'MoveCheck': 4, 'Repair': 1, 'Terrain': 2, 'ZoneMap': 2}
- spells_started: 13392
- teleports: 52
- time_combat_s: 3689
- time_dialog_s: 98
- time_housekeeping_s: 44
- time_loot_s: 219
- time_overhead_s: 459
- time_pump_s: 14160
- time_recover_s: 913
- time_side_s: 167
- time_stuck_s: 820
- time_travel_s: 8247
- time_using_s: 580
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 246
- xp_kill: 9891
- xp_kill_events: 268
- xp_other: 456
- xp_quest: 28242
- xp_rest_bonus: 0
- zone_changes: 247

## Follow-up findings (bot revision 9 follow-up, commit 9)

- Rests stopped at cap_90_s: 0; of them under 5% health gained: 0. "rest stalled:" notes: 0.
- Quests watched for this batch: 3777 not taken, 4982 not taken, 4944 not taken, 4743 not taken, 4951 not taken, 3769 not taken.
- Holdouts (attempt results, in order): 1261: {:failed, 6} / {:failed, 5} / {:failed, 6}; 1356: {:failed, 6} / {:failed, 6} / {:failed, 6}; 1361: :success.
- Final level 11, deaths 26, time_recover_s 913.
- Blockers: objective_stuck q5960 o9027; objective_stuck q5865 o8995; accept_refused q5864 oNone; path_mission_stuck qNone oNone; path_mission_stuck qNone oNone; equip_refused qNone oNone; objective_stuck q6591 o10256.
