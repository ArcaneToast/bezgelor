# Day one: stalker (Exile), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `9aae214e` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 7523.8 s (budget 14400 s) |
| Quests | 189 completed of 199 attempted |
| Deaths | 11 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.4 |
| 4 | 384.1 |
| 5 | 646.7 |
| 6 | 768.5 |
| 7 | 1443.7 |
| 8 | 1741.3 |
| 9 | 2687.8 |
| 10 | 3488.2 |
| 11 | 3905.3 |
| 12 | 4457.3 |
| 13 | 5507.4 |
| 14 | 6539.4 |
| 15 | 7523.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 7.5 | 140.5 | 133.0 |
| 3667 | The Tower | 3 | completed | 141.2 | 143.2 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 143.8 | 211.2 | 67.4 |
| 8961 | Wreckage Refuge | 3 | completed | 212.0 | 212.6 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 213.4 | 213.9 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 214.9 | 215.4 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 216.3 | 216.8 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 217.4 | 384.1 | 166.7 |
| 3741 | Scattered Supplies | 4 | completed | 384.8 | 393.4 | 8.6 |
| 3886 | Fiery Distraction | 4 | completed | 393.9 | 400.2 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 400.8 | 502.9 | 102.2 |
| 4526 | Spatial Anomaly | 4 | completed | 503.7 | 505.7 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 506.5 | 511.5 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 512.3 | 512.9 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 513.9 | 514.4 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 515.1 | 662.9 | 147.8 |
| 3963 | More Important Than Revenge | 5 | completed | 663.5 | 666.3 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 667.0 | 671.5 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 672.3 | 672.9 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 673.9 | 674.9 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 675.4 | 746.8 | 71.4 |
| 9153 | A Widow's Closure | 4 | completed | 748.0 | 748.6 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 749.8 | 761.6 | 11.8 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 762.2 | 762.9 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 763.5 | 768.5 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 769.1 |  |  |
| 4544 | Sweep and Clear | 6 | completed | 1171.1 | 1179.0 | 7.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1179.6 | 1185.1 | 5.5 |
| 6680 | Nature's Nightlight | 6 | completed | 1187.8 | 1192.2 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1193.2 | 1198.9 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1199.8 | 1457.6 | 257.9 |
| 6679 | Flower Brigade | 6 | completed | 1203.3 | 1351.5 | 148.2 |
| 6674 | Catch and Release | 6 | completed | 1352.5 | 1372.7 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1373.3 | 1380.0 | 6.8 |
| 6671 | A Fiery Escape | 6 | completed | 1380.6 | 1388.6 | 7.9 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1389.2 | 1443.7 | 54.5 |
| 6672 | Greenbough Guardian | 6 | completed | 1444.4 | 1449.9 | 5.4 |
| 6673 | Firefighting | 6 | completed | 1450.5 | 1456.4 | 6.0 |
| 6805 | Journey to Woodhaven | 6 | completed | 1458.8 | 1466.4 | 7.5 |
| 10071 | Support Training: Tanking | 6 | completed | 1467.6 | 1485.4 | 17.9 |
| 6677 | Restoring the Balance | 6 | completed | 1486.0 | 1514.8 | 28.7 |
| 6678 | Dear to My Heart | 6 | completed | 1515.9 | 1517.7 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1518.9 | 1523.7 | 4.7 |
| 8953 | The Algoroc Accord | 6 | completed | 1524.3 | 1525.0 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1525.6 | 1548.5 | 22.9 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1549.1 | 1562.4 | 13.3 |
| 5317 | An Eye for the Color | 6 | completed | 1563.2 | 1564.1 | 0.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1564.8 | 1569.6 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1570.8 | 1572.0 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1572.7 | 1573.8 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1574.4 | 1579.6 | 5.2 |
| 4528 | Bots Can't Swim | 7 | completed | 1580.3 | 1602.9 | 22.6 |
| 4527 | Irradiated Creatures | 7 | completed | 1603.5 | 1676.4 | 72.9 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1677.2 | 1684.3 | 7.1 |
| 4536 | Yeti Extermination | 7 | completed | 1684.9 | 1741.3 | 56.4 |
| 4946 | Dragged Off.... | 7 | completed | 1742.0 | 1748.1 | 6.2 |
| 3792 | Trapped | 7 | completed | 1749.3 | 1825.8 | 76.4 |
| 4951 | Weapons of War | 7 | completed | 1827.1 | 2969.5 | 1142.4 |
| 6619 | The Watcher's Way | 7 | completed | 1828.4 | 1832.0 | 3.7 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1832.6 | 1845.2 | 12.6 |
| 6620 | Predators and Prey | 7 | completed | 1845.8 | 1974.8 | 129.0 |
| 6621 | Tools of the Trade | 7 | completed | 1975.4 | 1982.4 | 7.0 |
| 6625 | Flush the Ambush | 7 | accepted | 1983.3 |  |  |
| 6623 | Stitched Together | 7 | completed | 2083.7 | 2095.1 | 11.4 |
| 6624 | Composing a Toxoid | 7 | completed | 2095.7 | 2344.3 | 248.6 |
| 6628 | A Heralded Horn | 7 | completed | 2365.0 | 2405.8 | 40.8 |
| 6629 | Watcher's Warning | 7 | completed | 2406.5 | 2559.6 | 153.1 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2560.6 | 2561.2 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2562.4 | 2617.5 | 55.1 |
| 6797 | Tampered Signals | 8 | completed | 2618.1 | 2622.6 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2623.2 | 2663.3 | 40.1 |
| 6659 | A Visit to the Doctor | 8 | completed | 2664.2 | 2665.4 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2666.0 | 2677.2 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2677.8 | 2687.8 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2688.6 | 2698.5 | 9.9 |
| 6663 | Relic Calling | 8 | completed | 2699.3 | 2714.9 | 15.6 |
| 6668 | Science Lesson | 8 | completed | 2715.5 | 2721.2 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 2721.8 | 2744.9 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2745.8 | 2748.7 | 2.9 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2749.4 |  |  |
| 6665 | Vegging Out | 8 | completed | 2823.8 | 2849.4 | 25.6 |
| 4971 | Marooned | 8 | completed | 2850.6 | 2852.4 | 1.8 |
| 3786 | Technical Difficulties | 8 | completed | 2869.6 | 2876.1 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 2876.7 | 2893.6 | 16.9 |
| 3785 | Unwelcome Guests | 8 | completed | 2894.2 | 2968.9 | 74.7 |
| 3765 | He's the Brains | 8 | completed | 2970.1 | 3013.5 | 43.4 |
| 3766 | They're Back! | 8 | accepted | 3014.1 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 3015.0 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3015.9 | 3113.7 | 97.8 |
| 3782 | Dead Silence | 8 | completed | 3114.7 | 3116.6 | 1.9 |
| 3771 | Disturbing Data | 8 | completed | 3117.6 | 3142.9 | 25.3 |
| 4714 | Miner Savior | 9 | completed | 3162.9 | 3268.5 | 105.6 |
| 5024 | Rotten Roan | 9 | completed | 3269.1 | 3274.0 | 4.9 |
| 3912 | Roan Killers | 9 | completed | 3274.6 | 3489.2 | 214.5 |
| 4764 | A Noble Deed | 9 | completed | 3489.8 | 3491.6 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3492.2 | 3492.8 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3493.4 | 3494.2 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3494.8 | 3498.5 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 3499.1 | 3500.0 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3500.6 | 3505.8 | 5.1 |
| 4705 | Vigilante Justice | 9 | completed | 3506.4 | 3549.8 | 43.5 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3550.7 | 3551.2 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3551.8 | 3658.3 | 106.5 |
| 5021 | Fire and Forget | 9 | completed | 3659.0 | 3663.5 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 3664.7 | 3669.5 | 4.8 |
| 7022 | Herbal Remedy | 9 | completed | 3670.7 | 3727.9 | 57.1 |
| 7357 | Trials of a Matria | 9 | completed | 3728.5 | 3729.8 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3730.4 | 3743.8 | 13.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3744.4 | 3759.4 | 15.0 |
| 7025 | Sylvan Test of Heart | 9 | completed | 3760.0 | 3799.5 | 39.5 |
| 8759 | Crowning Ceremony | 9 | completed | 3800.1 | 3801.8 | 1.7 |
| 6998 | Gargantuan Tale | 9 | completed | 3803.0 | 3806.2 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 3806.8 | 3905.3 | 98.5 |
| 7000 | Rowsdower at Stake | 9 | completed | 3906.1 | 3912.1 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 3912.7 | 3922.8 | 10.1 |
| 7055 | Wayfarer's Passage | 9 | completed | 3923.8 | 3926.1 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 3927.1 | 3936.0 | 8.8 |
| 7004 | Biting Back | 9 | completed | 3936.6 | 4004.7 | 68.0 |
| 7005 | Risky Riches | 9 | completed | 4005.6 | 4017.3 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 4018.5 | 4020.6 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 4021.2 | 4021.8 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 4022.4 | 4035.5 | 13.0 |
| 6969 | Making Contact | 10 | completed | 4036.1 | 4046.1 | 10.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4046.7 | 4106.8 | 60.1 |
| 6970 | Follow the Data | 10 | completed | 4107.5 | 4120.0 | 12.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 4120.6 | 4129.2 | 8.5 |
| 6972 | Caretaker Showdown | 10 | completed | 4129.8 | 4137.6 | 7.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4138.3 | 4138.9 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 4140.1 | 4256.2 | 116.1 |
| 8813 | In Memory | 10 | completed | 4257.4 | 4263.1 | 5.6 |
| 5034 | The Lurking Terror | 10 | completed | 4264.3 | 4302.3 | 38.0 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4302.9 | 4305.9 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 4306.5 | 4446.9 | 140.3 |
| 4023 | Gallow's Departed | 9 | completed | 4447.5 | 4449.0 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 4449.7 | 4457.3 | 7.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 4458.3 | 4467.0 | 8.6 |
| 4711 | Prohibition | 10 | completed | 4467.8 | 4492.9 | 25.1 |
| 3927 | The War On Slush | 10 | completed | 4512.8 | 4538.8 | 26.0 |
| 3925 | Slushed Away | 10 | completed | 4539.4 | 4852.4 | 312.9 |
| 8857 | Crushing the Crowes | 10 | completed | 4853.0 | 4853.6 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 4854.5 | 4883.0 | 28.6 |
| 6973 | Careful Pickings | 10 | completed | 4884.3 | 4891.4 | 7.1 |
| 8825 | Popping Spiders | 11 | completed | 4892.3 | 4898.8 | 6.5 |
| 8816 | Unwinding Webs | 11 | completed | 4899.4 | 4904.7 | 5.3 |
| 8842 | Invading Arachnids | 11 | completed | 4905.5 | 4986.7 | 81.2 |
| 8853 | Silk Prison | 11 | completed | 4987.3 | 4995.4 | 8.1 |
| 7051 | Covert Communications | 11 | completed | 4996.2 | 4996.8 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 4997.4 | 5002.8 | 5.4 |
| 6982 | Reprogramming Interrogation | 11 | completed | 5003.4 | 5005.4 | 2.0 |
| 6983 | Sum Zero Aggressor | 11 | completed | 5006.8 | 5166.7 | 159.9 |
| 6984 | Divert Attention | 11 | completed | 5167.4 | 5173.7 | 6.4 |
| 6985 | Going Out with a Blast | 11 | completed | 5174.4 | 5181.1 | 6.8 |
| 6986 | Shoot for the Stars | 11 | completed | 5181.7 | 5184.6 | 2.9 |
| 6987 | Invasive Intelligence | 11 | accepted | 5185.3 |  |  |
| 6990 | Research and Development | 11 | completed | 5199.0 | 5307.5 | 108.5 |
| 6989 | Listen Like Shadows | 11 | completed | 5308.4 | 5316.1 | 7.6 |
| 7617 | Rockridge Rascals | 11 | completed | 5317.3 | 5403.1 | 85.7 |
| 7618 | Small But Effective | 11 | completed | 5403.7 | 5406.9 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 5407.6 | 5414.7 | 7.1 |
| 5408 | A Grim Inquisition | 11 | completed | 5415.7 | 5526.8 | 111.1 |
| 4737 | Freedom at Any Cost | 11 | completed | 5527.5 | 5533.0 | 5.5 |
| 4741 | Breakout | 11 | completed | 5533.7 | 5545.6 | 11.9 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 5546.3 | 5665.5 | 119.2 |
| 4743 | Fiery Vengeance | 11 | accepted | 5666.4 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 5667.4 | 5759.9 | 92.4 |
| 4294 | A Call to Arm | 11 | completed | 5760.5 | 5763.4 | 2.9 |
| 3939 | Alpha Strike | 11 | completed | 5764.1 | 5822.9 | 58.8 |
| 3930 | The Final Showdown | 11 | completed | 5823.5 | 5863.3 | 39.7 |
| 5425 | Gallow's Savior | 11 | completed | 5863.9 | 5864.9 | 0.9 |
| 3918 | Too Many Girrok! | 11 | completed | 5865.8 | 5973.1 | 107.3 |
| 4771 | Automated Demolition | 11 | accepted | 5973.9 |  |  |
| 4830 | Dangerous Science | 12 | completed | 5974.9 | 5975.9 | 1.0 |
| 4978 | Coming in Hot! | 12 | completed | 5976.6 | 5978.6 | 2.0 |
| 4856 | The Best Offense | 12 | completed | 5979.3 | 6204.4 | 225.1 |
| 4842 | Power Surge | 12 | completed | 6205.1 | 6209.1 | 4.0 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 6209.7 | 6214.5 | 4.8 |
| 5465 | Shields Up | 12 | completed | 6215.2 | 6225.8 | 10.6 |
| 4989 | Clear a Path to Belle | 12 | completed | 6226.4 | 6351.7 | 125.2 |
| 5469 | Scientific Sampling | 12 | completed | 6352.3 | 6595.1 | 242.8 |
| 7635 | Augmentation Case Study | 12 | completed | 6595.8 | 6603.4 | 7.7 |
| 4826 | Power Struggle  | 12 | completed | 6604.1 | 6605.0 | 0.9 |
| 4984 | Death from Above | 12 | completed | 6605.8 | 6620.3 | 14.6 |
| 4987 | Spawned Out | 12 | completed | 6621.3 | 6716.0 | 94.7 |
| 5318 | Grafted Gronyx | 12 | completed | 6716.7 | 6975.1 | 258.4 |
| 4825 | Closing the Circuit | 12 | completed | 6976.1 | 6982.0 | 5.9 |
| 4982 | Following Orders | 12 | accepted | 6983.2 |  |  |
| 6961 | A Meeting of Minds | 12 | completed | 6984.6 | 6986.3 | 1.7 |
| 6995 | Primal Extraction | 12 | accepted | 6986.9 |  |  |
| 6953 | Trespasser | 12 | completed | 6987.6 | 6989.3 | 1.8 |
| 6957 | Further Analysis | 12 | completed | 6990.0 | 7161.8 | 171.8 |
| 6955 | Seeking the Source | 12 | completed | 7162.7 | 7167.4 | 4.7 |
| 6956 | The Lifeblood Pool | 12 | completed | 7168.1 | 7170.2 | 2.1 |
| 6964 | Spilling Lifeblood | 12 | completed | 7170.9 | 7274.7 | 103.9 |
| 6959 | Horizon | 12 | completed | 7275.8 | 7282.0 | 6.2 |
| 6960 | Revealing the Source | 12 | completed | 7282.7 | 7284.9 | 2.3 |
| 6952 | Primal Blades | 12 | completed | 7285.6 | 7479.5 | 193.9 |
| 6978 | Auger Enhancements | 12 | completed | 7480.2 | 7488.6 | 8.4 |
| 6909 | Botched Negotiations | 12 | completed | 7489.2 | 7497.0 | 7.8 |
| 6979 | Godwood Ascension | 12 | completed | 7497.7 | 7523.4 | 25.7 |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (35 s last) |  |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 3/5 after 3 attempts (0 s last) |  |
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

