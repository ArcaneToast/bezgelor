# Day one: spellslinger (Exile), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `11203e63` |
| Race | human |
| Start | veteran |
| Result | stopped, level 10 of 15 |
| Runtime | 7203.0 s (budget 7200 s) |
| Quests | 88 completed of 105 attempted |
| Deaths | 47 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m DAY_ONE_CLASSES=spellslinger DAY_ONE_CSI=0 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.2 |
| 4 | 568.5 |
| 5 | 1012.0 |
| 6 | 2027.2 |
| 7 | 2625.8 |
| 8 | 3242.2 |
| 9 | 4894.5 |
| 10 | 6065.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 5.8 | 231.2 | 225.4 |
| 3667 | The Tower | 3 | completed | 231.7 | 233.7 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 234.2 | 356.0 | 121.8 |
| 8961 | Wreckage Refuge | 3 | completed | 356.9 | 357.4 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 358.2 | 358.8 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 359.7 | 360.3 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 361.1 | 361.7 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 362.2 | 568.5 | 206.2 |
| 3741 | Scattered Supplies | 4 | completed | 569.2 | 589.8 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 590.5 | 604.8 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 605.3 | 779.2 | 173.9 |
| 4526 | Spatial Anomaly | 4 | completed | 779.9 | 782.8 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 783.6 | 793.1 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 794.0 | 794.5 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 795.5 | 796.1 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 796.8 |  |  |
| 8962 | A Banner Day | 5 | completed | 1157.9 | 1158.5 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1159.1 | 1165.3 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 1166.3 | 1167.3 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | accepted | 1167.8 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 1323.9 | 1324.4 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1325.8 | 1352.7 | 27.0 |
| 4948 | Release the Hounds  | 6 | completed | 1353.8 | 1364.4 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 1365.0 | 1375.2 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1375.9 | 1376.5 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1377.1 | 1388.1 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1388.6 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 1965.4 | 1966.0 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1966.6 | 2027.2 | 60.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2027.8 | 2032.0 | 4.2 |
| 10043 | Support Training: Healing | 6 | accepted | 2032.7 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2095.8 | 2100.5 | 4.6 |
| 6680 | Nature's Nightlight | 6 | completed | 2103.2 | 2107.6 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 2108.5 | 2114.2 | 5.6 |
| 8860 | The Protectors of Celestion | 6 | completed | 2115.0 | 3125.5 | 1010.4 |
| 6679 | Flower Brigade | 6 | completed | 2118.5 | 2444.9 | 326.4 |
| 6674 | Catch and Release | 6 | completed | 2445.9 | 2468.4 | 22.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2469.0 | 2485.7 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 2486.3 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 2490.8 | 2493.6 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2494.6 | 2602.6 | 108.0 |
| 6677 | Restoring the Balance | 6 | completed | 2603.2 | 2625.7 | 22.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 2627.2 | 2628.5 | 1.3 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2629.1 | 2633.8 | 4.7 |
| 5317 | An Eye for the Color | 6 | completed | 2634.8 | 2635.6 | 0.8 |
| 4519 | Protostar SOS | 7 | completed | 2636.2 | 2637.2 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 2637.8 | 2648.9 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2649.5 | 2656.9 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2657.5 | 2752.6 | 95.1 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2753.4 | 2768.0 | 14.6 |
| 4536 | Yeti Extermination | 7 | completed | 2768.5 | 2833.0 | 64.5 |
| 4946 | Dragged Off.... | 7 | completed | 2833.6 | 2847.7 | 14.1 |
| 4951 | Weapons of War | 7 | completed | 2849.1 | 2857.2 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 2858.5 | 2862.1 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2862.7 | 2875.1 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 2875.7 | 3170.1 | 294.4 |
| 6621 | Tools of the Trade | 7 | completed | 3170.6 | 3185.8 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 3186.7 | 3199.2 | 12.5 |
| 6628 | A Heralded Horn | 7 | completed | 3200.0 | 3242.2 | 42.1 |
| 6629 | Watcher's Warning | 7 | completed | 3242.8 | 3403.2 | 160.4 |
| 9025 | An Explorer's Delicacy | 7 | completed | 3404.1 | 3404.7 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 3406.0 | 3441.6 | 35.6 |
| 6797 | Tampered Signals | 8 | completed | 3442.2 | 3455.0 | 12.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 3455.6 | 3481.4 | 25.8 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted | 3482.3 |  |  |
| 6660 | Information Extraction | 8 | completed | 3652.1 | 3663.4 | 11.4 |
| 6661 | Moodie Necropsy | 8 | completed | 3664.0 | 3674.0 | 10.0 |
| 6662 | Grave Robbery | 8 | accepted | 3674.6 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 3729.7 |  |  |
| 6666 | Bad Vibes | 8 | completed | 4144.0 | 4151.0 | 7.0 |
| 6668 | Science Lesson | 8 | completed | 4151.6 | 4157.0 | 5.4 |
| 6659 | A Visit to the Doctor | 8 | completed | 4158.1 | 4159.4 | 1.3 |
| 4971 | Marooned | 8 | completed | 4160.8 | 4165.5 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 4166.4 | 4166.9 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 4167.9 | 4182.9 | 14.9 |
| 4952 | DRED Reckoning | 8 | accepted | 4183.4 |  |  |
| 3771 | Disturbing Data | 8 | completed | 4216.4 | 4230.6 | 14.2 |
| 3785 | Unwelcome Guests | 8 | completed | 4231.2 | 4373.1 | 141.9 |
| 3765 | He's the Brains | 8 | accepted | 4373.6 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | accepted | 4502.1 |  |  |
| 4538 | Expensive Diet | 8 | completed | 4711.0 | 4895.3 | 184.3 |
| 4714 | Miner Savior | 9 | completed | 4896.3 | 4992.5 | 96.2 |
| 5024 | Rotten Roan | 9 | completed | 4993.2 | 5004.0 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 5004.6 | 5214.7 | 210.1 |
| 4764 | A Noble Deed | 9 | completed | 5215.3 | 5219.1 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 5219.7 | 5220.2 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 5220.8 | 5221.4 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 5222.5 | 5236.2 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted | 5237.6 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 5559.4 | 5598.5 | 39.1 |
| 6999 | Hijunga Defenses | 9 | accepted | 5599.1 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 5784.6 | 5794.5 | 10.0 |
| 7022 | Herbal Remedy | 9 | accepted | 5795.9 |  |  |
| 6968 | Gather the Crew | 10 | accepted | 5890.4 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 5912.8 | 5956.1 | 43.3 |
| 4723 | Thieving Skeech | 10 | completed | 5956.7 | 5970.3 | 13.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 5971.2 | 6065.5 | 94.3 |
| 4711 | Prohibition | 10 | completed | 6085.3 | 6137.3 | 52.1 |
| 3927 | The War On Slush | 10 | completed | 6157.1 | 6499.1 | 342.0 |
| 3925 | Slushed Away | 10 | completed | 6518.8 | 6721.3 | 202.5 |
| 8857 | Crushing the Crowes | 10 | completed | 6721.9 | 6722.4 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 6723.3 | 6735.0 | 11.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 6735.9 | 6736.5 | 0.6 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | accepted | 6737.1 |  |  |
| 5408 | A Grim Inquisition | 11 | accepted | 6888.2 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | activate [11251]; objective text: "Overload $m(creature=11251)"; progress 0/4 after 3 attempts (6 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 3487  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [12526] near their spawns in world 426 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | kill [12526]; objective text: "Destroy the $(creature=12526)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_spawn | 3 | 3780  | a creature the quest needs has no spawn in the world data | no spawn of [20811, 20792, 20793, 20806, 61523, 61551, 13669] ("Deadstar Trained Dagun{p:Deadstar Trained Dagun}", "Deadstar Brawler", "Deadstar Rifleman{p:Deadstar Riflemen}") in world 426 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3780 Deadstar Annihilation | the objective didn't advance in three tries | kill [20811, 20792, 20793, 20806, 61523, 61551, 13669]; objective text: "INVISIBLE"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 3780  | a creature the quest needs has no spawn in the world data | no spawn of [13669] ("Lieutenant Pragg") in world 426 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3780 Deadstar Annihilation | the objective didn't advance in three tries | kill [13669]; objective text: "Kill $(creature=13669)"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (196 s last) |  |
| teleport_failed | 3 | 10043  | a GM teleport was refused | interacting with teleporter 71123 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | {:training_room, 4821}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10043  | a creature the quest needs has no spawn in the world data | no spawn of [70967] ("M.A.C.") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 940/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld for world 51 {2166.392, -910.5014, -1883.116}; server said [""] |  |
| objective_stuck | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | the objective didn't advance in three tries | kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 13866 (type 2) |  |
| objective_stuck | 1 | 6662 Grave Robbery | the objective didn't advance in three tries | activate [30871]; objective text: "Dig up Darkloam Graves to steal Moodie Ritual Relics"; progress 0/5 after 3 attempts (16 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 34608, []}; objective text: "Construct the Moodie Fear Fetish"; progress 0/1 after 3 attempts (2 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 4952  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [18957] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18957]; objective text: "Kill $(creature=18957)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 4952  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [18958] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18958]; objective text: "Kill $(creature=18958)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 4952 DRED Reckoning | only blocked or optional objectives were left | objectives left: #0 7010 (type 2), #1 7011 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 3765  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13081] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3765 He's the Brains | the objective didn't advance in three tries | kill [13081]; objective text: "Kill $(creature=13081)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 3765 He's the Brains | only blocked or optional objectives were left | objectives left: #0 4848 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3889 WANTED: Demonclaw [GROUP 2+] | the objective didn't advance in three tries | kill [13639]; objective text: "Find and kill $(creature=13639)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 3889 WANTED: Demonclaw [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 5057 (type 2) |  |
| objective_stuck | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | the objective didn't advance in three tries | kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 12705 (type 2) |  |
| objective_stuck | 1 | 6999 Hijunga Defenses | the objective didn't advance in three tries | activate [33024]; objective text: "Arm $m(creature=33024)"; progress 0/5 after 3 attempts (16 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 6999 Hijunga Defenses | only blocked or optional objectives were left | objectives left: #0 12750 (type 14) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 7022 Herbal Remedy | the objective didn't advance in three tries | activate [33207]; objective text: "Collect $m(vitem=232)"; progress 0/5 after 3 attempts (31 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 7022 Herbal Remedy | only blocked or optional objectives were left | objectives left: #0 12823 (type 32) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6968 Gather the Crew | the objective didn't advance in three tries | activate [32907]; objective text: "Set travel coordinates on $m(creature=32907) to 7319"; progress 0/3 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3913 WANTED: Blackpaw [GROUP 2+] | the objective didn't advance in three tries | kill [13803]; objective text: "Kill $(creature=13803)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 3913 WANTED: Blackpaw [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 5097 (type 2) |  |
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld for world 51 {4440.15, -1105.721, -3939.031}; server said [""] |  |

## Counters

- action_set_in_combat: 4
- action_set_updates: 5
- activations: 397
- amps_taken: 7
- bags_full: 136
- cast_refused_0xA7: 131
- cast_refused_0xF: 13
- casts: 3731
- client_packets_received: 189216
- combat_log_entries: 12556
- creatures_avoided: 6
- deaths: 47
- equipped_upgrades: 4
- events_not_started: 1
- fight_notes: 32
- fight_seconds: 4085
- fight_secs_died: 371
- fight_secs_futile: 194
- fight_secs_killed: 3160
- fight_secs_timeout: 360
- fights_died: 16
- fights_futile: 10
- fights_killed: 183
- fights_timeout: 6
- fights_unfinished: 32
- heals_cast: 369
- holdouts_ended: 3
- junk_deleted: 9
- kills: 183
- loot_granted: 305
- loot_offered: 335
- objective_attempts: 221
- path_missions_tried: 3
- quest_abilities_granted: 38
- quest_abilities_removed: 6
- quest_ability_casts: 14
- quests_completed: 88
- repairs: 7
- repairs_refused: 2
- rest_heals: 51
- retreats: 22
- server_warnings_by_tag: {'Ability': 4, 'Challenge': 6, 'Instance': 3, 'Repair': 2}
- shields_cast: 165
- spells_started: 17058
- teleports: 70
- time_combat_s: 4181
- time_dialog_s: 60
- time_housekeeping_s: 7
- time_loot_s: 173
- time_overhead_s: 196
- time_pump_s: 7136
- time_recover_s: 1506
- time_side_s: 20
- time_stuck_s: 1736
- time_travel_s: 306
- time_using_s: 754
- vacuums: 150
- xp_kill: 6611
- xp_kill_events: 203
- xp_other: 578
- xp_quest: 19035
- xp_rest_bonus: 0
- zone_changes: 211
