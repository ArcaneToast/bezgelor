# Day one: esper (Exile), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `cfbf50ec` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 10363.3 s (budget 14400 s) |
| Quests | 194 completed of 206 attempted |
| Deaths | 13 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.5 |
| 4 | 640.5 |
| 5 | 996.1 |
| 6 | 1212.3 |
| 7 | 2121.9 |
| 8 | 2533.2 |
| 9 | 4109.3 |
| 10 | 4931.4 |
| 11 | 5625.9 |
| 12 | 6395.9 |
| 13 | 7584.3 |
| 14 | 8818.3 |
| 15 | 10362.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 7.5 | 246.8 | 239.3 |
| 3667 | The Tower | 3 | completed | 247.4 | 249.3 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 249.9 | 346.6 | 96.7 |
| 8961 | Wreckage Refuge | 3 | completed | 347.4 | 348.0 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 348.8 | 349.3 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 350.3 | 350.8 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 351.7 | 352.2 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 352.8 | 640.5 | 287.7 |
| 3741 | Scattered Supplies | 4 | completed | 641.2 | 650.1 | 8.9 |
| 3886 | Fiery Distraction | 4 | completed | 650.7 | 656.9 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 657.5 | 790.5 | 133.0 |
| 4526 | Spatial Anomaly | 4 | completed | 791.2 | 793.2 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 794.1 | 799.0 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 799.9 | 800.5 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 801.5 | 802.0 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 802.7 | 1050.8 | 248.0 |
| 3963 | More Important Than Revenge | 5 | completed | 1051.3 | 1054.1 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 1054.8 | 1059.3 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 1060.1 | 1060.7 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1061.7 | 1062.7 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 1063.3 | 1155.1 | 91.9 |
| 9153 | A Widow's Closure | 4 | completed | 1156.4 | 1157.0 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1158.2 | 1205.5 | 47.3 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1206.1 | 1206.7 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1207.3 | 1212.3 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1212.9 |  |  |
| 5317 | An Eye for the Color | 6 | completed | 1784.8 | 1785.7 | 0.8 |
| 8953 | The Algoroc Accord | 6 | completed | 1786.3 | 1786.8 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1787.4 | 1819.2 | 31.8 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1819.8 | 1833.1 | 13.2 |
| 10043 | Support Training: Healing | 6 | accepted | 1833.6 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1855.2 | 1860.2 | 5.1 |
| 6680 | Nature's Nightlight | 6 | completed | 1863.0 | 1867.4 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1868.4 | 1874.1 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1875.0 | 2267.2 | 392.2 |
| 6679 | Flower Brigade | 6 | completed | 1878.6 | 2093.4 | 214.8 |
| 6674 | Catch and Release | 6 | completed | 2094.5 | 2114.6 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2115.1 | 2121.9 | 6.7 |
| 6671 | A Fiery Escape | 6 | completed | 2122.6 | 2154.4 | 31.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2155.1 | 2253.7 | 98.6 |
| 6672 | Greenbough Guardian | 6 | completed | 2254.3 | 2259.6 | 5.4 |
| 6673 | Firefighting | 6 | completed | 2260.2 | 2266.0 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 2268.4 | 2275.9 | 7.5 |
| 6677 | Restoring the Balance | 6 | completed | 2277.0 | 2305.7 | 28.6 |
| 6678 | Dear to My Heart | 6 | completed | 2306.7 | 2308.5 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 2309.7 | 2314.4 | 4.7 |
| 4544 | Sweep and Clear | 6 | completed | 2315.0 | 2322.9 | 7.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2323.6 | 2328.3 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 2329.6 | 2330.7 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 2331.4 | 2332.5 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 2333.1 | 2338.2 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2338.8 | 2361.3 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2361.9 | 2432.8 | 70.9 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2433.6 | 2440.7 | 7.0 |
| 4536 | Yeti Extermination | 7 | completed | 2441.3 | 2533.2 | 91.9 |
| 4946 | Dragged Off.... | 7 | completed | 2533.8 | 2539.9 | 6.1 |
| 3792 | Trapped | 7 | completed | 2541.1 | 2606.9 | 65.8 |
| 4951 | Weapons of War | 7 | completed | 2608.2 | 4664.8 | 2056.6 |
| 6619 | The Watcher's Way | 7 | completed | 2611.6 | 2615.2 | 3.7 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2615.8 | 2628.3 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2628.9 | 2770.0 | 141.1 |
| 6621 | Tools of the Trade | 7 | completed | 2770.6 | 2777.6 | 6.9 |
| 6625 | Flush the Ambush | 7 | accepted | 2778.5 |  |  |
| 6623 | Stitched Together | 7 | completed | 2844.4 | 2855.7 | 11.3 |
| 6624 | Composing a Toxoid | 7 | completed | 2856.3 | 3417.2 | 560.9 |
| 6628 | A Heralded Horn | 7 | completed | 3418.9 | 3449.4 | 30.5 |
| 6629 | Watcher's Warning | 7 | completed | 3450.0 | 3562.1 | 112.1 |
| 9025 | An Explorer's Delicacy | 7 | completed | 3563.0 | 3563.6 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 3564.8 | 3589.6 | 24.8 |
| 6797 | Tampered Signals | 8 | completed | 3590.2 | 3594.7 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 3595.3 | 3622.3 | 27.1 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 3623.2 | 4110.6 | 487.4 |
| 6659 | A Visit to the Doctor | 8 | completed | 4111.4 | 4112.6 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 4113.2 | 4124.6 | 11.4 |
| 6661 | Moodie Necropsy | 8 | completed | 4125.2 | 4135.2 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 4135.8 | 4145.1 | 9.3 |
| 6663 | Relic Calling | 8 | completed | 4145.8 | 4169.6 | 23.9 |
| 6668 | Science Lesson | 8 | completed | 4170.2 | 4175.8 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 4176.4 | 4199.5 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 4200.4 | 4203.2 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 4203.8 |  |  |
| 6665 | Vegging Out | 8 | completed | 4304.2 | 4340.2 | 36.0 |
| 4971 | Marooned | 8 | completed | 4341.4 | 4343.2 | 1.8 |
| 3786 | Technical Difficulties | 8 | accepted | 4360.1 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 4380.5 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 4384.6 | 4547.6 | 163.0 |
| 3782 | Dead Silence | 8 | completed | 4548.2 | 4550.2 | 2.0 |
| 4952 | DRED Reckoning | 8 | completed | 4550.8 | 4586.5 | 35.7 |
| 3785 | Unwelcome Guests | 8 | completed | 4587.1 | 4664.2 | 77.1 |
| 3765 | He's the Brains | 8 | completed | 4665.4 | 4724.6 | 59.2 |
| 3766 | They're Back! | 8 | accepted | 4725.2 |  |  |
| 4538 | Expensive Diet | 8 | completed | 4726.2 | 4846.4 | 120.2 |
| 3771 | Disturbing Data | 8 | completed | 4847.6 | 4853.8 | 6.3 |
| 4714 | Miner Savior | 9 | completed | 4854.8 | 4931.4 | 76.6 |
| 5024 | Rotten Roan | 9 | completed | 4932.2 | 4937.1 | 4.9 |
| 3912 | Roan Killers | 9 | completed | 4937.8 | 5097.8 | 160.1 |
| 4764 | A Noble Deed | 9 | completed | 5098.5 | 5100.3 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 5100.9 | 5101.5 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 5102.1 | 5102.8 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 5103.4 | 5107.2 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 5107.8 | 5108.7 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 5109.3 | 5114.4 | 5.1 |
| 4705 | Vigilante Justice | 9 | completed | 5115.0 | 5132.7 | 17.7 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 5133.5 | 5134.1 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 5134.7 | 5238.4 | 103.7 |
| 5021 | Fire and Forget | 9 | completed | 5239.1 | 5243.6 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 5244.9 | 5249.7 | 4.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted | 5250.9 |  |  |
| 7005 | Risky Riches | 9 | completed | 5491.7 | 5503.4 | 11.7 |
| 6998 | Gargantuan Tale | 9 | completed | 5504.6 | 5507.7 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 5508.3 | 5608.3 | 100.0 |
| 7000 | Rowsdower at Stake | 9 | completed | 5609.0 | 5614.9 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 5615.6 | 5625.9 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 5627.1 | 5629.6 | 2.5 |
| 7003 | Swapping Troubles | 9 | completed | 5630.9 | 5640.2 | 9.3 |
| 7004 | Biting Back | 9 | completed | 5641.0 | 5715.7 | 74.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 5716.8 | 5718.9 | 2.1 |
| 7022 | Herbal Remedy | 9 | completed | 5719.5 | 5776.4 | 56.9 |
| 7357 | Trials of a Matria | 9 | completed | 5777.1 | 5778.4 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 5779.0 | 5792.2 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 5792.8 | 5817.4 | 24.6 |
| 7025 | Sylvan Test of Heart | 9 | completed | 5818.0 | 5888.0 | 69.9 |
| 8759 | Crowning Ceremony | 9 | completed | 5888.6 | 5890.3 | 1.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 5890.9 | 5891.5 | 0.6 |
| 7590 | Meet the Explorers Union | 10 | completed | 5892.4 | 5893.3 | 0.9 |
| 6968 | Gather the Crew | 10 | completed | 5893.9 | 5906.9 | 13.0 |
| 6969 | Making Contact | 10 | completed | 5907.6 | 5917.6 | 10.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 5918.2 | 6027.8 | 109.6 |
| 6970 | Follow the Data | 10 | completed | 6028.4 | 6041.0 | 12.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 6041.6 | 6050.1 | 8.5 |
| 6972 | Caretaker Showdown | 10 | completed | 6050.7 | 6058.5 | 7.7 |
| 8813 | In Memory | 10 | completed | 6059.7 | 6065.3 | 5.6 |
| 6975 | GOOPed! | 10 | completed | 6066.5 | 6206.5 | 139.9 |
| 6973 | Careful Pickings | 10 | completed | 6207.7 | 6214.8 | 7.1 |
| 5034 | The Lurking Terror | 10 | completed | 6216.0 | 6247.3 | 31.3 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 6248.0 | 6251.0 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 6251.6 | 6397.2 | 145.6 |
| 4023 | Gallow's Departed | 9 | completed | 6397.9 | 6399.4 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 6400.0 | 6407.7 | 7.7 |
| 9798 | [Dungeon] Academic Excellence | 10 | accepted | 6408.3 |  |  |
| 3915 | A Freebot Puzzle | 10 | completed | 6500.0 | 6507.8 | 7.9 |
| 4711 | Prohibition | 10 | completed | 6509.3 | 6515.1 | 5.7 |
| 3927 | The War On Slush | 10 | completed | 6515.7 | 6524.5 | 8.8 |
| 3925 | Slushed Away | 10 | completed | 6525.1 | 6915.3 | 390.2 |
| 8857 | Crushing the Crowes | 10 | completed | 6916.0 | 6916.5 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 6917.4 | 6926.9 | 9.5 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 6927.9 | 7090.7 | 162.8 |
| 4294 | A Call to Arm | 11 | completed | 7091.4 | 7094.3 | 2.9 |
| 3939 | Alpha Strike | 11 | completed | 7094.9 | 7134.9 | 39.9 |
| 3930 | The Final Showdown | 11 | completed | 7135.5 | 7173.5 | 38.0 |
| 5425 | Gallow's Savior | 11 | completed | 7174.2 | 7175.1 | 0.9 |
| 4727 | Seeking Forster | 11 | completed | 7175.8 | 7179.0 | 3.2 |
| 5407 | Tracking the Trapper | 11 | completed | 7179.6 | 7182.9 | 3.3 |
| 3918 | Too Many Girrok! | 11 | completed | 7183.7 | 7335.7 | 151.9 |
| 4771 | Automated Demolition | 11 | completed | 7336.5 | 7338.4 | 1.9 |
| 5408 | A Grim Inquisition | 11 | completed | 7339.5 | 7527.5 | 188.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 7528.1 | 7533.6 | 5.5 |
| 4741 | Breakout | 11 | completed | 7534.3 | 7584.3 | 50.0 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 7585.2 | 7710.5 | 125.4 |
| 4743 | Fiery Vengeance | 11 | accepted | 7711.3 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 7712.7 | 7820.5 | 107.8 |
| 7617 | Rockridge Rascals | 11 | completed | 7821.7 | 7837.3 | 15.6 |
| 7618 | Small But Effective | 11 | completed | 7838.0 | 7841.2 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 7841.8 | 7848.9 | 7.1 |
| 8842 | Invading Arachnids | 11 | completed | 7850.2 | 7948.7 | 98.6 |
| 8853 | Silk Prison | 11 | completed | 7949.4 | 7957.5 | 8.1 |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | completed | 7958.2 | 8068.7 | 110.4 |
| 8816 | Unwinding Webs | 11 | completed | 8069.5 | 8074.8 | 5.3 |
| 7051 | Covert Communications | 11 | completed | 8075.6 | 8076.1 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 8076.8 | 8082.1 | 5.3 |
| 6982 | Reprogramming Interrogation | 11 | completed | 8082.7 | 8084.7 | 2.0 |
| 6983 | Sum Zero Aggressor | 11 | completed | 8086.2 | 8257.6 | 171.4 |
| 6984 | Divert Attention | 11 | completed | 8258.3 | 8264.6 | 6.3 |
| 6985 | Going Out with a Blast | 11 | completed | 8265.2 | 8272.0 | 6.7 |
| 6986 | Shoot for the Stars | 11 | completed | 8272.6 | 8275.4 | 2.8 |
| 6987 | Invasive Intelligence | 11 | completed | 8276.1 | 8294.6 | 18.5 |
| 6990 | Research and Development | 11 | completed | 8295.3 | 8429.3 | 134.1 |
| 6989 | Listen Like Shadows | 11 | completed | 8430.3 | 8437.9 | 7.6 |
| 8825 | Popping Spiders | 11 | completed | 8439.0 | 8446.2 | 7.2 |
| 6961 | A Meeting of Minds | 12 | completed | 8446.9 | 8448.5 | 1.7 |
| 6995 | Primal Extraction | 12 | accepted | 8449.2 |  |  |
| 6953 | Trespasser | 12 | completed | 8449.9 | 8451.6 | 1.7 |
| 6957 | Further Analysis | 12 | completed | 8452.3 | 8688.9 | 236.6 |
| 6955 | Seeking the Source | 12 | completed | 8689.8 | 8694.5 | 4.7 |
| 6956 | The Lifeblood Pool | 12 | completed | 8695.2 | 8697.3 | 2.1 |
| 6964 | Spilling Lifeblood | 12 | completed | 8697.9 | 8819.5 | 121.6 |
| 6959 | Horizon | 12 | completed | 8820.8 | 8827.8 | 7.1 |
| 6960 | Revealing the Source | 12 | completed | 8828.7 | 8831.2 | 2.6 |
| 6952 | Primal Blades | 12 | completed | 8832.1 | 9070.9 | 238.9 |
| 6978 | Auger Enhancements | 12 | accepted | 9071.8 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 9096.6 | 9103.6 | 7.0 |
| 6963 | Indigenous Mapping | 12 | completed | 9104.4 | 9109.4 | 4.9 |
| 7028 | Surf's Way Up | 12 | completed | 9110.4 | 9116.7 | 6.2 |
| 7027 | Data Mining | 12 | completed | 9117.5 | 9134.7 | 17.2 |
| 6909 | Botched Negotiations | 12 | completed | 9125.8 | 9134.0 | 8.1 |
| 6966 | Sapwork | 12 | completed | 9135.5 | 9143.1 | 7.6 |
| 6954 | Alchemy Hunt | 12 | completed | 9143.9 | 9307.4 | 163.5 |
| 4830 | Dangerous Science | 12 | completed | 9308.8 | 9309.9 | 1.1 |
| 4978 | Coming in Hot! | 12 | completed | 9310.8 | 9313.1 | 2.4 |
| 4856 | The Best Offense | 12 | completed | 9313.9 | 9515.2 | 201.2 |
| 4842 | Power Surge | 12 | completed | 9516.0 | 9520.6 | 4.6 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 9521.4 | 9526.6 | 5.2 |
| 5465 | Shields Up | 12 | completed | 9527.4 | 9538.3 | 10.8 |
| 4989 | Clear a Path to Belle | 12 | completed | 9539.1 | 9891.2 | 352.1 |
| 5469 | Scientific Sampling | 12 | completed | 9892.1 | 10236.4 | 344.3 |
| 7635 | Augmentation Case Study | 12 | completed | 10256.2 | 10362.9 | 106.7 |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (187 s last) |  |
| teleport_failed | 1 | 10043  | a GM teleport was refused | interacting with teleporter 71123 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10043  | a creature the quest needs has no spawn in the world data | no spawn of [70967] ("M.A.C.") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| quest_item_missing | 11 |  |  | the quest's item 12635 is not in the bags, so the unit 20795 cannot be used |  |
| quest_item_missing | 22 |  |  | the quest's item 12635 is not in the bags, so the unit 20794 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12635 is not in the bags, so the unit 13636 cannot be used |  |
| quest_item_missing | 27 |  |  | the quest's item 12635 is not in the bags, so the unit 20797 cannot be used |  |
| quest_item_missing | 1 |  |  | the quest's item 12635 is not in the bags, so the unit 61548 cannot be used |  |
| quest_item_missing | 4 |  |  | the quest's item 12635 is not in the bags, so the unit 20798 cannot be used |  |
| quest_item_missing | 7 |  |  | the quest's item 12635 is not in the bags, so the unit 20796 cannot be used |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 0/5 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 3786 Technical Difficulties | the objective didn't advance in three tries | activate [16680]; objective text: "Destroy $(creature=16680)"; progress 3/4 after 3 attempts (4 s last) |  |
| quest_item_missing | 28 |  |  | the quest's item 6938 is not in the bags, so the unit 20795 cannot be used |  |
| quest_item_missing | 41 |  |  | the quest's item 6938 is not in the bags, so the unit 20794 cannot be used |  |
| quest_item_missing | 6 |  |  | the quest's item 6938 is not in the bags, so the unit 20798 cannot be used |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | the objective didn't advance in three tries | kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 9798 [Dungeon] Academic Excellence | the objective didn't advance in three tries | kill [67944]; objective text: "Complete the Protogames Academy"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 4 |  |  | the quest's item 12452 is not in the bags, so the unit 17581 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12444 is not in the bags, so the unit 17397 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12444 is not in the bags, so the unit 17399 cannot be used |  |
| quest_item_missing | 3 |  |  | the quest's item 12444 is not in the bags, so the unit 17398 cannot be used |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6978 Auger Enhancements | the objective didn't advance in three tries | activate [52860]; objective text: "Upgrade the $m(creature=52860)"; progress 3/4 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 7027 Data Mining | the objective didn't advance in three tries | location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Hit Colors at the right time"; progress 16/30 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 106
- action_set_updates: 8
- activations: 438
- amps_taken: 10
- bags_full: 315
- cast_refused_0x33: 403
- cast_refused_0xB6: 540
- cast_refused_0xD: 25
- cast_refused_0xF: 8
- casts: 6621
- client_packets_received: 263602
- combat_log_entries: 9396
- creatures_avoided: 3
- csi_answered: 37
- deaths: 13
- equipped_upgrades: 5
- fight_notes: 40
- fight_seconds: 6573
- fight_secs_died: 72
- fight_secs_futile: 314
- fight_secs_killed: 4927
- fight_secs_timeout: 1260
- fights_died: 6
- fights_futile: 19
- fights_killed: 343
- fights_timeout: 21
- fights_unfinished: 46
- heals_cast: 722
- holocrypt_wakes: 9
- junk_deleted: 17
- kills: 343
- loot_granted: 725
- loot_offered: 748
- objective_attempts: 410
- quest_abilities_granted: 25
- quest_abilities_removed: 14
- quest_ability_casts: 35
- quests_completed: 194
- repairs: 2
- repairs_refused: 1
- rest_heals: 265
- retreats: 12
- server_warnings_by_tag: {'Ability': 107, 'Challenge': 28, 'Instance': 1, 'Repair': 1, 'Terrain': 1}
- shields_cast: 91
- spells_started: 14541
- teleports: 114
- time_combat_s: 6765
- time_dialog_s: 140
- time_housekeeping_s: 24
- time_loot_s: 328
- time_overhead_s: 252
- time_pump_s: 10162
- time_recover_s: 1708
- time_stuck_s: 1484
- time_travel_s: 439
- time_using_s: 707
- vacuums: 297
- xp_kill: 28070
- xp_kill_events: 388
- xp_other: 2514
- xp_quest: 69887
- xp_rest_bonus: 0
- zone_changes: 381