- action_set_in_combat: 16
- action_set_updates: 10
- activations: 415
- amps_taken: 12
- bags_full: 294
- cast_refused_0x35: 480
- cast_refused_0xB6: 260
- cast_refused_0xD: 71
- cast_refused_0xF: 11
- casts: 5636
- client_packets_received: 268590
- combat_log_entries: 13840
- creatures_avoided: 1
- csi_answered: 37
- deaths: 11
- equipped_upgrades: 3
- fight_notes: 10
- fight_seconds: 3307
- fight_secs_died: 23
- fight_secs_futile: 50
- fight_secs_goal: 8
- fight_secs_killed: 3106
- fight_secs_timeout: 120
- fights_died: 5
- fights_futile: 3
- fights_goal: 2
- fights_killed: 340
- fights_timeout: 2
- fights_unfinished: 12
- group_quests_skipped: 10
- holocrypt_wakes: 7
- junk_deleted: 12
- kills: 340
- loot_granted: 669
- loot_offered: 676
- objective_attempts: 373
- quest_abilities_granted: 26
- quest_abilities_removed: 14
- quest_ability_casts: 37
- quests_completed: 189
- repairs: 3
- retreats: 8
- server_warnings_by_tag: {'Ability': 16, 'Challenge': 20, 'Terrain': 1}
- spells_started: 13415
- teleports: 90
- time_combat_s: 3485
- time_dialog_s: 137
- time_housekeeping_s: 9
- time_loot_s: 309
- time_overhead_s: 226
- time_pump_s: 7382
- time_recover_s: 2329
- time_stuck_s: 412
- time_travel_s: 351
- time_using_s: 678
- training_room_entries: 1
- vacuums: 303
- xp_kill: 27108
- xp_kill_events: 362
- xp_other: 1613
- xp_quest: 71289
- xp_rest_bonus: 0
- zone_changes: 354
