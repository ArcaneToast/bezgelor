# Day one: spellslinger (Exile), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `b3095e60` |
| Race | human |
| Start | veteran |
| Result | stopped, level 13 of 15 |
| Runtime | 28850.1 s (budget 28800 s) |
| Quests | 136 completed of 149 attempted |
| Deaths | 96 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.7 |
| 4 | 726.8 |
| 5 | 4550.5 |
| 6 | 5687.2 |
| 7 | 7898.8 |
| 8 | 10763.2 |
| 9 | 13953.7 |
| 10 | 16342.5 |
| 11 | 18828.8 |
| 12 | 22568.6 |
| 13 | 25798.2 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 18.8 | 202.3 | 183.6 |
| 3667 | The Tower | 3 | completed | 203.0 | 210.3 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 210.9 | 339.2 | 128.3 |
| 8961 | Wreckage Refuge | 3 | completed | 355.7 | 356.2 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 373.0 | 373.6 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 408.0 | 408.5 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 428.9 | 429.5 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 430.1 | 726.8 | 296.8 |
| 3741 | Scattered Supplies | 4 | completed | 729.3 | 840.1 | 110.8 |
| 3886 | Fiery Distraction | 4 | accepted | 840.9 |  |  |
| 3712 | Final Farewell | 4 | completed | 1042.2 | 1042.7 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1043.3 | 1043.9 | 0.6 |
| 4526 | Spatial Anomaly | 4 | completed | 1063.5 | 1172.0 | 108.5 |
| 3797 | Securing the Area | 4 | completed | 1176.9 | 1351.8 | 174.9 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1388.4 | 1388.9 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 1390.1 |  |  |
| 8962 | A Banner Day | 5 | completed | 2412.2 | 2412.8 | 0.6 |
| 3781 | Captives of the Dominion | 5 | achieved | 2432.5 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 3802.5 | 3905.2 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 3949.9 | 3986.7 | 36.8 |
| 8860 | The Protectors of Celestion | 6 | completed | 4004.6 | 6945.3 | 2940.7 |
| 6679 | Flower Brigade | 6 | completed | 4100.1 | 4673.1 | 573.0 |
| 6674 | Catch and Release | 6 | completed | 4719.8 | 4854.3 | 134.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 4869.0 | 4945.4 | 76.5 |
| 6671 | A Fiery Escape | 6 | completed | 4950.1 | 5071.2 | 121.1 |
| 6670 | Reclaiming Greenbough | 6 | completed | 5071.8 | 5270.6 | 198.9 |
| 6672 | Greenbough Guardian | 6 | completed | 5271.2 | 5482.3 | 211.1 |
| 6673 | Firefighting | 6 | completed | 5482.9 | 5687.2 | 204.3 |
| 6805 | Journey to Woodhaven | 6 | completed | 5688.0 | 5838.6 | 150.6 |
| 10072 | Support Training: Healing | 6 | completed | 5839.8 | 5902.2 | 62.4 |
| 6677 | Restoring the Balance | 6 | completed | 5907.2 | 6113.3 | 206.1 |
| 6678 | Dear to My Heart | 6 | completed | 6153.9 | 6181.0 | 27.0 |
| 4949 | Tree Hugger | 6 | completed | 6182.2 | 6208.9 | 26.8 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 6214.8 | 6229.0 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 6229.6 | 6287.5 | 57.9 |
| 3777 | By Leaps and Bounds | 6 | completed | 6288.2 | 6314.8 | 26.6 |
| 4544 | Sweep and Clear | 6 | completed | 6320.0 | 6358.4 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6366.0 | 6370.5 | 4.5 |
| 10073 | Support Training: Healing | 6 | accepted | 6374.1 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 7034.7 | 7155.2 | 120.4 |
| 5410 | Serve and Protect | 6 | completed | 7155.8 | 7170.7 | 14.9 |
| 3780 | Deadstar Annihilation | 6 | completed | 7171.3 | 7898.8 | 727.5 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 7902.8 | 8481.5 | 578.7 |
| 8953 | The Algoroc Accord | 6 | completed | 8491.1 | 8499.9 | 8.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 8507.7 | 8565.3 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 8581.1 | 8608.6 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 8623.4 | 8638.1 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 8680.2 | 8726.9 | 46.7 |
| 4519 | Protostar SOS | 7 | completed | 8749.1 | 8807.0 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 8807.6 | 8861.1 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 8862.1 | 8943.8 | 81.8 |
| 4527 | Irradiated Creatures | 7 | completed | 8944.4 | 9101.6 | 157.2 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 9105.2 | 9404.2 | 299.0 |
| 4536 | Yeti Extermination | 7 | completed | 9405.1 | 9536.0 | 130.9 |
| 4946 | Dragged Off.... | 7 | completed | 9544.9 | 9627.5 | 82.7 |
| 3792 | Trapped | 7 | completed | 9628.8 | 9750.3 | 121.5 |
| 4951 | Weapons of War | 7 | completed | 9756.1 | 9984.1 | 227.9 |
| 6619 | The Watcher's Way | 7 | completed | 9985.3 | 10074.4 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 10075.1 | 10164.4 | 89.4 |
| 6620 | Predators and Prey | 7 | completed | 10165.0 | 10759.3 | 594.3 |
| 6621 | Tools of the Trade | 7 | achieved | 10763.8 |  |  |
| 9025 | An Explorer's Delicacy | 7 | completed | 11154.8 | 11155.4 | 0.6 |
| 6628 | A Heralded Horn | 7 | completed | 11183.4 | 11339.6 | 156.2 |
| 6629 | Watcher's Warning | 7 | completed | 11340.2 | 11563.6 | 223.4 |
| 6623 | Stitched Together | 7 | completed | 11620.5 | 11692.1 | 71.6 |
| 6625 | Flush the Ambush | 7 | completed | 11699.6 | 12019.0 | 319.4 |
| 6624 | Composing a Toxoid | 7 | completed | 12019.6 | 12401.9 | 382.2 |
| 6667 | Moodoo Voodoo | 8 | completed | 12450.0 | 12998.2 | 548.2 |
| 6666 | Bad Vibes | 8 | completed | 13013.5 | 13141.5 | 128.0 |
| 6668 | Science Lesson | 8 | completed | 13144.5 | 13155.1 | 10.6 |
| 6660 | Information Extraction | 8 | completed | 13162.0 | 13176.1 | 14.1 |
| 6661 | Moodie Necropsy | 8 | completed | 13176.7 | 13345.5 | 168.8 |
| 6662 | Grave Robbery | 8 | completed | 13346.1 | 13698.1 | 352.0 |
| 6663 | Relic Calling | 8 | completed | 13699.1 | 13829.7 | 130.7 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 13852.2 | 13953.6 | 101.4 |
| 6665 | Vegging Out | 8 | completed | 13965.3 | 14086.9 | 121.6 |
| 4971 | Marooned | 8 | completed | 14088.3 | 14101.3 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 14220.1 | 14379.6 | 159.6 |
| 4952 | DRED Reckoning | 8 | completed | 14380.5 | 14482.3 | 101.8 |
| 3785 | Unwelcome Guests | 8 | completed | 14483.0 | 14630.0 | 147.0 |
| 3765 | He's the Brains | 8 | completed | 14630.6 | 14877.6 | 246.9 |
| 3766 | They're Back! | 8 | completed | 14878.4 | 14941.9 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 14942.5 | 15011.4 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 15032.2 | 15127.9 | 95.7 |
| 4538 | Expensive Diet | 8 | completed | 15157.1 | 15337.1 | 180.0 |
| 3770 | Finish Him! | 8 | accepted | 15376.7 |  |  |
| 3771 | Disturbing Data | 8 | completed | 15474.3 | 15617.4 | 143.2 |
| 4714 | Miner Savior | 9 | completed | 15647.0 | 15756.9 | 109.9 |
| 5024 | Rotten Roan | 9 | completed | 15773.6 | 15832.5 | 58.9 |
| 3912 | Roan Killers | 9 | completed | 15833.1 | 16342.4 | 509.3 |
| 4764 | A Noble Deed | 9 | completed | 16349.4 | 16355.6 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 16356.2 | 16362.5 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 16363.2 | 16367.6 | 4.4 |
| 4784 | The Justice Assembly | 9 | accepted | 16368.3 |  |  |
| 4109 | Stop the Drilling | 9 | completed | 16410.7 | 16518.9 | 108.1 |
| 7022 | Herbal Remedy | 9 | completed | 16745.9 | 16894.3 | 148.4 |
| 7357 | Trials of a Matria | 9 | completed | 16908.4 | 16920.5 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 16921.2 | 17016.9 | 95.7 |
| 7024 | Sylvan Test of Courage | 9 | completed | 17017.6 | 17083.4 | 65.9 |
| 7025 | Sylvan Test of Heart | 9 | accepted | 17084.1 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 17516.1 | 17561.0 | 44.9 |
| 6999 | Hijunga Defenses | 9 | completed | 17562.5 | 17850.2 | 287.7 |
| 7000 | Rowsdower at Stake | 9 | completed | 17850.8 | 17968.3 | 117.5 |
| 7002 | Breaking Free | 9 | completed | 17981.3 | 18126.2 | 144.9 |
| 7003 | Swapping Troubles | 9 | completed | 18182.3 | 18258.0 | 75.8 |
| 7004 | Biting Back | 9 | completed | 18259.8 | 18460.9 | 201.1 |
| 7005 | Risky Riches | 9 | completed | 18486.3 | 18629.7 | 143.4 |
| 7006 | On to Sylvan Glade | 9 | completed | 18631.8 | 18639.8 | 8.0 |
| 6968 | Gather the Crew | 10 | completed | 18653.1 | 18707.2 | 54.1 |
| 6969 | Making Contact | 10 | accepted | 18707.9 |  |  |
| 8813 | In Memory | 10 | completed | 18756.2 | 18768.9 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 18810.6 | 18811.2 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 18830.3 | 19218.7 | 388.4 |
| 4723 | Thieving Skeech | 10 | completed | 19229.5 | 19469.9 | 240.4 |
| 3927 | The War On Slush | 10 | completed | 19519.7 | 19888.1 | 368.4 |
| 3925 | Slushed Away | 10 | completed | 19888.8 | 20259.9 | 371.1 |
| 8857 | Crushing the Crowes | 10 | completed | 20260.8 | 20261.4 | 0.6 |
| 4711 | Prohibition | 10 | completed | 20273.2 | 20320.6 | 47.4 |
| 4718 | Rummage for Clues | 10 | completed | 20333.2 | 20430.7 | 97.6 |
| 5408 | A Grim Inquisition | 11 | completed | 20448.8 | 21156.5 | 707.7 |
| 4737 | Freedom at Any Cost | 11 | completed | 21157.3 | 21318.8 | 161.5 |
| 4741 | Breakout | 11 | completed | 21319.5 | 21593.9 | 274.4 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 21613.6 | 21792.5 | 178.9 |
| 4743 | Fiery Vengeance | 11 | completed | 21813.5 | 22031.8 | 218.3 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 22068.0 | 22203.8 | 135.8 |
| 7617 | Rockridge Rascals | 11 | completed | 22205.1 | 22292.3 | 87.2 |
| 7618 | Small But Effective | 11 | completed | 22292.9 | 22297.7 | 4.7 |
| 7627 | Cat Burglary | 11 | completed | 22298.3 | 22357.2 | 58.9 |
| 8842 | Invading Arachnids | 11 | completed | 22358.5 | 22598.1 | 239.6 |
| 8853 | Silk Prison | 11 | completed | 22598.8 | 22689.8 | 91.0 |
| 8816 | Unwinding Webs | 11 | completed | 22714.1 | 22816.2 | 102.1 |
| 8825 | Popping Spiders | 11 | completed | 22817.5 | 22833.7 | 16.2 |
| 6995 | Primal Extraction | 12 | accepted | 22860.3 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 22862.8 | 22982.6 | 119.8 |
| 6962 | A Caring Nurturer | 12 | completed | 22991.9 | 23029.4 | 37.5 |
| 6963 | Indigenous Mapping | 12 | completed | 23030.0 | 23053.8 | 23.8 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 23257.9 | 23400.6 | 142.8 |
| 4978 | Coming in Hot! | 12 | completed | 23426.2 | 23472.8 | 46.6 |
| 4856 | The Best Offense | 12 | completed | 23473.5 | 24363.6 | 890.0 |
| 4842 | Power Surge | 12 | completed | 24383.9 | 24478.5 | 94.6 |
| 5465 | Shields Up | 12 | completed | 24479.1 | 24564.6 | 85.5 |
| 4989 | Clear a Path to Belle | 12 | completed | 24573.8 | 24948.9 | 375.1 |
| 5469 | Scientific Sampling | 12 | completed | 24949.6 | 25946.5 | 996.9 |
| 4826 | Power Struggle  | 12 | completed | 25947.3 | 25980.3 | 33.0 |
| 4984 | Death from Above | 12 | completed | 26002.8 | 26053.8 | 50.9 |
| 7635 | Augmentation Case Study | 12 | completed | 26080.5 | 26342.1 | 261.6 |
| 4987 | Spawned Out | 12 | accepted | 26343.1 |  |  |
| 5318 | Grafted Gronyx | 12 | accepted | 27849.9 |  |  |
| 4982 | Following Orders | 12 | accepted | 28849.9 |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3886 Fiery Distraction | the objective didn't advance in three tries | activate [13623]; objective text: "Burn $m(creature=13623)"; progress 2/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | kill [12526]; objective text: "Destroy the $(creature=12526)"; progress 0/1 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| turn_in_refused | 1 | 3781 Captives of the Dominion | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 154 (Dominion Ultrabot (Northern Wilds, Camp Icefury)) joined but not finished in 4 minutes (units [12526]) |  |
| holdout_not_finished | 1 |  | a holdout didn't end | holdout at {4643, -728, -5725} didn't end |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (188 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| turn_in_refused | 1 | 6621 Tools of the Trade | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | activate [13306]; objective text: "Enter the Skull's Eye Escape Pod"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4784 The Justice Assembly | the objective didn't advance in three tries | activate [17559, 17560, 17558]; objective text: "Defend $(creature=21348)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7025 Sylvan Test of Heart | the objective didn't advance in three tries | activate [32581]; objective text: ""; progress 2/5 after 3 attempts (155 s last) |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| no_live_target | 1 | 5034  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [14136] near their spawns in world 51 |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 333/1000 after 3 attempts (187 s last) |  |
| objective_stuck | 1 | 5318 Grafted Gronyx | the objective didn't advance in three tries | kill [21955, 19377, 21001, 61579]; objective text: "Destroy Augmented Gronyx"; progress 285/1000 after 3 attempts (205 s last) |  |

## Counters

- action_set_in_combat: 9
- action_set_updates: 9
- activations: 310
- amps_taken: 10
- attackers_cleared: 153
- bags_equipped: 1
- bags_full: 61
- cast_refused_0x11: 1
- cast_refused_0x4: 1
- cast_refused_0xA7: 93
- cast_refused_0xD: 1
- cast_refused_0xF: 173
- casts: 6137
- client_packets_received: 647726
- combat_log_entries: 41650
- creatures_avoided: 22
- csi_answered: 34
- deaths: 96
- equipped_upgrades: 29
- events_joined: 1
- events_timeout: 1
- fight_notes: 40
- fight_seconds: 7961
- fight_secs_died: 493
- fight_secs_futile: 2126
- fight_secs_killed: 5226
- fight_secs_unproven: 116
- fights_died: 61
- fights_futile: 138
- fights_killed: 334
- fights_unfinished: 208
- fights_unproven: 9
- group_quests_skipped: 9
- heals_cast: 897
- holdouts_ended: 8
- holocrypt_wakes: 70
- item_uses: 9
- items_discarded: 219
- items_sold: 71
- junk_deleted: 164
- kills: 334
- loot_granted: 743
- loot_offered: 753
- metres_straight: 122563.63715972906
- metres_walked: 122525.56072169039
- move_corrections: 1
- objective_attempts: 348
- path_missions_tried: 3
- position_resyncs: 16
- quest_abilities_granted: 16
- quest_abilities_removed: 14
- quest_ability_casts: 38
- quests_completed: 136
- repairs: 13
- rest_heals: 144
- retreats: 9
- server_warnings_by_tag: {'Ability': 9, 'Challenge': 17, 'MoveCheck': 8, 'Quest': 22, 'Terrain': 1, 'ZoneChange': 24}
- spell_cast_notes: 20
- spells_started: 47602
- taxi_flights: 4
- taxi_gate_other_world: 6
- taxi_no_margin: 12
- taxi_no_no_node_near_target: 305
- taxi_no_no_unlocked_nodes: 85
- taxi_no_no_vendor_in_reach: 279
- taxi_notes: 80
- taxi_s: 514
- teleports: 86
- time_combat_s: 8883
- time_dialog_s: 222
- time_housekeeping_s: 68
- time_loot_s: 283
- time_overhead_s: 983
- time_pump_s: 28351
- time_recover_s: 3763
- time_side_s: 334
- time_stuck_s: 3439
- time_travel_s: 13161
- time_using_s: 1153
- training_room_entries: 2
- travel_calls: 691
- turn_in_room_made: 0
- units_credited: 325
- units_missed: 11
- vacuums: 333
- xp_kill: 20026
- xp_kill_events: 379
- xp_other: 76
- xp_quest: 42760
- xp_rest_bonus: 0
- zone_changes: 338
