# Day one: warrior (Exile), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `973098ef` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 14450.6 s (budget 14400 s) |
| Quests | 121 completed of 126 attempted |
| Deaths | 22 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.2 |
| 4 | 800.2 |
| 5 | 2495.3 |
| 6 | 4464.9 |
| 7 | 5502.5 |
| 8 | 7061.5 |
| 9 | 8792.5 |
| 10 | 11294.0 |
| 11 | 12908.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 20.2 | 253.5 | 233.3 |
| 3667 | The Tower | 3 | completed | 254.0 | 261.3 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 261.8 | 398.8 | 137.0 |
| 8961 | Wreckage Refuge | 3 | completed | 415.4 | 415.9 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 432.7 | 433.2 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 467.7 | 468.2 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 488.7 | 489.2 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 489.8 | 800.1 | 310.4 |
| 3741 | Scattered Supplies | 4 | completed | 821.6 | 909.1 | 87.5 |
| 3886 | Fiery Distraction | 4 | completed | 909.8 | 1000.7 | 90.9 |
| 3797 | Securing the Area | 4 | completed | 1001.4 | 1197.5 | 196.0 |
| 4526 | Spatial Anomaly | 4 | completed | 1202.2 | 1311.3 | 109.0 |
| 3673 | Contact with Thayd | 4 | completed | 1330.4 | 1382.6 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1409.4 | 1409.9 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1459.2 | 1459.8 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1460.4 | 1461.0 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 1496.6 |  |  |
| 8962 | A Banner Day | 5 | completed | 2447.8 | 2495.3 | 47.5 |
| 3781 | Captives of the Dominion | 5 | completed | 2514.8 | 2922.5 | 407.8 |
| 3670 | Calm Before the Storm | 5 | completed | 2968.0 | 3013.1 | 45.1 |
| 6680 | Nature's Nightlight | 6 | completed | 3419.7 | 3522.4 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 3567.1 | 3604.0 | 37.0 |
| 8860 | The Protectors of Celestion | 6 | completed | 3622.1 | 5550.8 | 1928.7 |
| 6679 | Flower Brigade | 6 | completed | 3717.6 | 4169.1 | 451.5 |
| 6674 | Catch and Release | 6 | completed | 4216.2 | 4276.8 | 60.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 4290.7 | 4352.5 | 61.8 |
| 6671 | A Fiery Escape | 6 | completed | 4357.1 | 4454.3 | 97.1 |
| 6670 | Reclaiming Greenbough | 6 | completed | 4465.5 | 4652.1 | 186.6 |
| 6672 | Greenbough Guardian | 6 | completed | 4652.7 | 4808.8 | 156.0 |
| 6673 | Firefighting | 6 | completed | 4809.4 | 4957.0 | 147.6 |
| 6805 | Journey to Woodhaven | 6 | completed | 4957.7 | 5108.4 | 150.6 |
| 10071 | Support Training: Tanking | 6 | completed | 5109.6 | 5139.7 | 30.1 |
| 6677 | Restoring the Balance | 6 | completed | 5144.7 | 5270.9 | 126.2 |
| 6678 | Dear to My Heart | 6 | completed | 5311.5 | 5319.9 | 8.4 |
| 4949 | Tree Hugger | 6 | completed | 5321.1 | 5339.4 | 18.3 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 5345.3 | 5359.4 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 5360.0 | 5417.8 | 57.7 |
| 3777 | By Leaps and Bounds | 6 | completed | 5418.4 | 5445.1 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 5450.2 | 5488.5 | 38.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5496.2 | 5502.1 | 5.9 |
| 10037 | Support Training: Tanking | 6 | accepted | 5506.2 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 5552.2 | 5553.3 | 1.2 |
| 5410 | Serve and Protect | 6 | completed | 5554.0 | 5568.9 | 14.9 |
| 3780 | Deadstar Annihilation | 6 | completed | 5569.5 | 5704.1 | 134.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 5708.0 | 5906.8 | 198.8 |
| 8953 | The Algoroc Accord | 6 | completed | 5935.1 | 5944.0 | 8.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5951.8 | 6009.3 | 57.5 |
| 4523 | Local Loftite Discoveries | 6 | completed | 6025.1 | 6052.6 | 27.5 |
| 5317 | An Eye for the Color | 6 | completed | 6067.3 | 6082.0 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 6124.1 | 6170.8 | 46.7 |
| 4519 | Protostar SOS | 7 | completed | 6202.2 | 6260.1 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 6260.7 | 6316.0 | 55.3 |
| 4528 | Bots Can't Swim | 7 | completed | 6316.7 | 6398.3 | 81.6 |
| 4527 | Irradiated Creatures | 7 | completed | 6398.9 | 6482.3 | 83.4 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6486.4 | 6602.8 | 116.4 |
| 4536 | Yeti Extermination | 7 | completed | 6603.6 | 6714.3 | 110.8 |
| 4946 | Dragged Off.... | 7 | completed | 6723.1 | 6805.5 | 82.4 |
| 3792 | Trapped | 7 | completed | 6806.7 | 6955.8 | 149.0 |
| 4951 | Weapons of War | 7 | completed | 6961.6 | 7061.5 | 99.9 |
| 6619 | The Watcher's Way | 7 | completed | 7062.7 | 7151.7 | 89.0 |
| 6618 | Sanctuary Enshrined | 7 | completed | 7152.3 | 7241.5 | 89.2 |
| 6620 | Predators and Prey | 7 | completed | 7242.1 | 7526.1 | 284.1 |
| 6621 | Tools of the Trade | 7 | completed | 7530.8 | 7562.9 | 32.1 |
| 6625 | Flush the Ambush | 7 | completed | 7585.2 | 7784.1 | 198.9 |
| 6624 | Composing a Toxoid | 7 | completed | 7784.7 | 7919.0 | 134.3 |
| 6623 | Stitched Together | 7 | completed | 7922.0 | 7956.8 | 34.7 |
| 6628 | A Heralded Horn | 7 | completed | 8018.1 | 8166.7 | 148.6 |
| 6629 | Watcher's Warning | 7 | completed | 8167.3 | 8341.7 | 174.3 |
| 9025 | An Explorer's Delicacy | 7 | completed | 8370.1 | 8370.7 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 8371.9 | 8435.7 | 63.8 |
| 6797 | Tampered Signals | 8 | completed | 8440.0 | 8462.6 | 22.6 |
| 6622 | Preyfinder's Demise | 8 | completed | 8463.2 | 8483.6 | 20.4 |
| 6659 | A Visit to the Doctor | 8 | completed | 8509.9 | 8511.1 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 8511.7 | 8525.8 | 14.1 |
| 6661 | Moodie Necropsy | 8 | completed | 8526.4 | 8604.9 | 78.5 |
| 6662 | Grave Robbery | 8 | completed | 8605.5 | 8724.3 | 118.8 |
| 6663 | Relic Calling | 8 | completed | 8724.9 | 8846.6 | 121.7 |
| 6668 | Science Lesson | 8 | completed | 8853.3 | 8863.7 | 10.4 |
| 6666 | Bad Vibes | 8 | completed | 8866.3 | 8994.8 | 128.4 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 9008.9 | 9050.4 | 41.4 |
| 6667 | Moodoo Voodoo | 8 | completed | 9051.0 | 9441.2 | 390.3 |
| 6665 | Vegging Out | 8 | completed | 9459.4 | 9576.4 | 117.0 |
| 4971 | Marooned | 8 | completed | 9577.7 | 9590.7 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 9709.4 | 9797.3 | 88.0 |
| 4952 | DRED Reckoning | 8 | completed | 9797.9 | 9951.1 | 153.2 |
| 3785 | Unwelcome Guests | 8 | completed | 9952.5 | 10052.8 | 100.2 |
| 3765 | He's the Brains | 8 | completed | 10053.4 | 10259.5 | 206.2 |
| 3766 | They're Back! | 8 | completed | 10260.3 | 10323.8 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 10324.4 | 10393.3 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 10414.0 | 10472.6 | 58.5 |
| 4538 | Expensive Diet | 8 | completed | 10501.5 | 10652.7 | 151.3 |
| 3770 | Finish Him! | 8 | accepted | 10692.2 |  |  |
| 3771 | Disturbing Data | 8 | completed | 10780.5 | 10874.2 | 93.7 |
| 4714 | Miner Savior | 9 | completed | 10903.7 | 11016.3 | 112.6 |
| 5024 | Rotten Roan | 9 | completed | 11032.6 | 11091.2 | 58.6 |
| 3912 | Roan Killers | 9 | accepted | 11091.8 |  |  |
| 4764 | A Noble Deed | 9 | completed | 11288.0 | 11294.0 | 5.9 |
| 4780 | Sizing Up the Situation | 9 | completed | 11294.8 | 11301.0 | 6.2 |
| 5234 | Alerting the Judge | 9 | completed | 11301.6 | 11305.9 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 11306.8 | 11338.5 | 31.7 |
| 4789 | The Next Steps | 9 | completed | 11339.2 | 11367.9 | 28.6 |
| 4786 | An Explosive Disruption | 9 | completed | 11368.5 | 11410.1 | 41.6 |
| 4705 | Vigilante Justice | 9 | completed | 11410.7 | 11449.9 | 39.2 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 11453.0 | 11453.5 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 11454.1 | 11670.8 | 216.7 |
| 5021 | Fire and Forget | 9 | completed | 11685.2 | 11723.0 | 37.8 |
| 4109 | Stop the Drilling | 9 | completed | 11729.4 | 11777.6 | 48.2 |
| 7022 | Herbal Remedy | 9 | completed | 11779.0 | 11927.0 | 148.1 |
| 7357 | Trials of a Matria | 9 | completed | 11941.0 | 11953.0 | 12.0 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 11953.6 | 12065.8 | 112.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 12066.5 | 12128.1 | 61.6 |
| 7025 | Sylvan Test of Heart | 9 | completed | 12128.7 | 12352.8 | 224.1 |
| 8759 | Crowning Ceremony | 9 | completed | 12367.0 | 12381.6 | 14.7 |
| 6998 | Gargantuan Tale | 9 | completed | 12382.9 | 12432.4 | 49.5 |
| 6999 | Hijunga Defenses | 9 | completed | 12433.0 | 12672.3 | 239.3 |
| 7000 | Rowsdower at Stake | 9 | completed | 12672.9 | 12790.2 | 117.3 |
| 7002 | Breaking Free | 9 | completed | 12803.3 | 12908.6 | 105.3 |
| 7055 | Wayfarer's Passage | 9 | completed | 12952.4 | 12994.7 | 42.2 |
| 7003 | Swapping Troubles | 9 | completed | 13050.8 | 13126.2 | 75.3 |
| 7004 | Biting Back | 9 | completed | 13127.6 | 13361.0 | 233.3 |
| 7005 | Risky Riches | 9 | completed | 13386.1 | 13506.6 | 120.5 |
| 7006 | On to Sylvan Glade | 9 | completed | 13526.9 | 13572.7 | 45.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 13592.4 | 13624.8 | 32.4 |
| 6968 | Gather the Crew | 10 | completed | 13644.6 | 13796.4 | 151.8 |
| 6969 | Making Contact | 10 | completed | 13816.1 | 14003.8 | 187.7 |
| 6974 | Of Augmentation and Aggression | 10 | achieved | 14023.4 |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | activate [11251]; objective text: "Overload $m(creature=11251)"; progress 3/4 after 3 attempts (13 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 10037 Support Training: Tanking | the objective didn't advance in three tries | activate [70968]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| no_live_target | 3 | 3770  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13147] near their spawns in world 930 |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | kill [13147]; objective text: "Kill $(creature=13147)"; progress 0/1 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 3912 Roan Killers | the objective didn't advance in three tries | kill [20992]; objective text: "Kill $m(creature=20992)"; progress 0/4 after 3 attempts (0 s last) |  |

## Counters

- action_set_updates: 6
- activations: 256
- amps_taken: 8
- bags_equipped: 1
- bags_full: 14
- cast_refused_0x33: 144
- cast_refused_0xD: 16
- cast_refused_0xF: 105
- casts: 3977
- client_packets_received: 183643
- combat_log_entries: 6103
- creatures_avoided: 2
- csi_answered: 30
- deaths: 22
- equipped_upgrades: 13
- events_finished: 1
- events_joined: 1
- fight_notes: 11
- fight_seconds: 2164
- fight_secs_died: 67
- fight_secs_futile: 40
- fight_secs_goal: 12
- fight_secs_killed: 2045
- fights_died: 7
- fights_futile: 4
- fights_goal: 2
- fights_killed: 171
- fights_unfinished: 13
- group_quests_skipped: 7
- holdouts_ended: 3
- holocrypt_wakes: 15
- item_uses: 9
- items_discarded: 100
- items_sold: 55
- junk_deleted: 68
- kills: 171
- loot_granted: 378
- loot_offered: 381
- move_corrections: 1
- objective_attempts: 230
- path_missions_tried: 3
- position_resyncs: 148
- quest_abilities_granted: 12
- quest_abilities_removed: 12
- quest_ability_casts: 48
- quests_completed: 121
- repairs: 2
- retreats: 10
- server_warnings_by_tag: {'Challenge': 3, 'MoveCheck': 8, 'Quest': 2, 'Terrain': 3, 'ZoneMap': 4}
- spells_started: 10191
- teleports: 62
- time_combat_s: 2262
- time_dialog_s: 179
- time_housekeeping_s: 35
- time_loot_s: 147
- time_overhead_s: 589
- time_pump_s: 14302
- time_recover_s: 1830
- time_side_s: 28
- time_stuck_s: 147
- time_travel_s: 8431
- time_using_s: 950
- training_room_entries: 2
- turn_in_room_made: 0
- vacuums: 168
- xp_kill: 6484
- xp_kill_events: 191
- xp_other: 456
- xp_quest: 27540
- xp_rest_bonus: 0
- zone_changes: 253
