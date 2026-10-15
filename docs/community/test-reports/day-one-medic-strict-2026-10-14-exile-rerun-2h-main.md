# Day one: medic (Exile), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `11203e63` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 7260.4 s (budget 7200 s) |
| Quests | 158 completed of 184 attempted |
| Deaths | 25 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m DAY_ONE_CLASSES=medic DAY_ONE_CSI=0 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.3 |
| 4 | 714.4 |
| 5 | 1011.4 |
| 6 | 1782.1 |
| 7 | 2054.7 |
| 8 | 2397.3 |
| 9 | 3054.9 |
| 10 | 3682.3 |
| 11 | 4445.2 |
| 12 | 5298.2 |
| 13 | 5874.8 |
| 14 | 6547.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 5.7 | 374.1 | 368.4 |
| 3667 | The Tower | 3 | completed | 374.8 | 376.8 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 377.3 | 488.1 | 110.7 |
| 8961 | Wreckage Refuge | 3 | completed | 488.9 | 489.4 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 490.2 | 490.8 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 491.7 | 492.3 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 493.1 | 493.7 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 494.2 | 714.3 | 220.1 |
| 3741 | Scattered Supplies | 4 | completed | 715.1 | 735.6 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 736.2 | 750.5 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 751.0 | 846.3 | 95.3 |
| 4526 | Spatial Anomaly | 4 | completed | 847.0 | 849.9 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 850.7 | 860.2 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 861.1 | 861.6 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 862.6 | 863.2 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 863.9 |  |  |
| 8962 | A Banner Day | 5 | completed | 1041.9 | 1042.4 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1043.1 | 1049.3 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 1050.3 | 1051.2 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | accepted | 1051.8 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 1177.6 | 1178.2 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1179.5 | 1184.8 | 5.3 |
| 4948 | Release the Hounds  | 6 | completed | 1185.8 | 1196.6 | 10.8 |
| 4544 | Sweep and Clear | 6 | completed | 1197.2 | 1207.4 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1208.0 | 1208.6 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1209.2 | 1220.2 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1220.8 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1782.9 | 1787.4 | 4.5 |
| 6680 | Nature's Nightlight | 6 | completed | 1790.2 | 1794.6 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1795.5 | 1801.2 | 5.6 |
| 8860 | The Protectors of Celestion | 6 | completed | 1802.0 | 2340.7 | 538.7 |
| 6679 | Flower Brigade | 6 | completed | 1805.5 | 1913.3 | 107.7 |
| 6674 | Catch and Release | 6 | completed | 1914.3 | 1936.8 | 22.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1937.4 | 1954.1 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 1954.7 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1959.2 | 1962.0 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1963.0 | 2020.0 | 57.0 |
| 10072 | Support Training: Healing | 6 | accepted | 2020.6 |  |  |
| 6677 | Restoring the Balance | 6 | completed | 2029.4 | 2052.0 | 22.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 2053.3 | 2054.7 | 1.3 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2055.4 | 2060.1 | 4.7 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2060.7 | 2103.1 | 42.3 |
| 8953 | The Algoroc Accord | 6 | completed | 2103.6 | 2104.2 | 0.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2104.8 | 2109.1 | 4.2 |
| 5317 | An Eye for the Color | 6 | completed | 2109.9 | 2110.7 | 0.8 |
| 4519 | Protostar SOS | 7 | completed | 2111.3 | 2112.3 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 2112.9 | 2124.0 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2124.6 | 2132.1 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2132.7 | 2167.2 | 34.5 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2167.9 | 2182.5 | 14.6 |
| 4536 | Yeti Extermination | 7 | completed | 2183.1 | 2191.9 | 8.8 |
| 4946 | Dragged Off.... | 7 | completed | 2192.5 | 2206.6 | 14.1 |
| 4951 | Weapons of War | 7 | completed | 2208.0 | 2216.1 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 2217.5 | 2221.0 | 3.5 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2221.6 | 2234.0 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 2234.6 | 2340.2 | 105.6 |
| 6621 | Tools of the Trade | 7 | completed | 2341.4 | 2356.6 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 2357.4 | 2369.9 | 12.4 |
| 6628 | A Heralded Horn | 7 | completed | 2370.7 | 2397.9 | 27.1 |
| 6629 | Watcher's Warning | 7 | completed | 2398.5 | 2474.8 | 76.3 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2475.7 | 2476.2 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2477.6 | 2500.7 | 23.1 |
| 6797 | Tampered Signals | 8 | completed | 2501.3 | 2514.0 | 12.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 2514.6 | 2524.2 | 9.5 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 2525.1 | 2604.1 | 79.1 |
| 6659 | A Visit to the Doctor | 8 | completed | 2604.9 | 2606.3 | 1.3 |
| 6660 | Information Extraction | 8 | completed | 2606.9 | 2618.3 | 11.4 |
| 6661 | Moodie Necropsy | 8 | completed | 2618.9 | 2628.8 | 10.0 |
| 6662 | Grave Robbery | 8 | accepted | 2629.4 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 2682.9 |  |  |
| 6666 | Bad Vibes | 8 | completed | 2894.1 | 2901.0 | 7.0 |
| 6668 | Science Lesson | 8 | completed | 2901.6 | 2907.1 | 5.4 |
| 4971 | Marooned | 8 | completed | 2908.4 | 2913.2 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 2914.0 | 2914.6 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 2915.6 | 2930.5 | 14.9 |
| 4952 | DRED Reckoning | 8 | accepted | 2931.1 |  |  |
| 3771 | Disturbing Data | 8 | completed | 2964.1 | 2978.3 | 14.2 |
| 3785 | Unwelcome Guests | 8 | completed | 2978.9 | 3055.9 | 77.1 |
| 3765 | He's the Brains | 8 | accepted | 3056.5 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 3126.4 | 3186.5 | 60.2 |
| 4538 | Expensive Diet | 8 | completed | 3187.5 | 3264.1 | 76.6 |
| 4714 | Miner Savior | 9 | completed | 3265.1 | 3305.9 | 40.8 |
| 5024 | Rotten Roan | 9 | completed | 3306.5 | 3317.4 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 3318.0 | 3446.8 | 128.8 |
| 4764 | A Noble Deed | 9 | completed | 3447.4 | 3451.2 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3451.8 | 3452.4 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3453.0 | 3453.5 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 3454.6 | 3468.4 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | completed | 3469.8 | 3561.6 | 91.8 |
| 6998 | Gargantuan Tale | 9 | completed | 3562.2 | 3565.3 | 3.1 |
| 6999 | Hijunga Defenses | 9 | accepted | 3565.9 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 3683.3 | 3693.2 | 9.9 |
| 7022 | Herbal Remedy | 9 | accepted | 3694.7 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 3789.0 | 3789.5 | 0.6 |
| 6968 | Gather the Crew | 10 | accepted | 3790.2 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 3812.6 | 3824.5 | 11.9 |
| 4723 | Thieving Skeech | 10 | completed | 3825.1 | 3838.6 | 13.5 |
| 3915 | A Freebot Puzzle | 10 | completed | 3839.4 | 3891.3 | 51.8 |
| 4711 | Prohibition | 10 | completed | 3910.9 | 3964.3 | 53.4 |
| 3927 | The War On Slush | 10 | completed | 3983.9 | 4046.7 | 62.8 |
| 3925 | Slushed Away | 10 | completed | 4047.3 | 4143.9 | 96.6 |
| 8857 | Crushing the Crowes | 10 | completed | 4144.5 | 4145.1 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 4145.9 | 4176.7 | 30.7 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 4196.6 | 4293.7 | 97.1 |
| 5408 | A Grim Inquisition | 11 | completed | 4295.1 | 4445.2 | 150.1 |
| 4737 | Freedom at Any Cost | 11 | completed | 4445.9 | 4476.4 | 30.5 |
| 4741 | Breakout | 11 | completed | 4496.0 | 4501.7 | 5.7 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 4502.4 | 4571.9 | 69.5 |
| 4743 | Fiery Vengeance | 11 | accepted | 4572.6 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 4619.5 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 4718.3 | 4746.5 | 28.1 |
| 7618 | Small But Effective | 11 | completed | 4747.1 | 4750.2 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 4750.8 | 4767.9 | 17.0 |
| 8842 | Invading Arachnids | 11 | completed | 4769.2 | 4852.9 | 83.7 |
| 8853 | Silk Prison | 11 | completed | 4853.6 | 4861.8 | 8.2 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | accepted | 4862.4 |  |  |
| 8825 | Popping Spiders | 11 | completed | 4982.2 | 5008.7 | 26.5 |
| 8816 | Unwinding Webs | 11 | completed | 5009.3 | 5014.6 | 5.2 |
| 7028 | Surf's Way Up | 12 | completed | 5016.0 | 5022.6 | 6.6 |
| 6995 | Primal Extraction | 12 | accepted | 5023.2 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 5024.2 | 5045.8 | 21.7 |
| 6963 | Indigenous Mapping | 12 | completed | 5046.4 | 5052.1 | 5.6 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 5053.4 |  |  |
| 4978 | Coming in Hot! | 12 | accepted | 5104.9 |  |  |
| 4982 | Following Orders | 12 | completed | 5109.4 | 5114.2 | 4.9 |
| 4826 | Power Struggle  | 12 | completed | 5115.1 | 5116.0 | 0.9 |
| 4984 | Death from Above | 12 | completed | 5116.7 | 5122.2 | 5.5 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | accepted | 5123.2 |  |  |
| 8986 | A Dangerous Discovery | 13 | completed | 5180.1 | 5263.1 | 83.0 |
| 10125 | Expedition: Outpost M-13 | 13 | accepted | 5263.7 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 5276.2 | 5278.4 | 2.1 |
| 7064 | Desperate Times | 13 | completed | 5279.4 | 5298.2 | 18.8 |
| 6897 | Decontamination | 13 | completed | 5299.0 | 5305.7 | 6.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 5306.3 | 5310.8 | 4.5 |
| 6899 | Ring of Fire | 13 | completed | 5311.4 | 5332.5 | 21.1 |
| 6900 | Ravenous Dusk | 13 | completed | 5333.2 | 5334.6 | 1.4 |
| 6901 | The Reaper's Harvest | 13 | completed | 5335.2 | 5341.3 | 6.1 |
| 8750 | To the City of Thayd | 13 | completed | 5341.9 | 5344.4 | 2.4 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 5345.3 | 5350.1 | 4.8 |
| 6905 | Vital Recovery | 13 | completed | 5351.5 | 5394.9 | 43.5 |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | completed | 5395.8 | 5447.9 | 52.2 |
| 6902 | Ravenous Reaping | 13 | completed | 5448.6 | 5574.9 | 126.3 |
| 6903 | Sparks | 13 | completed | 5575.6 | 5630.5 | 54.9 |
| 6904 | Tinder | 13 | completed | 5631.9 | 5673.8 | 41.9 |
| 9136 | Loftite Crystal Skull | 13 | completed | 5675.1 | 5680.0 | 4.8 |
| 5101 | A Sticky Situation | 14 | completed | 5681.9 | 5685.3 | 3.5 |
| 5187 | Ammunition Reloaded! | 14 | completed | 5686.2 | 5878.3 | 192.1 |
| 5182 | Dominion Crash Data | 14 | completed | 5879.2 | 6050.5 | 171.3 |
| 4876 | Migrant Mootation | 14 | completed | 6070.4 | 6165.7 | 95.3 |
| 4760 | The Medical Station | 14 | completed | 6166.3 | 6173.0 | 6.7 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 6173.9 | 6174.5 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 6175.7 | 6250.9 | 75.2 |
| 5014 | The Focus of Air | 14 | completed | 6252.0 | 6254.0 | 2.0 |
| 5183 | Out on a Whim | 14 | completed | 6254.6 | 6265.9 | 11.3 |
| 4944 | Unlikely Heroes | 14 | accepted | 6266.8 |  |  |
| 5181 | Exile Express | 14 | completed | 6306.0 | 6313.2 | 7.3 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 6313.8 | 6317.3 | 3.4 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 6317.8 | 6321.6 | 3.8 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | completed | 6322.2 | 6326.0 | 3.8 |
| 9093 | Talon of Osiric | 14 | completed | 6327.4 | 6332.2 | 4.8 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 6333.3 | 6333.9 | 0.6 |
| 4745 | Chemical Warfare | 15 | completed | 6334.9 | 6354.9 | 19.9 |
| 4985 | WANTED: The Canimid Problem [GROUP 2+] | 15 | accepted | 6355.5 |  |  |
| 5205 | Secret Plans: Project Groundswell | 15 | completed | 6373.2 | 6373.7 | 0.6 |
| 5207 | Evacuate Tempest Refuge | 15 | completed | 6374.8 | 6381.5 | 6.7 |
| 5124 | Beyond the Barricades | 15 | completed | 6382.1 | 6422.8 | 40.7 |
| 4753 | Defense Breach | 15 | completed | 6423.4 | 6541.1 | 117.6 |
| 4926 | Calling the Arkship | 15 | completed | 6541.7 | 6547.0 | 5.3 |
| 9083 | Chromatic Magnificence | 14 | accepted | 6548.5 |  |  |
| 9160 | Housing of the Future | 14 | completed | 6554.2 | 6565.9 | 11.7 |
| 4747 | Honey Haulin' | 15 | completed | 6567.3 | 6707.1 | 139.8 |
| 5159 | Ravenous Ravenok | 15 | completed | 6707.8 | 6887.8 | 180.0 |
| 4748 | Roan, Roan on the Range | 15 | completed | 6888.4 | 6895.1 | 6.7 |
| 4749 | Deliver the Supplies | 15 | completed | 6895.7 | 6899.9 | 4.1 |
| 4755 | Aggressive Reconnaissance | 15 | completed | 6900.5 | 6917.4 | 16.9 |
| 4757 | Fire Brigade | 15 | completed | 6918.3 | 6922.9 | 4.6 |
| 5136 | Check on Windward Notch | 15 | completed | 6923.5 | 6993.7 | 70.2 |
| 4758 | Target This | 15 | completed | 6994.6 | 7015.1 | 20.5 |
| 4980 | In Memoriam | 15 | completed | 7015.9 | 7033.4 | 17.5 |
| 4816 | Last Moments | 15 | completed | 7034.5 | 7035.5 | 1.0 |
| 4808 | Resourceful Reallocation | 16 | completed | 7036.8 | 7078.6 | 41.7 |
| 4802 | The Warden | 16 | accepted | 7079.6 |  |  |
| 7631 | WANTED: Bonetalon [GROUP 2+] | 17 | accepted | 7100.3 |  |  |
| 4847 | Anomalous Augmentation | 17 | accepted | 7175.8 |  |  |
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
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (187 s last) |  |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 940/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| no_heal | 3 |  |  | no healing ability in the action set [38201, 16322, 26543, 26038, 25692] |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (1 s last) |  |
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
| objective_stuck | 1 | 7631 WANTED: Bonetalon [GROUP 2+] | the objective didn't advance in three tries | kill [37469]; objective text: "Kill $(creature=37469)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7631 WANTED: Bonetalon [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 13905 (type 2) |  |

