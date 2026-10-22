# Day one: warrior (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `827d6e66` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 14460.6 s (budget 14400 s) |
| Quests | 180 completed of 189 attempted |
| Deaths | 12 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.0 |
| 4 | 593.7 |
| 5 | 969.6 |
| 6 | 1292.6 |
| 7 | 1640.7 |
| 8 | 2027.4 |
| 9 | 2620.0 |
| 10 | 3525.7 |
| 11 | 4092.2 |
| 12 | 4979.1 |
| 13 | 8546.0 |
| 14 | 12744.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 9.2 | 217.5 | 208.3 |
| 3667 | The Tower | 3 | completed | 218.0 | 220.0 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 220.6 | 339.8 | 119.2 |
| 8961 | Wreckage Refuge | 3 | completed | 340.7 | 341.3 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 342.1 | 342.7 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 343.6 | 344.1 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 345.0 | 345.6 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 346.1 | 593.7 | 247.6 |
| 3741 | Scattered Supplies | 4 | completed | 594.4 | 615.1 | 20.7 |
| 3886 | Fiery Distraction | 4 | completed | 615.8 | 630.1 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 630.8 | 767.7 | 136.9 |
| 4526 | Spatial Anomaly | 4 | completed | 768.5 | 770.5 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 771.4 | 780.9 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 782.0 | 782.6 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 783.6 | 784.1 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 784.9 | 999.5 | 214.6 |
| 3963 | More Important Than Revenge | 5 | completed | 1000.0 | 1235.5 | 235.5 |
| 8962 | A Banner Day | 5 | completed | 1002.7 | 1003.3 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1003.9 | 1012.9 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 1013.9 | 1014.8 | 1.0 |
| 9153 | A Widow's Closure | 4 | completed | 1238.3 | 1238.9 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1240.1 | 1255.4 | 15.3 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1256.0 | 1256.6 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1257.2 | 1268.2 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 1268.8 | 1292.5 | 23.6 |
| 4544 | Sweep and Clear | 6 | completed | 1293.2 | 1313.1 | 19.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1313.9 | 1319.3 | 5.4 |
| 10037 | Support Training: Tanking | 6 | accepted | 1320.0 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 1359.2 | 1363.6 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1364.6 | 1370.3 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1371.2 | 2115.5 | 744.3 |
| 6679 | Flower Brigade | 6 | completed | 1374.7 | 1507.1 | 132.3 |
| 6674 | Catch and Release | 6 | completed | 1508.4 | 1531.0 | 22.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1532.6 | 1549.3 | 16.7 |
| 6671 | A Fiery Escape | 6 | completed | 1549.9 | 1560.0 | 10.1 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1561.5 | 1624.2 | 62.8 |
| 6672 | Greenbough Guardian | 6 | accepted | 1624.8 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1637.8 | 1640.7 | 2.8 |
| 6677 | Restoring the Balance | 6 | completed | 1641.8 | 1664.5 | 22.7 |
| 10071 | Support Training: Tanking | 6 | completed | 1665.1 | 1685.8 | 20.7 |
| 4948 | Release the Hounds  | 6 | completed | 1687.0 | 1697.7 | 10.7 |
| 8953 | The Algoroc Accord | 6 | completed | 1699.3 | 1700.0 | 0.6 |
| 3780 | Deadstar Annihilation | 6 | completed | 1700.6 | 1751.6 | 51.1 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1752.2 | 1814.5 | 62.2 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1815.9 | 1829.1 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 1830.0 | 1830.8 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1831.5 | 1836.3 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1837.5 | 1838.7 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1839.4 | 1840.4 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1841.0 | 1852.1 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1852.9 | 1875.5 | 22.6 |
| 4527 | Irradiated Creatures | 7 | completed | 1876.1 | 1924.0 | 48.0 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1924.8 | 1939.9 | 15.1 |
| 4536 | Yeti Extermination | 7 | completed | 1940.8 | 1959.6 | 18.8 |
| 4946 | Dragged Off.... | 7 | completed | 1960.4 | 1974.5 | 14.2 |
| 3792 | Trapped | 7 | completed | 1975.8 | 2026.6 | 50.8 |
| 4951 | Weapons of War | 7 | completed | 2028.6 | 2097.0 | 68.4 |
| 6619 | The Watcher's Way | 7 | completed | 2098.2 | 2101.8 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2102.4 | 2114.9 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2116.2 | 2210.1 | 93.9 |
| 6621 | Tools of the Trade | 7 | completed | 2211.7 | 2226.7 | 15.0 |
| 6625 | Flush the Ambush | 7 | completed | 2227.6 | 2296.2 | 68.7 |
| 6624 | Composing a Toxoid | 7 | completed | 2296.8 | 2415.6 | 118.7 |
| 6623 | Stitched Together | 7 | completed | 2417.0 | 2428.3 | 11.4 |
| 6628 | A Heralded Horn | 7 | completed | 2431.2 | 2466.2 | 35.0 |
| 6629 | Watcher's Warning | 7 | completed | 2466.8 | 2550.7 | 83.8 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2551.8 | 2552.3 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2553.6 | 2574.3 | 20.7 |
| 6797 | Tampered Signals | 8 | completed | 2575.7 | 2588.2 | 12.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2588.9 | 2605.3 | 16.5 |
| 6659 | A Visit to the Doctor | 8 | completed | 2607.1 | 2608.3 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2608.9 | 2620.0 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2620.7 | 2630.8 | 10.1 |
| 6662 | Grave Robbery | 8 | completed | 2631.4 | 2641.0 | 9.5 |
| 6663 | Relic Calling | 8 | completed | 2641.7 | 2665.3 | 23.6 |
| 6668 | Science Lesson | 8 | completed | 2666.1 | 2671.8 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 2672.4 | 2695.6 | 23.2 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2696.5 | 2699.3 | 2.9 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2700.0 |  |  |
| 6665 | Vegging Out | 8 | completed | 2870.3 | 2912.8 | 42.5 |
| 4971 | Marooned | 8 | completed | 2914.2 | 2919.0 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 2920.1 | 2920.6 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 2921.7 | 2955.5 | 33.8 |
| 4952 | DRED Reckoning | 8 | completed | 2975.1 | 3024.5 | 49.4 |
| 3785 | Unwelcome Guests | 8 | completed | 3025.1 | 3067.1 | 42.0 |
| 3765 | He's the Brains | 8 | completed | 3067.7 | 3126.0 | 58.4 |
| 3766 | They're Back! | 8 | accepted | 3126.8 |  |  |
| 3769 | Up, Up, and Away | 8 | completed | 3127.7 | 3162.6 | 34.8 |
| 4538 | Expensive Diet | 8 | completed | 3163.5 | 3267.5 | 104.0 |
| 3782 | Dead Silence | 8 | completed | 3268.6 | 3271.4 | 2.8 |
| 3771 | Disturbing Data | 8 | completed | 3272.5 | 3286.8 | 14.3 |
| 4714 | Miner Savior | 9 | completed | 3287.7 | 3370.6 | 82.9 |
| 5024 | Rotten Roan | 9 | completed | 3371.5 | 3382.4 | 11.0 |
| 3912 | Roan Killers | 9 | completed | 3383.0 | 3526.7 | 143.7 |
| 4764 | A Noble Deed | 9 | completed | 3527.4 | 3531.2 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3531.8 | 3532.4 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3533.0 | 3533.9 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3534.5 | 3538.2 | 3.8 |
| 4789 | The Next Steps | 9 | completed | 3539.0 | 3539.9 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3540.5 | 3552.5 | 12.0 |
| 4705 | Vigilante Justice | 9 | completed | 3553.3 | 3606.5 | 53.2 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3607.3 | 3607.9 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3608.5 | 3768.7 | 160.2 |
| 5021 | Fire and Forget | 9 | completed | 3769.4 | 3780.0 | 10.5 |
| 4109 | Stop the Drilling | 9 | completed | 3782.6 | 3796.4 | 13.8 |
| 7022 | Herbal Remedy | 9 | completed | 3797.8 | 3905.4 | 107.6 |
| 7357 | Trials of a Matria | 9 | completed | 3906.9 | 3908.3 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3908.9 | 3922.3 | 13.4 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3922.9 | 3950.4 | 27.5 |
| 7025 | Sylvan Test of Heart | 9 | completed | 3951.0 | 3969.6 | 18.5 |
| 8759 | Crowning Ceremony | 9 | completed | 3971.1 | 3972.6 | 1.5 |
| 6998 | Gargantuan Tale | 9 | completed | 3973.8 | 3977.0 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 3977.6 | 4093.4 | 115.8 |
| 7000 | Rowsdower at Stake | 9 | completed | 4094.0 | 4100.1 | 6.1 |
| 7002 | Breaking Free | 9 | completed | 4101.6 | 4112.0 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 4113.1 | 4115.3 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 4116.5 | 4136.3 | 19.8 |
| 7004 | Biting Back | 9 | completed | 4137.9 | 4249.0 | 111.1 |
| 7005 | Risky Riches | 9 | completed | 4250.8 | 4278.5 | 27.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 4279.8 | 4281.8 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 4282.5 | 4283.1 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 4283.8 | 4302.9 | 19.1 |
| 6969 | Making Contact | 10 | completed | 4303.5 | 4317.6 | 14.1 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4318.2 | 4413.7 | 95.5 |
| 6970 | Follow the Data | 10 | completed | 4414.4 | 4431.8 | 17.4 |
| 6971 | A Taste of Augmentation | 10 | completed | 4432.4 | 4456.9 | 24.6 |
| 6972 | Caretaker Showdown | 10 | completed | 4457.6 | 4503.3 | 45.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4505.0 | 4505.5 | 0.6 |
| 6975 | GOOPed! | 10 | accepted | 4507.8 |  |  |
| 6973 | Careful Pickings | 10 | completed | 4586.4 | 4598.5 | 12.2 |
| 8813 | In Memory | 10 | completed | 4599.7 | 4611.3 | 11.6 |
| 5034 | The Lurking Terror | 10 | completed | 4612.5 | 4646.2 | 33.7 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4646.9 | 4649.9 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 4650.5 | 4919.9 | 269.4 |
| 4023 | Gallow's Departed | 9 | completed | 4939.5 | 4979.1 | 39.6 |
| 4723 | Thieving Skeech | 10 | completed | 4998.9 | 5070.0 | 71.1 |
| 3915 | A Freebot Puzzle | 10 | completed | 5090.9 | 5192.5 | 101.5 |
| 3927 | The War On Slush | 10 | completed | 5193.6 | 5211.8 | 18.2 |
| 3925 | Slushed Away | 10 | completed | 5212.5 | 5940.5 | 727.9 |
| 8857 | Crushing the Crowes | 10 | completed | 5960.5 | 5980.2 | 19.7 |
| 4711 | Prohibition | 10 | completed | 6000.3 | 6052.5 | 52.3 |
| 4718 | Rummage for Clues | 10 | accepted | 6072.8 |  |  |
| 4294 | A Call to Arm | 11 | completed | 6205.3 | 6210.6 | 5.2 |
| 3939 | Alpha Strike | 11 | completed | 6211.4 | 6244.6 | 33.2 |
| 3930 | The Final Showdown | 11 | completed | 6247.0 | 6289.8 | 42.8 |
| 5425 | Gallow's Savior | 11 | completed | 6309.6 | 6329.7 | 20.1 |
| 4727 | Seeking Forster | 11 | completed | 6349.6 | 6412.3 | 62.7 |
| 5407 | Tracking the Trapper | 11 | completed | 6432.1 | 6493.0 | 60.8 |
| 3918 | Too Many Girrok! | 11 | completed | 6513.0 | 6905.2 | 392.2 |
| 4771 | Automated Demolition | 11 | completed | 6906.2 | 6926.9 | 20.7 |
| 5408 | A Grim Inquisition | 11 | completed | 6928.2 | 7516.1 | 587.9 |
| 4737 | Freedom at Any Cost | 11 | completed | 7536.3 | 7586.4 | 50.1 |
| 4741 | Breakout | 11 | completed | 7587.2 | 7637.8 | 50.5 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 7657.7 | 8090.7 | 433.0 |
| 4743 | Fiery Vengeance | 11 | completed | 8091.6 | 8102.6 | 11.0 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 8103.9 | 8471.8 | 367.8 |
| 7617 | Rockridge Rascals | 11 | completed | 8492.2 | 8546.0 | 53.8 |
| 7618 | Small But Effective | 11 | completed | 8565.9 | 8607.4 | 41.6 |
| 7627 | Cat Burglary | 11 | completed | 8627.3 | 8682.8 | 55.5 |
| 8842 | Invading Arachnids | 11 | completed | 8703.2 | 9397.4 | 694.2 |
| 8853 | Silk Prison | 11 | completed | 9418.1 | 9464.6 | 46.5 |
| 8816 | Unwinding Webs | 11 | completed | 9484.7 | 9709.7 | 225.0 |
| 7051 | Covert Communications | 11 | completed | 9710.7 | 9711.5 | 0.8 |
| 6981 | Ghost Intel | 11 | completed | 9712.3 | 9718.1 | 5.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 9719.0 | 9721.3 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 9723.0 | 10107.1 | 384.1 |
| 6984 | Divert Attention | 11 | completed | 10107.9 | 10158.8 | 50.9 |
| 6985 | Going Out with a Blast | 11 | completed | 10178.6 | 10228.9 | 50.3 |
| 6986 | Shoot for the Stars | 11 | completed | 10229.7 | 10232.9 | 3.2 |
| 6987 | Invasive Intelligence | 11 | completed | 10233.9 | 10329.2 | 95.3 |
| 6990 | Research and Development | 11 | completed | 10349.2 | 10493.2 | 144.0 |
| 6989 | Listen Like Shadows | 11 | completed | 10494.5 | 10517.5 | 23.0 |
| 8825 | Popping Spiders | 11 | completed | 10518.8 | 10525.6 | 6.8 |
| 6961 | A Meeting of Minds | 12 | completed | 10526.4 | 10528.5 | 2.0 |
| 6995 | Primal Extraction | 12 | accepted | 10529.3 |  |  |
| 6953 | Trespasser | 12 | completed | 10530.1 | 10532.2 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 10533.1 | 11397.1 | 864.1 |
| 6955 | Seeking the Source | 12 | completed | 11398.2 | 11447.4 | 49.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 11467.3 | 11507.7 | 40.5 |
| 6964 | Spilling Lifeblood | 12 | completed | 11527.6 | 11928.5 | 400.9 |
| 6959 | Horizon | 12 | completed | 11948.9 | 12072.2 | 123.4 |
| 6960 | Revealing the Source | 12 | completed | 12092.3 | 12132.9 | 40.6 |
| 6952 | Primal Blades | 12 | accepted | 12152.8 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 13004.1 | 13064.2 | 60.1 |
| 6963 | Indigenous Mapping | 12 | completed | 13084.1 | 13146.1 | 62.0 |
| 7028 | Surf's Way Up | 12 | completed | 13166.2 | 13267.6 | 101.4 |
| 7027 | Data Mining | 12 | completed | 13287.5 | 13484.0 | 196.6 |
| 6909 | Botched Negotiations | 12 | completed | 13410.0 | 13483.3 | 73.3 |
| 6954 | Alchemy Hunt | 12 | accepted | 13485.9 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 10037 Support Training: Tanking | the objective didn't advance in three tries | activate [70968]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6672 Greenbough Guardian | the objective didn't advance in three tries | activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| spell_not_known | 3 | 6975  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 69964 (base 47040): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 0/10 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 4718 Rummage for Clues | the objective didn't advance in three tries | {:mixed, [17269], []}; objective text: "Search for $(vitem=415) in $m(creature=17269)"; progress 1/4 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 6952 Primal Blades | the objective didn't advance in three tries | {:mixed, [], [32523, 61450, 61451]}; objective text: "Collect $m(vitem=190)"; progress 1/6 after 3 attempts (201 s last) |  |
| objective_stuck | 1 | 7027 Data Mining | the objective didn't advance in three tries | location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Hit Colors at the right time"; progress 16/30 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 4
- action_set_in_combat: 221
- action_set_updates: 6
- activations: 369
- amps_taken: 8
- bags_equipped: 1
- bags_full: 75
- cast_refused_0x33: 97
- cast_refused_0xD: 32
- cast_refused_0xF: 165
- casts: 5985
- client_packets_received: 235397
- combat_log_entries: 8731
- csi_answered: 35
- deaths: 12
- equipped_upgrades: 26
- events_not_started: 1
- fight_notes: 12
- fight_seconds: 3309
- fight_secs_died: 47
- fight_secs_futile: 113
- fight_secs_goal: 12
- fight_secs_killed: 3137
- fights_died: 5
- fights_futile: 7
- fights_goal: 2
- fights_killed: 303
- fights_unfinished: 14
- group_quests_skipped: 10
- holdouts_ended: 3
- holocrypt_wakes: 9
- item_uses: 15
- items_discarded: 239
- items_sold: 52
- junk_deleted: 183
- kills: 303
- loot_granted: 713
- loot_offered: 718
- objective_attempts: 365
- path_missions_completed: 3
- path_missions_tried: 3
- quest_abilities_granted: 43
- quest_abilities_removed: 13
- quest_ability_casts: 28
- quests_completed: 180
- repairs: 1
- retreats: 6
- server_warnings_by_tag: {'Ability': 225, 'Challenge': 27, 'Inventory': 1, 'Quest': 1, 'Terrain': 1}
- spells_started: 13959
- teleports: 88
- time_combat_s: 3465
- time_dialog_s: 116
- time_housekeeping_s: 93
- time_loot_s: 256
- time_overhead_s: 405
- time_pump_s: 14243
- time_recover_s: 8348
- time_side_s: 78
- time_stuck_s: 811
- time_travel_s: 349
- time_using_s: 1351
- training_room_entries: 2
- turn_in_room_made: 0
- vacuums: 306
- xp_kill: 22229
- xp_kill_events: 369
- xp_other: 2547
- xp_quest: 56328
- xp_rest_bonus: 0
- zone_changes: 340
