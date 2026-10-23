# Day one: esper (Exile), strict mode, 2026-10-23

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `33a035f8` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 9612.3 s (budget 14400 s) |
| Quests | 195 completed of 203 attempted |
| Deaths | 13 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.5 |
| 4 | 609.6 |
| 5 | 1158.2 |
| 6 | 1826.9 |
| 7 | 2253.4 |
| 8 | 2814.4 |
| 9 | 3450.6 |
| 10 | 4308.5 |
| 11 | 4770.8 |
| 12 | 5694.1 |
| 13 | 7095.7 |
| 14 | 8415.7 |
| 15 | 9611.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.4 | 172.9 | 164.5 |
| 8961 | Wreckage Refuge | 3 | completed | 173.8 | 174.3 | 0.6 |
| 3667 | The Tower | 3 | completed | 175.1 | 177.1 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 177.7 | 280.1 | 102.4 |
| 10138 | Stormy Weather | 3 | completed | 280.9 | 281.4 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 282.4 | 282.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 283.8 | 284.3 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 284.9 | 609.6 | 324.7 |
| 3741 | Scattered Supplies | 4 | completed | 610.3 | 630.9 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 631.6 | 645.9 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 646.5 | 789.7 | 143.3 |
| 4526 | Spatial Anomaly | 4 | completed | 790.4 | 856.9 | 66.4 |
| 3673 | Contact with Thayd | 4 | completed | 857.7 | 867.2 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 868.1 | 868.6 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 869.6 | 870.2 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 870.7 | 871.3 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 872.0 | 1178.2 | 306.2 |
| 3963 | More Important Than Revenge | 5 | completed | 1178.7 | 1454.4 | 275.7 |
| 8962 | A Banner Day | 5 | completed | 1181.4 | 1181.9 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1182.6 | 1191.5 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 1192.5 | 1193.5 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 1457.2 | 1662.3 | 205.1 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1662.9 | 1776.1 | 113.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1795.7 | 1815.3 | 19.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1815.9 | 1826.9 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 1827.5 | 1831.6 | 4.1 |
| 4544 | Sweep and Clear | 6 | completed | 1832.3 | 1852.3 | 19.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1852.9 | 1858.0 | 5.2 |
| 10073 | Support Training: Healing | 6 | accepted | 1858.6 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 1868.7 | 1873.1 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1874.1 | 1879.8 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1880.6 | 2815.0 | 934.3 |
| 6679 | Flower Brigade | 6 | completed | 1884.3 | 2100.0 | 215.7 |
| 6674 | Catch and Release | 6 | completed | 2101.1 | 2123.7 | 22.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2125.9 | 2142.6 | 16.7 |
| 6671 | A Fiery Escape | 6 | completed | 2143.2 | 2157.7 | 14.5 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2158.3 | 2253.4 | 95.1 |
| 6672 | Greenbough Guardian | 6 | accepted | 2254.2 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 2267.1 | 2269.9 | 2.8 |
| 6677 | Restoring the Balance | 6 | completed | 2270.8 | 2293.5 | 22.7 |
| 10072 | Support Training: Healing | 6 | completed | 2294.1 | 2381.7 | 87.6 |
| 4949 | Tree Hugger | 6 | completed | 2382.9 | 2399.9 | 16.9 |
| 8953 | The Algoroc Accord | 6 | completed | 2400.5 | 2401.1 | 0.6 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2401.7 | 2406.5 | 4.8 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2407.2 | 2420.4 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 2421.3 | 2422.1 | 0.8 |
| 4948 | Release the Hounds  | 6 | completed | 2423.1 | 2433.7 | 10.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 2435.9 | 2437.0 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 2437.7 | 2438.8 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 2439.4 | 2450.5 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2451.2 | 2473.8 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2474.4 | 2537.7 | 63.4 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2538.5 | 2553.6 | 15.0 |
| 4536 | Yeti Extermination | 7 | completed | 2554.3 | 2611.2 | 56.9 |
| 4946 | Dragged Off.... | 7 | completed | 2612.0 | 2626.3 | 14.2 |
| 3792 | Trapped | 7 | completed | 2627.5 | 2688.0 | 60.6 |
| 4951 | Weapons of War | 7 | completed | 2690.1 | 2777.4 | 87.4 |
| 6619 | The Watcher's Way | 7 | completed | 2797.6 | 2801.3 | 3.7 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2801.9 | 2814.4 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2815.6 | 2973.5 | 157.9 |
| 6621 | Tools of the Trade | 7 | completed | 2975.2 | 2990.1 | 14.9 |
| 6625 | Flush the Ambush | 7 | completed | 2991.0 | 3057.0 | 66.0 |
| 6624 | Composing a Toxoid | 7 | completed | 3057.6 | 3180.5 | 122.9 |
| 6623 | Stitched Together | 7 | completed | 3181.9 | 3193.2 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 3196.4 | 3233.8 | 37.4 |
| 6629 | Watcher's Warning | 7 | completed | 3234.4 | 3325.7 | 91.4 |
| 9025 | An Explorer's Delicacy | 7 | completed | 3326.8 | 3327.4 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 3328.6 | 3354.3 | 25.7 |
| 6797 | Tampered Signals | 8 | completed | 3355.7 | 3368.2 | 12.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 3368.8 | 3390.2 | 21.3 |
| 6659 | A Visit to the Doctor | 8 | completed | 3391.9 | 3393.1 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 3393.7 | 3404.8 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 3405.4 | 3415.4 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 3416.0 | 3425.4 | 9.4 |
| 6663 | Relic Calling | 8 | completed | 3426.2 | 3450.3 | 24.2 |
| 6668 | Science Lesson | 8 | completed | 3451.4 | 3457.0 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 3457.6 | 3480.7 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 3481.6 | 3484.4 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 3485.0 |  |  |
| 6665 | Vegging Out | 8 | accepted | 3606.8 |  |  |
| 4971 | Marooned | 8 | completed | 3664.7 | 3669.5 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 3670.4 | 3671.1 | 0.7 |
| 3786 | Technical Difficulties | 8 | completed | 3672.2 | 3686.8 | 14.6 |
| 4952 | DRED Reckoning | 8 | completed | 3687.4 | 3741.9 | 54.5 |
| 3785 | Unwelcome Guests | 8 | completed | 3742.5 | 3804.8 | 62.3 |
| 3765 | He's the Brains | 8 | completed | 3805.4 | 3863.1 | 57.7 |
| 3766 | They're Back! | 8 | accepted | 3863.9 |  |  |
| 3769 | Up, Up, and Away | 8 | completed | 3864.8 | 3899.6 | 34.8 |
| 4538 | Expensive Diet | 8 | completed | 3900.5 | 4023.9 | 123.3 |
| 3782 | Dead Silence | 8 | completed | 4024.9 | 4027.7 | 2.8 |
| 3771 | Disturbing Data | 8 | completed | 4028.8 | 4043.0 | 14.2 |
| 4714 | Miner Savior | 9 | completed | 4043.9 | 4136.4 | 92.4 |
| 5024 | Rotten Roan | 9 | completed | 4137.2 | 4148.2 | 11.0 |
| 3912 | Roan Killers | 9 | completed | 4148.8 | 4302.8 | 154.1 |
| 4764 | A Noble Deed | 9 | completed | 4303.5 | 4307.3 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 4307.9 | 4308.5 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 4309.2 | 4310.0 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 4310.6 | 4314.3 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 4315.1 | 4316.0 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 4316.6 | 4328.6 | 12.0 |
| 4705 | Vigilante Justice | 9 | completed | 4329.2 | 4354.1 | 24.9 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 4354.9 | 4355.5 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 4356.1 | 4462.9 | 106.8 |
| 5021 | Fire and Forget | 9 | completed | 4463.6 | 4474.1 | 10.5 |
| 4109 | Stop the Drilling | 9 | completed | 4476.7 | 4490.5 | 13.8 |
| 7022 | Herbal Remedy | 9 | completed | 4491.9 | 4599.4 | 107.6 |
| 7357 | Trials of a Matria | 9 | completed | 4600.9 | 4602.3 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 4602.9 | 4616.2 | 13.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 4616.8 | 4639.3 | 22.5 |
| 7025 | Sylvan Test of Heart | 9 | completed | 4639.9 | 4658.4 | 18.5 |
| 8759 | Crowning Ceremony | 9 | completed | 4659.9 | 4661.5 | 1.6 |
| 6998 | Gargantuan Tale | 9 | completed | 4662.7 | 4665.9 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 4666.5 | 4752.4 | 85.9 |
| 7000 | Rowsdower at Stake | 9 | completed | 4753.0 | 4759.0 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 4760.4 | 4770.8 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 4772.1 | 4803.5 | 31.4 |
| 7003 | Swapping Troubles | 9 | completed | 4804.6 | 4824.4 | 19.8 |
| 7004 | Biting Back | 9 | completed | 4825.9 | 4907.3 | 81.4 |
| 7005 | Risky Riches | 9 | completed | 4909.0 | 4936.7 | 27.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 4937.9 | 4940.0 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 4940.6 | 4941.3 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 4941.9 | 4960.9 | 19.0 |
| 6969 | Making Contact | 10 | completed | 4961.6 | 4975.0 | 13.4 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4975.6 | 5029.8 | 54.2 |
| 6970 | Follow the Data | 10 | completed | 5030.4 | 5047.6 | 17.2 |
| 6971 | A Taste of Augmentation | 10 | completed | 5048.2 | 5072.8 | 24.5 |
| 6972 | Caretaker Showdown | 10 | completed | 5073.4 | 5123.1 | 49.7 |
| 6973 | Careful Pickings | 10 | completed | 5124.1 | 5136.2 | 12.1 |
| 6975 | GOOPed! | 10 | accepted | 5137.0 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 5256.4 | 5256.9 | 0.6 |
| 8813 | In Memory | 10 | completed | 5259.1 | 5270.7 | 11.6 |
| 5034 | The Lurking Terror | 10 | completed | 5272.0 | 5306.9 | 35.0 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 5307.6 | 5310.6 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 5311.2 | 5426.1 | 114.9 |
| 4023 | Gallow's Departed | 9 | completed | 5426.7 | 5428.2 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 5428.9 | 5442.6 | 13.7 |
| 3915 | A Freebot Puzzle | 10 | completed | 5444.3 | 5459.5 | 15.3 |
| 4711 | Prohibition | 10 | completed | 5460.2 | 5512.1 | 51.9 |
| 3927 | The War On Slush | 10 | completed | 5531.9 | 5695.1 | 163.2 |
| 3925 | Slushed Away | 10 | completed | 5695.9 | 5875.3 | 179.4 |
| 8857 | Crushing the Crowes | 10 | completed | 5876.3 | 5877.0 | 0.7 |
| 4718 | Rummage for Clues | 10 | completed | 5878.0 | 5914.5 | 36.5 |
| 4294 | A Call to Arm | 11 | completed | 5934.8 | 5978.1 | 43.3 |
| 3939 | Alpha Strike | 11 | completed | 5978.9 | 6106.5 | 127.6 |
| 3930 | The Final Showdown | 11 | completed | 6108.7 | 6139.1 | 30.3 |
| 5425 | Gallow's Savior | 11 | completed | 6139.8 | 6141.0 | 1.1 |
| 4727 | Seeking Forster | 11 | completed | 6141.8 | 6166.5 | 24.7 |
| 5407 | Tracking the Trapper | 11 | completed | 6186.4 | 6247.2 | 60.8 |
| 3918 | Too Many Girrok! | 11 | completed | 6267.2 | 6455.7 | 188.5 |
| 4771 | Automated Demolition | 11 | completed | 6456.6 | 6477.1 | 20.5 |
| 5408 | A Grim Inquisition | 11 | completed | 6478.4 | 6667.9 | 189.5 |
| 4737 | Freedom at Any Cost | 11 | completed | 6668.8 | 6699.7 | 30.9 |
| 4741 | Breakout | 11 | completed | 6700.6 | 6751.0 | 50.4 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 6770.9 | 6946.1 | 175.2 |
| 4743 | Fiery Vengeance | 11 | completed | 6947.0 | 6957.8 | 10.7 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 6959.3 | 7051.6 | 92.3 |
| 7617 | Rockridge Rascals | 11 | completed | 7053.0 | 7073.1 | 20.1 |
| 7618 | Small But Effective | 11 | completed | 7073.9 | 7077.4 | 3.5 |
| 7627 | Cat Burglary | 11 | completed | 7078.2 | 7095.7 | 17.4 |
| 8842 | Invading Arachnids | 11 | completed | 7097.1 | 7211.2 | 114.2 |
| 8853 | Silk Prison | 11 | completed | 7212.1 | 7220.5 | 8.4 |
| 8816 | Unwinding Webs | 11 | completed | 7221.6 | 7298.0 | 76.4 |
| 7051 | Covert Communications | 11 | completed | 7299.0 | 7299.7 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 7300.5 | 7306.3 | 5.7 |
| 6982 | Reprogramming Interrogation | 11 | completed | 7307.1 | 7309.4 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 7310.2 | 7466.7 | 156.5 |
| 6984 | Divert Attention | 11 | completed | 7467.6 | 7480.4 | 12.8 |
| 6985 | Going Out with a Blast | 11 | completed | 7481.2 | 7491.6 | 10.4 |
| 6986 | Shoot for the Stars | 11 | completed | 7492.4 | 7495.5 | 3.1 |
| 6987 | Invasive Intelligence | 11 | completed | 7496.5 | 7515.8 | 19.3 |
| 6990 | Research and Development | 11 | completed | 7516.6 | 7696.2 | 179.5 |
| 6989 | Listen Like Shadows | 11 | completed | 7697.4 | 7720.4 | 23.0 |
| 8825 | Popping Spiders | 11 | completed | 7721.6 | 7728.4 | 6.8 |
| 6961 | A Meeting of Minds | 12 | completed | 7729.2 | 7731.2 | 2.0 |
| 6995 | Primal Extraction | 12 | accepted | 7732.1 |  |  |
| 6953 | Trespasser | 12 | completed | 7732.9 | 7735.0 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 7735.8 | 7964.2 | 228.4 |
| 6955 | Seeking the Source | 12 | completed | 7965.3 | 7976.5 | 11.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 7977.3 | 7979.8 | 2.4 |
| 6964 | Spilling Lifeblood | 12 | completed | 7980.6 | 8084.1 | 103.5 |
| 6959 | Horizon | 12 | completed | 8085.3 | 8094.5 | 9.1 |
| 6960 | Revealing the Source | 12 | completed | 8095.5 | 8098.1 | 2.6 |
| 6952 | Primal Blades | 12 | completed | 8098.9 | 8421.1 | 322.2 |
| 6978 | Auger Enhancements | 12 | completed | 8421.9 | 8438.7 | 16.7 |
| 6909 | Botched Negotiations | 12 | completed | 8439.5 | 8455.7 | 16.2 |
| 6979 | Godwood Ascension | 12 | completed | 8456.6 | 8529.6 | 73.0 |
| 6966 | Sapwork | 12 | completed | 8530.4 | 8619.9 | 89.5 |
| 6954 | Alchemy Hunt | 12 | completed | 8620.7 | 8925.8 | 305.0 |
| 7028 | Surf's Way Up | 12 | completed | 8926.6 | 8932.9 | 6.3 |
| 7027 | Data Mining | 12 | accepted | 8933.8 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 8942.4 | 8964.4 | 22.1 |
| 6963 | Indigenous Mapping | 12 | completed | 8965.3 | 8970.2 | 5.0 |
| 9073 | Protective Weaves | 12 | completed | 8971.5 | 8979.7 | 8.1 |
| 4830 | Dangerous Science | 12 | completed | 8981.1 | 8982.2 | 1.1 |
| 4978 | Coming in Hot! | 12 | completed | 8983.1 | 8985.4 | 2.4 |
| 4856 | The Best Offense | 12 | completed | 8986.3 | 9200.5 | 214.2 |
| 4842 | Power Surge | 12 | completed | 9201.3 | 9206.0 | 4.7 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 9206.8 | 9212.0 | 5.1 |
| 5465 | Shields Up | 12 | completed | 9213.8 | 9240.7 | 26.9 |
| 4989 | Clear a Path to Belle | 12 | completed | 9242.3 | 9368.9 | 126.6 |
| 5469 | Scientific Sampling | 12 | completed | 9369.7 | 9593.9 | 224.2 |
| 4826 | Power Struggle  | 12 | completed | 9594.8 | 9595.9 | 1.1 |
| 4984 | Death from Above | 12 | completed | 9596.8 | 9611.9 | 15.1 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| no_heal | 4 |  |  | no healing ability in the action set [19102, 19019, 19022, 28756, 19136] |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6672 Greenbough Guardian | the objective didn't advance in three tries | activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6665 Vegging Out | the objective didn't advance in three tries | kill [30925]; objective text: "Defeat the $(creature=30925)"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| spell_not_known | 3 | 6975  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 69964 (base 47040): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 0/10 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 7027 Data Mining | the objective didn't advance in three tries | location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Hit Colors at the right time"; progress 16/30 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 238
- action_set_updates: 6
- activations: 384
- amps_taken: 8
- bags_equipped: 1
- bags_full: 214
- cast_refused_0x33: 335
- cast_refused_0xB6: 448
- cast_refused_0xD: 8
- cast_refused_0xF: 5
- casts: 4946
- client_packets_received: 229345
- combat_log_entries: 6807
- csi_answered: 36
- deaths: 13
- equipped_upgrades: 19
- events_not_started: 1
- fight_notes: 8
- fight_seconds: 4770
- fight_secs_died: 32
- fight_secs_futile: 80
- fight_secs_killed: 4658
- fights_died: 3
- fights_futile: 5
- fights_killed: 338
- fights_unfinished: 8
- group_quests_skipped: 10
- heals_cast: 70
- holdouts_ended: 3
- holocrypt_wakes: 6
- item_uses: 15
- items_discarded: 226
- items_sold: 76
- junk_deleted: 180
- kills: 338
- loot_granted: 716
- loot_offered: 733
- objective_attempts: 367
- path_missions_tried: 3
- quest_abilities_granted: 27
- quest_abilities_removed: 13
- quest_ability_casts: 26
- quests_completed: 195
- repairs: 1
- rest_heals: 244
- retreats: 7
- server_warnings_by_tag: {'Ability': 238, 'Challenge': 23, 'Inventory': 1, 'Terrain': 3}
- shields_cast: 60
- spells_started: 11070
- teleports: 92
- time_combat_s: 5019
- time_dialog_s: 124
- time_housekeeping_s: 97
- time_loot_s: 277
- time_overhead_s: 381
- time_pump_s: 9480
- time_recover_s: 1944
- time_side_s: 40
- time_stuck_s: 57
- time_travel_s: 380
- time_using_s: 1349
- training_room_entries: 2
- turn_in_room_made: 2
- vacuums: 336
- xp_kill: 27743
- xp_kill_events: 355
- xp_other: 2514
- xp_quest: 69719
- xp_rest_bonus: 0
- zone_changes: 397
