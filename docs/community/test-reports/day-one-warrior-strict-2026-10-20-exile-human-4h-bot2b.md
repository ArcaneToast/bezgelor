# Day one: warrior (Exile), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `9aae214e` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 14460.5 s (budget 14400 s) |
| Quests | 172 completed of 183 attempted |
| Deaths | 46 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.2 |
| 4 | 613.2 |
| 5 | 983.9 |
| 6 | 1152.8 |
| 7 | 1871.5 |
| 8 | 2177.7 |
| 9 | 2861.2 |
| 10 | 3673.6 |
| 11 | 4480.1 |
| 12 | 6015.3 |
| 13 | 9740.1 |
| 14 | 13544.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 7.2 | 245.8 | 238.6 |
| 3667 | The Tower | 3 | completed | 246.4 | 248.3 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 248.9 | 355.2 | 106.3 |
| 8961 | Wreckage Refuge | 3 | completed | 356.1 | 356.7 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 357.5 | 358.1 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 359.0 | 359.5 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 360.4 | 360.9 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 361.5 | 613.2 | 251.7 |
| 3741 | Scattered Supplies | 4 | completed | 613.9 | 622.5 | 8.6 |
| 3886 | Fiery Distraction | 4 | completed | 623.1 | 629.4 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 630.1 | 784.0 | 153.9 |
| 4526 | Spatial Anomaly | 4 | completed | 784.7 | 786.8 | 2.1 |
| 3673 | Contact with Thayd | 4 | completed | 787.6 | 792.6 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 793.6 | 794.2 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 795.2 | 795.7 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 796.4 | 1055.8 | 259.3 |
| 3963 | More Important Than Revenge | 5 | completed | 1056.3 | 1059.1 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 1059.8 | 1064.3 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 1065.1 | 1065.7 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1066.7 | 1067.7 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 1068.3 | 1126.6 | 58.4 |
| 9153 | A Widow's Closure | 4 | completed | 1127.8 | 1128.4 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1129.6 | 1145.9 | 16.4 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1146.5 | 1147.2 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1147.8 | 1152.8 | 5.1 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1153.4 |  |  |
| 4544 | Sweep and Clear | 6 | completed | 1538.6 | 1546.5 | 7.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1547.1 | 1552.4 | 5.2 |
| 6680 | Nature's Nightlight | 6 | completed | 1555.0 | 1559.4 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1560.5 | 1566.2 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1567.1 | 1885.9 | 318.9 |
| 6679 | Flower Brigade | 6 | completed | 1570.6 | 1738.7 | 168.1 |
| 6674 | Catch and Release | 6 | completed | 1739.8 | 1759.9 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1760.5 | 1767.3 | 6.7 |
| 6671 | A Fiery Escape | 6 | completed | 1767.9 | 1775.8 | 7.9 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1776.4 | 1872.4 | 96.0 |
| 6672 | Greenbough Guardian | 6 | completed | 1873.0 | 1878.3 | 5.4 |
| 6673 | Firefighting | 6 | completed | 1879.0 | 1884.7 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 1887.1 | 1894.7 | 7.6 |
| 10071 | Support Training: Tanking | 6 | completed | 1895.9 | 1916.4 | 20.6 |
| 6677 | Restoring the Balance | 6 | completed | 1917.0 | 1945.7 | 28.7 |
| 6678 | Dear to My Heart | 6 | completed | 1946.7 | 1948.5 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1949.7 | 1954.4 | 4.7 |
| 8953 | The Algoroc Accord | 6 | completed | 1955.1 | 1955.7 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1956.3 | 1981.5 | 25.2 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1982.1 | 1995.3 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 1996.2 | 1997.0 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1997.7 | 2002.5 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 2003.7 | 2004.9 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 2005.5 | 2006.6 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 2007.2 | 2012.3 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2012.9 | 2035.5 | 22.6 |
| 4527 | Irradiated Creatures | 7 | completed | 2036.1 | 2088.3 | 52.2 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2089.1 | 2096.1 | 7.0 |
| 4536 | Yeti Extermination | 7 | completed | 2096.7 | 2177.7 | 81.0 |
| 4946 | Dragged Off.... | 7 | completed | 2178.4 | 2184.5 | 6.2 |
| 3792 | Trapped | 7 | completed | 2185.8 | 2235.3 | 49.5 |
| 4951 | Weapons of War | 7 | completed | 2236.5 | 3221.9 | 985.3 |
| 6619 | The Watcher's Way | 7 | completed | 2237.7 | 2241.3 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2242.0 | 2254.4 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2255.0 | 2349.3 | 94.2 |
| 6621 | Tools of the Trade | 7 | completed | 2349.9 | 2356.8 | 6.9 |
| 6625 | Flush the Ambush | 7 | completed | 2357.7 | 2457.8 | 100.1 |
| 6624 | Composing a Toxoid | 7 | completed | 2458.4 | 2647.6 | 189.3 |
| 6623 | Stitched Together | 7 | completed | 2649.0 | 2660.3 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 2661.2 | 2684.1 | 22.9 |
| 6629 | Watcher's Warning | 7 | completed | 2684.7 | 2794.5 | 109.8 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2795.4 | 2796.0 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2797.2 | 2838.5 | 41.3 |
| 6797 | Tampered Signals | 8 | completed | 2839.1 | 2843.6 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2844.2 | 2861.2 | 17.0 |
| 6659 | A Visit to the Doctor | 8 | completed | 2862.2 | 2863.4 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2864.0 | 2875.1 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2875.7 | 2885.8 | 10.1 |
| 6662 | Grave Robbery | 8 | completed | 2886.4 | 2895.7 | 9.3 |
| 6663 | Relic Calling | 8 | completed | 2896.3 | 2921.6 | 25.2 |
| 6668 | Science Lesson | 8 | completed | 2922.2 | 2927.8 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 2928.4 | 2951.5 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2952.4 | 2955.2 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2955.8 |  |  |
| 6665 | Vegging Out | 8 | completed | 3032.5 | 3062.4 | 29.9 |
| 4971 | Marooned | 8 | completed | 3063.6 | 3065.4 | 1.8 |
| 5284 | Mining Opportunity | 8 | completed | 3066.2 | 3066.8 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 3067.9 | 3074.4 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 3075.0 | 3142.7 | 67.7 |
| 3785 | Unwelcome Guests | 8 | completed | 3143.3 | 3221.3 | 78.0 |
| 3765 | He's the Brains | 8 | completed | 3222.5 | 3280.1 | 57.6 |
| 3766 | They're Back! | 8 | accepted | 3280.7 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 3281.6 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3282.4 | 3430.0 | 147.6 |
| 3782 | Dead Silence | 8 | completed | 3431.1 | 3433.0 | 1.9 |
| 3771 | Disturbing Data | 8 | completed | 3434.1 | 3440.4 | 6.3 |
| 4714 | Miner Savior | 9 | completed | 3441.3 | 3518.3 | 76.9 |
| 5024 | Rotten Roan | 9 | completed | 3518.9 | 3523.9 | 4.9 |
| 3912 | Roan Killers | 9 | completed | 3524.5 | 3759.2 | 234.7 |
| 4764 | A Noble Deed | 9 | completed | 3778.9 | 3799.7 | 20.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3800.3 | 3800.9 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3801.5 | 3802.3 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3802.9 | 3806.6 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 3807.2 | 3808.1 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3808.8 | 3813.9 | 5.2 |
| 4705 | Vigilante Justice | 9 | completed | 3814.5 | 3941.9 | 127.3 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3943.5 | 3944.1 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3944.7 | 4108.6 | 163.9 |
| 5021 | Fire and Forget | 9 | completed | 4109.3 | 4113.8 | 4.6 |
| 4109 | Stop the Drilling | 9 | completed | 4115.2 | 4139.1 | 23.9 |
| 7022 | Herbal Remedy | 9 | completed | 4159.3 | 4216.5 | 57.2 |
| 7357 | Trials of a Matria | 9 | completed | 4217.1 | 4218.5 | 1.4 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 4219.1 | 4232.5 | 13.4 |
| 7024 | Sylvan Test of Courage | 9 | completed | 4233.1 | 4260.0 | 26.9 |
| 7025 | Sylvan Test of Heart | 9 | completed | 4260.6 | 4324.5 | 63.9 |
| 8759 | Crowning Ceremony | 9 | completed | 4325.1 | 4326.9 | 1.7 |
| 6998 | Gargantuan Tale | 9 | completed | 4328.1 | 4331.2 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 4331.9 | 4480.1 | 148.2 |
| 7000 | Rowsdower at Stake | 9 | completed | 4480.9 | 4487.0 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 4487.6 | 4497.9 | 10.3 |
| 7055 | Wayfarer's Passage | 9 | completed | 4499.0 | 4501.2 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 4502.3 | 4511.2 | 8.9 |
| 7004 | Biting Back | 9 | completed | 4511.8 | 4659.2 | 147.4 |
| 7005 | Risky Riches | 9 | completed | 4660.1 | 4671.9 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 4673.1 | 4675.2 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 4675.8 | 4676.4 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 4677.1 | 4690.3 | 13.2 |
| 6969 | Making Contact | 10 | completed | 4690.9 | 4701.1 | 10.2 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4701.8 | 4791.9 | 90.1 |
| 6970 | Follow the Data | 10 | completed | 4792.5 | 4805.1 | 12.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 4805.7 | 4814.3 | 8.6 |
| 6972 | Caretaker Showdown | 10 | completed | 4814.9 | 4822.7 | 7.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4823.4 | 4824.0 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 4825.3 | 5059.3 | 234.1 |
| 8813 | In Memory | 10 | completed | 5060.7 | 5066.3 | 5.6 |
| 5034 | The Lurking Terror | 10 | completed | 5067.5 | 5141.9 | 74.3 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 5161.6 | 5221.6 | 60.0 |
| 4785 | Emergency Extraction | 10 | completed | 5241.3 | 6015.3 | 774.1 |
| 4023 | Gallow's Departed | 9 | completed | 6035.1 | 6075.0 | 39.9 |
| 4723 | Thieving Skeech | 10 | completed | 6094.8 | 6148.8 | 54.0 |
| 3915 | A Freebot Puzzle | 10 | completed | 6149.9 | 6222.0 | 72.1 |
| 3927 | The War On Slush | 10 | completed | 6223.1 | 6232.3 | 9.2 |
| 3925 | Slushed Away | 10 | completed | 6233.1 | 6958.0 | 724.9 |
| 8857 | Crushing the Crowes | 10 | completed | 6977.8 | 6997.5 | 19.7 |
| 4711 | Prohibition | 10 | completed | 7017.6 | 7062.0 | 44.4 |
| 4718 | Rummage for Clues | 10 | accepted | 7082.3 |  |  |
| 6973 | Careful Pickings | 10 | completed | 7143.6 | 7151.2 | 7.6 |
| 8825 | Popping Spiders | 11 | completed | 7152.3 | 7159.1 | 6.8 |
| 8816 | Unwinding Webs | 11 | completed | 7159.9 | 7165.6 | 5.8 |
| 8842 | Invading Arachnids | 11 | completed | 7166.5 | 7814.1 | 647.6 |
| 8853 | Silk Prison | 11 | completed | 7814.9 | 7823.4 | 8.4 |
| 7051 | Covert Communications | 11 | completed | 7824.4 | 7825.1 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 7825.9 | 7831.7 | 5.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 7832.5 | 7834.8 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 7836.4 | 8346.7 | 510.3 |
| 6984 | Divert Attention | 11 | accepted | 8366.5 |  |  |
| 6987 | Invasive Intelligence | 11 | accepted | 8500.3 |  |  |
| 6990 | Research and Development | 11 | completed | 8600.6 | 8838.0 | 237.4 |
| 6989 | Listen Like Shadows | 11 | completed | 8858.1 | 8904.1 | 46.0 |
| 7617 | Rockridge Rascals | 11 | completed | 8924.5 | 9058.8 | 134.3 |
| 7618 | Small But Effective | 11 | completed | 9078.6 | 9120.2 | 41.5 |
| 7627 | Cat Burglary | 11 | completed | 9140.0 | 9185.4 | 45.4 |
| 5408 | A Grim Inquisition | 11 | completed | 9205.7 | 9740.1 | 534.4 |
| 4737 | Freedom at Any Cost | 11 | completed | 9759.9 | 9805.9 | 45.9 |
| 4741 | Breakout | 11 | completed | 9806.7 | 9857.4 | 50.7 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 9858.3 | 10507.5 | 649.2 |
| 4743 | Fiery Vengeance | 11 | accepted | 10527.5 |  |  |
| 4294 | A Call to Arm | 11 | completed | 10588.4 | 10591.6 | 3.2 |
| 3939 | Alpha Strike | 11 | completed | 10592.5 | 10662.7 | 70.2 |
| 3930 | The Final Showdown | 11 | completed | 10682.5 | 10796.1 | 113.6 |
| 5425 | Gallow's Savior | 11 | completed | 10796.9 | 10798.0 | 1.1 |
| 3918 | Too Many Girrok! | 11 | completed | 10799.1 | 11267.8 | 468.7 |
| 4771 | Automated Demolition | 11 | accepted | 11287.8 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 11359.9 | 11750.0 | 390.2 |
| 4830 | Dangerous Science | 12 | completed | 11769.9 | 11790.0 | 20.1 |
| 4978 | Coming in Hot! | 12 | completed | 11809.9 | 11850.4 | 40.6 |
| 4856 | The Best Offense | 12 | completed | 11851.3 | 12478.5 | 627.2 |
| 4842 | Power Surge | 12 | completed | 12498.5 | 12542.5 | 44.1 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 12543.5 | 12548.7 | 5.2 |
| 5465 | Shields Up | 12 | completed | 12549.5 | 12560.4 | 10.9 |
| 4989 | Clear a Path to Belle | 12 | completed | 12561.2 | 12827.9 | 266.6 |
| 5469 | Scientific Sampling | 12 | completed | 12847.7 | 13488.0 | 640.3 |
| 4826 | Power Struggle  | 12 | completed | 13508.1 | 13528.4 | 20.3 |
| 4984 | Death from Above | 12 | completed | 13529.3 | 13544.4 | 15.1 |
| 7635 | Augmentation Case Study | 12 | completed | 13545.6 | 13554.5 | 8.9 |
| 4987 | Spawned Out | 12 | accepted | 13555.3 |  |  |
| 5318 | Grafted Gronyx | 12 | accepted | 13676.5 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (14 s last) |  |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4718 Rummage for Clues | the objective didn't advance in three tries | {:mixed, [17269], []}; objective text: "Search for $(vitem=415) in $m(creature=17269)"; progress 1/4 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 6984 Divert Attention | the objective didn't advance in three tries | activate [33038, 33039, 33040, 33041]; objective text: "Plant Explosives"; progress 2/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6984 Divert Attention | the objective didn't advance in three tries | location [{51, {3461.919922, -931.374695, -1741.517334}}]; objective text: "Find and climb the ramp to the ICI Command Area"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | activate [33126]; objective text: "Hack $m(creature=33126)"; progress 3/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | location [{51, {3211.072021, -898.179871, -2157.401855}}]; objective text: "Return to Shroud Gloom"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4771  |  | the quest's item 12452 is not in the bags |  |
| objective_stuck | 1 | 4771 Automated Demolition | the objective didn't advance in three tries | {:use_item, 12452, [17581]}; objective text: "Use $m(creature=17573) to destroy $m(creature=17581) "; progress 0/3 after 3 attempts (0 s last) |  |
| no_live_target | 3 | 4987  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [20996] near their spawns in world 51 |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 0/1000 after 3 attempts (6 s last) |  |

