# Day one: medic (Exile), strict mode, 2026-10-23

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `33a035f8` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 6093.5 s (budget 14400 s) |
| Quests | 200 completed of 216 attempted |
| Deaths | 4 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.2 |
| 4 | 349.4 |
| 5 | 612.5 |
| 6 | 1102.3 |
| 7 | 1376.3 |
| 8 | 1735.4 |
| 9 | 2151.3 |
| 10 | 2790.5 |
| 11 | 3117.7 |
| 12 | 3584.5 |
| 13 | 4167.9 |
| 14 | 5168.8 |
| 15 | 6093.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 9.1 | 114.7 | 105.6 |
| 3667 | The Tower | 3 | completed | 115.5 | 117.4 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 118.0 | 173.4 | 55.4 |
| 8961 | Wreckage Refuge | 3 | completed | 174.2 | 174.8 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 175.7 | 176.2 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 177.1 | 177.7 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 178.6 | 179.1 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 179.7 | 349.4 | 169.7 |
| 3741 | Scattered Supplies | 4 | completed | 350.1 | 370.8 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 371.5 | 385.8 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 386.3 | 437.8 | 51.5 |
| 4526 | Spatial Anomaly | 4 | completed | 438.7 | 505.1 | 66.4 |
| 3673 | Contact with Thayd | 4 | completed | 505.9 | 515.5 | 9.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 516.6 | 517.1 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 518.1 | 518.6 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 519.2 | 519.8 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 520.5 | 621.2 | 100.7 |
| 3963 | More Important Than Revenge | 5 | completed | 621.8 | 943.4 | 321.6 |
| 8962 | A Banner Day | 5 | completed | 624.4 | 625.0 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 625.6 | 634.6 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 635.5 | 636.5 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 944.9 | 1007.9 | 63.0 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1008.5 | 1101.5 | 93.0 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1102.9 | 1103.6 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1104.2 | 1116.0 | 11.9 |
| 3777 | By Leaps and Bounds | 6 | completed | 1116.6 | 1120.7 | 4.1 |
| 4544 | Sweep and Clear | 6 | completed | 1121.3 | 1141.2 | 19.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1141.9 | 1147.2 | 5.3 |
| 10073 | Support Training: Healing | 6 | accepted | 1148.1 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 1158.2 | 1162.6 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1163.6 | 1169.3 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1170.2 | 1736.1 | 565.9 |
| 6679 | Flower Brigade | 6 | completed | 1173.7 | 1276.1 | 102.3 |
| 6674 | Catch and Release | 6 | completed | 1277.3 | 1299.9 | 22.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1301.5 | 1318.2 | 16.8 |
| 6671 | A Fiery Escape | 6 | completed | 1318.8 | 1328.5 | 9.6 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1329.9 | 1377.3 | 47.4 |
| 6672 | Greenbough Guardian | 6 | accepted | 1378.3 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1391.4 | 1394.2 | 2.8 |
| 6677 | Restoring the Balance | 6 | completed | 1395.2 | 1417.9 | 22.7 |
| 10072 | Support Training: Healing | 6 | accepted | 1418.5 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 1428.6 | 1429.8 | 1.2 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1430.4 | 1435.2 | 4.8 |
| 8953 | The Algoroc Accord | 6 | completed | 1435.9 | 1436.5 | 0.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1437.1 | 1450.3 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 1451.2 | 1452.0 | 0.8 |
| 4948 | Release the Hounds  | 6 | completed | 1453.0 | 1463.7 | 10.7 |
| 4949 | Tree Hugger | 6 | completed | 1466.0 | 1472.8 | 6.8 |
| 4519 | Protostar SOS | 7 | completed | 1473.5 | 1474.5 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1475.1 | 1486.2 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1487.0 | 1509.5 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1510.1 | 1541.1 | 31.0 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1541.9 | 1557.0 | 15.0 |
| 4536 | Yeti Extermination | 7 | completed | 1557.7 | 1573.1 | 15.4 |
| 4946 | Dragged Off.... | 7 | completed | 1573.9 | 1588.0 | 14.2 |
| 3792 | Trapped | 7 | completed | 1589.3 | 1609.0 | 19.8 |
| 4951 | Weapons of War | 7 | completed | 1611.1 | 1698.5 | 87.4 |
| 6619 | The Watcher's Way | 7 | completed | 1718.7 | 1722.4 | 3.7 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1723.0 | 1735.4 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 1736.7 | 1809.2 | 72.6 |
| 6621 | Tools of the Trade | 7 | completed | 1810.8 | 1825.8 | 14.9 |
| 6625 | Flush the Ambush | 7 | completed | 1826.7 | 1865.6 | 39.0 |
| 6624 | Composing a Toxoid | 7 | completed | 1866.2 | 1966.3 | 100.1 |
| 6623 | Stitched Together | 7 | completed | 1967.7 | 1979.0 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 1982.2 | 2009.1 | 26.9 |
| 6629 | Watcher's Warning | 7 | completed | 2009.7 | 2068.2 | 58.5 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2069.3 | 2069.8 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2071.0 | 2083.8 | 12.8 |
| 6797 | Tampered Signals | 8 | completed | 2085.4 | 2097.9 | 12.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2099.3 | 2107.2 | 7.9 |
| 6659 | A Visit to the Doctor | 8 | completed | 2109.1 | 2110.3 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2110.9 | 2122.1 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2122.7 | 2132.8 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2133.4 | 2142.7 | 9.4 |
| 6663 | Relic Calling | 8 | completed | 2143.4 | 2151.2 | 7.8 |
| 6668 | Science Lesson | 8 | completed | 2152.1 | 2157.8 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 2158.4 | 2181.5 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2182.4 | 2185.3 | 2.9 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2185.9 |  |  |
| 6665 | Vegging Out | 8 | completed | 2407.8 | 2442.0 | 34.2 |
| 4971 | Marooned | 8 | completed | 2443.4 | 2448.2 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 2465.2 | 2479.8 | 14.7 |
| 4952 | DRED Reckoning | 8 | completed | 2480.5 | 2496.3 | 15.8 |
| 3785 | Unwelcome Guests | 8 | completed | 2496.9 | 2528.2 | 31.2 |
| 3765 | He's the Brains | 8 | completed | 2528.8 | 2557.9 | 29.2 |
| 3766 | They're Back! | 8 | accepted | 2558.7 |  |  |
| 3769 | Up, Up, and Away | 8 | completed | 2559.6 | 2594.5 | 34.8 |
| 4538 | Expensive Diet | 8 | completed | 2595.5 | 2654.1 | 58.6 |
| 3782 | Dead Silence | 8 | completed | 2655.1 | 2657.9 | 2.8 |
| 3771 | Disturbing Data | 8 | completed | 2658.9 | 2673.2 | 14.3 |
| 4714 | Miner Savior | 9 | completed | 2674.2 | 2703.9 | 29.8 |
| 5024 | Rotten Roan | 9 | completed | 2704.8 | 2715.7 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 2716.3 | 2790.5 | 74.2 |
| 4764 | A Noble Deed | 9 | completed | 2791.3 | 2795.1 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 2795.7 | 2796.3 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 2796.9 | 2797.7 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 2798.3 | 2802.0 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 2803.0 | 2803.9 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 2804.5 | 2816.4 | 12.0 |
| 4705 | Vigilante Justice | 9 | completed | 2817.0 | 2825.1 | 8.0 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 2825.9 | 2826.5 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 2827.1 | 2874.1 | 47.0 |
| 5021 | Fire and Forget | 9 | completed | 2875.6 | 2886.1 | 10.5 |
| 4109 | Stop the Drilling | 9 | completed | 2888.7 | 2902.5 | 13.8 |
| 7022 | Herbal Remedy | 9 | completed | 2903.9 | 3011.5 | 107.6 |
| 7357 | Trials of a Matria | 9 | completed | 3013.0 | 3014.3 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3014.9 | 3028.2 | 13.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3028.9 | 3041.0 | 12.2 |
| 7025 | Sylvan Test of Heart | 9 | completed | 3041.7 | 3060.1 | 18.5 |
| 8759 | Crowning Ceremony | 9 | completed | 3061.8 | 3063.3 | 1.5 |
| 6998 | Gargantuan Tale | 9 | completed | 3064.5 | 3067.7 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 3068.3 | 3110.2 | 41.9 |
| 7000 | Rowsdower at Stake | 9 | completed | 3110.8 | 3116.8 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 3118.5 | 3128.8 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 3129.9 | 3161.3 | 31.4 |
| 7003 | Swapping Troubles | 9 | completed | 3162.4 | 3182.2 | 19.8 |
| 7004 | Biting Back | 9 | completed | 3183.7 | 3220.9 | 37.2 |
| 7005 | Risky Riches | 9 | completed | 3222.7 | 3250.4 | 27.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 3251.6 | 3253.7 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 3254.3 | 3255.0 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 3255.6 | 3274.7 | 19.1 |
| 6969 | Making Contact | 10 | completed | 3275.3 | 3288.8 | 13.5 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 3289.5 | 3322.9 | 33.4 |
| 6970 | Follow the Data | 10 | completed | 3323.5 | 3340.7 | 17.2 |
| 6971 | A Taste of Augmentation | 10 | completed | 3341.3 | 3365.9 | 24.6 |
| 6972 | Caretaker Showdown | 10 | completed | 3366.6 | 3391.5 | 24.9 |
| 6973 | Careful Pickings | 10 | completed | 3392.5 | 3404.6 | 12.1 |
| 6975 | GOOPed! | 10 | accepted | 3405.3 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 3461.5 | 3462.1 | 0.6 |
| 8813 | In Memory | 10 | completed | 3464.2 | 3475.9 | 11.6 |
| 5034 | The Lurking Terror | 10 | completed | 3477.1 | 3486.5 | 9.4 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 3487.1 | 3490.2 | 3.1 |
| 4785 | Emergency Extraction | 10 | completed | 3490.9 | 3550.9 | 60.0 |
| 4023 | Gallow's Departed | 9 | completed | 3551.5 | 3553.0 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 3553.7 | 3567.4 | 13.7 |
| 3915 | A Freebot Puzzle | 10 | completed | 3569.1 | 3584.5 | 15.4 |
| 4711 | Prohibition | 10 | completed | 3585.4 | 3599.5 | 14.1 |
| 3927 | The War On Slush | 10 | completed | 3600.3 | 3618.5 | 18.2 |
| 3925 | Slushed Away | 10 | completed | 3619.3 | 3695.3 | 76.1 |
| 8857 | Crushing the Crowes | 10 | completed | 3696.2 | 3696.7 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 3697.6 | 3714.8 | 17.1 |
| 4294 | A Call to Arm | 11 | completed | 3715.8 | 3720.7 | 4.9 |
| 3939 | Alpha Strike | 11 | completed | 3721.4 | 3744.9 | 23.6 |
| 3930 | The Final Showdown | 11 | completed | 3747.1 | 3758.0 | 10.9 |
| 5425 | Gallow's Savior | 11 | completed | 3758.7 | 3759.6 | 0.9 |
| 4727 | Seeking Forster | 11 | completed | 3760.3 | 3765.5 | 5.2 |
| 5407 | Tracking the Trapper | 11 | completed | 3766.2 | 3769.6 | 3.4 |
| 3918 | Too Many Girrok! | 11 | completed | 3770.4 | 3834.1 | 63.6 |
| 4771 | Automated Demolition | 11 | completed | 3834.9 | 3855.2 | 20.2 |
| 5408 | A Grim Inquisition | 11 | completed | 3856.3 | 3924.0 | 67.7 |
| 4737 | Freedom at Any Cost | 11 | completed | 3924.8 | 3936.4 | 11.6 |
| 4741 | Breakout | 11 | completed | 3937.0 | 3948.9 | 11.8 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 3949.6 | 4007.9 | 58.2 |
| 4743 | Fiery Vengeance | 11 | completed | 4008.7 | 4019.2 | 10.5 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 4020.4 | 4071.4 | 51.0 |
| 7617 | Rockridge Rascals | 11 | completed | 4072.6 | 4083.5 | 10.9 |
| 7618 | Small But Effective | 11 | completed | 4084.2 | 4087.4 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 4088.1 | 4105.2 | 17.1 |
| 8842 | Invading Arachnids | 11 | completed | 4106.4 | 4167.9 | 61.5 |
| 8853 | Silk Prison | 11 | completed | 4168.7 | 4177.1 | 8.4 |
| 8816 | Unwinding Webs | 11 | completed | 4178.2 | 4254.7 | 76.5 |
| 7051 | Covert Communications | 11 | completed | 4255.6 | 4256.4 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 4257.2 | 4263.0 | 5.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 4263.8 | 4266.1 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 4267.0 | 4343.7 | 76.7 |
| 6984 | Divert Attention | 11 | completed | 4344.6 | 4357.4 | 12.9 |
| 6985 | Going Out with a Blast | 11 | completed | 4358.3 | 4368.7 | 10.4 |
| 6986 | Shoot for the Stars | 11 | completed | 4369.5 | 4372.7 | 3.1 |
| 6987 | Invasive Intelligence | 11 | completed | 4373.8 | 4469.2 | 95.4 |
| 6990 | Research and Development | 11 | completed | 4489.0 | 4707.5 | 218.5 |
| 6989 | Listen Like Shadows | 11 | completed | 4708.8 | 4731.8 | 23.0 |
| 8825 | Popping Spiders | 11 | completed | 4733.0 | 4739.8 | 6.8 |
| 6961 | A Meeting of Minds | 12 | completed | 4740.7 | 4742.7 | 2.0 |
| 6995 | Primal Extraction | 12 | accepted | 4743.6 |  |  |
| 6953 | Trespasser | 12 | completed | 4744.4 | 4746.5 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 4747.4 | 4871.9 | 124.5 |
| 6955 | Seeking the Source | 12 | completed | 4873.0 | 4884.2 | 11.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 4885.1 | 4887.5 | 2.4 |
| 6964 | Spilling Lifeblood | 12 | completed | 4888.4 | 4932.2 | 43.8 |
| 6959 | Horizon | 12 | completed | 4933.5 | 4942.7 | 9.2 |
| 6960 | Revealing the Source | 12 | completed | 4943.8 | 4946.4 | 2.6 |
| 6952 | Primal Blades | 12 | completed | 4947.2 | 5151.2 | 204.0 |
| 6978 | Auger Enhancements | 12 | completed | 5152.1 | 5168.8 | 16.7 |
| 6909 | Botched Negotiations | 12 | completed | 5169.7 | 5186.0 | 16.3 |
| 6979 | Godwood Ascension | 12 | completed | 5186.9 | 5233.4 | 46.5 |
| 6966 | Sapwork | 12 | completed | 5234.3 | 5274.4 | 40.1 |
| 6954 | Alchemy Hunt | 12 | completed | 5275.3 | 5450.1 | 174.9 |
| 7028 | Surf's Way Up | 12 | completed | 5451.0 | 5457.4 | 6.4 |
| 7027 | Data Mining | 12 | accepted | 5458.3 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 5466.9 | 5489.0 | 22.1 |
| 6963 | Indigenous Mapping | 12 | completed | 5489.9 | 5494.9 | 5.0 |
| 9073 | Protective Weaves | 12 | completed | 5496.2 | 5504.4 | 8.2 |
| 4830 | Dangerous Science | 12 | completed | 5505.9 | 5507.1 | 1.2 |
| 4978 | Coming in Hot! | 12 | completed | 5508.0 | 5510.4 | 2.4 |
| 4856 | The Best Offense | 12 | completed | 5511.3 | 5586.7 | 75.4 |
| 4842 | Power Surge | 12 | completed | 5587.5 | 5592.2 | 4.7 |
| 4983 | Stone Compatriot Rescue | 12 | achieved | 5593.1 |  |  |
| 5465 | Shields Up | 12 | achieved | 5599.0 |  |  |
| 4826 | Power Struggle  | 12 | completed | 5627.1 | 5628.2 | 1.1 |
| 4984 | Death from Above | 12 | completed | 5629.1 | 5644.2 | 15.1 |
| 4982 | Following Orders | 12 | accepted | 5645.6 |  |  |
| 8986 | A Dangerous Discovery | 13 | completed | 5647.4 | 5705.6 | 58.2 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 5706.5 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 5714.0 | 5715.8 | 1.8 |
| 7064 | Desperate Times | 13 | completed | 5716.9 | 5735.9 | 18.9 |
| 6897 | Decontamination | 13 | achieved | 5736.6 |  |  |
| 6905 | Vital Recovery | 13 | completed | 5764.3 | 5807.9 | 43.6 |
| 6903 | Sparks | 13 | completed | 5808.9 | 5895.4 | 86.5 |
| 6904 | Tinder | 13 | accepted | 5896.1 |  |  |
| 9137 | Eldan Prismatic Lens | 13 | completed | 5910.2 | 5915.0 | 4.7 |
| 9136 | Loftite Crystal Skull | 13 | completed | 5916.3 | 5921.1 | 4.8 |
| 9160 | Housing of the Future | 14 | achieved | 5922.2 |  |  |
| 4944 | Unlikely Heroes | 14 | accepted | 5935.1 |  |  |
| 5182 | Dominion Crash Data | 14 | completed | 5940.1 | 6017.4 | 77.3 |
| 4876 | Migrant Mootation | 14 | completed | 6018.4 | 6080.6 | 62.2 |
| 4760 | The Medical Station | 14 | completed | 6081.3 | 6093.1 | 11.8 |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| no_heal | 4 |  |  | no healing ability in the action set [38201, 16322, 26543, 26038, 25692] |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6672 Greenbough Guardian | the objective didn't advance in three tries | activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last) |  |
| no_heal | 4 |  |  | no healing ability in the action set [38201, 16322, 26543, 26038, 25692, 25530] |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| spell_not_known | 3 | 6975  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 69964 (base 47040): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 0/10 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 7027 Data Mining | the objective didn't advance in three tries | location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Hit Colors at the right time"; progress 16/30 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 4983 Stone Compatriot Rescue | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5465 Shields Up | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 2 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6897 Decontamination | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| spell_not_known | 3 | 6904  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 39992 (base 24217): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6904 Tinder | the objective didn't advance in three tries | {:spell, 39992, [33157, 33367, 32843, 32497, 32844, 32502, 32850, 32500, 32814, 32845, 33018, 32722, 33359, 61458, 33059, 33233, 33234, 41734, 41752, 41732, 33573, 33572, 33571, 45825, 33741, 33742, 33743]}; objective text: "Torch Ravenous Mordesh with an Inferno Reaper"; progress 0/10 after 3 attem | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 9160 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| quest_item_missing | 3 | 4944  |  | the quest's item 12573 is not in the bags |  |
| objective_stuck | 1 | 4944 Unlikely Heroes | the objective didn't advance in three tries | {:use_item, 12573, [19197, 19199, 19201]}; objective text: "Use the Roll Call Sheet to muster recruits"; progress 0/3 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 170
- action_set_updates: 8
- activations: 432
- amps_taken: 11
- bags_equipped: 1
- bags_full: 299
- cast_refused_0x33: 434
- cast_refused_0xD: 492
- cast_refused_0xF: 14
- casts: 2922
- client_packets_received: 244104
- combat_log_entries: 9365
- csi_answered: 37
- deaths: 4
- equipped_upgrades: 20
- events_not_started: 1
- fight_notes: 3
- fight_seconds: 2178
- fight_secs_futile: 10
- fight_secs_killed: 2048
- fight_secs_timeout: 120
- fights_futile: 1
- fights_killed: 346
- fights_timeout: 2
- fights_unfinished: 3
- group_quests_skipped: 10
- heals_cast: 7
- holdouts_ended: 3
- holocrypt_wakes: 2
- item_uses: 15
- items_discarded: 238
- items_sold: 56
- junk_deleted: 189
- kills: 346
- loot_granted: 756
- loot_offered: 766
- objective_attempts: 394
- path_missions_completed: 2
- path_missions_tried: 3
- quest_abilities_granted: 29
- quest_abilities_removed: 14
- quest_ability_casts: 46
- quests_completed: 200
- repairs: 1
- rest_heals: 112
- retreats: 1
- server_warnings_by_tag: {'Ability': 170, 'Challenge': 22, 'Inventory': 1, 'Quest': 1, 'Terrain': 2}
- spells_started: 13945
- teleports: 91
- time_combat_s: 2365
- time_dialog_s: 147
- time_housekeeping_s: 86
- time_loot_s: 291
- time_overhead_s: 485
- time_pump_s: 5960
- time_recover_s: 677
- time_side_s: 56
- time_stuck_s: 61
- time_travel_s: 381
- time_using_s: 1604
- training_room_entries: 2
- turn_in_room_made: 5
- vacuums: 353
- xp_kill: 28495
- xp_kill_events: 379
- xp_other: 578
- xp_quest: 70796
- xp_rest_bonus: 0
- zone_changes: 401
