# Day one: esper (Exile), fast mode, 2026-10-12

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `4875267b` |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 4419.3 s (budget 5400 s) |
| Quests | 140 completed of 161 attempted |
| Deaths | 42 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=fast DAY_ONE_TIME_BUDGET=5400 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 2.7 |
| 4 | 101.6 |
| 5 | 243.7 |
| 6 | 356.2 |
| 7 | 688.4 |
| 8 | 1062.9 |
| 9 | 1510.4 |
| 10 | 1961.2 |
| 11 | 2591.1 |
| 12 | 3122.8 |
| 13 | 3379.4 |
| 14 | 3910.7 |
| 15 | 4414.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 5.1 | 65.1 | 59.9 |
| 3667 | The Tower | 3 | completed | 65.6 | 67.6 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 68.2 | 96.4 | 28.2 |
| 8961 | Wreckage Refuge | 3 | completed | 97.2 | 97.8 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 98.6 | 99.1 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 100.1 | 102.3 | 2.2 |
| 3671 | Setting Up Camp | 4 | completed | 103.1 | 103.7 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 104.2 | 158.4 | 54.1 |
| 3741 | Scattered Supplies | 4 | completed | 158.9 | 179.5 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 180.1 | 194.3 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 194.9 | 229.8 | 34.9 |
| 4526 | Spatial Anomaly | 4 | completed | 230.5 | 233.4 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 234.2 | 243.7 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 244.7 | 245.3 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 246.2 | 246.8 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 247.5 |  |  |
| 8962 | A Banner Day | 5 | completed | 346.3 | 346.9 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 347.5 | 353.8 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 354.7 | 357.2 | 2.5 |
| 3780 | Deadstar Annihilation | 6 | accepted | 357.8 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 529.7 | 530.3 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 531.6 | 539.8 | 8.2 |
| 4948 | Release the Hounds  | 6 | completed | 540.8 | 551.6 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 552.3 | 562.6 | 10.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 563.2 | 567.2 | 4.0 |
| 6680 | Nature's Nightlight | 6 | completed | 569.9 | 574.3 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 575.3 | 581.1 | 5.8 |
| 8860 | The Protectors of Celestion | 6 | completed | 582.0 | 1062.9 | 481.0 |
| 6679 | Flower Brigade | 6 | completed | 585.6 | 619.6 | 34.0 |
| 6674 | Catch and Release | 6 | completed | 620.6 | 643.4 | 22.7 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 644.0 | 660.7 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 661.3 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 666.0 | 668.8 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 669.8 | 688.4 | 18.6 |
| 10072 | Support Training: Healing | 6 | completed | 689.2 | 751.9 | 62.7 |
| 6677 | Restoring the Balance | 6 | completed | 752.5 | 775.3 | 22.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 776.7 | 778.0 | 1.3 |
| 9164 | Touring Tremor Ridge | 6 | completed | 778.6 | 783.5 | 4.9 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 784.2 | 822.4 | 38.3 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 823.1 | 823.7 | 0.7 |
| 4541 | Troublesome Tremors | 6 | completed | 824.3 | 835.4 | 11.1 |
| 3777 | By Leaps and Bounds | 6 | accepted | 836.0 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 851.0 | 851.6 | 0.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 852.2 | 856.5 | 4.3 |
| 5317 | An Eye for the Color | 6 | completed | 857.4 | 858.2 | 0.9 |
| 4519 | Protostar SOS | 7 | completed | 858.8 | 859.9 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 860.5 | 871.7 | 11.2 |
| 4528 | Bots Can't Swim | 7 | completed | 872.4 | 879.9 | 7.6 |
| 4527 | Irradiated Creatures | 7 | completed | 880.5 | 900.8 | 20.3 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 901.6 | 916.4 | 14.7 |
| 4536 | Yeti Extermination | 7 | accepted | 917.0 |  |  |
| 4946 | Dragged Off.... | 7 | completed | 949.9 | 963.8 | 13.9 |
| 4951 | Weapons of War | 7 | completed | 965.2 | 973.4 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 974.8 | 978.4 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 979.0 | 991.6 | 12.6 |
| 6620 | Predators and Prey | 7 | completed | 992.2 | 1062.3 | 70.1 |
| 6621 | Tools of the Trade | 7 | completed | 1063.6 | 1078.8 | 15.3 |
| 6623 | Stitched Together | 7 | completed | 1079.9 | 1092.6 | 12.7 |
| 6628 | A Heralded Horn | 7 | completed | 1093.5 | 1120.2 | 26.7 |
| 6629 | Watcher's Warning | 7 | completed | 1120.8 | 1170.1 | 49.2 |
| 9025 | An Explorer's Delicacy | 7 | completed | 1171.0 | 1171.6 | 0.6 |
| 6797 | Tampered Signals | 8 | completed | 1173.0 | 1185.9 | 12.9 |
| 6626 | End of the Elders | 8 | completed | 1186.5 | 1198.4 | 11.9 |
| 6622 | Preyfinder's Demise | 8 | completed | 1199.1 | 1208.5 | 9.3 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 1209.4 | 1261.6 | 52.2 |
| 6659 | A Visit to the Doctor | 8 | completed | 1262.5 | 1263.9 | 1.4 |
| 6660 | Information Extraction | 8 | completed | 1264.5 | 1276.0 | 11.4 |
| 6661 | Moodie Necropsy | 8 | completed | 1276.6 | 1286.7 | 10.1 |
| 6662 | Grave Robbery | 8 | accepted | 1287.4 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 1341.2 |  |  |
| 6666 | Bad Vibes | 8 | completed | 1474.3 | 1481.5 | 7.2 |
| 6668 | Science Lesson | 8 | completed | 1482.1 | 1487.7 | 5.7 |
| 4971 | Marooned | 8 | completed | 1489.1 | 1494.0 | 4.9 |
| 3786 | Technical Difficulties | 8 | completed | 1495.4 | 1510.4 | 15.0 |
| 4952 | DRED Reckoning | 8 | accepted | 1511.2 |  |  |
| 3771 | Disturbing Data | 8 | completed | 1544.8 | 1559.1 | 14.3 |
| 3785 | Unwelcome Guests | 8 | completed | 1559.8 | 1576.9 | 17.1 |
| 3765 | He's the Brains | 8 | accepted | 1577.5 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 1662.8 | 1711.9 | 49.1 |
| 4538 | Expensive Diet | 8 | completed | 1712.9 | 1748.0 | 35.1 |
| 4714 | Miner Savior | 9 | completed | 1749.1 | 1772.4 | 23.4 |
| 5024 | Rotten Roan | 9 | completed | 1773.1 | 1784.1 | 11.0 |
| 3912 | Roan Killers | 9 | completed | 1784.8 | 1865.0 | 80.2 |
| 4764 | A Noble Deed | 9 | completed | 1865.7 | 1869.6 | 3.9 |
| 4780 | Sizing Up the Situation | 9 | completed | 1870.2 | 1870.8 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 1871.4 | 1872.0 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 1873.1 | 1887.0 | 13.9 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | completed | 1888.4 | 1957.2 | 68.8 |
| 6998 | Gargantuan Tale | 9 | completed | 1957.9 | 1961.2 | 3.3 |
| 6999 | Hijunga Defenses | 9 | accepted | 1961.9 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 2078.6 | 2088.7 | 10.1 |
| 7022 | Herbal Remedy | 9 | accepted | 2090.1 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 2184.6 | 2185.2 | 0.6 |
| 6968 | Gather the Crew | 10 | accepted | 2185.9 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 2208.4 | 2238.7 | 30.2 |
| 4723 | Thieving Skeech | 10 | completed | 2239.3 | 2253.0 | 13.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 2253.9 | 2325.0 | 71.1 |
| 4711 | Prohibition | 10 | completed | 2344.6 | 2396.5 | 51.9 |
| 3927 | The War On Slush | 10 | completed | 2416.1 | 2484.6 | 68.4 |
| 3925 | Slushed Away | 10 | completed | 2504.2 | 2587.4 | 83.2 |
| 8857 | Crushing the Crowes | 10 | completed | 2588.1 | 2588.7 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 2589.5 | 2603.2 | 13.6 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 2604.3 | 2655.2 | 50.9 |
| 5408 | A Grim Inquisition | 11 | completed | 2656.7 | 2731.2 | 74.5 |
| 4737 | Freedom at Any Cost | 11 | completed | 2750.8 | 2781.4 | 30.6 |
| 4741 | Breakout | 11 | completed | 2801.1 | 2807.0 | 5.9 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 2807.7 | 2878.5 | 70.8 |
| 4743 | Fiery Vengeance | 11 | accepted | 2879.2 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 2914.7 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 2953.3 | 2965.5 | 12.2 |
| 7618 | Small But Effective | 11 | completed | 2966.1 | 2969.4 | 3.3 |
| 7627 | Cat Burglary | 11 | completed | 2970.1 | 2987.2 | 17.1 |
| 8842 | Invading Arachnids | 11 | completed | 2988.7 | 3033.3 | 44.6 |
| 8853 | Silk Prison | 11 | completed | 3034.9 | 3043.4 | 8.5 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | completed | 3045.0 | 3113.7 | 68.7 |
| 8816 | Unwinding Webs | 11 | completed | 3114.4 | 3120.1 | 5.7 |
| 8825 | Popping Spiders | 11 | completed | 3121.1 | 3130.2 | 9.0 |
| 6995 | Primal Extraction | 12 | accepted | 3131.4 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 3134.7 | 3142.2 | 7.5 |
| 6962 | A Caring Nurturer | 12 | completed | 3143.2 | 3165.1 | 21.9 |
| 6963 | Indigenous Mapping | 12 | completed | 3165.9 | 3172.1 | 6.2 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 3173.8 |  |  |
| 4978 | Coming in Hot! | 12 | accepted | 3225.6 |  |  |
| 4982 | Following Orders | 12 | completed | 3306.5 | 3349.5 | 43.0 |
| 4826 | Power Struggle  | 12 | completed | 3369.5 | 3370.4 | 1.0 |
| 4984 | Death from Above | 12 | completed | 3371.2 | 3376.9 | 5.7 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | completed | 3377.9 | 3434.8 | 57.0 |
| 8986 | A Dangerous Discovery | 13 | completed | 3435.8 | 3474.6 | 38.8 |
| 10125 | Expedition: Outpost M-13 | 13 | accepted | 3475.3 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 3487.9 | 3490.1 | 2.2 |
| 7064 | Desperate Times | 13 | completed | 3491.2 | 3511.0 | 19.8 |
| 6897 | Decontamination | 13 | completed | 3511.8 | 3518.7 | 7.0 |
| 6898 | On Chernobog's Trail | 13 | completed | 3519.5 | 3524.4 | 4.9 |
| 6899 | Ring of Fire | 13 | completed | 3525.2 | 3547.1 | 21.9 |
| 6900 | Ravenous Dusk | 13 | completed | 3547.9 | 3549.6 | 1.7 |
| 6901 | The Reaper's Harvest | 13 | completed | 3550.4 | 3556.9 | 6.5 |
| 8750 | To the City of Thayd | 13 | completed | 3557.7 | 3560.6 | 3.0 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 3561.7 | 3566.8 | 5.1 |
| 6905 | Vital Recovery | 13 | completed | 3568.3 | 3612.1 | 43.8 |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | completed | 3613.0 | 3696.7 | 83.7 |
| 6902 | Ravenous Reaping | 13 | completed | 3697.5 | 3815.0 | 117.5 |
| 6903 | Sparks | 13 | completed | 3815.8 | 3873.7 | 57.9 |
| 6904 | Tinder | 13 | completed | 3874.4 | 3907.5 | 33.0 |
| 9136 | Loftite Crystal Skull | 13 | completed | 3909.0 | 3916.0 | 7.0 |
| 9160 | Housing of the Future | 14 | completed | 3917.2 | 3929.3 | 12.1 |
| 4944 | Unlikely Heroes | 14 | accepted | 3930.6 |  |  |
| 5182 | Dominion Crash Data | 14 | completed | 3970.5 | 4045.9 | 75.4 |
| 4876 | Migrant Mootation | 14 | completed | 4046.8 | 4125.4 | 78.6 |
| 4760 | The Medical Station | 14 | completed | 4126.1 | 4132.9 | 6.8 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 4133.9 | 4134.6 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 4135.9 | 4216.6 | 80.7 |
| 5187 | Ammunition Reloaded! | 14 | completed | 4217.5 | 4363.4 | 145.8 |
| 5101 | A Sticky Situation | 14 | completed | 4364.3 | 4368.0 | 3.7 |
| 5183 | Out on a Whim | 14 | completed | 4369.1 | 4380.5 | 11.4 |
| 5014 | The Focus of Air | 14 | completed | 4381.4 | 4383.5 | 2.1 |
| 9083 | Chromatic Magnificence | 14 | accepted | 4384.5 |  |  |
| 5181 | Exile Express | 14 | completed | 4390.1 | 4397.6 | 7.6 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 4398.3 | 4402.0 | 3.7 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 4402.6 | 4406.6 | 4.0 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | completed | 4407.3 | 4411.3 | 4.0 |
| 9093 | Talon of Osiric | 14 | achieved | 4412.8 |  |  |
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
| objective_stuck | 1 | 4944 Unlikely Heroes | the objective didn't advance in three tries | activate [19197, 19199, 19201]; objective text: "Use the Roll Call Sheet to muster recruits"; progress 0/3 after 3 attempts (0 s last) |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 9083 Chromatic Magnificence | the objective didn't advance in three tries | activate [53310]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (1 s last) |  |
| quest_not_achieved | 1 | 9083 Chromatic Magnificence | only blocked or optional objectives were left | objectives left: #0 16431 (type 4) |  |

