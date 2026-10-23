# Day one: stalker (Exile), strict mode, 2026-10-23

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `33a035f8` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 13426.3 s (budget 14400 s) |
| Quests | 195 completed of 203 attempted |
| Deaths | 22 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.5 |
| 4 | 363.9 |
| 5 | 688.4 |
| 6 | 1275.2 |
| 7 | 1653.0 |
| 8 | 2128.6 |
| 9 | 2802.9 |
| 10 | 3390.6 |
| 11 | 3753.0 |
| 12 | 4399.2 |
| 13 | 7595.1 |
| 14 | 11082.4 |
| 15 | 13425.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.4 | 121.4 | 113.0 |
| 3667 | The Tower | 3 | completed | 122.1 | 124.1 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 124.6 | 180.6 | 56.0 |
| 8961 | Wreckage Refuge | 3 | completed | 181.4 | 182.0 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 182.8 | 183.4 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 184.3 | 184.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 185.8 | 186.3 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 186.9 | 363.9 | 177.0 |
| 3741 | Scattered Supplies | 4 | completed | 364.6 | 385.2 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 385.9 | 400.2 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 400.8 | 481.9 | 81.2 |
| 4526 | Spatial Anomaly | 4 | completed | 482.8 | 549.2 | 66.4 |
| 3673 | Contact with Thayd | 4 | completed | 550.0 | 559.5 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 560.5 | 561.1 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 562.1 | 562.6 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 563.2 | 563.8 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 564.5 | 722.2 | 157.8 |
| 3963 | More Important Than Revenge | 5 | completed | 722.8 | 1034.8 | 312.0 |
| 8962 | A Banner Day | 5 | completed | 725.4 | 726.0 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 726.6 | 735.6 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 736.6 | 737.6 | 1.1 |
| 3780 | Deadstar Annihilation | 6 | completed | 1036.4 | 1121.3 | 84.9 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1121.9 | 1224.6 | 102.7 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1245.1 | 1262.7 | 17.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1263.3 | 1275.2 | 11.9 |
| 3777 | By Leaps and Bounds | 6 | completed | 1275.7 | 1279.8 | 4.1 |
| 4544 | Sweep and Clear | 6 | completed | 1280.5 | 1300.5 | 19.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1301.1 | 1306.4 | 5.3 |
| 10037 | Support Training: Tanking | 6 | accepted | 1307.3 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 1346.4 | 1350.8 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1351.8 | 1357.5 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1358.4 | 2129.2 | 770.8 |
| 6679 | Flower Brigade | 6 | completed | 1361.9 | 1532.7 | 170.8 |
| 6674 | Catch and Release | 6 | completed | 1534.1 | 1556.7 | 22.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1558.3 | 1575.0 | 16.7 |
| 6671 | A Fiery Escape | 6 | completed | 1575.6 | 1585.5 | 9.9 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1586.9 | 1653.0 | 66.1 |
| 6672 | Greenbough Guardian | 6 | accepted | 1653.8 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1666.8 | 1669.6 | 2.8 |
| 6677 | Restoring the Balance | 6 | completed | 1670.6 | 1693.3 | 22.7 |
| 10071 | Support Training: Tanking | 6 | completed | 1693.9 | 1713.5 | 19.6 |
| 4949 | Tree Hugger | 6 | completed | 1714.7 | 1730.1 | 15.5 |
| 8953 | The Algoroc Accord | 6 | completed | 1730.7 | 1731.3 | 0.6 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1732.0 | 1736.8 | 4.8 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1737.4 | 1750.7 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 1751.5 | 1752.4 | 0.8 |
| 4948 | Release the Hounds  | 6 | completed | 1753.3 | 1763.9 | 10.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 1765.9 | 1767.1 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1767.8 | 1768.8 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1769.4 | 1780.6 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1781.3 | 1803.8 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1804.4 | 1847.4 | 42.9 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1848.2 | 1863.2 | 15.0 |
| 4536 | Yeti Extermination | 7 | completed | 1863.9 | 1919.5 | 55.6 |
| 4946 | Dragged Off.... | 7 | completed | 1920.3 | 1934.5 | 14.1 |
| 3792 | Trapped | 7 | completed | 1935.7 | 1983.2 | 47.5 |
| 4951 | Weapons of War | 7 | completed | 1985.3 | 2072.7 | 87.4 |
| 6619 | The Watcher's Way | 7 | completed | 2092.9 | 2115.5 | 22.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2116.1 | 2128.6 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2130.1 | 2267.0 | 136.8 |
| 6621 | Tools of the Trade | 7 | completed | 2268.9 | 2283.8 | 15.0 |
| 6625 | Flush the Ambush | 7 | completed | 2284.7 | 2342.3 | 57.6 |
| 6624 | Composing a Toxoid | 7 | completed | 2342.9 | 2591.3 | 248.3 |
| 6623 | Stitched Together | 7 | completed | 2592.7 | 2604.0 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 2607.3 | 2638.0 | 30.7 |
| 6629 | Watcher's Warning | 7 | completed | 2638.6 | 2706.5 | 67.9 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2707.8 | 2708.3 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2709.6 | 2728.2 | 18.7 |
| 6797 | Tampered Signals | 8 | completed | 2730.0 | 2742.5 | 12.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2743.1 | 2754.6 | 11.5 |
| 6659 | A Visit to the Doctor | 8 | completed | 2755.5 | 2756.7 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2757.3 | 2768.4 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2769.0 | 2779.0 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2779.6 | 2788.9 | 9.3 |
| 6663 | Relic Calling | 8 | completed | 2789.7 | 2802.8 | 13.1 |
| 6668 | Science Lesson | 8 | completed | 2803.7 | 2809.3 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 2809.9 | 2833.0 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2833.9 | 2836.7 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2837.3 |  |  |
| 6665 | Vegging Out | 8 | completed | 2932.3 | 2969.2 | 36.9 |
| 4971 | Marooned | 8 | completed | 2970.6 | 2975.4 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 2992.3 | 3006.9 | 14.6 |
| 4952 | DRED Reckoning | 8 | completed | 3007.5 | 3033.4 | 25.9 |
| 3785 | Unwelcome Guests | 8 | completed | 3034.0 | 3078.9 | 45.0 |
| 3765 | He's the Brains | 8 | completed | 3079.6 | 3109.3 | 29.8 |
| 3766 | They're Back! | 8 | accepted | 3110.1 |  |  |
| 3769 | Up, Up, and Away | 8 | completed | 3111.0 | 3145.8 | 34.8 |
| 4538 | Expensive Diet | 8 | completed | 3146.7 | 3208.9 | 62.2 |
| 3782 | Dead Silence | 8 | completed | 3209.9 | 3212.7 | 2.8 |
| 3771 | Disturbing Data | 8 | completed | 3213.8 | 3228.0 | 14.2 |
| 4714 | Miner Savior | 9 | completed | 3229.0 | 3282.0 | 53.0 |
| 5024 | Rotten Roan | 9 | completed | 3282.8 | 3293.7 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 3294.3 | 3386.2 | 91.9 |
| 4764 | A Noble Deed | 9 | completed | 3386.8 | 3390.6 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3391.4 | 3392.0 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3392.6 | 3393.3 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3394.0 | 3397.7 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 3398.4 | 3399.4 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3400.0 | 3411.9 | 12.0 |
| 4705 | Vigilante Justice | 9 | completed | 3412.5 | 3431.1 | 18.6 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3431.9 | 3432.5 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3433.1 | 3484.6 | 51.5 |
| 5021 | Fire and Forget | 9 | completed | 3486.2 | 3496.7 | 10.5 |
| 4109 | Stop the Drilling | 9 | completed | 3499.3 | 3513.1 | 13.8 |
| 7022 | Herbal Remedy | 9 | completed | 3514.4 | 3622.0 | 107.6 |
| 7357 | Trials of a Matria | 9 | completed | 3623.5 | 3624.8 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3625.5 | 3638.7 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3639.3 | 3655.5 | 16.2 |
| 7025 | Sylvan Test of Heart | 9 | completed | 3656.1 | 3674.6 | 18.5 |
| 8759 | Crowning Ceremony | 9 | completed | 3676.3 | 3677.8 | 1.5 |
| 6998 | Gargantuan Tale | 9 | completed | 3679.0 | 3682.2 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 3682.8 | 3734.5 | 51.7 |
| 7000 | Rowsdower at Stake | 9 | completed | 3735.2 | 3741.2 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 3742.6 | 3753.0 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 3754.2 | 3785.6 | 31.4 |
| 7003 | Swapping Troubles | 9 | completed | 3786.7 | 3806.5 | 19.8 |
| 7004 | Biting Back | 9 | completed | 3808.0 | 3860.7 | 52.7 |
| 7005 | Risky Riches | 9 | completed | 3862.4 | 3890.1 | 27.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 3891.3 | 3893.4 | 2.0 |
| 7590 | Meet the Explorers Union | 10 | completed | 3894.0 | 3894.6 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 3895.3 | 3914.3 | 19.0 |
| 6969 | Making Contact | 10 | completed | 3914.9 | 3928.3 | 13.4 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 3929.0 | 3963.5 | 34.6 |
| 6970 | Follow the Data | 10 | completed | 3964.2 | 3981.3 | 17.1 |
| 6971 | A Taste of Augmentation | 10 | completed | 3981.9 | 4006.5 | 24.6 |
| 6972 | Caretaker Showdown | 10 | completed | 4007.2 | 4040.0 | 32.9 |
| 6973 | Careful Pickings | 10 | completed | 4041.0 | 4053.1 | 12.1 |
| 6975 | GOOPed! | 10 | accepted | 4053.8 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4113.2 | 4113.8 | 0.6 |
| 8813 | In Memory | 10 | completed | 4115.9 | 4127.5 | 11.6 |
| 5034 | The Lurking Terror | 10 | completed | 4128.8 | 4148.1 | 19.3 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4148.8 | 4151.8 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 4152.4 | 4215.4 | 63.1 |
| 4023 | Gallow's Departed | 9 | completed | 4216.1 | 4217.6 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 4218.3 | 4251.0 | 32.7 |
| 3915 | A Freebot Puzzle | 10 | completed | 4271.7 | 4380.3 | 108.6 |
| 3927 | The War On Slush | 10 | completed | 4381.3 | 4399.2 | 17.9 |
| 3925 | Slushed Away | 10 | completed | 4400.0 | 4984.0 | 584.1 |
| 8857 | Crushing the Crowes | 10 | completed | 5004.0 | 5023.7 | 19.7 |
| 4711 | Prohibition | 10 | completed | 5043.8 | 5098.1 | 54.3 |
| 4718 | Rummage for Clues | 10 | completed | 5099.2 | 5135.6 | 36.4 |
| 4294 | A Call to Arm | 11 | completed | 5155.9 | 5199.2 | 43.3 |
| 3939 | Alpha Strike | 11 | completed | 5200.0 | 5307.6 | 107.6 |
| 3930 | The Final Showdown | 11 | completed | 5327.5 | 5428.2 | 100.7 |
| 5425 | Gallow's Savior | 11 | completed | 5429.0 | 5430.1 | 1.1 |
| 4727 | Seeking Forster | 11 | completed | 5430.9 | 5436.6 | 5.7 |
| 5407 | Tracking the Trapper | 11 | completed | 5437.4 | 5441.3 | 3.9 |
| 3918 | Too Many Girrok! | 11 | completed | 5442.3 | 5657.3 | 215.1 |
| 4771 | Automated Demolition | 11 | completed | 5677.4 | 5736.2 | 58.8 |
| 5408 | A Grim Inquisition | 11 | completed | 5737.4 | 6228.9 | 491.5 |
| 4737 | Freedom at Any Cost | 11 | completed | 6229.8 | 6241.8 | 11.9 |
| 4741 | Breakout | 11 | completed | 6242.6 | 6255.0 | 12.4 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 6255.9 | 6830.4 | 574.5 |
| 4743 | Fiery Vengeance | 11 | completed | 6850.4 | 6899.3 | 48.9 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 6919.6 | 7129.5 | 209.9 |
| 7617 | Rockridge Rascals | 11 | completed | 7130.9 | 7140.6 | 9.7 |
| 7618 | Small But Effective | 11 | completed | 7141.4 | 7144.9 | 3.5 |
| 7627 | Cat Burglary | 11 | completed | 7145.7 | 7163.1 | 17.4 |
| 8842 | Invading Arachnids | 11 | completed | 7164.5 | 7585.9 | 421.4 |
| 8853 | Silk Prison | 11 | completed | 7586.7 | 7595.1 | 8.4 |
| 8816 | Unwinding Webs | 11 | completed | 7596.2 | 7691.6 | 95.4 |
| 7051 | Covert Communications | 11 | completed | 7711.6 | 7731.4 | 19.7 |
| 6981 | Ghost Intel | 11 | completed | 7751.2 | 7814.0 | 62.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 7833.8 | 7874.1 | 40.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 7894.0 | 8567.6 | 673.7 |
| 6984 | Divert Attention | 11 | completed | 8587.5 | 8657.4 | 70.0 |
| 6985 | Going Out with a Blast | 11 | accepted | 8677.3 |  |  |
| 6990 | Research and Development | 11 | completed | 8748.2 | 9063.5 | 315.3 |
| 6987 | Invasive Intelligence | 11 | completed | 9083.5 | 9140.9 | 57.4 |
| 6989 | Listen Like Shadows | 11 | completed | 9142.1 | 9184.2 | 42.1 |
| 8825 | Popping Spiders | 11 | completed | 9204.4 | 9249.2 | 44.8 |
| 6995 | Primal Extraction | 12 | accepted | 9269.5 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 9289.4 | 9390.7 | 101.4 |
| 6962 | A Caring Nurturer | 12 | completed | 9410.9 | 9471.0 | 60.1 |
| 6963 | Indigenous Mapping | 12 | completed | 9490.9 | 9553.0 | 62.1 |
| 4830 | Dangerous Science | 12 | completed | 9573.4 | 9593.6 | 20.2 |
| 4978 | Coming in Hot! | 12 | completed | 9613.4 | 9653.9 | 40.5 |
| 4856 | The Best Offense | 12 | completed | 9673.8 | 10201.8 | 528.0 |
| 4842 | Power Surge | 12 | completed | 10202.6 | 10264.4 | 61.7 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 10284.3 | 10327.5 | 43.2 |
| 5465 | Shields Up | 12 | completed | 10348.4 | 10413.3 | 65.0 |
| 4989 | Clear a Path to Belle | 12 | completed | 10434.0 | 10695.5 | 261.5 |
| 5469 | Scientific Sampling | 12 | completed | 10696.4 | 11257.2 | 560.8 |
| 7635 | Augmentation Case Study | 12 | completed | 11277.1 | 11425.1 | 147.9 |
| 4826 | Power Struggle  | 12 | completed | 11445.1 | 11465.2 | 20.1 |
| 4984 | Death from Above | 12 | completed | 11485.1 | 11557.4 | 72.2 |
| 4987 | Spawned Out | 12 | completed | 11577.6 | 12003.7 | 426.1 |
| 5318 | Grafted Gronyx | 12 | completed | 12004.6 | 12634.5 | 630.0 |
| 4825 | Closing the Circuit | 12 | completed | 12635.7 | 12650.5 | 14.8 |
| 4982 | Following Orders | 12 | completed | 12652.1 | 12665.9 | 13.8 |
| 8986 | A Dangerous Discovery | 13 | completed | 12666.7 | 13074.8 | 408.1 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 13094.7 | 13118.4 | 23.7 |
| 7118 | Helping Hamhorn | 13 | completed | 13122.2 | 13124.0 | 1.8 |
| 7064 | Desperate Times | 13 | completed | 13125.1 | 13143.9 | 18.9 |
| 6897 | Decontamination | 13 | completed | 13144.6 | 13171.4 | 26.8 |
| 6898 | On Chernobog's Trail | 13 | completed | 13173.0 | 13177.6 | 4.6 |
| 6899 | Ring of Fire | 13 | completed | 13178.3 | 13199.6 | 21.3 |
| 6900 | Ravenous Dusk | 13 | completed | 13200.3 | 13201.7 | 1.5 |
| 6901 | The Reaper's Harvest | 13 | completed | 13202.4 | 13208.4 | 6.0 |
| 8750 | To the City of Thayd | 13 | completed | 13210.0 | 13212.6 | 2.6 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 13213.7 | 13218.4 | 4.7 |
| 6905 | Vital Recovery | 13 | completed | 13219.7 | 13263.4 | 43.7 |
| 6902 | Ravenous Reaping | 13 | achieved | 13264.4 |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 10037 Support Training: Tanking | the objective didn't advance in three tries | activate [70968]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6672 Greenbough Guardian | the objective didn't advance in three tries | activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| spell_not_known | 3 | 6975  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 69964 (base 47040): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 0/10 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6985 Going Out with a Blast | the objective didn't advance in three tries | activate [33042]; objective text: "Access the $(creature=33042)"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 5
- action_set_in_combat: 220
- action_set_updates: 7
- activations: 397
- amps_taken: 11
- bags_equipped: 1
- bags_full: 161
- cast_refused_0x35: 325
- cast_refused_0xB6: 188
- cast_refused_0xD: 67
- cast_refused_0xF: 6
- casts: 4296
- client_packets_received: 250021
- combat_log_entries: 10821
- csi_answered: 37
- deaths: 22
- equipped_upgrades: 20
- events_not_started: 1
- fight_notes: 13
- fight_seconds: 2518
- fight_secs_died: 34
- fight_secs_futile: 70
- fight_secs_goal: 11
- fight_secs_killed: 2403
- fights_died: 6
- fights_futile: 7
- fights_goal: 2
- fights_killed: 325
- fights_unfinished: 15
- group_quests_skipped: 10
- holdouts_ended: 3
- holocrypt_wakes: 10
- item_uses: 17
- items_discarded: 212
- items_sold: 68
- junk_deleted: 161
- kills: 325
- loot_granted: 679
- loot_offered: 681
- objective_attempts: 396
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 50
- quest_abilities_removed: 12
- quest_ability_casts: 54
- quests_completed: 195
- repairs: 3
- retreats: 8
- server_warnings_by_tag: {'Ability': 225, 'Challenge': 10, 'Inventory': 2, 'Quest': 1, 'Terrain': 3}
- spells_started: 11225
- teleports: 86
- time_combat_s: 2696
- time_dialog_s: 140
- time_housekeeping_s: 93
- time_loot_s: 268
- time_overhead_s: 466
- time_pump_s: 13226
- time_recover_s: 7897
- time_side_s: 52
- time_stuck_s: 161
- time_travel_s: 378
- time_using_s: 1436
- training_room_entries: 2
- turn_in_room_made: 2
- vacuums: 322
- xp_kill: 25080
- xp_kill_events: 334
- xp_other: 2614
- xp_quest: 73430
- xp_rest_bonus: 0
- zone_changes: 396