## Counters

- action_set_dead_retry: 18
- action_set_in_combat: 196
- action_set_updates: 6
- activations: 401
- amps_taken: 8
- bags_full: 285
- cast_refused_0x33: 119
- cast_refused_0xD: 44
- cast_refused_0xF: 201
- casts: 7099
- client_packets_received: 274209
- combat_log_entries: 10723
- creatures_avoided: 5
- csi_answered: 37
- deaths: 46
- equipped_upgrades: 5
- fight_notes: 33
- fight_seconds: 3936
- fight_secs_died: 256
- fight_secs_futile: 147
- fight_secs_goal: 12
- fight_secs_killed: 3521
- fights_died: 27
- fights_futile: 6
- fights_goal: 2
- fights_killed: 314
- fights_unfinished: 35
- group_quests_skipped: 10
- holocrypt_wakes: 29
- junk_deleted: 13
- kills: 314
- loot_granted: 619
- loot_offered: 634
- objective_attempts: 368
- quest_abilities_granted: 43
- quest_abilities_removed: 14
- quest_ability_casts: 38
- quests_completed: 172
- repairs: 9
- retreats: 23
- server_warnings_by_tag: {'Ability': 214, 'Challenge': 16, 'Terrain': 1}
- spells_started: 16437
- teleports: 109
- time_combat_s: 4114
- time_dialog_s: 111
- time_housekeeping_s: 41
- time_loot_s: 298
- time_overhead_s: 245
- time_pump_s: 14223
- time_recover_s: 8515
- time_stuck_s: 615
- time_travel_s: 432
- time_using_s: 704
- training_room_entries: 1
- vacuums: 285
- xp_kill: 19960
- xp_kill_events: 360
- xp_other: 1546
- xp_quest: 56948
- xp_rest_bonus: 0
- zone_changes: 353
