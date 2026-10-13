# Day one: stalker (Exile), strict mode, 2026-10-13

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `316a4a4d` |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 6778.2 s (budget 7200 s) |
| Quests | 158 completed of 183 attempted |
| Deaths | 168 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.1 |
| 4 | 193.0 |
| 5 | 425.2 |
| 6 | 783.4 |
| 7 | 1055.0 |
| 8 | 1717.8 |
| 9 | 2749.6 |
| 10 | 3345.3 |
| 11 | 3998.3 |
| 12 | 4547.2 |
| 13 | 5038.5 |
| 14 | 5732.4 |
| 15 | 6777.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 5.8 | 71.9 | 66.1 |
| 3667 | The Tower | 3 | completed | 72.6 | 74.5 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 75.1 | 122.0 | 46.9 |
| 8961 | Wreckage Refuge | 3 | completed | 122.8 | 123.4 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 124.2 | 124.7 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 125.7 | 126.2 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 127.1 | 127.6 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 128.2 | 193.0 | 64.8 |
| 3741 | Scattered Supplies | 4 | completed | 193.7 | 214.7 | 21.0 |
| 3886 | Fiery Distraction | 4 | completed | 215.2 | 229.5 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 230.1 | 284.9 | 54.9 |
| 4526 | Spatial Anomaly | 4 | completed | 285.6 | 288.5 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 289.3 | 298.8 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 299.7 | 300.2 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 301.2 | 301.7 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 302.5 |  |  |
| 8962 | A Banner Day | 5 | completed | 436.4 | 437.0 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 437.6 | 443.9 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 444.8 | 445.8 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | accepted | 446.4 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 677.4 | 678.0 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 679.3 | 687.5 | 8.2 |
| 4948 | Release the Hounds  | 6 | completed | 688.5 | 699.1 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 699.7 | 709.9 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 710.6 | 711.2 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 711.8 | 722.8 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 723.4 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 738.1 | 738.7 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 739.2 | 778.7 | 39.4 |
| 4523 | Local Loftite Discoveries | 6 | completed | 779.2 | 783.4 | 4.2 |
| 10070 | Support Training: Tanking | 6 | accepted | 784.0 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 847.2 | 851.3 | 4.1 |
| 6680 | Nature's Nightlight | 6 | completed | 854.0 | 858.3 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 859.3 | 865.0 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 865.8 | 1442.1 | 576.3 |
| 6679 | Flower Brigade | 6 | completed | 869.3 | 920.5 | 51.2 |
| 6674 | Catch and Release | 6 | completed | 921.5 | 944.1 | 22.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 944.7 | 961.4 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 962.0 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 966.5 | 969.3 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 970.3 | 1020.5 | 50.2 |
| 6677 | Restoring the Balance | 6 | completed | 1021.0 | 1043.6 | 22.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 1045.0 | 1046.3 | 1.3 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1046.9 | 1051.6 | 4.7 |
| 5317 | An Eye for the Color | 6 | completed | 1052.5 | 1053.3 | 0.8 |
| 4519 | Protostar SOS | 7 | completed | 1053.9 | 1055.0 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1055.7 | 1066.7 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1067.3 | 1074.8 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1075.4 | 1106.4 | 31.0 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1107.2 | 1121.7 | 14.6 |
| 4536 | Yeti Extermination | 7 | accepted | 1122.3 |  |  |
| 4946 | Dragged Off.... | 7 | completed | 1313.3 | 1346.2 | 32.8 |
| 4951 | Weapons of War | 7 | completed | 1347.5 | 1355.7 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 1357.0 | 1360.5 | 3.5 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1361.1 | 1373.5 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 1374.1 | 1441.5 | 67.4 |
| 6621 | Tools of the Trade | 7 | completed | 1442.7 | 1458.0 | 15.3 |
| 6623 | Stitched Together | 7 | completed | 1458.9 | 1471.3 | 12.4 |
| 6628 | A Heralded Horn | 7 | completed | 1472.2 | 1502.8 | 30.6 |
| 6629 | Watcher's Warning | 7 | completed | 1503.4 | 1581.3 | 78.0 |
| 9025 | An Explorer's Delicacy | 7 | completed | 1582.2 | 1582.8 | 0.6 |
| 6626 | End of the Elders | 8 | accepted | 1584.1 |  |  |
| 6660 | Information Extraction | 8 | completed | 1696.2 | 1707.3 | 11.0 |
| 6661 | Moodie Necropsy | 8 | completed | 1707.8 | 1717.8 | 10.0 |
| 6662 | Grave Robbery | 8 | accepted | 1718.4 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 1771.8 |  |  |
| 6666 | Bad Vibes | 8 | completed | 2022.0 | 2086.0 | 64.0 |
| 6668 | Science Lesson | 8 | completed | 2086.6 | 2092.0 | 5.4 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 2093.4 | 2176.4 | 83.0 |
| 6797 | Tampered Signals | 8 | completed | 2177.0 | 2189.8 | 12.8 |
| 4971 | Marooned | 8 | completed | 2191.2 | 2196.0 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 2197.3 | 2231.3 | 34.0 |
| 4952 | DRED Reckoning | 8 | accepted | 2250.9 |  |  |
| 3771 | Disturbing Data | 8 | completed | 2303.0 | 2336.2 | 33.2 |
| 3785 | Unwelcome Guests | 8 | completed | 2336.8 | 2390.5 | 53.7 |
| 3765 | He's the Brains | 8 | accepted | 2391.1 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 2497.3 | 2585.2 | 88.0 |
| 4538 | Expensive Diet | 8 | completed | 2586.2 | 2662.8 | 76.6 |
| 4714 | Miner Savior | 9 | completed | 2663.8 | 2738.1 | 74.3 |
| 5024 | Rotten Roan | 9 | completed | 2738.8 | 2749.6 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 2750.4 | 2845.1 | 94.8 |
| 4764 | A Noble Deed | 9 | completed | 2845.7 | 2849.5 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 2850.1 | 2850.7 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 2851.2 | 2851.8 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 2852.9 | 2866.6 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | completed | 2868.1 | 2947.6 | 79.5 |
| 6998 | Gargantuan Tale | 9 | completed | 2948.1 | 2951.2 | 3.1 |
| 6999 | Hijunga Defenses | 9 | accepted | 2951.8 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 3081.7 | 3091.6 | 9.9 |
| 7022 | Herbal Remedy | 9 | accepted | 3093.0 |  |  |
| 6968 | Gather the Crew | 10 | accepted | 3187.2 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 3209.4 | 3221.5 | 12.1 |
| 4723 | Thieving Skeech | 10 | completed | 3222.1 | 3254.6 | 32.5 |
| 3915 | A Freebot Puzzle | 10 | completed | 3274.4 | 3345.3 | 70.8 |
| 4711 | Prohibition | 10 | completed | 3365.1 | 3417.2 | 52.1 |
| 3927 | The War On Slush | 10 | completed | 3436.9 | 3512.7 | 75.8 |
| 3925 | Slushed Away | 10 | completed | 3513.3 | 3560.5 | 47.2 |
| 8857 | Crushing the Crowes | 10 | completed | 3561.1 | 3561.6 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 3562.4 | 3593.2 | 30.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 3613.1 | 3630.7 | 17.6 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 3631.3 | 3696.8 | 65.5 |
| 5408 | A Grim Inquisition | 11 | completed | 3717.2 | 3795.6 | 78.4 |
| 4737 | Freedom at Any Cost | 11 | completed | 3796.2 | 3826.7 | 30.5 |
| 4741 | Breakout | 11 | completed | 3846.3 | 3871.0 | 24.7 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 3871.7 | 3930.5 | 58.8 |
| 4743 | Fiery Vengeance | 11 | accepted | 3931.2 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 3966.2 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 3991.1 | 3998.3 | 7.3 |
| 7618 | Small But Effective | 11 | completed | 3999.1 | 4002.3 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 4002.9 | 4019.9 | 17.0 |
| 8842 | Invading Arachnids | 11 | completed | 4021.3 | 4057.5 | 36.2 |
| 8853 | Silk Prison | 11 | completed | 4058.9 | 4067.5 | 8.6 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | completed | 4069.1 | 4128.8 | 59.8 |
| 8816 | Unwinding Webs | 11 | completed | 4129.5 | 4134.8 | 5.3 |
| 8825 | Popping Spiders | 11 | completed | 4135.7 | 4142.4 | 6.8 |
| 6995 | Primal Extraction | 12 | accepted | 4143.4 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 4144.1 | 4151.0 | 6.9 |
| 6962 | A Caring Nurturer | 12 | completed | 4151.9 | 4173.5 | 21.7 |
| 6963 | Indigenous Mapping | 12 | completed | 4174.2 | 4180.1 | 5.9 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 4181.5 |  |  |
| 4978 | Coming in Hot! | 12 | accepted | 4232.9 |  |  |
| 4982 | Following Orders | 12 | completed | 4256.4 | 4280.3 | 23.9 |
| 4826 | Power Struggle  | 12 | completed | 4281.2 | 4282.1 | 0.9 |
| 4984 | Death from Above | 12 | completed | 4282.8 | 4288.3 | 5.5 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | completed | 4289.2 | 4377.2 | 87.9 |
| 8986 | A Dangerous Discovery | 13 | completed | 4378.0 | 4474.2 | 96.2 |
| 10125 | Expedition: Outpost M-13 | 13 | accepted | 4493.9 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 4525.5 | 4527.4 | 1.9 |
| 7064 | Desperate Times | 13 | completed | 4528.4 | 4547.2 | 18.8 |
| 6897 | Decontamination | 13 | completed | 4548.0 | 4554.7 | 6.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 4555.4 | 4559.9 | 4.5 |
| 6899 | Ring of Fire | 13 | completed | 4560.5 | 4581.6 | 21.1 |
| 6900 | Ravenous Dusk | 13 | completed | 4582.2 | 4583.7 | 1.4 |
| 6901 | The Reaper's Harvest | 13 | completed | 4584.3 | 4590.4 | 6.1 |
| 8750 | To the City of Thayd | 13 | completed | 4591.0 | 4593.7 | 2.7 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 4594.7 | 4599.5 | 4.8 |
| 6905 | Vital Recovery | 13 | completed | 4600.9 | 4644.4 | 43.5 |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | completed | 4645.2 | 4693.6 | 48.4 |
| 6902 | Ravenous Reaping | 13 | completed | 4694.3 | 4766.4 | 72.1 |
| 6903 | Sparks | 13 | completed | 4767.0 | 4822.0 | 54.9 |
| 6904 | Tinder | 13 | completed | 4823.4 | 4854.7 | 31.2 |
| 9136 | Loftite Crystal Skull | 13 | completed | 4856.0 | 4860.9 | 4.8 |
| 5101 | A Sticky Situation | 14 | completed | 4862.8 | 4866.3 | 3.5 |
| 5187 | Ammunition Reloaded! | 14 | completed | 4867.1 | 5038.5 | 171.4 |
| 5182 | Dominion Crash Data | 14 | completed | 5039.6 | 5127.5 | 87.9 |
| 4876 | Migrant Mootation | 14 | completed | 5147.3 | 5236.8 | 89.5 |
| 4760 | The Medical Station | 14 | completed | 5237.4 | 5244.1 | 6.6 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 5245.0 | 5245.6 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 5246.8 | 5320.5 | 73.7 |
| 5014 | The Focus of Air | 14 | completed | 5321.5 | 5323.5 | 2.0 |
| 5183 | Out on a Whim | 14 | completed | 5324.1 | 5335.3 | 11.3 |
| 4944 | Unlikely Heroes | 14 | accepted | 5336.2 |  |  |
| 5181 | Exile Express | 14 | completed | 5375.2 | 5382.4 | 7.2 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 5383.0 | 5386.4 | 3.4 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 5387.0 | 5390.8 | 3.8 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | completed | 5391.4 | 5395.1 | 3.8 |
| 9093 | Talon of Osiric | 14 | completed | 5396.5 | 5401.3 | 4.8 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 5402.4 | 5403.0 | 0.6 |
| 4745 | Chemical Warfare | 15 | completed | 5404.1 | 5424.0 | 19.9 |
| 4985 | WANTED: The Canimid Problem [GROUP 2+] | 15 | accepted | 5424.6 |  |  |
| 5205 | Secret Plans: Project Groundswell | 15 | completed | 5480.4 | 5500.0 | 19.6 |
| 5207 | Evacuate Tempest Refuge | 15 | completed | 5520.0 | 5526.7 | 6.7 |
| 5124 | Beyond the Barricades | 15 | completed | 5527.4 | 5566.9 | 39.6 |
| 4753 | Defense Breach | 15 | completed | 5567.5 | 5639.8 | 72.3 |
| 4926 | Calling the Arkship | 15 | completed | 5640.4 | 5645.7 | 5.3 |
| 4755 | Aggressive Reconnaissance | 15 | completed | 5646.3 | 5663.2 | 16.9 |
| 4757 | Fire Brigade | 15 | completed | 5664.1 | 5668.7 | 4.6 |
| 5136 | Check on Windward Notch | 15 | completed | 5669.3 | 5732.4 | 63.1 |
| 9083 | Chromatic Magnificence | 14 | accepted | 5733.9 |  |  |
| 9160 | Housing of the Future | 14 | completed | 5739.5 | 5751.2 | 11.7 |
| 4747 | Honey Haulin' | 15 | completed | 5752.6 | 5874.2 | 121.6 |
| 5159 | Ravenous Ravenok | 15 | completed | 5893.9 | 5986.7 | 92.8 |
| 4748 | Roan, Roan on the Range | 15 | completed | 5987.3 | 6013.0 | 25.7 |
| 4749 | Deliver the Supplies | 15 | completed | 6013.6 | 6017.7 | 4.1 |
| 4758 | Target This | 15 | completed | 6018.5 | 6039.0 | 20.5 |
| 4980 | In Memoriam | 15 | completed | 6039.8 | 6057.3 | 17.5 |
| 4816 | Last Moments | 15 | completed | 6058.4 | 6059.4 | 1.0 |
| 4808 | Resourceful Reallocation | 16 | completed | 6060.7 | 6102.4 | 41.7 |
| 4802 | The Warden | 16 | accepted | 6122.5 |  |  |
| 7631 | WANTED: Bonetalon [GROUP 2+] | 17 | completed | 6181.1 | 6267.0 | 85.8 |
| 4847 | Anomalous Augmentation | 17 | completed | 6268.0 | 6508.4 | 240.4 |
| 4846 | The Hidden Excavation | 17 | achieved | 6526.0 |  |  |
| 4514 | Darkspur Payback | 18 | completed | 6528.6 | 6777.9 | 249.3 |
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
| objective_stuck | 1 | 4536 Yeti Extermination | the objective didn't advance in three tries | kill [16630]; objective text: "Kill the $(creature=16630)"; progress 0/1 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 4536 Yeti Extermination | only blocked or optional objectives were left | objectives left: #0 6176 (type 8), #1 6178 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6626 End of the Elders | the objective didn't advance in three tries | kill [31421]; objective text: "Kill $(creature=31421)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 6626 End of the Elders | only blocked or optional objectives were left | objectives left: #0 10300 (type 2) |  |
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
| no_live_target | 3 | 4985  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [19309] near their spawns in world 51 |  |
| objective_stuck | 1 | 4985 WANTED: The Canimid Problem [GROUP 2+] | the objective didn't advance in three tries | kill [19309]; objective text: "Kill $(creature=19309)"; progress 0/1 after 3 attempts (5 s last) |  |
| quest_not_achieved | 1 | 4985 WANTED: The Canimid Problem [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 7121 (type 5), #1 7099 (type 2) |  |
| objective_stuck | 1 | 9083 Chromatic Magnificence | the objective didn't advance in three tries | activate [53310]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (1 s last) |  |
| quest_not_achieved | 1 | 9083 Chromatic Magnificence | only blocked or optional objectives were left | objectives left: #0 16431 (type 4) |  |
| no_live_target | 3 | 4802  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [17921] near their spawns in world 51 |  |
| objective_stuck | 1 | 4802 The Warden | the objective didn't advance in three tries | kill [17921]; objective text: "Kill $(creature=17921)"; progress 0/1 after 3 attempts (5 s last) |  |
| quest_not_achieved | 1 | 4802 The Warden | only blocked or optional objectives were left | objectives left: #1 6698 (type 12), #2 6699 (type 2) |  |
| no_receiver | 1 | 4846 The Hidden Excavation | no receiver spawned in the worlds played | receivers [18028] ("Sue Digstone") have no spawn in any world played ([426, 51]) and the quest can't be turned in by communicator |  |

## Counters

- action_set_in_combat: 6
- action_set_updates: 10
- activations: 594
- amps_taken: 12
- bags_full: 256
- cast_refused_0x35: 325
- cast_refused_0xB6: 147
- cast_refused_0xF: 10
- casts: 3816
- client_packets_received: 230210
- combat_log_entries: 12222
- deaths: 168
- equipped_upgrades: 3
- events_not_started: 1
- fight_notes: 40
- fight_seconds: 2343
- fight_secs_died: 637
- fight_secs_futile: 151
- fight_secs_killed: 1494
- fight_secs_timeout: 61
- fights_died: 85
- fights_futile: 14
- fights_killed: 277
- fights_timeout: 9
- fights_unfinished: 108
- holdouts_ended: 3
- junk_deleted: 13
- kills: 277
- loot_granted: 565
- loot_offered: 586
- objective_attempts: 395
- path_missions_completed: 2
- path_missions_tried: 3
- quest_abilities_granted: 66
- quest_abilities_removed: 10
- quest_ability_casts: 45
- quests_completed: 158
- server_warnings_by_tag: {'Ability': 6, 'Challenge': 9, 'Instance': 3}
- spells_started: 13087
- teleports: 75
- time_combat_s: 2503
- time_dialog_s: 105
- time_housekeeping_s: 6
- time_loot_s: 238
- time_overhead_s: 344
- time_pump_s: 6721
- time_recover_s: 2027
- time_side_s: 70
- time_stuck_s: 686
- time_travel_s: 300
- time_using_s: 1185
- vacuums: 279
- xp_kill: 27694
- xp_kill_events: 295
- xp_other: 5087
- xp_quest: 70484
- xp_rest_bonus: 0
- zone_changes: 292
