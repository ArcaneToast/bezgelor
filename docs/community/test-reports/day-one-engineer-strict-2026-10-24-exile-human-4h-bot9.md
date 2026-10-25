# Day one: engineer (Exile), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `973098ef` |
| Race | human |
| Start | veteran |
| Result | stopped, level 10 of 15 |
| Runtime | 14407.0 s (budget 14400 s) |
| Quests | 98 completed of 107 attempted |
| Deaths | 32 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.4 |
| 4 | 663.8 |
| 5 | 3547.4 |
| 6 | 5235.5 |
| 7 | 6614.5 |
| 8 | 8608.4 |
| 9 | 10740.8 |
| 10 | 13247.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 19.5 | 196.3 | 176.8 |
| 8961 | Wreckage Refuge | 3 | completed | 232.5 | 233.1 | 0.6 |
| 3667 | The Tower | 3 | completed | 245.0 | 252.4 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 253.0 | 354.3 | 101.3 |
| 10138 | Stormy Weather | 3 | completed | 371.1 | 371.6 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 405.9 | 406.4 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 426.9 | 427.4 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 428.0 | 663.8 | 235.8 |
| 3741 | Scattered Supplies | 4 | completed | 666.3 | 753.8 | 87.5 |
| 3886 | Fiery Distraction | 4 | achieved | 754.5 |  |  |
| 3797 | Securing the Area | 4 | completed | 942.3 | 1068.5 | 126.3 |
| 4526 | Spatial Anomaly | 4 | completed | 1073.4 | 1182.4 | 109.0 |
| 3712 | Final Farewell | 4 | completed | 1201.7 | 1202.3 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1203.0 | 1203.5 | 0.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1253.2 | 1253.7 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 1254.9 |  |  |
| 3781 | Captives of the Dominion | 5 | completed | 2243.8 | 2794.0 | 550.1 |
| 8962 | A Banner Day | 5 | completed | 2818.2 | 2837.8 | 19.6 |
| 6680 | Nature's Nightlight | 6 | completed | 3390.3 | 3547.4 | 157.2 |
| 9087 | Touring Woodhaven | 6 | completed | 3592.2 | 3626.7 | 34.4 |
| 8860 | The Protectors of Celestion | 6 | completed | 3644.8 | 7922.9 | 4278.0 |
| 6679 | Flower Brigade | 6 | completed | 3740.4 | 4083.5 | 343.1 |
| 6674 | Catch and Release | 6 | completed | 4130.5 | 4191.1 | 60.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 4205.4 | 4267.1 | 61.8 |
| 6671 | A Fiery Escape | 6 | achieved | 4271.8 |  |  |
| 6670 | Reclaiming Greenbough | 6 | completed | 4469.7 | 5011.7 | 542.0 |
| 6677 | Restoring the Balance | 6 | completed | 5017.1 | 5143.1 | 126.0 |
| 6678 | Dear to My Heart | 6 | completed | 5183.7 | 5192.1 | 8.3 |
| 4949 | Tree Hugger | 6 | completed | 5193.3 | 5215.4 | 22.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 5221.3 | 5235.5 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 5236.2 | 5293.9 | 57.8 |
| 3777 | By Leaps and Bounds | 6 | completed | 5294.7 | 5321.3 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 5326.5 | 5364.8 | 38.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5372.5 | 5378.5 | 6.0 |
| 10037 | Support Training: Tanking | 6 | accepted | 5382.3 |  |  |
| 10071 | Support Training: Tanking | 6 | completed | 5426.6 | 5456.9 | 30.3 |
| 4948 | Release the Hounds  | 6 | completed | 5458.1 | 5533.3 | 75.1 |
| 8953 | The Algoroc Accord | 6 | completed | 5559.1 | 5568.4 | 9.3 |
| 3780 | Deadstar Annihilation | 6 | completed | 5574.1 | 5917.6 | 343.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 5921.5 | 6340.3 | 418.8 |
| 4523 | Local Loftite Discoveries | 6 | completed | 6349.5 | 6376.9 | 27.4 |
| 5317 | An Eye for the Color | 6 | completed | 6391.7 | 6406.3 | 14.7 |
| 9164 | Touring Tremor Ridge | 6 | completed | 6422.6 | 6480.1 | 57.5 |
| 9452 | Venture into Algoroc! | 6 | completed | 6481.3 | 6482.6 | 1.3 |
| 4519 | Protostar SOS | 7 | completed | 6500.2 | 6558.4 | 58.2 |
| 4525 | Repairing the Core | 7 | completed | 6559.0 | 6614.3 | 55.3 |
| 4528 | Bots Can't Swim | 7 | completed | 6615.3 | 6696.9 | 81.6 |
| 4527 | Irradiated Creatures | 7 | completed | 6697.6 | 6812.9 | 115.3 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6816.5 | 6933.0 | 116.4 |
| 4536 | Yeti Extermination | 7 | completed | 6933.7 | 7049.3 | 115.6 |
| 4946 | Dragged Off.... | 7 | completed | 7058.2 | 7140.5 | 82.4 |
| 3792 | Trapped | 7 | completed | 7141.7 | 7220.7 | 79.0 |
| 4951 | Weapons of War | 7 | completed | 7226.6 | 7345.9 | 119.3 |
| 6619 | The Watcher's Way | 7 | completed | 7366.2 | 7455.2 | 89.0 |
| 6618 | Sanctuary Enshrined | 7 | completed | 7455.8 | 7545.0 | 89.2 |
| 6620 | Predators and Prey | 7 | completed | 7545.7 | 7984.2 | 438.6 |
| 6621 | Tools of the Trade | 7 | completed | 8007.8 | 8134.1 | 126.3 |
| 6625 | Flush the Ambush | 7 | completed | 8156.3 | 8416.9 | 260.6 |
| 6624 | Composing a Toxoid | 7 | completed | 8417.5 | 8607.6 | 190.1 |
| 6623 | Stitched Together | 7 | completed | 8610.7 | 8645.5 | 34.8 |
| 6628 | A Heralded Horn | 7 | completed | 8707.6 | 8858.9 | 151.2 |
| 6629 | Watcher's Warning | 7 | completed | 8859.5 | 9035.0 | 175.5 |
| 9025 | An Explorer's Delicacy | 7 | completed | 9063.4 | 9064.0 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 9065.2 | 9140.7 | 75.4 |
| 6797 | Tampered Signals | 8 | completed | 9144.9 | 9167.5 | 22.6 |
| 6622 | Preyfinder's Demise | 8 | accepted | 9168.1 |  |  |
| 6660 | Information Extraction | 8 | completed | 9182.5 | 9196.6 | 14.2 |
| 6661 | Moodie Necropsy | 8 | completed | 9197.2 | 9276.4 | 79.2 |
| 6662 | Grave Robbery | 8 | completed | 9277.0 | 9395.9 | 118.8 |
| 6663 | Relic Calling | 8 | completed | 9396.6 | 9528.0 | 131.4 |
| 6668 | Science Lesson | 8 | completed | 9534.7 | 9545.1 | 10.5 |
| 6666 | Bad Vibes | 8 | completed | 9547.8 | 9676.2 | 128.5 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 9690.4 | 9731.9 | 41.5 |
| 6667 | Moodoo Voodoo | 8 | accepted | 9732.5 |  |  |
| 6665 | Vegging Out | 8 | completed | 10170.9 | 10295.8 | 124.9 |
| 4971 | Marooned | 8 | completed | 10297.2 | 10310.2 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 10429.0 | 10517.0 | 88.0 |
| 4952 | DRED Reckoning | 8 | completed | 10517.6 | 10740.8 | 223.2 |
| 3785 | Unwelcome Guests | 8 | completed | 10741.5 | 10858.8 | 117.3 |
| 3765 | He's the Brains | 8 | completed | 10859.4 | 11048.4 | 189.0 |
| 3766 | They're Back! | 8 | completed | 11049.2 | 11112.7 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 11113.3 | 11182.2 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 11202.9 | 11261.5 | 58.6 |
| 4538 | Expensive Diet | 8 | completed | 11290.6 | 11432.4 | 141.8 |
| 3770 | Finish Him! | 8 | accepted | 11472.0 |  |  |
| 3771 | Disturbing Data | 8 | completed | 11560.4 | 11654.1 | 93.7 |
| 4714 | Miner Savior | 9 | completed | 11683.6 | 11781.1 | 97.4 |
| 5024 | Rotten Roan | 9 | completed | 11797.7 | 11856.3 | 58.6 |
| 3912 | Roan Killers | 9 | accepted | 11856.9 |  |  |
| 4764 | A Noble Deed | 9 | completed | 12812.9 | 12857.0 | 44.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 12876.7 | 12902.0 | 25.3 |
| 5234 | Alerting the Judge | 9 | completed | 12921.6 | 12944.9 | 23.3 |
| 4784 | The Justice Assembly | 9 | completed | 12964.8 | 13073.2 | 108.3 |
| 4789 | The Next Steps | 9 | completed | 13127.8 | 13156.4 | 28.6 |
| 4786 | An Explosive Disruption | 9 | completed | 13157.0 | 13198.7 | 41.6 |
| 4705 | Vigilante Justice | 9 | completed | 13199.3 | 13247.5 | 48.3 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 13250.8 | 13251.5 | 0.7 |
| 4713 | Medical Mishap | 9 | completed | 13252.5 | 13567.3 | 314.9 |
| 5021 | Fire and Forget | 9 | completed | 13600.8 | 13677.9 | 77.1 |
| 4109 | Stop the Drilling | 9 | completed | 13679.5 | 13747.4 | 68.0 |
| 7022 | Herbal Remedy | 9 | completed | 13749.0 | 13897.4 | 148.4 |
| 7357 | Trials of a Matria | 9 | completed | 13911.5 | 13923.8 | 12.4 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 13924.6 | 14038.0 | 113.4 |
| 7024 | Sylvan Test of Courage | 9 | completed | 14038.8 | 14146.4 | 107.6 |
| 7025 | Sylvan Test of Heart | 9 | completed | 14166.2 | 14343.3 | 177.1 |
| 8759 | Crowning Ceremony | 9 | completed | 14358.3 | 14373.3 | 15.0 |
| 6998 | Gargantuan Tale | 9 | achieved | 14374.7 |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3886 Fiery Distraction | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | activate [11251]; objective text: "Overload $m(creature=11251)"; progress 3/4 after 3 attempts (13 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 154 (Dominion Ultrabot (Northern Wilds, Camp Icefury)) joined but not finished in 4 minutes (units [12526]) |  |
| no_spawn | 1 |  | a creature the quest needs has no spawn in the world data | holdout 33: no beacon [11139] near {4643, -728, -5725} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| holdout_not_started | 1 |  | a holdout didn't start from its beacon | holdout 34: activating beacon 11141 sent no ServerPathSoldierHoldoutStatus |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| turn_in_refused | 1 | 6671 A Fiery Escape | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 10037 Support Training: Tanking | the objective didn't advance in three tries | activate [70968]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6622 Preyfinder's Demise | the objective didn't advance in three tries | kill [30331]; objective text: "Kill $(creature=30331)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 3/5 after 3 attempts (106 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| no_live_target | 3 | 3770  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13147] near their spawns in world 930 |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | kill [13147]; objective text: "Kill $(creature=13147)"; progress 0/1 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 3912 Roan Killers | the objective didn't advance in three tries | kill [20992]; objective text: "Kill $m(creature=20992)"; progress 0/4 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 46
- action_set_updates: 4
- activations: 226
- amps_taken: 0
- bags_equipped: 1
- bags_full: 17
- cast_refused_0x33: 41
- cast_refused_0xD: 38
- cast_refused_0xF: 8
- casts: 1680
- client_packets_received: 182936
- combat_log_entries: 7240
- creatures_avoided: 2
- csi_answered: 16
- deaths: 32
- equipped_upgrades: 11
- events_joined: 1
- events_timeout: 1
- fight_notes: 17
- fight_seconds: 2062
- fight_secs_died: 69
- fight_secs_futile: 60
- fight_secs_goal: 14
- fight_secs_killed: 1739
- fight_secs_timeout: 180
- fights_died: 8
- fights_futile: 6
- fights_goal: 2
- fights_killed: 152
- fights_timeout: 3
- fights_unfinished: 19
- group_quests_skipped: 7
- holdouts_ended: 1
- holocrypt_wakes: 23
- item_uses: 9
- items_discarded: 102
- items_sold: 36
- junk_deleted: 74
- kills: 152
- loot_granted: 337
- loot_offered: 350
- objective_attempts: 210
- path_missions_tried: 3
- position_resyncs: 12
- quest_abilities_granted: 15
- quest_abilities_removed: 9
- quest_ability_casts: 56
- quests_completed: 98
- repairs: 3
- retreats: 13
- server_warnings_by_tag: {'Ability': 47, 'Challenge': 5, 'MoveCheck': 10, 'Quest': 1, 'Terrain': 3, 'ZoneMap': 4}
- spells_started: 8453
- teleports: 51
- time_combat_s: 2149
- time_dialog_s: 290
- time_housekeeping_s: 36
- time_loot_s: 130
- time_overhead_s: 457
- time_pump_s: 14226
- time_recover_s: 2697
- time_side_s: 73
- time_stuck_s: 515
- time_travel_s: 7637
- time_using_s: 937
- training_room_entries: 2
- turn_in_room_made: 0
- vacuums: 151
- xp_kill: 5027
- xp_kill_events: 162
- xp_other: 274
- xp_quest: 21088
- xp_rest_bonus: 0
- zone_changes: 193
