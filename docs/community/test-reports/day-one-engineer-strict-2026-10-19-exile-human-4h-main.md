# Day one: engineer (Exile), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `cfbf50ec` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 14460.5 s (budget 14400 s) |
| Quests | 193 completed of 211 attempted |
| Deaths | 39 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.2 |
| 4 | 314.9 |
| 5 | 539.8 |
| 6 | 697.8 |
| 7 | 1493.0 |
| 8 | 1761.3 |
| 9 | 2488.5 |
| 10 | 3400.2 |
| 11 | 3967.6 |
| 12 | 4542.9 |
| 13 | 7835.5 |
| 14 | 11614.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.5 | 127.3 | 118.7 |
| 3667 | The Tower | 3 | completed | 127.8 | 129.8 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 130.3 | 183.0 | 52.7 |
| 8961 | Wreckage Refuge | 3 | completed | 184.0 | 184.5 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 185.4 | 185.9 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 186.8 | 187.4 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 188.2 | 188.8 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 189.4 | 314.9 | 125.5 |
| 3741 | Scattered Supplies | 4 | completed | 315.6 | 324.2 | 8.6 |
| 3886 | Fiery Distraction | 4 | completed | 324.7 | 331.1 | 6.4 |
| 3797 | Securing the Area | 4 | completed | 331.8 | 401.0 | 69.2 |
| 4526 | Spatial Anomaly | 4 | completed | 401.7 | 403.7 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 404.6 | 409.5 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 410.4 | 411.0 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 412.0 | 412.5 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 413.2 | 576.2 | 163.0 |
| 3963 | More Important Than Revenge | 5 | completed | 576.8 | 579.5 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 580.4 | 584.9 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 585.7 | 586.3 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 587.3 | 588.3 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 588.9 | 670.7 | 81.8 |
| 9153 | A Widow's Closure | 4 | completed | 672.0 | 672.5 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 673.8 | 691.0 | 17.3 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 691.6 | 692.2 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 692.8 | 697.8 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 698.4 |  |  |
| 5317 | An Eye for the Color | 6 | completed | 1254.1 | 1254.9 | 0.8 |
| 8953 | The Algoroc Accord | 6 | completed | 1255.7 | 1256.4 | 0.7 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1256.9 | 1283.0 | 26.0 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1283.6 | 1296.8 | 13.2 |
| 10070 | Support Training: Tanking | 6 | accepted | 1297.4 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1318.9 | 1324.1 | 5.2 |
| 6680 | Nature's Nightlight | 6 | completed | 1326.8 | 1331.3 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1332.3 | 1337.9 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1338.8 | 1554.3 | 215.5 |
| 6679 | Flower Brigade | 6 | completed | 1342.3 | 1464.5 | 122.1 |
| 6674 | Catch and Release | 6 | completed | 1465.5 | 1485.6 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1486.2 | 1493.0 | 6.8 |
| 6671 | A Fiery Escape | 6 | completed | 1493.7 | 1501.7 | 7.9 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1502.4 | 1540.8 | 38.4 |
| 6672 | Greenbough Guardian | 6 | completed | 1541.4 | 1546.8 | 5.4 |
| 6673 | Firefighting | 6 | completed | 1547.4 | 1553.2 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 1555.5 | 1563.1 | 7.6 |
| 6677 | Restoring the Balance | 6 | completed | 1564.3 | 1593.0 | 28.7 |
| 6678 | Dear to My Heart | 6 | completed | 1594.0 | 1595.8 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1597.0 | 1601.7 | 4.7 |
| 4544 | Sweep and Clear | 6 | completed | 1602.3 | 1610.2 | 7.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1610.9 | 1615.6 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1616.8 | 1618.0 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1618.7 | 1619.7 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1620.3 | 1625.4 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1626.0 | 1648.5 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1649.1 | 1689.8 | 40.7 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1690.7 | 1697.8 | 7.1 |
| 4536 | Yeti Extermination | 7 | completed | 1698.4 | 1754.5 | 56.2 |
| 4946 | Dragged Off.... | 7 | completed | 1755.2 | 1761.3 | 6.2 |
| 3792 | Trapped | 7 | completed | 1762.5 | 1789.0 | 26.5 |
| 4951 | Weapons of War | 7 | completed | 1790.2 | 3004.9 | 1214.7 |
| 6619 | The Watcher's Way | 7 | completed | 1793.9 | 1797.5 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1798.1 | 1810.5 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 1811.1 | 1896.9 | 85.8 |
| 6621 | Tools of the Trade | 7 | completed | 1897.5 | 1904.5 | 6.9 |
| 6625 | Flush the Ambush | 7 | completed | 1905.4 | 1999.4 | 94.0 |
| 6624 | Composing a Toxoid | 7 | completed | 2000.0 | 2123.9 | 124.0 |
| 6623 | Stitched Together | 7 | completed | 2125.3 | 2136.6 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 2138.3 | 2157.5 | 19.2 |
| 6629 | Watcher's Warning | 7 | completed | 2158.1 | 2220.4 | 62.3 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2221.3 | 2221.9 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2223.1 | 2242.3 | 19.3 |
| 6797 | Tampered Signals | 8 | completed | 2242.9 | 2247.4 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2248.0 | 2261.5 | 13.5 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted | 2262.4 |  |  |
| 6660 | Information Extraction | 8 | completed | 2477.1 | 2488.5 | 11.4 |
| 6661 | Moodie Necropsy | 8 | completed | 2489.2 | 2499.2 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2499.8 | 2509.2 | 9.3 |
| 6663 | Relic Calling | 8 | completed | 2509.7 | 2529.3 | 19.6 |
| 6668 | Science Lesson | 8 | completed | 2529.9 | 2535.6 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 2536.2 | 2559.2 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2560.1 | 2562.9 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2563.5 |  |  |
| 6665 | Vegging Out | 8 | completed | 2645.3 | 2675.8 | 30.5 |
| 6659 | A Visit to the Doctor | 8 | completed | 2676.8 | 2678.0 | 1.2 |
| 4971 | Marooned | 8 | completed | 2679.2 | 2681.0 | 1.8 |
| 5284 | Mining Opportunity | 8 | completed | 2681.9 | 2682.5 | 0.6 |
| 3786 | Technical Difficulties | 8 | accepted | 2683.5 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 2704.1 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | accepted | 2708.1 |  |  |
| 3771 | Disturbing Data | 8 | completed | 2905.4 | 2911.7 | 6.2 |
| 4952 | DRED Reckoning | 8 | completed | 2912.3 | 2937.5 | 25.3 |
| 3785 | Unwelcome Guests | 8 | completed | 2938.1 | 3004.3 | 66.2 |
| 3765 | He's the Brains | 8 | completed | 3005.5 | 3063.2 | 57.7 |
| 3766 | They're Back! | 8 | accepted | 3063.8 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3064.8 | 3195.5 | 130.7 |
| 3782 | Dead Silence | 8 | completed | 3196.5 | 3198.4 | 1.9 |
| 4714 | Miner Savior | 9 | completed | 3199.4 | 3278.2 | 78.8 |
| 5024 | Rotten Roan | 9 | completed | 3278.8 | 3283.7 | 4.9 |
| 3912 | Roan Killers | 9 | completed | 3284.3 | 3401.2 | 116.9 |
| 4764 | A Noble Deed | 9 | completed | 3401.9 | 3403.7 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3404.3 | 3404.8 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3405.5 | 3406.2 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3406.8 | 3410.6 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 3411.2 | 3412.1 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3412.7 | 3417.8 | 5.1 |
| 4705 | Vigilante Justice | 9 | completed | 3418.4 | 3437.7 | 19.3 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3438.5 | 3439.1 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3439.7 | 3582.2 | 142.6 |
| 5021 | Fire and Forget | 9 | completed | 3582.9 | 3587.4 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 3588.6 | 3593.4 | 4.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted | 3594.6 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 3798.7 | 3801.8 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 3802.4 | 3862.4 | 60.0 |
| 7000 | Rowsdower at Stake | 9 | completed | 3863.0 | 3869.0 | 6.1 |
| 7002 | Breaking Free | 9 | completed | 3869.6 | 3880.0 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 3881.0 | 3883.2 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 3884.3 | 3893.1 | 8.8 |
| 7004 | Biting Back | 9 | completed | 3893.7 | 3968.6 | 74.9 |
| 7005 | Risky Riches | 9 | completed | 3969.5 | 3981.2 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 3982.4 | 3984.6 | 2.1 |
| 7022 | Herbal Remedy | 9 | completed | 3985.2 | 4042.1 | 56.9 |
| 7357 | Trials of a Matria | 9 | completed | 4042.7 | 4044.0 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 4044.7 | 4057.8 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 4058.5 | 4073.2 | 14.7 |
| 7025 | Sylvan Test of Heart | 9 | completed | 4073.8 | 4092.3 | 18.5 |
| 8759 | Crowning Ceremony | 9 | completed | 4092.9 | 4094.6 | 1.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4095.2 | 4095.8 | 0.6 |
| 7590 | Meet the Explorers Union | 10 | completed | 4096.7 | 4097.5 | 0.8 |
| 6968 | Gather the Crew | 10 | completed | 4098.2 | 4111.2 | 13.0 |
| 6969 | Making Contact | 10 | completed | 4111.8 | 4121.8 | 10.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4122.4 | 4191.3 | 68.9 |
| 6970 | Follow the Data | 10 | completed | 4191.9 | 4204.4 | 12.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 4205.0 | 4213.5 | 8.5 |
| 6972 | Caretaker Showdown | 10 | completed | 4214.2 | 4221.9 | 7.7 |
| 8813 | In Memory | 10 | completed | 4223.1 | 4228.7 | 5.6 |
| 6975 | GOOPed! | 10 | completed | 4230.0 | 4390.8 | 160.8 |
| 6973 | Careful Pickings | 10 | completed | 4392.0 | 4399.1 | 7.1 |
| 5034 | The Lurking Terror | 10 | completed | 4400.3 | 4421.5 | 21.2 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4422.1 | 4425.1 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 4425.8 | 4540.7 | 114.9 |
| 4023 | Gallow's Departed | 9 | completed | 4541.3 | 4542.8 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 4543.7 | 4551.7 | 8.0 |
| 9798 | [Dungeon] Academic Excellence | 10 | accepted | 4552.5 |  |  |
| 3915 | A Freebot Puzzle | 10 | accepted | 4632.2 |  |  |
| 3927 | The War On Slush | 10 | completed | 4706.5 | 4715.7 | 9.1 |
| 3925 | Slushed Away | 10 | completed | 4716.5 | 5362.9 | 646.4 |
| 8857 | Crushing the Crowes | 10 | completed | 5363.7 | 5364.4 | 0.7 |
| 4711 | Prohibition | 10 | completed | 5365.4 | 5371.5 | 6.1 |
| 4718 | Rummage for Clues | 10 | completed | 5372.6 | 5382.4 | 9.8 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | accepted | 5383.5 |  |  |
| 4294 | A Call to Arm | 11 | completed | 5548.8 | 5552.0 | 3.2 |
| 3939 | Alpha Strike | 11 | completed | 5552.8 | 5573.0 | 20.2 |
| 3930 | The Final Showdown | 11 | completed | 5573.8 | 5619.1 | 45.3 |
| 5425 | Gallow's Savior | 11 | completed | 5638.9 | 5659.0 | 20.1 |
| 4727 | Seeking Forster | 11 | completed | 5678.9 | 5741.2 | 62.3 |
| 5407 | Tracking the Trapper | 11 | completed | 5742.0 | 5745.8 | 3.8 |
| 3918 | Too Many Girrok! | 11 | completed | 5746.8 | 6295.6 | 548.8 |
| 4771 | Automated Demolition | 11 | completed | 6315.5 | 6336.9 | 21.4 |
| 5408 | A Grim Inquisition | 11 | completed | 6338.1 | 6783.2 | 445.1 |
| 4737 | Freedom at Any Cost | 11 | completed | 6803.1 | 6847.1 | 44.0 |
| 4741 | Breakout | 11 | completed | 6847.9 | 6900.4 | 52.5 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 6901.3 | 7473.1 | 571.8 |
| 4743 | Fiery Vengeance | 11 | accepted | 7493.0 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 7559.3 | 7782.4 | 223.1 |
| 7617 | Rockridge Rascals | 11 | completed | 7802.8 | 7855.4 | 52.5 |
| 7618 | Small But Effective | 11 | completed | 7875.2 | 7916.7 | 41.5 |
| 7627 | Cat Burglary | 11 | completed | 7936.6 | 7982.1 | 45.4 |
| 8842 | Invading Arachnids | 11 | completed | 8002.5 | 8391.3 | 388.9 |
| 8853 | Silk Prison | 11 | completed | 8392.2 | 8400.6 | 8.4 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | accepted | 8401.5 |  |  |
| 8825 | Popping Spiders | 11 | completed | 8523.8 | 8569.6 | 45.8 |
| 8816 | Unwinding Webs | 11 | completed | 8589.4 | 8652.2 | 62.8 |
| 7051 | Covert Communications | 11 | completed | 8672.1 | 8691.9 | 19.7 |
| 6981 | Ghost Intel | 11 | completed | 8711.7 | 8774.5 | 62.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 8794.3 | 8834.6 | 40.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 8855.3 | 9515.5 | 660.2 |
| 6984 | Divert Attention | 11 | completed | 9535.3 | 9614.7 | 79.4 |
| 6985 | Going Out with a Blast | 11 | completed | 9615.5 | 9622.9 | 7.4 |
| 6986 | Shoot for the Stars | 11 | completed | 9623.7 | 9626.8 | 3.1 |
| 6987 | Invasive Intelligence | 11 | completed | 9627.7 | 9647.3 | 19.6 |
| 6990 | Research and Development | 11 | completed | 9648.1 | 9816.3 | 168.2 |
| 6989 | Listen Like Shadows | 11 | completed | 9836.4 | 9916.9 | 80.6 |
| 6961 | A Meeting of Minds | 12 | completed | 9918.2 | 9920.2 | 2.0 |
| 6995 | Primal Extraction | 12 | accepted | 9921.0 |  |  |
| 6953 | Trespasser | 12 | completed | 9921.9 | 9923.9 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 9924.8 | 10479.1 | 554.3 |
| 6955 | Seeking the Source | 12 | completed | 10480.3 | 10485.4 | 5.1 |
| 6956 | The Lifeblood Pool | 12 | completed | 10486.2 | 10488.7 | 2.4 |
| 6964 | Spilling Lifeblood | 12 | completed | 10489.5 | 11055.2 | 565.7 |
| 6959 | Horizon | 12 | completed | 11075.4 | 11196.7 | 121.3 |
| 6960 | Revealing the Source | 12 | completed | 11216.6 | 11257.1 | 40.6 |
| 6952 | Primal Blades | 12 | completed | 11277.0 | 11618.3 | 341.3 |
| 6978 | Auger Enhancements | 12 | accepted | 11619.2 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 11644.1 | 11651.2 | 7.0 |
| 6963 | Indigenous Mapping | 12 | completed | 11652.0 | 11656.9 | 4.9 |
| 7028 | Surf's Way Up | 12 | completed | 11658.0 | 11664.3 | 6.2 |
| 7027 | Data Mining | 12 | completed | 11665.1 | 11682.4 | 17.3 |
| 6909 | Botched Negotiations | 12 | completed | 11673.4 | 11681.7 | 8.2 |
| 6966 | Sapwork | 12 | completed | 11683.3 | 11690.7 | 7.5 |
| 6954 | Alchemy Hunt | 12 | completed | 11691.6 | 11818.7 | 127.1 |
| 4830 | Dangerous Science | 12 | completed | 11820.2 | 11821.3 | 1.1 |
| 4978 | Coming in Hot! | 12 | completed | 11822.1 | 11824.5 | 2.4 |
| 4856 | The Best Offense | 12 | completed | 11825.3 | 12713.2 | 887.9 |
| 4842 | Power Surge | 12 | completed | 12733.2 | 12814.1 | 80.9 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 12834.1 | 12877.1 | 43.0 |
| 5465 | Shields Up | 12 | completed | 12897.1 | 12946.2 | 49.1 |
| 4989 | Clear a Path to Belle | 12 | completed | 12947.0 | 13332.9 | 385.8 |
| 5469 | Scientific Sampling | 12 | completed | 13352.8 | 13857.8 | 505.0 |
| 7635 | Augmentation Case Study | 12 | completed | 13858.7 | 13867.4 | 8.8 |
| 4826 | Power Struggle  | 12 | completed | 13868.3 | 13869.4 | 1.1 |
| 4984 | Death from Above | 12 | completed | 13870.3 | 13885.4 | 15.1 |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | accepted | 13886.6 |  |  |
| 5318 | Grafted Gronyx | 12 | accepted | 14036.5 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (187 s last) |  |
| teleport_failed | 1 | 10070  | a GM teleport was refused | interacting with teleporter 71124 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10070  | a creature the quest needs has no spawn in the world data | no spawn of [70975] ("Holo-Assailant") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | activate [70975]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| quest_item_missing | 11 |  |  | the quest's item 12635 is not in the bags, so the unit 20795 cannot be used |  |
| quest_item_missing | 22 |  |  | the quest's item 12635 is not in the bags, so the unit 20794 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12635 is not in the bags, so the unit 13636 cannot be used |  |
| quest_item_missing | 27 |  |  | the quest's item 12635 is not in the bags, so the unit 20797 cannot be used |  |
| quest_item_missing | 1 |  |  | the quest's item 12635 is not in the bags, so the unit 61548 cannot be used |  |
| quest_item_missing | 4 |  |  | the quest's item 12635 is not in the bags, so the unit 20798 cannot be used |  |
| quest_item_missing | 7 |  |  | the quest's item 12635 is not in the bags, so the unit 20796 cannot be used |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | the objective didn't advance in three tries | kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3786 Technical Difficulties | the objective didn't advance in three tries | activate [16680]; objective text: "Destroy $(creature=16680)"; progress 3/4 after 3 attempts (4 s last) |  |
| quest_item_missing | 29 |  |  | the quest's item 6938 is not in the bags, so the unit 20795 cannot be used |  |
| quest_item_missing | 41 |  |  | the quest's item 6938 is not in the bags, so the unit 20794 cannot be used |  |
| quest_item_missing | 5 |  |  | the quest's item 6938 is not in the bags, so the unit 20798 cannot be used |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 3889 WANTED: Demonclaw [GROUP 2+] | the objective didn't advance in three tries | kill [13639]; objective text: "Find and kill $(creature=13639)"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | the objective didn't advance in three tries | kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 9798 [Dungeon] Academic Excellence | the objective didn't advance in three tries | kill [67944]; objective text: "Complete the Protogames Academy"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3915 A Freebot Puzzle | the objective didn't advance in three tries | {:spell, 25306, []}; objective text: "Rebuild Helix"; progress 0/1 after 3 attempts (2 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 3913 WANTED: Blackpaw [GROUP 2+] | the objective didn't advance in three tries | kill [13803]; objective text: "Kill $(creature=13803)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 4 |  |  | the quest's item 12452 is not in the bags, so the unit 17581 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12444 is not in the bags, so the unit 17397 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12444 is not in the bags, so the unit 17399 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12444 is not in the bags, so the unit 17398 cannot be used |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7108 WANTED: Darkbite [GROUP 2+] | the objective didn't advance in three tries | kill [33850]; objective text: "Kill $(creature=33850)"; progress 0/1 after 3 attempts (0 s last) |  |
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld or ServerLoadingScreen for world 51 {2396.261, -920.5208, -2524.205}; server said [""] |  |
| objective_stuck | 1 | 6978 Auger Enhancements | the objective didn't advance in three tries | activate [52860]; objective text: "Upgrade the $m(creature=52860)"; progress 3/4 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 7027 Data Mining | the objective didn't advance in three tries | location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Hit Colors at the right time"; progress 16/30 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4973 WANTED: The Dredger [GROUP 2+] | the objective didn't advance in three tries | kill [18630]; objective text: "Kill the Dredger"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 19
- action_set_in_combat: 286
- action_set_updates: 6
- activations: 448
- amps_taken: 8
- bags_full: 324
- cast_refused_0x33: 52
- cast_refused_0xD: 95
- cast_refused_0xF: 10
- casts: 3541
- client_packets_received: 323282
- combat_log_entries: 12924
- creatures_avoided: 8
- csi_answered: 37
- deaths: 39
- equipped_upgrades: 7
- fight_notes: 32
- fight_seconds: 4253
- fight_secs_died: 572
- fight_secs_killed: 3561
- fight_secs_timeout: 120
- fights_died: 30
- fights_killed: 362
- fights_timeout: 2
- fights_unfinished: 32
- holocrypt_wakes: 30
- junk_deleted: 18
- kills: 362
- loot_granted: 712
- loot_offered: 725
- objective_attempts: 436
- quest_abilities_granted: 66
- quest_abilities_removed: 14
- quest_ability_casts: 38
- quests_completed: 193
- repairs: 8
- repairs_refused: 3
- retreats: 37
- server_warnings_by_tag: {'Ability': 305, 'Challenge': 21, 'Instance': 1, 'Repair': 3, 'Terrain': 1}
- spells_started: 14958
- teleports: 160
- time_combat_s: 4419
- time_dialog_s: 127
- time_housekeeping_s: 57
- time_loot_s: 336
- time_overhead_s: 271
- time_pump_s: 14159
- time_recover_s: 7929
- time_stuck_s: 1523
- time_travel_s: 575
- time_using_s: 746
- vacuums: 314
- xp_kill: 28442
- xp_kill_events: 389
- xp_other: 2063
- xp_quest: 68606
- xp_rest_bonus: 0
- zone_changes: 451
