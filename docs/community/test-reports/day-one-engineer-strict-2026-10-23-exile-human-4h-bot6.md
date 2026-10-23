# Day one: engineer (Exile), strict mode, 2026-10-23

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `33a035f8` |
| Race | human |
| Start | veteran |
| Result | stopped, level 13 of 15 |
| Runtime | 14460.4 s (budget 14400 s) |
| Quests | 169 completed of 177 attempted |
| Deaths | 32 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.5 |
| 4 | 260.3 |
| 5 | 604.9 |
| 6 | 1247.5 |
| 7 | 1622.3 |
| 8 | 2023.1 |
| 9 | 2602.4 |
| 10 | 3909.2 |
| 11 | 5257.4 |
| 12 | 8816.7 |
| 13 | 12637.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.7 | 90.5 | 81.8 |
| 3667 | The Tower | 3 | completed | 91.0 | 93.0 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 93.5 | 144.7 | 51.1 |
| 8961 | Wreckage Refuge | 3 | completed | 145.7 | 146.3 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 147.1 | 147.7 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 148.6 | 149.1 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 150.0 | 150.5 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 151.1 | 260.3 | 109.2 |
| 3741 | Scattered Supplies | 4 | completed | 261.0 | 281.6 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 282.3 | 296.6 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 297.3 | 363.7 | 66.4 |
| 4526 | Spatial Anomaly | 4 | completed | 364.4 | 430.8 | 66.4 |
| 3673 | Contact with Thayd | 4 | completed | 431.6 | 441.1 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 442.0 | 442.6 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 443.6 | 444.2 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 444.7 | 445.3 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 446.0 | 640.4 | 194.4 |
| 3963 | More Important Than Revenge | 5 | completed | 640.9 | 964.6 | 323.6 |
| 8962 | A Banner Day | 5 | completed | 643.6 | 644.1 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 644.8 | 653.7 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 654.7 | 655.7 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 967.5 | 1164.6 | 197.1 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1165.2 | 1246.2 | 81.0 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1246.8 | 1247.5 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1248.1 | 1259.1 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 1259.7 | 1263.8 | 4.1 |
| 4544 | Sweep and Clear | 6 | completed | 1264.5 | 1284.4 | 19.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1285.1 | 1290.3 | 5.2 |
| 10037 | Support Training: Tanking | 6 | accepted | 1291.2 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 1330.3 | 1334.8 | 4.5 |
| 9087 | Touring Woodhaven | 6 | completed | 1335.8 | 1341.5 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1342.3 | 2036.8 | 694.4 |
| 6679 | Flower Brigade | 6 | completed | 1345.9 | 1517.2 | 171.3 |
| 6674 | Catch and Release | 6 | completed | 1518.4 | 1541.0 | 22.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1543.2 | 1559.9 | 16.7 |
| 6671 | A Fiery Escape | 6 | completed | 1560.5 | 1570.0 | 9.5 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1570.6 | 1623.5 | 52.9 |
| 6672 | Greenbough Guardian | 6 | accepted | 1624.1 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1637.1 | 1639.9 | 2.8 |
| 6677 | Restoring the Balance | 6 | completed | 1640.9 | 1663.5 | 22.7 |
| 10071 | Support Training: Tanking | 6 | completed | 1664.1 | 1686.9 | 22.7 |
| 4949 | Tree Hugger | 6 | completed | 1688.1 | 1702.5 | 14.4 |
| 8953 | The Algoroc Accord | 6 | completed | 1703.1 | 1703.7 | 0.6 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1704.3 | 1709.1 | 4.8 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1709.8 | 1723.0 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 1723.9 | 1724.7 | 0.8 |
| 4948 | Release the Hounds  | 6 | completed | 1725.8 | 1736.3 | 10.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 1738.5 | 1739.7 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1740.3 | 1741.5 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1742.1 | 1753.2 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1753.9 | 1776.5 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1777.1 | 1830.4 | 53.3 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1831.2 | 1846.2 | 15.0 |
| 4536 | Yeti Extermination | 7 | completed | 1847.1 | 1880.1 | 33.0 |
| 4946 | Dragged Off.... | 7 | completed | 1880.9 | 1895.0 | 14.1 |
| 3792 | Trapped | 7 | completed | 1896.3 | 1947.9 | 51.7 |
| 4951 | Weapons of War | 7 | completed | 1950.0 | 2018.3 | 68.4 |
| 6619 | The Watcher's Way | 7 | completed | 2019.5 | 2023.1 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2023.7 | 2036.2 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2037.4 | 2144.7 | 107.3 |
| 6621 | Tools of the Trade | 7 | completed | 2146.3 | 2161.2 | 14.9 |
| 6625 | Flush the Ambush | 7 | completed | 2162.1 | 2231.6 | 69.4 |
| 6624 | Composing a Toxoid | 7 | completed | 2232.2 | 2362.3 | 130.2 |
| 6623 | Stitched Together | 7 | completed | 2363.7 | 2375.0 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 2378.1 | 2412.2 | 34.2 |
| 6629 | Watcher's Warning | 7 | completed | 2412.8 | 2492.0 | 79.2 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2493.2 | 2493.8 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2495.0 | 2517.5 | 22.6 |
| 6797 | Tampered Signals | 8 | completed | 2519.1 | 2531.6 | 12.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2533.0 | 2549.7 | 16.7 |
| 6659 | A Visit to the Doctor | 8 | completed | 2551.6 | 2552.7 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2553.3 | 2564.4 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2565.0 | 2575.1 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2575.7 | 2585.0 | 9.3 |
| 6663 | Relic Calling | 8 | completed | 2585.6 | 2603.6 | 18.0 |
| 6668 | Science Lesson | 8 | completed | 2604.3 | 2610.0 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 2610.6 | 2633.7 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2634.5 | 2637.3 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2637.9 |  |  |
| 6665 | Vegging Out | 8 | completed | 2776.7 | 2821.3 | 44.5 |
| 4971 | Marooned | 8 | completed | 2822.6 | 2827.4 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 2828.4 | 2829.0 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 2830.0 | 2844.6 | 14.6 |
| 4952 | DRED Reckoning | 8 | completed | 2845.2 | 2884.4 | 39.2 |
| 3785 | Unwelcome Guests | 8 | completed | 2885.0 | 2943.8 | 58.7 |
| 3765 | He's the Brains | 8 | completed | 2944.4 | 2998.5 | 54.2 |
| 3766 | They're Back! | 8 | accepted | 2999.3 |  |  |
| 3769 | Up, Up, and Away | 8 | completed | 3000.2 | 3035.0 | 34.8 |
| 4538 | Expensive Diet | 8 | completed | 3035.9 | 3160.7 | 124.7 |
| 3782 | Dead Silence | 8 | completed | 3161.7 | 3164.4 | 2.7 |
| 3771 | Disturbing Data | 8 | completed | 3165.5 | 3179.8 | 14.3 |
| 4714 | Miner Savior | 9 | completed | 3180.7 | 3280.3 | 99.5 |
| 5024 | Rotten Roan | 9 | completed | 3281.1 | 3292.0 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 3292.6 | 3909.2 | 616.6 |
| 4764 | A Noble Deed | 9 | completed | 3910.0 | 3914.1 | 4.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 3914.9 | 3915.6 | 0.7 |
| 5234 | Alerting the Judge | 9 | completed | 3916.4 | 3917.3 | 0.9 |
| 4784 | The Justice Assembly | 9 | completed | 3918.1 | 3922.4 | 4.4 |
| 4789 | The Next Steps | 9 | completed | 3923.4 | 3924.4 | 1.1 |
| 4786 | An Explosive Disruption | 9 | completed | 3925.2 | 3937.9 | 12.7 |
| 4705 | Vigilante Justice | 9 | completed | 3938.8 | 4168.2 | 229.4 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 4169.1 | 4169.9 | 0.7 |
| 4713 | Medical Mishap | 9 | completed | 4170.6 | 4436.9 | 266.3 |
| 5021 | Fire and Forget | 9 | completed | 4438.6 | 4468.4 | 29.8 |
| 4109 | Stop the Drilling | 9 | completed | 4490.2 | 4542.5 | 52.3 |
| 7022 | Herbal Remedy | 9 | completed | 4563.3 | 4671.2 | 107.9 |
| 7357 | Trials of a Matria | 9 | completed | 4672.8 | 4674.5 | 1.6 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 4675.3 | 4689.5 | 14.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 4690.3 | 4772.0 | 81.7 |
| 7025 | Sylvan Test of Heart | 9 | completed | 4791.8 | 4927.4 | 135.6 |
| 8759 | Crowning Ceremony | 9 | completed | 4929.6 | 4931.4 | 1.8 |
| 6998 | Gargantuan Tale | 9 | completed | 4932.8 | 4936.6 | 3.8 |
| 6999 | Hijunga Defenses | 9 | completed | 4937.3 | 5249.3 | 311.9 |
| 7000 | Rowsdower at Stake | 9 | completed | 5250.1 | 5256.5 | 6.5 |
| 7002 | Breaking Free | 9 | completed | 5258.1 | 5269.1 | 10.9 |
| 7055 | Wayfarer's Passage | 9 | completed | 5270.3 | 5302.1 | 31.9 |
| 7003 | Swapping Troubles | 9 | completed | 5303.4 | 5323.7 | 20.3 |
| 7004 | Biting Back | 9 | completed | 5325.4 | 5757.3 | 431.9 |
| 7005 | Risky Riches | 9 | completed | 5778.3 | 5844.3 | 66.0 |
| 7006 | On to Sylvan Glade | 9 | completed | 5864.7 | 5905.1 | 40.4 |
| 7590 | Meet the Explorers Union | 10 | completed | 5924.9 | 5944.7 | 19.8 |
| 6968 | Gather the Crew | 10 | completed | 5964.5 | 6079.4 | 114.9 |
| 6969 | Making Contact | 10 | completed | 6099.2 | 6246.8 | 147.7 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 6266.6 | 6634.3 | 367.6 |
| 6970 | Follow the Data | 10 | completed | 6654.1 | 6825.5 | 171.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 6845.3 | 6965.8 | 120.4 |
| 6972 | Caretaker Showdown | 10 | completed | 6985.6 | 7236.9 | 251.3 |
| 6973 | Careful Pickings | 10 | completed | 7238.1 | 7269.5 | 31.4 |
| 6975 | GOOPed! | 10 | accepted | 7289.4 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 7798.4 | 7818.2 | 19.8 |
| 8813 | In Memory | 10 | completed | 7839.5 | 7927.8 | 88.3 |
| 5034 | The Lurking Terror | 10 | completed | 7948.2 | 8027.1 | 78.9 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 8046.9 | 8107.5 | 60.6 |
| 4785 | Emergency Extraction | 10 | completed | 8127.3 | 8670.9 | 543.6 |
| 4023 | Gallow's Departed | 9 | completed | 8671.7 | 8673.5 | 1.8 |
| 4723 | Thieving Skeech | 10 | completed | 8674.3 | 8688.4 | 14.0 |
| 3915 | A Freebot Puzzle | 10 | completed | 8690.4 | 8744.6 | 54.2 |
| 4711 | Prohibition | 10 | completed | 8764.5 | 8816.7 | 52.2 |
| 3927 | The War On Slush | 10 | completed | 8836.5 | 8959.8 | 123.3 |
| 3925 | Slushed Away | 10 | completed | 8960.6 | 9539.8 | 579.2 |
| 8857 | Crushing the Crowes | 10 | completed | 9540.7 | 9541.5 | 0.7 |
| 4718 | Rummage for Clues | 10 | completed | 9542.6 | 9579.1 | 36.5 |
| 4294 | A Call to Arm | 11 | completed | 9599.3 | 9642.6 | 43.3 |
| 3939 | Alpha Strike | 11 | completed | 9643.4 | 9763.8 | 120.5 |
| 3930 | The Final Showdown | 11 | completed | 9784.9 | 9889.3 | 104.5 |
| 5425 | Gallow's Savior | 11 | completed | 9890.1 | 9891.2 | 1.1 |
| 4727 | Seeking Forster | 11 | completed | 9892.0 | 9897.8 | 5.7 |
| 5407 | Tracking the Trapper | 11 | completed | 9898.6 | 9902.3 | 3.7 |
| 3918 | Too Many Girrok! | 11 | completed | 9903.3 | 10316.9 | 413.6 |
| 4771 | Automated Demolition | 11 | completed | 10317.8 | 10338.3 | 20.5 |
| 5408 | A Grim Inquisition | 11 | completed | 10339.6 | 10898.7 | 559.2 |
| 4737 | Freedom at Any Cost | 11 | completed | 10899.9 | 10930.7 | 30.9 |
| 4741 | Breakout | 11 | accepted | 10950.5 |  |  |
| 4743 | Fiery Vengeance | 11 | completed | 11046.3 | 11057.3 | 11.0 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 11058.4 | 11357.4 | 299.0 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 11377.7 | 11820.5 | 442.9 |
| 7617 | Rockridge Rascals | 11 | completed | 11841.0 | 11899.6 | 58.7 |
| 7618 | Small But Effective | 11 | completed | 11919.4 | 11961.0 | 41.5 |
| 7627 | Cat Burglary | 11 | completed | 11980.9 | 12036.4 | 55.5 |
| 8842 | Invading Arachnids | 11 | completed | 12056.8 | 12628.3 | 571.5 |
| 8853 | Silk Prison | 11 | completed | 12629.1 | 12637.5 | 8.4 |
| 8816 | Unwinding Webs | 11 | completed | 12638.6 | 12715.1 | 76.5 |
| 7051 | Covert Communications | 11 | completed | 12716.0 | 12716.8 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 12717.6 | 12723.4 | 5.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 12724.3 | 12726.6 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 12727.4 | 13332.8 | 605.4 |
| 6984 | Divert Attention | 11 | completed | 13333.6 | 13346.5 | 12.8 |
| 6985 | Going Out with a Blast | 11 | completed | 13347.3 | 13357.7 | 10.4 |
| 6986 | Shoot for the Stars | 11 | completed | 13358.5 | 13361.7 | 3.1 |
| 6987 | Invasive Intelligence | 11 | completed | 13362.6 | 13381.9 | 19.3 |
| 6990 | Research and Development | 11 | completed | 13382.7 | 13509.3 | 126.6 |
| 6989 | Listen Like Shadows | 11 | completed | 13510.6 | 13533.6 | 23.0 |
| 8825 | Popping Spiders | 11 | completed | 13534.8 | 13541.6 | 6.8 |
| 6961 | A Meeting of Minds | 12 | completed | 13542.4 | 13544.4 | 2.0 |
| 6995 | Primal Extraction | 12 | accepted | 13545.3 |  |  |
| 6953 | Trespasser | 12 | completed | 13546.1 | 13548.2 | 2.1 |
| 6957 | Further Analysis | 12 | accepted | 13549.0 |  |  |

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
| objective_stuck | 1 | 4741 Breakout | the objective didn't advance in three tries | activate [17614]; objective text: "Disable the third $(creature=17614)"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 10
- action_set_in_combat: 329
- action_set_updates: 4
- activations: 339
- amps_taken: 0
- bags_equipped: 1
- bags_full: 117
- cast_refused_0x33: 31
- cast_refused_0xD: 65
- cast_refused_0xF: 5
- casts: 3068
- client_packets_received: 253148
- combat_log_entries: 10590
- csi_answered: 34
- deaths: 32
- equipped_upgrades: 20
- events_not_started: 1
- fight_notes: 22
- fight_seconds: 3550
- fight_secs_died: 228
- fight_secs_futile: 40
- fight_secs_goal: 14
- fight_secs_killed: 3148
- fight_secs_timeout: 120
- fights_died: 16
- fights_futile: 4
- fights_goal: 2
- fights_killed: 277
- fights_timeout: 2
- fights_unfinished: 24
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 16
- item_uses: 15
- items_discarded: 173
- items_sold: 65
- junk_deleted: 135
- kills: 277
- loot_granted: 584
- loot_offered: 589
- objective_attempts: 338
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 61
- quest_abilities_removed: 13
- quest_ability_casts: 27
- quests_completed: 169
- repairs: 6
- retreats: 13
- server_warnings_by_tag: {'Ability': 339, 'Challenge': 12, 'Inventory': 1, 'Quest': 1, 'Terrain': 2}
- spells_started: 12794
- teleports: 83
- time_combat_s: 3677
- time_dialog_s: 108
- time_housekeeping_s: 103
- time_loot_s: 238
- time_overhead_s: 369
- time_pump_s: 14254
- time_recover_s: 8344
- time_side_s: 45
- time_stuck_s: 280
- time_travel_s: 350
- time_using_s: 1226
- training_room_entries: 2
- turn_in_room_made: 0
- vacuums: 276
- xp_kill: 16039
- xp_kill_events: 292
- xp_other: 1062
- xp_quest: 49794
- xp_rest_bonus: 0
- zone_changes: 355
