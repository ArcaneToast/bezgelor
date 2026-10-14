# Day one: engineer (Exile), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `bf570185` |
| Race | human |
| Start | veteran |
| Result | stopped, level 13 of 15 |
| Runtime | 7215.7 s (budget 7200 s) |
| Quests | 125 completed of 152 attempted |
| Deaths | 79 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.0 |
| 4 | 246.4 |
| 5 | 476.6 |
| 6 | 802.4 |
| 7 | 1192.5 |
| 8 | 1696.1 |
| 9 | 2864.5 |
| 10 | 3942.7 |
| 11 | 5016.5 |
| 12 | 5736.9 |
| 13 | 7031.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 5.6 | 84.0 | 78.4 |
| 3667 | The Tower | 3 | completed | 84.5 | 86.5 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 87.0 | 133.6 | 46.6 |
| 8961 | Wreckage Refuge | 3 | completed | 134.6 | 135.2 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 136.0 | 136.5 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 137.4 | 138.0 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 138.9 | 139.4 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 140.0 | 246.4 | 106.4 |
| 3741 | Scattered Supplies | 4 | completed | 247.1 | 267.7 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 268.3 | 282.5 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 283.3 | 346.0 | 62.7 |
| 4526 | Spatial Anomaly | 4 | completed | 346.7 | 349.5 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 350.3 | 359.8 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 360.7 | 361.2 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 362.2 | 362.8 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 363.5 |  |  |
| 8962 | A Banner Day | 5 | completed | 524.0 | 524.5 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 525.2 | 531.4 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 532.4 | 533.4 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | accepted | 533.9 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 681.3 | 681.9 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 683.2 | 699.0 | 15.9 |
| 4948 | Release the Hounds  | 6 | completed | 700.0 | 710.7 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 711.3 | 721.5 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 722.1 | 722.8 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 723.3 | 734.3 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 734.9 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 749.7 | 750.2 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 750.8 | 797.6 | 46.8 |
| 4523 | Local Loftite Discoveries | 6 | completed | 798.2 | 802.4 | 4.2 |
| 10070 | Support Training: Tanking | 6 | accepted | 803.0 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 866.2 | 870.3 | 4.1 |
| 6680 | Nature's Nightlight | 6 | completed | 873.0 | 877.3 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 878.3 | 884.0 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 884.8 | 1540.3 | 655.5 |
| 6679 | Flower Brigade | 6 | completed | 888.3 | 1031.9 | 143.6 |
| 6674 | Catch and Release | 6 | completed | 1032.9 | 1055.4 | 22.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1056.0 | 1072.7 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 1073.3 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1077.9 | 1080.7 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1081.6 | 1159.6 | 78.0 |
| 6677 | Restoring the Balance | 6 | completed | 1160.2 | 1182.8 | 22.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 1184.1 | 1185.4 | 1.3 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1186.0 | 1190.7 | 4.7 |
| 5317 | An Eye for the Color | 6 | completed | 1191.6 | 1192.5 | 0.8 |
| 4519 | Protostar SOS | 7 | completed | 1193.2 | 1194.2 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 1194.8 | 1205.9 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1206.5 | 1214.0 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1214.5 | 1261.0 | 46.5 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1261.8 | 1276.3 | 14.6 |
| 4536 | Yeti Extermination | 7 | accepted | 1276.9 |  |  |
| 4946 | Dragged Off.... | 7 | completed | 1358.5 | 1372.3 | 13.8 |
| 4951 | Weapons of War | 7 | completed | 1373.6 | 1381.8 | 8.1 |
| 6619 | The Watcher's Way | 7 | completed | 1383.1 | 1386.6 | 3.5 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1387.2 | 1399.6 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 1400.2 | 1539.8 | 139.5 |
| 6621 | Tools of the Trade | 7 | completed | 1541.0 | 1556.2 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 1557.1 | 1569.6 | 12.5 |
| 6628 | A Heralded Horn | 7 | completed | 1570.4 | 1603.0 | 32.6 |
| 6629 | Watcher's Warning | 7 | completed | 1603.6 | 1696.1 | 92.5 |
| 9025 | An Explorer's Delicacy | 7 | completed | 1697.0 | 1697.6 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 1698.9 | 1718.4 | 19.5 |
| 6797 | Tampered Signals | 8 | completed | 1719.0 | 1731.8 | 12.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 1732.4 | 1752.2 | 19.8 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted | 1753.1 |  |  |
| 6660 | Information Extraction | 8 | completed | 1882.4 | 1893.8 | 11.4 |
| 6661 | Moodie Necropsy | 8 | completed | 1894.4 | 1904.4 | 10.0 |
| 6662 | Grave Robbery | 8 | accepted | 1905.0 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 1958.4 |  |  |
| 6666 | Bad Vibes | 8 | completed | 2181.7 | 2188.7 | 7.0 |
| 6668 | Science Lesson | 8 | completed | 2189.2 | 2194.7 | 5.4 |
| 6659 | A Visit to the Doctor | 8 | completed | 2195.7 | 2197.1 | 1.3 |
| 4971 | Marooned | 8 | completed | 2198.4 | 2203.2 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 2204.0 | 2204.6 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 2205.7 | 2220.6 | 15.0 |
| 4952 | DRED Reckoning | 8 | accepted | 2221.2 |  |  |
| 3771 | Disturbing Data | 8 | completed | 2254.2 | 2268.4 | 14.2 |
| 3785 | Unwelcome Guests | 8 | completed | 2269.0 | 2356.3 | 87.3 |
| 3765 | He's the Brains | 8 | accepted | 2356.9 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | accepted | 2521.7 |  |  |
| 4538 | Expensive Diet | 8 | completed | 2666.6 | 2770.2 | 103.6 |
| 4714 | Miner Savior | 9 | completed | 2771.2 | 2864.5 | 93.3 |
| 5024 | Rotten Roan | 9 | completed | 2865.3 | 2876.3 | 11.0 |
| 3912 | Roan Killers | 9 | completed | 2876.9 | 3077.6 | 200.7 |
| 4764 | A Noble Deed | 9 | completed | 3078.2 | 3082.0 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3082.6 | 3083.2 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3083.8 | 3084.3 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 3085.4 | 3099.2 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted | 3100.6 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 3263.2 | 3304.3 | 41.1 |
| 6999 | Hijunga Defenses | 9 | accepted | 3304.9 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 3464.1 | 3474.1 | 10.0 |
| 7022 | Herbal Remedy | 9 | accepted | 3475.6 |  |  |
| 6968 | Gather the Crew | 10 | accepted | 3569.9 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 3592.3 | 3641.4 | 49.1 |
| 4723 | Thieving Skeech | 10 | completed | 3642.0 | 3655.6 | 13.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 3656.4 | 3750.6 | 94.2 |
| 4711 | Prohibition | 10 | completed | 3770.3 | 3822.0 | 51.7 |
| 3927 | The War On Slush | 10 | completed | 3822.6 | 3945.3 | 122.7 |
| 3925 | Slushed Away | 10 | completed | 3946.1 | 4129.0 | 182.9 |
| 8857 | Crushing the Crowes | 10 | completed | 4129.6 | 4130.1 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 4131.0 | 4142.7 | 11.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4143.6 | 4144.2 | 0.6 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | accepted | 4144.8 |  |  |
| 5408 | A Grim Inquisition | 11 | completed | 4278.6 | 4444.2 | 165.6 |
| 4737 | Freedom at Any Cost | 11 | completed | 4444.8 | 4475.3 | 30.5 |
| 4741 | Breakout | 11 | completed | 4494.9 | 4519.6 | 24.7 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 4520.3 | 4655.8 | 135.6 |
| 4743 | Fiery Vengeance | 11 | accepted | 4656.5 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 4844.4 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 4876.9 | 4892.4 | 15.5 |
| 7618 | Small But Effective | 11 | completed | 4893.0 | 4896.2 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 4896.8 | 4913.8 | 17.0 |
| 8842 | Invading Arachnids | 11 | completed | 4915.1 | 5016.5 | 101.4 |
| 8853 | Silk Prison | 11 | completed | 5017.3 | 5025.5 | 8.2 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | accepted | 5026.2 |  |  |
| 8825 | Popping Spiders | 11 | completed | 5167.0 | 5212.5 | 45.5 |
| 8816 | Unwinding Webs | 11 | completed | 5213.2 | 5218.4 | 5.2 |
| 7028 | Surf's Way Up | 12 | completed | 5219.8 | 5226.4 | 6.6 |
| 6995 | Primal Extraction | 12 | accepted | 5227.0 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 5228.0 | 5249.7 | 21.7 |
| 6963 | Indigenous Mapping | 12 | completed | 5250.3 | 5255.9 | 5.6 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 5257.3 |  |  |
| 4978 | Coming in Hot! | 12 | accepted | 5308.8 |  |  |
| 4982 | Following Orders | 12 | completed | 5313.3 | 5318.1 | 4.9 |
| 4826 | Power Struggle  | 12 | completed | 5319.0 | 5320.0 | 0.9 |
| 4984 | Death from Above | 12 | completed | 5320.7 | 5326.2 | 5.5 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | accepted | 5327.1 |  |  |
| 8986 | A Dangerous Discovery | 13 | completed | 5459.0 | 5605.1 | 146.0 |
| 10125 | Expedition: Outpost M-13 | 13 | accepted | 5605.7 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 5618.1 | 5620.0 | 1.9 |
| 7064 | Desperate Times | 13 | completed | 5621.0 | 5639.8 | 18.8 |
| 6897 | Decontamination | 13 | completed | 5640.4 | 5647.2 | 6.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 5647.8 | 5652.3 | 4.6 |
| 6899 | Ring of Fire | 13 | completed | 5653.0 | 5674.2 | 21.2 |
| 6900 | Ravenous Dusk | 13 | completed | 5674.8 | 5676.2 | 1.4 |
| 6901 | The Reaper's Harvest | 13 | completed | 5676.9 | 5683.0 | 6.1 |
| 8750 | To the City of Thayd | 13 | completed | 5683.6 | 5686.3 | 2.7 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 5687.3 | 5692.1 | 4.8 |
| 6905 | Vital Recovery | 13 | completed | 5693.5 | 5736.9 | 43.5 |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | completed | 5737.9 | 5829.7 | 91.8 |
| 6902 | Ravenous Reaping | 13 | completed | 5830.4 | 6070.5 | 240.1 |
| 6903 | Sparks | 13 | completed | 6071.1 | 6113.6 | 42.5 |
| 6904 | Tinder | 13 | completed | 6115.0 | 6158.4 | 43.4 |
| 9136 | Loftite Crystal Skull | 13 | completed | 6159.7 | 6164.6 | 4.8 |
| 5101 | A Sticky Situation | 14 | completed | 6166.5 | 6170.0 | 3.5 |
| 5187 | Ammunition Reloaded! | 14 | completed | 6170.8 | 6513.8 | 343.0 |
| 5182 | Dominion Crash Data | 14 | accepted | 6514.8 |  |  |
| 4876 | Migrant Mootation | 14 | completed | 6782.3 | 7023.7 | 241.4 |
| 4760 | The Medical Station | 14 | completed | 7024.4 | 7031.0 | 6.7 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 7032.1 | 7032.7 | 0.6 |
| 4814 | Keeping the Lights On | 14 | achieved | 7033.9 |  |  |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |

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
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (0 s last) |  |
| teleport_failed | 3 | 10070  | a GM teleport was refused | interacting with teleporter 71124 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | {:training_room, 4819}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10070  | a creature the quest needs has no spawn in the world data | no spawn of [70975] ("Holo-Assailant") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | activate [70975]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 940/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4536 Yeti Extermination | the objective didn't advance in three tries | kill [16040, 16041, 16042]; objective text: "Kill Yeti in Icemaw Cavern"; progress 0/1000 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 4536 Yeti Extermination | only blocked or optional objectives were left | objectives left: #0 6176 (type 8) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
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
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld for world 51 {3202.64, -930.9461, -2923.296}; server said [""] |  |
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
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | activate [17397, 17398, 17399]; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (11 s last) |  |
| quest_not_achieved | 1 | 4743 Fiery Vengeance | only blocked or optional objectives were left | objectives left: #0 6553 (type 14), #1 7616 (type 12), #2 7617 (type 12), #3 7618 (type 12) |  |
| unsupported_objective | 1 | 7616 Corrupted Reconnaissance | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Find $(creature=37320)"; progress 0/1 after 1 attempts (0 s last) |  |
| no_live_target | 3 | 7616  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [37320] near their spawns in world 51 |  |
| objective_stuck | 1 | 7616 Corrupted Reconnaissance | the objective didn't advance in three tries | kill [37320]; objective text: "Kill $(creature=37320)"; progress 0/1 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 7108 WANTED: Darkbite [GROUP 2+] | the objective didn't advance in three tries | kill [33850]; objective text: "Kill $(creature=33850)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7108 WANTED: Darkbite [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 13078 (type 2) |  |
| objective_stuck | 1 | 6995 Primal Extraction | the objective didn't advance in three tries | {:follows_previous, 336}; objective text: "Defend the $(creature=47879)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6995 Primal Extraction | the objective didn't advance in three tries | {:follows_previous, 337}; objective text: "Defend the $(creature=47879)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6995 Primal Extraction | the objective didn't advance in three tries | {:follows_previous, 338}; objective text: "Defend the $(creature=47879)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 6995 Primal Extraction | only blocked or optional objectives were left | objectives left: #0 12699 (type 12), #1 12780 (type 25), #2 12701 (type 12), #3 12961 (type 25), #4 12700 (type 12), #5 12965 (type 25) |  |
| objective_stuck | 1 | 4983 Stone Compatriot Rescue | the objective didn't advance in three tries | activate [19324]; objective text: "Rescue Granok Mercenaries"; progress 0/3 after 3 attempts (16 s last) |  |
| quest_not_achieved | 1 | 4983 Stone Compatriot Rescue | only blocked or optional objectives were left | objectives left: #0 7090 (type 12) |  |
| objective_stuck | 1 | 4978 Coming in Hot! | the objective didn't advance in three tries | location [{51, {4354.560059, -1076.595337, -3725.235596}}]; objective text: "Activate the beacon and defend the Landing Zone"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4973 WANTED: The Dredger [GROUP 2+] | the objective didn't advance in three tries | kill [18630]; objective text: "Kill the Dredger"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 4973 WANTED: The Dredger [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 7051 (type 2) |  |
| objective_stuck | 1 | 10125 Expedition: Outpost M-13 | the objective didn't advance in three tries | location [{22, {-4882.003906, -930.379883, -98.11557}}, {22, {-2574.377686, -779.75415, -3472.964844}}]; objective text: "Save Outpost M-13"; progress 0/1 after 3 attempts (3 s last) |  |
| no_live_target | 4 | 5182  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [19118, 19335] near their spawns in world 51 |  |
| objective_stuck | 1 | 5182 Dominion Crash Data | the objective didn't advance in three tries | kill [18901, 19118, 19335, 47895, 61628]; objective text: "Collect $m(vitem=283)"; progress 3/8 after 3 attempts (5 s last) |  |
| quest_not_achieved | 1 | 5182 Dominion Crash Data | only blocked or optional objectives were left | objectives left: #0 7514 (type 32) |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_in_combat: 5
- action_set_updates: 8
- activations: 503
- amps_taken: 10
- bags_full: 170
- cast_refused_0x33: 68
- cast_refused_0xF: 2
- casts: 2578
- client_packets_received: 234612
- combat_log_entries: 9317
- creatures_avoided: 13
- deaths: 79
- equipped_upgrades: 6
- events_not_started: 1
- fight_notes: 40
- fight_seconds: 3117
- fight_secs_died: 638
- fight_secs_futile: 80
- fight_secs_killed: 2279
- fight_secs_timeout: 120
- fights_died: 31
- fights_futile: 8
- fights_killed: 214
- fights_timeout: 2
- fights_unfinished: 41
- holdouts_ended: 3
- junk_deleted: 9
- kills: 214
- loot_granted: 446
- loot_offered: 463
- objective_attempts: 341
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 112
- quest_abilities_removed: 10
- quest_ability_casts: 39
- quests_completed: 125
- repairs: 13
- repairs_refused: 1
- retreats: 38
- server_warnings_by_tag: {'Ability': 5, 'Challenge': 9, 'Instance': 3, 'Repair': 1}
- spells_started: 12046
- teleports: 135
- time_combat_s: 3227
- time_dialog_s: 85
- time_housekeeping_s: 10
- time_loot_s: 181
- time_overhead_s: 339
- time_pump_s: 7110
- time_recover_s: 1947
- time_side_s: 32
- time_stuck_s: 1241
- time_travel_s: 398
- time_using_s: 997
- vacuums: 210
- xp_kill: 15236
- xp_kill_events: 211
- xp_other: 2567
- xp_quest: 41597
- xp_rest_bonus: 0
- zone_changes: 345
