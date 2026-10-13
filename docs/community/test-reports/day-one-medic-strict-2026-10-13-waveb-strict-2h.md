# Day one: medic (Exile), strict mode, 2026-10-13

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `316a4a4d` |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 5987.9 s (budget 7200 s) |
| Quests | 161 completed of 185 attempted |
| Deaths | 54 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 2.2 |
| 4 | 290.0 |
| 5 | 513.1 |
| 6 | 816.7 |
| 7 | 1097.1 |
| 8 | 1429.6 |
| 9 | 2109.4 |
| 10 | 2606.0 |
| 11 | 3250.8 |
| 12 | 3771.7 |
| 13 | 4244.4 |
| 14 | 4896.8 |
| 15 | 5987.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 4.6 | 109.3 | 104.7 |
| 3667 | The Tower | 3 | completed | 110.0 | 112.0 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 112.5 | 179.6 | 67.1 |
| 8961 | Wreckage Refuge | 3 | completed | 180.4 | 181.0 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 181.8 | 182.3 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 183.3 | 183.8 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 184.7 | 185.2 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 185.8 | 290.0 | 104.3 |
| 3741 | Scattered Supplies | 4 | completed | 290.8 | 311.3 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 311.9 | 326.2 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 326.7 | 392.7 | 66.0 |
| 4526 | Spatial Anomaly | 4 | completed | 393.4 | 396.3 | 2.8 |
| 3673 | Contact with Thayd | 4 | completed | 397.1 | 406.6 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 407.4 | 408.0 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 409.0 | 409.5 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 410.2 |  |  |
| 8962 | A Banner Day | 5 | completed | 524.3 | 524.9 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 525.5 | 531.8 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 532.8 | 533.7 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | accepted | 534.3 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 713.9 | 714.5 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 715.8 | 719.8 | 4.0 |
| 4948 | Release the Hounds  | 6 | completed | 720.8 | 731.5 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 732.0 | 742.3 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 742.9 | 743.5 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 744.1 | 755.1 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 755.7 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 770.4 | 771.0 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 771.6 | 810.2 | 38.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 810.8 | 815.0 | 4.2 |
| 5317 | An Eye for the Color | 6 | completed | 815.8 | 816.7 | 0.8 |
| 10043 | Support Training: Healing | 6 | accepted | 817.2 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 880.4 | 884.0 | 3.6 |
| 6680 | Nature's Nightlight | 6 | completed | 886.8 | 891.2 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 892.1 | 897.8 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 898.6 | 1287.8 | 389.1 |
| 6679 | Flower Brigade | 6 | completed | 902.2 | 950.2 | 48.1 |
| 6674 | Catch and Release | 6 | completed | 951.2 | 973.8 | 22.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 974.3 | 991.0 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 991.6 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 996.2 | 999.0 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 999.9 | 1052.7 | 52.7 |
| 6677 | Restoring the Balance | 6 | completed | 1053.2 | 1075.8 | 22.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 1077.2 | 1078.5 | 1.3 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1079.1 | 1083.8 | 4.7 |
| 4519 | Protostar SOS | 7 | completed | 1084.5 | 1085.5 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 1086.1 | 1097.1 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1097.9 | 1105.4 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1106.1 | 1133.4 | 27.3 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1134.2 | 1148.8 | 14.6 |
| 4536 | Yeti Extermination | 7 | accepted | 1149.4 |  |  |
| 4946 | Dragged Off.... | 7 | completed | 1182.0 | 1195.9 | 13.8 |
| 4951 | Weapons of War | 7 | completed | 1197.2 | 1205.4 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 1206.7 | 1210.3 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1210.9 | 1223.3 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 1223.9 | 1287.2 | 63.3 |
| 6621 | Tools of the Trade | 7 | completed | 1288.4 | 1303.6 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 1304.5 | 1316.9 | 12.5 |
| 6628 | A Heralded Horn | 7 | completed | 1317.8 | 1342.3 | 24.6 |
| 6629 | Watcher's Warning | 7 | completed | 1342.9 | 1406.3 | 63.4 |
| 9025 | An Explorer's Delicacy | 7 | completed | 1407.2 | 1407.8 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 1409.1 | 1429.6 | 20.4 |
| 6797 | Tampered Signals | 8 | completed | 1430.2 | 1442.9 | 12.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 1443.5 | 1449.2 | 5.7 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 1450.1 | 1529.7 | 79.6 |
| 6659 | A Visit to the Doctor | 8 | completed | 1530.5 | 1531.9 | 1.3 |
| 6660 | Information Extraction | 8 | completed | 1532.5 | 1543.5 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 1544.1 | 1554.1 | 10.0 |
| 6662 | Grave Robbery | 8 | accepted | 1554.7 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 1608.3 |  |  |
| 6666 | Bad Vibes | 8 | completed | 1776.6 | 1783.6 | 7.0 |
| 6668 | Science Lesson | 8 | completed | 1784.2 | 1789.7 | 5.5 |
| 4971 | Marooned | 8 | completed | 1791.0 | 1795.8 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 1797.2 | 1812.1 | 15.0 |
| 4952 | DRED Reckoning | 8 | accepted | 1812.7 |  |  |
| 3771 | Disturbing Data | 8 | completed | 1845.7 | 1859.9 | 14.2 |
| 3785 | Unwelcome Guests | 8 | completed | 1860.5 | 1878.2 | 17.6 |
| 3765 | He's the Brains | 8 | accepted | 1878.8 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 1947.0 | 2002.1 | 55.1 |
| 4538 | Expensive Diet | 8 | completed | 2003.1 | 2069.7 | 66.6 |
| 4714 | Miner Savior | 9 | completed | 2070.7 | 2110.2 | 39.5 |
| 5024 | Rotten Roan | 9 | completed | 2111.0 | 2122.2 | 11.2 |
| 3912 | Roan Killers | 9 | completed | 2122.8 | 2235.9 | 113.2 |
| 4764 | A Noble Deed | 9 | completed | 2236.5 | 2240.3 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 2240.9 | 2241.5 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 2242.1 | 2242.6 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 2243.7 | 2257.5 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | completed | 2258.9 | 2332.8 | 73.9 |
| 6998 | Gargantuan Tale | 9 | completed | 2333.4 | 2336.5 | 3.1 |
| 6999 | Hijunga Defenses | 9 | accepted | 2337.1 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 2446.4 | 2456.4 | 9.9 |
| 7022 | Herbal Remedy | 9 | accepted | 2457.8 |  |  |
| 6968 | Gather the Crew | 10 | accepted | 2552.0 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 2574.3 | 2591.9 | 17.6 |
| 4723 | Thieving Skeech | 10 | completed | 2592.5 | 2606.0 | 13.5 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 2606.8 | 2607.5 | 0.7 |
| 3915 | A Freebot Puzzle | 10 | completed | 2608.5 | 2660.6 | 52.1 |
| 4711 | Prohibition | 10 | completed | 2680.3 | 2732.0 | 51.7 |
| 3927 | The War On Slush | 10 | completed | 2751.6 | 2815.7 | 64.1 |
| 3925 | Slushed Away | 10 | completed | 2817.1 | 2896.8 | 79.6 |
| 8857 | Crushing the Crowes | 10 | completed | 2897.3 | 2897.9 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 2898.7 | 2910.5 | 11.7 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 2911.4 | 3003.9 | 92.5 |
| 5408 | A Grim Inquisition | 11 | completed | 3024.3 | 3120.1 | 95.7 |
| 4737 | Freedom at Any Cost | 11 | completed | 3120.7 | 3132.1 | 11.5 |
| 4741 | Breakout | 11 | completed | 3132.7 | 3138.4 | 5.7 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 3139.1 | 3202.3 | 63.2 |
| 4743 | Fiery Vengeance | 11 | accepted | 3202.9 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 3238.0 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 3262.5 | 3275.6 | 13.0 |
| 7618 | Small But Effective | 11 | completed | 3276.2 | 3279.4 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 3279.9 | 3297.0 | 17.0 |
| 8842 | Invading Arachnids | 11 | completed | 3298.4 | 3373.3 | 74.9 |
| 8853 | Silk Prison | 11 | completed | 3373.9 | 3382.1 | 8.2 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | completed | 3382.8 | 3448.0 | 65.3 |
| 8816 | Unwinding Webs | 11 | completed | 3448.6 | 3453.9 | 5.2 |
| 8825 | Popping Spiders | 11 | completed | 3454.7 | 3461.3 | 6.6 |
| 6995 | Primal Extraction | 12 | accepted | 3462.2 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 3462.9 | 3469.5 | 6.6 |
| 6962 | A Caring Nurturer | 12 | completed | 3470.4 | 3492.0 | 21.7 |
| 6963 | Indigenous Mapping | 12 | completed | 3492.7 | 3498.2 | 5.6 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 3499.6 |  |  |
| 4978 | Coming in Hot! | 12 | accepted | 3551.0 |  |  |
| 4982 | Following Orders | 12 | completed | 3555.5 | 3579.4 | 23.9 |
| 4826 | Power Struggle  | 12 | completed | 3599.3 | 3600.2 | 0.9 |
| 4984 | Death from Above | 12 | completed | 3600.9 | 3606.4 | 5.5 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | completed | 3607.3 | 3680.9 | 73.6 |
| 8986 | A Dangerous Discovery | 13 | completed | 3681.8 | 3737.0 | 55.2 |
| 10125 | Expedition: Outpost M-13 | 13 | accepted | 3737.6 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 3750.0 | 3751.9 | 1.9 |
| 7064 | Desperate Times | 13 | completed | 3752.9 | 3771.7 | 18.8 |
| 6897 | Decontamination | 13 | completed | 3772.5 | 3779.2 | 6.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 3779.8 | 3784.3 | 4.5 |
| 6899 | Ring of Fire | 13 | completed | 3784.9 | 3806.0 | 21.1 |
| 6900 | Ravenous Dusk | 13 | completed | 3806.6 | 3808.1 | 1.4 |
| 6901 | The Reaper's Harvest | 13 | completed | 3808.7 | 3814.8 | 6.1 |
| 8750 | To the City of Thayd | 13 | completed | 3815.4 | 3818.1 | 2.7 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 3819.0 | 3823.8 | 4.8 |
| 6905 | Vital Recovery | 13 | completed | 3825.2 | 3868.7 | 43.5 |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | completed | 3869.5 | 3925.7 | 56.2 |
| 6902 | Ravenous Reaping | 13 | completed | 3926.4 | 4006.4 | 80.1 |
| 6903 | Sparks | 13 | completed | 4007.1 | 4062.1 | 55.0 |
| 6904 | Tinder | 13 | completed | 4063.5 | 4094.8 | 31.2 |
| 9136 | Loftite Crystal Skull | 13 | completed | 4096.1 | 4101.0 | 4.9 |
| 5101 | A Sticky Situation | 14 | completed | 4102.9 | 4106.4 | 3.5 |
| 5187 | Ammunition Reloaded! | 14 | completed | 4107.3 | 4244.4 | 137.1 |
| 5182 | Dominion Crash Data | 14 | completed | 4264.5 | 4350.3 | 85.8 |
| 4876 | Migrant Mootation | 14 | completed | 4351.1 | 4415.2 | 64.0 |
| 4760 | The Medical Station | 14 | completed | 4415.8 | 4422.4 | 6.6 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 4423.4 | 4423.9 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 4425.1 | 4528.2 | 103.0 |
| 5014 | The Focus of Air | 14 | completed | 4529.2 | 4531.2 | 2.0 |
| 5183 | Out on a Whim | 14 | completed | 4531.8 | 4543.0 | 11.3 |
| 4944 | Unlikely Heroes | 14 | accepted | 4543.9 |  |  |
| 5181 | Exile Express | 14 | completed | 4583.0 | 4590.3 | 7.3 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 4590.9 | 4594.3 | 3.4 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 4594.9 | 4598.7 | 3.8 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | completed | 4599.3 | 4603.1 | 3.8 |
| 9093 | Talon of Osiric | 14 | completed | 4604.5 | 4609.3 | 4.8 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 4610.4 | 4611.0 | 0.6 |
| 4745 | Chemical Warfare | 15 | completed | 4612.1 | 4632.0 | 20.0 |
| 4985 | WANTED: The Canimid Problem [GROUP 2+] | 15 | accepted | 4632.7 |  |  |
| 5205 | Secret Plans: Project Groundswell | 15 | completed | 4650.4 | 4650.9 | 0.6 |
| 5207 | Evacuate Tempest Refuge | 15 | completed | 4651.9 | 4658.6 | 6.7 |
| 5124 | Beyond the Barricades | 15 | completed | 4659.3 | 4700.8 | 41.5 |
| 4753 | Defense Breach | 15 | completed | 4701.4 | 4785.7 | 84.2 |
| 4926 | Calling the Arkship | 15 | completed | 4786.3 | 4791.6 | 5.3 |
| 4755 | Aggressive Reconnaissance | 15 | completed | 4792.2 | 4809.1 | 16.9 |
| 4757 | Fire Brigade | 15 | completed | 4810.0 | 4814.6 | 4.6 |
| 5136 | Check on Windward Notch | 15 | completed | 4815.2 | 4896.8 | 81.6 |
| 9083 | Chromatic Magnificence | 14 | accepted | 4898.3 |  |  |
| 9160 | Housing of the Future | 14 | completed | 4903.9 | 4915.6 | 11.7 |
| 4747 | Honey Haulin' | 15 | completed | 4917.0 | 5062.4 | 145.4 |
| 5159 | Ravenous Ravenok | 15 | completed | 5082.0 | 5158.1 | 76.1 |
| 4748 | Roan, Roan on the Range | 15 | completed | 5158.7 | 5165.4 | 6.7 |
| 4749 | Deliver the Supplies | 15 | completed | 5166.0 | 5170.1 | 4.1 |
| 4758 | Target This | 15 | completed | 5170.9 | 5191.4 | 20.5 |
| 4980 | In Memoriam | 15 | completed | 5192.3 | 5209.8 | 17.5 |
| 4816 | Last Moments | 15 | completed | 5210.9 | 5211.9 | 1.0 |
| 4808 | Resourceful Reallocation | 16 | completed | 5213.3 | 5255.0 | 41.8 |
| 4802 | The Warden | 16 | accepted | 5256.1 |  |  |
| 7631 | WANTED: Bonetalon [GROUP 2+] | 17 | completed | 5276.9 | 5371.3 | 94.4 |
| 4847 | Anomalous Augmentation | 17 | completed | 5372.3 | 5648.7 | 276.4 |
| 4846 | The Hidden Excavation | 17 | achieved | 5649.3 |  |  |
| 4514 | Darkspur Payback | 18 | completed | 5651.9 | 5987.7 | 335.8 |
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

