# Day one: esper (Exile), strict mode, 2026-10-13

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `316a4a4d` |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 6591.9 s (budget 7200 s) |
| Quests | 158 completed of 184 attempted |
| Deaths | 84 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 2.3 |
| 4 | 140.4 |
| 5 | 314.3 |
| 6 | 575.3 |
| 7 | 814.2 |
| 8 | 1121.0 |
| 9 | 1695.8 |
| 10 | 2174.7 |
| 11 | 2726.4 |
| 12 | 3164.0 |
| 13 | 3761.6 |
| 14 | 4744.9 |
| 15 | 6591.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 4.8 | 49.1 | 44.3 |
| 3667 | The Tower | 3 | completed | 49.7 | 51.6 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 52.2 | 80.3 | 28.1 |
| 8961 | Wreckage Refuge | 3 | completed | 81.1 | 81.6 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 82.5 | 83.0 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 83.9 | 84.5 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 85.3 | 85.9 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 86.4 | 140.4 | 54.0 |
| 3741 | Scattered Supplies | 4 | completed | 141.1 | 161.7 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 162.3 | 176.6 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 177.1 | 210.1 | 33.0 |
| 4526 | Spatial Anomaly | 4 | completed | 210.8 | 213.7 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 214.5 | 224.0 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 224.9 | 225.4 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 226.4 | 227.0 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 227.7 |  |  |
| 8962 | A Banner Day | 5 | completed | 325.5 | 326.0 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 326.7 | 332.9 | 6.2 |
| 3670 | Calm Before the Storm | 5 | completed | 333.9 | 334.9 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 335.4 | 6326.4 | 5991.0 |
| 9153 | A Widow's Closure | 4 | completed | 468.6 | 469.2 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 470.5 | 478.9 | 8.4 |
| 4948 | Release the Hounds  | 6 | completed | 479.9 | 490.5 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 491.2 | 501.4 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 502.1 | 502.7 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 503.3 | 514.3 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 514.8 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 529.5 | 530.1 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 530.7 | 568.8 | 38.1 |
| 4523 | Local Loftite Discoveries | 6 | completed | 569.4 | 573.6 | 4.2 |
| 5317 | An Eye for the Color | 6 | completed | 574.5 | 575.3 | 0.8 |
| 10043 | Support Training: Healing | 6 | accepted | 575.9 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 639.0 | 642.6 | 3.6 |
| 6680 | Nature's Nightlight | 6 | completed | 645.3 | 649.6 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 650.6 | 656.3 | 5.6 |
| 8860 | The Protectors of Celestion | 6 | completed | 657.1 | 1006.0 | 348.9 |
| 6679 | Flower Brigade | 6 | completed | 660.6 | 693.5 | 32.9 |
| 6674 | Catch and Release | 6 | completed | 694.5 | 717.0 | 22.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 717.6 | 734.3 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 734.9 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 739.4 | 742.2 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 743.2 | 771.6 | 28.4 |
| 6677 | Restoring the Balance | 6 | completed | 772.2 | 794.8 | 22.6 |
| 9164 | Touring Tremor Ridge | 6 | completed | 796.1 | 800.8 | 4.7 |
| 4519 | Protostar SOS | 7 | completed | 801.5 | 802.5 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 803.1 | 814.2 | 11.1 |
| 9452 | Venture into Algoroc! | 6 | completed | 815.6 | 817.0 | 1.3 |
| 4528 | Bots Can't Swim | 7 | completed | 818.3 | 825.8 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 826.4 | 846.6 | 20.2 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 847.4 | 861.9 | 14.6 |
| 4536 | Yeti Extermination | 7 | accepted | 862.5 |  |  |
| 4946 | Dragged Off.... | 7 | completed | 895.3 | 909.1 | 13.8 |
| 4951 | Weapons of War | 7 | completed | 910.5 | 918.6 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 920.0 | 923.5 | 3.5 |
| 6618 | Sanctuary Enshrined | 7 | completed | 924.1 | 936.5 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 937.1 | 1005.4 | 68.4 |
| 6621 | Tools of the Trade | 7 | completed | 1006.7 | 1021.9 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 1022.7 | 1035.2 | 12.4 |
| 6628 | A Heralded Horn | 7 | completed | 1036.0 | 1064.0 | 28.0 |
| 6629 | Watcher's Warning | 7 | completed | 1064.6 | 1105.4 | 40.8 |
| 9025 | An Explorer's Delicacy | 7 | completed | 1106.3 | 1106.9 | 0.6 |
| 6797 | Tampered Signals | 8 | completed | 1108.2 | 1121.0 | 12.8 |
| 6626 | End of the Elders | 8 | completed | 1121.6 | 1133.4 | 11.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 1134.0 | 1143.2 | 9.2 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 1144.1 | 1194.6 | 50.6 |
| 6659 | A Visit to the Doctor | 8 | completed | 1195.4 | 1196.8 | 1.3 |
| 6660 | Information Extraction | 8 | completed | 1197.4 | 1208.4 | 11.0 |
| 6661 | Moodie Necropsy | 8 | completed | 1209.0 | 1219.0 | 10.0 |
| 6662 | Grave Robbery | 8 | accepted | 1219.6 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 1273.3 |  |  |
| 6666 | Bad Vibes | 8 | completed | 1395.5 | 1402.6 | 7.0 |
| 6668 | Science Lesson | 8 | completed | 1403.2 | 1408.7 | 5.5 |
| 4971 | Marooned | 8 | completed | 1410.0 | 1414.9 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 1416.2 | 1431.2 | 14.9 |
| 4952 | DRED Reckoning | 8 | accepted | 1431.8 |  |  |
| 3771 | Disturbing Data | 8 | completed | 1464.8 | 1479.0 | 14.2 |
| 3785 | Unwelcome Guests | 8 | completed | 1479.6 | 1522.0 | 42.5 |
| 3765 | He's the Brains | 8 | accepted | 1522.6 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 1611.1 | 1652.3 | 41.2 |
| 4538 | Expensive Diet | 8 | completed | 1653.2 | 1695.8 | 42.6 |
| 4714 | Miner Savior | 9 | completed | 1696.9 | 1721.1 | 24.1 |
| 5024 | Rotten Roan | 9 | completed | 1721.7 | 1732.6 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 1733.2 | 1805.9 | 72.7 |
| 4764 | A Noble Deed | 9 | completed | 1806.5 | 1810.3 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 1810.9 | 1811.5 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 1812.1 | 1812.6 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 1813.7 | 1827.5 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | completed | 1828.9 | 1916.1 | 87.2 |
| 6998 | Gargantuan Tale | 9 | completed | 1916.7 | 1919.8 | 3.1 |
| 6999 | Hijunga Defenses | 9 | accepted | 1920.4 |  |  |
| 7000 | Rowsdower at Stake | 9 | completed | 2028.4 | 2038.3 | 9.9 |
| 7022 | Herbal Remedy | 9 | accepted | 2039.8 |  |  |
| 6968 | Gather the Crew | 10 | accepted | 2134.1 |  |  |
| 5034 | The Lurking Terror | 10 | completed | 2156.4 | 2174.7 | 18.3 |
| 4723 | Thieving Skeech | 10 | completed | 2175.5 | 2189.0 | 13.5 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 2189.5 | 2190.1 | 0.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 2191.0 | 2261.8 | 70.8 |
| 4711 | Prohibition | 10 | completed | 2281.4 | 2333.2 | 51.7 |
| 3927 | The War On Slush | 10 | completed | 2352.8 | 2424.3 | 71.5 |
| 3925 | Slushed Away | 10 | completed | 2424.9 | 2477.8 | 52.9 |
| 8857 | Crushing the Crowes | 10 | completed | 2478.4 | 2479.0 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 2479.8 | 2491.5 | 11.7 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 2492.4 | 2554.3 | 61.8 |
| 5408 | A Grim Inquisition | 11 | completed | 2555.7 | 2646.8 | 91.1 |
| 4737 | Freedom at Any Cost | 11 | completed | 2647.4 | 2658.8 | 11.5 |
| 4741 | Breakout | 11 | completed | 2659.4 | 2665.1 | 5.7 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 2665.8 | 2727.2 | 61.4 |
| 4743 | Fiery Vengeance | 11 | accepted | 2727.9 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 2763.0 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 2787.1 | 2799.2 | 12.0 |
| 7618 | Small But Effective | 11 | completed | 2799.8 | 2803.0 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 2803.5 | 2820.6 | 17.0 |
| 8842 | Invading Arachnids | 11 | completed | 2822.0 | 2874.0 | 52.0 |
| 8853 | Silk Prison | 11 | completed | 2874.6 | 2882.9 | 8.3 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | completed | 2883.6 | 2929.6 | 46.0 |
| 8816 | Unwinding Webs | 11 | completed | 2930.2 | 2935.5 | 5.2 |
| 8825 | Popping Spiders | 11 | completed | 2936.4 | 2942.9 | 6.6 |
| 6995 | Primal Extraction | 12 | accepted | 2943.9 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 2944.6 | 2951.3 | 6.6 |
| 6962 | A Caring Nurturer | 12 | completed | 2952.1 | 2973.8 | 21.7 |
| 6963 | Indigenous Mapping | 12 | completed | 2974.4 | 2980.0 | 5.6 |
| 4983 | Stone Compatriot Rescue | 12 | accepted | 2981.4 |  |  |
| 4978 | Coming in Hot! | 12 | accepted | 3032.8 |  |  |
| 4982 | Following Orders | 12 | completed | 3037.3 | 3042.2 | 4.9 |
| 4826 | Power Struggle  | 12 | completed | 3043.1 | 3044.0 | 0.9 |
| 4984 | Death from Above | 12 | completed | 3044.7 | 3050.2 | 5.5 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | completed | 3051.1 | 3121.4 | 70.3 |
| 8986 | A Dangerous Discovery | 13 | completed | 3122.3 | 3164.0 | 41.7 |
| 10125 | Expedition: Outpost M-13 | 13 | accepted | 3164.8 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 3177.5 | 3179.4 | 1.9 |
| 7064 | Desperate Times | 13 | completed | 3180.4 | 3199.3 | 18.8 |
| 6897 | Decontamination | 13 | completed | 3199.9 | 3206.6 | 6.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 3207.2 | 3211.7 | 4.5 |
| 6899 | Ring of Fire | 13 | completed | 3212.4 | 3233.5 | 21.1 |
| 6900 | Ravenous Dusk | 13 | completed | 3234.2 | 3235.6 | 1.4 |
| 6901 | The Reaper's Harvest | 13 | completed | 3236.3 | 3242.3 | 6.1 |
| 8750 | To the City of Thayd | 13 | completed | 3243.0 | 3245.7 | 2.7 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 3246.7 | 3251.5 | 4.8 |
| 6905 | Vital Recovery | 13 | completed | 3252.9 | 3296.4 | 43.5 |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | completed | 3297.2 | 3371.9 | 74.6 |
| 6902 | Ravenous Reaping | 13 | completed | 3372.5 | 3502.9 | 130.4 |
| 6903 | Sparks | 13 | completed | 3503.6 | 3558.6 | 55.0 |
| 6904 | Tinder | 13 | completed | 3559.2 | 3590.5 | 31.3 |
| 9136 | Loftite Crystal Skull | 13 | completed | 3591.8 | 3596.7 | 4.9 |
| 5101 | A Sticky Situation | 14 | completed | 3597.8 | 3601.3 | 3.5 |
| 5187 | Ammunition Reloaded! | 14 | completed | 3602.2 | 3761.6 | 159.4 |
| 5182 | Dominion Crash Data | 14 | completed | 3762.7 | 3840.5 | 77.8 |
| 4876 | Migrant Mootation | 14 | completed | 3860.3 | 3959.1 | 98.8 |
| 4760 | The Medical Station | 14 | completed | 3959.8 | 3966.4 | 6.7 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 3967.3 | 3967.9 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 3969.1 | 4083.3 | 114.2 |
| 5183 | Out on a Whim | 14 | completed | 4084.3 | 4095.6 | 11.3 |
| 5014 | The Focus of Air | 14 | completed | 4096.4 | 4098.4 | 2.0 |
| 4944 | Unlikely Heroes | 14 | accepted | 4099.3 |  |  |
| 5181 | Exile Express | 14 | completed | 4138.4 | 4145.6 | 7.2 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 4146.3 | 4149.7 | 3.4 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 4150.3 | 4154.0 | 3.8 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | completed | 4154.6 | 4158.4 | 3.8 |
| 9093 | Talon of Osiric | 14 | completed | 4159.8 | 4164.6 | 4.8 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 4165.7 | 4166.3 | 0.6 |
| 4745 | Chemical Warfare | 15 | completed | 4167.3 | 4187.3 | 19.9 |
| 7120 | WANTED: Stickypaw [GROUP 2+] | 15 | completed | 4187.9 | 4327.3 | 139.4 |
| 4747 | Honey Haulin' | 15 | completed | 4328.0 | 4486.1 | 158.2 |
| 4985 | WANTED: The Canimid Problem [GROUP 2+] | 15 | accepted | 4486.7 |  |  |
| 5205 | Secret Plans: Project Groundswell | 15 | completed | 4504.4 | 4504.9 | 0.6 |
| 4758 | Target This | 15 | completed | 4505.8 | 4526.0 | 20.2 |
| 5207 | Evacuate Tempest Refuge | 15 | completed | 4526.6 | 4533.3 | 6.7 |
| 4980 | In Memoriam | 15 | completed | 4534.2 | 4570.7 | 36.5 |
| 5159 | Ravenous Ravenok | 15 | completed | 4590.7 | 4732.8 | 142.1 |
| 4748 | Roan, Roan on the Range | 15 | completed | 4733.5 | 4740.2 | 6.7 |
| 4749 | Deliver the Supplies | 15 | completed | 4740.8 | 4744.9 | 4.1 |
| 9083 | Chromatic Magnificence | 14 | accepted | 4746.5 |  |  |
| 9160 | Housing of the Future | 14 | completed | 4752.5 | 4764.2 | 11.7 |
| 4816 | Last Moments | 15 | completed | 4765.6 | 4766.6 | 1.0 |
| 4808 | Resourceful Reallocation | 16 | completed | 4768.0 | 4809.8 | 41.8 |
| 4802 | The Warden | 16 | accepted | 4829.9 |  |  |
| 7631 | WANTED: Bonetalon [GROUP 2+] | 17 | completed | 4907.6 | 4993.2 | 85.5 |
| 4847 | Anomalous Augmentation | 17 | completed | 4994.2 | 5267.7 | 273.5 |
| 4846 | The Hidden Excavation | 17 | achieved | 5268.3 |  |  |
| 4514 | Darkspur Payback | 18 | completed | 5270.8 | 5670.5 | 399.7 |
| 4516 | Boss Xagg's Due | 18 | accepted | 5671.1 |  |  |
| 4515 | Scientific Recovery | 18 | accepted | 5671.9 |  |  |
| 8806 | An All-Consuming Passion | 25 | accepted | 6036.6 |  |  |
| 3782 | Dead Silence | 8 | completed | 6327.0 | 6328.9 | 1.9 |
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
| no_receiver | 1 | 4846 The Hidden Excavation | no receiver spawned in the worlds played | receivers [18028] ("Sue Digstone") have no spawn in any world played ([426, 51]) and the quest can't be turned in by communicator |  |
| no_place | 3 | 4516  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 950 of world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 4516 Boss Xagg's Due | the objective didn't advance in three tries | {:zone, 950}; objective text: "Enter the Dust Stalker"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 4516  | a creature the quest needs has no spawn in the world data | no spawn of [16707] ("Boss Xagg") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 4516 Boss Xagg's Due | the objective didn't advance in three tries | kill [16707]; objective text: "Kill $(creature=16707)"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 4515 Scientific Recovery | the objective didn't advance in three tries | activate [21237]; objective text: "Activate $m(creature=21237)"; progress 0/4 after 3 attempts (10 s last) |  |
| quest_not_achieved | 1 | 4515 Scientific Recovery | only blocked or optional objectives were left | objectives left: #1 7585 (type 12) |  |
| no_spawn | 3 | 8806  | a creature the quest needs has no spawn in the world data | no spawn of [56731] ("Dazed Mutation") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 8806 An All-Consuming Passion | the objective didn't advance in three tries | activate [56731]; objective text: "Lure the $(creature=46429) to $(creature=46440)"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 49 (Pikefall Expedition (Algoroc, Demonclaw Pass)) joined but not finished in 4 minutes (units [22287, 21809, 18628]) |  |

