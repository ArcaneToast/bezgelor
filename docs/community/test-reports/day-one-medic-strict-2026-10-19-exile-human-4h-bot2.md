# Day one: medic (Exile), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `eb46f339` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 5168.8 s (budget 14400 s) |
| Quests | 188 completed of 199 attempted |
| Deaths | 2 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.0 |
| 4 | 352.5 |
| 5 | 549.3 |
| 6 | 810.3 |
| 7 | 1100.1 |
| 8 | 1355.2 |
| 9 | 1748.6 |
| 10 | 2238.7 |
| 11 | 2478.2 |
| 12 | 2895.2 |
| 13 | 3558.1 |
| 14 | 4202.4 |
| 15 | 5168.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 7.0 | 117.8 | 110.8 |
| 3667 | The Tower | 3 | completed | 118.5 | 120.5 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 121.0 | 189.5 | 68.5 |
| 8961 | Wreckage Refuge | 3 | completed | 190.4 | 190.9 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 191.7 | 192.3 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 193.2 | 193.8 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 194.6 | 195.2 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 195.7 | 352.5 | 156.8 |
| 3741 | Scattered Supplies | 4 | completed | 353.2 | 362.1 | 8.9 |
| 3886 | Fiery Distraction | 4 | completed | 362.7 | 368.9 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 369.5 | 443.3 | 73.8 |
| 4526 | Spatial Anomaly | 4 | completed | 444.0 | 446.0 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 446.8 | 451.8 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 452.7 | 453.3 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 454.2 | 454.8 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 455.5 | 558.2 | 102.7 |
| 3963 | More Important Than Revenge | 5 | completed | 558.8 | 561.5 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 562.3 | 566.7 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 567.6 | 568.1 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 569.2 | 570.2 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 570.7 | 618.5 | 47.8 |
| 9153 | A Widow's Closure | 4 | completed | 619.7 | 620.3 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 621.5 | 632.3 | 10.8 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 632.9 | 633.5 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 634.1 | 639.2 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 639.8 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 893.2 | 898.6 | 5.3 |
| 6680 | Nature's Nightlight | 6 | completed | 901.2 | 905.7 | 4.5 |
| 9087 | Touring Woodhaven | 6 | completed | 906.7 | 912.4 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 913.3 | 1113.8 | 200.5 |
| 6679 | Flower Brigade | 6 | completed | 916.8 | 1024.2 | 107.4 |
| 6674 | Catch and Release | 6 | completed | 1025.3 | 1045.5 | 20.2 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1046.1 | 1052.8 | 6.7 |
| 6671 | A Fiery Escape | 6 | completed | 1053.4 | 1063.0 | 9.6 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1063.6 | 1100.1 | 36.5 |
| 6672 | Greenbough Guardian | 6 | completed | 1100.9 | 1106.3 | 5.4 |
| 6673 | Firefighting | 6 | completed | 1106.9 | 1112.6 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 1115.0 | 1122.6 | 7.6 |
| 10072 | Support Training: Healing | 6 | accepted | 1123.8 |  |  |
| 6677 | Restoring the Balance | 6 | completed | 1130.2 | 1159.0 | 28.8 |
| 6678 | Dear to My Heart | 6 | completed | 1160.0 | 1161.8 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1163.0 | 1167.7 | 4.7 |
| 4544 | Sweep and Clear | 6 | completed | 1168.3 | 1176.2 | 7.9 |
| 8953 | The Algoroc Accord | 6 | completed | 1176.9 | 1177.5 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1178.1 | 1195.3 | 17.2 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1195.9 | 1209.1 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 1210.0 | 1210.8 | 0.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1211.5 | 1216.3 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1217.5 | 1218.6 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1219.3 | 1220.4 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1221.0 | 1226.1 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1226.7 | 1249.2 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1249.8 | 1280.9 | 31.0 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1281.6 | 1288.7 | 7.0 |
| 4536 | Yeti Extermination | 7 | completed | 1289.3 | 1328.9 | 39.6 |
| 4946 | Dragged Off.... | 7 | completed | 1329.6 | 1335.7 | 6.2 |
| 3792 | Trapped | 7 | completed | 1336.9 | 1356.4 | 19.5 |
| 4951 | Weapons of War | 7 | completed | 1357.8 | 1967.4 | 609.6 |
| 6619 | The Watcher's Way | 7 | completed | 1359.0 | 1362.6 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1363.2 | 1375.7 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 1376.3 | 1451.0 | 74.7 |
| 6621 | Tools of the Trade | 7 | completed | 1451.6 | 1458.5 | 6.9 |
| 6625 | Flush the Ambush | 7 | completed | 1459.4 | 1505.6 | 46.1 |
| 6624 | Composing a Toxoid | 7 | completed | 1506.2 | 1605.1 | 98.9 |
| 6623 | Stitched Together | 7 | completed | 1606.5 | 1617.8 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 1619.5 | 1634.4 | 14.9 |
| 6629 | Watcher's Warning | 7 | completed | 1635.0 | 1693.2 | 58.2 |
| 9025 | An Explorer's Delicacy | 7 | completed | 1694.1 | 1694.7 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 1695.9 | 1710.7 | 14.8 |
| 6797 | Tampered Signals | 8 | completed | 1711.3 | 1715.8 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 1716.4 | 1724.1 | 7.7 |
| 6659 | A Visit to the Doctor | 8 | completed | 1725.0 | 1726.2 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 1726.8 | 1737.9 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 1738.5 | 1748.6 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 1749.3 | 1759.1 | 9.8 |
| 6663 | Relic Calling | 8 | completed | 1759.9 | 1767.7 | 7.8 |
| 6668 | Science Lesson | 8 | completed | 1768.3 | 1773.9 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 1774.5 | 1797.6 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 1798.5 | 1801.3 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 1802.0 |  |  |
| 6665 | Vegging Out | 8 | completed | 1856.4 | 1878.4 | 22.0 |
| 4971 | Marooned | 8 | completed | 1879.6 | 1881.4 | 1.8 |
| 3786 | Technical Difficulties | 8 | completed | 1898.3 | 1904.8 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 1905.4 | 1930.6 | 25.3 |
| 3785 | Unwelcome Guests | 8 | completed | 1931.2 | 1966.8 | 35.6 |
| 3765 | He's the Brains | 8 | completed | 1968.0 | 2011.6 | 43.5 |
| 3766 | They're Back! | 8 | accepted | 2012.2 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 2013.1 |  |  |
| 4538 | Expensive Diet | 8 | completed | 2014.0 | 2072.4 | 58.4 |
| 3782 | Dead Silence | 8 | completed | 2073.4 | 2075.4 | 1.9 |
| 3771 | Disturbing Data | 8 | completed | 2076.4 | 2082.7 | 6.2 |
| 4714 | Miner Savior | 9 | completed | 2083.6 | 2151.7 | 68.1 |
| 5024 | Rotten Roan | 9 | completed | 2152.5 | 2157.4 | 4.9 |
| 3912 | Roan Killers | 9 | completed | 2158.0 | 2239.7 | 81.7 |
| 4764 | A Noble Deed | 9 | completed | 2240.3 | 2242.2 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 2242.8 | 2243.4 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 2244.0 | 2244.7 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 2245.4 | 2249.1 | 3.8 |
| 4789 | The Next Steps | 9 | completed | 2249.7 | 2250.7 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 2251.3 | 2256.4 | 5.2 |
| 4705 | Vigilante Justice | 9 | completed | 2257.0 | 2264.0 | 6.9 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 2264.8 | 2265.4 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 2266.0 | 2307.4 | 41.4 |
| 5021 | Fire and Forget | 9 | completed | 2308.1 | 2312.6 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 2313.9 | 2318.7 | 4.9 |
| 7022 | Herbal Remedy | 9 | completed | 2320.0 | 2377.0 | 57.0 |
| 7357 | Trials of a Matria | 9 | completed | 2377.6 | 2379.0 | 1.4 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 2379.7 | 2393.0 | 13.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 2393.6 | 2402.6 | 9.0 |
| 7025 | Sylvan Test of Heart | 9 | completed | 2403.2 | 2421.8 | 18.6 |
| 8759 | Crowning Ceremony | 9 | completed | 2422.4 | 2424.1 | 1.7 |
| 6998 | Gargantuan Tale | 9 | completed | 2425.4 | 2428.5 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 2429.1 | 2478.2 | 49.0 |
| 7000 | Rowsdower at Stake | 9 | completed | 2479.0 | 2485.3 | 6.3 |
| 7002 | Breaking Free | 9 | completed | 2485.9 | 2496.1 | 10.1 |
| 7055 | Wayfarer's Passage | 9 | completed | 2497.1 | 2499.3 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 2500.5 | 2509.3 | 8.8 |
| 7004 | Biting Back | 9 | completed | 2510.0 | 2563.5 | 53.5 |
| 7005 | Risky Riches | 9 | completed | 2564.5 | 2576.3 | 11.8 |
| 7006 | On to Sylvan Glade | 9 | completed | 2577.5 | 2579.6 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 2580.3 | 2580.9 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 2581.6 | 2594.5 | 13.0 |
| 6969 | Making Contact | 10 | completed | 2595.2 | 2605.3 | 10.1 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 2605.9 | 2666.1 | 60.2 |
| 6970 | Follow the Data | 10 | completed | 2666.8 | 2679.4 | 12.6 |
| 6971 | A Taste of Augmentation | 10 | completed | 2680.0 | 2688.7 | 8.7 |
| 6972 | Caretaker Showdown | 10 | completed | 2689.4 | 2697.2 | 7.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 2697.9 | 2698.5 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 2699.7 | 2806.5 | 106.8 |
| 8813 | In Memory | 10 | completed | 2807.8 | 2813.4 | 5.6 |
| 5034 | The Lurking Terror | 10 | completed | 2814.6 | 2825.6 | 10.9 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 2826.2 | 2829.2 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 2829.8 | 2893.0 | 63.2 |
| 4023 | Gallow's Departed | 9 | completed | 2893.6 | 2895.2 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 2896.0 | 2903.6 | 7.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 2904.5 | 2912.5 | 8.0 |
| 4711 | Prohibition | 10 | completed | 2913.2 | 2918.9 | 5.8 |
| 3927 | The War On Slush | 10 | completed | 2919.6 | 2928.4 | 8.8 |
| 3925 | Slushed Away | 10 | completed | 2929.1 | 3135.8 | 206.7 |
| 8857 | Crushing the Crowes | 10 | completed | 3136.5 | 3137.0 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 3137.9 | 3147.5 | 9.5 |
| 6973 | Careful Pickings | 10 | completed | 3148.7 | 3155.8 | 7.1 |
| 8825 | Popping Spiders | 11 | completed | 3156.8 | 3163.2 | 6.4 |
| 8816 | Unwinding Webs | 11 | completed | 3163.9 | 3169.2 | 5.3 |
| 8842 | Invading Arachnids | 11 | completed | 3169.9 | 3228.7 | 58.8 |
| 8853 | Silk Prison | 11 | completed | 3229.4 | 3237.5 | 8.1 |
| 7051 | Covert Communications | 11 | completed | 3238.3 | 3238.9 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 3239.5 | 3244.8 | 5.3 |
| 6982 | Reprogramming Interrogation | 11 | completed | 3245.4 | 3247.3 | 1.8 |
| 6983 | Sum Zero Aggressor | 11 | completed | 3248.7 | 3320.6 | 71.9 |
| 6984 | Divert Attention | 11 | completed | 3321.3 | 3327.7 | 6.4 |
| 6985 | Going Out with a Blast | 11 | completed | 3328.3 | 3335.1 | 6.8 |
| 6986 | Shoot for the Stars | 11 | completed | 3335.8 | 3338.6 | 2.8 |
| 6987 | Invasive Intelligence | 11 | accepted | 3339.2 |  |  |
| 6990 | Research and Development | 11 | completed | 3353.1 | 3452.6 | 99.5 |
| 6989 | Listen Like Shadows | 11 | completed | 3453.5 | 3461.2 | 7.7 |
| 7617 | Rockridge Rascals | 11 | completed | 3462.5 | 3471.9 | 9.5 |
| 7618 | Small But Effective | 11 | completed | 3472.6 | 3475.8 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 3476.5 | 3483.7 | 7.2 |
| 5408 | A Grim Inquisition | 11 | completed | 3484.8 | 3571.7 | 86.9 |
| 4737 | Freedom at Any Cost | 11 | completed | 3572.3 | 3577.9 | 5.5 |
| 4741 | Breakout | 11 | completed | 3578.5 | 3590.4 | 11.8 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 3591.2 | 3630.2 | 39.0 |
| 4743 | Fiery Vengeance | 11 | accepted | 3630.9 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 3632.0 | 3685.4 | 53.4 |
| 4294 | A Call to Arm | 11 | completed | 3686.1 | 3689.0 | 2.9 |
| 3939 | Alpha Strike | 11 | completed | 3689.7 | 3709.1 | 19.4 |
| 3930 | The Final Showdown | 11 | completed | 3709.8 | 3722.5 | 12.7 |
| 5425 | Gallow's Savior | 11 | completed | 3723.2 | 3724.2 | 1.0 |
| 3918 | Too Many Girrok! | 11 | completed | 3725.4 | 3791.0 | 65.5 |
| 4771 | Automated Demolition | 11 | accepted | 3791.8 |  |  |
| 4830 | Dangerous Science | 12 | completed | 3792.9 | 3793.9 | 1.0 |
| 4978 | Coming in Hot! | 12 | completed | 3794.6 | 3796.6 | 2.1 |
| 4856 | The Best Offense | 12 | completed | 3797.3 | 3923.4 | 126.1 |
| 4842 | Power Surge | 12 | completed | 3924.1 | 3928.1 | 4.1 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 3928.8 | 3933.3 | 4.5 |
| 5465 | Shields Up | 12 | completed | 3934.0 | 3944.6 | 10.6 |
| 4989 | Clear a Path to Belle | 12 | completed | 3945.3 | 4089.7 | 144.5 |
| 5469 | Scientific Sampling | 12 | completed | 4090.4 | 4203.4 | 113.0 |
| 4826 | Power Struggle  | 12 | completed | 4204.2 | 4205.3 | 1.1 |
| 4984 | Death from Above | 12 | completed | 4206.2 | 4278.3 | 72.1 |
| 7635 | Augmentation Case Study | 12 | completed | 4298.5 | 4440.4 | 141.9 |
| 4987 | Spawned Out | 12 | completed | 4460.3 | 4639.8 | 179.6 |
| 5318 | Grafted Gronyx | 12 | completed | 4640.7 | 4799.6 | 158.9 |
| 4825 | Closing the Circuit | 12 | completed | 4800.8 | 4807.5 | 6.8 |
| 4982 | Following Orders | 12 | accepted | 4809.0 |  |  |
| 6961 | A Meeting of Minds | 12 | completed | 4811.1 | 4813.1 | 2.1 |
| 6995 | Primal Extraction | 12 | accepted | 4814.0 |  |  |
| 6953 | Trespasser | 12 | completed | 4814.9 | 4817.0 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 4817.9 | 4926.4 | 108.5 |
| 6955 | Seeking the Source | 12 | completed | 4927.5 | 4932.7 | 5.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 4933.5 | 4936.0 | 2.5 |
| 6964 | Spilling Lifeblood | 12 | completed | 4936.9 | 4985.1 | 48.3 |
| 6959 | Horizon | 12 | completed | 4986.4 | 4993.6 | 7.1 |
| 6960 | Revealing the Source | 12 | completed | 4994.5 | 4997.1 | 2.6 |
| 6952 | Primal Blades | 12 | completed | 4997.9 | 5128.5 | 130.6 |
| 6978 | Auger Enhancements | 12 | completed | 5129.4 | 5138.2 | 8.8 |
| 6909 | Botched Negotiations | 12 | completed | 5139.1 | 5147.3 | 8.3 |
| 6979 | Godwood Ascension | 12 | accepted | 5148.3 |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (1 s last) |  |
| no_heal | 1 |  |  | no healing ability in the action set [38201, 16322, 26543, 26038, 25692, 25530] |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | activate [33126]; objective text: "Hack $m(creature=33126)"; progress 3/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | location [{51, {3211.072021, -898.179871, -2157.401855}}]; objective text: "Return to Shroud Gloom"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4771  |  | the quest's item 12452 is not in the bags |  |
| objective_stuck | 1 | 4771 Automated Demolition | the objective didn't advance in three tries | {:use_item, 12452, [17581]}; objective text: "Use $m(creature=17573) to destroy $m(creature=17581) "; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 92
- action_set_updates: 8
- activations: 410
- amps_taken: 10
- bags_full: 295
- cast_refused_0x33: 518
- cast_refused_0xD: 500
- cast_refused_0xF: 10
- casts: 3144
- client_packets_received: 243579
- combat_log_entries: 11460
- csi_answered: 37
- deaths: 2
- equipped_upgrades: 4
- fight_notes: 2
- fight_seconds: 2305
- fight_secs_killed: 2185
- fight_secs_timeout: 120
- fights_killed: 350
- fights_timeout: 2
- fights_unfinished: 2
- group_quests_skipped: 10
- heals_cast: 56
- holocrypt_wakes: 2
- junk_deleted: 12
- kills: 350
- loot_granted: 731
- loot_offered: 734
- objective_attempts: 366
- quest_abilities_granted: 17
- quest_abilities_removed: 15
- quest_ability_casts: 37
- quests_completed: 188
- repairs: 2
- rest_heals: 173
- retreats: 2
- server_warnings_by_tag: {'Ability': 92, 'Challenge': 17, 'Terrain': 1}
- spells_started: 15949
- teleports: 83
- time_combat_s: 2490
- time_dialog_s: 137
- time_housekeeping_s: 20
- time_loot_s: 326
- time_overhead_s: 228
- time_pump_s: 5036
- time_recover_s: 966
- time_stuck_s: 265
- time_travel_s: 331
- time_using_s: 671
- training_room_entries: 1
- vacuums: 315
- xp_kill: 29114
- xp_kill_events: 393
- xp_other: 578
- xp_quest: 70198
- xp_rest_bonus: 0
- zone_changes: 342
