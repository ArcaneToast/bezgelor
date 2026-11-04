# Day one: engineer (Exile), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2380b183` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 24000.5 s (budget 28800 s) |
| Quests | 199 completed of 201 attempted |
| Deaths | 17 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.4 |
| 4 | 434.4 |
| 5 | 1301.2 |
| 6 | 2169.9 |
| 7 | 4298.2 |
| 8 | 5900.1 |
| 9 | 8556.5 |
| 10 | 10806.7 |
| 11 | 12481.9 |
| 12 | 15011.9 |
| 13 | 17644.6 |
| 14 | 20489.3 |
| 15 | 24000.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 21.6 | 175.0 | 153.4 |
| 8961 | Wreckage Refuge | 3 | completed | 211.3 | 211.8 | 0.6 |
| 3667 | The Tower | 3 | completed | 223.8 | 231.2 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 231.8 | 333.2 | 101.4 |
| 10138 | Stormy Weather | 3 | completed | 350.0 | 350.6 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 384.9 | 385.4 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 431.3 | 431.8 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 432.6 | 433.2 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 433.9 | 434.4 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 435.5 | 436.0 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 483.4 | 484.0 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 484.5 | 712.9 | 228.4 |
| 3741 | Scattered Supplies | 4 | completed | 716.0 | 817.4 | 101.4 |
| 3886 | Fiery Distraction | 4 | completed | 818.1 | 983.8 | 165.7 |
| 3797 | Securing the Area | 4 | completed | 984.4 | 1115.6 | 131.2 |
| 4526 | Spatial Anomaly | 4 | completed | 1120.7 | 1229.7 | 109.1 |
| 3673 | Contact with Thayd | 4 | completed | 1248.9 | 1301.1 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1327.8 | 1328.4 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1377.7 | 1378.2 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1378.9 | 1379.5 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1415.1 | 1842.2 | 427.1 |
| 3963 | More Important Than Revenge | 5 | completed | 1861.7 | 2940.3 | 1078.5 |
| 8962 | A Banner Day | 5 | completed | 1899.5 | 1900.1 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1919.6 | 2003.4 | 83.8 |
| 3670 | Calm Before the Storm | 5 | completed | 2068.1 | 2113.0 | 45.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 2946.7 | 3255.1 | 308.3 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 3258.9 | 3652.4 | 393.5 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3662.1 | 3676.7 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 3677.3 | 3733.8 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 3734.4 | 3761.1 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3766.3 | 3804.7 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3812.4 | 3817.1 | 4.8 |
| 6680 | Nature's Nightlight | 6 | completed | 3820.1 | 3922.9 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 3967.5 | 4000.6 | 33.0 |
| 8860 | The Protectors of Celestion | 6 | completed | 4018.5 | 5147.3 | 1128.8 |
| 6679 | Flower Brigade | 6 | completed | 4114.1 | 4317.2 | 203.0 |
| 6674 | Catch and Release | 6 | completed | 4364.1 | 4451.4 | 87.3 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 4465.5 | 4535.3 | 69.8 |
| 6671 | A Fiery Escape | 6 | completed | 4539.9 | 4635.3 | 95.4 |
| 6670 | Reclaiming Greenbough | 6 | completed | 4635.9 | 4822.1 | 186.2 |
| 6672 | Greenbough Guardian | 6 | completed | 4822.7 | 4979.7 | 157.0 |
| 6673 | Firefighting | 6 | completed | 4980.3 | 5135.5 | 155.1 |
| 6805 | Journey to Woodhaven | 6 | completed | 5148.5 | 5299.6 | 151.0 |
| 10071 | Support Training: Tanking | 6 | completed | 5300.8 | 5510.0 | 209.2 |
| 6677 | Restoring the Balance | 6 | completed | 5515.1 | 5660.8 | 145.7 |
| 6678 | Dear to My Heart | 6 | completed | 5701.5 | 5727.1 | 25.6 |
| 4949 | Tree Hugger | 6 | completed | 5728.4 | 5746.4 | 18.0 |
| 8953 | The Algoroc Accord | 6 | completed | 5752.4 | 5761.4 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5769.2 | 5826.9 | 57.7 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5842.8 | 5870.5 | 27.7 |
| 5317 | An Eye for the Color | 6 | completed | 5885.4 | 5900.1 | 14.7 |
| 4948 | Release the Hounds  | 6 | completed | 5942.3 | 6006.0 | 63.7 |
| 9452 | Venture into Algoroc! | 6 | completed | 6178.8 | 6299.3 | 120.5 |
| 4519 | Protostar SOS | 7 | completed | 6317.0 | 6375.3 | 58.3 |
| 4525 | Repairing the Core | 7 | completed | 6375.9 | 6429.5 | 53.6 |
| 4528 | Bots Can't Swim | 7 | completed | 6430.3 | 6512.3 | 82.0 |
| 4527 | Irradiated Creatures | 7 | completed | 6512.9 | 6622.3 | 109.4 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6625.9 | 6786.1 | 160.2 |
| 4536 | Yeti Extermination | 7 | completed | 6787.2 | 6937.5 | 150.3 |
| 4946 | Dragged Off.... | 7 | completed | 6946.5 | 7029.3 | 82.9 |
| 3792 | Trapped | 7 | completed | 7030.7 | 7092.5 | 61.8 |
| 4951 | Weapons of War | 7 | completed | 7098.4 | 7189.5 | 91.1 |
| 6619 | The Watcher's Way | 7 | completed | 7190.9 | 7280.2 | 89.3 |
| 6618 | Sanctuary Enshrined | 7 | completed | 7280.8 | 7370.3 | 89.5 |
| 6620 | Predators and Prey | 7 | completed | 7370.9 | 7765.2 | 394.3 |
| 6621 | Tools of the Trade | 7 | completed | 7769.9 | 7850.6 | 80.7 |
| 6625 | Flush the Ambush | 7 | completed | 7872.9 | 8133.2 | 260.3 |
| 6624 | Composing a Toxoid | 7 | completed | 8133.9 | 8474.8 | 340.9 |
| 6623 | Stitched Together | 7 | completed | 8478.0 | 8551.3 | 73.3 |
| 6628 | A Heralded Horn | 7 | completed | 8613.3 | 8761.5 | 148.3 |
| 6629 | Watcher's Warning | 7 | completed | 8762.2 | 8932.3 | 170.1 |
| 9025 | An Explorer's Delicacy | 7 | completed | 8960.9 | 8961.5 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 8962.7 | 9014.7 | 51.9 |
| 6797 | Tampered Signals | 8 | completed | 9018.9 | 9057.5 | 38.6 |
| 6622 | Preyfinder's Demise | 8 | completed | 9058.2 | 9076.4 | 18.3 |
| 6659 | A Visit to the Doctor | 8 | completed | 9102.7 | 9104.0 | 1.3 |
| 6660 | Information Extraction | 8 | completed | 9104.6 | 9119.0 | 14.4 |
| 6661 | Moodie Necropsy | 8 | completed | 9119.6 | 9238.3 | 118.7 |
| 6662 | Grave Robbery | 8 | completed | 9238.9 | 9410.5 | 171.6 |
| 6663 | Relic Calling | 8 | completed | 9411.4 | 9537.0 | 125.6 |
| 6668 | Science Lesson | 8 | completed | 9543.7 | 9554.4 | 10.7 |
| 6666 | Bad Vibes | 8 | completed | 9557.1 | 9733.8 | 176.7 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 9748.0 | 9799.5 | 51.5 |
| 6667 | Moodoo Voodoo | 8 | completed | 9800.2 | 10204.0 | 403.8 |
| 6627 | Back to Woodhaven | 8 | completed | 10260.6 | 10261.7 | 1.1 |
| 4971 | Marooned | 8 | completed | 10263.0 | 10276.0 | 13.1 |
| 5284 | Mining Opportunity | 8 | completed | 10324.5 | 10325.1 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 10380.5 | 10512.9 | 132.4 |
| 4952 | DRED Reckoning | 8 | completed | 10513.6 | 10606.2 | 92.6 |
| 3785 | Unwelcome Guests | 8 | completed | 10606.9 | 10707.8 | 101.0 |
| 3765 | He's the Brains | 8 | completed | 10708.5 | 10891.6 | 183.1 |
| 3766 | They're Back! | 8 | completed | 10892.4 | 10956.0 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 10956.6 | 11025.6 | 69.0 |
| 3769 | Up, Up, and Away | 8 | completed | 11046.5 | 11112.7 | 66.3 |
| 4538 | Expensive Diet | 8 | completed | 11141.7 | 11271.8 | 130.1 |
| 3770 | Finish Him! | 8 | completed | 11311.4 | 11447.1 | 135.7 |
| 3771 | Disturbing Data | 8 | completed | 11454.2 | 11584.8 | 130.5 |
| 4714 | Miner Savior | 9 | completed | 11615.1 | 11698.2 | 83.2 |
| 5024 | Rotten Roan | 9 | completed | 11714.8 | 11773.6 | 58.8 |
| 3912 | Roan Killers | 9 | completed | 11774.3 | 12072.0 | 297.7 |
| 4764 | A Noble Deed | 9 | completed | 12079.2 | 12085.5 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 12086.1 | 12092.4 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 12093.1 | 12097.4 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 12098.1 | 12214.7 | 116.5 |
| 4789 | The Next Steps | 9 | completed | 12215.5 | 12244.1 | 28.7 |
| 4786 | An Explosive Disruption | 9 | completed | 12244.8 | 12284.1 | 39.3 |
| 4705 | Vigilante Justice | 9 | completed | 12284.7 | 12325.1 | 40.4 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 12328.3 | 12328.9 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 12329.5 | 12477.9 | 148.4 |
| 5021 | Fire and Forget | 9 | completed | 12496.7 | 12553.1 | 56.4 |
| 4109 | Stop the Drilling | 9 | completed | 12559.7 | 12658.5 | 98.9 |
| 7022 | Herbal Remedy | 9 | completed | 12885.3 | 13034.1 | 148.8 |
| 7357 | Trials of a Matria | 9 | completed | 13048.1 | 13060.3 | 12.2 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 13061.1 | 13156.9 | 95.8 |
| 7024 | Sylvan Test of Courage | 9 | completed | 13157.6 | 13209.0 | 51.4 |
| 7025 | Sylvan Test of Heart | 9 | completed | 13209.8 | 13348.2 | 138.4 |
| 8759 | Crowning Ceremony | 9 | completed | 13363.0 | 13377.9 | 14.9 |
| 6998 | Gargantuan Tale | 9 | completed | 13379.3 | 13424.6 | 45.3 |
| 6999 | Hijunga Defenses | 9 | completed | 13425.4 | 13706.6 | 281.3 |
| 7000 | Rowsdower at Stake | 9 | completed | 13707.3 | 13825.1 | 117.7 |
| 7002 | Breaking Free | 9 | completed | 13838.3 | 13975.9 | 137.6 |
| 7055 | Wayfarer's Passage | 9 | completed | 14019.7 | 14062.1 | 42.4 |
| 7003 | Swapping Troubles | 9 | completed | 14118.3 | 14194.3 | 76.0 |
| 7004 | Biting Back | 9 | completed | 14195.9 | 14332.8 | 136.9 |
| 7005 | Risky Riches | 9 | completed | 14358.1 | 14475.1 | 116.9 |
| 7006 | On to Sylvan Glade | 9 | completed | 14476.3 | 14484.2 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 14484.9 | 14498.4 | 13.5 |
| 6968 | Gather the Crew | 10 | completed | 14499.0 | 14553.3 | 54.3 |
| 6969 | Making Contact | 10 | completed | 14554.0 | 14608.8 | 54.8 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 14609.5 | 14750.2 | 140.7 |
| 6970 | Follow the Data | 10 | completed | 14750.9 | 14859.5 | 108.6 |
| 6971 | A Taste of Augmentation | 10 | completed | 14860.2 | 15014.2 | 154.0 |
| 6972 | Caretaker Showdown | 10 | completed | 15014.8 | 15162.2 | 147.4 |
| 6973 | Careful Pickings | 10 | completed | 15165.2 | 15241.1 | 75.9 |
| 6975 | GOOPed! | 10 | completed | 15256.6 | 15528.7 | 272.1 |
| 8813 | In Memory | 10 | completed | 15585.2 | 15597.9 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 15639.6 | 15640.2 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 15659.0 | 15717.6 | 58.6 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 15721.2 | 15786.0 | 64.8 |
| 4785 | Emergency Extraction | 10 | completed | 15786.7 | 16005.2 | 218.4 |
| 4023 | Gallow's Departed | 9 | completed | 16008.2 | 16023.8 | 15.6 |
| 4723 | Thieving Skeech | 10 | completed | 16034.6 | 16150.3 | 115.7 |
| 3927 | The War On Slush | 10 | completed | 16200.2 | 16332.8 | 132.6 |
| 3925 | Slushed Away | 10 | completed | 16333.4 | 16645.5 | 312.0 |
| 8857 | Crushing the Crowes | 10 | completed | 16646.3 | 16646.9 | 0.6 |
| 4711 | Prohibition | 10 | completed | 16658.8 | 16797.8 | 139.0 |
| 4718 | Rummage for Clues | 10 | completed | 16810.4 | 17014.4 | 204.0 |
| 4294 | A Call to Arm | 11 | completed | 17058.7 | 17178.5 | 119.8 |
| 3939 | Alpha Strike | 11 | completed | 17179.2 | 17366.9 | 187.7 |
| 3930 | The Final Showdown | 11 | completed | 17373.2 | 17537.6 | 164.5 |
| 5425 | Gallow's Savior | 11 | completed | 17538.4 | 17574.0 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 17583.8 | 17644.6 | 60.8 |
| 5407 | Tracking the Trapper | 11 | completed | 17645.6 | 17742.9 | 97.4 |
| 3918 | Too Many Girrok! | 11 | completed | 17748.2 | 17894.1 | 145.9 |
| 4771 | Automated Demolition | 11 | completed | 17922.6 | 18025.9 | 103.3 |
| 5408 | A Grim Inquisition | 11 | completed | 18075.7 | 18258.3 | 182.6 |
| 4737 | Freedom at Any Cost | 11 | completed | 18259.3 | 18312.4 | 53.1 |
| 4741 | Breakout | 11 | completed | 18313.2 | 18424.6 | 111.4 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 18444.3 | 18597.5 | 153.1 |
| 4743 | Fiery Vengeance | 11 | completed | 18618.5 | 18724.4 | 105.9 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 18760.4 | 18866.2 | 105.8 |
| 7617 | Rockridge Rascals | 11 | completed | 18867.5 | 18950.0 | 82.5 |
| 7618 | Small But Effective | 11 | completed | 18950.6 | 18955.4 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 18956.1 | 19015.1 | 59.0 |
| 8842 | Invading Arachnids | 11 | completed | 19016.4 | 19147.6 | 131.2 |
| 8853 | Silk Prison | 11 | completed | 19148.3 | 19239.5 | 91.2 |
| 8816 | Unwinding Webs | 11 | completed | 19263.9 | 19352.1 | 88.3 |
| 7051 | Covert Communications | 11 | completed | 19382.9 | 19383.5 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 19384.2 | 19435.6 | 51.4 |
| 6982 | Reprogramming Interrogation | 11 | completed | 19436.3 | 19441.6 | 5.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 19442.3 | 19666.3 | 224.0 |
| 6984 | Divert Attention | 11 | completed | 19667.0 | 19818.3 | 151.2 |
| 6985 | Going Out with a Blast | 11 | completed | 19819.8 | 19985.7 | 165.9 |
| 6986 | Shoot for the Stars | 11 | completed | 19986.4 | 20054.4 | 68.0 |
| 6987 | Invasive Intelligence | 11 | completed | 20055.5 | 20260.0 | 204.5 |
| 6990 | Research and Development | 11 | completed | 20263.8 | 20489.2 | 225.3 |
| 6989 | Listen Like Shadows | 11 | completed | 20505.6 | 20634.4 | 128.9 |
| 8825 | Popping Spiders | 11 | completed | 20635.6 | 20652.0 | 16.4 |
| 6961 | A Meeting of Minds | 12 | completed | 20663.9 | 20701.8 | 37.9 |
| 6995 | Primal Extraction | 12 | accepted | 20702.6 |  |  |
| 6953 | Trespasser | 12 | completed | 20703.4 | 20728.1 | 24.7 |
| 6957 | Further Analysis | 12 | completed | 20728.8 | 20975.8 | 246.9 |
| 6955 | Seeking the Source | 12 | completed | 21029.5 | 21165.1 | 135.6 |
| 6956 | The Lifeblood Pool | 12 | completed | 21165.9 | 21226.1 | 60.2 |
| 6964 | Spilling Lifeblood | 12 | completed | 21226.8 | 21356.3 | 129.5 |
| 6959 | Horizon | 12 | completed | 21401.1 | 21461.7 | 60.5 |
| 6960 | Revealing the Source | 12 | completed | 21462.6 | 21466.7 | 4.1 |
| 6952 | Primal Blades | 12 | completed | 21467.4 | 22245.4 | 778.0 |
| 6978 | Auger Enhancements | 12 | completed | 22246.2 | 22382.6 | 136.4 |
| 6909 | Botched Negotiations | 12 | completed | 22383.4 | 22530.2 | 146.8 |
| 6979 | Godwood Ascension | 12 | completed | 22531.0 | 22653.6 | 122.6 |
| 6966 | Sapwork | 12 | completed | 22654.9 | 22835.6 | 180.8 |
| 6954 | Alchemy Hunt | 12 | completed | 22836.4 | 23277.6 | 441.2 |
| 7028 | Surf's Way Up | 12 | completed | 23280.6 | 23400.7 | 120.0 |
| 7027 | Data Mining | 12 | completed | 23401.5 | 23408.0 | 6.6 |
| 6962 | A Caring Nurturer | 12 | completed | 23427.4 | 23465.1 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 23465.9 | 23489.8 | 23.9 |
| 9073 | Protective Weaves | 12 | completed | 23533.4 | 23556.5 | 23.0 |
| 4830 | Dangerous Science | 12 | completed | 23733.3 | 23765.9 | 32.6 |
| 4978 | Coming in Hot! | 12 | completed | 23766.7 | 23813.1 | 46.4 |
| 4856 | The Best Offense | 12 | accepted | 23813.9 |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 6665 | Vegging Out | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| accept_refused | 1 | 6665 Vegging Out | the server didn't accept the quest | no ServerQuestStateChange Accepted from Ashrynn Strongstem (30524) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 9
- activations: 348
- amps_taken: 11
- attackers_cleared: 170
- bags_equipped: 1
- bags_full: 189
- cast_refused_0x33: 81
- cast_refused_0xD: 329
- cast_refused_0xE: 1
- cast_refused_0xF: 16
- casts: 5194
- client_packets_received: 699347
- combat_log_entries: 38785
- csi_answered: 33
- deaths: 17
- equipped_upgrades: 23
- events_finished: 1
- events_joined: 1
- fight_notes: 8
- fight_seconds: 5556
- fight_secs_died: 40
- fight_secs_goal: 12
- fight_secs_killed: 5324
- fight_secs_timeout: 180
- fights_died: 5
- fights_goal: 2
- fights_killed: 520
- fights_timeout: 3
- fights_unfinished: 10
- group_quests_skipped: 10
- holdouts_ended: 7
- holocrypt_wakes: 9
- item_uses: 11
- items_discarded: 349
- items_sold: 60
- junk_deleted: 282
- kills: 520
- loot_granted: 1082
- loot_offered: 1104
- metres_straight: 132332.90701362313
- metres_walked: 131955.32022815512
- move_corrections: 1
- objective_attempts: 351
- path_missions_completed: 1
- path_missions_offered: 3
- path_missions_stuck: 2
- path_missions_tried: 3
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 15
- quest_abilities_granted: 17
- quest_abilities_removed: 16
- quest_ability_casts: 57
- quests_completed: 199
- repair_not_reached: 1
- repairs: 5
- retreats: 2
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 41, 'Instance': 1, 'Inventory': 1, 'MoveCheck': 5, 'Quest': 2, 'Terrain': 1, 'ZoneChange': 26, 'ZoneMap': 1, 'untagged': 3}
- side_content_checks: 7
- side_content_foreign_world: 2
- spell_cast_notes: 29
- spells_started: 46106
- taxi_flights: 4
- taxi_gate_other_world: 6
- taxi_no_margin: 15
- taxi_no_no_node_near_target: 302
- taxi_no_no_unlocked_nodes: 82
- taxi_no_no_vendor_in_reach: 361
- taxi_notes: 80
- taxi_s: 580
- teleports: 84
- time_combat_s: 5827
- time_dialog_s: 240
- time_housekeeping_s: 83
- time_loot_s: 448
- time_overhead_s: 789
- time_pump_s: 23531
- time_recover_s: 939
- time_side_s: 85
- time_stuck_s: 11
- time_travel_s: 14374
- time_using_s: 1215
- training_room_entries: 1
- travel_calls: 770
- turn_in_room_made: 0
- units_credited: 403
- units_missed: 4
- vacuums: 519
- xp_kill: 34023
- xp_kill_events: 558
- xp_other: 3007
- xp_quest: 63481
- xp_rest_bonus: 0
- zone_changes: 402
