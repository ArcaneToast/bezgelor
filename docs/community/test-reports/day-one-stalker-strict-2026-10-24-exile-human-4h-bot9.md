# Day one: stalker (Exile), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `973098ef` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 14460.5 s (budget 14400 s) |
| Quests | 116 completed of 124 attempted |
| Deaths | 24 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.3 |
| 4 | 652.8 |
| 5 | 2263.3 |
| 6 | 3561.1 |
| 7 | 4491.0 |
| 8 | 6299.9 |
| 9 | 9400.6 |
| 10 | 10977.7 |
| 11 | 12627.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 20.5 | 188.8 | 168.3 |
| 3667 | The Tower | 3 | completed | 189.3 | 196.7 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 197.3 | 295.4 | 98.1 |
| 8961 | Wreckage Refuge | 3 | completed | 312.1 | 312.6 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 329.4 | 330.0 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 364.4 | 364.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 385.3 | 385.9 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 386.5 | 652.8 | 266.3 |
| 3741 | Scattered Supplies | 4 | completed | 655.3 | 742.7 | 87.5 |
| 3886 | Fiery Distraction | 4 | achieved | 743.4 |  |  |
| 3797 | Securing the Area | 4 | completed | 931.3 | 1053.1 | 121.8 |
| 4526 | Spatial Anomaly | 4 | completed | 1058.1 | 1167.3 | 109.2 |
| 3712 | Final Farewell | 4 | completed | 1186.6 | 1187.2 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1187.9 | 1188.4 | 0.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1238.1 | 1238.6 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 1239.8 |  |  |
| 8962 | A Banner Day | 5 | completed | 1759.7 | 1760.2 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1779.5 | 2168.2 | 388.7 |
| 6680 | Nature's Nightlight | 6 | completed | 2622.6 | 2725.3 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 2770.3 | 2807.2 | 36.9 |
| 8860 | The Protectors of Celestion | 6 | completed | 2825.2 | 4491.0 | 1665.7 |
| 6679 | Flower Brigade | 6 | completed | 2920.8 | 3152.0 | 231.2 |
| 6674 | Catch and Release | 6 | completed | 3199.1 | 3259.7 | 60.7 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 3274.0 | 3335.8 | 61.8 |
| 6671 | A Fiery Escape | 6 | completed | 3340.5 | 3434.0 | 93.5 |
| 6670 | Reclaiming Greenbough | 6 | completed | 3453.6 | 3561.1 | 107.4 |
| 6672 | Greenbough Guardian | 6 | completed | 3561.7 | 3717.6 | 155.9 |
| 6673 | Firefighting | 6 | completed | 3718.2 | 3895.1 | 176.9 |
| 6805 | Journey to Woodhaven | 6 | completed | 3906.5 | 4057.2 | 150.7 |
| 10071 | Support Training: Tanking | 6 | completed | 4058.4 | 4086.7 | 28.3 |
| 6677 | Restoring the Balance | 6 | completed | 4091.7 | 4217.9 | 126.2 |
| 6678 | Dear to My Heart | 6 | completed | 4258.5 | 4266.9 | 8.4 |
| 4949 | Tree Hugger | 6 | completed | 4268.2 | 4279.0 | 10.8 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 4284.9 | 4299.1 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 4299.7 | 4357.5 | 57.8 |
| 3777 | By Leaps and Bounds | 6 | completed | 4358.1 | 4384.8 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 4390.1 | 4428.4 | 38.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4436.1 | 4442.5 | 6.4 |
| 10037 | Support Training: Tanking | 6 | accepted | 4446.5 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 4492.4 | 4493.6 | 1.2 |
| 5410 | Serve and Protect | 6 | completed | 4494.2 | 4509.2 | 15.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 4509.8 | 4718.6 | 208.8 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 4722.5 | 5009.5 | 287.0 |
| 8953 | The Algoroc Accord | 6 | completed | 5018.8 | 5027.7 | 8.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5035.5 | 5093.1 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5108.8 | 5136.3 | 27.5 |
| 5317 | An Eye for the Color | 6 | completed | 5151.1 | 5165.8 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 5207.9 | 5254.6 | 46.7 |
| 4519 | Protostar SOS | 7 | completed | 5286.1 | 5344.2 | 58.1 |
| 4525 | Repairing the Core | 7 | completed | 5344.9 | 5400.4 | 55.5 |
| 4528 | Bots Can't Swim | 7 | completed | 5401.2 | 5482.9 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 5483.6 | 5582.2 | 98.7 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 5585.8 | 5702.3 | 116.5 |
| 4536 | Yeti Extermination | 7 | completed | 5703.1 | 5810.3 | 107.2 |
| 4946 | Dragged Off.... | 7 | completed | 5819.2 | 5901.6 | 82.4 |
| 3792 | Trapped | 7 | completed | 5902.9 | 5974.3 | 71.5 |
| 4951 | Weapons of War | 7 | completed | 5980.2 | 6100.1 | 119.9 |
| 6619 | The Watcher's Way | 7 | completed | 6120.4 | 6209.6 | 89.2 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6210.3 | 6299.9 | 89.6 |
| 6620 | Predators and Prey | 7 | accepted | 6300.6 |  |  |
| 6623 | Stitched Together | 7 | completed | 6521.5 | 6556.5 | 35.0 |
| 6625 | Flush the Ambush | 7 | completed | 6559.0 | 6727.4 | 168.4 |
| 6624 | Composing a Toxoid | 7 | completed | 6728.3 | 6868.4 | 140.1 |
| 6621 | Tools of the Trade | 7 | completed | 6891.7 | 7018.3 | 126.5 |
| 6628 | A Heralded Horn | 7 | completed | 7061.7 | 7209.2 | 147.5 |
| 6629 | Watcher's Warning | 7 | completed | 7209.9 | 7387.1 | 177.2 |
| 9025 | An Explorer's Delicacy | 7 | completed | 7415.6 | 7416.2 | 0.6 |
| 6667 | Moodoo Voodoo | 8 | accepted | 7417.5 |  |  |
| 6666 | Bad Vibes | 8 | completed | 7924.3 | 8052.3 | 128.0 |
| 6668 | Science Lesson | 8 | completed | 8055.3 | 8065.8 | 10.5 |
| 6660 | Information Extraction | 8 | completed | 8072.7 | 8086.6 | 13.9 |
| 6661 | Moodie Necropsy | 8 | completed | 8087.2 | 8168.3 | 81.1 |
| 6662 | Grave Robbery | 8 | completed | 8169.0 | 8306.8 | 137.9 |
| 6663 | Relic Calling | 8 | completed | 8307.6 | 8429.4 | 121.8 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 8451.7 | 8493.2 | 41.5 |
| 6665 | Vegging Out | 8 | completed | 8504.6 | 8746.7 | 242.1 |
| 4971 | Marooned | 8 | completed | 8748.1 | 8761.1 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 8879.8 | 9091.4 | 211.6 |
| 4952 | DRED Reckoning | 8 | completed | 9092.0 | 9454.6 | 362.7 |
| 3785 | Unwelcome Guests | 8 | completed | 9455.4 | 9532.4 | 77.1 |
| 3765 | He's the Brains | 8 | completed | 9533.1 | 9726.1 | 193.1 |
| 3766 | They're Back! | 8 | completed | 9727.1 | 9790.7 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 9791.4 | 9860.3 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 9881.0 | 9960.3 | 79.2 |
| 4538 | Expensive Diet | 8 | completed | 9989.2 | 10099.1 | 109.9 |
| 3770 | Finish Him! | 8 | accepted | 10138.6 |  |  |
| 3771 | Disturbing Data | 8 | completed | 10227.5 | 10340.6 | 113.1 |
| 4714 | Miner Savior | 9 | completed | 10370.1 | 10449.8 | 79.7 |
| 5024 | Rotten Roan | 9 | completed | 10466.4 | 10525.1 | 58.7 |
| 3912 | Roan Killers | 9 | accepted | 10525.7 |  |  |
| 4109 | Stop the Drilling | 9 | completed | 10734.6 | 10783.1 | 48.4 |
| 4764 | A Noble Deed | 9 | completed | 10855.1 | 10861.4 | 6.3 |
| 4780 | Sizing Up the Situation | 9 | completed | 10862.0 | 10868.3 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 10868.9 | 10873.2 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 10874.1 | 10905.9 | 31.8 |
| 4789 | The Next Steps | 9 | completed | 10906.6 | 10935.3 | 28.6 |
| 4786 | An Explosive Disruption | 9 | completed | 10935.9 | 10977.7 | 41.7 |
| 4705 | Vigilante Justice | 9 | completed | 10978.5 | 11007.5 | 29.0 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 11010.6 | 11011.2 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 11011.8 | 11155.2 | 143.3 |
| 5021 | Fire and Forget | 9 | completed | 11173.6 | 11211.4 | 37.8 |
| 7022 | Herbal Remedy | 9 | completed | 11217.9 | 11366.0 | 148.1 |
| 7357 | Trials of a Matria | 9 | completed | 11379.9 | 11392.0 | 12.0 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 11392.6 | 11505.0 | 112.4 |
| 7024 | Sylvan Test of Courage | 9 | completed | 11505.7 | 11550.0 | 44.3 |
| 7025 | Sylvan Test of Heart | 9 | completed | 11550.6 | 11753.7 | 203.1 |
| 8759 | Crowning Ceremony | 9 | completed | 11768.5 | 11783.1 | 14.7 |
| 6998 | Gargantuan Tale | 9 | completed | 11784.4 | 11834.0 | 49.6 |
| 6999 | Hijunga Defenses | 9 | completed | 11834.6 | 11996.1 | 161.5 |
| 7000 | Rowsdower at Stake | 9 | completed | 11996.8 | 12114.4 | 117.6 |
| 7002 | Breaking Free | 9 | completed | 12127.4 | 12232.9 | 105.5 |
| 7003 | Swapping Troubles | 9 | completed | 12289.0 | 12364.4 | 75.4 |
| 7004 | Biting Back | 9 | completed | 12365.9 | 12477.4 | 111.5 |
| 7005 | Risky Riches | 9 | completed | 12502.5 | 12604.2 | 101.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 12605.5 | 12613.4 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 12614.0 | 12627.4 | 13.4 |
| 6968 | Gather the Crew | 10 | completed | 12628.4 | 12685.2 | 56.8 |
| 6969 | Making Contact | 10 | completed | 12685.8 | 12740.5 | 54.6 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 12741.1 | 12862.2 | 121.1 |
| 6970 | Follow the Data | 10 | completed | 12862.9 | 12971.2 | 108.3 |
| 6971 | A Taste of Augmentation | 10 | completed | 12972.0 | 13070.8 | 98.8 |
| 6972 | Caretaker Showdown | 10 | completed | 13071.5 | 13205.4 | 133.9 |
| 6973 | Careful Pickings | 10 | completed | 13208.2 | 13267.5 | 59.4 |
| 6975 | GOOPed! | 10 | accepted | 13282.9 |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3886 Fiery Distraction | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | activate [11251]; objective text: "Overload $m(creature=11251)"; progress 3/4 after 3 attempts (186 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 10037 Support Training: Tanking | the objective didn't advance in three tries | activate [70968]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6620 Predators and Prey | the objective didn't advance in three tries | activate [30762]; objective text: "Open $m(creature=30762)"; progress 3/4 after 3 attempts (16 s last) |  |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 1/5 after 3 attempts (106 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| no_live_target | 3 | 3770  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13147] near their spawns in world 930 |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | kill [13147]; objective text: "Kill $(creature=13147)"; progress 0/1 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 3912 Roan Killers | the objective didn't advance in three tries | kill [20992]; objective text: "Kill $m(creature=20992)"; progress 2/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 8/10 after 3 attempts (130 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| server_alert | 1 |  | the server raised an alert | [Alert] zone 22/1: no tick for 20 s |  |
| server_alert | 1 |  | the server raised an alert | [Alert] zone 426/1: no tick for 20 s |  |
| server_alert | 1 |  | the server raised an alert | [Alert] zone 51/1: no tick for 20 s | [#93](https://github.com/jrimmer/bezgelor/issues/93) |

## Counters

- action_set_in_combat: 1
- action_set_updates: 6
- activations: 268
- amps_taken: 8
- bags_equipped: 1
- bags_full: 18
- cast_refused_0x35: 139
- cast_refused_0xB6: 54
- cast_refused_0xD: 6
- cast_refused_0xF: 44
- casts: 2486
- client_packets_received: 182828
- combat_log_entries: 7318
- csi_answered: 30
- deaths: 24
- equipped_upgrades: 12
- events_finished: 1
- events_joined: 1
- fight_notes: 10
- fight_seconds: 1395
- fight_secs_died: 17
- fight_secs_futile: 74
- fight_secs_goal: 12
- fight_secs_killed: 1292
- fights_died: 3
- fights_futile: 7
- fights_goal: 2
- fights_killed: 191
- fights_unfinished: 12
- group_quests_skipped: 7
- holdouts_ended: 3
- holocrypt_wakes: 11
- item_uses: 9
- items_discarded: 117
- items_sold: 30
- junk_deleted: 83
- kills: 191
- loot_granted: 396
- loot_offered: 408
- move_corrections: 1
- objective_attempts: 250
- path_missions_completed: 1
- path_missions_tried: 3
- position_resyncs: 14
- quest_abilities_granted: 20
- quest_abilities_removed: 11
- quest_ability_casts: 224
- quests_completed: 116
- repairs: 4
- retreats: 4
- server_warnings_by_tag: {'Ability': 1, 'Alert': 3, 'Challenge': 5, 'MoveCheck': 8, 'Quest': 76, 'Terrain': 3, 'ZoneMap': 4, 'untagged': 1}
- spells_started: 7114
- teleports: 55
- time_combat_s: 1512
- time_dialog_s: 418
- time_housekeeping_s: 33
- time_loot_s: 161
- time_overhead_s: 1454
- time_pump_s: 14238
- time_recover_s: 1128
- time_side_s: 44
- time_stuck_s: 797
- time_travel_s: 8724
- time_using_s: 985
- training_room_entries: 2
- turn_in_room_made: 0
- vacuums: 187
- xp_kill: 6417
- xp_kill_events: 198
- xp_other: 532
- xp_quest: 28188
- xp_rest_bonus: 0
- zone_changes: 227
