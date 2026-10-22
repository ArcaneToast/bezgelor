# Day one: medic (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `827d6e66` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 5432.4 s (budget 14400 s) |
| Quests | 196 completed of 204 attempted |
| Deaths | 5 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.4 |
| 4 | 376.1 |
| 5 | 582.8 |
| 6 | 926.9 |
| 7 | 1229.6 |
| 8 | 1696.7 |
| 9 | 2130.8 |
| 10 | 2740.7 |
| 11 | 3066.9 |
| 12 | 3524.4 |
| 13 | 4210.7 |
| 14 | 4798.2 |
| 15 | 5432.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.4 | 142.9 | 134.6 |
| 3667 | The Tower | 3 | completed | 143.6 | 145.6 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 146.2 | 209.2 | 63.0 |
| 8961 | Wreckage Refuge | 3 | completed | 210.0 | 210.6 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 211.4 | 211.9 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 212.8 | 213.4 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 214.3 | 214.8 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 215.4 | 376.1 | 160.7 |
| 3741 | Scattered Supplies | 4 | completed | 376.8 | 397.4 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 398.1 | 412.4 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 412.9 | 475.6 | 62.6 |
| 4526 | Spatial Anomaly | 4 | completed | 476.4 | 478.4 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 479.3 | 488.7 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 489.8 | 490.3 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 491.3 | 491.9 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 492.6 | 596.1 | 103.5 |
| 3963 | More Important Than Revenge | 5 | completed | 596.7 | 885.8 | 289.1 |
| 8962 | A Banner Day | 5 | completed | 599.4 | 599.9 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 600.6 | 609.5 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 610.5 | 611.5 | 1.0 |
| 9153 | A Widow's Closure | 4 | completed | 888.5 | 889.1 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 890.3 | 897.1 | 6.8 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 897.7 | 898.3 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 898.9 | 910.0 | 11.1 |
| 3777 | By Leaps and Bounds | 6 | completed | 910.6 | 926.9 | 16.3 |
| 4544 | Sweep and Clear | 6 | completed | 927.5 | 947.5 | 19.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 948.1 | 953.8 | 5.7 |
| 10073 | Support Training: Healing | 6 | accepted | 954.5 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 964.6 | 969.0 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 970.1 | 975.8 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 976.7 | 1697.3 | 720.6 |
| 6679 | Flower Brigade | 6 | completed | 980.3 | 1086.8 | 106.5 |
| 6674 | Catch and Release | 6 | completed | 1088.0 | 1110.8 | 22.8 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1112.3 | 1129.1 | 16.8 |
| 6671 | A Fiery Escape | 6 | completed | 1129.7 | 1139.5 | 9.7 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1140.9 | 1189.3 | 48.4 |
| 6672 | Greenbough Guardian | 6 | accepted | 1189.9 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1203.1 | 1205.9 | 2.8 |
| 6677 | Restoring the Balance | 6 | completed | 1206.9 | 1229.6 | 22.7 |
| 10072 | Support Training: Healing | 6 | accepted | 1230.4 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 1240.5 | 1241.7 | 1.2 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1242.3 | 1247.1 | 4.8 |
| 3780 | Deadstar Annihilation | 6 | completed | 1247.7 | 1287.9 | 40.1 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1288.5 | 1369.3 | 80.7 |
| 8953 | The Algoroc Accord | 6 | completed | 1389.7 | 1390.3 | 0.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1391.0 | 1404.2 | 13.3 |
| 5317 | An Eye for the Color | 6 | completed | 1405.1 | 1405.9 | 0.8 |
| 4948 | Release the Hounds  | 6 | completed | 1406.9 | 1417.5 | 10.6 |
| 4519 | Protostar SOS | 7 | completed | 1419.0 | 1420.1 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1420.7 | 1431.8 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1432.6 | 1455.1 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1455.7 | 1486.9 | 31.2 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1487.8 | 1502.8 | 15.0 |
| 4536 | Yeti Extermination | 7 | completed | 1503.5 | 1526.7 | 23.2 |
| 4946 | Dragged Off.... | 7 | completed | 1527.5 | 1541.7 | 14.2 |
| 3792 | Trapped | 7 | completed | 1542.9 | 1570.2 | 27.3 |
| 4951 | Weapons of War | 7 | completed | 1572.2 | 1659.6 | 87.4 |
| 6619 | The Watcher's Way | 7 | completed | 1679.9 | 1683.5 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1684.1 | 1696.7 | 12.6 |
| 6620 | Predators and Prey | 7 | completed | 1697.9 | 1776.8 | 78.9 |
| 6621 | Tools of the Trade | 7 | completed | 1778.4 | 1793.4 | 15.0 |
| 6625 | Flush the Ambush | 7 | completed | 1794.3 | 1848.2 | 53.9 |
| 6624 | Composing a Toxoid | 7 | completed | 1848.8 | 1957.8 | 109.0 |
| 6623 | Stitched Together | 7 | completed | 1959.2 | 1970.5 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 1973.6 | 2000.8 | 27.2 |
| 6629 | Watcher's Warning | 7 | completed | 2001.4 | 2053.7 | 52.3 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2054.9 | 2055.5 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2056.7 | 2071.8 | 15.1 |
| 6797 | Tampered Signals | 8 | completed | 2073.3 | 2085.8 | 12.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2087.2 | 2095.4 | 8.2 |
| 6659 | A Visit to the Doctor | 8 | completed | 2097.1 | 2098.3 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2098.9 | 2110.0 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2110.6 | 2120.7 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2121.3 | 2130.7 | 9.4 |
| 6663 | Relic Calling | 8 | completed | 2131.6 | 2139.5 | 7.8 |
| 6668 | Science Lesson | 8 | completed | 2140.4 | 2146.8 | 6.4 |
| 6666 | Bad Vibes | 8 | completed | 2147.4 | 2170.6 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2171.5 | 2174.3 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2174.9 |  |  |
| 6665 | Vegging Out | 8 | completed | 2318.7 | 2352.8 | 34.1 |
| 4971 | Marooned | 8 | completed | 2354.1 | 2358.9 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 2359.8 | 2360.6 | 0.8 |
| 3786 | Technical Difficulties | 8 | completed | 2361.7 | 2395.3 | 33.7 |
| 4952 | DRED Reckoning | 8 | completed | 2414.9 | 2445.6 | 30.7 |
| 3785 | Unwelcome Guests | 8 | completed | 2446.2 | 2491.1 | 44.9 |
| 3765 | He's the Brains | 8 | completed | 2491.7 | 2523.0 | 31.3 |
| 3766 | They're Back! | 8 | accepted | 2523.8 |  |  |
| 3769 | Up, Up, and Away | 8 | completed | 2524.7 | 2559.5 | 34.9 |
| 4538 | Expensive Diet | 8 | completed | 2560.5 | 2608.1 | 47.6 |
| 3782 | Dead Silence | 8 | completed | 2609.1 | 2611.9 | 2.8 |
| 3771 | Disturbing Data | 8 | completed | 2613.1 | 2627.3 | 14.2 |
| 4714 | Miner Savior | 9 | completed | 2628.3 | 2662.2 | 34.0 |
| 5024 | Rotten Roan | 9 | completed | 2663.0 | 2673.9 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 2674.6 | 2740.7 | 66.1 |
| 4764 | A Noble Deed | 9 | completed | 2741.5 | 2745.3 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 2746.1 | 2746.6 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 2747.3 | 2748.0 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 2748.6 | 2752.4 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 2753.2 | 2754.1 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 2754.7 | 2766.6 | 12.0 |
| 4705 | Vigilante Justice | 9 | completed | 2767.2 | 2775.9 | 8.6 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 2776.7 | 2777.3 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 2777.9 | 2820.2 | 42.3 |
| 5021 | Fire and Forget | 9 | completed | 2821.7 | 2832.2 | 10.5 |
| 4109 | Stop the Drilling | 9 | completed | 2834.8 | 2848.7 | 13.8 |
| 7022 | Herbal Remedy | 9 | completed | 2850.0 | 2957.6 | 107.6 |
| 7357 | Trials of a Matria | 9 | completed | 2959.1 | 2960.4 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 2961.1 | 2974.3 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 2974.9 | 2987.1 | 12.2 |
| 7025 | Sylvan Test of Heart | 9 | completed | 2987.7 | 3006.2 | 18.5 |
| 8759 | Crowning Ceremony | 9 | completed | 3007.9 | 3009.4 | 1.5 |
| 6998 | Gargantuan Tale | 9 | completed | 3010.6 | 3013.7 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 3014.4 | 3058.6 | 44.3 |
| 7000 | Rowsdower at Stake | 9 | completed | 3059.2 | 3065.2 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 3067.7 | 3078.1 | 10.5 |
| 7055 | Wayfarer's Passage | 9 | completed | 3079.9 | 3082.1 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 3084.0 | 3103.9 | 19.8 |
| 7004 | Biting Back | 9 | completed | 3105.3 | 3141.2 | 35.9 |
| 7005 | Risky Riches | 9 | completed | 3143.0 | 3170.7 | 27.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 3171.9 | 3173.9 | 2.0 |
| 7590 | Meet the Explorers Union | 10 | completed | 3175.4 | 3176.0 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 3176.6 | 3195.7 | 19.0 |
| 6969 | Making Contact | 10 | completed | 3196.3 | 3210.4 | 14.1 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 3211.0 | 3259.1 | 48.1 |
| 6970 | Follow the Data | 10 | completed | 3259.7 | 3277.1 | 17.4 |
| 6971 | A Taste of Augmentation | 10 | completed | 3277.8 | 3302.3 | 24.6 |
| 6972 | Caretaker Showdown | 10 | completed | 3303.0 | 3328.2 | 25.3 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 3329.9 | 3330.4 | 0.6 |
| 6975 | GOOPed! | 10 | accepted | 3332.6 |  |  |
| 6973 | Careful Pickings | 10 | completed | 3388.5 | 3400.6 | 12.1 |
| 8813 | In Memory | 10 | completed | 3401.7 | 3413.3 | 11.6 |
| 5034 | The Lurking Terror | 10 | completed | 3414.6 | 3424.0 | 9.4 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 3424.6 | 3427.6 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 3428.2 | 3490.7 | 62.5 |
| 4023 | Gallow's Departed | 9 | completed | 3491.4 | 3492.9 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 3493.5 | 3507.2 | 13.7 |
| 3915 | A Freebot Puzzle | 10 | completed | 3509.0 | 3524.4 | 15.4 |
| 4711 | Prohibition | 10 | completed | 3525.2 | 3539.3 | 14.1 |
| 3927 | The War On Slush | 10 | completed | 3540.1 | 3577.3 | 37.2 |
| 3925 | Slushed Away | 10 | completed | 3597.1 | 3687.6 | 90.5 |
| 8857 | Crushing the Crowes | 10 | completed | 3688.4 | 3689.0 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 3689.9 | 3707.0 | 17.1 |
| 4294 | A Call to Arm | 11 | completed | 3708.0 | 3713.0 | 5.0 |
| 3939 | Alpha Strike | 11 | completed | 3713.6 | 3873.4 | 159.7 |
| 3930 | The Final Showdown | 11 | completed | 3875.5 | 3888.2 | 12.7 |
| 5425 | Gallow's Savior | 11 | completed | 3888.9 | 3889.8 | 0.9 |
| 4727 | Seeking Forster | 11 | completed | 3890.5 | 3895.7 | 5.2 |
| 5407 | Tracking the Trapper | 11 | completed | 3896.4 | 3899.7 | 3.3 |
| 3918 | Too Many Girrok! | 11 | completed | 3900.5 | 3948.4 | 47.9 |
| 4771 | Automated Demolition | 11 | completed | 3949.2 | 3969.6 | 20.4 |
| 5408 | A Grim Inquisition | 11 | completed | 3970.7 | 4016.9 | 46.2 |
| 4737 | Freedom at Any Cost | 11 | completed | 4017.7 | 4029.2 | 11.5 |
| 4741 | Breakout | 11 | completed | 4029.9 | 4041.8 | 11.9 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 4042.5 | 4084.9 | 42.4 |
| 4743 | Fiery Vengeance | 11 | completed | 4085.7 | 4096.3 | 10.6 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 4097.4 | 4145.4 | 48.0 |
| 7617 | Rockridge Rascals | 11 | completed | 4146.7 | 4151.9 | 5.2 |
| 7618 | Small But Effective | 11 | completed | 4152.5 | 4155.7 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 4156.4 | 4173.5 | 17.1 |
| 8842 | Invading Arachnids | 11 | completed | 4174.7 | 4220.2 | 45.4 |
| 8853 | Silk Prison | 11 | completed | 4220.9 | 4229.0 | 8.1 |
| 8816 | Unwinding Webs | 11 | completed | 4229.9 | 4236.2 | 6.3 |
| 7051 | Covert Communications | 11 | completed | 4237.0 | 4237.6 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 4238.3 | 4243.7 | 5.4 |
| 6982 | Reprogramming Interrogation | 11 | completed | 4244.4 | 4246.3 | 2.0 |
| 6983 | Sum Zero Aggressor | 11 | completed | 4247.8 | 4308.7 | 60.9 |
| 6984 | Divert Attention | 11 | completed | 4309.4 | 4321.7 | 12.4 |
| 6985 | Going Out with a Blast | 11 | completed | 4322.4 | 4332.2 | 9.8 |
| 6986 | Shoot for the Stars | 11 | completed | 4332.9 | 4335.7 | 2.8 |
| 6987 | Invasive Intelligence | 11 | completed | 4336.7 | 4355.1 | 18.4 |
| 6990 | Research and Development | 11 | completed | 4355.8 | 4434.2 | 78.4 |
| 6989 | Listen Like Shadows | 11 | completed | 4435.3 | 4457.9 | 22.7 |
| 8825 | Popping Spiders | 11 | completed | 4459.0 | 4465.5 | 6.5 |
| 6961 | A Meeting of Minds | 12 | completed | 4466.2 | 4467.9 | 1.7 |
| 6995 | Primal Extraction | 12 | accepted | 4468.6 |  |  |
| 6953 | Trespasser | 12 | completed | 4469.3 | 4471.0 | 1.8 |
| 6957 | Further Analysis | 12 | completed | 4471.7 | 4553.0 | 81.2 |
| 6955 | Seeking the Source | 12 | completed | 4553.9 | 4564.6 | 10.7 |
| 6956 | The Lifeblood Pool | 12 | completed | 4565.3 | 4567.5 | 2.2 |
| 6964 | Spilling Lifeblood | 12 | completed | 4568.2 | 4601.6 | 33.4 |
| 6959 | Horizon | 12 | completed | 4602.7 | 4611.0 | 8.2 |
| 6960 | Revealing the Source | 12 | completed | 4612.0 | 4614.3 | 2.3 |
| 6952 | Primal Blades | 12 | completed | 4614.9 | 4798.2 | 183.2 |
| 6978 | Auger Enhancements | 12 | completed | 4799.0 | 4815.4 | 16.4 |
| 6909 | Botched Negotiations | 12 | completed | 4816.1 | 4831.9 | 15.7 |
| 6979 | Godwood Ascension | 12 | completed | 4832.6 | 4874.1 | 41.5 |
| 6966 | Sapwork | 12 | completed | 4874.8 | 4926.1 | 51.3 |
| 6954 | Alchemy Hunt | 12 | completed | 4926.8 | 5083.2 | 156.3 |
| 7028 | Surf's Way Up | 12 | completed | 5083.9 | 5089.4 | 5.5 |
| 7027 | Data Mining | 12 | accepted | 5090.1 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 5097.8 | 5119.6 | 21.8 |
| 6963 | Indigenous Mapping | 12 | completed | 5120.3 | 5124.8 | 4.5 |
| 9073 | Protective Weaves | 12 | completed | 5125.9 | 5131.7 | 5.8 |
| 4830 | Dangerous Science | 12 | completed | 5133.0 | 5133.9 | 1.0 |
| 4978 | Coming in Hot! | 12 | completed | 5134.6 | 5136.7 | 2.1 |
| 4856 | The Best Offense | 12 | completed | 5137.4 | 5221.8 | 84.4 |
| 4842 | Power Surge | 12 | completed | 5222.5 | 5226.5 | 4.1 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 5227.2 | 5232.1 | 4.8 |
| 5465 | Shields Up | 12 | completed | 5233.7 | 5260.3 | 26.6 |
| 4989 | Clear a Path to Belle | 12 | completed | 5261.8 | 5311.8 | 50.0 |
| 5469 | Scientific Sampling | 12 | completed | 5312.5 | 5396.6 | 84.2 |
| 4826 | Power Struggle  | 12 | completed | 5397.3 | 5398.2 | 0.9 |
| 4984 | Death from Above | 12 | completed | 5399.0 | 5413.7 | 14.7 |
| 7635 | Augmentation Case Study | 12 | completed | 5414.7 | 5432.0 | 17.3 |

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
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| spell_not_known | 3 | 6975  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 69964 (base 47040): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 0/10 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 3939 Alpha Strike | the objective didn't advance in three tries | kill [17278]; objective text: "Kill $(creature=17278)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7027 Data Mining | the objective didn't advance in three tries | location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Hit Colors at the right time"; progress 16/30 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 15
- action_set_updates: 10
- activations: 393
- amps_taken: 12
- bags_equipped: 1
- bags_full: 232
- cast_refused_0x33: 351
- cast_refused_0xD: 465
- cast_refused_0xF: 5
- casts: 2666
- client_packets_received: 241800
- combat_log_entries: 9619
- csi_answered: 38
- deaths: 5
- equipped_upgrades: 22
- events_not_started: 1
- fight_notes: 3
- fight_seconds: 2031
- fight_secs_died: 2
- fight_secs_futile: 20
- fight_secs_killed: 2009
- fights_died: 1
- fights_futile: 2
- fights_killed: 358
- fights_unfinished: 3
- group_quests_skipped: 10
- heals_cast: 17
- holdouts_ended: 3
- holocrypt_wakes: 3
- item_uses: 15
- items_discarded: 260
- items_sold: 63
- junk_deleted: 212
- kills: 358
- loot_granted: 787
- loot_offered: 811
- objective_attempts: 370
- path_missions_completed: 2
- path_missions_tried: 3
- quest_abilities_granted: 22
- quest_abilities_removed: 13
- quest_ability_casts: 27
- quests_completed: 196
- repairs: 1
- rest_heals: 39
- retreats: 3
- server_warnings_by_tag: {'Ability': 15, 'Challenge': 21, 'Inventory': 1, 'Quest': 1, 'Terrain': 1}
- spells_started: 14296
- teleports: 90
- time_combat_s: 2210
- time_dialog_s: 125
- time_housekeeping_s: 67
- time_loot_s: 313
- time_overhead_s: 224
- time_pump_s: 5312
- time_recover_s: 729
- time_side_s: 59
- time_stuck_s: 63
- time_travel_s: 373
- time_using_s: 1333
- training_room_entries: 2
- turn_in_room_made: 2
- vacuums: 370
- xp_kill: 28539
- xp_kill_events: 403
- xp_other: 578
- xp_quest: 70871
- xp_rest_bonus: 0
- zone_changes: 392
