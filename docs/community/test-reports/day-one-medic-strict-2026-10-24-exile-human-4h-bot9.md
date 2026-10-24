# Day one: medic (Exile), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `973098ef` |
| Race | human |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 14460.4 s (budget 14400 s) |
| Quests | 138 completed of 149 attempted |
| Deaths | 22 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.0 |
| 4 | 663.2 |
| 5 | 1885.2 |
| 6 | 3071.4 |
| 7 | 4064.9 |
| 8 | 5876.0 |
| 9 | 8047.3 |
| 10 | 9332.9 |
| 11 | 10735.7 |
| 12 | 12934.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 19.9 | 193.5 | 173.7 |
| 8961 | Wreckage Refuge | 3 | completed | 229.7 | 230.3 | 0.6 |
| 3667 | The Tower | 3 | completed | 242.2 | 249.6 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 250.2 | 352.1 | 102.0 |
| 10138 | Stormy Weather | 3 | completed | 369.1 | 369.6 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 403.9 | 404.4 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 424.9 | 425.4 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 426.0 | 663.2 | 237.3 |
| 3741 | Scattered Supplies | 4 | completed | 665.7 | 753.2 | 87.5 |
| 3886 | Fiery Distraction | 4 | achieved | 753.9 |  |  |
| 3797 | Securing the Area | 4 | completed | 941.8 | 1041.0 | 99.3 |
| 4526 | Spatial Anomaly | 4 | completed | 1046.0 | 1155.1 | 109.0 |
| 3712 | Final Farewell | 4 | completed | 1174.4 | 1174.9 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1175.6 | 1176.2 | 0.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1225.8 | 1226.4 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 1227.5 |  |  |
| 3781 | Captives of the Dominion | 5 | achieved | 1752.1 |  |  |
| 8962 | A Banner Day | 5 | completed | 1860.6 | 1861.1 | 0.6 |
| 6680 | Nature's Nightlight | 6 | completed | 2228.1 | 2330.9 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 2375.8 | 2410.2 | 34.4 |
| 8860 | The Protectors of Celestion | 6 | completed | 2428.4 | 3903.8 | 1475.3 |
| 6679 | Flower Brigade | 6 | completed | 2524.0 | 2650.7 | 126.7 |
| 6674 | Catch and Release | 6 | completed | 2697.6 | 2758.2 | 60.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2773.1 | 2834.9 | 61.8 |
| 6671 | A Fiery Escape | 6 | completed | 2839.5 | 2932.9 | 93.4 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2933.5 | 3071.4 | 137.9 |
| 6672 | Greenbough Guardian | 6 | completed | 3072.0 | 3227.9 | 155.9 |
| 6673 | Firefighting | 6 | completed | 3228.6 | 3376.2 | 147.6 |
| 6805 | Journey to Woodhaven | 6 | completed | 3376.8 | 3527.4 | 150.6 |
| 10072 | Support Training: Healing | 6 | accepted | 3528.6 |  |  |
| 6677 | Restoring the Balance | 6 | completed | 3542.1 | 3667.8 | 125.7 |
| 6678 | Dear to My Heart | 6 | completed | 3708.4 | 3716.8 | 8.4 |
| 4949 | Tree Hugger | 6 | completed | 3718.0 | 3723.2 | 5.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3729.1 | 3743.3 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 3743.9 | 3802.0 | 58.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 3802.6 | 3829.2 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3834.5 | 3872.8 | 38.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3880.5 | 3886.2 | 5.7 |
| 10073 | Support Training: Healing | 6 | accepted | 3890.2 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 3905.0 | 3906.1 | 1.2 |
| 5410 | Serve and Protect | 6 | completed | 3906.7 | 3921.7 | 14.9 |
| 3780 | Deadstar Annihilation | 6 | completed | 3922.3 | 4066.3 | 144.0 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 4070.2 | 4351.9 | 281.8 |
| 8953 | The Algoroc Accord | 6 | completed | 4355.1 | 4364.0 | 8.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 4371.7 | 4429.3 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 4445.0 | 4472.6 | 27.5 |
| 5317 | An Eye for the Color | 6 | completed | 4487.4 | 4502.0 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 4544.1 | 4590.8 | 46.6 |
| 4519 | Protostar SOS | 7 | completed | 4622.4 | 4680.2 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 4680.8 | 4736.2 | 55.3 |
| 4528 | Bots Can't Swim | 7 | completed | 4736.8 | 4818.4 | 81.6 |
| 4527 | Irradiated Creatures | 7 | completed | 4819.0 | 4889.4 | 70.4 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 4893.0 | 5009.4 | 116.4 |
| 4536 | Yeti Extermination | 7 | completed | 5010.2 | 5101.0 | 90.8 |
| 4946 | Dragged Off.... | 7 | completed | 5109.8 | 5192.2 | 82.4 |
| 3792 | Trapped | 7 | completed | 5193.4 | 5217.3 | 23.9 |
| 4951 | Weapons of War | 7 | completed | 5223.1 | 5343.5 | 120.4 |
| 6619 | The Watcher's Way | 7 | completed | 5363.8 | 5452.8 | 89.0 |
| 6618 | Sanctuary Enshrined | 7 | completed | 5453.4 | 5542.6 | 89.2 |
| 6620 | Predators and Prey | 7 | accepted | 5543.2 |  |  |
| 6623 | Stitched Together | 7 | completed | 5731.7 | 5766.4 | 34.7 |
| 6625 | Flush the Ambush | 7 | completed | 5768.9 | 5927.9 | 159.0 |
| 6624 | Composing a Toxoid | 7 | completed | 5928.7 | 6028.8 | 100.1 |
| 6621 | Tools of the Trade | 7 | completed | 6052.1 | 6178.3 | 126.3 |
| 6628 | A Heralded Horn | 7 | completed | 6221.6 | 6360.6 | 139.0 |
| 6629 | Watcher's Warning | 7 | completed | 6361.2 | 6498.2 | 137.0 |
| 9025 | An Explorer's Delicacy | 7 | completed | 6526.6 | 6527.2 | 0.6 |
| 6667 | Moodoo Voodoo | 8 | accepted | 6528.4 |  |  |
| 6666 | Bad Vibes | 8 | completed | 6903.0 | 7030.9 | 127.9 |
| 6668 | Science Lesson | 8 | completed | 7033.9 | 7044.3 | 10.4 |
| 6660 | Information Extraction | 8 | completed | 7051.2 | 7065.1 | 13.9 |
| 6661 | Moodie Necropsy | 8 | completed | 7065.7 | 7146.6 | 80.9 |
| 6662 | Grave Robbery | 8 | completed | 7147.2 | 7266.0 | 118.8 |
| 6663 | Relic Calling | 8 | completed | 7266.8 | 7376.9 | 110.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 7399.1 | 7440.6 | 41.4 |
| 6665 | Vegging Out | 8 | completed | 7452.0 | 7558.3 | 106.4 |
| 4971 | Marooned | 8 | completed | 7559.7 | 7572.7 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 7691.4 | 7800.9 | 109.5 |
| 4952 | DRED Reckoning | 8 | completed | 7896.8 | 8047.3 | 150.5 |
| 3785 | Unwelcome Guests | 8 | completed | 8048.0 | 8126.0 | 78.0 |
| 3765 | He's the Brains | 8 | completed | 8126.6 | 8293.1 | 166.5 |
| 3766 | They're Back! | 8 | completed | 8293.9 | 8357.4 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 8358.1 | 8426.9 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 8447.6 | 8525.2 | 77.6 |
| 4538 | Expensive Diet | 8 | completed | 8573.1 | 8670.4 | 97.2 |
| 3770 | Finish Him! | 8 | accepted | 8709.8 |  |  |
| 3771 | Disturbing Data | 8 | completed | 8798.2 | 8911.8 | 113.7 |
| 4714 | Miner Savior | 9 | completed | 8941.3 | 8997.4 | 56.1 |
| 5024 | Rotten Roan | 9 | completed | 9013.9 | 9072.5 | 58.6 |
| 3912 | Roan Killers | 9 | completed | 9073.1 | 9203.6 | 130.6 |
| 4764 | A Noble Deed | 9 | completed | 9210.8 | 9216.9 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 9217.5 | 9223.7 | 6.2 |
| 5234 | Alerting the Judge | 9 | completed | 9224.3 | 9228.6 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 9229.5 | 9261.2 | 31.7 |
| 4789 | The Next Steps | 9 | completed | 9262.1 | 9290.8 | 28.6 |
| 4786 | An Explosive Disruption | 9 | completed | 9291.4 | 9332.9 | 41.6 |
| 4705 | Vigilante Justice | 9 | completed | 9333.7 | 9359.0 | 25.3 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 9362.0 | 9362.6 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 9363.2 | 9495.3 | 132.1 |
| 5021 | Fire and Forget | 9 | completed | 9513.8 | 9551.6 | 37.8 |
| 4109 | Stop the Drilling | 9 | completed | 9558.0 | 9606.2 | 48.3 |
| 7022 | Herbal Remedy | 9 | completed | 9607.6 | 9755.7 | 148.1 |
| 7357 | Trials of a Matria | 9 | completed | 9769.6 | 9781.6 | 12.0 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 9782.2 | 9894.4 | 112.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 9895.0 | 9944.4 | 49.4 |
| 7025 | Sylvan Test of Heart | 9 | completed | 9945.1 | 10073.3 | 128.2 |
| 8759 | Crowning Ceremony | 9 | completed | 10088.0 | 10102.7 | 14.7 |
| 6998 | Gargantuan Tale | 9 | completed | 10104.0 | 10153.5 | 49.5 |
| 6999 | Hijunga Defenses | 9 | completed | 10154.1 | 10295.4 | 141.3 |
| 7000 | Rowsdower at Stake | 9 | completed | 10296.0 | 10413.3 | 117.3 |
| 7002 | Breaking Free | 9 | completed | 10426.2 | 10531.6 | 105.3 |
| 7003 | Swapping Troubles | 9 | completed | 10587.6 | 10662.9 | 75.3 |
| 7004 | Biting Back | 9 | completed | 10664.3 | 10734.8 | 70.5 |
| 7005 | Risky Riches | 9 | completed | 10760.1 | 10861.7 | 101.6 |
| 7006 | On to Sylvan Glade | 9 | completed | 10863.0 | 10870.8 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 10871.5 | 10884.9 | 13.4 |
| 6968 | Gather the Crew | 10 | completed | 10885.7 | 10942.4 | 56.7 |
| 6969 | Making Contact | 10 | completed | 10943.0 | 10997.6 | 54.5 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 10998.2 | 11104.9 | 106.7 |
| 6970 | Follow the Data | 10 | completed | 11105.6 | 11213.8 | 108.2 |
| 6971 | A Taste of Augmentation | 10 | completed | 11214.5 | 11313.2 | 98.7 |
| 6972 | Caretaker Showdown | 10 | completed | 11313.9 | 11434.0 | 120.1 |
| 6973 | Careful Pickings | 10 | completed | 11436.7 | 11496.1 | 59.3 |
| 6975 | GOOPed! | 10 | completed | 11511.5 | 12030.5 | 519.1 |
| 8813 | In Memory | 10 | completed | 12086.8 | 12099.4 | 12.6 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 12141.1 | 12141.6 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 12160.4 | 12192.7 | 32.3 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 12195.3 | 12260.3 | 65.0 |
| 4785 | Emergency Extraction | 10 | completed | 12260.9 | 12342.2 | 81.3 |
| 4023 | Gallow's Departed | 9 | completed | 12345.0 | 12360.6 | 15.6 |
| 4723 | Thieving Skeech | 10 | completed | 12371.3 | 12462.9 | 91.6 |
| 3927 | The War On Slush | 10 | achieved | 12512.6 |  |  |
| 4711 | Prohibition | 10 | completed | 12688.2 | 12747.1 | 59.0 |
| 3925 | Slushed Away | 10 | completed | 12766.8 | 12933.9 | 167.1 |
| 8857 | Crushing the Crowes | 10 | completed | 12934.9 | 12935.5 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 12948.0 | 12992.5 | 44.5 |
| 4294 | A Call to Arm | 11 | completed | 13036.8 | 13121.7 | 84.9 |
| 3939 | Alpha Strike | 11 | completed | 13122.5 | 13237.8 | 115.3 |
| 3930 | The Final Showdown | 11 | completed | 13244.0 | 13366.0 | 122.0 |
| 5425 | Gallow's Savior | 11 | completed | 13366.6 | 13402.2 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 13411.9 | 13450.9 | 39.0 |
| 5407 | Tracking the Trapper | 11 | completed | 13451.6 | 13548.8 | 97.2 |
| 3918 | Too Many Girrok! | 11 | completed | 13553.9 | 13637.6 | 83.7 |
| 4771 | Automated Demolition | 11 | completed | 13666.3 | 13758.1 | 91.8 |
| 5408 | A Grim Inquisition | 11 | completed | 13826.9 | 14028.1 | 201.3 |
| 4737 | Freedom at Any Cost | 11 | completed | 14028.9 | 14082.8 | 53.9 |
| 4741 | Breakout | 11 | accepted | 14083.5 |  |  |
| 4743 | Fiery Vengeance | 11 | completed | 14276.6 | 14337.5 | 60.9 |
| 4029 | Choppin' Down Stumpkins | 11 | accepted | 14376.3 |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3886 Fiery Distraction | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | activate [11251]; objective text: "Overload $m(creature=11251)"; progress 3/4 after 3 attempts (13 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| turn_in_refused | 1 | 3781 Captives of the Dominion | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| no_heal | 8 |  |  | no healing ability in the action set [38201, 16322, 26543, 26038, 25692] |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6620 Predators and Prey | the objective didn't advance in three tries | activate [30762]; objective text: "Open $m(creature=30762)"; progress 3/4 after 3 attempts (15 s last) |  |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 3/5 after 3 attempts (103 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| no_live_target | 3 | 3770  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13147] near their spawns in world 930 |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | kill [13147]; objective text: "Kill $(creature=13147)"; progress 0/1 after 3 attempts (5 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| turn_in_refused | 1 | 3927 The War On Slush | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 4741 Breakout | the objective didn't advance in three tries | activate [17614]; objective text: "Disable the third $(creature=17614)"; progress 0/1 after 3 attempts (59 s last) |  |

## Counters

- action_set_in_combat: 3
- action_set_updates: 7
- activations: 296
- amps_taken: 9
- bags_equipped: 1
- bags_full: 38
- cast_refused_0x33: 146
- cast_refused_0xD: 215
- cast_refused_0xF: 26
- casts: 1272
- client_packets_received: 202407
- combat_log_entries: 6511
- csi_answered: 30
- deaths: 22
- equipped_upgrades: 16
- events_finished: 1
- events_joined: 1
- fight_notes: 2
- fight_seconds: 962
- fight_secs_died: 27
- fight_secs_killed: 935
- fights_died: 2
- fights_killed: 218
- fights_unfinished: 2
- group_quests_skipped: 9
- heals_cast: 5
- holdouts_ended: 3
- holocrypt_wakes: 12
- item_uses: 15
- items_discarded: 178
- items_sold: 38
- junk_deleted: 129
- kills: 218
- loot_granted: 534
- loot_offered: 539
- move_corrections: 1
- objective_attempts: 282
- path_missions_completed: 2
- path_missions_tried: 3
- position_resyncs: 15
- quest_abilities_granted: 21
- quest_abilities_removed: 12
- quest_ability_casts: 111
- quests_completed: 138
- repairs: 3
- rest_heals: 51
- retreats: 4
- server_warnings_by_tag: {'Ability': 3, 'Challenge': 6, 'MoveCheck': 10, 'Quest': 2, 'Terrain': 2, 'ZoneMap': 4}
- spells_started: 8866
- teleports: 56
- time_combat_s: 1093
- time_dialog_s: 357
- time_housekeeping_s: 44
- time_loot_s: 187
- time_overhead_s: 743
- time_pump_s: 14285
- time_recover_s: 893
- time_side_s: 60
- time_stuck_s: 346
- time_travel_s: 10012
- time_using_s: 1072
- training_room_entries: 2
- turn_in_room_made: 0
- vacuums: 224
- xp_kill: 12141
- xp_kill_events: 260
- xp_other: 1424
- xp_quest: 38526
- xp_rest_bonus: 0
- zone_changes: 273
