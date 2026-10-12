# Day one: esper (Exile), fast mode, 2026-10-12

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `4875267b` |
| Start | veteran |
| Result | stopped, level 10 of 15 |
| Runtime | 2460.2 s (budget 2400 s) |
| Quests | 86 completed of 99 attempted |
| Deaths | 15 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=fast DAY_ONE_TIME_BUDGET=2400 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 2.7 |
| 4 | 94.2 |
| 5 | 234.2 |
| 6 | 340.4 |
| 7 | 671.7 |
| 8 | 1057.0 |
| 9 | 1485.2 |
| 10 | 1936.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 5.0 | 57.9 | 52.8 |
| 3667 | The Tower | 3 | completed | 58.4 | 60.4 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 60.9 | 89.0 | 28.1 |
| 8961 | Wreckage Refuge | 3 | completed | 89.8 | 90.4 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 91.2 | 91.8 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 92.7 | 94.9 | 2.2 |
| 3671 | Setting Up Camp | 4 | completed | 95.7 | 96.3 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 96.9 | 153.9 | 57.1 |
| 3741 | Scattered Supplies | 4 | completed | 154.5 | 175.1 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 175.7 | 189.9 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 190.5 | 220.4 | 29.8 |
| 4526 | Spatial Anomaly | 4 | completed | 221.1 | 223.9 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 224.7 | 234.2 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 235.3 | 235.8 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 236.8 | 237.3 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 238.1 |  |  |
| 8962 | A Banner Day | 5 | completed | 330.5 | 331.0 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 331.7 | 337.9 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 338.9 | 341.3 | 2.5 |
| 3780 | Deadstar Annihilation | 6 | accepted | 341.9 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 507.6 | 508.2 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 509.6 | 517.6 | 8.0 |
| 4948 | Release the Hounds  | 6 | completed | 518.6 | 529.3 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 529.9 | 540.2 | 10.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 540.8 | 544.8 | 4.0 |
| 6680 | Nature's Nightlight | 6 | completed | 547.5 | 551.9 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 552.9 | 558.8 | 5.8 |
| 8860 | The Protectors of Celestion | 6 | completed | 559.6 | 1041.1 | 481.4 |
| 6679 | Flower Brigade | 6 | completed | 563.3 | 595.5 | 32.2 |
| 6674 | Catch and Release | 6 | completed | 596.5 | 619.2 | 22.7 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 619.8 | 636.6 | 16.8 |
| 6671 | A Fiery Escape | 6 | accepted | 637.2 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 641.9 | 644.7 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 645.7 | 671.7 | 25.9 |
| 10072 | Support Training: Healing | 6 | completed | 672.4 | 735.1 | 62.7 |
| 6677 | Restoring the Balance | 6 | completed | 735.8 | 758.6 | 22.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 759.9 | 761.3 | 1.4 |
| 9164 | Touring Tremor Ridge | 6 | completed | 761.9 | 767.0 | 5.1 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 767.7 | 804.4 | 36.7 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 805.0 | 805.7 | 0.7 |
| 4541 | Troublesome Tremors | 6 | completed | 806.3 | 817.4 | 11.1 |
| 3777 | By Leaps and Bounds | 6 | accepted | 818.0 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 832.9 | 833.5 | 0.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 834.2 | 838.5 | 4.3 |
| 5317 | An Eye for the Color | 6 | completed | 839.3 | 840.2 | 0.9 |
| 4519 | Protostar SOS | 7 | completed | 840.8 | 841.9 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 842.5 | 853.7 | 11.2 |
| 4528 | Bots Can't Swim | 7 | completed | 854.3 | 861.8 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 862.4 | 882.7 | 20.3 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 883.5 | 898.2 | 14.7 |
| 4536 | Yeti Extermination | 7 | accepted | 898.8 |  |  |
| 4946 | Dragged Off.... | 7 | completed | 931.8 | 945.7 | 13.9 |
| 4951 | Weapons of War | 7 | completed | 947.1 | 955.3 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 956.6 | 960.3 | 3.7 |
| 6618 | Sanctuary Enshrined | 7 | completed | 960.9 | 973.5 | 12.6 |
| 6620 | Predators and Prey | 7 | completed | 974.1 | 1040.4 | 66.3 |
| 6621 | Tools of the Trade | 7 | completed | 1041.7 | 1057.0 | 15.3 |
| 6623 | Stitched Together | 7 | completed | 1057.9 | 1070.6 | 12.7 |
| 6628 | A Heralded Horn | 7 | completed | 1071.5 | 1099.7 | 28.2 |
| 6629 | Watcher's Warning | 7 | completed | 1100.3 | 1139.7 | 39.4 |
| 9025 | An Explorer's Delicacy | 7 | completed | 1140.7 | 1141.3 | 0.6 |
| 6797 | Tampered Signals | 8 | completed | 1142.6 | 1155.5 | 12.9 |
| 6626 | End of the Elders | 8 | completed | 1156.2 | 1168.1 | 12.0 |
| 6622 | Preyfinder's Demise | 8 | completed | 1168.8 | 1178.1 | 9.3 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 1179.0 | 1232.7 | 53.6 |
| 6659 | A Visit to the Doctor | 8 | completed | 1233.5 | 1234.9 | 1.4 |
| 6660 | Information Extraction | 8 | completed | 1235.6 | 1247.0 | 11.4 |
| 6661 | Moodie Necropsy | 8 | completed | 1247.6 | 1257.7 | 10.1 |
| 6662 | Grave Robbery | 8 | accepted | 1258.4 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 1312.1 |  |  |
| 6666 | Bad Vibes | 8 | completed | 1449.1 | 1456.3 | 7.2 |
| 6668 | Science Lesson | 8 | completed | 1456.9 | 1462.6 | 5.7 |
| 4971 | Marooned | 8 | completed | 1464.0 | 1468.8 | 4.9 |
| 3786 | Technical Difficulties | 8 | completed | 1470.2 | 1485.2 | 15.0 |
| 4952 | DRED Reckoning | 8 | accepted | 1486.0 |  |  |
| 3771 | Disturbing Data | 8 | completed | 1519.6 | 1533.9 | 14.3 |
| 3785 | Unwelcome Guests | 8 | completed | 1534.5 | 1551.6 | 17.1 |
| 3765 | He's the Brains | 8 | accepted | 1552.2 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 1641.0 | 1678.8 | 37.9 |
| 4538 | Expensive Diet | 8 | completed | 1679.8 | 1717.4 | 37.6 |
| 4714 | Miner Savior | 9 | completed | 1718.4 | 1746.5 | 28.0 |
| 5024 | Rotten Roan | 9 | completed | 1747.1 | 1758.1 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 1758.7 | 1840.0 | 81.3 |
| 4764 | A Noble Deed | 9 | completed | 1840.6 | 1844.5 | 3.9 |
| 4780 | Sizing Up the Situation | 9 | completed | 1845.1 | 1845.7 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 1846.4 | 1847.0 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 1848.1 | 1861.9 | 13.9 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | completed | 1863.4 | 1932.4 | 69.0 |
| 6998 | Gargantuan Tale | 9 | completed | 1933.0 | 1936.3 | 3.3 |
| 6999 | Hijunga Defenses | 9 | accepted | 1937.1 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 2056.6 | 2066.7 | 10.1 |
| 7022 | Herbal Remedy | 9 | accepted | 2068.2 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 2162.5 | 2163.2 | 0.6 |
| 6968 | Gather the Crew | 10 | accepted | 2163.9 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 2186.4 | 2221.0 | 34.6 |
| 4723 | Thieving Skeech | 10 | completed | 2221.6 | 2235.3 | 13.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 2236.2 | 2307.3 | 71.1 |
| 4711 | Prohibition | 10 | completed | 2326.9 | 2378.7 | 51.8 |
| 3927 | The War On Slush | 10 | accepted | 2398.4 |  |  |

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
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 940/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4536 Yeti Extermination | the objective didn't advance in three tries | kill [16040, 16041, 16042]; objective text: "Kill Yeti in Icemaw Cavern"; progress 0/1000 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 4536 Yeti Extermination | only blocked or optional objectives were left | objectives left: #0 6176 (type 8) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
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
| objective_stuck | 1 | 6999 Hijunga Defenses | the objective didn't advance in three tries | activate [33024]; objective text: "Arm $m(creature=33024)"; progress 0/5 after 3 attempts (16 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 6999 Hijunga Defenses | only blocked or optional objectives were left | objectives left: #0 12750 (type 14) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 7022 Herbal Remedy | the objective didn't advance in three tries | activate [33207]; objective text: "Collect $m(vitem=232)"; progress 0/5 after 3 attempts (31 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 7022 Herbal Remedy | only blocked or optional objectives were left | objectives left: #0 12823 (type 32) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6968 Gather the Crew | the objective didn't advance in three tries | activate [32907]; objective text: "Set travel coordinates on $m(creature=32907) to 7319"; progress 0/3 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |

## Counters

- action_set_in_combat: 2
- action_set_updates: 5
- activations: 358
- amps_taken: 7
- bags_full: 82
- cast_refused_0x33: 32
- cast_refused_0xB6: 25
- casts: 758
- client_packets_received: 87536
- combat_log_entries: 2380
- deaths: 15
- equipped_upgrades: 3
- events_not_started: 1
- fight_notes: 9
- fight_seconds: 817
- fight_secs_died: 3
- fight_secs_futile: 71
- fight_secs_killed: 683
- fight_secs_timeout: 60
- fights_died: 1
- fights_futile: 7
- fights_killed: 145
- fights_timeout: 1
- fights_unfinished: 9
- gm_commands: 2
- holdouts_ended: 3
- junk_deleted: 11
- kills: 145
- loot_granted: 317
- loot_offered: 317
- objective_attempts: 197
- path_missions_tried: 3
- quest_abilities_granted: 15
- quest_abilities_removed: 6
- quest_ability_casts: 13
- quests_completed: 86
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 4}
- spells_started: 2413
- teleports: 36
- time_combat_s: 957
- time_dialog_s: 57
- time_housekeeping_s: 4
- time_loot_s: 134
- time_overhead_s: 142
- time_pump_s: 2421
- time_recover_s: 264
- time_side_s: 41
- time_stuck_s: 352
- time_travel_s: 160
- time_using_s: 702
- training_room_entries: 1
- vacuums: 145
- xp_gm: 1228
- xp_kill: 5804
- xp_kill_events: 162
- xp_other: 578
- xp_quest: 18646
- xp_rest_bonus: 0
- zone_changes: 149
