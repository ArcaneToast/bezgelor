# Day one: stalker (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `addfa88b` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 21770.8 s (budget 28800 s) |
| Quests | 201 completed of 202 attempted |
| Deaths | 8 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.4 |
| 4 | 406.7 |
| 5 | 1083.8 |
| 6 | 2102.3 |
| 7 | 3396.0 |
| 8 | 5041.3 |
| 9 | 7370.1 |
| 10 | 9392.5 |
| 11 | 10888.7 |
| 12 | 13187.8 |
| 13 | 15568.3 |
| 14 | 18278.9 |
| 15 | 21770.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 16.6 | 170.4 | 153.7 |
| 3667 | The Tower | 3 | completed | 170.9 | 178.1 | 7.1 |
| 3486 | Empowered Tower | 3 | completed | 178.6 | 288.0 | 109.3 |
| 8961 | Wreckage Refuge | 3 | completed | 304.6 | 305.2 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 321.9 | 322.5 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 357.0 | 357.6 | 0.6 |
| 10067 | The Pioneering League | 3 | completed | 403.6 | 404.1 | 0.6 |
| 10068 | Free Companies of Nexus | 3 | completed | 404.9 | 405.5 | 0.6 |
| 10065 | Explorers Union | 3 | completed | 406.2 | 406.7 | 0.6 |
| 10066 | Exile Academy of Science | 3 | completed | 407.8 | 408.3 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 455.7 | 456.3 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 456.9 | 574.8 | 117.9 |
| 3741 | Scattered Supplies | 4 | completed | 577.1 | 672.2 | 95.1 |
| 3886 | Fiery Distraction | 4 | completed | 672.9 | 777.8 | 104.9 |
| 3797 | Securing the Area | 4 | completed | 778.7 | 898.3 | 119.6 |
| 4526 | Spatial Anomaly | 4 | completed | 903.0 | 1012.3 | 109.3 |
| 3673 | Contact with Thayd | 4 | completed | 1031.5 | 1083.7 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1110.5 | 1111.1 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1160.4 | 1161.0 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1161.6 | 1162.2 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1197.9 | 1506.7 | 308.8 |
| 3963 | More Important Than Revenge | 5 | completed | 1507.3 | 2351.0 | 843.7 |
| 8962 | A Banner Day | 5 | completed | 1545.2 | 1545.8 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1565.3 | 1615.9 | 50.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1680.6 | 1725.5 | 45.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 2357.4 | 2500.1 | 142.7 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2504.0 | 2810.8 | 306.8 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 2820.9 | 2835.5 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 2836.1 | 2892.7 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 2893.3 | 2920.0 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 2925.3 | 2963.8 | 38.5 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2971.5 | 2977.6 | 6.0 |
| 6680 | Nature's Nightlight | 6 | completed | 2980.6 | 3083.4 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 3128.1 | 3161.0 | 32.9 |
| 8860 | The Protectors of Celestion | 6 | completed | 3179.0 | 4193.0 | 1014.0 |
| 6679 | Flower Brigade | 6 | completed | 3274.6 | 3415.1 | 140.5 |
| 6674 | Catch and Release | 6 | completed | 3462.3 | 3544.4 | 82.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 3558.9 | 3626.9 | 68.1 |
| 6671 | A Fiery Escape | 6 | completed | 3631.6 | 3725.4 | 93.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 3726.1 | 3831.7 | 105.6 |
| 6672 | Greenbough Guardian | 6 | completed | 3832.3 | 3984.2 | 151.9 |
| 6673 | Firefighting | 6 | completed | 3984.9 | 4180.9 | 195.9 |
| 6805 | Journey to Woodhaven | 6 | completed | 4194.3 | 4345.3 | 151.0 |
| 10071 | Support Training: Tanking | 6 | completed | 4346.5 | 4556.8 | 210.3 |
| 6677 | Restoring the Balance | 6 | completed | 4561.8 | 4702.2 | 140.4 |
| 6678 | Dear to My Heart | 6 | completed | 4742.9 | 4758.1 | 15.2 |
| 4949 | Tree Hugger | 6 | completed | 4759.3 | 4772.4 | 13.1 |
| 8953 | The Algoroc Accord | 6 | completed | 4778.3 | 4787.4 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 4795.2 | 4852.8 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 4868.5 | 4896.1 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 4910.9 | 4925.6 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 4967.7 | 5031.9 | 64.1 |
| 9452 | Venture into Algoroc! | 6 | completed | 5204.5 | 5324.9 | 120.4 |
| 4519 | Protostar SOS | 7 | completed | 5342.5 | 5400.8 | 58.3 |
| 4525 | Repairing the Core | 7 | completed | 5401.4 | 5454.9 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 5455.7 | 5537.4 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 5538.0 | 5633.4 | 95.3 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 5637.0 | 5783.3 | 146.4 |
| 4536 | Yeti Extermination | 7 | completed | 5784.1 | 5884.5 | 100.4 |
| 4946 | Dragged Off.... | 7 | completed | 5893.4 | 5976.0 | 82.6 |
| 3792 | Trapped | 7 | completed | 5977.3 | 6014.9 | 37.6 |
| 4951 | Weapons of War | 7 | completed | 6039.8 | 6240.7 | 200.9 |
| 6619 | The Watcher's Way | 7 | completed | 6242.0 | 6331.2 | 89.2 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6331.8 | 6421.3 | 89.4 |
| 6620 | Predators and Prey | 7 | completed | 6421.9 | 6732.0 | 310.1 |
| 6621 | Tools of the Trade | 7 | completed | 6749.8 | 6799.1 | 49.3 |
| 6625 | Flush the Ambush | 7 | completed | 6821.4 | 6994.3 | 172.9 |
| 6624 | Composing a Toxoid | 7 | completed | 6994.9 | 7132.7 | 137.8 |
| 6623 | Stitched Together | 7 | completed | 7135.8 | 7186.6 | 50.9 |
| 6628 | A Heralded Horn | 7 | completed | 7248.0 | 7389.0 | 141.0 |
| 6629 | Watcher's Warning | 7 | completed | 7389.7 | 7569.1 | 179.4 |
| 9025 | An Explorer's Delicacy | 7 | completed | 7597.5 | 7598.1 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 7599.3 | 7640.8 | 41.5 |
| 6797 | Tampered Signals | 8 | completed | 7645.3 | 7681.0 | 35.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 7681.7 | 7692.3 | 10.6 |
| 6659 | A Visit to the Doctor | 8 | completed | 7718.8 | 7720.0 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 7720.6 | 7734.9 | 14.3 |
| 6661 | Moodie Necropsy | 8 | completed | 7735.5 | 7821.5 | 85.9 |
| 6662 | Grave Robbery | 8 | completed | 7822.1 | 7964.4 | 142.3 |
| 6663 | Relic Calling | 8 | completed | 7965.2 | 8082.1 | 116.9 |
| 6668 | Science Lesson | 8 | completed | 8088.8 | 8099.4 | 10.6 |
| 6666 | Bad Vibes | 8 | completed | 8102.1 | 8230.8 | 128.7 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 8245.0 | 8299.1 | 54.1 |
| 6667 | Moodoo Voodoo | 8 | completed | 8299.7 | 8580.0 | 280.2 |
| 6665 | Vegging Out | 8 | completed | 8610.5 | 8720.6 | 110.1 |
| 6627 | Back to Woodhaven | 8 | completed | 8784.0 | 8784.9 | 0.8 |
| 4971 | Marooned | 8 | completed | 8786.1 | 8799.2 | 13.1 |
| 5284 | Mining Opportunity | 8 | completed | 8847.6 | 8848.2 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 8903.4 | 9021.3 | 117.9 |
| 4952 | DRED Reckoning | 8 | completed | 9022.0 | 9101.3 | 79.3 |
| 3785 | Unwelcome Guests | 8 | completed | 9101.9 | 9208.1 | 106.2 |
| 3765 | He's the Brains | 8 | completed | 9208.7 | 9392.2 | 183.4 |
| 3766 | They're Back! | 8 | completed | 9393.3 | 9456.8 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 9457.4 | 9526.3 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 9547.1 | 9597.8 | 50.7 |
| 4538 | Expensive Diet | 8 | completed | 9626.8 | 9770.5 | 143.7 |
| 3770 | Finish Him! | 8 | completed | 9810.1 | 9896.7 | 86.6 |
| 3771 | Disturbing Data | 8 | completed | 9903.6 | 10017.6 | 114.0 |
| 4714 | Miner Savior | 9 | completed | 10047.1 | 10109.1 | 62.0 |
| 5024 | Rotten Roan | 9 | completed | 10125.6 | 10184.4 | 58.8 |
| 3912 | Roan Killers | 9 | completed | 10185.1 | 10435.3 | 250.3 |
| 4764 | A Noble Deed | 9 | completed | 10442.4 | 10448.6 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 10449.3 | 10455.5 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 10456.2 | 10460.5 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 10461.1 | 10566.4 | 105.3 |
| 4789 | The Next Steps | 9 | completed | 10567.4 | 10596.2 | 28.9 |
| 4786 | An Explosive Disruption | 9 | completed | 10596.9 | 10636.3 | 39.3 |
| 4705 | Vigilante Justice | 9 | completed | 10637.0 | 10688.9 | 52.0 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 10692.0 | 10692.6 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 10693.3 | 10815.9 | 122.7 |
| 5021 | Fire and Forget | 9 | completed | 10834.2 | 10883.6 | 49.4 |
| 4109 | Stop the Drilling | 9 | completed | 10890.3 | 10965.7 | 75.5 |
| 7022 | Herbal Remedy | 9 | completed | 11192.4 | 11340.9 | 148.4 |
| 7357 | Trials of a Matria | 9 | completed | 11354.9 | 11367.0 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 11367.6 | 11463.2 | 95.5 |
| 7024 | Sylvan Test of Courage | 9 | completed | 11463.9 | 11505.9 | 42.0 |
| 7025 | Sylvan Test of Heart | 9 | completed | 11506.6 | 11613.7 | 107.1 |
| 8759 | Crowning Ceremony | 9 | completed | 11628.3 | 11643.1 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 11644.4 | 11689.4 | 45.1 |
| 6999 | Hijunga Defenses | 9 | completed | 11690.1 | 11888.8 | 198.7 |
| 7000 | Rowsdower at Stake | 9 | completed | 11889.4 | 12007.0 | 117.5 |
| 7002 | Breaking Free | 9 | completed | 12019.9 | 12143.7 | 123.8 |
| 7055 | Wayfarer's Passage | 9 | completed | 12187.4 | 12229.7 | 42.3 |
| 7003 | Swapping Troubles | 9 | completed | 12285.9 | 12361.5 | 75.6 |
| 7004 | Biting Back | 9 | completed | 12363.0 | 12473.6 | 110.6 |
| 7005 | Risky Riches | 9 | completed | 12499.0 | 12608.4 | 109.5 |
| 7006 | On to Sylvan Glade | 9 | completed | 12609.9 | 12617.8 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 12618.5 | 12632.0 | 13.5 |
| 6968 | Gather the Crew | 10 | completed | 12632.8 | 12687.7 | 54.9 |
| 6969 | Making Contact | 10 | completed | 12688.4 | 12743.7 | 55.3 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 12744.4 | 12815.6 | 71.3 |
| 6970 | Follow the Data | 10 | completed | 12816.3 | 12925.0 | 108.7 |
| 6971 | A Taste of Augmentation | 10 | completed | 12925.7 | 13052.5 | 126.8 |
| 6972 | Caretaker Showdown | 10 | completed | 13053.2 | 13187.7 | 134.5 |
| 6973 | Careful Pickings | 10 | completed | 13190.6 | 13258.5 | 67.9 |
| 6975 | GOOPed! | 10 | completed | 13273.9 | 13519.5 | 245.6 |
| 8813 | In Memory | 10 | completed | 13576.0 | 13588.7 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 13630.4 | 13631.1 | 0.7 |
| 5034 | The Lurking Terror | 10 | completed | 13649.8 | 13712.2 | 62.3 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 13714.8 | 13779.6 | 64.8 |
| 4785 | Emergency Extraction | 10 | completed | 13780.3 | 13954.4 | 174.2 |
| 4023 | Gallow's Departed | 9 | completed | 13957.5 | 13973.1 | 15.6 |
| 4723 | Thieving Skeech | 10 | completed | 13983.8 | 14093.8 | 109.9 |
| 3927 | The War On Slush | 10 | completed | 14143.6 | 14261.3 | 117.7 |
| 3925 | Slushed Away | 10 | completed | 14262.1 | 14481.8 | 219.7 |
| 8857 | Crushing the Crowes | 10 | completed | 14482.7 | 14483.3 | 0.6 |
| 4711 | Prohibition | 10 | completed | 14495.2 | 14575.8 | 80.7 |
| 4718 | Rummage for Clues | 10 | completed | 14588.9 | 14696.8 | 107.9 |
| 4294 | A Call to Arm | 11 | completed | 14741.5 | 14844.3 | 102.8 |
| 3939 | Alpha Strike | 11 | completed | 14845.5 | 14993.3 | 147.8 |
| 3930 | The Final Showdown | 11 | completed | 14999.8 | 15229.9 | 230.1 |
| 5425 | Gallow's Savior | 11 | completed | 15230.6 | 15266.2 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 15276.0 | 15334.4 | 58.4 |
| 5407 | Tracking the Trapper | 11 | completed | 15335.1 | 15432.7 | 97.6 |
| 3918 | Too Many Girrok! | 11 | completed | 15437.9 | 15568.3 | 130.4 |
| 4771 | Automated Demolition | 11 | completed | 15597.0 | 15689.2 | 92.2 |
| 5408 | A Grim Inquisition | 11 | completed | 15739.8 | 15977.3 | 237.5 |
| 4737 | Freedom at Any Cost | 11 | completed | 15978.2 | 16025.2 | 47.1 |
| 4741 | Breakout | 11 | completed | 16025.9 | 16146.3 | 120.4 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 16166.3 | 16293.8 | 127.5 |
| 4743 | Fiery Vengeance | 11 | completed | 16314.8 | 16409.0 | 94.2 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 16445.0 | 16538.6 | 93.6 |
| 7617 | Rockridge Rascals | 11 | completed | 16539.9 | 16616.1 | 76.2 |
| 7618 | Small But Effective | 11 | completed | 16616.8 | 16621.6 | 4.7 |
| 7627 | Cat Burglary | 11 | completed | 16622.3 | 16681.2 | 59.0 |
| 8842 | Invading Arachnids | 11 | completed | 16682.5 | 16785.0 | 102.5 |
| 8853 | Silk Prison | 11 | completed | 16786.0 | 16877.7 | 91.8 |
| 8816 | Unwinding Webs | 11 | completed | 16902.3 | 16984.2 | 81.9 |
| 7051 | Covert Communications | 11 | completed | 17015.2 | 17015.9 | 0.6 |
| 6981 | Ghost Intel | 11 | completed | 17016.8 | 17068.9 | 52.0 |
| 6982 | Reprogramming Interrogation | 11 | completed | 17069.7 | 17075.3 | 5.6 |
| 6983 | Sum Zero Aggressor | 11 | completed | 17076.2 | 17277.4 | 201.3 |
| 6984 | Divert Attention | 11 | completed | 17278.2 | 17424.6 | 146.3 |
| 6985 | Going Out with a Blast | 11 | completed | 17425.4 | 17582.4 | 157.0 |
| 6986 | Shoot for the Stars | 11 | completed | 17583.1 | 17670.6 | 87.5 |
| 6987 | Invasive Intelligence | 11 | completed | 17672.1 | 17840.1 | 168.1 |
| 6990 | Research and Development | 11 | completed | 17843.4 | 18048.8 | 205.4 |
| 6989 | Listen Like Shadows | 11 | completed | 18065.1 | 18185.1 | 120.1 |
| 8825 | Popping Spiders | 11 | completed | 18186.3 | 18202.8 | 16.5 |
| 6961 | A Meeting of Minds | 12 | completed | 18214.7 | 18252.7 | 38.0 |
| 6995 | Primal Extraction | 12 | accepted | 18253.4 |  |  |
| 6953 | Trespasser | 12 | completed | 18254.3 | 18278.9 | 24.7 |
| 6957 | Further Analysis | 12 | completed | 18280.1 | 18656.6 | 376.5 |
| 6955 | Seeking the Source | 12 | completed | 18710.4 | 18839.5 | 129.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 18840.3 | 18900.5 | 60.2 |
| 6964 | Spilling Lifeblood | 12 | completed | 18901.3 | 19020.1 | 118.8 |
| 6959 | Horizon | 12 | completed | 19065.0 | 19125.5 | 60.5 |
| 6960 | Revealing the Source | 12 | completed | 19126.6 | 19130.6 | 4.1 |
| 6952 | Primal Blades | 12 | completed | 19131.4 | 19882.2 | 750.8 |
| 6978 | Auger Enhancements | 12 | completed | 19892.6 | 20029.4 | 136.7 |
| 6909 | Botched Negotiations | 12 | completed | 20030.1 | 20169.6 | 139.5 |
| 6979 | Godwood Ascension | 12 | completed | 20170.5 | 20263.9 | 93.4 |
| 6966 | Sapwork | 12 | completed | 20265.1 | 20423.6 | 158.5 |
| 6954 | Alchemy Hunt | 12 | completed | 20424.4 | 20960.3 | 535.9 |
| 7028 | Surf's Way Up | 12 | completed | 20963.3 | 21086.3 | 123.0 |
| 7027 | Data Mining | 12 | completed | 21087.0 | 21093.5 | 6.6 |
| 6962 | A Caring Nurturer | 12 | completed | 21112.8 | 21150.4 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 21151.1 | 21175.0 | 23.9 |
| 9073 | Protective Weaves | 12 | completed | 21218.6 | 21241.6 | 23.0 |
| 4830 | Dangerous Science | 12 | completed | 21418.5 | 21451.1 | 32.6 |
| 4978 | Coming in Hot! | 12 | completed | 21451.9 | 21498.3 | 46.4 |
| 4856 | The Best Offense | 12 | completed | 21499.1 | 21770.4 | 271.3 |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |

