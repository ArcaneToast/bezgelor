# Day one: engineer (Exile), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `9aae214e` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 14433.1 s (budget 14400 s) |
| Quests | 172 completed of 184 attempted |
| Deaths | 36 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.8 |
| 4 | 371.9 |
| 5 | 620.3 |
| 6 | 782.6 |
| 7 | 1598.0 |
| 8 | 1939.8 |
| 9 | 2510.3 |
| 10 | 3442.3 |
| 11 | 3910.7 |
| 12 | 5356.9 |
| 13 | 8899.7 |
| 14 | 12530.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 6.8 | 138.7 | 131.9 |
| 3667 | The Tower | 3 | completed | 139.3 | 141.2 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 141.8 | 193.0 | 51.2 |
| 8961 | Wreckage Refuge | 3 | completed | 193.9 | 194.5 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 195.3 | 195.9 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 196.8 | 197.3 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 198.2 | 198.7 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 199.3 | 371.9 | 172.6 |
| 3741 | Scattered Supplies | 4 | completed | 372.6 | 381.5 | 8.9 |
| 3886 | Fiery Distraction | 4 | completed | 382.1 | 388.3 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 389.1 | 457.2 | 68.2 |
| 4526 | Spatial Anomaly | 4 | completed | 457.9 | 459.9 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 460.7 | 465.7 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 466.7 | 467.2 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 468.2 | 468.8 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 469.5 | 659.2 | 189.7 |
| 3963 | More Important Than Revenge | 5 | completed | 659.7 | 662.5 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 663.4 | 667.8 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 668.7 | 669.3 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 670.3 | 671.3 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 671.8 | 753.4 | 81.5 |
| 9153 | A Widow's Closure | 4 | completed | 754.6 | 755.1 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 756.3 | 775.8 | 19.4 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 776.3 | 777.0 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 777.6 | 782.6 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 783.2 |  |  |
| 4544 | Sweep and Clear | 6 | completed | 1292.9 | 1300.9 | 7.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1301.5 | 1306.8 | 5.3 |
| 6680 | Nature's Nightlight | 6 | completed | 1309.4 | 1313.8 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1314.8 | 1320.5 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1321.4 | 1612.7 | 291.3 |
| 6679 | Flower Brigade | 6 | completed | 1324.9 | 1500.3 | 175.4 |
| 6674 | Catch and Release | 6 | completed | 1501.4 | 1521.5 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1522.1 | 1528.9 | 6.7 |
| 6671 | A Fiery Escape | 6 | completed | 1529.5 | 1538.9 | 9.5 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1539.5 | 1599.1 | 59.6 |
| 6672 | Greenbough Guardian | 6 | completed | 1599.7 | 1605.0 | 5.4 |
| 6673 | Firefighting | 6 | completed | 1605.6 | 1611.5 | 5.9 |
| 6805 | Journey to Woodhaven | 6 | completed | 1613.9 | 1621.4 | 7.5 |
| 10071 | Support Training: Tanking | 6 | completed | 1622.6 | 1645.3 | 22.7 |
| 6677 | Restoring the Balance | 6 | completed | 1645.9 | 1674.6 | 28.7 |
| 6678 | Dear to My Heart | 6 | completed | 1675.6 | 1677.4 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 1678.7 | 1683.4 | 4.7 |
| 8953 | The Algoroc Accord | 6 | completed | 1684.0 | 1684.7 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1685.2 | 1709.7 | 24.5 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1710.3 | 1723.5 | 13.3 |
| 5317 | An Eye for the Color | 6 | completed | 1724.4 | 1725.2 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1725.9 | 1730.7 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1731.9 | 1733.1 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 1733.7 | 1734.8 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 1735.4 | 1740.5 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 1741.1 | 1763.7 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1764.2 | 1818.4 | 54.2 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1819.2 | 1826.2 | 7.0 |
| 4536 | Yeti Extermination | 7 | completed | 1826.8 | 1940.8 | 113.9 |
| 4946 | Dragged Off.... | 7 | completed | 1941.4 | 1947.5 | 6.1 |
| 3792 | Trapped | 7 | completed | 1948.7 | 1999.4 | 50.7 |
| 4951 | Weapons of War | 7 | completed | 2000.6 | 2933.8 | 933.2 |
| 6619 | The Watcher's Way | 7 | completed | 2001.9 | 2005.5 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2006.1 | 2018.5 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2019.1 | 2104.4 | 85.3 |
| 6621 | Tools of the Trade | 7 | completed | 2105.0 | 2112.0 | 6.9 |
| 6625 | Flush the Ambush | 7 | completed | 2112.9 | 2179.1 | 66.2 |
| 6624 | Composing a Toxoid | 7 | completed | 2179.7 | 2332.7 | 153.0 |
| 6623 | Stitched Together | 7 | completed | 2334.1 | 2345.4 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 2346.3 | 2366.9 | 20.7 |
| 6629 | Watcher's Warning | 7 | completed | 2367.5 | 2459.5 | 92.0 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2460.4 | 2461.0 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2462.2 | 2486.0 | 23.8 |
| 6797 | Tampered Signals | 8 | completed | 2486.6 | 2491.1 | 4.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2491.7 | 2508.2 | 16.5 |
| 6659 | A Visit to the Doctor | 8 | completed | 2509.1 | 2510.3 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 2511.0 | 2522.1 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 2522.7 | 2532.7 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2533.3 | 2542.7 | 9.3 |
| 6663 | Relic Calling | 8 | completed | 2543.2 | 2564.9 | 21.6 |
| 6668 | Science Lesson | 8 | completed | 2565.5 | 2571.1 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 2571.7 | 2594.8 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2595.7 | 2598.5 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2599.1 |  |  |
| 6665 | Vegging Out | 8 | completed | 2685.1 | 2719.1 | 34.0 |
| 4971 | Marooned | 8 | completed | 2720.3 | 2722.1 | 1.8 |
| 3786 | Technical Difficulties | 8 | completed | 2739.0 | 2745.5 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 2746.1 | 2861.7 | 115.6 |
| 3785 | Unwelcome Guests | 8 | completed | 2862.3 | 2933.3 | 70.9 |
| 3765 | He's the Brains | 8 | completed | 2934.4 | 3017.7 | 83.3 |
| 3766 | They're Back! | 8 | accepted | 3018.3 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 3019.3 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3020.1 | 3158.4 | 138.3 |
| 3782 | Dead Silence | 8 | completed | 3159.4 | 3161.3 | 1.9 |
| 3771 | Disturbing Data | 8 | completed | 3162.5 | 3168.7 | 6.3 |
| 4714 | Miner Savior | 9 | completed | 3169.7 | 3281.8 | 112.1 |
| 5024 | Rotten Roan | 9 | completed | 3282.5 | 3287.4 | 4.9 |
| 3912 | Roan Killers | 9 | completed | 3288.0 | 3513.4 | 225.4 |
| 4764 | A Noble Deed | 9 | completed | 3514.0 | 3515.8 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 3516.4 | 3517.0 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 3517.6 | 3518.4 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 3519.0 | 3522.7 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 3523.3 | 3524.2 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 3524.8 | 3530.0 | 5.1 |
| 4705 | Vigilante Justice | 9 | completed | 3530.6 | 3558.5 | 27.9 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 3559.3 | 3559.9 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 3560.5 | 3671.1 | 110.6 |
| 5021 | Fire and Forget | 9 | completed | 3671.8 | 3676.3 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 3677.5 | 3682.3 | 4.8 |
| 7022 | Herbal Remedy | 9 | completed | 3683.6 | 3740.5 | 57.0 |
| 7357 | Trials of a Matria | 9 | completed | 3741.1 | 3742.5 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 3743.1 | 3756.3 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 3756.9 | 3774.6 | 17.8 |
| 7025 | Sylvan Test of Heart | 9 | completed | 3775.3 | 3793.8 | 18.5 |
| 8759 | Crowning Ceremony | 9 | completed | 3794.4 | 3796.1 | 1.7 |
| 6998 | Gargantuan Tale | 9 | completed | 3797.3 | 3800.4 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 3801.0 | 3910.7 | 109.7 |
| 7000 | Rowsdower at Stake | 9 | completed | 3911.5 | 3917.6 | 6.1 |
| 7002 | Breaking Free | 9 | completed | 3918.2 | 3928.3 | 10.1 |
| 7055 | Wayfarer's Passage | 9 | completed | 3929.3 | 3931.5 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 3932.6 | 3941.4 | 8.8 |
| 7004 | Biting Back | 9 | completed | 3942.0 | 4039.4 | 97.3 |
| 7005 | Risky Riches | 9 | completed | 4040.3 | 4052.0 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 4053.2 | 4055.2 | 2.0 |
| 7590 | Meet the Explorers Union | 10 | completed | 4055.8 | 4056.5 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 4057.1 | 4070.1 | 13.0 |
| 6969 | Making Contact | 10 | completed | 4070.8 | 4080.8 | 10.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4081.4 | 4158.2 | 76.8 |
| 6970 | Follow the Data | 10 | completed | 4158.8 | 4171.4 | 12.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 4172.0 | 4180.5 | 8.5 |
| 6972 | Caretaker Showdown | 10 | completed | 4181.1 | 4189.0 | 7.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 4189.7 | 4190.2 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 4191.5 | 4345.5 | 154.0 |
| 8813 | In Memory | 10 | completed | 4346.7 | 4352.3 | 5.6 |
| 5034 | The Lurking Terror | 10 | completed | 4353.5 | 4378.2 | 24.6 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 4378.8 | 4381.8 | 3.0 |
| 4785 | Emergency Extraction | 10 | accepted | 4382.5 |  |  |
| 4711 | Prohibition | 10 | completed | 5341.7 | 5347.5 | 5.8 |
| 3927 | The War On Slush | 10 | completed | 5348.1 | 5356.9 | 8.8 |
| 3925 | Slushed Away | 10 | completed | 5357.7 | 6026.8 | 669.1 |
| 8857 | Crushing the Crowes | 10 | completed | 6046.6 | 6066.3 | 19.8 |
| 4718 | Rummage for Clues | 10 | achieved | 6086.4 |  |  |
| 3915 | A Freebot Puzzle | 10 | completed | 6163.8 | 6172.4 | 8.7 |
| 4723 | Thieving Skeech | 10 | completed | 6173.7 | 6181.7 | 8.0 |
| 6973 | Careful Pickings | 10 | completed | 6183.1 | 6190.5 | 7.4 |
| 8825 | Popping Spiders | 11 | completed | 6191.6 | 6198.4 | 6.8 |
| 8816 | Unwinding Webs | 11 | completed | 6199.2 | 6205.0 | 5.8 |
| 8842 | Invading Arachnids | 11 | completed | 6205.9 | 6553.9 | 348.0 |
| 8853 | Silk Prison | 11 | completed | 6573.7 | 6620.1 | 46.5 |
| 7051 | Covert Communications | 11 | completed | 6640.2 | 6660.0 | 19.8 |
| 6981 | Ghost Intel | 11 | completed | 6679.8 | 6742.6 | 62.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 6762.4 | 6802.6 | 40.2 |
| 6983 | Sum Zero Aggressor | 11 | completed | 6823.2 | 7791.9 | 968.7 |
| 6984 | Divert Attention | 11 | completed | 7792.7 | 7799.5 | 6.8 |
| 6985 | Going Out with a Blast | 11 | completed | 7800.3 | 7807.7 | 7.4 |
| 6986 | Shoot for the Stars | 11 | completed | 7808.5 | 7811.6 | 3.1 |
| 6987 | Invasive Intelligence | 11 | accepted | 7812.4 |  |  |
| 6990 | Research and Development | 11 | completed | 7903.8 | 8128.7 | 224.9 |
| 6989 | Listen Like Shadows | 11 | completed | 8129.7 | 8137.7 | 7.9 |
| 7617 | Rockridge Rascals | 11 | completed | 8139.1 | 8175.0 | 35.9 |
| 7618 | Small But Effective | 11 | completed | 8194.8 | 8236.3 | 41.5 |
| 7627 | Cat Burglary | 11 | completed | 8256.2 | 8301.6 | 45.4 |
| 5408 | A Grim Inquisition | 11 | completed | 8321.8 | 8919.8 | 598.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 8939.7 | 8983.7 | 44.1 |
| 4741 | Breakout | 11 | completed | 8984.6 | 9037.1 | 52.5 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 9038.0 | 9540.5 | 502.5 |
| 4743 | Fiery Vengeance | 11 | accepted | 9560.4 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 9630.4 | 10174.8 | 544.4 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 10176.0 | 10181.0 | 5.0 |
| 4978 | Coming in Hot! | 12 | completed | 10181.8 | 10203.2 | 21.4 |
| 4856 | The Best Offense | 12 | completed | 10223.0 | 10949.8 | 726.8 |
| 4842 | Power Surge | 12 | completed | 10950.7 | 11012.4 | 61.7 |
| 5465 | Shields Up | 12 | completed | 11032.2 | 11081.1 | 48.9 |
| 4989 | Clear a Path to Belle | 12 | completed | 11100.9 | 11561.1 | 460.2 |
| 5469 | Scientific Sampling | 12 | completed | 11580.9 | 12502.8 | 921.9 |
| 4826 | Power Struggle  | 12 | completed | 12503.6 | 12504.7 | 1.1 |
| 4984 | Death from Above | 12 | completed | 12505.6 | 12520.6 | 15.1 |
| 7635 | Augmentation Case Study | 12 | completed | 12521.8 | 12530.5 | 8.7 |
| 4987 | Spawned Out | 12 | accepted | 12531.3 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 12557.4 | 13262.0 | 704.6 |
| 4982 | Following Orders | 12 | accepted | 13282.4 |  |  |
| 6961 | A Meeting of Minds | 12 | completed | 13360.5 | 13400.5 | 40.1 |
| 6995 | Primal Extraction | 12 | accepted | 13420.4 |  |  |
| 6953 | Trespasser | 12 | completed | 13440.2 | 13480.4 | 40.2 |
| 6957 | Further Analysis | 12 | completed | 13500.3 | 14187.3 | 687.0 |
| 6955 | Seeking the Source | 12 | completed | 14188.4 | 14193.6 | 5.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 14194.4 | 14196.9 | 2.4 |
| 6964 | Spilling Lifeblood | 12 | accepted | 14197.7 |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (121 s last) |  |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4785 Emergency Extraction | the objective didn't advance in three tries | kill [17692, 17693, 14863]; objective text: "Kill Slateface Gronyx"; progress 600/1000 after 3 attempts (233 s last) |  |
| turn_in_refused | 1 | 4718 Rummage for Clues | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | activate [33126]; objective text: "Hack $m(creature=33126)"; progress 3/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | location [{51, {3211.072021, -898.179871, -2157.401855}}]; objective text: "Return to Shroud Gloom"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| no_live_target | 3 | 4987  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [20996] near their spawns in world 51 |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 0/1000 after 3 attempts (6 s last) |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 11
- action_set_in_combat: 197
- action_set_updates: 6
- activations: 392
- amps_taken: 8
- bags_full: 315
- cast_refused_0x33: 67
- cast_refused_0xD: 102
- cast_refused_0xF: 11
- casts: 3710
- client_packets_received: 315788
- combat_log_entries: 13585
- creatures_avoided: 6
- csi_answered: 37
- deaths: 36
- equipped_upgrades: 5
- fight_notes: 31
- fight_seconds: 4440
- fight_secs_died: 232
- fight_secs_goal: 14
- fight_secs_killed: 4014
- fight_secs_timeout: 180
- fights_died: 28
- fights_goal: 2
- fights_killed: 351
- fights_timeout: 3
- fights_unfinished: 33
- group_quests_skipped: 10
- holocrypt_wakes: 25
- junk_deleted: 15
- kills: 351
- loot_granted: 669
- loot_offered: 674
- objective_attempts: 362
- quest_abilities_granted: 40
- quest_abilities_removed: 15
- quest_ability_casts: 37
- quests_completed: 172
- repairs: 8
- retreats: 24
- server_warnings_by_tag: {'Ability': 208, 'Challenge': 15, 'Terrain': 1}
- spells_started: 15671
- teleports: 100
- time_combat_s: 4607
- time_dialog_s: 142
- time_housekeeping_s: 40
- time_loot_s: 322
- time_overhead_s: 233
- time_pump_s: 14195
- time_recover_s: 8061
- time_stuck_s: 1425
- time_travel_s: 381
- time_using_s: 648
- training_room_entries: 1
- vacuums: 313
- xp_kill: 23728
- xp_kill_events: 372
- xp_other: 2063
- xp_quest: 59291
- xp_rest_bonus: 0
- zone_changes: 367