- action_set_in_combat: 8
- action_set_updates: 10
- activations: 575
- amps_taken: 12
- bags_full: 198
- cast_refused_0x33: 1184
- cast_refused_0xA7: 23
- cast_refused_0xF: 9
- casts: 4540
- client_packets_received: 233711
- combat_log_entries: 14668
- deaths: 54
- equipped_upgrades: 5
- events_not_started: 1
- fight_notes: 40
- fight_seconds: 3023
- fight_secs_died: 238
- fight_secs_futile: 113
- fight_secs_killed: 2432
- fight_secs_timeout: 240
- fights_died: 25
- fights_futile: 11
- fights_killed: 245
- fights_timeout: 4
- fights_unfinished: 40
- holdouts_ended: 3
- junk_deleted: 17
- kills: 245
- loot_granted: 572
- loot_offered: 579
- objective_attempts: 390
- path_missions_tried: 3
- quest_abilities_granted: 61
- quest_abilities_removed: 10
- quest_ability_casts: 45
- quests_completed: 161
- server_warnings_by_tag: {'Ability': 8, 'Challenge': 8, 'Instance': 3}
- spells_started: 18010
- teleports: 77
- time_combat_s: 3140
- time_dialog_s: 106
- time_housekeeping_s: 7
- time_loot_s: 215
- time_overhead_s: 343
- time_pump_s: 5926
- time_recover_s: 665
- time_side_s: 53
- time_stuck_s: 632
- time_travel_s: 301
- time_using_s: 1158
- vacuums: 253
- xp_kill: 27706
- xp_kill_events: 295
- xp_other: 4550
- xp_quest: 71157
- xp_rest_bonus: 0
- zone_changes: 298
