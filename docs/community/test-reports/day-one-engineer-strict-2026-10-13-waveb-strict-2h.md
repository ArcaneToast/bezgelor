# Day one: engineer (Exile), strict mode, 2026-10-13

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `316a4a4d` |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 7228.4 s (budget 7200 s) |
| Quests | 159 completed of 183 attempted |
| Deaths | 248 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 2.2 |
| 4 | 178.9 |
| 5 | 434.6 |
| 6 | 758.6 |
| 7 | 1041.7 |
| 8 | 1513.6 |
| 9 | 2645.4 |
| 10 | 3438.7 |
| 11 | 4257.6 |
| 12 | 4953.3 |
| 13 | 5774.4 |
| 14 | 6474.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 4.7 | 67.0 | 62.3 |
| 3667 | The Tower | 3 | completed | 67.6 | 69.5 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 70.1 | 106.2 | 36.1 |
| 8961 | Wreckage Refuge | 3 | completed | 107.2 | 107.7 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 108.5 | 109.1 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 110.0 | 110.6 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 111.4 | 112.0 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 112.5 | 178.9 | 66.4 |
| 3741 | Scattered Supplies | 4 | completed | 179.6 | 200.2 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 200.7 | 215.0 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 215.7 | 263.1 | 47.4 |
| 4526 | Spatial Anomaly | 4 | completed | 263.8 | 266.6 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 267.5 | 276.9 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 277.8 | 278.4 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 279.4 | 279.9 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 280.6 |  |  |
| 8962 | A Banner Day | 5 | completed | 445.8 | 446.4 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 447.0 | 453.3 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 454.2 | 455.2 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | accepted | 455.8 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 648.0 | 648.6 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 649.9 | 662.0 | 12.1 |
| 4948 | Release the Hounds  | 6 | completed | 663.0 | 673.7 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 674.2 | 684.5 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 685.1 | 685.7 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 686.3 | 697.3 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 697.9 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 712.6 | 713.2 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 713.8 | 752.1 | 38.4 |
| 4523 | Local Loftite Discoveries | 6 | completed | 752.7 | 756.9 | 4.2 |
| 5317 | An Eye for the Color | 6 | completed | 757.8 | 758.6 | 0.8 |
| 10070 | Support Training: Tanking | 6 | accepted | 759.2 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 822.4 | 826.0 | 3.6 |
| 6680 | Nature's Nightlight | 6 | completed | 828.8 | 833.2 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 834.1 | 839.8 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 840.6 | 1351.6 | 510.9 |
| 6679 | Flower Brigade | 6 | completed | 844.2 | 895.0 | 50.8 |
| 6674 | Catch and Release | 6 | completed | 896.0 | 918.5 | 22.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 919.1 | 935.8 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 936.4 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 940.9 | 943.7 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 944.7 | 997.2 | 52.5 |
| 6677 | Restoring the Balance | 6 | completed | 997.8 | 1020.4 | 22.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 1021.7 | 1023.0 | 1.3 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1023.6 | 1028.4 | 4.8 |
| 4519 | Protostar SOS | 7 | completed | 1029.0 | 1030.1 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 1030.7 | 1041.7 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1042.5 | 1050.0 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1050.5 | 1078.5 | 28.0 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1079.3 | 1093.9 | 14.6 |
| 4536 | Yeti Extermination | 7 | accepted | 1094.5 |  |  |
| 4946 | Dragged Off.... | 7 | completed | 1203.3 | 1236.2 | 32.9 |
| 4951 | Weapons of War | 7 | completed | 1237.6 | 1245.8 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 1247.2 | 1250.8 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1251.4 | 1263.8 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 1264.4 | 1351.0 | 86.5 |
| 6621 | Tools of the Trade | 7 | completed | 1352.2 | 1367.4 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 1368.3 | 1381.0 | 12.7 |
| 6628 | A Heralded Horn | 7 | completed | 1381.9 | 1413.2 | 31.4 |
| 6629 | Watcher's Warning | 7 | completed | 1413.9 | 1491.3 | 77.4 |
| 9025 | An Explorer's Delicacy | 7 | completed | 1492.2 | 1492.8 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 1494.2 | 1513.6 | 19.4 |
| 6797 | Tampered Signals | 8 | completed | 1514.2 | 1527.0 | 12.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 1527.7 | 1542.9 | 15.2 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 1543.8 | 1741.4 | 197.6 |
| 6659 | A Visit to the Doctor | 8 | completed | 1742.2 | 1743.5 | 1.3 |
| 6660 | Information Extraction | 8 | completed | 1744.1 | 1755.1 | 11.0 |
| 6661 | Moodie Necropsy | 8 | completed | 1755.7 | 1765.7 | 10.0 |
| 6662 | Grave Robbery | 8 | accepted | 1766.3 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 1820.1 |  |  |
| 6666 | Bad Vibes | 8 | completed | 2038.5 | 2045.6 | 7.1 |
| 6668 | Science Lesson | 8 | completed | 2046.2 | 2051.7 | 5.5 |
| 4971 | Marooned | 8 | completed | 2053.1 | 2057.9 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 2059.2 | 2112.2 | 53.0 |
| 4952 | DRED Reckoning | 8 | accepted | 2112.8 |  |  |
| 3771 | Disturbing Data | 8 | completed | 2145.9 | 2179.1 | 33.2 |
| 3785 | Unwelcome Guests | 8 | completed | 2198.7 | 2275.4 | 76.7 |
| 3765 | He's the Brains | 8 | accepted | 2276.0 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 2375.0 | 2473.3 | 98.3 |
| 4538 | Expensive Diet | 8 | completed | 2474.3 | 2578.5 | 104.2 |
| 4714 | Miner Savior | 9 | completed | 2579.4 | 2645.4 | 65.9 |
| 5024 | Rotten Roan | 9 | completed | 2665.2 | 2676.2 | 11.0 |
| 3912 | Roan Killers | 9 | completed | 2676.8 | 2824.7 | 147.9 |
| 4764 | A Noble Deed | 9 | completed | 2825.3 | 2829.1 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 2829.7 | 2830.3 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 2830.9 | 2831.4 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 2832.5 | 2846.3 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | completed | 2847.7 | 3056.2 | 208.5 |
| 6998 | Gargantuan Tale | 9 | completed | 3056.8 | 3059.9 | 3.1 |
| 6999 | Hijunga Defenses | 9 | accepted | 3060.5 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 3236.3 | 3246.3 | 9.9 |
| 7022 | Herbal Remedy | 9 | accepted | 3247.7 |  |  |
| 6968 | Gather the Crew | 10 | accepted | 3342.0 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 3364.3 | 3405.6 | 41.3 |
| 4723 | Thieving Skeech | 10 | completed | 3406.2 | 3438.7 | 32.5 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 3439.5 | 3440.0 | 0.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 3440.9 | 3492.7 | 51.8 |
| 4711 | Prohibition | 10 | completed | 3512.3 | 3564.1 | 51.8 |
| 3927 | The War On Slush | 10 | completed | 3564.7 | 3659.3 | 94.6 |
| 3925 | Slushed Away | 10 | completed | 3678.9 | 3805.9 | 127.0 |
| 8857 | Crushing the Crowes | 10 | completed | 3806.5 | 3807.1 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 3807.9 | 3819.6 | 11.7 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 3820.5 | 3947.4 | 126.9 |
| 5408 | A Grim Inquisition | 11 | completed | 3967.9 | 4083.9 | 116.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 4103.5 | 4133.9 | 30.5 |
| 4741 | Breakout | 11 | completed | 4153.5 | 4159.3 | 5.7 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 4159.9 | 4257.6 | 97.7 |
| 4743 | Fiery Vengeance | 11 | accepted | 4258.5 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 4312.6 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 4342.8 | 4356.6 | 13.8 |
| 7618 | Small But Effective | 11 | completed | 4357.2 | 4360.3 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 4360.9 | 4378.0 | 17.0 |
| 8842 | Invading Arachnids | 11 | completed | 4379.4 | 4474.3 | 94.9 |
| 8853 | Silk Prison | 11 | completed | 4474.9 | 4483.2 | 8.2 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | completed | 4483.9 | 4561.3 | 77.5 |
| 8816 | Unwinding Webs | 11 | completed | 4562.0 | 4567.3 | 5.3 |
| 8825 | Popping Spiders | 11 | completed | 4568.1 | 4574.8 | 6.7 |
| 6995 | Primal Extraction | 12 | accepted | 4575.8 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 4576.5 | 4583.3 | 6.8 |
| 6962 | A Caring Nurturer | 12 | completed | 4584.1 | 4605.8 | 21.7 |
| 6963 | Indigenous Mapping | 12 | completed | 4606.4 | 4612.2 | 5.8 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 4613.7 |  |  |
| 4978 | Coming in Hot! | 12 | accepted | 4665.1 |  |  |
| 4982 | Following Orders | 12 | completed | 4688.6 | 4712.5 | 23.9 |
| 4826 | Power Struggle  | 12 | completed | 4713.4 | 4714.3 | 0.9 |
| 4984 | Death from Above | 12 | completed | 4715.0 | 4720.5 | 5.5 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | completed | 4721.4 | 4809.4 | 88.0 |
| 8986 | A Dangerous Discovery | 13 | completed | 4810.3 | 4921.4 | 111.1 |
| 10125 | Expedition: Outpost M-13 | 13 | accepted | 4939.0 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 4951.4 | 4953.3 | 1.9 |
| 7064 | Desperate Times | 13 | completed | 4954.5 | 4973.3 | 18.8 |
| 6897 | Decontamination | 13 | completed | 4973.9 | 4980.6 | 6.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 4981.3 | 4985.8 | 4.5 |
| 6899 | Ring of Fire | 13 | completed | 4986.4 | 5007.5 | 21.1 |
| 6900 | Ravenous Dusk | 13 | completed | 5008.1 | 5009.5 | 1.4 |
| 6901 | The Reaper's Harvest | 13 | completed | 5010.2 | 5016.2 | 6.1 |
| 8750 | To the City of Thayd | 13 | completed | 5016.9 | 5019.6 | 2.7 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 5020.5 | 5025.3 | 4.8 |
| 6905 | Vital Recovery | 13 | completed | 5026.7 | 5070.2 | 43.5 |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | completed | 5071.0 | 5143.1 | 72.1 |
| 6902 | Ravenous Reaping | 13 | completed | 5143.8 | 5285.5 | 141.7 |
| 6903 | Sparks | 13 | completed | 5286.2 | 5341.2 | 55.0 |
| 6904 | Tinder | 13 | completed | 5341.9 | 5373.1 | 31.3 |
| 9136 | Loftite Crystal Skull | 13 | completed | 5374.5 | 5379.3 | 4.9 |
| 5101 | A Sticky Situation | 14 | completed | 5380.4 | 5383.9 | 3.5 |
| 5187 | Ammunition Reloaded! | 14 | completed | 5384.8 | 5665.2 | 280.5 |
| 5182 | Dominion Crash Data | 14 | completed | 5686.0 | 5794.2 | 108.2 |
| 4876 | Migrant Mootation | 14 | completed | 5795.0 | 5888.3 | 93.3 |
| 4760 | The Medical Station | 14 | completed | 5888.9 | 5895.6 | 6.7 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 5896.5 | 5897.1 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 5898.3 | 5985.1 | 86.8 |
| 5014 | The Focus of Air | 14 | completed | 5986.1 | 5988.1 | 2.0 |
| 5183 | Out on a Whim | 14 | completed | 5988.7 | 6000.0 | 11.3 |
| 4944 | Unlikely Heroes | 14 | accepted | 6000.8 |  |  |
| 5181 | Exile Express | 14 | completed | 6039.9 | 6047.1 | 7.3 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 6047.7 | 6051.2 | 3.4 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 6051.8 | 6055.5 | 3.8 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | completed | 6056.1 | 6059.9 | 3.8 |
| 9093 | Talon of Osiric | 14 | completed | 6061.4 | 6066.2 | 4.8 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 6067.3 | 6067.9 | 0.6 |
| 4745 | Chemical Warfare | 15 | completed | 6068.9 | 6088.9 | 19.9 |
| 4985 | WANTED: The Canimid Problem [GROUP 2+] | 15 | accepted | 6089.5 |  |  |
| 5205 | Secret Plans: Project Groundswell | 15 | completed | 6107.2 | 6107.8 | 0.6 |
| 5207 | Evacuate Tempest Refuge | 15 | completed | 6108.8 | 6115.5 | 6.7 |
| 5124 | Beyond the Barricades | 15 | completed | 6116.1 | 6183.3 | 67.1 |
| 4753 | Defense Breach | 15 | completed | 6203.7 | 6312.1 | 108.4 |
| 4926 | Calling the Arkship | 15 | completed | 6312.6 | 6317.9 | 5.3 |
| 4755 | Aggressive Reconnaissance | 15 | completed | 6318.5 | 6335.4 | 16.9 |
| 4757 | Fire Brigade | 15 | completed | 6336.3 | 6341.0 | 4.6 |
| 5136 | Check on Windward Notch | 15 | completed | 6341.6 | 6416.0 | 74.4 |
| 4758 | Target This | 15 | completed | 6416.8 | 6437.3 | 20.5 |
| 4980 | In Memoriam | 15 | completed | 6438.2 | 6474.7 | 36.5 |
| 9083 | Chromatic Magnificence | 14 | accepted | 6495.2 |  |  |
| 9160 | Housing of the Future | 14 | completed | 6500.9 | 6512.6 | 11.7 |
| 4747 | Honey Haulin' | 15 | completed | 6514.0 | 6663.8 | 149.8 |
| 5159 | Ravenous Ravenok | 15 | completed | 6664.4 | 6773.9 | 109.5 |
| 4748 | Roan, Roan on the Range | 15 | completed | 6774.5 | 6800.2 | 25.7 |
| 4749 | Deliver the Supplies | 15 | completed | 6800.8 | 6804.9 | 4.1 |
| 4816 | Last Moments | 15 | completed | 6805.9 | 6807.0 | 1.0 |
| 4808 | Resourceful Reallocation | 16 | completed | 6808.3 | 6831.0 | 22.7 |
| 4802 | The Warden | 16 | accepted | 6832.1 |  |  |
| 7631 | WANTED: Bonetalon [GROUP 2+] | 17 | completed | 6890.7 | 6992.1 | 101.4 |
| 4847 | Anomalous Augmentation | 17 | achieved | 6993.1 |  |  |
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

