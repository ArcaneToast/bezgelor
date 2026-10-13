# Day one: spellslinger (Exile), strict mode, 2026-10-13

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `316a4a4d` |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 7260.3 s (budget 7200 s) |
| Quests | 120 completed of 140 attempted |
| Deaths | 147 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 2.4 |
| 4 | 326.0 |
| 5 | 657.5 |
| 6 | 942.8 |
| 7 | 1338.7 |
| 8 | 2037.4 |
| 9 | 3488.0 |
| 10 | 4357.0 |
| 11 | 6133.0 |
| 12 | 7027.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 4.8 | 111.4 | 106.6 |
| 8961 | Wreckage Refuge | 3 | completed | 112.3 | 112.9 | 0.6 |
| 3667 | The Tower | 3 | completed | 113.6 | 115.6 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 116.2 | 224.2 | 108.1 |
| 10138 | Stormy Weather | 3 | completed | 225.0 | 225.6 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 226.5 | 227.1 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 227.9 | 228.5 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 229.0 | 326.0 | 96.9 |
| 3741 | Scattered Supplies | 4 | completed | 326.7 | 347.3 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 347.8 | 362.1 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 362.7 | 450.0 | 87.3 |
| 4526 | Spatial Anomaly | 4 | completed | 450.7 | 453.6 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 454.4 | 463.9 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 464.7 | 465.3 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 466.3 | 466.8 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 467.5 |  |  |
| 8962 | A Banner Day | 5 | completed | 668.7 | 669.3 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 669.9 | 676.1 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 677.1 | 678.1 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | accepted | 678.6 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 820.3 | 820.9 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 822.2 | 844.0 | 21.8 |
| 4948 | Release the Hounds  | 6 | completed | 845.0 | 855.7 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 856.2 | 866.4 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 867.1 | 867.7 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 868.3 | 879.3 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 879.9 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 894.5 | 895.1 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 895.7 | 936.3 | 40.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 936.9 | 941.1 | 4.2 |
| 5317 | An Eye for the Color | 6 | completed | 941.9 | 942.8 | 0.8 |
| 10043 | Support Training: Healing | 6 | accepted | 943.3 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1006.5 | 1010.1 | 3.6 |
| 6680 | Nature's Nightlight | 6 | completed | 1012.8 | 1017.2 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1018.1 | 1023.8 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1024.6 | 1782.0 | 757.3 |
| 6679 | Flower Brigade | 6 | completed | 1028.2 | 1148.2 | 120.1 |
| 6674 | Catch and Release | 6 | completed | 1149.2 | 1190.8 | 41.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1191.4 | 1208.1 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 1208.7 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1213.2 | 1216.0 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1217.0 | 1288.0 | 71.0 |
| 6677 | Restoring the Balance | 6 | completed | 1288.5 | 1311.2 | 22.6 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1312.5 | 1317.2 | 4.7 |
| 4519 | Protostar SOS | 7 | completed | 1317.9 | 1318.9 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 1319.5 | 1330.6 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1331.2 | 1338.7 | 7.5 |
| 9452 | Venture into Algoroc! | 6 | completed | 1340.1 | 1341.5 | 1.3 |
| 4527 | Irradiated Creatures | 7 | completed | 1342.8 | 1410.5 | 67.7 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1411.2 | 1444.8 | 33.6 |
| 4536 | Yeti Extermination | 7 | accepted | 1464.4 |  |  |
| 4946 | Dragged Off.... | 7 | completed | 1634.1 | 1647.9 | 13.8 |
| 4951 | Weapons of War | 7 | completed | 1649.2 | 1657.4 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 1658.7 | 1662.3 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1662.8 | 1675.3 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 1675.9 | 1780.6 | 104.7 |
| 6621 | Tools of the Trade | 7 | completed | 1782.6 | 1797.8 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 1799.5 | 1811.9 | 12.4 |
| 6628 | A Heralded Horn | 7 | completed | 1813.5 | 1883.3 | 69.8 |
| 6629 | Watcher's Warning | 7 | completed | 1883.9 | 2021.8 | 137.9 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2022.7 | 2023.3 | 0.6 |
| 6797 | Tampered Signals | 8 | completed | 2024.6 | 2037.4 | 12.8 |
| 6626 | End of the Elders | 8 | completed | 2037.9 | 2098.6 | 60.7 |
| 6622 | Preyfinder's Demise | 8 | completed | 2099.2 | 2117.7 | 18.5 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 2118.6 | 2317.1 | 198.4 |
| 6659 | A Visit to the Doctor | 8 | completed | 2317.8 | 2319.2 | 1.3 |
| 6660 | Information Extraction | 8 | completed | 2319.7 | 2330.8 | 11.0 |
| 6661 | Moodie Necropsy | 8 | completed | 2331.4 | 2341.3 | 10.0 |
| 6662 | Grave Robbery | 8 | accepted | 2341.9 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 2395.7 |  |  |
| 6666 | Bad Vibes | 8 | completed | 2698.8 | 2724.9 | 26.1 |
| 6668 | Science Lesson | 8 | completed | 2725.5 | 2730.9 | 5.4 |
| 4971 | Marooned | 8 | completed | 2732.3 | 2737.1 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 2738.4 | 2772.4 | 34.0 |
| 4952 | DRED Reckoning | 8 | accepted | 2792.0 |  |  |
| 3771 | Disturbing Data | 8 | completed | 2825.0 | 2858.2 | 33.2 |
| 3785 | Unwelcome Guests | 8 | completed | 2877.8 | 2978.1 | 100.3 |
| 3765 | He's the Brains | 8 | accepted | 2978.7 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 3092.3 | 3258.8 | 166.5 |
| 4538 | Expensive Diet | 8 | completed | 3259.8 | 3389.0 | 129.3 |
| 4714 | Miner Savior | 9 | completed | 3390.0 | 3488.0 | 98.0 |
| 5024 | Rotten Roan | 9 | completed | 3488.8 | 3499.7 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 3500.2 | 3714.8 | 214.6 |
| 4764 | A Noble Deed | 9 | completed | 3715.4 | 3719.2 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3719.8 | 3720.4 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3721.0 | 3721.5 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 3722.6 | 3736.4 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | completed | 3737.7 | 3928.3 | 190.5 |
| 6998 | Gargantuan Tale | 9 | completed | 3928.8 | 3931.9 | 3.1 |
| 6999 | Hijunga Defenses | 9 | accepted | 3932.5 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 4117.1 | 4127.1 | 10.0 |
| 7022 | Herbal Remedy | 9 | accepted | 4128.7 |  |  |
| 6968 | Gather the Crew | 10 | accepted | 4223.0 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 4245.4 | 4323.8 | 78.4 |
| 4723 | Thieving Skeech | 10 | completed | 4324.5 | 4357.0 | 32.5 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4376.7 | 4377.4 | 0.7 |
| 3915 | A Freebot Puzzle | 10 | completed | 4378.3 | 4430.1 | 51.8 |
| 4711 | Prohibition | 10 | completed | 4449.7 | 4501.5 | 51.7 |
| 3927 | The War On Slush | 10 | completed | 4521.1 | 4968.9 | 447.8 |
| 3925 | Slushed Away | 10 | completed | 4969.5 | 5194.1 | 224.6 |
| 8857 | Crushing the Crowes | 10 | completed | 5213.7 | 5214.3 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 5215.1 | 5226.8 | 11.7 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 5227.7 | 5466.5 | 238.8 |
| 5408 | A Grim Inquisition | 11 | completed | 5467.9 | 5745.8 | 277.9 |
| 4737 | Freedom at Any Cost | 11 | completed | 5746.4 | 5757.9 | 11.5 |
| 4741 | Breakout | 11 | completed | 5758.5 | 5802.2 | 43.7 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 5802.9 | 5953.7 | 150.8 |
| 4743 | Fiery Vengeance | 11 | accepted | 5971.4 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 6006.5 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 6080.1 | 6133.0 | 52.9 |
| 7618 | Small But Effective | 11 | completed | 6133.7 | 6136.9 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 6137.5 | 6154.6 | 17.0 |
| 8842 | Invading Arachnids | 11 | completed | 6156.0 | 6272.9 | 116.9 |
| 8853 | Silk Prison | 11 | completed | 6273.5 | 6281.7 | 8.2 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | completed | 6282.4 | 6472.9 | 190.5 |
| 8816 | Unwinding Webs | 11 | completed | 6473.5 | 6478.8 | 5.3 |
| 8825 | Popping Spiders | 11 | completed | 6479.7 | 6486.4 | 6.7 |
| 6995 | Primal Extraction | 12 | accepted | 6487.3 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 6488.0 | 6494.8 | 6.8 |
| 6962 | A Caring Nurturer | 12 | completed | 6495.6 | 6517.3 | 21.7 |
| 6963 | Indigenous Mapping | 12 | completed | 6517.9 | 6523.7 | 5.7 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 6525.2 |  |  |
| 4978 | Coming in Hot! | 12 | accepted | 6576.7 |  |  |
| 4982 | Following Orders | 12 | completed | 6600.2 | 6624.1 | 23.9 |
| 4826 | Power Struggle  | 12 | completed | 6625.0 | 6625.9 | 0.9 |
| 4984 | Death from Above | 12 | completed | 6626.6 | 6632.1 | 5.5 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | completed | 6633.0 | 6843.6 | 210.6 |
| 8986 | A Dangerous Discovery | 13 | completed | 6844.5 | 6985.8 | 141.2 |
| 10125 | Expedition: Outpost M-13 | 13 | accepted | 6986.4 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 6998.8 | 7000.7 | 1.9 |
| 7064 | Desperate Times | 13 | completed | 7001.7 | 7020.5 | 18.8 |
| 6897 | Decontamination | 13 | completed | 7021.1 | 7027.8 | 6.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 7028.6 | 7033.1 | 4.5 |
| 6899 | Ring of Fire | 13 | completed | 7033.8 | 7054.9 | 21.1 |
| 6900 | Ravenous Dusk | 13 | completed | 7055.5 | 7057.0 | 1.4 |
| 6901 | The Reaper's Harvest | 13 | completed | 7057.6 | 7063.7 | 6.1 |
| 8750 | To the City of Thayd | 13 | completed | 7064.3 | 7067.0 | 2.7 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 7068.0 | 7072.8 | 4.8 |
| 6905 | Vital Recovery | 13 | completed | 7074.2 | 7117.7 | 43.5 |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | accepted | 7118.5 |  |  |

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
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (0 s last) |  |
| teleport_failed | 3 | 10043  | a GM teleport was refused | interacting with teleporter 71123 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | {:training_room, 4821}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10043  | a creature the quest needs has no spawn in the world data | no spawn of [70967] ("M.A.C.") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 940/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4536 Yeti Extermination | the objective didn't advance in three tries | kill [16040, 16041, 16042]; objective text: "Kill Yeti in Icemaw Cavern"; progress 0/1000 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 4536 Yeti Extermination | only blocked or optional objectives were left | objectives left: #0 6176 (type 8) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6662 Grave Robbery | the objective didn't advance in three tries | activate [30871]; objective text: "Dig up Darkloam Graves to steal Moodie Ritual Relics"; progress 0/5 after 3 attempts (17 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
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
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | activate [17397, 17398, 17399]; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 4743 Fiery Vengeance | only blocked or optional objectives were left | objectives left: #0 6553 (type 14), #1 7616 (type 12), #2 7617 (type 12), #3 7618 (type 12) |  |
| unsupported_objective | 1 | 7616 Corrupted Reconnaissance | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Find $(creature=37320)"; progress 0/1 after 1 attempts (0 s last) |  |
| no_live_target | 3 | 7616  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [37320] near their spawns in world 51 |  |
| objective_stuck | 1 | 7616 Corrupted Reconnaissance | the objective didn't advance in three tries | kill [37320]; objective text: "Kill $(creature=37320)"; progress 0/1 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 6995 Primal Extraction | the objective didn't advance in three tries | {:follows_previous, 336}; objective text: "Defend the $(creature=47879)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6995 Primal Extraction | the objective didn't advance in three tries | {:follows_previous, 337}; objective text: "Defend the $(creature=47879)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6995 Primal Extraction | the objective didn't advance in three tries | {:follows_previous, 338}; objective text: "Defend the $(creature=47879)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 6995 Primal Extraction | only blocked or optional objectives were left | objectives left: #0 12699 (type 12), #1 12780 (type 25), #2 12701 (type 12), #3 12961 (type 25), #4 12700 (type 12), #5 12965 (type 25) |  |
| objective_stuck | 1 | 4983 Stone Compatriot Rescue | the objective didn't advance in three tries | activate [19324]; objective text: "Rescue Granok Mercenaries"; progress 0/3 after 3 attempts (16 s last) |  |
| quest_not_achieved | 1 | 4983 Stone Compatriot Rescue | only blocked or optional objectives were left | objectives left: #0 7090 (type 12) |  |
| objective_stuck | 1 | 4978 Coming in Hot! | the objective didn't advance in three tries | location [{51, {4354.560059, -1076.595337, -3725.235596}}]; objective text: "Activate the beacon and defend the Landing Zone"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 10125 Expedition: Outpost M-13 | the objective didn't advance in three tries | location [{22, {-4882.003906, -930.379883, -98.11557}}, {22, {-2574.377686, -779.75415, -3472.964844}}]; objective text: "Save Outpost M-13"; progress 0/1 after 3 attempts (3 s last) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 7
- activations: 508
- amps_taken: 9
- bags_full: 212
- cast_refused_0xA7: 262
- casts: 3741
- client_packets_received: 196011
- combat_log_entries: 10933
- deaths: 147
- equipped_upgrades: 3
- events_not_started: 1
- fight_notes: 40
- fight_seconds: 4137
- fight_secs_died: 833
- fight_secs_futile: 1245
- fight_secs_killed: 1529
- fight_secs_timeout: 530
- fights_died: 88
- fights_futile: 55
- fights_killed: 156
- fights_timeout: 13
- fights_unfinished: 156
- holdouts_ended: 3
- junk_deleted: 16
- kills: 156
- loot_granted: 349
- loot_offered: 366
- objective_attempts: 292
- path_missions_tried: 3
- quest_abilities_granted: 44
- quest_abilities_removed: 8
- quest_ability_casts: 16
- quests_completed: 120
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 4, 'Instance': 3}
- spells_started: 15703
- teleports: 64
- time_combat_s: 4300
- time_dialog_s: 80
- time_housekeeping_s: 5
- time_loot_s: 139
- time_overhead_s: 231
- time_pump_s: 7194
- time_recover_s: 1228
- time_side_s: 37
- time_stuck_s: 772
- time_travel_s: 243
- time_using_s: 996
- vacuums: 164
- xp_kill: 7913
- xp_kill_events: 181
- xp_other: 1115
- xp_quest: 37660
- xp_rest_bonus: 0
- zone_changes: 232
