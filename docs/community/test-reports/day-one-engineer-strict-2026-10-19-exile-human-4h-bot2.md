# Day one: engineer (Exile), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `eb46f339` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 14402.6 s (budget 14400 s) |
| Quests | 168 completed of 182 attempted |
| Deaths | 40 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.6 |
| 4 | 325.2 |
| 5 | 576.6 |
| 6 | 734.4 |
| 7 | 1542.3 |
| 8 | 1838.8 |
| 9 | 2485.7 |
| 10 | 3395.2 |
| 11 | 3826.0 |
| 12 | 6045.4 |
| 13 | 9296.6 |
| 14 | 12937.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 7.8 | 105.5 | 97.7 |
| 8961 | Wreckage Refuge | 3 | completed | 106.4 | 106.9 | 0.6 |
| 3667 | The Tower | 3 | completed | 107.7 | 109.7 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 110.2 | 161.4 | 51.2 |
| 10138 | Stormy Weather | 3 | completed | 162.4 | 162.9 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 163.9 | 164.4 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 165.3 | 165.8 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 166.4 | 325.2 | 158.8 |
| 3741 | Scattered Supplies | 4 | completed | 325.9 | 334.6 | 8.7 |
| 3886 | Fiery Distraction | 4 | completed | 335.1 | 341.4 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 342.2 | 431.0 | 88.8 |
| 4526 | Spatial Anomaly | 4 | completed | 431.7 | 433.7 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 434.5 | 439.5 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 440.4 | 441.0 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 441.9 | 442.5 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 443.2 | 610.0 | 166.8 |
| 3963 | More Important Than Revenge | 5 | completed | 610.6 | 613.3 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 614.3 | 618.7 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 619.5 | 620.1 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 621.1 | 622.1 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 622.7 | 704.2 | 81.5 |
| 9153 | A Widow's Closure | 4 | completed | 705.4 | 706.0 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 707.2 | 727.5 | 20.3 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 728.1 | 728.7 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 729.3 | 734.4 | 5.1 |
| 3777 | By Leaps and Bounds | 6 | accepted | 735.0 |  |  |
| 4544 | Sweep and Clear | 6 | completed | 1239.0 | 1247.0 | 7.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1247.7 | 1253.1 | 5.4 |
| 6680 | Nature's Nightlight | 6 | completed | 1255.8 | 1260.2 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1261.3 | 1267.0 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1267.9 | 1556.7 | 288.8 |
| 6679 | Flower Brigade | 6 | completed | 1271.4 | 1433.3 | 161.9 |
| 6674 | Catch and Release | 6 | completed | 1434.4 | 1454.5 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1455.1 | 1461.8 | 6.7 |
| 6671 | A Fiery Escape | 6 | completed | 1462.4 | 1472.9 | 10.5 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1473.5 | 1543.1 | 69.6 |
| 6672 | Greenbough Guardian | 6 | completed | 1543.7 | 1549.1 | 5.4 |
| 6673 | Firefighting | 6 | completed | 1549.7 | 1555.5 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 1557.9 | 1565.4 | 7.5 |
| 10071 | Support Training: Tanking | 6 | completed | 1566.6 | 1588.9 | 22.3 |
| 6677 | Restoring the Balance | 6 | completed | 1589.5 | 1618.2 | 28.7 |
| 6678 | Dear to My Heart | 6 | completed | 1619.1 | 1620.9 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1622.1 | 1626.8 | 4.7 |
| 8953 | The Algoroc Accord | 6 | completed | 1627.5 | 1628.1 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1628.7 | 1654.7 | 26.0 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1655.3 | 1668.6 | 13.3 |
| 5317 | An Eye for the Color | 6 | completed | 1669.5 | 1670.3 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1671.0 | 1675.8 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1677.0 | 1678.2 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1678.8 | 1679.9 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1680.5 | 1685.6 | 5.2 |
| 4528 | Bots Can't Swim | 7 | completed | 1686.3 | 1708.8 | 22.6 |
| 4527 | Irradiated Creatures | 7 | completed | 1709.4 | 1762.2 | 52.7 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1763.0 | 1770.0 | 7.0 |
| 4536 | Yeti Extermination | 7 | completed | 1770.7 | 1838.8 | 68.1 |
| 4946 | Dragged Off.... | 7 | completed | 1839.5 | 1845.6 | 6.2 |
| 3792 | Trapped | 7 | completed | 1846.8 | 1900.6 | 53.8 |
| 4951 | Weapons of War | 7 | completed | 1901.8 | 2770.4 | 868.6 |
| 6619 | The Watcher's Way | 7 | completed | 1903.1 | 1906.6 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1907.2 | 1919.7 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 1920.3 | 2032.9 | 112.5 |
| 6621 | Tools of the Trade | 7 | completed | 2033.5 | 2040.5 | 7.0 |
| 6625 | Flush the Ambush | 7 | accepted | 2041.4 |  |  |
| 6623 | Stitched Together | 7 | completed | 2110.5 | 2121.9 | 11.4 |
| 6624 | Composing a Toxoid | 7 | completed | 2122.6 | 2274.9 | 152.4 |
| 6628 | A Heralded Horn | 7 | completed | 2276.6 | 2298.9 | 22.3 |
| 6629 | Watcher's Warning | 7 | completed | 2299.5 | 2395.1 | 95.6 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2396.0 | 2396.6 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2397.8 | 2420.1 | 22.3 |
| 6797 | Tampered Signals | 8 | completed | 2420.8 | 2425.3 | 4.6 |
| 6622 | Preyfinder's Demise | 8 | completed | 2426.0 | 2461.0 | 35.1 |
| 6659 | A Visit to the Doctor | 8 | completed | 2462.0 | 2463.2 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2463.8 | 2475.0 | 11.2 |
| 6661 | Moodie Necropsy | 8 | completed | 2475.6 | 2485.7 | 10.1 |
| 6662 | Grave Robbery | 8 | completed | 2486.5 | 2496.4 | 9.9 |
| 6663 | Relic Calling | 8 | accepted | 2497.2 |  |  |
| 6667 | Moodoo Voodoo | 8 | accepted | 2509.9 |  |  |
| 6666 | Bad Vibes | 8 | completed | 2597.5 | 2620.7 | 23.2 |
| 6668 | Science Lesson | 8 | completed | 2621.3 | 2627.0 | 5.7 |
| 4971 | Marooned | 8 | completed | 2628.2 | 2630.0 | 1.8 |
| 3786 | Technical Difficulties | 8 | completed | 2647.2 | 2653.7 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 2654.4 | 2679.0 | 24.6 |
| 3785 | Unwelcome Guests | 8 | completed | 2679.6 | 2769.8 | 90.2 |
| 3765 | He's the Brains | 8 | completed | 2771.0 | 2841.5 | 70.5 |
| 3766 | They're Back! | 8 | accepted | 2842.1 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 2843.0 |  |  |
| 4538 | Expensive Diet | 8 | completed | 2843.9 | 2979.5 | 135.6 |
| 3782 | Dead Silence | 8 | completed | 2980.5 | 2982.5 | 2.0 |
| 3771 | Disturbing Data | 8 | completed | 2983.6 | 3008.8 | 25.3 |
| 4714 | Miner Savior | 9 | completed | 3028.8 | 3161.2 | 132.4 |
| 5024 | Rotten Roan | 9 | completed | 3161.9 | 3166.9 | 5.0 |
| 3912 | Roan Killers | 9 | completed | 3167.5 | 3392.7 | 225.2 |
| 4764 | A Noble Deed | 9 | completed | 3393.4 | 3395.2 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3395.9 | 3396.5 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3397.1 | 3397.9 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3398.5 | 3402.3 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 3402.9 | 3403.8 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3404.4 | 3409.5 | 5.1 |
| 4705 | Vigilante Justice | 9 | completed | 3410.2 | 3454.7 | 44.5 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3455.5 | 3456.1 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3456.7 | 3568.2 | 111.6 |
| 5021 | Fire and Forget | 9 | completed | 3568.9 | 3573.4 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 3574.7 | 3579.5 | 4.8 |
| 7022 | Herbal Remedy | 9 | completed | 3580.7 | 3637.7 | 57.0 |
| 7357 | Trials of a Matria | 9 | completed | 3638.3 | 3639.6 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3640.3 | 3653.6 | 13.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3654.2 | 3671.9 | 17.8 |
| 7025 | Sylvan Test of Heart | 9 | completed | 3672.5 | 3691.1 | 18.5 |
| 8759 | Crowning Ceremony | 9 | completed | 3691.7 | 3693.4 | 1.7 |
| 6998 | Gargantuan Tale | 9 | completed | 3694.6 | 3697.7 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 3698.3 | 3808.5 | 110.2 |
| 7000 | Rowsdower at Stake | 9 | completed | 3809.1 | 3815.1 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 3815.7 | 3826.0 | 10.3 |
| 7003 | Swapping Troubles | 9 | completed | 3827.3 | 3836.6 | 9.3 |
| 7004 | Biting Back | 9 | completed | 3837.2 | 3955.8 | 118.6 |
| 7005 | Risky Riches | 9 | completed | 3956.7 | 3968.5 | 11.8 |
| 7006 | On to Sylvan Glade | 9 | completed | 3969.8 | 3971.8 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 3972.5 | 3973.1 | 0.7 |
| 6968 | Gather the Crew | 10 | completed | 3973.8 | 3986.9 | 13.1 |
| 6969 | Making Contact | 10 | completed | 3987.5 | 3997.6 | 10.1 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 3998.3 | 4082.9 | 84.6 |
| 6970 | Follow the Data | 10 | completed | 4083.5 | 4096.1 | 12.6 |
| 6971 | A Taste of Augmentation | 10 | completed | 4096.8 | 4105.3 | 8.6 |
| 6972 | Caretaker Showdown | 10 | completed | 4106.0 | 4113.8 | 7.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4114.5 | 4115.1 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 4116.3 | 4286.0 | 169.7 |
| 8813 | In Memory | 10 | completed | 4287.3 | 4292.9 | 5.6 |
| 5034 | The Lurking Terror | 10 | completed | 4294.1 | 4319.3 | 25.1 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4319.9 | 4322.9 | 3.0 |
| 4785 | Emergency Extraction | 10 | accepted | 4323.6 |  |  |
| 4711 | Prohibition | 10 | accepted | 5321.3 |  |  |
| 3927 | The War On Slush | 10 | completed | 5436.5 | 5445.5 | 8.9 |
| 3925 | Slushed Away | 10 | achieved | 5446.1 |  |  |
| 4718 | Rummage for Clues | 10 | completed | 6118.8 | 6129.3 | 10.5 |
| 3915 | A Freebot Puzzle | 10 | completed | 6130.4 | 6139.2 | 8.8 |
| 4723 | Thieving Skeech | 10 | completed | 6140.5 | 6148.8 | 8.2 |
| 6973 | Careful Pickings | 10 | completed | 6150.2 | 6157.7 | 7.5 |
| 8825 | Popping Spiders | 11 | completed | 6158.9 | 6165.7 | 6.8 |
| 8816 | Unwinding Webs | 11 | completed | 6166.5 | 6172.4 | 5.9 |
| 8842 | Invading Arachnids | 11 | completed | 6173.3 | 6728.1 | 554.8 |
| 8853 | Silk Prison | 11 | completed | 6728.9 | 6737.3 | 8.5 |
| 7051 | Covert Communications | 11 | completed | 6738.3 | 6739.1 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 6739.9 | 6745.6 | 5.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 6746.4 | 6748.7 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 6750.4 | 7399.0 | 648.6 |
| 6984 | Divert Attention | 11 | completed | 7399.8 | 7462.5 | 62.7 |
| 6985 | Going Out with a Blast | 11 | completed | 7463.3 | 7470.7 | 7.4 |
| 6986 | Shoot for the Stars | 11 | completed | 7471.5 | 7474.6 | 3.1 |
| 6987 | Invasive Intelligence | 11 | accepted | 7475.4 |  |  |
| 6990 | Research and Development | 11 | completed | 7490.5 | 7587.4 | 96.9 |
| 6989 | Listen Like Shadows | 11 | completed | 7588.5 | 7615.6 | 27.0 |
| 7617 | Rockridge Rascals | 11 | completed | 7636.0 | 7692.6 | 56.6 |
| 7618 | Small But Effective | 11 | completed | 7712.5 | 7754.0 | 41.6 |
| 7627 | Cat Burglary | 11 | completed | 7773.9 | 7819.3 | 45.5 |
| 5408 | A Grim Inquisition | 11 | completed | 7839.6 | 8376.0 | 536.4 |
| 4737 | Freedom at Any Cost | 11 | completed | 8376.9 | 8382.8 | 5.9 |
| 4741 | Breakout | 11 | completed | 8383.6 | 8436.1 | 52.5 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 8437.1 | 8982.2 | 545.1 |
| 4743 | Fiery Vengeance | 11 | accepted | 9002.2 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 9051.2 | 9468.6 | 417.4 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 9488.8 | 9532.1 | 43.3 |
| 4978 | Coming in Hot! | 12 | completed | 9532.9 | 9554.4 | 21.5 |
| 4856 | The Best Offense | 12 | completed | 9574.3 | 10637.8 | 1063.5 |
| 4842 | Power Surge | 12 | completed | 10657.8 | 10701.8 | 44.1 |
| 5465 | Shields Up | 12 | completed | 10702.7 | 10713.7 | 11.0 |
| 4989 | Clear a Path to Belle | 12 | completed | 10714.5 | 11069.9 | 355.4 |
| 5469 | Scientific Sampling | 12 | completed | 11089.8 | 11762.6 | 672.8 |
| 7635 | Augmentation Case Study | 12 | completed | 11763.4 | 11772.2 | 8.8 |
| 4826 | Power Struggle  | 12 | completed | 11773.0 | 11774.1 | 1.1 |
| 4984 | Death from Above | 12 | completed | 11775.0 | 11790.1 | 15.1 |
| 4987 | Spawned Out | 12 | completed | 11791.3 | 12050.7 | 259.4 |
| 5318 | Grafted Gronyx | 12 | completed | 12070.6 | 13121.2 | 1050.6 |
| 4825 | Closing the Circuit | 12 | completed | 13122.3 | 13129.1 | 6.8 |
| 4982 | Following Orders | 12 | accepted | 13130.6 |  |  |
| 6961 | A Meeting of Minds | 12 | completed | 13132.6 | 13134.7 | 2.1 |
| 6995 | Primal Extraction | 12 | accepted | 13135.6 |  |  |
| 6953 | Trespasser | 12 | completed | 13136.4 | 13138.5 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 13139.3 | 13848.3 | 709.0 |
| 6955 | Seeking the Source | 12 | completed | 13849.5 | 13854.7 | 5.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 13855.5 | 13858.0 | 2.5 |
| 6964 | Spilling Lifeblood | 12 | completed | 13858.8 | 14316.9 | 458.0 |
| 6959 | Horizon | 12 | accepted | 14337.1 |  |  |
| 8857 | Crushing the Crowes | 10 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (127 s last) |  |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6663 Relic Calling | the objective didn't advance in three tries | kill [30387]; objective text: "Defeat the $(creature=30387)"; progress 0/1 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4785 Emergency Extraction | the objective didn't advance in three tries | kill [17692, 17693, 14863]; objective text: "Kill Slateface Gronyx"; progress 600/1000 after 3 attempts (217 s last) |  |
| objective_stuck | 1 | 4711 Prohibition | the objective didn't advance in three tries | activate [17232]; objective text: "Sabotage $m(creature=17232)"; progress 3/4 after 3 attempts (3 s last) |  |
| turn_in_refused | 1 | 3925 Slushed Away | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| accept_refused | 1 | 8857 Crushing the Crowes | the server didn't accept the quest | no ServerQuestStateChange Accepted from Justice Alastair (22759) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | activate [33126]; objective text: "Hack $m(creature=33126)"; progress 3/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | location [{51, {3211.072021, -898.179871, -2157.401855}}]; objective text: "Return to Shroud Gloom"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 12
- action_set_in_combat: 215
- action_set_updates: 6
- activations: 393
- amps_taken: 8
- bags_full: 295
- cast_refused_0x33: 54
- cast_refused_0xD: 78
- cast_refused_0xF: 11
- casts: 3539
- client_packets_received: 300551
- combat_log_entries: 12962
- creatures_avoided: 6
- csi_answered: 36
- deaths: 40
- equipped_upgrades: 6
- fight_notes: 28
- fight_seconds: 4320
- fight_secs_died: 234
- fight_secs_futile: 20
- fight_secs_goal: 14
- fight_secs_killed: 4052
- fights_died: 26
- fights_futile: 2
- fights_goal: 2
- fights_killed: 333
- fights_unfinished: 30
- group_quests_skipped: 10
- holocrypt_wakes: 27
- junk_deleted: 14
- kills: 333
- loot_granted: 663
- loot_offered: 669
- objective_attempts: 371
- quest_abilities_granted: 67
- quest_abilities_removed: 14
- quest_ability_casts: 37
- quests_completed: 168
- repairs: 8
- retreats: 25
- server_warnings_by_tag: {'Ability': 227, 'Challenge': 14, 'Terrain': 1}
- spells_started: 14934
- teleports: 93
- time_combat_s: 4482
- time_dialog_s: 156
- time_housekeeping_s: 43
- time_loot_s: 310
- time_overhead_s: 232
- time_pump_s: 14118
- time_recover_s: 8130
- time_stuck_s: 1428
- time_travel_s: 385
- time_using_s: 663
- training_room_entries: 1
- vacuums: 294
- xp_kill: 23599
- xp_kill_events: 365
- xp_other: 1612
- xp_quest: 60603
- xp_rest_bonus: 0
- zone_changes: 362
