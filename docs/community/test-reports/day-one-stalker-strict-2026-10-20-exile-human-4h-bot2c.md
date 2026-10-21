# Day one: stalker (Exile), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `c6d8bd51` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 13378.1 s (budget 14400 s) |
| Quests | 203 completed of 217 attempted |
| Deaths | 40 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.5 |
| 4 | 327.0 |
| 5 | 560.6 |
| 6 | 737.3 |
| 7 | 1565.6 |
| 8 | 1886.2 |
| 9 | 2852.6 |
| 10 | 3482.0 |
| 11 | 4114.5 |
| 12 | 4976.7 |
| 13 | 8226.6 |
| 14 | 9818.0 |
| 15 | 13377.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 7.7 | 142.3 | 134.6 |
| 3667 | The Tower | 3 | completed | 143.0 | 144.9 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 145.5 | 212.1 | 66.6 |
| 8961 | Wreckage Refuge | 3 | completed | 212.9 | 213.5 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 214.3 | 214.8 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 215.8 | 216.3 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 217.2 | 217.7 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 218.3 | 327.0 | 108.7 |
| 3741 | Scattered Supplies | 4 | completed | 327.7 | 336.3 | 8.6 |
| 3886 | Fiery Distraction | 4 | completed | 336.9 | 343.2 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 343.7 | 416.8 | 73.1 |
| 4526 | Spatial Anomaly | 4 | completed | 417.5 | 419.5 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 420.4 | 425.3 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 426.2 | 426.8 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 427.8 | 428.3 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 429.1 | 574.9 | 145.9 |
| 3963 | More Important Than Revenge | 5 | completed | 575.5 | 578.2 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 579.0 | 602.5 | 23.5 |
| 8962 | A Banner Day | 5 | completed | 622.3 | 639.7 | 17.3 |
| 3670 | Calm Before the Storm | 5 | completed | 640.7 | 641.8 | 1.1 |
| 3780 | Deadstar Annihilation | 6 | completed | 642.4 | 712.8 | 70.5 |
| 9153 | A Widow's Closure | 4 | completed | 714.1 | 714.6 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 715.9 | 730.4 | 14.5 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 731.0 | 731.6 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 732.2 | 737.3 | 5.1 |
| 3777 | By Leaps and Bounds | 6 | accepted | 737.9 |  |  |
| 5317 | An Eye for the Color | 6 | completed | 1298.3 | 1299.1 | 0.8 |
| 8953 | The Algoroc Accord | 6 | completed | 1299.7 | 1300.3 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1300.9 | 1328.3 | 27.3 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1328.9 | 1342.1 | 13.2 |
| 10070 | Support Training: Tanking | 6 | accepted | 1342.7 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1364.2 | 1369.6 | 5.4 |
| 6680 | Nature's Nightlight | 6 | completed | 1372.3 | 1376.7 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1377.7 | 1383.4 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1384.3 | 1636.3 | 252.0 |
| 6679 | Flower Brigade | 6 | completed | 1387.8 | 1537.1 | 149.3 |
| 6674 | Catch and Release | 6 | completed | 1538.2 | 1558.3 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1558.9 | 1565.6 | 6.7 |
| 6671 | A Fiery Escape | 6 | completed | 1566.4 | 1574.9 | 8.5 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1575.6 | 1622.7 | 47.1 |
| 6672 | Greenbough Guardian | 6 | completed | 1623.3 | 1628.7 | 5.4 |
| 6673 | Firefighting | 6 | completed | 1629.3 | 1635.1 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 1637.5 | 1645.0 | 7.5 |
| 6677 | Restoring the Balance | 6 | completed | 1646.2 | 1674.9 | 28.7 |
| 6678 | Dear to My Heart | 6 | completed | 1675.9 | 1677.7 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1678.9 | 1683.7 | 4.7 |
| 4544 | Sweep and Clear | 6 | completed | 1684.3 | 1692.2 | 7.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1693.0 | 1697.8 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1699.0 | 1700.1 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1700.8 | 1701.9 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1702.5 | 1707.6 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1708.2 | 1730.7 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1731.3 | 1800.8 | 69.5 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1801.7 | 1808.7 | 7.1 |
| 4536 | Yeti Extermination | 7 | completed | 1809.3 | 1879.4 | 70.0 |
| 4946 | Dragged Off.... | 7 | completed | 1880.0 | 1886.2 | 6.2 |
| 3792 | Trapped | 7 | completed | 1887.4 | 1957.5 | 70.1 |
| 4951 | Weapons of War | 7 | completed | 1958.8 | 3131.1 | 1172.3 |
| 6619 | The Watcher's Way | 7 | completed | 1960.0 | 1963.6 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1964.2 | 1976.8 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 1977.4 | 2123.2 | 145.8 |
| 6621 | Tools of the Trade | 7 | completed | 2123.8 | 2130.7 | 7.0 |
| 6625 | Flush the Ambush | 7 | completed | 2131.6 | 2294.7 | 163.1 |
| 6624 | Composing a Toxoid | 7 | completed | 2295.4 | 2532.4 | 237.0 |
| 6623 | Stitched Together | 7 | completed | 2552.8 | 2564.2 | 11.4 |
| 6628 | A Heralded Horn | 7 | completed | 2565.0 | 2586.5 | 21.5 |
| 6629 | Watcher's Warning | 7 | completed | 2587.1 | 2728.2 | 141.0 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2729.1 | 2729.7 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2730.9 | 2777.6 | 46.7 |
| 6797 | Tampered Signals | 8 | completed | 2778.2 | 2782.7 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2783.3 | 2828.2 | 44.9 |
| 6659 | A Visit to the Doctor | 8 | completed | 2829.1 | 2830.3 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2830.9 | 2842.0 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2842.6 | 2852.6 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2853.4 | 2863.2 | 9.9 |
| 6663 | Relic Calling | 8 | completed | 2864.0 | 2879.5 | 15.5 |
| 6668 | Science Lesson | 8 | completed | 2880.1 | 2885.7 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 2886.3 | 2909.4 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2910.3 | 2913.2 | 2.9 |
| 6667 | Moodoo Voodoo | 8 | completed | 2913.8 | 2994.5 | 80.6 |
| 6665 | Vegging Out | 8 | completed | 2995.3 | 3020.8 | 25.5 |
| 4971 | Marooned | 8 | completed | 3022.1 | 3023.9 | 1.8 |
| 3786 | Technical Difficulties | 8 | completed | 3040.7 | 3047.2 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 3047.8 | 3062.6 | 14.8 |
| 3785 | Unwelcome Guests | 8 | completed | 3063.2 | 3130.5 | 67.3 |
| 3765 | He's the Brains | 8 | completed | 3131.7 | 3199.5 | 67.8 |
| 3766 | They're Back! | 8 | accepted | 3200.1 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 3201.0 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3201.9 | 3316.8 | 115.0 |
| 3782 | Dead Silence | 8 | completed | 3317.9 | 3319.8 | 1.9 |
| 3771 | Disturbing Data | 8 | completed | 3320.9 | 3327.1 | 6.3 |
| 4714 | Miner Savior | 9 | completed | 3328.1 | 3393.1 | 65.0 |
| 5024 | Rotten Roan | 9 | completed | 3393.7 | 3398.6 | 4.9 |
| 3912 | Roan Killers | 9 | completed | 3399.3 | 3533.7 | 134.4 |
| 4764 | A Noble Deed | 9 | completed | 3534.3 | 3536.1 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3536.8 | 3537.3 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3538.0 | 3538.7 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3539.4 | 3543.2 | 3.9 |
| 4789 | The Next Steps | 9 | completed | 3543.8 | 3563.8 | 19.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3583.4 | 3607.6 | 24.2 |
| 4705 | Vigilante Justice | 9 | completed | 3608.2 | 3629.8 | 21.6 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3630.6 | 3631.2 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3631.8 | 3751.6 | 119.8 |
| 5021 | Fire and Forget | 9 | completed | 3752.3 | 3756.8 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 3758.0 | 3781.9 | 23.8 |
| 7022 | Herbal Remedy | 9 | completed | 3802.2 | 3926.9 | 124.7 |
| 7357 | Trials of a Matria | 9 | completed | 3927.5 | 3928.9 | 1.4 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3929.5 | 3942.8 | 13.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3943.4 | 3957.9 | 14.5 |
| 7025 | Sylvan Test of Heart | 9 | completed | 3958.5 | 4026.5 | 68.0 |
| 8759 | Crowning Ceremony | 9 | completed | 4027.2 | 4028.9 | 1.7 |
| 6998 | Gargantuan Tale | 9 | completed | 4030.2 | 4033.4 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 4034.1 | 4114.5 | 80.5 |
| 7000 | Rowsdower at Stake | 9 | completed | 4115.4 | 4121.4 | 6.1 |
| 7002 | Breaking Free | 9 | completed | 4122.1 | 4132.5 | 10.5 |
| 7055 | Wayfarer's Passage | 9 | completed | 4133.6 | 4135.8 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 4136.9 | 4145.8 | 8.9 |
| 7004 | Biting Back | 9 | completed | 4146.4 | 4244.3 | 97.9 |
| 7005 | Risky Riches | 9 | completed | 4245.4 | 4257.1 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 4258.4 | 4260.5 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 4261.1 | 4261.8 | 0.7 |
| 6968 | Gather the Crew | 10 | completed | 4262.4 | 4275.6 | 13.1 |
| 6969 | Making Contact | 10 | completed | 4276.2 | 4286.5 | 10.2 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4287.1 | 4350.0 | 62.9 |
| 6970 | Follow the Data | 10 | completed | 4350.7 | 4363.4 | 12.7 |
| 6971 | A Taste of Augmentation | 10 | completed | 4364.1 | 4372.7 | 8.7 |
| 6972 | Caretaker Showdown | 10 | completed | 4373.4 | 4381.4 | 8.0 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4382.2 | 4382.8 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 4384.1 | 4527.7 | 143.6 |
| 8813 | In Memory | 10 | completed | 4528.9 | 4534.6 | 5.7 |
| 5034 | The Lurking Terror | 10 | completed | 4535.8 | 4554.1 | 18.2 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4554.7 | 4557.8 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 4558.4 | 4974.5 | 416.1 |
| 4023 | Gallow's Departed | 9 | completed | 4975.2 | 4976.7 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 4977.6 | 4985.7 | 8.1 |
| 3915 | A Freebot Puzzle | 10 | completed | 4986.8 | 4995.5 | 8.8 |
| 4711 | Prohibition | 10 | completed | 4996.4 | 5021.5 | 25.1 |
| 3927 | The War On Slush | 10 | achieved | 5041.4 |  |  |
| 8857 | Crushing the Crowes | 10 | completed | 5141.8 | 5142.5 | 0.8 |
| 6973 | Careful Pickings | 10 | completed | 5144.0 | 5151.5 | 7.5 |
| 8825 | Popping Spiders | 11 | completed | 5152.7 | 5159.5 | 6.8 |
| 8816 | Unwinding Webs | 11 | completed | 5160.3 | 5166.1 | 5.8 |
| 8842 | Invading Arachnids | 11 | completed | 5167.1 | 5655.8 | 488.7 |
| 8853 | Silk Prison | 11 | completed | 5675.6 | 5722.1 | 46.5 |
| 7051 | Covert Communications | 11 | completed | 5742.1 | 5761.9 | 19.8 |
| 6981 | Ghost Intel | 11 | completed | 5781.7 | 5844.6 | 62.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 5864.4 | 5904.7 | 40.4 |
| 6983 | Sum Zero Aggressor | 11 | completed | 5925.4 | 6621.4 | 696.0 |
| 6984 | Divert Attention | 11 | accepted | 6641.2 |  |  |
| 6987 | Invasive Intelligence | 11 | completed | 6700.5 | 6758.1 | 57.6 |
| 6990 | Research and Development | 11 | completed | 6759.0 | 6836.9 | 78.0 |
| 6989 | Listen Like Shadows | 11 | completed | 6838.0 | 6846.0 | 8.0 |
| 7617 | Rockridge Rascals | 11 | completed | 6847.5 | 6879.0 | 31.5 |
| 7618 | Small But Effective | 11 | completed | 6898.9 | 6940.5 | 41.7 |
| 7627 | Cat Burglary | 11 | completed | 6960.4 | 7006.0 | 45.6 |
| 5408 | A Grim Inquisition | 11 | completed | 7026.3 | 7555.8 | 529.6 |
| 4737 | Freedom at Any Cost | 11 | completed | 7556.7 | 7562.6 | 5.9 |
| 4741 | Breakout | 11 | completed | 7563.4 | 7616.4 | 53.0 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 7617.4 | 8144.1 | 526.7 |
| 4743 | Fiery Vengeance | 11 | accepted | 8164.2 |  |  |
| 4294 | A Call to Arm | 11 | completed | 8223.3 | 8226.6 | 3.3 |
| 3939 | Alpha Strike | 11 | completed | 8227.4 | 8248.5 | 21.0 |
| 3930 | The Final Showdown | 11 | completed | 8249.3 | 8291.0 | 41.7 |
| 5425 | Gallow's Savior | 11 | completed | 8310.9 | 8331.0 | 20.1 |
| 3918 | Too Many Girrok! | 11 | completed | 8351.1 | 8776.2 | 425.1 |
| 4771 | Automated Demolition | 11 | accepted | 8796.3 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 8904.5 | 9177.4 | 272.8 |
| 4830 | Dangerous Science | 12 | completed | 9197.3 | 9217.4 | 20.2 |
| 4978 | Coming in Hot! | 12 | achieved | 9237.5 |  |  |
| 4983 | Stone Compatriot Rescue | 12 | completed | 9315.1 | 9347.3 | 32.2 |
| 4826 | Power Struggle  | 12 | completed | 9348.5 | 9349.6 | 1.1 |
| 4984 | Death from Above | 12 | completed | 9350.6 | 9365.7 | 15.1 |
| 4982 | Following Orders | 12 | accepted | 9367.1 |  |  |
| 6995 | Primal Extraction | 12 | accepted | 9369.2 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 9370.1 | 9376.5 | 6.4 |
| 6962 | A Caring Nurturer | 12 | completed | 9377.6 | 9384.7 | 7.1 |
| 6963 | Indigenous Mapping | 12 | completed | 9385.6 | 9390.6 | 5.0 |
| 8991 | Expedition: The Steady Traveler | 13 | completed | 9392.0 | 9394.7 | 2.7 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 9395.5 | 9400.2 | 4.7 |
| 7118 | Helping Hamhorn | 13 | completed | 9403.5 | 9618.8 | 215.2 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 9408.8 | 9411.8 | 3.0 |
| 7064 | Desperate Times | 13 | completed | 9413.3 | 9433.3 | 20.0 |
| 6897 | Decontamination | 13 | completed | 9434.2 | 9461.4 | 27.2 |
| 6898 | On Chernobog's Trail | 13 | completed | 9462.2 | 9466.3 | 4.1 |
| 6899 | Ring of Fire | 13 | completed | 9467.2 | 9485.6 | 18.4 |
| 6900 | Ravenous Dusk | 13 | completed | 9486.5 | 9488.3 | 1.8 |
| 6901 | The Reaper's Harvest | 13 | completed | 9489.2 | 9495.7 | 6.5 |
| 8750 | To the City of Thayd | 13 | completed | 9496.6 | 9499.6 | 3.0 |
| 6903 | Sparks | 13 | completed | 9501.1 | 9585.2 | 84.1 |
| 6904 | Tinder | 13 | completed | 9586.2 | 9617.4 | 31.2 |
| 6905 | Vital Recovery | 13 | completed | 9620.3 | 9632.4 | 12.1 |
| 6902 | Ravenous Reaping | 13 | completed | 9633.6 | 9840.0 | 206.4 |
| 9136 | Loftite Crystal Skull | 13 | completed | 9841.5 | 9844.7 | 3.2 |
| 8986 | A Dangerous Discovery | 13 | completed | 9846.2 | 10075.0 | 228.9 |
| 4814 | Keeping the Lights On | 14 | completed | 10076.6 | 10388.3 | 311.7 |
| 4876 | Migrant Mootation | 14 | completed | 10408.2 | 10988.4 | 580.3 |
| 4760 | The Medical Station | 14 | completed | 11008.3 | 11058.4 | 50.1 |
| 5182 | Dominion Crash Data | 14 | completed | 11078.6 | 11962.8 | 884.2 |
| 5101 | A Sticky Situation | 14 | completed | 11963.7 | 12008.3 | 44.6 |
| 5187 | Ammunition Reloaded! | 14 | completed | 12009.1 | 12319.9 | 310.8 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 12321.2 | 12321.9 | 0.8 |
| 5014 | The Focus of Air | 14 | completed | 12323.9 | 12326.2 | 2.3 |
| 5183 | Out on a Whim | 14 | completed | 12327.0 | 12338.8 | 11.7 |
| 4944 | Unlikely Heroes | 14 | accepted | 12339.9 |  |  |
| 9083 | Chromatic Magnificence | 14 | accepted | 12345.9 |  |  |
| 5181 | Exile Express | 14 | completed | 12349.5 | 12357.7 | 8.2 |
| 5312 | Thayd Awaits | 14 | completed | 12358.5 | 12361.1 | 2.7 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 12362.0 | 12364.6 | 2.6 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 12365.4 | 12369.6 | 4.2 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | completed | 12370.4 | 12374.6 | 4.2 |
| 9160 | Housing of the Future | 14 | completed | 12376.0 | 12393.2 | 17.2 |
| 9093 | Talon of Osiric | 14 | completed | 12394.7 | 12397.7 | 3.0 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 12399.0 | 12399.7 | 0.7 |
| 4745 | Chemical Warfare | 15 | completed | 12401.1 | 12412.1 | 11.0 |
| 5159 | Ravenous Ravenok | 15 | completed | 12412.9 | 13342.3 | 929.4 |
| 4748 | Roan, Roan on the Range | 15 | accepted | 13343.2 |  |  |
| 4747 | Honey Haulin' | 15 | completed | 13344.8 | 13377.7 | 32.8 |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |
| 3925 | Slushed Away | 10 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (186 s last) |  |
| teleport_failed | 1 | 10070  | a GM teleport was refused | interacting with teleporter 71124 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10070  | a creature the quest needs has no spawn in the world data | no spawn of [70975] ("Holo-Assailant") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | activate [70975]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 3927 The War On Slush | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| accept_refused | 1 | 3925 Slushed Away | the server didn't accept the quest | no ServerQuestStateChange Accepted from Justice Alastair (22759) |  |
| objective_stuck | 1 | 6984 Divert Attention | the objective didn't advance in three tries | activate [33038, 33039, 33040, 33041]; objective text: "Plant Explosives"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4771  |  | the quest's item 12452 is not in the bags |  |
| objective_stuck | 1 | 4771 Automated Demolition | the objective didn't advance in three tries | {:use_item, 12452, [17581]}; objective text: "Use $m(creature=17573) to destroy $m(creature=17581) "; progress 0/3 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 4978 Coming in Hot! | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7118 Helping Hamhorn | the objective didn't advance in three tries | {:zone, 1805}; objective text: "Head to District Falls"; progress 0/1 after 3 attempts (1 s last) |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| quest_item_missing | 3 | 4944  |  | the quest's item 12573 is not in the bags |  |
| objective_stuck | 1 | 4944 Unlikely Heroes | the objective didn't advance in three tries | {:use_item, 12573, [19197, 19199, 19201]}; objective text: "Use the Roll Call Sheet to muster recruits"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 9083 Chromatic Magnificence | the objective didn't advance in three tries | activate [53310]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4748  |  | the quest's item 12448 is not in the bags |  |
| objective_stuck | 1 | 4748 Roan, Roan on the Range | the objective didn't advance in three tries | {:use_item, 12448, [17519, 17520, 61652]}; objective text: "Use the Roan Prod on Galehorn Roan"; progress 0/5 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 13
- action_set_in_combat: 324
- action_set_updates: 6
- activations: 493
- amps_taken: 8
- bags_full: 283
- cast_refused_0x35: 411
- cast_refused_0xB6: 242
- cast_refused_0xD: 73
- cast_refused_0xF: 13
- casts: 5533
- client_packets_received: 308780
- combat_log_entries: 13434
- creatures_avoided: 5
- csi_answered: 39
- deaths: 40
- equipped_upgrades: 3
- fight_notes: 25
- fight_seconds: 3260
- fight_secs_died: 163
- fight_secs_futile: 20
- fight_secs_killed: 3017
- fight_secs_timeout: 60
- fights_died: 22
- fights_futile: 2
- fights_killed: 332
- fights_timeout: 1
- fights_unfinished: 25
- group_quests_skipped: 10
- holocrypt_wakes: 30
- junk_deleted: 9
- kills: 332
- loot_granted: 609
- loot_offered: 615
- objective_attempts: 407
- quest_abilities_granted: 17
- quest_abilities_removed: 17
- quest_ability_casts: 71
- quests_completed: 203
- repairs: 9
- retreats: 24
- server_warnings_by_tag: {'Ability': 337, 'Challenge': 5, 'Instance': 1, 'Quest': 1, 'Terrain': 1}
- spells_started: 13589
- teleports: 123
- time_combat_s: 3447
- time_dialog_s: 194
- time_housekeeping_s: 60
- time_loot_s: 313
- time_overhead_s: 487
- time_pump_s: 13083
- time_recover_s: 7436
- time_stuck_s: 589
- time_travel_s: 489
- time_using_s: 952
- vacuums: 279
- xp_kill: 26357
- xp_kill_events: 347
- xp_other: 2614
- xp_quest: 71410
- xp_rest_bonus: 0
- zone_changes: 410
