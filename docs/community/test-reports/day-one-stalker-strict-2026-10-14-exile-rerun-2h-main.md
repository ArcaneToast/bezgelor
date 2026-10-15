# Day one: stalker (Exile), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `11203e63` |
| Race | human |
| Start | veteran |
| Result | stopped, level 13 of 15 |
| Runtime | 7252.7 s (budget 7200 s) |
| Quests | 124 completed of 149 attempted |
| Deaths | 85 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m DAY_ONE_CLASSES=stalker DAY_ONE_CSI=0 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.7 |
| 4 | 325.2 |
| 5 | 590.7 |
| 6 | 955.3 |
| 7 | 1325.9 |
| 8 | 1747.4 |
| 9 | 3250.8 |
| 10 | 4050.0 |
| 11 | 5366.7 |
| 12 | 6074.6 |
| 13 | 7113.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 6.3 | 150.6 | 144.3 |
| 3667 | The Tower | 3 | completed | 151.3 | 153.3 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 153.8 | 213.4 | 59.6 |
| 8961 | Wreckage Refuge | 3 | completed | 214.2 | 214.8 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 215.6 | 216.2 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 217.1 | 217.6 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 218.5 | 219.0 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 219.6 | 326.7 | 107.1 |
| 3741 | Scattered Supplies | 4 | completed | 327.2 | 347.8 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 348.4 | 362.6 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 363.2 | 441.8 | 78.6 |
| 4526 | Spatial Anomaly | 4 | completed | 442.5 | 445.3 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 446.2 | 455.6 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 456.5 | 457.1 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 458.1 | 458.6 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 459.3 |  |  |
| 8962 | A Banner Day | 5 | completed | 632.3 | 632.8 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 633.5 | 639.7 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 640.7 | 641.7 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | accepted | 642.2 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 768.7 | 769.3 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 771.4 | 780.4 | 9.0 |
| 4948 | Release the Hounds  | 6 | completed | 781.4 | 792.0 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 792.6 | 802.8 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 803.5 | 804.1 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 804.7 | 815.7 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 816.3 | 906.2 | 89.9 |
| 8953 | The Algoroc Accord | 6 | completed | 906.8 | 907.4 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 908.0 | 955.3 | 47.3 |
| 4523 | Local Loftite Discoveries | 6 | completed | 955.9 | 960.1 | 4.2 |
| 10070 | Support Training: Tanking | 6 | accepted | 960.7 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1023.9 | 1028.4 | 4.5 |
| 6680 | Nature's Nightlight | 6 | completed | 1031.1 | 1035.5 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1036.5 | 1042.1 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1043.0 | 1683.1 | 640.1 |
| 6679 | Flower Brigade | 6 | completed | 1046.5 | 1186.4 | 139.9 |
| 6674 | Catch and Release | 6 | completed | 1187.4 | 1209.9 | 22.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1210.5 | 1227.2 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 1227.7 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1232.3 | 1235.1 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1236.1 | 1302.7 | 66.6 |
| 6677 | Restoring the Balance | 6 | completed | 1303.2 | 1325.8 | 22.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 1327.3 | 1328.7 | 1.3 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1329.2 | 1334.0 | 4.7 |
| 5317 | An Eye for the Color | 6 | completed | 1334.9 | 1335.7 | 0.8 |
| 4519 | Protostar SOS | 7 | completed | 1336.3 | 1337.3 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 1337.9 | 1349.0 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1349.5 | 1357.0 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1357.6 | 1416.5 | 58.9 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1417.3 | 1431.8 | 14.6 |
| 4536 | Yeti Extermination | 7 | completed | 1432.4 | 1486.9 | 54.5 |
| 4946 | Dragged Off.... | 7 | completed | 1487.6 | 1501.7 | 14.1 |
| 4951 | Weapons of War | 7 | completed | 1503.0 | 1511.1 | 8.1 |
| 6619 | The Watcher's Way | 7 | completed | 1512.5 | 1516.0 | 3.5 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1516.6 | 1529.0 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 1529.5 | 1682.5 | 153.0 |
| 6621 | Tools of the Trade | 7 | completed | 1683.7 | 1698.9 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 1699.8 | 1712.2 | 12.4 |
| 6628 | A Heralded Horn | 7 | completed | 1713.0 | 1747.4 | 34.4 |
| 6629 | Watcher's Warning | 7 | completed | 1748.0 | 1887.9 | 139.8 |
| 9025 | An Explorer's Delicacy | 7 | completed | 1888.8 | 1889.4 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 1890.8 | 1922.3 | 31.6 |
| 6797 | Tampered Signals | 8 | completed | 1922.9 | 1935.7 | 12.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 1936.3 | 1951.1 | 14.8 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted | 1952.0 |  |  |
| 6660 | Information Extraction | 8 | completed | 2201.0 | 2231.3 | 30.3 |
| 6661 | Moodie Necropsy | 8 | completed | 2231.9 | 2241.8 | 10.0 |
| 6662 | Grave Robbery | 8 | accepted | 2242.4 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 2316.5 |  |  |
| 6666 | Bad Vibes | 8 | completed | 2557.3 | 2564.3 | 7.0 |
| 6668 | Science Lesson | 8 | completed | 2564.9 | 2570.3 | 5.4 |
| 6659 | A Visit to the Doctor | 8 | completed | 2571.3 | 2572.7 | 1.3 |
| 4971 | Marooned | 8 | completed | 2574.0 | 2578.8 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 2579.6 | 2580.2 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 2581.2 | 2596.1 | 14.9 |
| 4952 | DRED Reckoning | 8 | accepted | 2596.7 |  |  |
| 3771 | Disturbing Data | 8 | completed | 2629.7 | 2643.9 | 14.2 |
| 3785 | Unwelcome Guests | 8 | completed | 2644.4 | 2749.7 | 105.3 |
| 3765 | He's the Brains | 8 | accepted | 2750.3 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | accepted | 2936.5 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3101.5 | 3250.8 | 149.3 |
| 4714 | Miner Savior | 9 | completed | 3251.9 | 3307.9 | 56.0 |
| 5024 | Rotten Roan | 9 | completed | 3308.6 | 3319.4 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 3320.0 | 3453.1 | 133.1 |
| 4764 | A Noble Deed | 9 | completed | 3453.8 | 3457.5 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3458.1 | 3458.7 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3459.3 | 3459.8 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 3460.9 | 3474.7 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted | 3476.0 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 3630.5 | 3652.6 | 22.1 |
| 6999 | Hijunga Defenses | 9 | accepted | 3653.2 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 3816.0 | 3825.9 | 9.9 |
| 7022 | Herbal Remedy | 9 | accepted | 3827.3 |  |  |
| 6968 | Gather the Crew | 10 | accepted | 3921.6 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 3943.8 | 3983.2 | 39.4 |
| 4723 | Thieving Skeech | 10 | completed | 3983.8 | 3997.3 | 13.5 |
| 3915 | A Freebot Puzzle | 10 | completed | 3998.1 | 4050.0 | 51.8 |
| 4711 | Prohibition | 10 | completed | 4071.4 | 4123.4 | 52.1 |
| 3927 | The War On Slush | 10 | completed | 4143.2 | 4216.2 | 73.0 |
| 3925 | Slushed Away | 10 | completed | 4216.8 | 4456.3 | 239.4 |
| 8857 | Crushing the Crowes | 10 | completed | 4456.9 | 4457.4 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 4458.3 | 4470.0 | 11.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4470.9 | 4471.5 | 0.6 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | accepted | 4472.1 |  |  |
| 5408 | A Grim Inquisition | 11 | accepted | 4594.2 |  |  |
| 4743 | Fiery Vengeance | 11 | accepted | 4872.1 |  |  |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 4947.1 | 5085.1 | 138.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 5085.7 | 5116.2 | 30.5 |
| 4741 | Breakout | 11 | completed | 5135.8 | 5179.6 | 43.7 |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 5199.6 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 5227.5 | 5257.8 | 30.3 |
| 7618 | Small But Effective | 11 | completed | 5258.4 | 5261.6 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 5262.2 | 5279.2 | 17.0 |
| 8842 | Invading Arachnids | 11 | completed | 5280.6 | 5366.7 | 86.1 |
| 8853 | Silk Prison | 11 | completed | 5367.4 | 5375.9 | 8.5 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | accepted | 5376.6 |  |  |
| 8825 | Popping Spiders | 11 | completed | 5541.2 | 5586.4 | 45.2 |
| 8816 | Unwinding Webs | 11 | completed | 5587.0 | 5592.2 | 5.2 |
| 7028 | Surf's Way Up | 12 | completed | 5593.6 | 5600.2 | 6.6 |
| 6995 | Primal Extraction | 12 | accepted | 5600.8 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 5601.8 | 5624.7 | 22.9 |
| 6963 | Indigenous Mapping | 12 | completed | 5625.3 | 5630.9 | 5.6 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 5632.3 |  |  |
| 4978 | Coming in Hot! | 12 | accepted | 5683.7 |  |  |
| 4982 | Following Orders | 12 | completed | 5688.2 | 5693.1 | 4.9 |
| 4826 | Power Struggle  | 12 | completed | 5694.0 | 5694.9 | 0.9 |
| 4984 | Death from Above | 12 | completed | 5695.6 | 5701.1 | 5.5 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | accepted | 5702.0 |  |  |
| 8986 | A Dangerous Discovery | 13 | completed | 5827.0 | 5943.2 | 116.2 |
| 10125 | Expedition: Outpost M-13 | 13 | accepted | 5943.8 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 5956.2 | 5958.3 | 2.2 |
| 7064 | Desperate Times | 13 | completed | 5959.3 | 5978.1 | 18.8 |
| 6897 | Decontamination | 13 | completed | 5978.7 | 5985.4 | 6.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 5986.1 | 5990.6 | 4.5 |
| 6899 | Ring of Fire | 13 | completed | 5991.2 | 6012.3 | 21.1 |
| 6900 | Ravenous Dusk | 13 | completed | 6012.9 | 6014.3 | 1.4 |
| 6901 | The Reaper's Harvest | 13 | completed | 6014.9 | 6021.0 | 6.1 |
| 8750 | To the City of Thayd | 13 | completed | 6021.6 | 6024.0 | 2.4 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 6024.9 | 6029.8 | 4.8 |
| 6905 | Vital Recovery | 13 | completed | 6031.1 | 6074.6 | 43.5 |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | completed | 6075.6 | 6164.6 | 89.0 |
| 6902 | Ravenous Reaping | 13 | completed | 6165.2 | 6388.9 | 223.7 |
| 6903 | Sparks | 13 | completed | 6389.5 | 6441.8 | 52.3 |
| 6904 | Tinder | 13 | completed | 6443.2 | 6485.3 | 42.2 |
| 9136 | Loftite Crystal Skull | 13 | completed | 6486.7 | 6491.5 | 4.8 |
| 5101 | A Sticky Situation | 14 | completed | 6493.4 | 6496.9 | 3.5 |
| 5187 | Ammunition Reloaded! | 14 | completed | 6497.8 | 6756.5 | 258.7 |
| 5182 | Dominion Crash Data | 14 | completed | 6757.4 | 7113.7 | 356.3 |
| 4876 | Migrant Mootation | 14 | achieved | 7114.7 |  |  |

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
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| teleport_failed | 3 | 10070  | a GM teleport was refused | interacting with teleporter 71124 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | {:training_room, 4819}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10070  | a creature the quest needs has no spawn in the world data | no spawn of [70975] ("Holo-Assailant") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | activate [70975]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 940/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| teleport_failed | 2 |  | a GM teleport was refused | no ServerChangeWorld for world 51 {2166.392, -910.5014, -1883.116}; server said [""] |  |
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
| action_set_refused | 1 |  | an action set change was refused | ClientRequestActionSetChanges refused (result 0x1B): las [23148, 23161, 23173, 23183, 32336, 23500, 23699, 23892] tiers %{23148 => 2} amps [208, 209, 210, 211, 212, 233, 234] |  |
| objective_stuck | 1 | 3913 WANTED: Blackpaw [GROUP 2+] | the objective didn't advance in three tries | kill [13803]; objective text: "Kill $(creature=13803)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 3913 WANTED: Blackpaw [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 5097 (type 2) |  |
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld for world 51 {4440.15, -1105.721, -3939.031}; server said [""] |  |
| objective_stuck | 1 | 5408 A Grim Inquisition | the objective didn't advance in three tries | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 5408 A Grim Inquisition | only blocked or optional objectives were left | objectives left: #1 7910 (type 2) |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | activate [17397, 17398, 17399]; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 4743 Fiery Vengeance | only blocked or optional objectives were left | objectives left: #0 6553 (type 14), #1 7616 (type 12), #2 7617 (type 12), #3 7618 (type 12) |  |
| unsupported_objective | 1 | 7616 Corrupted Reconnaissance | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Find $(creature=37320)"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 7616 Corrupted Reconnaissance | the objective didn't advance in three tries | kill [37320]; objective text: "Kill $(creature=37320)"; progress 0/1 after 3 attempts (0 s last) |  |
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
| no_live_target | 3 | 5182  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [19118, 19335, 61628] near their spawns in world 51 |  |

