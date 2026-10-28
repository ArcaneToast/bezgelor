# Day one: medic (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `addfa88b` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 19928.5 s (budget 28800 s) |
| Quests | 200 completed of 202 attempted |
| Deaths | 4 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.4 |
| 4 | 401.5 |
| 5 | 1029.3 |
| 6 | 1982.9 |
| 7 | 3545.7 |
| 8 | 5280.0 |
| 9 | 6901.5 |
| 10 | 8755.0 |
| 11 | 10214.3 |
| 12 | 12418.6 |
| 13 | 14520.9 |
| 14 | 16791.3 |
| 15 | 19928.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 16.6 | 161.2 | 144.6 |
| 8961 | Wreckage Refuge | 3 | completed | 197.4 | 198.0 | 0.6 |
| 3667 | The Tower | 3 | completed | 209.9 | 217.3 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 217.9 | 300.0 | 82.1 |
| 10138 | Stormy Weather | 3 | completed | 316.9 | 317.5 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 351.8 | 352.3 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 398.3 | 398.8 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 399.7 | 400.2 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 400.9 | 401.5 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 402.5 | 403.1 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 450.5 | 451.1 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 451.6 | 554.3 | 102.7 |
| 3741 | Scattered Supplies | 4 | completed | 556.6 | 648.2 | 91.6 |
| 3886 | Fiery Distraction | 4 | completed | 648.9 | 748.6 | 99.7 |
| 3797 | Securing the Area | 4 | completed | 749.2 | 843.5 | 94.3 |
| 4526 | Spatial Anomaly | 4 | completed | 848.3 | 957.7 | 109.4 |
| 3673 | Contact with Thayd | 4 | completed | 976.9 | 1029.1 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1055.9 | 1056.5 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1105.9 | 1106.5 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1107.2 | 1107.7 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1143.4 | 1392.7 | 249.4 |
| 3963 | More Important Than Revenge | 5 | completed | 1393.3 | 2351.3 | 958.0 |
| 8962 | A Banner Day | 5 | completed | 1431.1 | 1431.7 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1451.2 | 1517.5 | 66.3 |
| 3670 | Calm Before the Storm | 5 | completed | 1582.1 | 1627.1 | 45.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 2356.8 | 2547.0 | 190.2 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2550.9 | 2907.1 | 356.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 2916.4 | 2930.9 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 2931.6 | 2989.4 | 57.9 |
| 3777 | By Leaps and Bounds | 6 | completed | 2990.1 | 3016.8 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3022.0 | 3060.5 | 38.6 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3068.3 | 3073.2 | 5.0 |
| 6680 | Nature's Nightlight | 6 | completed | 3076.6 | 3179.5 | 102.9 |
| 9087 | Touring Woodhaven | 6 | completed | 3224.2 | 3257.3 | 33.1 |
| 8860 | The Protectors of Celestion | 6 | completed | 3275.3 | 4354.1 | 1078.9 |
| 6679 | Flower Brigade | 6 | completed | 3370.9 | 3564.8 | 193.9 |
| 6674 | Catch and Release | 6 | completed | 3612.0 | 3683.4 | 71.4 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 3697.4 | 3761.9 | 64.5 |
| 6671 | A Fiery Escape | 6 | completed | 3766.5 | 3860.6 | 94.0 |
| 6670 | Reclaiming Greenbough | 6 | completed | 3871.9 | 4027.2 | 155.3 |
| 6672 | Greenbough Guardian | 6 | completed | 4027.8 | 4174.3 | 146.6 |
| 6673 | Firefighting | 6 | completed | 4175.0 | 4342.3 | 167.3 |
| 6805 | Journey to Woodhaven | 6 | completed | 4355.3 | 4506.3 | 150.9 |
| 10072 | Support Training: Healing | 6 | completed | 4507.5 | 4531.1 | 23.6 |
| 6677 | Restoring the Balance | 6 | completed | 4536.1 | 4671.4 | 135.3 |
| 6678 | Dear to My Heart | 6 | completed | 4712.0 | 4725.7 | 13.7 |
| 4949 | Tree Hugger | 6 | completed | 4726.9 | 4732.5 | 5.6 |
| 8953 | The Algoroc Accord | 6 | completed | 4738.4 | 4747.5 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 4755.3 | 4812.9 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 4828.6 | 4856.2 | 27.5 |
| 5317 | An Eye for the Color | 6 | completed | 4871.0 | 4885.7 | 14.7 |
| 4948 | Release the Hounds  | 6 | completed | 4927.8 | 4986.9 | 59.1 |
| 9452 | Venture into Algoroc! | 6 | completed | 5159.7 | 5280.0 | 120.4 |
| 4519 | Protostar SOS | 7 | completed | 5297.7 | 5355.9 | 58.3 |
| 4525 | Repairing the Core | 7 | completed | 5356.6 | 5410.1 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 5410.8 | 5492.6 | 81.8 |
| 4527 | Irradiated Creatures | 7 | completed | 5493.2 | 5566.5 | 73.3 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 5570.1 | 5697.3 | 127.2 |
| 4536 | Yeti Extermination | 7 | completed | 5698.3 | 5788.3 | 90.0 |
| 4946 | Dragged Off.... | 7 | completed | 5797.2 | 5879.9 | 82.7 |
| 3792 | Trapped | 7 | completed | 5881.2 | 5914.3 | 33.1 |
| 4951 | Weapons of War | 7 | completed | 5920.1 | 6000.0 | 79.9 |
| 6619 | The Watcher's Way | 7 | completed | 6001.3 | 6090.4 | 89.2 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6091.1 | 6180.5 | 89.4 |
| 6620 | Predators and Prey | 7 | completed | 6181.2 | 6465.6 | 284.4 |
| 6621 | Tools of the Trade | 7 | completed | 6470.4 | 6530.7 | 60.3 |
| 6625 | Flush the Ambush | 7 | completed | 6553.7 | 6743.3 | 189.5 |
| 6624 | Composing a Toxoid | 7 | completed | 6743.9 | 6860.6 | 116.7 |
| 6623 | Stitched Together | 7 | completed | 6863.7 | 6907.6 | 44.0 |
| 6628 | A Heralded Horn | 7 | completed | 6968.9 | 7108.4 | 139.5 |
| 6629 | Watcher's Warning | 7 | completed | 7109.0 | 7226.8 | 117.8 |
| 9025 | An Explorer's Delicacy | 7 | completed | 7255.3 | 7255.8 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 7257.1 | 7293.4 | 36.4 |
| 6797 | Tampered Signals | 8 | completed | 7297.7 | 7328.0 | 30.3 |
| 6622 | Preyfinder's Demise | 8 | completed | 7328.6 | 7337.9 | 9.3 |
| 6659 | A Visit to the Doctor | 8 | completed | 7364.1 | 7365.3 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 7365.9 | 7380.2 | 14.2 |
| 6661 | Moodie Necropsy | 8 | completed | 7380.8 | 7459.5 | 78.7 |
| 6662 | Grave Robbery | 8 | completed | 7460.3 | 7592.0 | 131.7 |
| 6663 | Relic Calling | 8 | completed | 7592.8 | 7702.4 | 109.6 |
| 6668 | Science Lesson | 8 | completed | 7709.1 | 7719.7 | 10.6 |
| 6666 | Bad Vibes | 8 | completed | 7722.4 | 7851.2 | 128.8 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 7865.5 | 7919.0 | 53.6 |
| 6667 | Moodoo Voodoo | 8 | completed | 7919.7 | 8194.4 | 274.8 |
| 6665 | Vegging Out | 8 | completed | 8216.7 | 8327.2 | 110.4 |
| 6627 | Back to Woodhaven | 8 | completed | 8390.6 | 8391.5 | 0.9 |
| 4971 | Marooned | 8 | completed | 8392.7 | 8405.8 | 13.1 |
| 5284 | Mining Opportunity | 8 | completed | 8454.2 | 8454.8 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 8510.1 | 8621.8 | 111.7 |
| 4952 | DRED Reckoning | 8 | completed | 8622.4 | 8700.4 | 78.0 |
| 3785 | Unwelcome Guests | 8 | completed | 8701.1 | 8755.0 | 54.0 |
| 3765 | He's the Brains | 8 | completed | 8755.8 | 8903.2 | 147.3 |
| 3766 | They're Back! | 8 | completed | 8904.0 | 8967.5 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 8968.2 | 9037.2 | 69.1 |
| 3769 | Up, Up, and Away | 8 | completed | 9058.0 | 9120.6 | 62.6 |
| 4538 | Expensive Diet | 8 | completed | 9149.5 | 9230.3 | 80.8 |
| 3770 | Finish Him! | 8 | completed | 9269.9 | 9351.5 | 81.6 |
| 3771 | Disturbing Data | 8 | completed | 9358.4 | 9468.7 | 110.3 |
| 4714 | Miner Savior | 9 | completed | 9498.2 | 9612.9 | 114.7 |
| 5024 | Rotten Roan | 9 | completed | 9629.3 | 9688.0 | 58.7 |
| 3912 | Roan Killers | 9 | completed | 9688.7 | 9851.5 | 162.9 |
| 4764 | A Noble Deed | 9 | completed | 9858.7 | 9864.8 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 9865.5 | 9871.7 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 9872.4 | 9876.7 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 9877.3 | 9988.5 | 111.2 |
| 4789 | The Next Steps | 9 | completed | 9989.4 | 10018.1 | 28.6 |
| 4786 | An Explosive Disruption | 9 | completed | 10018.7 | 10057.8 | 39.1 |
| 4705 | Vigilante Justice | 9 | completed | 10058.4 | 10084.3 | 25.9 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 10087.4 | 10088.0 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 10088.6 | 10210.3 | 121.7 |
| 5021 | Fire and Forget | 9 | completed | 10228.8 | 10272.7 | 43.8 |
| 4109 | Stop the Drilling | 9 | completed | 10279.9 | 10340.8 | 60.9 |
| 7022 | Herbal Remedy | 9 | completed | 10567.5 | 10715.9 | 148.4 |
| 7357 | Trials of a Matria | 9 | completed | 10730.7 | 10742.8 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 10743.5 | 10839.0 | 95.6 |
| 7024 | Sylvan Test of Courage | 9 | completed | 10839.7 | 10888.6 | 48.9 |
| 7025 | Sylvan Test of Heart | 9 | completed | 10889.3 | 11006.9 | 117.6 |
| 8759 | Crowning Ceremony | 9 | completed | 11021.5 | 11036.3 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 11037.7 | 11082.7 | 45.1 |
| 6999 | Hijunga Defenses | 9 | completed | 11083.4 | 11251.8 | 168.5 |
| 7000 | Rowsdower at Stake | 9 | completed | 11252.6 | 11370.1 | 117.5 |
| 7002 | Breaking Free | 9 | completed | 11383.1 | 11499.5 | 116.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 11543.3 | 11585.6 | 42.3 |
| 7003 | Swapping Troubles | 9 | completed | 11641.8 | 11717.4 | 75.6 |
| 7004 | Biting Back | 9 | completed | 11718.9 | 11824.9 | 106.0 |
| 7005 | Risky Riches | 9 | completed | 11850.1 | 11957.8 | 107.8 |
| 7006 | On to Sylvan Glade | 9 | completed | 11959.1 | 11967.0 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 11967.7 | 11981.1 | 13.4 |
| 6968 | Gather the Crew | 10 | completed | 11981.8 | 12036.0 | 54.2 |
| 6969 | Making Contact | 10 | completed | 12036.6 | 12091.3 | 54.7 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 12092.0 | 12187.0 | 95.1 |
| 6970 | Follow the Data | 10 | completed | 12187.7 | 12296.3 | 108.6 |
| 6971 | A Taste of Augmentation | 10 | completed | 12297.0 | 12420.8 | 123.9 |
| 6972 | Caretaker Showdown | 10 | completed | 12421.7 | 12546.0 | 124.3 |
| 6973 | Careful Pickings | 10 | completed | 12548.9 | 12615.1 | 66.2 |
| 6975 | GOOPed! | 10 | completed | 12630.7 | 12851.8 | 221.1 |
| 8813 | In Memory | 10 | completed | 12908.3 | 12921.0 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 12962.7 | 12963.3 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 12982.2 | 13025.7 | 43.5 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 13028.5 | 13094.0 | 65.5 |
| 4785 | Emergency Extraction | 10 | completed | 13094.6 | 13243.6 | 148.9 |
| 4023 | Gallow's Departed | 9 | completed | 13246.6 | 13262.2 | 15.6 |
| 4723 | Thieving Skeech | 10 | completed | 13273.0 | 13382.8 | 109.8 |
| 3927 | The War On Slush | 10 | completed | 13432.6 | 13505.9 | 73.2 |
| 3925 | Slushed Away | 10 | completed | 13506.6 | 13672.9 | 166.4 |
| 8857 | Crushing the Crowes | 10 | completed | 13673.8 | 13674.4 | 0.6 |
| 4711 | Prohibition | 10 | completed | 13686.2 | 13752.7 | 66.5 |
| 4718 | Rummage for Clues | 10 | completed | 13765.3 | 13826.9 | 61.6 |
| 4294 | A Call to Arm | 11 | completed | 13871.3 | 13975.2 | 103.9 |
| 3939 | Alpha Strike | 11 | completed | 13975.9 | 14102.1 | 126.1 |
| 3930 | The Final Showdown | 11 | completed | 14108.3 | 14249.1 | 140.8 |
| 5425 | Gallow's Savior | 11 | completed | 14249.7 | 14285.3 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 14295.1 | 14338.8 | 43.7 |
| 5407 | Tracking the Trapper | 11 | completed | 14339.4 | 14436.8 | 97.3 |
| 3918 | Too Many Girrok! | 11 | completed | 14442.0 | 14530.3 | 88.3 |
| 4771 | Automated Demolition | 11 | completed | 14560.7 | 14659.1 | 98.4 |
| 5408 | A Grim Inquisition | 11 | completed | 14709.3 | 14870.0 | 160.7 |
| 4737 | Freedom at Any Cost | 11 | completed | 14871.0 | 14918.0 | 47.0 |
| 4741 | Breakout | 11 | completed | 14918.8 | 15025.5 | 106.6 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 15046.0 | 15140.2 | 94.2 |
| 4743 | Fiery Vengeance | 11 | completed | 15161.2 | 15242.3 | 81.1 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 15278.4 | 15351.0 | 72.7 |
| 7617 | Rockridge Rascals | 11 | completed | 15352.4 | 15422.5 | 70.1 |
| 7618 | Small But Effective | 11 | completed | 15423.3 | 15428.0 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 15428.9 | 15487.9 | 59.0 |
| 8842 | Invading Arachnids | 11 | completed | 15489.2 | 15584.5 | 95.3 |
| 8853 | Silk Prison | 11 | completed | 15585.3 | 15676.6 | 91.3 |
| 8816 | Unwinding Webs | 11 | completed | 15701.0 | 15783.8 | 82.8 |
| 7051 | Covert Communications | 11 | completed | 15814.5 | 15815.1 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 15815.8 | 15867.3 | 51.5 |
| 6982 | Reprogramming Interrogation | 11 | completed | 15868.0 | 15873.3 | 5.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 15874.0 | 16064.3 | 190.3 |
| 6984 | Divert Attention | 11 | completed | 16065.0 | 16207.5 | 142.5 |
| 6985 | Going Out with a Blast | 11 | completed | 16208.3 | 16352.1 | 143.8 |
| 6986 | Shoot for the Stars | 11 | completed | 16352.8 | 16428.1 | 75.3 |
| 6987 | Invasive Intelligence | 11 | completed | 16429.2 | 16594.9 | 165.7 |
| 6990 | Research and Development | 11 | completed | 16598.0 | 16791.1 | 193.1 |
| 6989 | Listen Like Shadows | 11 | completed | 16807.8 | 16932.7 | 124.9 |
| 8825 | Popping Spiders | 11 | completed | 16934.1 | 16950.8 | 16.7 |
| 6961 | A Meeting of Minds | 12 | completed | 16962.9 | 17001.2 | 38.2 |
| 6995 | Primal Extraction | 12 | accepted | 17002.2 |  |  |
| 6953 | Trespasser | 12 | completed | 17003.3 | 17028.2 | 24.9 |
| 6957 | Further Analysis | 12 | completed | 17029.4 | 17204.8 | 175.4 |
| 6955 | Seeking the Source | 12 | completed | 17258.7 | 17376.4 | 117.7 |
| 6956 | The Lifeblood Pool | 12 | completed | 17377.1 | 17437.4 | 60.3 |
| 6964 | Spilling Lifeblood | 12 | completed | 17438.2 | 17539.7 | 101.6 |
| 6959 | Horizon | 12 | completed | 17584.7 | 17645.6 | 60.9 |
| 6960 | Revealing the Source | 12 | completed | 17646.8 | 17651.1 | 4.2 |
| 6952 | Primal Blades | 12 | completed | 17652.0 | 18346.4 | 694.4 |
| 6978 | Auger Enhancements | 12 | completed | 18347.2 | 18483.9 | 136.7 |
| 6909 | Botched Negotiations | 12 | completed | 18484.8 | 18620.5 | 135.8 |
| 6979 | Godwood Ascension | 12 | completed | 18621.4 | 18724.0 | 102.6 |
| 6966 | Sapwork | 12 | completed | 18725.4 | 18848.3 | 123.0 |
| 6954 | Alchemy Hunt | 12 | completed | 18849.1 | 19103.8 | 254.7 |
| 7028 | Surf's Way Up | 12 | completed | 19106.9 | 19226.9 | 120.0 |
| 7027 | Data Mining | 12 | completed | 19227.7 | 19234.3 | 6.6 |
| 6962 | A Caring Nurturer | 12 | completed | 19253.6 | 19291.2 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 19291.9 | 19315.8 | 23.9 |
| 9073 | Protective Weaves | 12 | completed | 19359.4 | 19471.5 | 112.1 |
| 4830 | Dangerous Science | 12 | completed | 19648.3 | 19680.9 | 32.6 |
| 4978 | Coming in Hot! | 12 | completed | 19681.7 | 19728.1 | 46.4 |
| 4856 | The Best Offense | 12 | accepted | 19728.9 |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 10
- activations: 377
- amps_taken: 11
- attackers_cleared: 149
- bags_equipped: 1
- bags_full: 196
- cast_refused_0x33: 465
- cast_refused_0xA7: 13
- cast_refused_0xD: 475
- cast_refused_0xE: 1
- cast_refused_0xF: 16
- casts: 3023
- client_packets_received: 510413
- combat_log_entries: 23885
- csi_answered: 33
- deaths: 4
- equipped_upgrades: 24
- events_finished: 1
- events_joined: 1
- fight_notes: 1
- fight_seconds: 2427
- fight_secs_died: 21
- fight_secs_killed: 2406
- fights_died: 1
- fights_killed: 487
- fights_unfinished: 1
- group_quests_skipped: 10
- heals_cast: 156
- holdouts_ended: 5
- holocrypt_wakes: 4
- item_uses: 12
- items_discarded: 361
- items_sold: 48
- junk_deleted: 275
- kills: 487
- loot_granted: 1094
- loot_offered: 1108
- metres_straight: 129421.13454051597
- metres_walked: 129421.1345842125
- move_corrections: 1
- objective_attempts: 346
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 13
- quest_abilities_granted: 16
- quest_abilities_removed: 16
- quest_ability_casts: 57
- quests_completed: 200
- repairs: 1
- rest_heals: 17
- retreats: 1
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 51, 'Instance': 1, 'Inventory': 1, 'MoveCheck': 2, 'Quest': 4, 'Terrain': 1, 'ZoneChange': 26, 'ZoneMap': 1, 'untagged': 3}
- spell_cast_notes: 29
- spells_started: 35563
- taxi_flights: 4
- taxi_gate_other_world: 6
- taxi_no_margin: 14
- taxi_no_no_node_near_target: 301
- taxi_no_no_unlocked_nodes: 71
- taxi_no_no_vendor_in_reach: 359
- taxi_notes: 80
- taxi_s: 580
- teleports: 83
- time_combat_s: 2716
- time_dialog_s: 148
- time_housekeeping_s: 83
- time_loot_s: 404
- time_overhead_s: 754
- time_pump_s: 19561
- time_recover_s: 344
- time_side_s: 72
- time_stuck_s: 11
- time_travel_s: 14125
- time_using_s: 1282
- training_room_entries: 1
- travel_calls: 755
- turn_in_room_made: 1
- units_credited: 416
- units_missed: 1
- vacuums: 495
- xp_kill: 34159
- xp_kill_events: 555
- xp_other: 3007
- xp_quest: 63542
- xp_rest_bonus: 0
- zone_changes: 383
