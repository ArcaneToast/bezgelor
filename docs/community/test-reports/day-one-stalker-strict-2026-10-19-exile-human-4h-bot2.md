# Day one: stalker (Exile), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `eb46f339` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 13613.8 s (budget 14400 s) |
| Quests | 190 completed of 202 attempted |
| Deaths | 39 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.6 |
| 4 | 356.0 |
| 5 | 637.2 |
| 6 | 757.0 |
| 7 | 1441.4 |
| 8 | 1757.3 |
| 9 | 2790.0 |
| 10 | 3384.5 |
| 11 | 3854.7 |
| 12 | 4896.4 |
| 13 | 7691.7 |
| 14 | 11028.6 |
| 15 | 13613.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 9.1 | 141.6 | 132.5 |
| 3667 | The Tower | 3 | completed | 142.3 | 144.2 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 144.8 | 200.7 | 55.9 |
| 8961 | Wreckage Refuge | 3 | completed | 201.5 | 202.0 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 202.9 | 203.4 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 204.3 | 204.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 205.7 | 206.3 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 206.9 | 356.0 | 149.2 |
| 3741 | Scattered Supplies | 4 | completed | 356.7 | 365.4 | 8.7 |
| 3886 | Fiery Distraction | 4 | completed | 366.0 | 372.3 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 372.8 | 470.9 | 98.1 |
| 4526 | Spatial Anomaly | 4 | completed | 471.6 | 473.6 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 474.4 | 479.4 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 480.3 | 480.9 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 481.9 | 482.4 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 483.1 | 653.0 | 169.9 |
| 3963 | More Important Than Revenge | 5 | completed | 653.6 | 656.4 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 657.1 | 661.6 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 662.4 | 663.0 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 664.0 | 665.0 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 665.5 | 731.0 | 65.5 |
| 9153 | A Widow's Closure | 4 | completed | 732.2 | 732.8 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 734.0 | 750.1 | 16.1 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 750.7 | 751.3 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 751.9 | 757.0 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 757.6 |  |  |
| 4544 | Sweep and Clear | 6 | completed | 1166.6 | 1174.5 | 7.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1175.1 | 1180.5 | 5.4 |
| 6680 | Nature's Nightlight | 6 | completed | 1183.2 | 1187.6 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1188.6 | 1194.3 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1195.2 | 1455.2 | 260.0 |
| 6679 | Flower Brigade | 6 | completed | 1198.7 | 1346.2 | 147.4 |
| 6674 | Catch and Release | 6 | completed | 1347.2 | 1367.3 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1367.9 | 1374.6 | 6.7 |
| 6671 | A Fiery Escape | 6 | completed | 1375.2 | 1383.1 | 7.9 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1383.7 | 1441.4 | 57.6 |
| 6672 | Greenbough Guardian | 6 | completed | 1442.1 | 1447.6 | 5.5 |
| 6673 | Firefighting | 6 | completed | 1448.2 | 1454.0 | 5.9 |
| 6805 | Journey to Woodhaven | 6 | completed | 1456.4 | 1463.9 | 7.5 |
| 10071 | Support Training: Tanking | 6 | completed | 1465.1 | 1484.6 | 19.5 |
| 6677 | Restoring the Balance | 6 | completed | 1485.2 | 1513.8 | 28.7 |
| 6678 | Dear to My Heart | 6 | completed | 1514.8 | 1516.6 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1517.8 | 1522.5 | 4.7 |
| 8953 | The Algoroc Accord | 6 | completed | 1523.2 | 1523.8 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1524.4 | 1549.1 | 24.8 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1549.7 | 1563.0 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 1563.8 | 1564.7 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1565.3 | 1570.1 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1571.3 | 1572.5 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1573.2 | 1574.2 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1574.8 | 1579.9 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1580.5 | 1603.1 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1603.7 | 1675.5 | 71.8 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1676.3 | 1683.3 | 7.0 |
| 4536 | Yeti Extermination | 7 | completed | 1683.9 | 1750.5 | 66.6 |
| 4946 | Dragged Off.... | 7 | completed | 1751.1 | 1757.3 | 6.1 |
| 3792 | Trapped | 7 | completed | 1758.5 | 1809.3 | 50.9 |
| 4951 | Weapons of War | 7 | completed | 1810.5 | 3039.2 | 1228.7 |
| 6619 | The Watcher's Way | 7 | completed | 1811.8 | 1815.4 | 3.7 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1816.0 | 1828.5 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 1829.1 | 1979.5 | 150.4 |
| 6621 | Tools of the Trade | 7 | completed | 1999.2 | 2025.2 | 26.0 |
| 6625 | Flush the Ambush | 7 | accepted | 2045.1 |  |  |
| 6623 | Stitched Together | 7 | completed | 2164.7 | 2195.1 | 30.4 |
| 6624 | Composing a Toxoid | 7 | accepted | 2195.7 |  |  |
| 6628 | A Heralded Horn | 7 | completed | 2513.5 | 2534.9 | 21.4 |
| 6629 | Watcher's Warning | 7 | completed | 2535.5 | 2642.9 | 107.4 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2643.9 | 2644.4 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2645.6 | 2688.0 | 42.4 |
| 6797 | Tampered Signals | 8 | completed | 2688.6 | 2693.1 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2693.7 | 2739.9 | 46.2 |
| 6659 | A Visit to the Doctor | 8 | completed | 2740.9 | 2742.1 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2742.7 | 2753.8 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2754.4 | 2764.4 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2765.0 | 2774.3 | 9.3 |
| 6663 | Relic Calling | 8 | completed | 2774.9 | 2791.2 | 16.3 |
| 6668 | Science Lesson | 8 | completed | 2791.8 | 2797.3 | 5.5 |
| 6666 | Bad Vibes | 8 | completed | 2797.9 | 2821.0 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2821.9 | 2824.7 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2825.3 |  |  |
| 6665 | Vegging Out | 8 | completed | 2902.0 | 2927.6 | 25.6 |
| 4971 | Marooned | 8 | completed | 2928.8 | 2930.6 | 1.8 |
| 3786 | Technical Difficulties | 8 | completed | 2947.5 | 2954.0 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 2954.7 | 2969.2 | 14.5 |
| 3785 | Unwelcome Guests | 8 | completed | 2969.8 | 3038.6 | 68.8 |
| 3765 | He's the Brains | 8 | completed | 3039.8 | 3080.3 | 40.5 |
| 3766 | They're Back! | 8 | accepted | 3080.9 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 3081.9 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3082.7 | 3176.7 | 94.0 |
| 3782 | Dead Silence | 8 | completed | 3177.7 | 3179.7 | 1.9 |
| 3771 | Disturbing Data | 8 | completed | 3180.7 | 3187.0 | 6.3 |
| 4714 | Miner Savior | 9 | completed | 3188.0 | 3248.8 | 60.8 |
| 5024 | Rotten Roan | 9 | completed | 3249.5 | 3254.5 | 5.0 |
| 3912 | Roan Killers | 9 | completed | 3255.1 | 3384.5 | 129.4 |
| 4764 | A Noble Deed | 9 | completed | 3385.3 | 3387.5 | 2.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 3388.2 | 3389.0 | 0.7 |
| 5234 | Alerting the Judge | 9 | completed | 3389.6 | 3390.4 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3391.0 | 3394.8 | 3.8 |
| 4789 | The Next Steps | 9 | completed | 3395.4 | 3396.4 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3397.0 | 3402.2 | 5.2 |
| 4705 | Vigilante Justice | 9 | completed | 3402.8 | 3464.3 | 61.6 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3484.1 | 3503.7 | 19.6 |
| 4713 | Medical Mishap | 9 | completed | 3504.3 | 3589.0 | 84.7 |
| 5021 | Fire and Forget | 9 | completed | 3589.7 | 3594.2 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 3595.4 | 3600.3 | 4.8 |
| 7022 | Herbal Remedy | 9 | completed | 3601.5 | 3658.6 | 57.1 |
| 7357 | Trials of a Matria | 9 | completed | 3659.2 | 3660.5 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3661.2 | 3674.4 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3675.0 | 3689.0 | 14.0 |
| 7025 | Sylvan Test of Heart | 9 | completed | 3689.6 | 3759.5 | 69.9 |
| 8759 | Crowning Ceremony | 9 | completed | 3760.1 | 3761.8 | 1.7 |
| 6998 | Gargantuan Tale | 9 | completed | 3763.1 | 3766.3 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 3766.9 | 3848.1 | 81.2 |
| 7000 | Rowsdower at Stake | 9 | completed | 3848.7 | 3854.7 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 3855.5 | 3865.6 | 10.1 |
| 7055 | Wayfarer's Passage | 9 | completed | 3866.6 | 3868.9 | 2.3 |
| 7003 | Swapping Troubles | 9 | completed | 3870.0 | 3878.8 | 8.8 |
| 7004 | Biting Back | 9 | completed | 3879.4 | 3960.0 | 80.6 |
| 7005 | Risky Riches | 9 | completed | 3960.9 | 3972.6 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 3973.9 | 3975.9 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 3976.6 | 3977.2 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 3977.9 | 3991.0 | 13.1 |
| 6969 | Making Contact | 10 | completed | 3991.6 | 4001.7 | 10.1 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4002.3 | 4066.4 | 64.0 |
| 6970 | Follow the Data | 10 | completed | 4067.0 | 4079.6 | 12.6 |
| 6971 | A Taste of Augmentation | 10 | completed | 4080.3 | 4088.8 | 8.6 |
| 6972 | Caretaker Showdown | 10 | completed | 4089.5 | 4097.3 | 7.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4098.0 | 4098.6 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 4099.8 | 4227.6 | 127.7 |
| 8813 | In Memory | 10 | completed | 4228.8 | 4234.4 | 5.6 |
| 5034 | The Lurking Terror | 10 | completed | 4235.7 | 4254.6 | 19.0 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4255.3 | 4258.3 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 4259.0 | 4634.4 | 375.5 |
| 4023 | Gallow's Departed | 9 | completed | 4654.1 | 4693.6 | 39.5 |
| 4723 | Thieving Skeech | 10 | completed | 4713.3 | 4779.5 | 66.2 |
| 3915 | A Freebot Puzzle | 10 | completed | 4799.5 | 4896.4 | 96.8 |
| 3927 | The War On Slush | 10 | completed | 4897.5 | 4906.7 | 9.2 |
| 3925 | Slushed Away | 10 | completed | 4907.5 | 5530.7 | 623.2 |
| 8857 | Crushing the Crowes | 10 | completed | 5531.5 | 5532.3 | 0.7 |
| 4711 | Prohibition | 10 | completed | 5533.3 | 5539.5 | 6.2 |
| 4718 | Rummage for Clues | 10 | completed | 5540.6 | 5569.5 | 28.9 |
| 6973 | Careful Pickings | 10 | completed | 5590.0 | 5635.6 | 45.7 |
| 8825 | Popping Spiders | 11 | completed | 5636.8 | 5662.6 | 25.8 |
| 8816 | Unwinding Webs | 11 | completed | 5682.5 | 5745.4 | 63.0 |
| 8842 | Invading Arachnids | 11 | completed | 5765.5 | 6280.5 | 515.0 |
| 8853 | Silk Prison | 11 | completed | 6281.3 | 6289.7 | 8.4 |
| 7051 | Covert Communications | 11 | completed | 6290.7 | 6291.4 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 6292.2 | 6297.9 | 5.7 |
| 6982 | Reprogramming Interrogation | 11 | completed | 6298.7 | 6301.0 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 6302.6 | 6834.6 | 532.0 |
| 6984 | Divert Attention | 11 | completed | 6835.4 | 6896.3 | 60.9 |
| 6985 | Going Out with a Blast | 11 | completed | 6897.1 | 6904.5 | 7.4 |
| 6986 | Shoot for the Stars | 11 | completed | 6905.4 | 6908.5 | 3.1 |
| 6987 | Invasive Intelligence | 11 | accepted | 6909.3 |  |  |
| 6990 | Research and Development | 11 | completed | 6924.5 | 7183.8 | 259.3 |
| 6989 | Listen Like Shadows | 11 | completed | 7203.9 | 7250.0 | 46.1 |
| 7617 | Rockridge Rascals | 11 | completed | 7270.5 | 7346.7 | 76.2 |
| 7618 | Small But Effective | 11 | completed | 7347.6 | 7351.1 | 3.5 |
| 7627 | Cat Burglary | 11 | completed | 7351.9 | 7359.4 | 7.5 |
| 5408 | A Grim Inquisition | 11 | completed | 7360.6 | 7711.8 | 351.2 |
| 4737 | Freedom at Any Cost | 11 | completed | 7731.6 | 7777.6 | 46.0 |
| 4741 | Breakout | 11 | completed | 7778.5 | 7810.0 | 31.6 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 7830.0 | 8351.0 | 521.0 |
| 4743 | Fiery Vengeance | 11 | accepted | 8371.0 |  |  |
| 4294 | A Call to Arm | 11 | completed | 8427.8 | 8431.1 | 3.3 |
| 3939 | Alpha Strike | 11 | completed | 8432.0 | 8455.2 | 23.3 |
| 3930 | The Final Showdown | 11 | completed | 8456.1 | 8496.4 | 40.3 |
| 5425 | Gallow's Savior | 11 | completed | 8516.2 | 8536.4 | 20.1 |
| 3918 | Too Many Girrok! | 11 | completed | 8556.5 | 8977.3 | 420.8 |
| 4771 | Automated Demolition | 11 | accepted | 8997.3 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 9086.5 | 9277.1 | 190.6 |
| 4830 | Dangerous Science | 12 | completed | 9297.0 | 9317.1 | 20.1 |
| 4978 | Coming in Hot! | 12 | completed | 9336.9 | 9378.8 | 41.9 |
| 4856 | The Best Offense | 12 | completed | 9379.7 | 9868.0 | 488.4 |
| 4842 | Power Surge | 12 | completed | 9888.0 | 9931.9 | 43.9 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 9932.7 | 9937.8 | 5.1 |
| 5465 | Shields Up | 12 | completed | 9938.6 | 9968.6 | 30.0 |
| 4989 | Clear a Path to Belle | 12 | completed | 9988.4 | 10331.3 | 342.9 |
| 5469 | Scientific Sampling | 12 | completed | 10351.1 | 11028.6 | 677.5 |
| 4826 | Power Struggle  | 12 | completed | 11029.5 | 11030.6 | 1.1 |
| 4984 | Death from Above | 12 | completed | 11031.5 | 11046.7 | 15.2 |
| 7635 | Augmentation Case Study | 12 | completed | 11047.8 | 11056.6 | 8.7 |
| 4987 | Spawned Out | 12 | completed | 11057.4 | 11332.3 | 274.9 |
| 5318 | Grafted Gronyx | 12 | completed | 11333.1 | 12112.8 | 779.7 |
| 4825 | Closing the Circuit | 12 | completed | 12133.0 | 12177.9 | 44.8 |
| 4982 | Following Orders | 12 | accepted | 12234.5 |  |  |
| 6961 | A Meeting of Minds | 12 | completed | 12236.4 | 12238.4 | 2.0 |
| 6995 | Primal Extraction | 12 | accepted | 12239.3 |  |  |
| 6953 | Trespasser | 12 | completed | 12240.1 | 12242.1 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 12243.0 | 12723.2 | 480.3 |
| 6955 | Seeking the Source | 12 | completed | 12724.4 | 12767.6 | 43.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 12787.4 | 12827.9 | 40.4 |
| 6964 | Spilling Lifeblood | 12 | accepted | 12847.7 |  |  |
| 6959 | Horizon | 12 | completed | 13277.1 | 13284.2 | 7.1 |
| 6960 | Revealing the Source | 12 | completed | 13285.0 | 13287.6 | 2.6 |
| 6952 | Primal Blades | 12 | completed | 13288.5 | 13435.7 | 147.2 |
| 6978 | Auger Enhancements | 12 | completed | 13436.5 | 13445.2 | 8.7 |
| 6909 | Botched Negotiations | 12 | completed | 13446.0 | 13454.2 | 8.2 |
| 6979 | Godwood Ascension | 12 | completed | 13455.0 | 13476.9 | 21.8 |
| 6966 | Sapwork | 12 | completed | 13477.7 | 13485.2 | 7.5 |
| 6954 | Alchemy Hunt | 12 | completed | 13486.1 | 13606.2 | 120.2 |
| 7028 | Surf's Way Up | 12 | completed | 13607.1 | 13613.4 | 6.3 |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (42 s last) |  |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 3/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6624 Composing a Toxoid | the objective didn't advance in three tries | {:spell, 34435, [30331, 30332, 30333, 30334, 30600, 30601, 31820, 52935, 30641, 30642, 30643, 61453, 31135, 31136, 31137, 45734, 45740, 45743, 45744, 31421, 31422]}; objective text: "Inject Bonerazer Draken with Bloodbane Toxoid"; progress 4/5 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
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
| teleport_failed | 2 |  | a GM teleport was refused | no ServerChangeWorld or ServerLoadingScreen for world 51 {2396.261, -920.5208, -2524.205}; server said [""] |  |
| objective_stuck | 1 | 6964 Spilling Lifeblood | the objective didn't advance in three tries | kill [32756]; objective text: "Kill Lifeglade Gliders in Lifeglade Hills"; progress 200/1000 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 12
- action_set_in_combat: 267
- action_set_updates: 6
- activations: 419
- amps_taken: 8
- bags_full: 318
- cast_refused_0x35: 365
- cast_refused_0xB6: 234
- cast_refused_0xD: 64
- cast_refused_0xF: 11
- casts: 5341
- client_packets_received: 288529
- combat_log_entries: 13379
- creatures_avoided: 3
- csi_answered: 37
- deaths: 39
- equipped_upgrades: 5
- fight_notes: 25
- fight_seconds: 3197
- fight_secs_died: 104
- fight_secs_futile: 40
- fight_secs_goal: 11
- fight_secs_killed: 3042
- fights_died: 21
- fights_futile: 4
- fights_goal: 2
- fights_killed: 358
- fights_unfinished: 27
- group_quests_skipped: 10
- holocrypt_wakes: 25
- junk_deleted: 15
- kills: 358
- loot_granted: 675
- loot_offered: 680
- objective_attempts: 408
- quest_abilities_granted: 86
- quest_abilities_removed: 13
- quest_ability_casts: 64
- quests_completed: 190
- repairs: 8
- repairs_refused: 2
- retreats: 20
- server_warnings_by_tag: {'Ability': 279, 'Challenge': 20, 'Repair': 2, 'Terrain': 1}
- spells_started: 13794
- teleports: 105
- time_combat_s: 3385
- time_dialog_s: 138
- time_housekeeping_s: 52
- time_loot_s: 322
- time_overhead_s: 313
- time_pump_s: 13357
- time_recover_s: 8146
- time_stuck_s: 633
- time_travel_s: 571
- time_using_s: 686
- training_room_entries: 1
- vacuums: 317
- xp_kill: 26155
- xp_kill_events: 371
- xp_other: 2063
- xp_quest: 72012
- xp_rest_bonus: 0
- zone_changes: 392