## Counters

- action_set_in_combat: 5
- action_set_updates: 8
- activations: 498
- amps_taken: 10
- bags_full: 164
- cast_refused_0x35: 348
- cast_refused_0xB6: 137
- cast_refused_0xF: 5
- casts: 4460
- client_packets_received: 236716
- combat_log_entries: 12486
- creatures_avoided: 10
- deaths: 85
- equipped_upgrades: 3
- events_not_started: 1
- fight_notes: 29
- fight_seconds: 2742
- fight_secs_died: 416
- fight_secs_futile: 30
- fight_secs_killed: 2236
- fight_secs_timeout: 60
- fights_died: 26
- fights_futile: 2
- fights_killed: 235
- fights_timeout: 1
- fights_unfinished: 29
- holdouts_ended: 3
- junk_deleted: 22
- kills: 235
- loot_granted: 433
- loot_offered: 468
- objective_attempts: 341
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 101
- quest_abilities_removed: 10
- quest_ability_casts: 41
- quests_completed: 124
- repairs: 11
- repairs_refused: 4
- retreats: 32
- server_warnings_by_tag: {'Ability': 6, 'Challenge': 6, 'Instance': 3, 'Repair': 4}
- spells_started: 12828
- teleports: 125
- time_combat_s: 2871
- time_dialog_s: 84
- time_housekeeping_s: 12
- time_loot_s: 208
- time_overhead_s: 323
- time_pump_s: 7156
- time_recover_s: 2220
- time_side_s: 31
- time_stuck_s: 1196
- time_travel_s: 516
- time_using_s: 987
- vacuums: 225
- xp_kill: 16847
- xp_kill_events: 232
- xp_other: 2030
- xp_quest: 39348
- xp_rest_bonus: 0
- zone_changes: 326
