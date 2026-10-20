# Day one: medic (Exile), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `9aae214e` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 4918.2 s (budget 14400 s) |
| Quests | 188 completed of 200 attempted |
| Deaths | 5 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.7 |
| 4 | 390.9 |
| 5 | 559.3 |
| 6 | 667.1 |
| 7 | 1148.1 |
| 8 | 1385.2 |
| 9 | 1919.5 |
| 10 | 2336.8 |
| 11 | 2634.2 |
| 12 | 3042.5 |
| 13 | 3656.7 |
| 14 | 4273.0 |
| 15 | 4917.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 7.9 | 147.6 | 139.7 |
| 3667 | The Tower | 3 | completed | 148.3 | 150.3 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 150.8 | 214.5 | 63.7 |
| 8961 | Wreckage Refuge | 3 | completed | 215.4 | 215.9 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 216.8 | 217.4 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 218.3 | 218.8 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 219.7 | 220.2 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 220.8 | 390.9 | 170.1 |
| 3741 | Scattered Supplies | 4 | completed | 391.6 | 400.5 | 8.9 |
| 3886 | Fiery Distraction | 4 | completed | 401.1 | 407.4 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 408.0 | 464.0 | 56.0 |
| 4526 | Spatial Anomaly | 4 | completed | 464.7 | 466.7 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 467.5 | 472.5 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 473.4 | 474.0 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 474.9 | 475.5 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 476.2 | 583.0 | 106.7 |
| 3963 | More Important Than Revenge | 5 | completed | 583.5 | 586.1 | 2.6 |
| 3781 | Captives of the Dominion | 5 | completed | 586.9 | 591.3 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 592.2 | 592.7 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 593.8 | 594.7 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 595.3 | 644.1 | 48.8 |
| 9153 | A Widow's Closure | 4 | completed | 645.5 | 646.0 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 647.2 | 660.2 | 13.0 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 660.8 | 661.4 | 0.7 |
| 4541 | Troublesome Tremors | 6 | completed | 662.0 | 667.1 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 667.7 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 930.5 | 936.1 | 5.6 |
| 6680 | Nature's Nightlight | 6 | completed | 938.8 | 943.2 | 4.5 |
| 9087 | Touring Woodhaven | 6 | completed | 944.3 | 950.0 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 950.8 | 1161.8 | 211.0 |
| 6679 | Flower Brigade | 6 | completed | 954.4 | 1065.7 | 111.3 |
| 6674 | Catch and Release | 6 | completed | 1066.7 | 1086.8 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1087.4 | 1094.2 | 6.8 |
| 6671 | A Fiery Escape | 6 | completed | 1094.8 | 1104.4 | 9.6 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1105.0 | 1148.1 | 43.1 |
| 6672 | Greenbough Guardian | 6 | completed | 1148.9 | 1154.3 | 5.4 |
| 6673 | Firefighting | 6 | completed | 1154.8 | 1160.6 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 1163.0 | 1170.5 | 7.5 |
| 10072 | Support Training: Healing | 6 | accepted | 1171.7 |  |  |
| 6677 | Restoring the Balance | 6 | completed | 1178.2 | 1207.0 | 28.8 |
| 6678 | Dear to My Heart | 6 | completed | 1208.0 | 1209.8 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1211.0 | 1215.7 | 4.7 |
| 4544 | Sweep and Clear | 6 | completed | 1216.3 | 1224.2 | 7.9 |
| 8953 | The Algoroc Accord | 6 | completed | 1224.9 | 1225.5 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1226.1 | 1243.3 | 17.2 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1243.9 | 1257.2 | 13.3 |
| 5317 | An Eye for the Color | 6 | completed | 1258.1 | 1258.9 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1259.6 | 1264.4 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1265.6 | 1266.7 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1267.4 | 1268.5 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1269.1 | 1274.2 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1274.8 | 1297.4 | 22.6 |
| 4527 | Irradiated Creatures | 7 | completed | 1298.0 | 1329.0 | 31.1 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1329.8 | 1336.9 | 7.0 |
| 4536 | Yeti Extermination | 7 | completed | 1337.5 | 1378.4 | 40.9 |
| 4946 | Dragged Off.... | 7 | completed | 1379.0 | 1385.2 | 6.2 |
| 3792 | Trapped | 7 | completed | 1386.4 | 1418.4 | 32.0 |
| 4951 | Weapons of War | 7 | completed | 1419.7 | 2103.1 | 683.5 |
| 6619 | The Watcher's Way | 7 | completed | 1420.9 | 1424.5 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1425.1 | 1437.6 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 1438.2 | 1506.1 | 67.9 |
| 6621 | Tools of the Trade | 7 | completed | 1506.7 | 1513.7 | 6.9 |
| 6625 | Flush the Ambush | 7 | completed | 1514.6 | 1555.2 | 40.6 |
| 6624 | Composing a Toxoid | 7 | accepted | 1555.8 |  |  |
| 6623 | Stitched Together | 7 | completed | 1755.4 | 1766.7 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 1768.4 | 1783.2 | 14.9 |
| 6629 | Watcher's Warning | 7 | completed | 1783.8 | 1856.5 | 72.7 |
| 9025 | An Explorer's Delicacy | 7 | completed | 1857.4 | 1858.0 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 1859.2 | 1872.5 | 13.3 |
| 6797 | Tampered Signals | 8 | completed | 1873.1 | 1877.6 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 1878.2 | 1885.4 | 7.2 |
| 6659 | A Visit to the Doctor | 8 | completed | 1886.3 | 1887.5 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 1888.1 | 1899.2 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 1899.8 | 1909.9 | 10.1 |
| 6662 | Grave Robbery | 8 | completed | 1910.5 | 1919.5 | 9.0 |
| 6663 | Relic Calling | 8 | completed | 1920.2 | 1927.9 | 7.7 |
| 6668 | Science Lesson | 8 | completed | 1928.7 | 1935.1 | 6.4 |
| 6666 | Bad Vibes | 8 | completed | 1935.7 | 1958.9 | 23.2 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 1959.7 | 1962.5 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 1963.1 |  |  |
| 6665 | Vegging Out | 8 | completed | 2018.0 | 2040.0 | 22.0 |
| 4971 | Marooned | 8 | completed | 2041.2 | 2043.0 | 1.8 |
| 5284 | Mining Opportunity | 8 | completed | 2044.0 | 2044.6 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 2045.6 | 2052.1 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 2052.7 | 2066.4 | 13.7 |
| 3785 | Unwelcome Guests | 8 | completed | 2067.0 | 2102.6 | 35.6 |
| 3765 | He's the Brains | 8 | completed | 2103.7 | 2136.7 | 33.0 |
| 3766 | They're Back! | 8 | accepted | 2137.3 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 2138.3 |  |  |
| 4538 | Expensive Diet | 8 | completed | 2139.2 | 2191.1 | 51.9 |
| 3782 | Dead Silence | 8 | completed | 2192.1 | 2194.0 | 2.0 |
| 3771 | Disturbing Data | 8 | completed | 2195.1 | 2201.4 | 6.3 |
| 4714 | Miner Savior | 9 | completed | 2202.3 | 2246.6 | 44.2 |
| 5024 | Rotten Roan | 9 | completed | 2247.2 | 2252.1 | 4.9 |
| 3912 | Roan Killers | 9 | completed | 2252.7 | 2336.8 | 84.1 |
| 4764 | A Noble Deed | 9 | completed | 2337.6 | 2339.4 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 2340.0 | 2340.6 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 2341.2 | 2342.0 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 2342.6 | 2346.4 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 2347.0 | 2348.0 | 1.0 |
| 4786 | An Explosive Disruption | 9 | completed | 2348.6 | 2353.7 | 5.1 |
| 4705 | Vigilante Justice | 9 | completed | 2354.3 | 2362.1 | 7.8 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 2362.9 | 2363.5 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 2364.1 | 2407.6 | 43.5 |
| 5021 | Fire and Forget | 9 | completed | 2408.3 | 2412.8 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 2414.0 | 2418.8 | 4.8 |
| 7022 | Herbal Remedy | 9 | completed | 2420.1 | 2477.1 | 57.0 |
| 7357 | Trials of a Matria | 9 | completed | 2477.7 | 2479.0 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 2479.7 | 2492.9 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 2493.5 | 2502.8 | 9.3 |
| 7025 | Sylvan Test of Heart | 9 | completed | 2503.4 | 2569.5 | 66.1 |
| 8759 | Crowning Ceremony | 9 | completed | 2570.1 | 2571.8 | 1.7 |
| 6998 | Gargantuan Tale | 9 | completed | 2573.1 | 2576.3 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 2576.9 | 2627.5 | 50.6 |
| 7000 | Rowsdower at Stake | 9 | completed | 2628.1 | 2634.2 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 2634.9 | 2645.1 | 10.1 |
| 7055 | Wayfarer's Passage | 9 | completed | 2646.1 | 2648.3 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 2649.4 | 2658.3 | 8.9 |
| 7004 | Biting Back | 9 | completed | 2658.9 | 2712.9 | 54.0 |
| 7005 | Risky Riches | 9 | completed | 2713.8 | 2725.5 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 2726.8 | 2728.8 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 2729.4 | 2730.1 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 2730.7 | 2743.6 | 12.9 |
| 6969 | Making Contact | 10 | completed | 2744.3 | 2754.3 | 10.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 2754.9 | 2806.8 | 51.9 |
| 6970 | Follow the Data | 10 | completed | 2807.5 | 2820.1 | 12.6 |
| 6971 | A Taste of Augmentation | 10 | completed | 2820.7 | 2829.3 | 8.5 |
| 6972 | Caretaker Showdown | 10 | completed | 2829.9 | 2837.7 | 7.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 2838.4 | 2839.0 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 2840.3 | 2925.7 | 85.4 |
| 8813 | In Memory | 10 | completed | 2927.0 | 2932.6 | 5.7 |
| 5034 | The Lurking Terror | 10 | completed | 2933.9 | 2942.5 | 8.7 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 2943.2 | 2946.3 | 3.1 |
| 4785 | Emergency Extraction | 10 | completed | 2946.9 | 3013.0 | 66.1 |
| 4023 | Gallow's Departed | 9 | completed | 3013.7 | 3015.2 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 3015.8 | 3042.5 | 26.6 |
| 3915 | A Freebot Puzzle | 10 | accepted | 3062.6 |  |  |
| 3927 | The War On Slush | 10 | completed | 3131.8 | 3140.7 | 8.9 |
| 3925 | Slushed Away | 10 | completed | 3141.4 | 3228.0 | 86.6 |
| 8857 | Crushing the Crowes | 10 | completed | 3228.6 | 3229.2 | 0.6 |
| 4711 | Prohibition | 10 | completed | 3230.1 | 3235.9 | 5.8 |
| 4718 | Rummage for Clues | 10 | completed | 3236.8 | 3246.4 | 9.6 |
| 6973 | Careful Pickings | 10 | completed | 3247.6 | 3254.8 | 7.1 |
| 8825 | Popping Spiders | 11 | completed | 3255.8 | 3262.2 | 6.5 |
| 8816 | Unwinding Webs | 11 | completed | 3262.9 | 3268.2 | 5.3 |
| 8842 | Invading Arachnids | 11 | completed | 3268.9 | 3340.7 | 71.8 |
| 8853 | Silk Prison | 11 | completed | 3341.4 | 3349.6 | 8.2 |
| 7051 | Covert Communications | 11 | completed | 3350.4 | 3351.0 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 3351.6 | 3356.9 | 5.3 |
| 6982 | Reprogramming Interrogation | 11 | completed | 3357.6 | 3359.6 | 2.0 |
| 6983 | Sum Zero Aggressor | 11 | completed | 3361.0 | 3452.0 | 90.9 |
| 6984 | Divert Attention | 11 | completed | 3452.6 | 3458.9 | 6.3 |
| 6985 | Going Out with a Blast | 11 | completed | 3459.6 | 3466.3 | 6.7 |
| 6986 | Shoot for the Stars | 11 | completed | 3467.0 | 3469.8 | 2.8 |
| 6987 | Invasive Intelligence | 11 | accepted | 3470.4 |  |  |
| 6990 | Research and Development | 11 | completed | 3484.2 | 3562.7 | 78.5 |
| 6989 | Listen Like Shadows | 11 | completed | 3563.6 | 3571.2 | 7.6 |
| 7617 | Rockridge Rascals | 11 | completed | 3572.5 | 3579.3 | 6.8 |
| 7618 | Small But Effective | 11 | completed | 3580.0 | 3583.2 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 3583.8 | 3590.9 | 7.1 |
| 5408 | A Grim Inquisition | 11 | completed | 3592.1 | 3657.8 | 65.7 |
| 4737 | Freedom at Any Cost | 11 | completed | 3658.5 | 3664.0 | 5.5 |
| 4741 | Breakout | 11 | completed | 3664.7 | 3676.5 | 11.8 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 3677.2 | 3717.1 | 39.8 |
| 4743 | Fiery Vengeance | 11 | accepted | 3717.9 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 3719.0 | 3777.5 | 58.5 |
| 4294 | A Call to Arm | 11 | completed | 3778.1 | 3781.0 | 2.9 |
| 3939 | Alpha Strike | 11 | completed | 3781.7 | 3797.5 | 15.8 |
| 3930 | The Final Showdown | 11 | completed | 3798.2 | 3808.7 | 10.5 |
| 5425 | Gallow's Savior | 11 | completed | 3809.3 | 3810.3 | 0.9 |
| 3918 | Too Many Girrok! | 11 | completed | 3811.2 | 3865.5 | 54.3 |
| 4771 | Automated Demolition | 11 | accepted | 3866.3 |  |  |
| 4830 | Dangerous Science | 12 | completed | 3867.3 | 3868.3 | 1.0 |
| 4978 | Coming in Hot! | 12 | completed | 3869.0 | 3871.0 | 2.1 |
| 4856 | The Best Offense | 12 | completed | 3871.7 | 4000.0 | 128.3 |
| 4842 | Power Surge | 12 | completed | 4000.7 | 4004.7 | 4.0 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 4005.4 | 4009.9 | 4.5 |
| 5465 | Shields Up | 12 | completed | 4010.6 | 4021.3 | 10.7 |
| 4989 | Clear a Path to Belle | 12 | completed | 4022.0 | 4155.7 | 133.8 |
| 5469 | Scientific Sampling | 12 | completed | 4156.4 | 4273.9 | 117.5 |
| 4826 | Power Struggle  | 12 | completed | 4274.8 | 4275.9 | 1.1 |
| 4984 | Death from Above | 12 | completed | 4276.8 | 4291.9 | 15.1 |
| 7635 | Augmentation Case Study | 12 | completed | 4293.1 | 4301.9 | 8.8 |
| 4987 | Spawned Out | 12 | completed | 4302.7 | 4364.8 | 62.1 |
| 5318 | Grafted Gronyx | 12 | completed | 4365.6 | 4527.6 | 162.0 |
| 4825 | Closing the Circuit | 12 | completed | 4528.8 | 4535.5 | 6.8 |
| 4982 | Following Orders | 12 | accepted | 4537.0 |  |  |
| 6961 | A Meeting of Minds | 12 | completed | 4539.1 | 4541.1 | 2.0 |
| 6995 | Primal Extraction | 12 | accepted | 4542.0 |  |  |
| 6953 | Trespasser | 12 | completed | 4542.8 | 4544.9 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 4545.8 | 4667.0 | 121.3 |
| 6955 | Seeking the Source | 12 | completed | 4668.1 | 4673.3 | 5.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 4674.1 | 4676.6 | 2.4 |
| 6964 | Spilling Lifeblood | 12 | completed | 4677.4 | 4735.8 | 58.4 |
| 6959 | Horizon | 12 | completed | 4737.0 | 4744.2 | 7.2 |
| 6960 | Revealing the Source | 12 | completed | 4745.1 | 4747.7 | 2.6 |
| 6952 | Primal Blades | 12 | completed | 4748.5 | 4873.8 | 125.3 |
| 6978 | Auger Enhancements | 12 | completed | 4874.7 | 4883.5 | 8.8 |
| 6909 | Botched Negotiations | 12 | completed | 4884.4 | 4892.7 | 8.3 |
| 6979 | Godwood Ascension | 12 | completed | 4893.6 | 4917.8 | 24.1 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (1 s last) |  |
| no_heal | 1 |  |  | no healing ability in the action set [38201, 16322, 26543, 26038, 25692, 25530] |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6624 Composing a Toxoid | the objective didn't advance in three tries | {:spell, 34435, [30331, 30332, 30333, 30334, 30600, 30601, 31820, 52935, 30641, 30642, 30643, 61453, 31135, 31136, 31137, 45734, 45740, 45743, 45744, 31421, 31422]}; objective text: "Inject Bonerazer Draken with Bloodbane Toxoid"; progress 4/5 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3915 A Freebot Puzzle | the objective didn't advance in three tries | {:spell, 25306, []}; objective text: "Rebuild Helix"; progress 0/1 after 3 attempts (2 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | activate [33126]; objective text: "Hack $m(creature=33126)"; progress 3/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | location [{51, {3211.072021, -898.179871, -2157.401855}}]; objective text: "Return to Shroud Gloom"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4771  |  | the quest's item 12452 is not in the bags |  |
| objective_stuck | 1 | 4771 Automated Demolition | the objective didn't advance in three tries | {:use_item, 12452, [17581]}; objective text: "Use $m(creature=17573) to destroy $m(creature=17581) "; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 97
- action_set_updates: 8
- activations: 413
- amps_taken: 10
- bags_full: 287
- cast_refused_0x33: 446
- cast_refused_0xD: 452
- cast_refused_0xF: 13
- casts: 2885
- client_packets_received: 242277
- combat_log_entries: 10707
- csi_answered: 37
- deaths: 5
- equipped_upgrades: 3
- fight_notes: 1
- fight_seconds: 2109
- fight_secs_killed: 2049
- fight_secs_timeout: 60
- fights_killed: 344
- fights_timeout: 1
- fights_unfinished: 1
- group_quests_skipped: 10
- heals_cast: 54
- holocrypt_wakes: 5
- junk_deleted: 12
- kills: 344
- loot_granted: 741
- loot_offered: 744
- objective_attempts: 373
- quest_abilities_granted: 25
- quest_abilities_removed: 13
- quest_ability_casts: 62
- quests_completed: 188
- repairs: 2
- rest_heals: 189
- retreats: 2
- server_warnings_by_tag: {'Ability': 97, 'Challenge': 16, 'Terrain': 1}
- spells_started: 15058
- teleports: 81
- time_combat_s: 2286
- time_dialog_s: 122
- time_housekeeping_s: 20
- time_loot_s: 321
- time_overhead_s: 288
- time_pump_s: 4786
- time_recover_s: 842
- time_stuck_s: 348
- time_travel_s: 364
- time_using_s: 675
- training_room_entries: 1
- vacuums: 313
- xp_kill: 28823
- xp_kill_events: 389
- xp_other: 1546
- xp_quest: 70384
- xp_rest_bonus: 0
- zone_changes: 345