## Counters

- action_set_in_combat: 2
- action_set_updates: 10
- activations: 618
- amps_taken: 12
- bags_full: 198
- cast_refused_0x33: 178
- cast_refused_0xA7: 4
- cast_refused_0xB6: 107
- cast_refused_0xF: 9
- casts: 2924
- client_packets_received: 202515
- combat_log_entries: 8502
- deaths: 84
- equipped_upgrades: 3
- events_joined: 1
- events_not_started: 1
- events_timeout: 1
- fight_notes: 40
- fight_seconds: 3321
- fight_secs_died: 313
- fight_secs_futile: 372
- fight_secs_killed: 1978
- fight_secs_timeout: 658
- fights_died: 40
- fights_futile: 23
- fights_killed: 312
- fights_timeout: 14
- fights_unfinished: 77
- holdouts_ended: 6
- junk_deleted: 16
- kills: 312
- loot_granted: 677
- loot_offered: 677
- objective_attempts: 396
- path_missions_completed: 4
- path_missions_tried: 7
- quest_abilities_granted: 66
- quest_abilities_removed: 10
- quest_ability_casts: 45
- quests_completed: 158
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 17, 'Instance': 3}
- spells_started: 8644
- teleports: 84
- time_combat_s: 3517
- time_dialog_s: 105
- time_housekeeping_s: 6
- time_loot_s: 291
- time_overhead_s: 345
- time_pump_s: 6498
- time_recover_s: 668
- time_side_s: 135
- time_stuck_s: 668
- time_travel_s: 310
- time_using_s: 1214
- vacuums: 303
- xp_kill: 26941
- xp_kill_events: 279
- xp_other: 5154
- xp_quest: 68025
- xp_rest_bonus: 0
- zone_changes: 300
