# Day one: warrior (Exile), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `eb46f339` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 14150.9 s (budget 14400 s) |
| Quests | 199 completed of 212 attempted |
| Deaths | 32 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.1 |
| 4 | 676.2 |
| 5 | 1033.1 |
| 6 | 1209.9 |
| 7 | 1856.8 |
| 8 | 2139.2 |
| 9 | 2712.5 |
| 10 | 3582.1 |
| 11 | 4229.5 |
| 12 | 5190.0 |
| 13 | 8891.0 |
| 14 | 13209.2 |
| 15 | 14150.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 7.1 | 285.9 | 278.8 |
| 3667 | The Tower | 3 | completed | 286.4 | 288.4 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 288.9 | 382.5 | 93.5 |
| 8961 | Wreckage Refuge | 3 | completed | 383.4 | 384.0 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 384.8 | 385.4 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 386.3 | 386.8 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 387.7 | 388.2 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 388.8 | 676.2 | 287.4 |
| 3741 | Scattered Supplies | 4 | completed | 676.9 | 685.5 | 8.6 |
| 3886 | Fiery Distraction | 4 | completed | 686.1 | 692.4 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 693.1 | 832.6 | 139.6 |
| 4526 | Spatial Anomaly | 4 | completed | 833.4 | 835.4 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 836.2 | 841.2 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 842.3 | 842.8 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 843.8 | 844.3 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 845.1 | 1088.7 | 243.7 |
| 3963 | More Important Than Revenge | 5 | completed | 1089.3 | 1092.0 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 1093.0 | 1097.4 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 1098.3 | 1098.8 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1099.9 | 1100.8 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 1101.4 | 1185.3 | 83.9 |
| 9153 | A Widow's Closure | 4 | completed | 1186.5 | 1187.1 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1188.3 | 1203.0 | 14.7 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1203.6 | 1204.2 | 0.7 |
| 4541 | Troublesome Tremors | 6 | completed | 1204.9 | 1209.9 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1210.5 |  |  |
| 4544 | Sweep and Clear | 6 | completed | 1587.1 | 1595.0 | 7.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1595.7 | 1601.0 | 5.3 |
| 6680 | Nature's Nightlight | 6 | completed | 1603.6 | 1608.0 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1609.0 | 1614.7 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1615.6 | 1871.4 | 255.8 |
| 6679 | Flower Brigade | 6 | completed | 1619.1 | 1757.4 | 138.3 |
| 6674 | Catch and Release | 6 | completed | 1758.4 | 1778.5 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1779.1 | 1785.9 | 6.7 |
| 6671 | A Fiery Escape | 6 | completed | 1786.5 | 1794.3 | 7.9 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1794.9 | 1857.8 | 62.9 |
| 6672 | Greenbough Guardian | 6 | completed | 1858.4 | 1863.9 | 5.4 |
| 6673 | Firefighting | 6 | completed | 1864.5 | 1870.2 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 1872.6 | 1880.1 | 7.5 |
| 10071 | Support Training: Tanking | 6 | completed | 1881.3 | 1901.8 | 20.5 |
| 6677 | Restoring the Balance | 6 | completed | 1902.4 | 1931.1 | 28.7 |
| 6678 | Dear to My Heart | 6 | completed | 1932.1 | 1933.9 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1935.1 | 1939.8 | 4.7 |
| 8953 | The Algoroc Accord | 6 | completed | 1940.5 | 1941.1 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1941.7 | 1966.6 | 24.9 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1967.2 | 1980.4 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 1981.3 | 1982.2 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1982.8 | 1987.6 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1988.8 | 1990.0 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1990.7 | 1991.7 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1992.3 | 1997.4 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1998.0 | 2020.6 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2021.2 | 2072.3 | 51.1 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2073.1 | 2080.1 | 7.0 |
| 4536 | Yeti Extermination | 7 | completed | 2080.7 | 2139.2 | 58.5 |
| 4946 | Dragged Off.... | 7 | completed | 2139.8 | 2146.0 | 6.2 |
| 3792 | Trapped | 7 | completed | 2147.2 | 2195.0 | 47.8 |
| 4951 | Weapons of War | 7 | completed | 2196.2 | 3052.0 | 855.8 |
| 6619 | The Watcher's Way | 7 | completed | 2197.4 | 2201.0 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2201.6 | 2214.1 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2214.7 | 2318.6 | 104.0 |
| 6621 | Tools of the Trade | 7 | completed | 2319.2 | 2326.2 | 7.0 |
| 6625 | Flush the Ambush | 7 | completed | 2327.1 | 2366.1 | 39.0 |
| 6624 | Composing a Toxoid | 7 | completed | 2366.7 | 2516.2 | 149.5 |
| 6623 | Stitched Together | 7 | completed | 2517.6 | 2528.9 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 2530.7 | 2553.3 | 22.7 |
| 6629 | Watcher's Warning | 7 | completed | 2553.9 | 2664.0 | 110.0 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2664.9 | 2665.5 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2666.7 | 2690.0 | 23.3 |
| 6797 | Tampered Signals | 8 | completed | 2690.6 | 2695.1 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2695.7 | 2712.5 | 16.8 |
| 6659 | A Visit to the Doctor | 8 | completed | 2713.6 | 2714.8 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2715.4 | 2726.5 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2727.1 | 2737.1 | 10.1 |
| 6662 | Grave Robbery | 8 | completed | 2737.8 | 2747.1 | 9.4 |
| 6663 | Relic Calling | 8 | completed | 2747.7 | 2769.1 | 21.4 |
| 6668 | Science Lesson | 8 | completed | 2769.7 | 2775.4 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 2776.0 | 2799.2 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2800.0 | 2802.9 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2803.5 |  |  |
| 6665 | Vegging Out | 8 | completed | 2889.0 | 2922.7 | 33.7 |
| 4971 | Marooned | 8 | completed | 2923.9 | 2925.7 | 1.8 |
| 3786 | Technical Difficulties | 8 | completed | 2942.5 | 2949.0 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 2949.6 | 2973.9 | 24.2 |
| 3785 | Unwelcome Guests | 8 | completed | 2974.5 | 3051.4 | 76.9 |
| 3765 | He's the Brains | 8 | completed | 3052.6 | 3150.6 | 98.0 |
| 3766 | They're Back! | 8 | accepted | 3151.2 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 3152.2 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3153.1 | 3305.6 | 152.5 |
| 3782 | Dead Silence | 8 | completed | 3306.6 | 3308.6 | 2.0 |
| 3771 | Disturbing Data | 8 | completed | 3309.6 | 3316.0 | 6.3 |
| 4714 | Miner Savior | 9 | completed | 3317.0 | 3453.5 | 136.4 |
| 5024 | Rotten Roan | 9 | completed | 3454.2 | 3459.2 | 5.0 |
| 3912 | Roan Killers | 9 | completed | 3459.8 | 3684.2 | 224.3 |
| 4764 | A Noble Deed | 9 | completed | 3684.8 | 3686.7 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3687.3 | 3687.9 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3688.5 | 3689.3 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3689.9 | 3693.7 | 3.8 |
| 4789 | The Next Steps | 9 | completed | 3694.4 | 3695.4 | 1.1 |
| 4786 | An Explosive Disruption | 9 | completed | 3696.1 | 3701.2 | 5.2 |
| 4705 | Vigilante Justice | 9 | completed | 3701.9 | 3751.0 | 49.1 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3751.8 | 3752.4 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3753.0 | 3890.3 | 137.2 |
| 5021 | Fire and Forget | 9 | completed | 3891.0 | 3895.5 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 3896.7 | 3901.6 | 4.8 |
| 7022 | Herbal Remedy | 9 | completed | 3902.8 | 3960.0 | 57.1 |
| 7357 | Trials of a Matria | 9 | completed | 3960.6 | 3961.9 | 1.4 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3962.6 | 3975.8 | 13.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3976.4 | 4002.0 | 25.6 |
| 7025 | Sylvan Test of Heart | 9 | completed | 4002.6 | 4076.5 | 73.9 |
| 8759 | Crowning Ceremony | 9 | completed | 4077.1 | 4079.0 | 1.8 |
| 6998 | Gargantuan Tale | 9 | completed | 4080.2 | 4083.3 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 4083.9 | 4230.7 | 146.7 |
| 7000 | Rowsdower at Stake | 9 | completed | 4231.3 | 4237.4 | 6.1 |
| 7002 | Breaking Free | 9 | completed | 4238.0 | 4248.1 | 10.1 |
| 7055 | Wayfarer's Passage | 9 | completed | 4249.1 | 4251.4 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 4252.4 | 4261.2 | 8.8 |
| 7004 | Biting Back | 9 | completed | 4261.9 | 4382.4 | 120.6 |
| 7005 | Risky Riches | 9 | completed | 4383.4 | 4395.1 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 4396.3 | 4398.3 | 2.0 |
| 7590 | Meet the Explorers Union | 10 | completed | 4399.0 | 4399.6 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 4400.2 | 4413.3 | 13.1 |
| 6969 | Making Contact | 10 | completed | 4413.9 | 4424.0 | 10.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4424.6 | 4515.5 | 90.9 |
| 6970 | Follow the Data | 10 | completed | 4516.1 | 4528.7 | 12.6 |
| 6971 | A Taste of Augmentation | 10 | completed | 4529.3 | 4538.0 | 8.6 |
| 6972 | Caretaker Showdown | 10 | completed | 4538.6 | 4546.4 | 7.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4547.1 | 4547.7 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 4548.9 | 4779.5 | 230.6 |
| 8813 | In Memory | 10 | completed | 4780.9 | 4786.6 | 5.7 |
| 5034 | The Lurking Terror | 10 | completed | 4787.8 | 4838.2 | 50.4 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4838.8 | 4841.8 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 4842.5 | 5190.0 | 347.5 |
| 4023 | Gallow's Departed | 9 | completed | 5209.8 | 5249.6 | 39.9 |
| 4723 | Thieving Skeech | 10 | completed | 5269.5 | 5323.3 | 53.8 |
| 3915 | A Freebot Puzzle | 10 | completed | 5324.4 | 5398.5 | 74.1 |
| 3927 | The War On Slush | 10 | completed | 5399.8 | 5409.0 | 9.2 |
| 3925 | Slushed Away | 10 | completed | 5409.8 | 6222.7 | 812.9 |
| 8857 | Crushing the Crowes | 10 | completed | 6242.5 | 6262.3 | 19.7 |
| 4711 | Prohibition | 10 | completed | 6282.4 | 6326.7 | 44.3 |
| 4718 | Rummage for Clues | 10 | accepted | 6347.0 |  |  |
| 6973 | Careful Pickings | 10 | completed | 6422.7 | 6430.2 | 7.4 |
| 8825 | Popping Spiders | 11 | completed | 6431.3 | 6438.1 | 6.8 |
| 8816 | Unwinding Webs | 11 | completed | 6438.8 | 6444.6 | 5.8 |
| 8842 | Invading Arachnids | 11 | completed | 6445.5 | 7100.0 | 654.5 |
| 8853 | Silk Prison | 11 | completed | 7100.8 | 7109.3 | 8.5 |
| 7051 | Covert Communications | 11 | completed | 7110.4 | 7111.1 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 7112.0 | 7117.8 | 5.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 7118.6 | 7120.9 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 7122.6 | 7748.7 | 626.1 |
| 6984 | Divert Attention | 11 | completed | 7768.5 | 7842.1 | 73.6 |
| 6985 | Going Out with a Blast | 11 | completed | 7842.9 | 7850.3 | 7.4 |
| 6986 | Shoot for the Stars | 11 | completed | 7851.1 | 7854.3 | 3.1 |
| 6987 | Invasive Intelligence | 11 | accepted | 7855.1 |  |  |
| 6990 | Research and Development | 11 | completed | 7870.4 | 8323.6 | 453.2 |
| 6989 | Listen Like Shadows | 11 | completed | 8343.7 | 8389.7 | 46.0 |
| 7617 | Rockridge Rascals | 11 | completed | 8410.1 | 8541.1 | 131.0 |
| 7618 | Small But Effective | 11 | completed | 8560.9 | 8602.5 | 41.6 |
| 7627 | Cat Burglary | 11 | completed | 8622.3 | 8667.8 | 45.5 |
| 5408 | A Grim Inquisition | 11 | completed | 8688.0 | 9222.3 | 534.3 |
| 4737 | Freedom at Any Cost | 11 | completed | 9242.2 | 9286.3 | 44.1 |
| 4741 | Breakout | 11 | completed | 9287.1 | 9339.6 | 52.5 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 9340.5 | 9880.4 | 539.9 |
| 4743 | Fiery Vengeance | 11 | accepted | 9900.4 |  |  |
| 4294 | A Call to Arm | 11 | completed | 9959.1 | 9962.3 | 3.2 |
| 3939 | Alpha Strike | 11 | completed | 9963.2 | 9991.9 | 28.7 |
| 3930 | The Final Showdown | 11 | completed | 9992.7 | 10111.9 | 119.2 |
| 5425 | Gallow's Savior | 11 | completed | 10112.8 | 10113.9 | 1.1 |
| 3918 | Too Many Girrok! | 11 | completed | 10114.9 | 10502.1 | 387.2 |
| 4771 | Automated Demolition | 11 | accepted | 10503.1 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 10505.1 | 10837.6 | 332.6 |
| 4830 | Dangerous Science | 12 | completed | 10857.5 | 10877.6 | 20.1 |
| 4978 | Coming in Hot! | 12 | achieved | 10897.5 |  |  |
| 4983 | Stone Compatriot Rescue | 12 | completed | 10962.9 | 10968.1 | 5.2 |
| 4826 | Power Struggle  | 12 | completed | 10969.2 | 10970.4 | 1.2 |
| 4984 | Death from Above | 12 | completed | 10971.4 | 10986.5 | 15.1 |
| 4982 | Following Orders | 12 | accepted | 10988.1 |  |  |
| 6961 | A Meeting of Minds | 12 | completed | 10990.3 | 10992.4 | 2.1 |
| 6995 | Primal Extraction | 12 | accepted | 10993.2 |  |  |
| 6953 | Trespasser | 12 | completed | 10994.1 | 10996.2 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 10997.0 | 12187.4 | 1190.4 |
| 6955 | Seeking the Source | 12 | completed | 12207.5 | 12250.7 | 43.3 |
| 6956 | The Lifeblood Pool | 12 | completed | 12251.5 | 12254.0 | 2.4 |
| 6964 | Spilling Lifeblood | 12 | completed | 12254.8 | 12740.5 | 485.7 |
| 6959 | Horizon | 12 | completed | 12760.7 | 12882.0 | 121.3 |
| 6960 | Revealing the Source | 12 | completed | 12901.9 | 12942.5 | 40.6 |
| 6952 | Primal Blades | 12 | completed | 12962.4 | 13342.0 | 379.7 |
| 6978 | Auger Enhancements | 12 | completed | 13343.0 | 13351.7 | 8.7 |
| 6909 | Botched Negotiations | 12 | completed | 13352.6 | 13360.8 | 8.2 |
| 6979 | Godwood Ascension | 12 | completed | 13361.6 | 13394.2 | 32.6 |
| 6966 | Sapwork | 12 | completed | 13395.1 | 13402.6 | 7.6 |
| 6954 | Alchemy Hunt | 12 | completed | 13403.5 | 13558.3 | 154.8 |
| 7028 | Surf's Way Up | 12 | completed | 13559.1 | 13565.4 | 6.3 |
| 7027 | Data Mining | 12 | accepted | 13566.2 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 13574.8 | 13581.9 | 7.1 |
| 6963 | Indigenous Mapping | 12 | completed | 13582.8 | 13587.7 | 5.0 |
| 9073 | Protective Weaves | 12 | completed | 13588.9 | 13595.1 | 6.1 |
| 6897 | Decontamination | 13 | completed | 13596.4 | 13623.5 | 27.1 |
| 6898 | On Chernobog's Trail | 13 | completed | 13624.3 | 13628.3 | 4.0 |
| 6899 | Ring of Fire | 13 | completed | 13629.1 | 13647.4 | 18.3 |
| 6900 | Ravenous Dusk | 13 | completed | 13648.3 | 13650.0 | 1.8 |
| 6901 | The Reaper's Harvest | 13 | completed | 13650.9 | 13657.4 | 6.5 |
| 8750 | To the City of Thayd | 13 | completed | 13658.2 | 13661.2 | 2.9 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 13662.4 | 13665.4 | 3.0 |
| 7118 | Helping Hamhorn | 13 | accepted | 13666.9 |  |  |
| 7064 | Desperate Times | 13 | completed | 13671.9 | 13691.9 | 19.9 |
| 6902 | Ravenous Reaping | 13 | completed | 13692.8 | 14011.0 | 318.2 |
| 6905 | Vital Recovery | 13 | completed | 14012.0 | 14024.0 | 12.0 |
| 6903 | Sparks | 13 | completed | 14025.1 | 14109.1 | 84.0 |
| 6904 | Tinder | 13 | completed | 14110.0 | 14141.1 | 31.1 |
| 8991 | Expedition: The Steady Traveler | 13 | completed | 14142.2 | 14144.9 | 2.7 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 14145.8 | 14150.4 | 4.6 |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (1 s last) |  |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4718 Rummage for Clues | the objective didn't advance in three tries | {:mixed, [17269], []}; objective text: "Search for $(vitem=415) in $m(creature=17269)"; progress 1/4 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | activate [33126]; objective text: "Hack $m(creature=33126)"; progress 3/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | location [{51, {3211.072021, -898.179871, -2157.401855}}]; objective text: "Return to Shroud Gloom"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4771  |  | the quest's item 12452 is not in the bags |  |
| objective_stuck | 1 | 4771 Automated Demolition | the objective didn't advance in three tries | {:use_item, 12452, [17581]}; objective text: "Use $m(creature=17573) to destroy $m(creature=17581) "; progress 0/3 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 4978 Coming in Hot! | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7027 Data Mining | the objective didn't advance in three tries | location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Hit Colors at the right time"; progress 16/30 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7118 Helping Hamhorn | the objective didn't advance in three tries | {:zone, 1805}; objective text: "Head to District Falls"; progress 0/1 after 3 attempts (1 s last) |  |

