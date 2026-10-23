# Day one: spellslinger (Exile), strict mode, 2026-10-23

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `33a035f8` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 10365.8 s (budget 14400 s) |
| Quests | 189 completed of 200 attempted |
| Deaths | 21 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.9 |
| 4 | 511.0 |
| 5 | 1215.3 |
| 6 | 2003.9 |
| 7 | 2583.2 |
| 8 | 3300.9 |
| 9 | 3960.4 |
| 10 | 4801.2 |
| 11 | 5247.5 |
| 12 | 6011.4 |
| 13 | 7987.3 |
| 14 | 9096.5 |
| 15 | 10365.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.9 | 142.9 | 134.0 |
| 3667 | The Tower | 3 | completed | 143.4 | 145.4 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 146.0 | 245.1 | 99.2 |
| 8961 | Wreckage Refuge | 3 | completed | 245.9 | 246.5 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 247.3 | 247.9 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 248.8 | 249.4 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 250.3 | 250.9 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 251.4 | 511.0 | 259.6 |
| 3741 | Scattered Supplies | 4 | completed | 511.7 | 532.3 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 533.2 | 547.5 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 548.0 | 732.9 | 184.8 |
| 4526 | Spatial Anomaly | 4 | completed | 733.7 | 800.2 | 66.5 |
| 3673 | Contact with Thayd | 4 | completed | 801.1 | 810.6 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 811.6 | 812.2 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 813.1 | 813.7 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 814.3 | 814.8 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 815.5 | 1235.3 | 419.8 |
| 3963 | More Important Than Revenge | 5 | completed | 1235.9 | 1553.8 | 317.9 |
| 8962 | A Banner Day | 5 | completed | 1238.5 | 1239.1 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1239.7 | 1248.7 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 1249.7 | 1250.6 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 1556.3 | 1827.6 | 271.3 |
| 4520 | Tremor Ridge Kidnappings | 6 | accepted | 1828.2 |  |  |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1985.7 | 1986.3 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1986.9 | 1999.3 | 12.4 |
| 3777 | By Leaps and Bounds | 6 | completed | 1999.9 | 2003.9 | 4.1 |
| 4544 | Sweep and Clear | 6 | completed | 2004.5 | 2024.5 | 19.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2025.1 | 2030.4 | 5.3 |
| 10073 | Support Training: Healing | 6 | accepted | 2031.0 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 2041.1 | 2045.5 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 2046.5 | 2052.2 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 2053.1 | 3097.1 | 1044.0 |
| 6679 | Flower Brigade | 6 | completed | 2056.6 | 2389.5 | 332.9 |
| 6674 | Catch and Release | 6 | completed | 2390.8 | 2413.5 | 22.7 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2415.2 | 2432.0 | 16.8 |
| 6671 | A Fiery Escape | 6 | completed | 2432.6 | 2443.8 | 11.3 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2444.4 | 2549.7 | 105.2 |
| 6672 | Greenbough Guardian | 6 | accepted | 2550.3 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 2580.4 | 2583.2 | 2.8 |
| 6677 | Restoring the Balance | 6 | completed | 2584.4 | 2607.0 | 22.7 |
| 10072 | Support Training: Healing | 6 | accepted | 2607.8 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 2617.9 | 2619.1 | 1.2 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2619.7 | 2624.5 | 4.8 |
| 8953 | The Algoroc Accord | 6 | completed | 2625.1 | 2625.7 | 0.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2626.4 | 2639.6 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 2640.5 | 2641.3 | 0.8 |
| 4948 | Release the Hounds  | 6 | completed | 2642.3 | 2652.9 | 10.6 |
| 4949 | Tree Hugger | 6 | completed | 2655.3 | 2672.1 | 16.8 |
| 4519 | Protostar SOS | 7 | completed | 2672.7 | 2673.8 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 2674.4 | 2685.5 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2686.3 | 2708.9 | 22.6 |
| 4527 | Irradiated Creatures | 7 | completed | 2709.5 | 2794.3 | 84.8 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2795.1 | 2810.2 | 15.1 |
| 4536 | Yeti Extermination | 7 | completed | 2810.9 | 2876.2 | 65.3 |
| 4946 | Dragged Off.... | 7 | completed | 2877.0 | 2891.2 | 14.2 |
| 3792 | Trapped | 7 | completed | 2892.4 | 2989.1 | 96.7 |
| 4951 | Weapons of War | 7 | completed | 2991.1 | 3078.6 | 87.5 |
| 6619 | The Watcher's Way | 7 | completed | 3079.8 | 3083.4 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 3084.0 | 3096.4 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 3097.7 | 3385.2 | 287.5 |
| 6621 | Tools of the Trade | 7 | completed | 3386.9 | 3401.9 | 14.9 |
| 6625 | Flush the Ambush | 7 | completed | 3402.8 | 3464.3 | 61.6 |
| 6624 | Composing a Toxoid | 7 | completed | 3464.9 | 3659.9 | 195.0 |
| 6623 | Stitched Together | 7 | completed | 3661.4 | 3672.7 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 3675.9 | 3712.9 | 37.1 |
| 6629 | Watcher's Warning | 7 | completed | 3713.5 | 3833.7 | 120.2 |
| 9025 | An Explorer's Delicacy | 7 | completed | 3834.8 | 3835.3 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 3836.5 | 3863.9 | 27.3 |
| 6797 | Tampered Signals | 8 | completed | 3865.3 | 3877.8 | 12.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 3878.4 | 3901.5 | 23.1 |
| 6659 | A Visit to the Doctor | 8 | completed | 3903.4 | 3904.5 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 3905.1 | 3916.3 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 3916.9 | 3926.9 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 3927.5 | 3936.8 | 9.3 |
| 6663 | Relic Calling | 8 | completed | 3937.7 | 3960.1 | 22.4 |
| 6668 | Science Lesson | 8 | completed | 3961.1 | 3966.8 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 3967.4 | 3990.5 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 3991.3 | 3994.2 | 2.9 |
| 6667 | Moodoo Voodoo | 8 | accepted | 3994.8 |  |  |
| 6665 | Vegging Out | 8 | completed | 4147.6 | 4195.0 | 47.4 |
| 4971 | Marooned | 8 | completed | 4196.3 | 4201.1 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 4218.1 | 4232.7 | 14.6 |
| 4952 | DRED Reckoning | 8 | completed | 4233.3 | 4268.2 | 34.8 |
| 3785 | Unwelcome Guests | 8 | completed | 4268.8 | 4326.5 | 57.7 |
| 3765 | He's the Brains | 8 | completed | 4327.1 | 4384.1 | 57.1 |
| 3766 | They're Back! | 8 | accepted | 4384.9 |  |  |
| 3769 | Up, Up, and Away | 8 | completed | 4385.8 | 4420.6 | 34.8 |
| 4538 | Expensive Diet | 8 | completed | 4421.6 | 4533.9 | 112.3 |
| 3782 | Dead Silence | 8 | completed | 4534.9 | 4537.6 | 2.7 |
| 3771 | Disturbing Data | 8 | completed | 4538.7 | 4552.9 | 14.2 |
| 4714 | Miner Savior | 9 | completed | 4553.9 | 4618.9 | 65.1 |
| 5024 | Rotten Roan | 9 | completed | 4619.8 | 4630.8 | 11.0 |
| 3912 | Roan Killers | 9 | completed | 4631.4 | 4801.2 | 169.9 |
| 4764 | A Noble Deed | 9 | completed | 4802.0 | 4805.8 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 4806.5 | 4807.0 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 4807.6 | 4808.4 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 4809.0 | 4812.8 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 4813.5 | 4814.4 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 4815.1 | 4827.0 | 12.0 |
| 4705 | Vigilante Justice | 9 | completed | 4827.6 | 4854.0 | 26.4 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 4854.8 | 4855.4 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 4856.0 | 4957.0 | 101.0 |
| 5021 | Fire and Forget | 9 | completed | 4958.5 | 4969.0 | 10.5 |
| 4109 | Stop the Drilling | 9 | completed | 4971.6 | 4985.4 | 13.8 |
| 7022 | Herbal Remedy | 9 | completed | 4986.8 | 5094.3 | 107.6 |
| 7357 | Trials of a Matria | 9 | completed | 5095.9 | 5097.2 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 5097.8 | 5111.1 | 13.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 5111.8 | 5134.0 | 22.2 |
| 7025 | Sylvan Test of Heart | 9 | completed | 5134.6 | 5153.2 | 18.6 |
| 8759 | Crowning Ceremony | 9 | completed | 5154.7 | 5156.2 | 1.5 |
| 6998 | Gargantuan Tale | 9 | completed | 5157.4 | 5160.6 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 5161.2 | 5239.9 | 78.7 |
| 7000 | Rowsdower at Stake | 9 | completed | 5240.5 | 5246.6 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 5248.3 | 5258.7 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 5259.7 | 5291.2 | 31.4 |
| 7003 | Swapping Troubles | 9 | completed | 5292.3 | 5312.1 | 19.8 |
| 7004 | Biting Back | 9 | completed | 5313.6 | 5383.2 | 69.7 |
| 7005 | Risky Riches | 9 | completed | 5385.0 | 5412.7 | 27.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 5413.9 | 5416.0 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 5416.7 | 5417.3 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 5417.9 | 5437.0 | 19.0 |
| 6969 | Making Contact | 10 | completed | 5437.6 | 5451.0 | 13.4 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 5451.7 | 5505.1 | 53.4 |
| 6970 | Follow the Data | 10 | completed | 5505.8 | 5522.9 | 17.1 |
| 6971 | A Taste of Augmentation | 10 | completed | 5523.5 | 5548.0 | 24.5 |
| 6972 | Caretaker Showdown | 10 | completed | 5548.7 | 5594.4 | 45.8 |
| 6973 | Careful Pickings | 10 | completed | 5595.4 | 5607.6 | 12.1 |
| 6975 | GOOPed! | 10 | accepted | 5608.3 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 5713.9 | 5714.5 | 0.6 |
| 8813 | In Memory | 10 | completed | 5716.6 | 5728.2 | 11.6 |
| 5034 | The Lurking Terror | 10 | completed | 5729.5 | 5757.4 | 27.9 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 5758.0 | 5761.0 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 5761.7 | 5886.9 | 125.3 |
| 4023 | Gallow's Departed | 9 | completed | 5887.6 | 5889.1 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 5889.8 | 5903.4 | 13.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 5905.1 | 5958.8 | 53.7 |
| 4711 | Prohibition | 10 | completed | 5978.6 | 6011.4 | 32.8 |
| 3927 | The War On Slush | 10 | achieved | 6031.2 |  |  |
| 3925 | Slushed Away | 10 | completed | 6120.4 | 6312.1 | 191.7 |
| 8857 | Crushing the Crowes | 10 | completed | 6313.0 | 6313.8 | 0.7 |
| 4718 | Rummage for Clues | 10 | completed | 6314.8 | 6351.3 | 36.5 |
| 4294 | A Call to Arm | 11 | completed | 6371.5 | 6414.8 | 43.3 |
| 3939 | Alpha Strike | 11 | accepted | 6415.6 |  |  |
| 5408 | A Grim Inquisition | 11 | completed | 6569.4 | 6776.3 | 206.9 |
| 4737 | Freedom at Any Cost | 11 | completed | 6777.3 | 6808.2 | 30.9 |
| 4741 | Breakout | 11 | completed | 6809.0 | 6859.5 | 50.5 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 6879.4 | 7197.6 | 318.2 |
| 4743 | Fiery Vengeance | 11 | completed | 7198.5 | 7209.4 | 10.9 |
| 4771 | Automated Demolition | 11 | completed | 7210.7 | 7231.4 | 20.7 |
| 3918 | Too Many Girrok! | 11 | completed | 7232.4 | 7412.3 | 179.9 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 7413.7 | 7528.1 | 114.4 |
| 7617 | Rockridge Rascals | 11 | completed | 7529.5 | 7546.8 | 17.3 |
| 7618 | Small But Effective | 11 | completed | 7547.6 | 7551.1 | 3.5 |
| 7627 | Cat Burglary | 11 | completed | 7551.9 | 7569.3 | 17.4 |
| 8842 | Invading Arachnids | 11 | completed | 7570.7 | 7695.8 | 125.0 |
| 8853 | Silk Prison | 11 | completed | 7696.6 | 7705.0 | 8.4 |
| 8816 | Unwinding Webs | 11 | completed | 7706.1 | 7782.5 | 76.4 |
| 7051 | Covert Communications | 11 | completed | 7783.4 | 7784.1 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 7784.9 | 7790.7 | 5.7 |
| 6982 | Reprogramming Interrogation | 11 | completed | 7791.5 | 7793.8 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 7794.6 | 8022.1 | 227.4 |
| 6984 | Divert Attention | 11 | completed | 8022.9 | 8035.7 | 12.8 |
| 6985 | Going Out with a Blast | 11 | completed | 8036.5 | 8046.9 | 10.4 |
| 6986 | Shoot for the Stars | 11 | completed | 8047.7 | 8050.8 | 3.1 |
| 6987 | Invasive Intelligence | 11 | completed | 8051.8 | 8071.0 | 19.2 |
| 6990 | Research and Development | 11 | completed | 8071.9 | 8204.9 | 133.0 |
| 6989 | Listen Like Shadows | 11 | completed | 8206.1 | 8229.1 | 23.0 |
| 8825 | Popping Spiders | 11 | completed | 8230.3 | 8237.1 | 6.8 |
| 6961 | A Meeting of Minds | 12 | completed | 8238.0 | 8240.0 | 2.0 |
| 6995 | Primal Extraction | 12 | accepted | 8240.8 |  |  |
| 6953 | Trespasser | 12 | completed | 8241.6 | 8243.7 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 8244.5 | 8421.7 | 177.2 |
| 6955 | Seeking the Source | 12 | completed | 8422.8 | 8434.1 | 11.3 |
| 6956 | The Lifeblood Pool | 12 | completed | 8434.9 | 8437.3 | 2.4 |
| 6964 | Spilling Lifeblood | 12 | completed | 8438.2 | 8551.8 | 113.6 |
| 6959 | Horizon | 12 | completed | 8553.0 | 8562.2 | 9.1 |
| 6960 | Revealing the Source | 12 | completed | 8563.2 | 8565.8 | 2.6 |
| 6952 | Primal Blades | 12 | completed | 8566.6 | 8908.9 | 342.3 |
| 6978 | Auger Enhancements | 12 | completed | 8909.7 | 8926.5 | 16.7 |
| 6909 | Botched Negotiations | 12 | completed | 8927.3 | 8943.5 | 16.2 |
| 6979 | Godwood Ascension | 12 | completed | 8944.3 | 9007.8 | 63.5 |
| 6966 | Sapwork | 12 | completed | 9008.7 | 9097.8 | 89.1 |
| 6954 | Alchemy Hunt | 12 | completed | 9098.6 | 9395.1 | 296.4 |
| 7028 | Surf's Way Up | 12 | completed | 9395.9 | 9402.2 | 6.3 |
| 7027 | Data Mining | 12 | accepted | 9403.0 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 9411.7 | 9433.7 | 22.1 |
| 6963 | Indigenous Mapping | 12 | completed | 9434.6 | 9439.5 | 4.9 |
| 9073 | Protective Weaves | 12 | completed | 9440.8 | 9449.0 | 8.2 |
| 4982 | Following Orders | 12 | completed | 9450.4 | 9464.2 | 13.7 |
| 4978 | Coming in Hot! | 12 | completed | 9465.0 | 9467.4 | 2.4 |
| 4856 | The Best Offense | 12 | completed | 9468.2 | 9708.8 | 240.6 |
| 4842 | Power Surge | 12 | completed | 9709.6 | 9714.3 | 4.7 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 9715.2 | 9720.3 | 5.1 |
| 5465 | Shields Up | 12 | completed | 9722.1 | 9749.1 | 26.9 |
| 4989 | Clear a Path to Belle | 12 | completed | 9750.7 | 9869.3 | 118.6 |
| 5469 | Scientific Sampling | 12 | completed | 9870.2 | 10176.5 | 306.3 |
| 7635 | Augmentation Case Study | 12 | completed | 10177.3 | 10195.0 | 17.7 |
| 4826 | Power Struggle  | 12 | completed | 10195.9 | 10197.0 | 1.1 |
| 4984 | Death from Above | 12 | completed | 10197.9 | 10213.0 | 15.1 |
| 4987 | Spawned Out | 12 | completed | 10214.1 | 10365.4 | 151.3 |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 4520 Tremor Ridge Kidnappings | the objective didn't advance in three tries | activate [20263]; objective text: "Rescue $(creature=20264)"; progress 0/1 after 3 attempts (0 s last) | [#96](https://github.com/jrimmer/bezgelor/issues/96) |
| no_heal | 4 |  |  | no healing ability in the action set [27638, 20684, 20325, 20718, 30666] |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6672 Greenbough Guardian | the objective didn't advance in three tries | activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last) |  |
| no_heal | 4 |  |  | no healing ability in the action set [27638, 20684, 20325, 20718, 30666, 23441] |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18957]; objective text: "Kill $(creature=18957)"; progress 0/1 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| spell_not_known | 3 | 6975  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 69964 (base 47040): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 0/10 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 3927 The War On Slush | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3939 Alpha Strike | the objective didn't advance in three tries | kill [17278]; objective text: "Kill $(creature=17278)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7027 Data Mining | the objective didn't advance in three tries | location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Hit Colors at the right time"; progress 16/30 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 2
- action_set_in_combat: 243
- action_set_updates: 6
- activations: 387
- amps_taken: 8
- bags_equipped: 1
- bags_full: 231
- cast_refused_0xA7: 19
- cast_refused_0xD: 1
- cast_refused_0xF: 16
- casts: 4877
- client_packets_received: 295825
- combat_log_entries: 15222
- creatures_avoided: 2
- csi_answered: 37
- deaths: 21
- equipped_upgrades: 24
- events_not_started: 1
- fight_notes: 24
- fight_seconds: 5176
- fight_secs_died: 80
- fight_secs_futile: 331
- fight_secs_killed: 4765
- fights_died: 7
- fights_futile: 17
- fights_killed: 334
- fights_unfinished: 24
- group_quests_skipped: 10
- heals_cast: 26
- holdouts_ended: 3
- holocrypt_wakes: 12
- item_uses: 17
- items_discarded: 246
- items_sold: 63
- junk_deleted: 195
- kills: 334
- loot_granted: 748
- loot_offered: 756
- objective_attempts: 383
- path_missions_tried: 3
- quest_abilities_granted: 29
- quest_abilities_removed: 13
- quest_ability_casts: 27
- quests_completed: 189
- repairs: 2
- rest_heals: 341
- retreats: 11
- server_warnings_by_tag: {'Ability': 245, 'Challenge': 25, 'Inventory': 2, 'Quest': 1, 'Terrain': 2}
- shields_cast: 149
- spells_started: 22105
- teleports: 95
- time_combat_s: 5358
- time_dialog_s: 153
- time_housekeeping_s: 99
- time_loot_s: 276
- time_overhead_s: 387
- time_pump_s: 10220
- time_recover_s: 2316
- time_side_s: 42
- time_stuck_s: 107
- time_travel_s: 384
- time_using_s: 1350
- training_room_entries: 2
- turn_in_room_made: 2
- vacuums: 331
- xp_kill: 28548
- xp_kill_events: 369
- xp_other: 1062
- xp_quest: 70255
- xp_rest_bonus: 0
- zone_changes: 383
