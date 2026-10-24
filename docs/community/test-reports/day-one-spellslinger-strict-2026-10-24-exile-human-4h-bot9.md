# Day one: spellslinger (Exile), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `973098ef` |
| Race | human |
| Start | veteran |
| Result | stopped, level 10 of 15 |
| Runtime | 14460.4 s (budget 14400 s) |
| Quests | 103 completed of 112 attempted |
| Deaths | 48 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.1 |
| 4 | 860.7 |
| 5 | 4550.8 |
| 6 | 5548.9 |
| 7 | 7038.8 |
| 8 | 9468.0 |
| 9 | 11786.6 |
| 10 | 13004.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 19.1 | 201.6 | 182.5 |
| 3667 | The Tower | 3 | completed | 202.3 | 209.5 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 210.1 | 337.5 | 127.4 |
| 8961 | Wreckage Refuge | 3 | completed | 354.0 | 354.6 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 371.3 | 371.9 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 406.3 | 406.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 427.3 | 427.8 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 428.4 | 860.7 | 432.3 |
| 3741 | Scattered Supplies | 4 | completed | 863.2 | 950.7 | 87.5 |
| 3886 | Fiery Distraction | 4 | achieved | 951.4 |  |  |
| 3797 | Securing the Area | 4 | completed | 1139.3 | 1341.9 | 202.6 |
| 4526 | Spatial Anomaly | 4 | completed | 1346.9 | 1455.9 | 109.0 |
| 3712 | Final Farewell | 4 | completed | 1475.2 | 1475.8 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1476.5 | 1477.0 | 0.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1526.7 | 1527.2 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 1528.4 |  |  |
| 3781 | Captives of the Dominion | 5 | completed | 2498.9 | 2954.9 | 456.0 |
| 6680 | Nature's Nightlight | 6 | completed | 3504.1 | 3606.8 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 3651.5 | 3689.2 | 37.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 3707.3 | 8474.5 | 4767.2 |
| 6679 | Flower Brigade | 6 | completed | 3802.8 | 4550.6 | 747.8 |
| 6674 | Catch and Release | 6 | completed | 4597.7 | 4658.3 | 60.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 4673.0 | 4734.8 | 61.8 |
| 6671 | A Fiery Escape | 6 | achieved | 4739.4 |  |  |
| 6670 | Reclaiming Greenbough | 6 | completed | 4937.4 | 5191.1 | 253.6 |
| 6677 | Restoring the Balance | 6 | completed | 5197.3 | 5323.2 | 126.0 |
| 6678 | Dear to My Heart | 6 | completed | 5364.6 | 5373.0 | 8.3 |
| 4949 | Tree Hugger | 6 | completed | 5374.2 | 5399.4 | 25.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 5405.3 | 5419.5 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 5420.1 | 5478.2 | 58.2 |
| 3777 | By Leaps and Bounds | 6 | completed | 5478.8 | 5505.5 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 5510.6 | 5548.9 | 38.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5556.6 | 5562.3 | 5.7 |
| 10073 | Support Training: Healing | 6 | accepted | 5565.8 |  |  |
| 10072 | Support Training: Healing | 6 | accepted | 5579.3 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 5593.0 | 5594.2 | 1.2 |
| 5410 | Serve and Protect | 6 | completed | 5594.8 | 5609.7 | 15.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 5610.3 | 5821.6 | 211.3 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 5825.5 | 6294.1 | 468.6 |
| 8953 | The Algoroc Accord | 6 | completed | 6316.2 | 6342.1 | 25.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 6349.9 | 6407.5 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 6423.2 | 6450.7 | 27.5 |
| 5317 | An Eye for the Color | 6 | completed | 6465.5 | 6480.2 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 6522.3 | 6569.0 | 46.7 |
| 4519 | Protostar SOS | 7 | completed | 6591.0 | 6648.9 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 6649.5 | 6704.8 | 55.3 |
| 4528 | Bots Can't Swim | 7 | completed | 6705.6 | 6787.2 | 81.6 |
| 4527 | Irradiated Creatures | 7 | completed | 6787.8 | 6918.3 | 130.5 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6922.0 | 7038.5 | 116.5 |
| 4536 | Yeti Extermination | 7 | completed | 7039.5 | 7150.0 | 110.5 |
| 4946 | Dragged Off.... | 7 | completed | 7158.9 | 7241.3 | 82.4 |
| 3792 | Trapped | 7 | completed | 7242.5 | 7336.4 | 93.9 |
| 4951 | Weapons of War | 7 | completed | 7342.2 | 7461.8 | 119.6 |
| 6619 | The Watcher's Way | 7 | completed | 7463.1 | 7552.1 | 89.0 |
| 6618 | Sanctuary Enshrined | 7 | completed | 7552.7 | 7641.9 | 89.2 |
| 6620 | Predators and Prey | 7 | completed | 7642.6 | 8507.5 | 865.0 |
| 6621 | Tools of the Trade | 7 | completed | 8511.7 | 8638.0 | 126.3 |
| 6625 | Flush the Ambush | 7 | completed | 8660.2 | 8878.6 | 218.4 |
| 6624 | Composing a Toxoid | 7 | completed | 8879.2 | 9214.7 | 335.5 |
| 6623 | Stitched Together | 7 | completed | 9217.8 | 9252.5 | 34.8 |
| 6628 | A Heralded Horn | 7 | completed | 9314.5 | 9468.0 | 153.4 |
| 6629 | Watcher's Warning | 7 | completed | 9468.6 | 9689.7 | 221.2 |
| 9025 | An Explorer's Delicacy | 7 | completed | 9718.2 | 9718.7 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 9720.0 | 9864.6 | 144.7 |
| 6797 | Tampered Signals | 8 | completed | 9868.8 | 9891.4 | 22.6 |
| 6622 | Preyfinder's Demise | 8 | completed | 9892.0 | 9917.8 | 25.8 |
| 6659 | A Visit to the Doctor | 8 | completed | 9944.2 | 9945.4 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 9946.0 | 9960.1 | 14.1 |
| 6661 | Moodie Necropsy | 8 | completed | 9960.7 | 10039.2 | 78.5 |
| 6662 | Grave Robbery | 8 | completed | 10039.8 | 10158.7 | 118.9 |
| 6663 | Relic Calling | 8 | completed | 10159.6 | 10284.0 | 124.4 |
| 6668 | Science Lesson | 8 | completed | 10290.9 | 10301.3 | 10.5 |
| 6666 | Bad Vibes | 8 | completed | 10304.0 | 10432.4 | 128.5 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 10446.6 | 10488.1 | 41.5 |
| 6667 | Moodoo Voodoo | 8 | accepted | 10488.7 |  |  |
| 6665 | Vegging Out | 8 | completed | 10977.8 | 11097.3 | 119.5 |
| 4971 | Marooned | 8 | completed | 11098.7 | 11111.7 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 11230.4 | 11318.4 | 88.0 |
| 4952 | DRED Reckoning | 8 | accepted | 11319.1 |  |  |
| 3771 | Disturbing Data | 8 | completed | 11484.0 | 11581.6 | 97.6 |
| 3785 | Unwelcome Guests | 8 | completed | 11582.3 | 11707.0 | 124.7 |
| 3765 | He's the Brains | 8 | accepted | 11707.6 |  |  |
| 3769 | Up, Up, and Away | 8 | completed | 11866.6 | 11925.3 | 58.6 |
| 4538 | Expensive Diet | 8 | completed | 11954.2 | 12092.7 | 138.5 |
| 3782 | Dead Silence | 8 | completed | 12132.3 | 12201.2 | 68.9 |
| 4714 | Miner Savior | 9 | completed | 12230.1 | 12332.5 | 102.3 |
| 5024 | Rotten Roan | 9 | completed | 12349.1 | 12407.7 | 58.6 |
| 3912 | Roan Killers | 9 | completed | 12408.3 | 12662.2 | 253.9 |
| 4764 | A Noble Deed | 9 | completed | 12669.4 | 12675.5 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 12676.1 | 12682.3 | 6.2 |
| 5234 | Alerting the Judge | 9 | completed | 12682.9 | 12687.2 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 12688.1 | 12720.0 | 31.8 |
| 4789 | The Next Steps | 9 | completed | 12720.7 | 12749.4 | 28.6 |
| 4786 | An Explosive Disruption | 9 | completed | 12750.0 | 12791.6 | 41.6 |
| 4705 | Vigilante Justice | 9 | completed | 12792.3 | 12827.7 | 35.3 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 12830.7 | 12831.3 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 12831.9 | 13020.5 | 188.6 |
| 5021 | Fire and Forget | 9 | completed | 13035.1 | 13073.0 | 37.8 |
| 4109 | Stop the Drilling | 9 | completed | 13079.4 | 13127.6 | 48.3 |
| 7022 | Herbal Remedy | 9 | completed | 13129.0 | 13277.1 | 148.1 |
| 7357 | Trials of a Matria | 9 | completed | 13291.1 | 13303.1 | 12.0 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 13303.7 | 13416.0 | 112.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 13416.6 | 13479.3 | 62.7 |
| 7025 | Sylvan Test of Heart | 9 | completed | 13480.0 | 13567.1 | 87.1 |
| 8759 | Crowning Ceremony | 9 | completed | 13581.4 | 13596.1 | 14.7 |
| 6998 | Gargantuan Tale | 9 | completed | 13597.4 | 13647.0 | 49.5 |
| 6999 | Hijunga Defenses | 9 | completed | 13647.6 | 13904.6 | 257.0 |
| 7000 | Rowsdower at Stake | 9 | completed | 13905.3 | 14022.7 | 117.4 |
| 7002 | Breaking Free | 9 | completed | 14035.6 | 14141.0 | 105.3 |
| 7055 | Wayfarer's Passage | 9 | completed | 14184.6 | 14226.9 | 42.3 |
| 7003 | Swapping Troubles | 9 | completed | 14283.0 | 14358.4 | 75.4 |
| 7004 | Biting Back | 9 | accepted | 14359.9 |  |  |
| 8962 | A Banner Day | 5 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3886 Fiery Distraction | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | activate [11251]; objective text: "Overload $m(creature=11251)"; progress 3/4 after 3 attempts (13 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | kill [17075, 12516, 11950, 11951, 11953, 12525, 14119, 36507]; objective text: "Kill Dominion forces"; progress 0/1000 after 3 attempts (245 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 8962 A Banner Day | the server didn't accept the quest | no ServerQuestStateChange Accepted from Lone Flower (50977) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 154 (Dominion Ultrabot (Northern Wilds, Camp Icefury)) joined but not finished in 4 minutes (units [12526]) |  |
| no_spawn | 1 |  | a creature the quest needs has no spawn in the world data | holdout 33: no beacon [11139] near {4643, -728, -5725} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| turn_in_refused | 1 | 6671 A Fiery Escape | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| no_heal | 8 |  |  | no healing ability in the action set [27638, 20684, 20325, 20718, 30666] |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 2/5 after 3 attempts (110 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18957]; objective text: "Kill $(creature=18957)"; progress 0/1 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3765 He's the Brains | the objective didn't advance in three tries | kill [21278]; objective text: "Kill Dominion $m(creature=21278)"; progress 0/4 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |

## Counters

- action_set_dead_retry: 2
- action_set_in_combat: 3
- action_set_updates: 5
- activations: 245
- amps_taken: 7
- bags_equipped: 1
- bags_full: 12
- cast_refused_0xD: 1
- cast_refused_0xF: 8
- casts: 2234
- client_packets_received: 196822
- combat_log_entries: 8998
- creatures_avoided: 10
- csi_answered: 26
- deaths: 48
- equipped_upgrades: 13
- events_joined: 1
- events_timeout: 1
- fight_notes: 40
- fight_seconds: 2647
- fight_secs_died: 137
- fight_secs_futile: 320
- fight_secs_killed: 2190
- fights_died: 22
- fights_futile: 20
- fights_killed: 146
- fights_unfinished: 42
- group_quests_skipped: 7
- heals_cast: 95
- holdouts_ended: 2
- holocrypt_wakes: 34
- item_uses: 9
- items_discarded: 90
- items_sold: 46
- junk_deleted: 62
- kills: 146
- loot_granted: 333
- loot_offered: 340
- objective_attempts: 217
- path_missions_tried: 3
- position_resyncs: 13
- quest_abilities_granted: 14
- quest_abilities_removed: 9
- quest_ability_casts: 65
- quests_completed: 103
- repairs: 4
- rest_heals: 38
- retreats: 25
- server_warnings_by_tag: {'Ability': 5, 'Challenge': 17, 'MoveCheck': 10, 'Quest': 1, 'Terrain': 2, 'ZoneMap': 3}
- shields_cast: 9
- spells_started: 11406
- teleports: 82
- time_combat_s: 2744
- time_dialog_s: 386
- time_housekeeping_s: 31
- time_loot_s: 126
- time_overhead_s: 505
- time_pump_s: 14293
- time_recover_s: 1944
- time_side_s: 111
- time_stuck_s: 1342
- time_travel_s: 7661
- time_using_s: 952
- training_room_entries: 2
- turn_in_room_made: 0
- vacuums: 147
- xp_kill: 5513
- xp_kill_events: 162
- xp_other: 76
- xp_quest: 23594
- xp_rest_bonus: 0
- zone_changes: 233