## Counters

- action_set_dead_retry: 13
- action_set_in_combat: 312
- action_set_updates: 6
- activations: 447
- amps_taken: 8
- bags_full: 296
- cast_refused_0x33: 99
- cast_refused_0xD: 44
- cast_refused_0xF: 243
- casts: 7753
- client_packets_received: 293090
- combat_log_entries: 10675
- creatures_avoided: 2
- csi_answered: 37
- deaths: 32
- equipped_upgrades: 6
- fight_notes: 26
- fight_seconds: 4368
- fight_secs_died: 114
- fight_secs_futile: 126
- fight_secs_goal: 12
- fight_secs_killed: 4056
- fight_secs_timeout: 60
- fights_died: 19
- fights_futile: 6
- fights_goal: 2
- fights_killed: 340
- fights_timeout: 1
- fights_unfinished: 28
- group_quests_skipped: 10
- holocrypt_wakes: 23
- junk_deleted: 20
- kills: 340
- loot_granted: 661
- loot_offered: 679
- objective_attempts: 421
- quest_abilities_granted: 41
- quest_abilities_removed: 17
- quest_ability_casts: 68
- quests_completed: 199
- repairs: 6
- repairs_refused: 1
- retreats: 17
- server_warnings_by_tag: {'Ability': 325, 'Challenge': 21, 'Repair': 1, 'Terrain': 1}
- spells_started: 17498
- teleports: 130
- time_combat_s: 4556
- time_dialog_s: 160
- time_housekeeping_s: 60
- time_loot_s: 312
- time_overhead_s: 363
- time_pump_s: 13880
- time_recover_s: 7368
- time_stuck_s: 585
- time_travel_s: 534
- time_using_s: 797
- training_room_entries: 1
- vacuums: 306
- xp_kill: 25990
- xp_kill_events: 372
- xp_other: 4133
- xp_quest: 71143
- xp_rest_bonus: 0
- zone_changes: 405
