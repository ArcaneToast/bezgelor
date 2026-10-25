# Day one: medic (Exile), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `fd69f22f` |
| Race | human |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 14412.6 s (budget 14400 s) |
| Quests | 139 completed of 146 attempted |
| Deaths | 17 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.5 |
| 4 | 670.0 |
| 5 | 2266.6 |
| 6 | 3694.7 |
| 7 | 4690.3 |
| 8 | 6482.7 |
| 9 | 7728.7 |
| 10 | 10094.0 |
| 11 | 11622.7 |
| 12 | 13830.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 19.5 | 198.6 | 179.1 |
| 8961 | Wreckage Refuge | 3 | completed | 234.8 | 235.4 | 0.6 |
| 3667 | The Tower | 3 | completed | 247.3 | 254.7 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 255.3 | 357.0 | 101.7 |
| 10138 | Stormy Weather | 3 | completed | 373.8 | 374.3 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 408.6 | 409.2 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 429.6 | 430.1 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 430.7 | 670.0 | 239.3 |
| 3741 | Scattered Supplies | 4 | completed | 672.5 | 760.0 | 87.5 |
| 3886 | Fiery Distraction | 4 | achieved | 760.7 |  |  |
| 3797 | Securing the Area | 4 | completed | 948.5 | 1043.3 | 94.8 |
| 4526 | Spatial Anomaly | 4 | completed | 1048.4 | 1157.4 | 109.0 |
| 3712 | Final Farewell | 4 | completed | 1176.7 | 1177.3 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1177.9 | 1178.5 | 0.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1228.2 | 1228.7 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 1229.9 |  |  |
| 8962 | A Banner Day | 5 | completed | 1772.7 | 1773.3 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1792.6 | 2181.4 | 388.8 |
| 6680 | Nature's Nightlight | 6 | completed | 2973.4 | 3076.2 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 3121.1 | 3158.0 | 37.0 |
| 8860 | The Protectors of Celestion | 6 | completed | 3176.1 | 4690.3 | 1514.2 |
| 6679 | Flower Brigade | 6 | completed | 3271.8 | 3415.6 | 143.8 |
| 6674 | Catch and Release | 6 | completed | 3462.4 | 3523.0 | 60.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 3523.8 | 3585.7 | 61.9 |
| 6671 | A Fiery Escape | 6 | completed | 3590.3 | 3683.9 | 93.6 |
| 6670 | Reclaiming Greenbough | 6 | completed | 3695.4 | 3847.3 | 152.0 |
| 6672 | Greenbough Guardian | 6 | completed | 3847.9 | 4003.9 | 156.0 |
| 6673 | Firefighting | 6 | completed | 4004.6 | 4152.3 | 147.7 |
| 6805 | Journey to Woodhaven | 6 | completed | 4164.0 | 4314.8 | 150.8 |
| 10072 | Support Training: Healing | 6 | accepted | 4316.1 |  |  |
| 6677 | Restoring the Balance | 6 | completed | 4329.8 | 4455.7 | 125.9 |
| 6678 | Dear to My Heart | 6 | completed | 4496.4 | 4504.8 | 8.4 |
| 4949 | Tree Hugger | 6 | completed | 4506.1 | 4511.1 | 5.1 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 4517.1 | 4531.3 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 4531.9 | 4588.4 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 4589.0 | 4615.7 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 4620.8 | 4659.1 | 38.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4666.8 | 4672.8 | 6.0 |
| 10073 | Support Training: Healing | 6 | accepted | 4676.7 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 4691.7 | 4693.0 | 1.2 |
| 5410 | Serve and Protect | 6 | completed | 4693.6 | 4708.5 | 15.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 4709.2 | 4844.1 | 135.0 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 4848.0 | 5042.5 | 194.5 |
| 8953 | The Algoroc Accord | 6 | completed | 5070.8 | 5079.7 | 8.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5087.5 | 5145.1 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5160.8 | 5188.3 | 27.5 |
| 5317 | An Eye for the Color | 6 | completed | 5203.1 | 5217.7 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 5259.9 | 5306.5 | 46.6 |
| 4519 | Protostar SOS | 7 | completed | 5337.9 | 5395.8 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 5396.4 | 5451.7 | 55.3 |
| 4528 | Bots Can't Swim | 7 | completed | 5452.4 | 5534.0 | 81.6 |
| 4527 | Irradiated Creatures | 7 | completed | 5534.6 | 5607.1 | 72.5 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 5610.7 | 5727.2 | 116.4 |
| 4536 | Yeti Extermination | 7 | completed | 5727.9 | 5819.5 | 91.5 |
| 4946 | Dragged Off.... | 7 | completed | 5828.3 | 5910.7 | 82.4 |
| 3792 | Trapped | 7 | completed | 5912.0 | 5935.0 | 23.0 |
| 4951 | Weapons of War | 7 | completed | 5940.8 | 6040.8 | 100.0 |
| 6619 | The Watcher's Way | 7 | completed | 6042.0 | 6131.1 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6131.7 | 6220.9 | 89.2 |
| 6620 | Predators and Prey | 7 | completed | 6221.6 | 6483.9 | 262.4 |
| 6621 | Tools of the Trade | 7 | completed | 6488.3 | 6539.5 | 51.2 |
| 6625 | Flush the Ambush | 7 | completed | 6580.8 | 6739.0 | 158.3 |
| 6624 | Composing a Toxoid | 7 | completed | 6739.7 | 6847.2 | 107.5 |
| 6623 | Stitched Together | 7 | completed | 6850.2 | 6885.1 | 34.8 |
| 6628 | A Heralded Horn | 7 | completed | 6947.1 | 7086.1 | 139.1 |
| 6629 | Watcher's Warning | 7 | completed | 7086.8 | 7230.8 | 144.0 |
| 9025 | An Explorer's Delicacy | 7 | completed | 7259.3 | 7259.9 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 7261.2 | 7299.2 | 38.0 |
| 6797 | Tampered Signals | 8 | completed | 7303.5 | 7326.1 | 22.6 |
| 6622 | Preyfinder's Demise | 8 | completed | 7326.7 | 7334.0 | 7.3 |
| 6659 | A Visit to the Doctor | 8 | completed | 7360.2 | 7361.5 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 7362.1 | 7376.4 | 14.3 |
| 6661 | Moodie Necropsy | 8 | completed | 7377.1 | 7455.8 | 78.7 |
| 6662 | Grave Robbery | 8 | completed | 7456.4 | 7575.4 | 119.0 |
| 6663 | Relic Calling | 8 | completed | 7576.3 | 7728.5 | 152.3 |
| 6668 | Science Lesson | 8 | completed | 7735.4 | 7745.8 | 10.5 |
| 6666 | Bad Vibes | 8 | completed | 7748.5 | 7877.0 | 128.5 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 7891.3 | 7932.9 | 41.6 |
| 6667 | Moodoo Voodoo | 8 | completed | 7933.6 | 8378.7 | 445.2 |
| 6665 | Vegging Out | 8 | completed | 8390.3 | 8497.2 | 106.9 |
| 4971 | Marooned | 8 | completed | 8498.7 | 8511.8 | 13.1 |
| 3786 | Technical Difficulties | 8 | completed | 8631.1 | 8719.3 | 88.3 |
| 4952 | DRED Reckoning | 8 | completed | 8720.0 | 8866.2 | 146.2 |
| 3785 | Unwelcome Guests | 8 | completed | 8866.8 | 8941.8 | 75.0 |
| 3765 | He's the Brains | 8 | completed | 8942.5 | 9096.6 | 154.1 |
| 3766 | They're Back! | 8 | completed | 9097.5 | 9161.0 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 9161.7 | 9230.7 | 69.0 |
| 3769 | Up, Up, and Away | 8 | completed | 9251.5 | 9329.2 | 77.7 |
| 4538 | Expensive Diet | 8 | completed | 9377.2 | 9465.4 | 88.1 |
| 3770 | Finish Him! | 8 | accepted | 9505.1 |  |  |
| 3771 | Disturbing Data | 8 | completed | 9594.0 | 9687.9 | 93.9 |
| 4714 | Miner Savior | 9 | completed | 9717.6 | 9849.0 | 131.5 |
| 5024 | Rotten Roan | 9 | completed | 9865.5 | 9924.1 | 58.6 |
| 3912 | Roan Killers | 9 | accepted | 9924.8 |  |  |
| 4764 | A Noble Deed | 9 | completed | 10080.7 | 10086.9 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 10087.6 | 10094.0 | 6.4 |
| 5234 | Alerting the Judge | 9 | completed | 10095.0 | 10099.4 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 10100.5 | 10132.7 | 32.1 |
| 4789 | The Next Steps | 9 | completed | 10133.8 | 10162.5 | 28.8 |
| 4786 | An Explosive Disruption | 9 | completed | 10163.4 | 10205.3 | 41.9 |
| 4705 | Vigilante Justice | 9 | completed | 10206.1 | 10232.3 | 26.3 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 10235.6 | 10236.2 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 10237.0 | 10401.4 | 164.3 |
| 5021 | Fire and Forget | 9 | completed | 10415.8 | 10453.8 | 38.0 |
| 4109 | Stop the Drilling | 9 | completed | 10460.6 | 10509.1 | 48.5 |
| 7022 | Herbal Remedy | 9 | completed | 10510.7 | 10659.2 | 148.6 |
| 7357 | Trials of a Matria | 9 | completed | 10673.3 | 10685.5 | 12.2 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 10686.3 | 10799.1 | 112.8 |
| 7024 | Sylvan Test of Courage | 9 | completed | 10799.8 | 10849.5 | 49.7 |
| 7025 | Sylvan Test of Heart | 9 | completed | 10850.2 | 11027.6 | 177.4 |
| 8759 | Crowning Ceremony | 9 | completed | 11041.8 | 11056.6 | 14.7 |
| 6998 | Gargantuan Tale | 9 | completed | 11058.0 | 11107.7 | 49.7 |
| 6999 | Hijunga Defenses | 9 | completed | 11108.4 | 11299.9 | 191.4 |
| 7000 | Rowsdower at Stake | 9 | completed | 11300.5 | 11418.1 | 117.6 |
| 7002 | Breaking Free | 9 | completed | 11431.0 | 11536.5 | 105.5 |
| 7055 | Wayfarer's Passage | 9 | completed | 11580.3 | 11622.7 | 42.4 |
| 7003 | Swapping Troubles | 9 | completed | 11679.4 | 11755.1 | 75.7 |
| 7004 | Biting Back | 9 | completed | 11756.9 | 11860.1 | 103.2 |
| 7005 | Risky Riches | 9 | completed | 11885.3 | 11987.3 | 102.0 |
| 7006 | On to Sylvan Glade | 9 | completed | 11988.6 | 11996.5 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 11997.2 | 12010.6 | 13.4 |
| 6968 | Gather the Crew | 10 | completed | 12011.4 | 12068.3 | 56.9 |
| 6969 | Making Contact | 10 | completed | 12069.1 | 12124.0 | 54.9 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 12124.8 | 12190.1 | 65.3 |
| 6970 | Follow the Data | 10 | completed | 12191.0 | 12305.7 | 114.7 |
| 6971 | A Taste of Augmentation | 10 | completed | 12306.5 | 12405.7 | 99.2 |
| 6972 | Caretaker Showdown | 10 | completed | 12406.5 | 12527.1 | 120.7 |
| 6973 | Careful Pickings | 10 | completed | 12530.1 | 12589.7 | 59.6 |
| 6975 | GOOPed! | 10 | completed | 12605.2 | 13001.7 | 396.5 |
| 8813 | In Memory | 10 | completed | 13058.0 | 13071.0 | 12.9 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 13112.8 | 13113.5 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 13132.5 | 13178.1 | 45.6 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 13181.0 | 13246.2 | 65.3 |
| 4785 | Emergency Extraction | 10 | completed | 13247.1 | 13336.7 | 89.6 |
| 4023 | Gallow's Departed | 9 | completed | 13339.7 | 13355.4 | 15.7 |
| 4723 | Thieving Skeech | 10 | completed | 13366.3 | 13458.3 | 92.0 |
| 3927 | The War On Slush | 10 | completed | 13506.1 | 13627.9 | 121.9 |
| 3925 | Slushed Away | 10 | completed | 13690.2 | 13859.7 | 169.5 |
| 8857 | Crushing the Crowes | 10 | completed | 13860.7 | 13861.3 | 0.6 |
| 4711 | Prohibition | 10 | completed | 13873.3 | 13920.5 | 47.2 |
| 4718 | Rummage for Clues | 10 | completed | 13933.2 | 13977.8 | 44.6 |
| 4294 | A Call to Arm | 11 | completed | 14022.8 | 14107.9 | 85.1 |
| 3939 | Alpha Strike | 11 | completed | 14108.7 | 14224.5 | 115.7 |
| 3930 | The Final Showdown | 11 | completed | 14230.8 | 14347.8 | 117.0 |
| 5425 | Gallow's Savior | 11 | completed | 14348.6 | 14384.2 | 35.6 |
| 4727 | Seeking Forster | 11 | accepted | 14394.0 |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3886 Fiery Distraction | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | activate [11251]; objective text: "Overload $m(creature=11251)"; progress 3/4 after 3 attempts (48 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| no_heal | 8 |  |  | no healing ability in the action set [38201, 16322, 26543, 26038, 25692] |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| no_live_target | 3 | 3770  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13147] near their spawns in world 930 |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | kill [13147]; objective text: "Kill $(creature=13147)"; progress 0/1 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 3912 Roan Killers | the objective didn't advance in three tries | kill [20992]; objective text: "Kill $m(creature=20992)"; progress 0/4 after 3 attempts (0 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| server_alert | 1 |  | the server raised an alert | [Alert] zone 426/1: no tick for 14 s |  |

