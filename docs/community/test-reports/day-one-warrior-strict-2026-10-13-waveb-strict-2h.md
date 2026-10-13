# Day one: warrior (Exile), strict mode, 2026-10-13

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `316a4a4d` |
| Start | veteran |
| Result | stopped, level 13 of 15 |
| Runtime | 7260.2 s (budget 7200 s) |
| Quests | 142 completed of 163 attempted |
| Deaths | 186 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.2 |
| 4 | 256.9 |
| 5 | 524.5 |
| 6 | 875.0 |
| 7 | 1359.6 |
| 8 | 1756.9 |
| 9 | 2817.9 |
| 10 | 3653.8 |
| 11 | 4773.2 |
| 12 | 5604.9 |
| 13 | 6401.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 5.7 | 103.0 | 97.3 |
| 3667 | The Tower | 3 | completed | 103.5 | 105.5 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 106.1 | 166.5 | 60.4 |
| 8961 | Wreckage Refuge | 3 | completed | 167.5 | 168.0 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 168.8 | 169.4 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 170.3 | 170.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 171.7 | 172.3 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 172.8 | 256.9 | 84.1 |
| 3741 | Scattered Supplies | 4 | completed | 257.6 | 278.2 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 278.8 | 293.1 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 293.6 | 406.0 | 112.4 |
| 4526 | Spatial Anomaly | 4 | completed | 406.7 | 409.6 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 410.4 | 419.9 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 420.9 | 421.5 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 422.5 | 423.0 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 423.7 |  |  |
| 8962 | A Banner Day | 5 | completed | 554.7 | 555.3 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 555.9 | 562.1 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 563.1 | 564.1 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | accepted | 564.6 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 768.8 | 769.4 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 770.7 | 779.7 | 9.0 |
| 4948 | Release the Hounds  | 6 | completed | 780.7 | 791.4 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 791.9 | 802.1 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 802.8 | 803.4 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 804.0 | 815.0 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 815.6 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 830.3 | 830.9 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 831.5 | 870.2 | 38.7 |
| 4523 | Local Loftite Discoveries | 6 | completed | 870.7 | 875.0 | 4.2 |
| 10070 | Support Training: Tanking | 6 | accepted | 875.5 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 938.7 | 942.8 | 4.1 |
| 6680 | Nature's Nightlight | 6 | completed | 945.5 | 949.8 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 950.8 | 956.4 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 957.3 | 1617.2 | 659.9 |
| 6679 | Flower Brigade | 6 | completed | 960.8 | 1060.0 | 99.2 |
| 6674 | Catch and Release | 6 | completed | 1080.0 | 1216.5 | 136.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1236.1 | 1252.8 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 1253.4 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1258.0 | 1260.7 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1261.7 | 1327.0 | 65.3 |
| 6677 | Restoring the Balance | 6 | completed | 1327.6 | 1350.2 | 22.6 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1351.5 | 1356.2 | 4.7 |
| 5317 | An Eye for the Color | 6 | completed | 1357.1 | 1357.9 | 0.8 |
| 4519 | Protostar SOS | 7 | completed | 1358.5 | 1359.6 | 1.0 |
| 9452 | Venture into Algoroc! | 6 | completed | 1361.0 | 1362.4 | 1.3 |
| 4525 | Repairing the Core | 7 | completed | 1363.7 | 1374.8 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1375.3 | 1382.8 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1383.4 | 1415.5 | 32.1 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1416.3 | 1430.8 | 14.6 |
| 4536 | Yeti Extermination | 7 | accepted | 1431.4 |  |  |
| 4946 | Dragged Off.... | 7 | completed | 1483.9 | 1497.7 | 13.8 |
| 4951 | Weapons of War | 7 | completed | 1499.0 | 1507.2 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 1508.5 | 1512.1 | 3.5 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1512.6 | 1525.0 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 1525.6 | 1616.6 | 91.0 |
| 6621 | Tools of the Trade | 7 | completed | 1617.8 | 1633.0 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 1633.8 | 1646.3 | 12.4 |
| 6628 | A Heralded Horn | 7 | completed | 1647.1 | 1686.6 | 39.5 |
| 6629 | Watcher's Warning | 7 | completed | 1687.2 | 1755.4 | 68.2 |
| 9025 | An Explorer's Delicacy | 7 | completed | 1756.3 | 1756.9 | 0.6 |
| 6797 | Tampered Signals | 8 | completed | 1758.2 | 1771.0 | 12.8 |
| 6626 | End of the Elders | 8 | completed | 1771.6 | 1796.1 | 24.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 1796.7 | 1815.7 | 19.1 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 1816.7 | 1945.8 | 129.1 |
| 6659 | A Visit to the Doctor | 8 | completed | 1946.6 | 1947.9 | 1.3 |
| 6660 | Information Extraction | 8 | completed | 1948.5 | 1959.5 | 11.0 |
| 6661 | Moodie Necropsy | 8 | completed | 1960.1 | 1970.1 | 10.0 |
| 6662 | Grave Robbery | 8 | accepted | 1970.7 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 2024.2 |  |  |
| 6666 | Bad Vibes | 8 | completed | 2275.9 | 2282.9 | 7.0 |
| 6668 | Science Lesson | 8 | completed | 2284.2 | 2289.7 | 5.4 |
| 4971 | Marooned | 8 | completed | 2291.0 | 2295.8 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 2297.9 | 2331.8 | 33.9 |
| 4952 | DRED Reckoning | 8 | accepted | 2333.2 |  |  |
| 3771 | Disturbing Data | 8 | completed | 2366.2 | 2399.4 | 33.2 |
| 3785 | Unwelcome Guests | 8 | completed | 2419.0 | 2481.0 | 62.0 |
| 3765 | He's the Brains | 8 | accepted | 2481.6 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 2617.8 | 2715.9 | 98.1 |
| 4538 | Expensive Diet | 8 | completed | 2717.7 | 2837.6 | 120.0 |
| 4714 | Miner Savior | 9 | completed | 2838.6 | 2904.0 | 65.3 |
| 5024 | Rotten Roan | 9 | completed | 2904.6 | 2915.4 | 10.8 |
| 3912 | Roan Killers | 9 | completed | 2916.0 | 3093.5 | 177.5 |
| 4764 | A Noble Deed | 9 | completed | 3094.1 | 3097.9 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3098.5 | 3099.0 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3099.6 | 3100.2 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 3101.2 | 3115.0 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | completed | 3116.4 | 3291.8 | 175.4 |
| 6998 | Gargantuan Tale | 9 | completed | 3292.4 | 3295.5 | 3.1 |
| 6999 | Hijunga Defenses | 9 | accepted | 3296.1 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 3473.9 | 3483.8 | 9.9 |
| 7022 | Herbal Remedy | 9 | accepted | 3485.2 |  |  |
| 6968 | Gather the Crew | 10 | accepted | 3579.3 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 3601.6 | 3653.8 | 52.2 |
| 4723 | Thieving Skeech | 10 | completed | 3654.6 | 3687.1 | 32.5 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 3706.7 | 3707.2 | 0.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 3708.1 | 3759.9 | 51.8 |
| 4711 | Prohibition | 10 | completed | 3779.5 | 3831.2 | 51.7 |
| 3927 | The War On Slush | 10 | completed | 3850.8 | 3973.2 | 122.4 |
| 3925 | Slushed Away | 10 | completed | 3993.6 | 4149.3 | 155.7 |
| 8857 | Crushing the Crowes | 10 | completed | 4149.8 | 4150.4 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 4151.2 | 4182.0 | 30.7 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 4201.9 | 4403.1 | 201.2 |
| 5408 | A Grim Inquisition | 11 | completed | 4404.5 | 4571.0 | 166.5 |
| 4737 | Freedom at Any Cost | 11 | completed | 4590.6 | 4621.1 | 30.5 |
| 4741 | Breakout | 11 | completed | 4640.7 | 4665.4 | 24.7 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 4666.1 | 4774.1 | 108.0 |
| 4743 | Fiery Vengeance | 11 | accepted | 4774.7 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 4867.0 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 4913.9 | 4986.2 | 72.3 |
| 7618 | Small But Effective | 11 | completed | 5005.8 | 5009.0 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 5009.6 | 5026.6 | 17.0 |
| 8842 | Invading Arachnids | 11 | completed | 5028.0 | 5190.2 | 162.2 |
| 8853 | Silk Prison | 11 | completed | 5190.8 | 5199.0 | 8.2 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | completed | 5199.7 | 5317.1 | 117.4 |
| 8816 | Unwinding Webs | 11 | completed | 5317.7 | 5323.0 | 5.2 |
| 8825 | Popping Spiders | 11 | completed | 5323.8 | 5330.4 | 6.6 |
| 6995 | Primal Extraction | 12 | accepted | 5331.3 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 5332.1 | 5338.7 | 6.6 |
| 6962 | A Caring Nurturer | 12 | completed | 5339.6 | 5361.2 | 21.7 |
| 6963 | Indigenous Mapping | 12 | completed | 5361.8 | 5367.4 | 5.6 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 5368.8 |  |  |
| 4978 | Coming in Hot! | 12 | accepted | 5420.3 |  |  |
| 4982 | Following Orders | 12 | completed | 5424.8 | 5448.6 | 23.9 |
| 4826 | Power Struggle  | 12 | completed | 5468.5 | 5469.5 | 0.9 |
| 4984 | Death from Above | 12 | completed | 5470.2 | 5475.6 | 5.5 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | completed | 5476.6 | 5604.9 | 128.3 |
| 8986 | A Dangerous Discovery | 13 | completed | 5605.9 | 5662.8 | 56.9 |
| 10125 | Expedition: Outpost M-13 | 13 | accepted | 5663.5 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 5675.9 | 5677.8 | 1.9 |
| 7064 | Desperate Times | 13 | completed | 5678.8 | 5697.6 | 18.8 |
| 6897 | Decontamination | 13 | completed | 5698.2 | 5704.9 | 6.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 5705.6 | 5710.1 | 4.5 |
| 6899 | Ring of Fire | 13 | completed | 5710.7 | 5731.8 | 21.1 |
| 6900 | Ravenous Dusk | 13 | completed | 5732.4 | 5733.8 | 1.4 |
| 6901 | The Reaper's Harvest | 13 | completed | 5734.5 | 5740.6 | 6.1 |
| 8750 | To the City of Thayd | 13 | completed | 5741.2 | 5743.9 | 2.7 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 5744.9 | 5749.7 | 4.8 |
| 6905 | Vital Recovery | 13 | completed | 5751.1 | 5794.5 | 43.5 |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | completed | 5795.4 | 5925.3 | 130.0 |
| 6902 | Ravenous Reaping | 13 | completed | 5926.0 | 6049.7 | 123.7 |
| 6903 | Sparks | 13 | completed | 6050.3 | 6105.2 | 54.9 |
| 6904 | Tinder | 13 | completed | 6105.9 | 6137.1 | 31.2 |
| 9136 | Loftite Crystal Skull | 13 | completed | 6138.4 | 6143.3 | 4.8 |
| 5101 | A Sticky Situation | 14 | completed | 6144.4 | 6147.9 | 3.5 |
| 5187 | Ammunition Reloaded! | 14 | completed | 6148.7 | 6401.0 | 252.3 |
| 5182 | Dominion Crash Data | 14 | completed | 6402.9 | 6522.7 | 119.8 |
| 4876 | Migrant Mootation | 14 | completed | 6542.6 | 6711.8 | 169.2 |
| 4760 | The Medical Station | 14 | completed | 6731.4 | 6738.1 | 6.7 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 6739.0 | 6739.6 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 6740.8 | 6863.5 | 122.8 |
| 5183 | Out on a Whim | 14 | completed | 6864.5 | 6875.8 | 11.2 |
| 5014 | The Focus of Air | 14 | completed | 6876.6 | 6878.6 | 2.0 |
| 4944 | Unlikely Heroes | 14 | accepted | 6879.4 |  |  |
| 5181 | Exile Express | 14 | completed | 6918.5 | 6925.7 | 7.2 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 6926.3 | 6929.7 | 3.4 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 6930.3 | 6934.1 | 3.8 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | completed | 6934.7 | 6938.4 | 3.8 |
| 9093 | Talon of Osiric | 14 | completed | 6939.8 | 6944.6 | 4.8 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 6945.7 | 6946.3 | 0.6 |
| 4745 | Chemical Warfare | 15 | completed | 6947.3 | 6967.3 | 19.9 |
| 7120 | WANTED: Stickypaw [GROUP 2+] | 15 | completed | 6967.9 | 7191.7 | 223.8 |
| 4747 | Honey Haulin' | 15 | accepted | 7192.3 |  |  |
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
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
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
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 4944 Unlikely Heroes | the objective didn't advance in three tries | activate [19197, 19199, 19201]; objective text: "Use the Roll Call Sheet to muster recruits"; progress 0/3 after 3 attempts (0 s last) |  |

