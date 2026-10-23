# Day one: stalker (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `827d6e66` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 14406.7 s (budget 14400 s) |
| Quests | 199 completed of 222 attempted |
| Deaths | 28 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.7 |
| 4 | 375.5 |
| 5 | 652.1 |
| 6 | 1068.7 |
| 7 | 1439.6 |
| 8 | 1997.6 |
| 9 | 2750.0 |
| 10 | 3492.8 |
| 11 | 3906.3 |
| 12 | 4625.7 |
| 13 | 7679.7 |
| 14 | 11004.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 10.0 | 141.0 | 131.0 |
| 3667 | The Tower | 3 | completed | 141.7 | 143.7 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 144.3 | 199.3 | 55.0 |
| 8961 | Wreckage Refuge | 3 | completed | 200.3 | 200.8 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 201.6 | 202.2 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 203.1 | 203.7 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 204.5 | 205.1 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 205.6 | 375.5 | 169.8 |
| 3741 | Scattered Supplies | 4 | completed | 376.2 | 396.8 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 397.5 | 411.8 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 412.4 | 493.5 | 81.1 |
| 4526 | Spatial Anomaly | 4 | completed | 494.3 | 496.3 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 497.2 | 506.6 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 507.7 | 508.2 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 509.2 | 509.8 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 510.5 | 686.4 | 175.9 |
| 3963 | More Important Than Revenge | 5 | completed | 687.0 | 993.6 | 306.6 |
| 8962 | A Banner Day | 5 | completed | 689.6 | 690.2 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 690.8 | 699.8 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 700.8 | 701.7 | 1.0 |
| 9153 | A Widow's Closure | 4 | completed | 996.4 | 997.0 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 998.2 | 1013.6 | 15.4 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1014.2 | 1014.8 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1015.4 | 1026.4 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 1027.0 | 1048.1 | 21.1 |
| 4544 | Sweep and Clear | 6 | completed | 1048.7 | 1068.7 | 20.0 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1069.3 | 1074.8 | 5.5 |
| 10037 | Support Training: Tanking | 6 | accepted | 1075.5 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 1114.6 | 1119.0 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1120.0 | 1125.7 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1126.6 | 2035.1 | 908.5 |
| 6679 | Flower Brigade | 6 | completed | 1130.2 | 1281.9 | 151.7 |
| 6674 | Catch and Release | 6 | completed | 1283.1 | 1305.7 | 22.7 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1307.3 | 1324.1 | 16.7 |
| 6671 | A Fiery Escape | 6 | completed | 1324.7 | 1332.7 | 8.0 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1334.1 | 1399.5 | 65.4 |
| 6672 | Greenbough Guardian | 6 | accepted | 1400.1 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1413.0 | 1415.8 | 2.8 |
| 6677 | Restoring the Balance | 6 | completed | 1416.8 | 1439.6 | 22.8 |
| 10071 | Support Training: Tanking | 6 | completed | 1440.3 | 1458.6 | 18.3 |
| 4948 | Release the Hounds  | 6 | completed | 1459.8 | 1470.5 | 10.7 |
| 8953 | The Algoroc Accord | 6 | completed | 1472.0 | 1472.6 | 0.6 |
| 3780 | Deadstar Annihilation | 6 | completed | 1473.2 | 1567.9 | 94.7 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1568.5 | 1640.4 | 71.9 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1641.9 | 1655.1 | 13.3 |
| 5317 | An Eye for the Color | 6 | completed | 1656.0 | 1656.8 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1657.5 | 1662.4 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1663.6 | 1664.7 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1665.4 | 1666.5 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1667.1 | 1678.2 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1678.9 | 1701.5 | 22.6 |
| 4527 | Irradiated Creatures | 7 | completed | 1702.1 | 1772.7 | 70.6 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1773.5 | 1788.6 | 15.1 |
| 4536 | Yeti Extermination | 7 | completed | 1789.3 | 1839.5 | 50.1 |
| 4946 | Dragged Off.... | 7 | completed | 1840.2 | 1854.4 | 14.2 |
| 3792 | Trapped | 7 | completed | 1855.6 | 1908.1 | 52.5 |
| 4951 | Weapons of War | 7 | completed | 1910.2 | 1997.6 | 87.4 |
| 6619 | The Watcher's Way | 7 | completed | 2017.8 | 2021.4 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2022.0 | 2034.5 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2035.8 | 2175.3 | 139.5 |
| 6621 | Tools of the Trade | 7 | completed | 2176.9 | 2191.8 | 15.0 |
| 6625 | Flush the Ambush | 7 | completed | 2192.7 | 2286.4 | 93.7 |
| 6624 | Composing a Toxoid | 7 | completed | 2287.1 | 2469.0 | 181.9 |
| 6623 | Stitched Together | 7 | completed | 2470.4 | 2481.8 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 2484.7 | 2517.7 | 33.1 |
| 6629 | Watcher's Warning | 7 | completed | 2518.3 | 2613.3 | 94.9 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2614.5 | 2615.1 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2616.3 | 2673.4 | 57.1 |
| 6797 | Tampered Signals | 8 | completed | 2674.8 | 2687.3 | 12.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2687.9 | 2724.7 | 36.7 |
| 6659 | A Visit to the Doctor | 8 | completed | 2726.4 | 2727.6 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2728.2 | 2739.3 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2739.9 | 2750.0 | 10.1 |
| 6662 | Grave Robbery | 8 | completed | 2750.7 | 2760.5 | 9.8 |
| 6663 | Relic Calling | 8 | completed | 2761.5 | 2781.6 | 20.1 |
| 6668 | Science Lesson | 8 | completed | 2782.4 | 2788.0 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 2788.6 | 2811.8 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2812.6 | 2815.5 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2816.1 |  |  |
| 6665 | Vegging Out | 8 | completed | 2957.7 | 2996.8 | 39.1 |
| 4971 | Marooned | 8 | completed | 2998.2 | 3003.0 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 3003.8 | 3004.5 | 0.7 |
| 3786 | Technical Difficulties | 8 | completed | 3005.6 | 3020.2 | 14.6 |
| 4952 | DRED Reckoning | 8 | completed | 3020.8 | 3058.8 | 38.0 |
| 3785 | Unwelcome Guests | 8 | completed | 3059.4 | 3099.4 | 40.0 |
| 3765 | He's the Brains | 8 | completed | 3100.1 | 3143.6 | 43.6 |
| 3766 | They're Back! | 8 | accepted | 3144.4 |  |  |
| 3769 | Up, Up, and Away | 8 | completed | 3145.3 | 3180.1 | 34.8 |
| 4538 | Expensive Diet | 8 | completed | 3181.1 | 3271.4 | 90.4 |
| 3782 | Dead Silence | 8 | completed | 3272.5 | 3275.3 | 2.9 |
| 3771 | Disturbing Data | 8 | completed | 3276.4 | 3290.6 | 14.3 |
| 4714 | Miner Savior | 9 | completed | 3291.6 | 3373.6 | 82.0 |
| 5024 | Rotten Roan | 9 | completed | 3374.5 | 3385.4 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 3386.0 | 3492.8 | 106.8 |
| 4764 | A Noble Deed | 9 | completed | 3493.6 | 3497.4 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3498.0 | 3498.6 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3499.2 | 3500.0 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3500.6 | 3504.3 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 3505.2 | 3506.2 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3506.8 | 3518.7 | 12.0 |
| 4705 | Vigilante Justice | 9 | completed | 3519.3 | 3545.8 | 26.5 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3546.6 | 3547.2 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3547.8 | 3631.7 | 83.8 |
| 5021 | Fire and Forget | 9 | completed | 3633.2 | 3643.7 | 10.5 |
| 4109 | Stop the Drilling | 9 | completed | 3646.3 | 3660.1 | 13.8 |
| 7022 | Herbal Remedy | 9 | completed | 3661.5 | 3769.1 | 107.6 |
| 7357 | Trials of a Matria | 9 | completed | 3770.6 | 3772.0 | 1.4 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3772.6 | 3785.8 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3786.5 | 3802.7 | 16.3 |
| 7025 | Sylvan Test of Heart | 9 | completed | 3803.3 | 3821.8 | 18.5 |
| 8759 | Crowning Ceremony | 9 | completed | 3823.5 | 3825.0 | 1.5 |
| 6998 | Gargantuan Tale | 9 | completed | 3826.2 | 3829.4 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 3830.0 | 3898.9 | 68.9 |
| 7000 | Rowsdower at Stake | 9 | completed | 3899.5 | 3905.5 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 3907.1 | 3917.6 | 10.5 |
| 7055 | Wayfarer's Passage | 9 | completed | 3918.6 | 3920.8 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 3921.9 | 3941.7 | 19.8 |
| 7004 | Biting Back | 9 | completed | 3943.2 | 4002.7 | 59.6 |
| 7005 | Risky Riches | 9 | completed | 4004.5 | 4032.2 | 27.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 4033.4 | 4035.5 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 4036.1 | 4036.8 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 4037.4 | 4056.5 | 19.1 |
| 6969 | Making Contact | 10 | completed | 4057.2 | 4071.2 | 14.1 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4071.9 | 4127.4 | 55.5 |
| 6970 | Follow the Data | 10 | completed | 4128.0 | 4145.5 | 17.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 4146.1 | 4170.7 | 24.6 |
| 6972 | Caretaker Showdown | 10 | completed | 4171.4 | 4207.5 | 36.1 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4209.1 | 4209.7 | 0.6 |
| 6975 | GOOPed! | 10 | accepted | 4211.9 |  |  |
| 6973 | Careful Pickings | 10 | completed | 4274.2 | 4286.3 | 12.1 |
| 8813 | In Memory | 10 | completed | 4287.4 | 4299.1 | 11.7 |
| 5034 | The Lurking Terror | 10 | completed | 4300.3 | 4316.4 | 16.1 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4317.1 | 4320.1 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 4320.7 | 4468.4 | 147.6 |
| 4023 | Gallow's Departed | 9 | completed | 4488.0 | 4527.6 | 39.6 |
| 4723 | Thieving Skeech | 10 | completed | 4547.3 | 4624.8 | 77.5 |
| 3915 | A Freebot Puzzle | 10 | completed | 4645.8 | 4759.2 | 113.3 |
| 3927 | The War On Slush | 10 | completed | 4760.3 | 4778.5 | 18.2 |
| 3925 | Slushed Away | 10 | completed | 4779.4 | 5259.2 | 479.8 |
| 8857 | Crushing the Crowes | 10 | completed | 5279.1 | 5298.9 | 19.7 |
| 4711 | Prohibition | 10 | completed | 5319.0 | 5371.1 | 52.2 |
| 4718 | Rummage for Clues | 10 | accepted | 5391.2 |  |  |
| 4294 | A Call to Arm | 11 | completed | 5519.3 | 5524.6 | 5.2 |
| 3939 | Alpha Strike | 11 | completed | 5525.4 | 5549.8 | 24.5 |
| 3930 | The Final Showdown | 11 | completed | 5552.2 | 5571.4 | 19.2 |
| 5425 | Gallow's Savior | 11 | completed | 5572.2 | 5573.3 | 1.1 |
| 4727 | Seeking Forster | 11 | completed | 5574.2 | 5579.9 | 5.7 |
| 5407 | Tracking the Trapper | 11 | completed | 5580.7 | 5584.6 | 3.9 |
| 3918 | Too Many Girrok! | 11 | completed | 5585.6 | 6005.3 | 419.8 |
| 4771 | Automated Demolition | 11 | completed | 6025.3 | 6085.7 | 60.4 |
| 5408 | A Grim Inquisition | 11 | completed | 6087.0 | 6299.0 | 212.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 6300.0 | 6311.8 | 11.9 |
| 4741 | Breakout | 11 | completed | 6312.6 | 6325.1 | 12.4 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 6326.1 | 6881.9 | 555.9 |
| 4743 | Fiery Vengeance | 11 | accepted | 6901.8 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 6960.7 | 7018.4 | 57.7 |
| 7617 | Rockridge Rascals | 11 | completed | 7019.8 | 7032.2 | 12.5 |
| 7618 | Small But Effective | 11 | completed | 7033.1 | 7036.6 | 3.5 |
| 7627 | Cat Burglary | 11 | completed | 7037.4 | 7054.9 | 17.4 |
| 8842 | Invading Arachnids | 11 | completed | 7056.3 | 7700.0 | 643.7 |
| 8853 | Silk Prison | 11 | completed | 7719.9 | 7766.4 | 46.5 |
| 8816 | Unwinding Webs | 11 | completed | 7786.5 | 7850.4 | 63.9 |
| 7051 | Covert Communications | 11 | completed | 7870.4 | 7890.2 | 19.8 |
| 6981 | Ghost Intel | 11 | completed | 7910.1 | 7972.8 | 62.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 7992.7 | 8033.0 | 40.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 8053.6 | 8706.1 | 652.4 |
| 6984 | Divert Attention | 11 | accepted | 8725.9 |  |  |
| 6989 | Listen Like Shadows | 11 | completed | 8800.6 | 8823.5 | 23.0 |
| 6987 | Invasive Intelligence | 11 | completed | 8824.6 | 8843.8 | 19.2 |
| 6990 | Research and Development | 11 | completed | 8844.6 | 9139.6 | 295.0 |
| 8825 | Popping Spiders | 11 | completed | 9160.3 | 9205.2 | 44.9 |
| 6995 | Primal Extraction | 12 | accepted | 9225.4 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 9245.4 | 9346.8 | 101.5 |
| 6962 | A Caring Nurturer | 12 | completed | 9367.0 | 9427.2 | 60.2 |
| 6963 | Indigenous Mapping | 12 | completed | 9447.1 | 9509.1 | 62.0 |
| 4830 | Dangerous Science | 12 | completed | 9529.6 | 9549.8 | 20.1 |
| 4978 | Coming in Hot! | 12 | completed | 9569.6 | 9610.2 | 40.6 |
| 4856 | The Best Offense | 12 | completed | 9611.0 | 10291.1 | 680.0 |
| 4842 | Power Surge | 12 | completed | 10291.9 | 10296.6 | 4.7 |
| 4983 | Stone Compatriot Rescue | 12 | achieved | 10297.5 |  |  |
| 5465 | Shields Up | 12 | achieved | 10303.5 |  |  |
| 4826 | Power Struggle  | 12 | completed | 10369.6 | 10389.7 | 20.1 |
| 4984 | Death from Above | 12 | completed | 10409.7 | 10481.9 | 72.2 |
| 4982 | Following Orders | 12 | accepted | 10502.3 |  |  |
| 8986 | A Dangerous Discovery | 13 | completed | 10580.2 | 10861.0 | 280.8 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 10880.9 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 10907.7 | 10909.9 | 2.1 |
| 7064 | Desperate Times | 13 | completed | 10911.1 | 10931.2 | 20.1 |
| 6897 | Decontamination | 13 | achieved | 10932.1 |  |  |
| 6905 | Vital Recovery | 13 | completed | 10960.3 | 11004.2 | 44.0 |
| 6903 | Sparks | 13 | completed | 11005.3 | 11092.3 | 87.0 |
| 6904 | Tinder | 13 | accepted | 11093.2 |  |  |
| 9137 | Eldan Prismatic Lens | 13 | completed | 11108.2 | 11113.3 | 5.0 |
| 9136 | Loftite Crystal Skull | 13 | completed | 11114.7 | 11119.8 | 5.1 |
| 9160 | Housing of the Future | 14 | achieved | 11121.1 |  |  |
| 4944 | Unlikely Heroes | 14 | accepted | 11134.7 |  |  |
| 5182 | Dominion Crash Data | 14 | completed | 11140.8 | 11392.2 | 251.5 |
| 4876 | Migrant Mootation | 14 | completed | 11412.4 | 11870.2 | 457.8 |
| 4760 | The Medical Station | 14 | completed | 11890.0 | 11940.2 | 50.1 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 11960.4 | 11980.2 | 19.8 |
| 4814 | Keeping the Lights On | 14 | completed | 12020.3 | 12392.0 | 371.7 |
| 5187 | Ammunition Reloaded! | 14 | completed | 12393.2 | 12724.4 | 331.2 |
| 5101 | A Sticky Situation | 14 | completed | 12725.3 | 12790.6 | 65.3 |
| 5183 | Out on a Whim | 14 | completed | 12810.9 | 12860.7 | 49.8 |
| 5014 | The Focus of Air | 14 | completed | 12880.9 | 12921.3 | 40.4 |
| 9083 | Chromatic Magnificence | 14 | accepted | 12941.4 |  |  |
| 5181 | Exile Express | 14 | completed | 13021.4 | 13124.8 | 103.4 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 13144.8 | 13205.8 | 61.1 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 13225.8 | 13287.0 | 61.3 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | achieved | 13306.9 |  |  |
| 9093 | Talon of Osiric | 14 | completed | 13388.8 | 13413.1 | 24.3 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 13414.4 | 13434.2 | 19.8 |
| 4745 | Chemical Warfare | 15 | achieved | 13454.5 |  |  |
| 4816 | Last Moments | 15 | completed | 13558.9 | 13579.1 | 20.2 |
| 5207 | Evacuate Tempest Refuge | 15 | completed | 13599.2 | 13644.4 | 45.2 |
| 5124 | Beyond the Barricades | 15 | completed | 13664.3 | 13915.8 | 251.5 |
| 4753 | Defense Breach | 15 | completed | 13916.6 | 14036.1 | 119.5 |
| 4926 | Calling the Arkship | 15 | achieved | 14036.9 |  |  |
| 4756 | Sabotage | 15 | completed | 14043.6 | 14251.3 | 207.7 |
| 4961 | Double Trouble | 15 | achieved | 14252.1 |  |  |
| 4758 | Target This | 15 | achieved | 14307.1 |  |  |
| 5205 | Secret Plans: Project Groundswell | 15 | completed | 14386.2 | 14406.3 | 20.0 |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 10037 Support Training: Tanking | the objective didn't advance in three tries | activate [70968]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6672 Greenbough Guardian | the objective didn't advance in three tries | activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| spell_not_known | 3 | 6975  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 69964 (base 47040): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 0/10 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 4718 Rummage for Clues | the objective didn't advance in three tries | {:mixed, [17269], []}; objective text: "Search for $(vitem=415) in $m(creature=17269)"; progress 3/4 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6984 Divert Attention | the objective didn't advance in three tries | activate [33038, 33039, 33040, 33041]; objective text: "Plant Explosives"; progress 2/3 after 3 attempts (0 s last) |  |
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
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 9083 Chromatic Magnificence | the objective didn't advance in three tries | activate [53310]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 9900 Thayd Tour: Gate to Galeras | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 4745 Chemical Warfare | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 4926 Calling the Arkship | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 4961 Double Trouble | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 4758 Target This | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |

