# Day one: warrior (Exile), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `c6d8bd51` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 14460.7 s (budget 14400 s) |
| Quests | 179 completed of 190 attempted |
| Deaths | 31 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.1 |
| 4 | 637.6 |
| 5 | 1022.5 |
| 6 | 1175.1 |
| 7 | 1806.5 |
| 8 | 2071.7 |
| 9 | 2651.0 |
| 10 | 3453.8 |
| 11 | 4226.2 |
| 12 | 5248.5 |
| 13 | 8592.1 |
| 14 | 12198.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.3 | 229.5 | 221.2 |
| 3667 | The Tower | 3 | completed | 230.0 | 232.0 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 232.6 | 341.7 | 109.1 |
| 8961 | Wreckage Refuge | 3 | completed | 342.7 | 343.2 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 344.0 | 344.6 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 345.5 | 346.1 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 346.9 | 347.5 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 348.0 | 637.6 | 289.6 |
| 3741 | Scattered Supplies | 4 | completed | 638.3 | 646.9 | 8.6 |
| 3886 | Fiery Distraction | 4 | completed | 647.5 | 653.8 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 654.5 | 803.5 | 149.0 |
| 4526 | Spatial Anomaly | 4 | completed | 804.2 | 806.2 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 807.1 | 812.0 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 813.1 | 813.6 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 814.6 | 815.2 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 815.9 | 1068.0 | 252.1 |
| 3963 | More Important Than Revenge | 5 | completed | 1068.6 | 1071.2 | 2.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1072.0 | 1076.5 | 4.6 |
| 8962 | A Banner Day | 5 | completed | 1077.4 | 1077.9 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1079.0 | 1080.0 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 1080.6 | 1148.4 | 67.9 |
| 9153 | A Widow's Closure | 4 | completed | 1149.7 | 1150.3 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1151.5 | 1167.9 | 16.3 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1168.5 | 1169.2 | 0.7 |
| 4541 | Troublesome Tremors | 6 | completed | 1169.8 | 1175.1 | 5.3 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1175.7 |  |  |
| 4544 | Sweep and Clear | 6 | completed | 1559.3 | 1567.3 | 8.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1568.1 | 1574.3 | 6.2 |
| 6680 | Nature's Nightlight | 6 | completed | 1577.1 | 1581.6 | 4.5 |
| 9087 | Touring Woodhaven | 6 | completed | 1582.6 | 1588.5 | 5.9 |
| 8860 | The Protectors of Celestion | 6 | completed | 1589.4 | 1821.3 | 231.9 |
| 6679 | Flower Brigade | 6 | completed | 1593.0 | 1724.3 | 131.2 |
| 6674 | Catch and Release | 6 | completed | 1725.4 | 1745.5 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1746.2 | 1752.9 | 6.8 |
| 6671 | A Fiery Escape | 6 | completed | 1753.5 | 1761.5 | 7.9 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1762.1 | 1807.5 | 45.5 |
| 6672 | Greenbough Guardian | 6 | completed | 1808.1 | 1813.7 | 5.6 |
| 6673 | Firefighting | 6 | completed | 1814.3 | 1820.1 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 1822.6 | 1830.1 | 7.5 |
| 10071 | Support Training: Tanking | 6 | completed | 1831.3 | 1853.1 | 21.8 |
| 6677 | Restoring the Balance | 6 | completed | 1853.7 | 1882.4 | 28.8 |
| 6678 | Dear to My Heart | 6 | completed | 1883.6 | 1885.4 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1886.6 | 1891.4 | 4.8 |
| 8953 | The Algoroc Accord | 6 | completed | 1892.1 | 1892.7 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1893.3 | 1918.7 | 25.4 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1919.3 | 1932.6 | 13.3 |
| 5317 | An Eye for the Color | 6 | completed | 1933.5 | 1934.3 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1935.0 | 1939.9 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1941.1 | 1942.3 | 1.3 |
| 4519 | Protostar SOS | 7 | completed | 1943.0 | 1944.1 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1944.7 | 1949.9 | 5.2 |
| 4528 | Bots Can't Swim | 7 | completed | 1950.5 | 1973.1 | 22.6 |
| 4527 | Irradiated Creatures | 7 | completed | 1973.7 | 2018.9 | 45.2 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2019.7 | 2026.9 | 7.2 |
| 4536 | Yeti Extermination | 7 | completed | 2027.5 | 2071.7 | 44.2 |
| 4946 | Dragged Off.... | 7 | completed | 2072.3 | 2078.5 | 6.2 |
| 3792 | Trapped | 7 | completed | 2079.7 | 2112.0 | 32.3 |
| 4951 | Weapons of War | 7 | completed | 2113.2 | 3002.7 | 889.5 |
| 6619 | The Watcher's Way | 7 | completed | 2114.5 | 2118.1 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2118.7 | 2131.2 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2131.8 | 2227.9 | 96.1 |
| 6621 | Tools of the Trade | 7 | completed | 2228.5 | 2235.5 | 7.0 |
| 6625 | Flush the Ambush | 7 | completed | 2236.4 | 2272.0 | 35.6 |
| 6624 | Composing a Toxoid | 7 | completed | 2272.7 | 2465.5 | 192.8 |
| 6623 | Stitched Together | 7 | completed | 2466.9 | 2478.3 | 11.4 |
| 6628 | A Heralded Horn | 7 | completed | 2479.2 | 2500.7 | 21.5 |
| 6629 | Watcher's Warning | 7 | completed | 2501.3 | 2594.1 | 92.8 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2595.0 | 2595.6 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2596.8 | 2616.2 | 19.4 |
| 6797 | Tampered Signals | 8 | completed | 2616.8 | 2621.3 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2621.9 | 2637.2 | 15.3 |
| 6659 | A Visit to the Doctor | 8 | completed | 2638.1 | 2639.3 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2639.9 | 2651.0 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2651.7 | 2661.8 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2662.4 | 2671.7 | 9.4 |
| 6663 | Relic Calling | 8 | completed | 2672.3 | 2693.7 | 21.4 |
| 6668 | Science Lesson | 8 | completed | 2694.3 | 2700.0 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 2700.6 | 2723.7 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2724.6 | 2727.4 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2728.0 |  |  |
| 6665 | Vegging Out | 8 | completed | 2828.3 | 2861.4 | 33.1 |
| 4971 | Marooned | 8 | completed | 2862.6 | 2864.4 | 1.8 |
| 5284 | Mining Opportunity | 8 | completed | 2865.2 | 2865.8 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 2866.9 | 2873.3 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 2873.9 | 2927.1 | 53.1 |
| 3785 | Unwelcome Guests | 8 | completed | 2927.7 | 3002.2 | 74.5 |
| 3765 | He's the Brains | 8 | completed | 3003.3 | 3106.5 | 103.1 |
| 3766 | They're Back! | 8 | accepted | 3107.1 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 3108.0 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3108.8 | 3243.5 | 134.7 |
| 3782 | Dead Silence | 8 | completed | 3244.5 | 3246.5 | 1.9 |
| 3771 | Disturbing Data | 8 | completed | 3247.5 | 3253.8 | 6.2 |
| 4714 | Miner Savior | 9 | completed | 3254.7 | 3332.0 | 77.3 |
| 5024 | Rotten Roan | 9 | completed | 3332.7 | 3337.6 | 4.9 |
| 3912 | Roan Killers | 9 | completed | 3338.2 | 3544.1 | 205.9 |
| 4764 | A Noble Deed | 9 | completed | 3544.7 | 3546.5 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3547.1 | 3547.7 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3548.3 | 3549.1 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3549.7 | 3553.4 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 3554.0 | 3554.9 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3555.6 | 3560.7 | 5.1 |
| 4705 | Vigilante Justice | 9 | completed | 3561.3 | 3610.3 | 49.0 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3611.1 | 3611.6 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3612.2 | 3790.6 | 178.3 |
| 5021 | Fire and Forget | 9 | completed | 3791.2 | 3814.8 | 23.5 |
| 4109 | Stop the Drilling | 9 | completed | 3835.0 | 3879.4 | 44.4 |
| 7022 | Herbal Remedy | 9 | completed | 3899.6 | 3956.7 | 57.1 |
| 7357 | Trials of a Matria | 9 | completed | 3957.3 | 3958.7 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3959.3 | 3972.5 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3973.1 | 3998.5 | 25.5 |
| 7025 | Sylvan Test of Heart | 9 | completed | 3999.2 | 4073.1 | 73.9 |
| 8759 | Crowning Ceremony | 9 | completed | 4073.7 | 4075.4 | 1.7 |
| 6998 | Gargantuan Tale | 9 | completed | 4076.6 | 4079.8 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 4080.4 | 4226.2 | 145.8 |
| 7000 | Rowsdower at Stake | 9 | completed | 4227.0 | 4233.0 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 4233.6 | 4243.9 | 10.2 |
| 7055 | Wayfarer's Passage | 9 | completed | 4245.0 | 4247.2 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 4248.3 | 4257.1 | 8.8 |
| 7004 | Biting Back | 9 | completed | 4257.7 | 4396.3 | 138.6 |
| 7005 | Risky Riches | 9 | completed | 4397.2 | 4408.9 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 4410.1 | 4412.2 | 2.0 |
| 7590 | Meet the Explorers Union | 10 | completed | 4412.8 | 4413.5 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 4414.1 | 4427.1 | 13.0 |
| 6969 | Making Contact | 10 | completed | 4427.7 | 4437.7 | 10.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4438.4 | 4539.5 | 101.1 |
| 6970 | Follow the Data | 10 | completed | 4540.1 | 4552.6 | 12.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 4553.2 | 4561.8 | 8.5 |
| 6972 | Caretaker Showdown | 10 | completed | 4562.4 | 4570.2 | 7.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4570.9 | 4571.5 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 4572.7 | 4732.6 | 159.8 |
| 8813 | In Memory | 10 | completed | 4733.8 | 4739.4 | 5.6 |
| 5034 | The Lurking Terror | 10 | completed | 4740.6 | 4818.2 | 77.6 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4818.8 | 4821.8 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 4822.5 | 5189.3 | 366.8 |
| 4023 | Gallow's Departed | 9 | completed | 5208.9 | 5248.5 | 39.5 |
| 4723 | Thieving Skeech | 10 | completed | 5268.3 | 5322.3 | 54.0 |
| 3915 | A Freebot Puzzle | 10 | completed | 5323.3 | 5396.8 | 73.5 |
| 3927 | The War On Slush | 10 | completed | 5398.0 | 5407.1 | 9.2 |
| 3925 | Slushed Away | 10 | completed | 5407.9 | 6108.8 | 700.9 |
| 8857 | Crushing the Crowes | 10 | completed | 6128.6 | 6148.3 | 19.7 |
| 4711 | Prohibition | 10 | completed | 6168.4 | 6214.3 | 45.8 |
| 4718 | Rummage for Clues | 10 | completed | 6215.3 | 6263.3 | 48.0 |
| 6973 | Careful Pickings | 10 | completed | 6283.7 | 6392.9 | 109.2 |
| 8825 | Popping Spiders | 11 | completed | 6394.1 | 6400.9 | 6.9 |
| 8816 | Unwinding Webs | 11 | completed | 6401.8 | 6407.6 | 5.8 |
| 8842 | Invading Arachnids | 11 | completed | 6408.5 | 6918.5 | 509.9 |
| 8853 | Silk Prison | 11 | completed | 6938.3 | 6984.7 | 46.5 |
| 7051 | Covert Communications | 11 | completed | 7004.7 | 7024.4 | 19.7 |
| 6981 | Ghost Intel | 11 | completed | 7044.2 | 7107.0 | 62.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 7126.8 | 7167.1 | 40.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 7187.7 | 7973.6 | 785.8 |
| 6984 | Divert Attention | 11 | completed | 7974.4 | 7981.2 | 6.8 |
| 6985 | Going Out with a Blast | 11 | completed | 7982.0 | 7989.5 | 7.5 |
| 6986 | Shoot for the Stars | 11 | completed | 7990.3 | 7993.4 | 3.1 |
| 6987 | Invasive Intelligence | 11 | accepted | 7994.2 |  |  |
| 6990 | Research and Development | 11 | completed | 8009.2 | 8240.5 | 231.3 |
| 6989 | Listen Like Shadows | 11 | completed | 8260.6 | 8306.5 | 46.0 |
| 7617 | Rockridge Rascals | 11 | completed | 8327.0 | 8463.3 | 136.3 |
| 7618 | Small But Effective | 11 | completed | 8485.1 | 8526.8 | 41.6 |
| 7627 | Cat Burglary | 11 | completed | 8546.6 | 8592.1 | 45.5 |
| 5408 | A Grim Inquisition | 11 | completed | 8612.4 | 9159.3 | 546.9 |
| 4737 | Freedom at Any Cost | 11 | completed | 9160.1 | 9165.9 | 5.9 |
| 4741 | Breakout | 11 | completed | 9166.8 | 9179.3 | 12.5 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 9180.2 | 9725.0 | 544.8 |
| 4743 | Fiery Vengeance | 11 | accepted | 9745.0 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 9823.2 | 10244.8 | 421.6 |
| 4294 | A Call to Arm | 11 | completed | 10245.7 | 10248.9 | 3.2 |
| 3939 | Alpha Strike | 11 | completed | 10249.7 | 10327.7 | 78.0 |
| 3930 | The Final Showdown | 11 | completed | 10347.6 | 10448.0 | 100.4 |
| 5425 | Gallow's Savior | 11 | completed | 10467.9 | 10488.0 | 20.1 |
| 3918 | Too Many Girrok! | 11 | completed | 10508.1 | 10980.0 | 471.9 |
| 4771 | Automated Demolition | 11 | accepted | 11000.1 |  |  |
| 4830 | Dangerous Science | 12 | completed | 11078.2 | 11079.4 | 1.1 |
| 4978 | Coming in Hot! | 12 | completed | 11080.2 | 11101.6 | 21.4 |
| 4856 | The Best Offense | 12 | completed | 11121.5 | 11640.3 | 518.8 |
| 4842 | Power Surge | 12 | completed | 11641.2 | 11645.9 | 4.7 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 11646.7 | 11651.9 | 5.2 |
| 5465 | Shields Up | 12 | completed | 11652.7 | 11663.6 | 10.9 |
| 4989 | Clear a Path to Belle | 12 | completed | 11664.4 | 11999.9 | 335.4 |
| 5469 | Scientific Sampling | 12 | completed | 12000.7 | 12798.9 | 798.2 |
| 4826 | Power Struggle  | 12 | completed | 12818.7 | 12838.8 | 20.1 |
| 4984 | Death from Above | 12 | completed | 12858.8 | 12931.0 | 72.2 |
| 7635 | Augmentation Case Study | 12 | completed | 12951.2 | 13093.1 | 141.9 |
| 4987 | Spawned Out | 12 | accepted | 13112.9 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 13360.1 | 14127.8 | 767.7 |
| 4982 | Following Orders | 12 | accepted | 14148.1 |  |  |
| 6961 | A Meeting of Minds | 12 | completed | 14226.2 | 14266.3 | 40.1 |
| 6995 | Primal Extraction | 12 | accepted | 14286.2 |  |  |
| 6953 | Trespasser | 12 | completed | 14306.1 | 14346.2 | 40.1 |
| 6957 | Further Analysis | 12 | accepted | 14366.1 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (1 s last) |  |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | activate [33126]; objective text: "Hack $m(creature=33126)"; progress 3/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | location [{51, {3211.072021, -898.179871, -2157.401855}}]; objective text: "Return to Shroud Gloom"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4771  |  | the quest's item 12452 is not in the bags |  |
| objective_stuck | 1 | 4771 Automated Demolition | the objective didn't advance in three tries | {:use_item, 12452, [17581]}; objective text: "Use $m(creature=17573) to destroy $m(creature=17581) "; progress 0/3 after 3 attempts (0 s last) |  |
| no_live_target | 3 | 4987  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [20996] near their spawns in world 51 |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 0/1000 after 3 attempts (7 s last) |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 8
- action_set_in_combat: 217
- action_set_updates: 6
- activations: 418
- amps_taken: 8
- bags_full: 270
- cast_refused_0x33: 94
- cast_refused_0xD: 46
- cast_refused_0xF: 220
- casts: 6907
- client_packets_received: 258533
- combat_log_entries: 9895
- creatures_avoided: 3
- csi_answered: 37
- deaths: 31
- equipped_upgrades: 7
- fight_notes: 23
- fight_seconds: 3828
- fight_secs_died: 97
- fight_secs_futile: 120
- fight_secs_goal: 12
- fight_secs_killed: 3599
- fights_died: 18
- fights_futile: 5
- fights_goal: 2
- fights_killed: 304
- fights_unfinished: 25
- group_quests_skipped: 10
- holocrypt_wakes: 21
- junk_deleted: 14
- kills: 304
- loot_granted: 621
- loot_offered: 633
- objective_attempts: 367
- quest_abilities_granted: 35
- quest_abilities_removed: 15
- quest_ability_casts: 39
- quests_completed: 179
- repairs: 6
- repairs_refused: 1
- retreats: 16
- server_warnings_by_tag: {'Ability': 225, 'Challenge': 9, 'Repair': 1, 'Terrain': 1}
- spells_started: 15806
- teleports: 89
- time_combat_s: 3996
- time_dialog_s: 116
- time_housekeeping_s: 43
- time_loot_s: 285
- time_overhead_s: 251
- time_pump_s: 14209
- time_recover_s: 8566
- time_stuck_s: 514
- time_travel_s: 464
- time_using_s: 741
- training_room_entries: 1
- vacuums: 275
- xp_kill: 21943
- xp_kill_events: 346
- xp_other: 1546
- xp_quest: 61005
- xp_rest_bonus: 0
- zone_changes: 347
