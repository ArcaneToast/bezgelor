# Day one: medic (Dominion), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `fd69f22f` |
| Race | human |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 14411.5 s (budget 14400 s) |
| Quests | 134 completed of 136 attempted |
| Deaths | 7 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 12.2 |
| 4 | 907.8 |
| 5 | 2297.4 |
| 6 | 3455.4 |
| 7 | 4537.7 |
| 8 | 5584.9 |
| 9 | 7226.4 |
| 10 | 8703.4 |
| 11 | 9707.5 |
| 12 | 12068.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 16.5 | 149.0 | 132.5 |
| 5856 | Find Artemis Zin | 3 | completed | 149.5 | 314.0 | 164.5 |
| 5857 | Eldan Insecurity | 3 | completed | 314.6 | 418.8 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 419.4 | 559.9 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 560.4 | 617.5 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 618.1 | 619.5 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 620.7 | 651.5 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 677.6 | 702.6 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 738.7 | 739.3 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 786.8 | 787.3 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 804.9 | 907.6 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 909.1 | 909.7 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 910.8 | 1231.3 | 320.5 |
| 5860 | Automated Repairs | 4 | completed | 1232.0 | 1385.6 | 153.6 |
| 5959 | The Key to Power | 4 | completed | 1386.2 | 1669.5 | 283.3 |
| 5861 | Unlocking Knowledge | 4 | completed | 1670.3 | 1671.2 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1671.7 | 1673.4 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1674.5 | 1816.4 | 142.0 |
| 5865 | Lost in the Fog | 5 | accepted | 1817.7 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 2019.8 | 2229.6 | 209.7 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2247.0 | 2297.4 | 50.4 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2759.1 | 2893.1 | 134.0 |
| 6602 | First Impressions | 6 | completed | 2901.0 | 2920.3 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 2920.8 | 3362.0 | 441.2 |
| 6607 | Heightened Security | 6 | completed | 2935.4 | 3064.4 | 128.9 |
| 6608 | Building Up the Mission | 6 | completed | 3076.1 | 3293.0 | 216.9 |
| 6609 | Mysteries from the Lake | 6 | completed | 3305.5 | 3351.7 | 46.2 |
| 6604 | Vigilance | 6 | completed | 3367.0 | 3455.4 | 88.4 |
| 6605 | Against All Odds | 6 | completed | 3456.1 | 3566.1 | 109.9 |
| 6606 | Recognition of Faith | 6 | completed | 3580.8 | 3691.1 | 110.3 |
| 10074 | Support Training: Healing | 6 | completed | 3736.7 | 3763.3 | 26.5 |
| 6785 | Boon of Hydris | 6 | completed | 3790.0 | 3812.4 | 22.3 |
| 6610 | Glitterfur Assistance | 6 | completed | 3813.6 | 3994.2 | 180.6 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 4013.3 | 4074.0 | 60.6 |
| 9453 | Venture into Deradune! | 6 | completed | 4075.2 | 4076.5 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 4077.1 | 4247.7 | 170.6 |
| 3167 | Scent of Blood | 6 | completed | 4269.9 | 4388.3 | 118.4 |
| 3170 | Blood for Blood | 6 | completed | 4388.9 | 4420.5 | 31.5 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4447.0 | 4504.9 | 57.9 |
| 3395 | A Skull Without a Home | 6 | completed | 4509.0 | 4517.0 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 4517.6 | 4522.7 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 4529.9 | 4537.7 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 4553.4 | 4578.5 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4597.6 | 4600.2 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 4623.4 | 4655.0 | 31.6 |
| 5420 | Fights of Passage | 6 | completed | 4685.2 | 4688.0 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 4706.3 | 4823.4 | 117.1 |
| 3297 | Eaten! | 7 | completed | 4830.2 | 4904.4 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 4930.1 | 4972.4 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 4973.1 | 5151.2 | 178.1 |
| 3304 | Tamolo's Necromojo | 7 | completed | 5151.8 | 5253.0 | 101.2 |
| 5799 | The Staff and the Shaman | 7 | completed | 5253.8 | 5296.5 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 5340.9 | 5405.7 | 64.7 |
| 3179 | Totem Raider | 7 | completed | 5414.7 | 5460.9 | 46.2 |
| 6334 | Surface-to-Air | 7 | completed | 5518.5 | 5571.0 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 5645.1 | 5715.4 | 70.2 |
| 6593 | Spirits To Tend | 7 | completed | 5752.0 | 5804.8 | 52.7 |
| 6592 | Mouths To Feed  | 7 | completed | 5810.4 | 5953.0 | 142.6 |
| 6594 | Hearts To Grow | 7 | completed | 5966.8 | 5999.3 | 32.5 |
| 6779 | No Refunds | 7 | completed | 6034.0 | 6048.2 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 6048.8 | 6094.1 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 6144.9 | 6157.3 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 6157.9 | 6250.6 | 92.8 |
| 6588 | Fair Trade | 7 | completed | 6251.2 | 6423.9 | 172.7 |
| 6589 | Treacherous Territory | 7 | completed | 6479.7 | 6481.7 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6482.3 | 6581.0 | 98.7 |
| 6591 | The Face of Justice | 7 | completed | 6581.6 | 6646.9 | 65.3 |
| 6600 | The Weight of Victory | 7 | completed | 6671.0 | 6671.6 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 6688.0 | 6761.8 | 73.8 |
| 6582 | Dangerous Highlands | 8 | completed | 6762.5 | 6917.8 | 155.3 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 6919.4 | 6991.9 | 72.5 |
| 6581 | Better Than This | 8 | completed | 6993.9 | 7070.9 | 77.1 |
| 6599 | Shrine of the Masters | 8 | completed | 7102.8 | 7103.4 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 7104.6 | 7226.4 | 121.8 |
| 6577 | Unfortunate Force | 8 | accepted | 7227.2 |  |  |
| 6576 | The Storm's Power | 8 | completed | 7227.9 | 7416.2 | 188.4 |
| 6580 | More than Clay Jars | 8 | completed | 7418.4 | 7532.7 | 114.3 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 7534.9 | 7668.1 | 133.3 |
| 5501 | Dark Moodie Magic | 8 | completed | 7669.4 | 7677.0 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 7688.0 | 7706.1 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 7706.7 | 7770.0 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 7770.6 | 7914.3 | 143.7 |
| 5607 | Capture the Mercenary | 8 | completed | 7915.0 | 7963.8 | 48.9 |
| 5608 | What's Mine is Mine | 8 | completed | 7989.9 | 8056.7 | 66.8 |
| 3163 | A Captive Audience | 8 | completed | 8082.7 | 8087.8 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 8088.4 | 8099.6 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 8110.8 | 8114.5 | 3.7 |
| 3160 | Cornered Prey | 8 | completed | 8115.1 | 8184.9 | 69.8 |
| 3507 | Chua Troubles | 9 | completed | 8219.9 | 8221.1 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 8224.3 | 8252.5 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 8253.1 | 8449.8 | 196.7 |
| 5758 | Mitey Infestation | 9 | completed | 8451.1 | 8623.9 | 172.8 |
| 5752 | Breaking Eggs | 9 | completed | 8626.4 | 8703.4 | 76.9 |
| 5751 | Venom Sacs | 9 | completed | 8704.2 | 8897.9 | 193.7 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 8912.7 | 8968.4 | 55.7 |
| 5693 | Into the Lab Below | 9 | completed | 8994.1 | 9047.7 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 9048.4 | 9175.6 | 127.2 |
| 5694 | Fragments of the Past | 9 | completed | 9202.1 | 9274.7 | 72.6 |
| 5695 | Powering the Fail-Safe | 9 | completed | 9275.3 | 9361.4 | 86.1 |
| 5696 | Terminated! | 9 | completed | 9362.1 | 9432.9 | 70.8 |
| 5625 | Small Modifications | 9 | completed | 9434.3 | 9551.1 | 116.9 |
| 5626 | The Carnivorizor | 9 | completed | 9551.8 | 9597.1 | 45.3 |
| 5627 | Rogue Razortails | 9 | completed | 9597.9 | 9632.5 | 34.6 |
| 5628 | Huge Success! | 9 | completed | 9633.1 | 9707.3 | 74.2 |
| 7016 |  | 9 | completed | 9764.7 | 9801.1 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 9802.3 | 9880.3 | 78.0 |
| 6887 | Out For Lunch | 9 | completed | 9881.0 | 9932.4 | 51.5 |
| 6888 | Kill Them All... for Science | 9 | completed | 9941.9 | 10289.3 | 347.4 |
| 6892 | Pincer Business | 9 | completed | 10289.9 | 10313.4 | 23.5 |
| 6891 | Bug Zapper | 9 | completed | 10314.3 | 10334.4 | 20.1 |
| 6889 | Better, Faster, Stronger | 9 | completed | 10335.1 | 10436.3 | 101.1 |
| 6597 | Raving Ravenok | 9 | completed | 10449.4 | 10532.1 | 82.7 |
| 6598 | A Bad Snog | 9 | completed | 10552.3 | 10850.6 | 298.3 |
| 6893 | Egg-Septional Coordination | 9 | completed | 10892.0 | 10961.6 | 69.6 |
| 6908 | Exciting Discoveries | 10 | completed | 10991.6 | 11038.2 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 11038.8 | 11234.8 | 196.1 |
| 6911 | Creepy Origins | 10 | completed | 11235.5 | 11319.7 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 11320.4 | 11474.6 | 154.2 |
| 6913 | Seeing is Believing | 10 | completed | 11475.2 | 11669.0 | 193.8 |
| 6916 | Ultrasonic Barriers | 10 | completed | 11674.8 | 11919.2 | 244.4 |
| 6914 | Security Protocol | 10 | completed | 11919.8 | 12129.3 | 209.5 |
| 6915 | Antiquities Below the Soil | 10 | completed | 12131.4 | 12309.9 | 178.4 |
| 6917 | Power It Up | 10 | completed | 12310.7 | 12435.8 | 125.0 |
| 6918 | Unnatural Selection | 10 | completed | 12493.9 | 12858.7 | 364.8 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 12859.9 | 12860.5 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 12875.8 | 12877.7 | 1.8 |
| 5510 | Diplomatic Preparations | 10 | completed | 12878.3 | 13143.4 | 265.1 |
| 5511 | Hostile Negotiations | 10 | completed | 13144.1 | 13218.7 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 13219.6 | 13239.0 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 13239.6 | 13460.5 | 220.9 |
| 5519 | Picking up the Pieces  | 10 | completed | 13461.2 | 13563.4 | 102.2 |
| 5513 | Challenge the Strongest | 10 | completed | 13582.2 | 13816.3 | 234.1 |
| 5514 | Innovative Methods | 10 | completed | 13817.4 | 13948.4 | 131.0 |
| 5515 | Secrets of the Falkrin | 10 | completed | 13949.6 | 14029.9 | 80.3 |
| 5632 | Cause and Defect | 10 | completed | 14059.6 | 14211.9 | 152.3 |
| 5688 | Zamm in a Jam | 10 | completed | 14236.2 | 14411.1 | 174.8 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 0/3 after 3 attempts (0 s last) |  |
| event_not_started | 1 |  | a public event didn't start on arrival | public event 163 (The Iron Sentry (Levian Bay, Greyshore)) didn't start on arrival: its units alive within the radius [25992] (of [25992]); events in the zone %{} |  |
| equip_refused | 1 |  | an equipment move was refused | item 16572 (bag 4) to equipped slot 17: ServerItemError 6A0000000000000023000000 |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 1
- action_set_updates: 8
- activations: 290
- amps_taken: 9
- bags_equipped: 2
- bags_full: 47
- cast_refused_0x33: 279
- cast_refused_0xD: 285
- casts: 1806
- client_packets_received: 193550
- combat_log_entries: 6481
- csi_answered: 31
- deaths: 7
- doors: 43
- equipped_upgrades: 20
- events_not_started: 1
- fight_notes: 3
- fight_seconds: 1474
- fight_secs_died: 25
- fight_secs_futile: 13
- fight_secs_killed: 1376
- fight_secs_timeout: 60
- fights_died: 1
- fights_futile: 1
- fights_killed: 289
- fights_timeout: 1
- fights_unfinished: 3
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 5
- items_discarded: 224
- items_sold: 51
- junk_deleted: 166
- kills: 289
- loot_granted: 672
- loot_offered: 672
- objective_attempts: 222
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 134
- repairs: 1
- rest_heals: 4
- retreats: 3
- server_warnings_by_tag: {'Ability': 2, 'MoveCheck': 1, 'Terrain': 2, 'ZoneMap': 2}
- spells_started: 10054
- teleports: 43
- time_combat_s: 1640
- time_dialog_s: 85
- time_housekeeping_s: 55
- time_loot_s: 241
- time_overhead_s: 349
- time_pump_s: 14226
- time_recover_s: 296
- time_side_s: 123
- time_stuck_s: 154
- time_travel_s: 10833
- time_using_s: 789
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 299
- xp_kill: 16571
- xp_kill_events: 326
- xp_other: 76
- xp_quest: 37784
- xp_rest_bonus: 0
- zone_changes: 266

## Follow-up findings (bot revision 9 follow-up, commit 9)

- Rests stopped at cap_90_s: 0; of them under 5% health gained: 0. "rest stalled:" notes: 0.
- Quests watched for this batch: 3777 not taken, 4982 not taken, 4944 not taken, 4743 not taken, 4951 not taken, 3769 not taken.
- Holdouts (attempt results, in order): 1261: :success; 1356: :success; 1361: :success.
- Final level 12, deaths 7, time_recover_s 296.
- Blockers: objective_stuck q5865 o8995; event_not_started qNone oNone; equip_refused qNone oNone; objective_stuck q6577 o10262.