## Counters

- action_set_dead_retry: 12
- action_set_in_combat: 330
- action_set_updates: 6
- activations: 475
- amps_taken: 8
- bags_equipped: 1
- bags_full: 383
- cast_refused_0x35: 344
- cast_refused_0x4: 6
- cast_refused_0xB6: 206
- cast_refused_0xD: 63
- cast_refused_0xF: 13
- casts: 4758
- client_packets_received: 288372
- combat_log_entries: 12413
- csi_answered: 40
- deaths: 28
- equipped_upgrades: 18
- events_not_started: 1
- fight_notes: 19
- fight_seconds: 2827
- fight_secs_died: 88
- fight_secs_futile: 111
- fight_secs_goal: 9
- fight_secs_killed: 2619
- fights_died: 9
- fights_futile: 10
- fights_goal: 2
- fights_killed: 332
- fights_unfinished: 21
- group_quests_skipped: 10
- holdouts_ended: 3
- holocrypt_wakes: 16
- item_uses: 15
- items_discarded: 185
- items_sold: 53
- junk_deleted: 135
- kills: 332
- loot_granted: 667
- loot_offered: 677
- objective_attempts: 415
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 74
- quest_abilities_removed: 13
- quest_ability_casts: 47
- quests_completed: 199
- repairs: 5
- retreats: 11
- server_warnings_by_tag: {'Ability': 342, 'Challenge': 8, 'Quest': 1, 'Terrain': 1}
- spells_started: 12818
- teleports: 102
- time_combat_s: 3009
- time_dialog_s: 136
- time_housekeeping_s: 106
- time_loot_s: 280
- time_overhead_s: 379
- time_pump_s: 14175
- time_recover_s: 8347
- time_side_s: 54
- time_stuck_s: 107
- time_travel_s: 427
- time_using_s: 1668
- training_room_entries: 2
- turn_in_room_made: 11
- vacuums: 332
- xp_kill: 26178
- xp_kill_events: 356
- xp_other: 1579
- xp_quest: 69040
- xp_rest_bonus: 0
- zone_changes: 439