## Counters

- action_set_updates: 9
- activations: 638
- amps_taken: 11
- bags_full: 198
- cast_refused_0x33: 1477
- cast_refused_0xA7: 1
- cast_refused_0xF: 8
- casts: 5580
- client_packets_received: 267300
- combat_log_entries: 15911
- creatures_avoided: 1
- deaths: 25
- equipped_upgrades: 7
- events_not_started: 1
- fight_notes: 24
- fight_seconds: 3452
- fight_secs_died: 32
- fight_secs_futile: 246
- fight_secs_killed: 3054
- fight_secs_timeout: 120
- fights_died: 4
- fights_futile: 18
- fights_killed: 319
- fights_timeout: 2
- fights_unfinished: 24
- heals_cast: 571
- holdouts_ended: 3
- junk_deleted: 22
- kills: 319
- loot_granted: 572
- loot_offered: 596
- objective_attempts: 386
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 74
- quest_abilities_removed: 10
- quest_ability_casts: 42
- quests_completed: 158
- repairs: 6
- rest_heals: 274
- retreats: 16
- server_warnings_by_tag: {'Challenge': 8}
- spells_started: 19623
- teleports: 96
- time_combat_s: 3622
- time_dialog_s: 105
- time_housekeeping_s: 9
- time_loot_s: 307
- time_overhead_s: 288
- time_pump_s: 7152
- time_recover_s: 1321
- time_side_s: 30
- time_stuck_s: 1250
- time_travel_s: 341
- time_using_s: 1236
- training_room_entries: 1
- vacuums: 264
- xp_kill: 26270
- xp_kill_events: 366
- xp_other: 3051
- xp_quest: 60880
- xp_rest_bonus: 0
- zone_changes: 340