## Counters

- action_set_updates: 8
- activations: 562
- amps_taken: 10
- bags_full: 225
- cast_refused_0x33: 66
- cast_refused_0xF: 196
- casts: 6498
- client_packets_received: 206760
- combat_log_entries: 8772
- deaths: 186
- equipped_upgrades: 4
- events_not_started: 1
- fight_notes: 40
- fight_seconds: 3770
- fight_secs_died: 855
- fight_secs_futile: 174
- fight_secs_goal: 1
- fight_secs_killed: 1785
- fight_secs_timeout: 955
- fights_died: 109
- fights_futile: 13
- fights_goal: 1
- fights_killed: 196
- fights_timeout: 21
- fights_unfinished: 144
- holdouts_ended: 3
- junk_deleted: 15
- kills: 196
- loot_granted: 466
- loot_offered: 482
- objective_attempts: 353
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 55
- quest_abilities_removed: 10
- quest_ability_casts: 45
- quests_completed: 142
- server_warnings_by_tag: {'Challenge': 5, 'Instance': 3}
- spells_started: 15482
- teleports: 73
- time_combat_s: 3912
- time_dialog_s: 94
- time_housekeeping_s: 5
- time_loot_s: 189
- time_overhead_s: 309
- time_pump_s: 7198
- time_recover_s: 1332
- time_side_s: 54
- time_stuck_s: 811
- time_travel_s: 276
- time_using_s: 1089
- vacuums: 205
- xp_kill: 15518
- xp_kill_events: 261
- xp_other: 2567
- xp_quest: 52393
- xp_rest_bonus: 0
- zone_changes: 269