## Counters

- action_set_in_combat: 2
- action_set_updates: 9
- activations: 635
- amps_taken: 11
- bags_full: 290
- cast_refused_0x33: 90
- cast_refused_0xF: 9
- casts: 2786
- client_packets_received: 234699
- combat_log_entries: 12682
- deaths: 248
- equipped_upgrades: 4
- events_not_started: 1
- fight_notes: 40
- fight_seconds: 3211
- fight_secs_died: 1258
- fight_secs_futile: 110
- fight_secs_killed: 1594
- fight_secs_timeout: 249
- fights_died: 154
- fights_futile: 11
- fights_killed: 248
- fights_timeout: 11
- fights_unfinished: 176
- holdouts_ended: 3
- junk_deleted: 15
- kills: 248
- loot_granted: 490
- loot_offered: 506
- objective_attempts: 390
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 60
- quest_abilities_removed: 10
- quest_ability_casts: 45
- quests_completed: 159
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 5, 'Instance': 3}
- spells_started: 13136
- teleports: 76
- time_combat_s: 3381
- time_dialog_s: 105
- time_housekeeping_s: 6
- time_loot_s: 221
- time_overhead_s: 346
- time_pump_s: 7132
- time_recover_s: 1564
- time_side_s: 54
- time_stuck_s: 837
- time_travel_s: 298
- time_using_s: 1252
- vacuums: 249
- xp_kill: 21623
- xp_kill_events: 262
- xp_other: 2567
- xp_quest: 65062
- xp_rest_bonus: 0
- zone_changes: 292