## Counters

- action_set_updates: 10
- activations: 352
- amps_taken: 12
- attackers_cleared: 151
- bags_equipped: 1
- bags_full: 53
- cast_refused_0x35: 558
- cast_refused_0xB6: 367
- cast_refused_0xD: 76
- cast_refused_0xF: 15
- casts: 5821
- client_packets_received: 593344
- combat_log_entries: 35408
- csi_answered: 33
- deaths: 8
- equipped_upgrades: 23
- events_finished: 1
- events_joined: 1
- fight_notes: 15
- fight_seconds: 3610
- fight_secs_died: 2
- fight_secs_futile: 128
- fight_secs_goal: 14
- fight_secs_killed: 3286
- fight_secs_timeout: 180
- fights_died: 1
- fights_futile: 11
- fights_goal: 2
- fights_killed: 498
- fights_timeout: 3
- fights_unfinished: 17
- group_quests_skipped: 10
- holdouts_ended: 5
- holocrypt_wakes: 5
- item_uses: 12
- items_discarded: 315
- items_sold: 70
- junk_deleted: 262
- kills: 498
- loot_granted: 1025
- loot_offered: 1030
- metres_straight: 132867.09056433072
- metres_walked: 133057.95549842741
- move_corrections: 1
- objective_attempts: 349
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 12
- quest_abilities_granted: 16
- quest_abilities_removed: 16
- quest_ability_casts: 56
- quests_completed: 201
- repairs: 3
- retreats: 1
- server_warnings_by_tag: {'Challenge': 39, 'Instance': 1, 'MoveCheck': 1, 'Terrain': 1, 'ZoneChange': 29, 'ZoneMap': 2, 'untagged': 3}
- spell_cast_notes: 29
- spells_started: 38089
- taxi_flights: 4
- taxi_gate_other_world: 6
- taxi_no_margin: 15
- taxi_no_no_node_near_target: 310
- taxi_no_no_unlocked_nodes: 75
- taxi_no_no_vendor_in_reach: 355
- taxi_notes: 80
- taxi_s: 580
- teleports: 82
- time_combat_s: 3913
- time_dialog_s: 147
- time_housekeeping_s: 77
- time_loot_s: 414
- time_overhead_s: 723
- time_pump_s: 21388
- time_recover_s: 619
- time_side_s: 76
- time_stuck_s: 33
- time_travel_s: 14569
- time_using_s: 1232
- training_room_entries: 1
- travel_calls: 765
- turn_in_room_made: 0
- units_credited: 415
- units_missed: 4
- vacuums: 494
- xp_kill: 33026
- xp_kill_events: 533
- xp_other: 1850
- xp_quest: 65178
- xp_rest_bonus: 0
- zone_changes: 394