## Counters

- action_set_updates: 7
- activations: 301
- amps_taken: 9
- bags_equipped: 1
- bags_full: 47
- cast_refused_0x33: 147
- cast_refused_0xD: 246
- cast_refused_0xF: 27
- casts: 1378
- client_packets_received: 200739
- combat_log_entries: 6668
- csi_answered: 30
- deaths: 17
- equipped_upgrades: 15
- events_finished: 1
- events_joined: 1
- fight_notes: 3
- fight_seconds: 1117
- fight_secs_died: 29
- fight_secs_futile: 12
- fight_secs_killed: 1076
- fights_died: 2
- fights_futile: 1
- fights_killed: 225
- fights_unfinished: 3
- group_quests_skipped: 9
- heals_cast: 2
- holdouts_ended: 7
- holocrypt_wakes: 10
- item_uses: 9
- items_discarded: 132
- items_sold: 58
- junk_deleted: 96
- kills: 225
- loot_granted: 510
- loot_offered: 512
- move_corrections: 1
- objective_attempts: 273
- path_missions_completed: 1
- path_missions_tried: 3
- position_resyncs: 11
- quest_abilities_granted: 14
- quest_abilities_removed: 13
- quest_ability_casts: 100
- quests_completed: 139
- repairs: 2
- rest_heals: 8
- retreats: 7
- server_warnings_by_tag: {'Alert': 1, 'Challenge': 9, 'MoveCheck': 5, 'Quest': 2, 'Terrain': 2, 'ZoneMap': 4, 'untagged': 1}
- spells_started: 9292
- teleports: 63
- time_combat_s: 1249
- time_dialog_s: 219
- time_housekeeping_s: 46
- time_loot_s: 194
- time_overhead_s: 892
- time_pump_s: 14143
- time_recover_s: 758
- time_side_s: 87
- time_stuck_s: 265
- time_travel_s: 9900
- time_using_s: 1069
- training_room_entries: 2
- turn_in_room_made: 0
- vacuums: 224
- xp_kill: 9697
- xp_kill_events: 256
- xp_other: 532
- xp_quest: 37000
- xp_rest_bonus: 0
- zone_changes: 286

## Follow-up findings (bot revision 9 follow-up, commit 9)

- Rests stopped at cap_90_s: 0; of them under 5% health gained: 0. "rest stalled:" notes: 0.
- Quests watched for this batch: 3777 completed, 4982 not taken, 4944 not taken, 4743 not taken, 4951 completed, 3769 completed.
- Holdouts (attempt results, in order): 33: {:failed, 6} / {:failed, 5} / {:failed, 6}; 34: :success; 156: {:failed, 6} / {:failed, 5} / {:failed, 6}.
- Final level 12, deaths 17, time_recover_s 758.
- Blockers: turn_in_refused q3886 oNone; objective_stuck q3487 o4489; path_mission_stuck qNone oNone; path_mission_stuck qNone oNone; no_heal qNone oNone; objective_stuck q10072 o19174; objective_stuck q10073 o19176; accept_refused q5284 oNone; no_live_target q3770 o4869; objective_stuck q3770 o4869; objective_stuck q3912 o7175; accept_refused q3915 oNone; server_alert qNone oNone.