## Counters

- action_set_in_combat: 19
- action_set_updates: 10
- activations: 533
- amps_taken: 12
- bags_full: 155
- cast_refused_0x33: 72
- cast_refused_0xB6: 52
- cast_refused_0xF: 9
- casts: 1538
- client_packets_received: 160556
- combat_log_entries: 4716
- deaths: 42
- equipped_upgrades: 4
- events_not_started: 1
- fight_notes: 38
- fight_seconds: 1703
- fight_secs_died: 45
- fight_secs_futile: 281
- fight_secs_killed: 1317
- fight_secs_timeout: 60
- fights_died: 17
- fights_futile: 20
- fights_killed: 217
- fights_timeout: 1
- fights_unfinished: 38
- gm_commands: 7
- holdouts_ended: 3
- junk_deleted: 17
- kills: 217
- loot_granted: 432
- loot_offered: 444
- objective_attempts: 352
- path_missions_tried: 3
- quest_abilities_granted: 56
- quest_abilities_removed: 10
- quest_ability_casts: 45
- quests_completed: 140
- server_warnings_by_tag: {'Ability': 19, 'Challenge': 4}
- spells_started: 5047
- teleports: 73
- time_combat_s: 1881
- time_dialog_s: 93
- time_housekeeping_s: 9
- time_loot_s: 209
- time_overhead_s: 300
- time_pump_s: 4323
- time_recover_s: 568
- time_side_s: 48
- time_stuck_s: 552
- time_travel_s: 275
- time_using_s: 1036
- training_room_entries: 1
- vacuums: 210
- xp_gm: 31190
- xp_kill: 16454
- xp_kill_events: 249
- xp_other: 2567
- xp_quest: 49609
- xp_rest_bonus: 0
- zone_changes: 267
