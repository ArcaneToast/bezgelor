# Day one: spellslinger (Exile), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `9aae214e` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 12798.0 s (budget 14400 s) |
| Quests | 185 completed of 196 attempted |
| Deaths | 35 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.3 |
| 4 | 555.6 |
| 5 | 942.8 |
| 6 | 1367.7 |
| 7 | 2454.7 |
| 8 | 3011.5 |
| 9 | 4380.5 |
| 10 | 5308.0 |
| 11 | 6046.3 |
| 12 | 6874.9 |
| 13 | 8576.9 |
| 14 | 10245.9 |
| 15 | 12797.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 7.3 | 164.7 | 157.4 |
| 8961 | Wreckage Refuge | 3 | completed | 165.7 | 166.2 | 0.6 |
| 3667 | The Tower | 3 | completed | 167.0 | 169.0 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 169.5 | 282.3 | 112.8 |
| 10138 | Stormy Weather | 3 | completed | 283.1 | 283.7 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 284.6 | 285.1 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 286.0 | 286.5 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 287.1 | 555.6 | 268.5 |
| 3741 | Scattered Supplies | 4 | completed | 556.3 | 564.9 | 8.6 |
| 3886 | Fiery Distraction | 4 | completed | 565.4 | 571.7 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 572.3 | 741.0 | 168.7 |
| 4526 | Spatial Anomaly | 4 | completed | 741.7 | 743.7 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 744.5 | 749.5 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 750.4 | 750.9 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 751.9 | 752.5 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 753.2 | 1087.3 | 334.2 |
| 3963 | More Important Than Revenge | 5 | completed | 1087.9 | 1090.7 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 1091.4 | 1114.9 | 23.4 |
| 8962 | A Banner Day | 5 | completed | 1134.7 | 1154.3 | 19.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1174.3 | 1175.3 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 1175.9 | 1292.1 | 116.2 |
| 9153 | A Widow's Closure | 4 | completed | 1312.3 | 1331.9 | 19.6 |
| 4949 | Tree Hugger | 6 | completed | 1333.1 | 1360.8 | 27.7 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1361.4 | 1362.0 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1362.6 | 1367.7 | 5.1 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1368.3 |  |  |
| 5317 | An Eye for the Color | 6 | completed | 1940.5 | 1941.4 | 0.8 |
| 8953 | The Algoroc Accord | 6 | completed | 1942.0 | 1942.6 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1943.2 | 1981.2 | 38.0 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1981.8 | 1995.0 | 13.2 |
| 10043 | Support Training: Healing | 6 | accepted | 1995.6 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2017.1 | 2022.2 | 5.1 |
| 6680 | Nature's Nightlight | 6 | completed | 2024.9 | 2029.3 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 2030.3 | 2036.0 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 2036.9 | 2597.9 | 561.1 |
| 6679 | Flower Brigade | 6 | completed | 2040.4 | 2426.1 | 385.7 |
| 6674 | Catch and Release | 6 | completed | 2427.2 | 2447.3 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2447.9 | 2454.7 | 6.8 |
| 6671 | A Fiery Escape | 6 | completed | 2455.4 | 2466.9 | 11.5 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2467.5 | 2584.4 | 116.9 |
| 6672 | Greenbough Guardian | 6 | completed | 2585.0 | 2590.4 | 5.4 |
| 6673 | Firefighting | 6 | completed | 2591.0 | 2596.8 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 2599.1 | 2606.7 | 7.6 |
| 6677 | Restoring the Balance | 6 | completed | 2607.9 | 2636.6 | 28.7 |
| 6678 | Dear to My Heart | 6 | completed | 2637.6 | 2639.4 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 2640.6 | 2645.2 | 4.7 |
| 4544 | Sweep and Clear | 6 | completed | 2645.8 | 2653.8 | 7.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2654.5 | 2659.2 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 2660.4 | 2661.6 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 2662.3 | 2663.4 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 2664.0 | 2669.1 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2669.7 | 2692.3 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2692.9 | 2792.6 | 99.8 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2793.4 | 2819.5 | 26.1 |
| 4536 | Yeti Extermination | 7 | completed | 2839.2 | 2923.4 | 84.3 |
| 4946 | Dragged Off.... | 7 | completed | 2924.1 | 2930.2 | 6.1 |
| 3792 | Trapped | 7 | completed | 2931.4 | 3031.8 | 100.3 |
| 4951 | Weapons of War | 7 | completed | 3033.0 | 4891.1 | 1858.2 |
| 6619 | The Watcher's Way | 7 | completed | 3034.2 | 3037.9 | 3.7 |
| 6618 | Sanctuary Enshrined | 7 | completed | 3038.5 | 3051.0 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 3051.6 | 3397.2 | 345.6 |
| 6621 | Tools of the Trade | 7 | completed | 3397.8 | 3404.8 | 7.0 |
| 6625 | Flush the Ambush | 7 | completed | 3405.7 | 3616.2 | 210.5 |
| 6624 | Composing a Toxoid | 7 | completed | 3616.8 | 4037.5 | 420.7 |
| 6623 | Stitched Together | 7 | completed | 4057.9 | 4088.2 | 30.3 |
| 6628 | A Heralded Horn | 7 | completed | 4089.2 | 4121.2 | 32.0 |
| 6629 | Watcher's Warning | 7 | completed | 4121.8 | 4313.1 | 191.3 |
| 9025 | An Explorer's Delicacy | 7 | completed | 4314.0 | 4314.6 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 4315.8 | 4375.3 | 59.5 |
| 6797 | Tampered Signals | 8 | completed | 4375.9 | 4380.5 | 4.6 |
| 6622 | Preyfinder's Demise | 8 | completed | 4381.2 | 4426.7 | 45.5 |
| 6659 | A Visit to the Doctor | 8 | completed | 4427.8 | 4429.1 | 1.3 |
| 6660 | Information Extraction | 8 | completed | 4429.9 | 4441.3 | 11.4 |
| 6661 | Moodie Necropsy | 8 | completed | 4441.9 | 4451.9 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 4452.5 | 4461.8 | 9.3 |
| 6663 | Relic Calling | 8 | completed | 4462.4 | 4488.2 | 25.7 |
| 6668 | Science Lesson | 8 | completed | 4488.8 | 4494.4 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 4495.0 | 4518.2 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 4519.0 | 4521.9 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 4522.5 |  |  |
| 6665 | Vegging Out | 8 | completed | 4663.4 | 4700.1 | 36.7 |
| 4971 | Marooned | 8 | completed | 4701.3 | 4703.1 | 1.8 |
| 3786 | Technical Difficulties | 8 | completed | 4720.1 | 4726.6 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 4727.2 | 4760.3 | 33.0 |
| 3785 | Unwelcome Guests | 8 | completed | 4760.9 | 4890.5 | 129.7 |
| 3765 | He's the Brains | 8 | completed | 4891.7 | 4970.4 | 78.7 |
| 3766 | They're Back! | 8 | accepted | 4971.0 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 4972.0 |  |  |
| 4538 | Expensive Diet | 8 | completed | 4972.8 | 5122.2 | 149.4 |
| 3782 | Dead Silence | 8 | completed | 5123.2 | 5125.2 | 2.0 |
| 3771 | Disturbing Data | 8 | completed | 5126.3 | 5132.6 | 6.3 |
| 4714 | Miner Savior | 9 | completed | 5133.6 | 5302.4 | 168.8 |
| 5024 | Rotten Roan | 9 | completed | 5303.1 | 5308.0 | 4.9 |
| 3912 | Roan Killers | 9 | completed | 5308.8 | 5499.4 | 190.6 |
| 4764 | A Noble Deed | 9 | completed | 5500.1 | 5501.9 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 5502.5 | 5503.1 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 5503.7 | 5504.5 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 5505.1 | 5508.9 | 3.8 |
| 4789 | The Next Steps | 9 | completed | 5509.5 | 5510.5 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 5511.1 | 5516.3 | 5.2 |
| 4705 | Vigilante Justice | 9 | completed | 5516.9 | 5535.7 | 18.9 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 5536.6 | 5537.1 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 5537.8 | 5698.6 | 160.8 |
| 5021 | Fire and Forget | 9 | completed | 5699.3 | 5703.8 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 5705.0 | 5748.1 | 43.1 |
| 7022 | Herbal Remedy | 9 | completed | 5772.5 | 5829.6 | 57.1 |
| 7357 | Trials of a Matria | 9 | completed | 5830.2 | 5831.6 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 5832.2 | 5845.5 | 13.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 5846.1 | 5871.9 | 25.8 |
| 7025 | Sylvan Test of Heart | 9 | completed | 5872.5 | 5936.4 | 63.9 |
| 8759 | Crowning Ceremony | 9 | completed | 5937.0 | 5938.8 | 1.7 |
| 6998 | Gargantuan Tale | 9 | completed | 5940.0 | 5943.1 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 5943.8 | 6047.1 | 103.3 |
| 7000 | Rowsdower at Stake | 9 | completed | 6047.7 | 6053.7 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 6054.4 | 6064.9 | 10.5 |
| 7055 | Wayfarer's Passage | 9 | completed | 6065.9 | 6068.1 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 6069.2 | 6078.0 | 8.8 |
| 7004 | Biting Back | 9 | completed | 6078.7 | 6197.4 | 118.7 |
| 7005 | Risky Riches | 9 | completed | 6198.3 | 6210.0 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 6211.2 | 6213.3 | 2.0 |
| 7590 | Meet the Explorers Union | 10 | completed | 6213.9 | 6214.5 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 6215.2 | 6228.2 | 13.0 |
| 6969 | Making Contact | 10 | completed | 6228.8 | 6238.9 | 10.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 6239.5 | 6365.7 | 126.1 |
| 6970 | Follow the Data | 10 | completed | 6366.3 | 6378.9 | 12.7 |
| 6971 | A Taste of Augmentation | 10 | completed | 6379.6 | 6388.2 | 8.6 |
| 6972 | Caretaker Showdown | 10 | completed | 6388.8 | 6396.7 | 7.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 6397.4 | 6398.0 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 6399.4 | 6563.1 | 163.7 |
| 8813 | In Memory | 10 | completed | 6564.3 | 6569.9 | 5.6 |
| 5034 | The Lurking Terror | 10 | completed | 6571.2 | 6614.1 | 42.9 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 6614.7 | 6617.7 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 6618.4 | 6874.9 | 256.6 |
| 4023 | Gallow's Departed | 9 | completed | 6875.7 | 6877.6 | 1.8 |
| 4723 | Thieving Skeech | 10 | completed | 6878.4 | 6913.4 | 35.0 |
| 3915 | A Freebot Puzzle | 10 | completed | 6914.5 | 6982.6 | 68.1 |
| 3927 | The War On Slush | 10 | completed | 6983.8 | 6993.0 | 9.2 |
| 3925 | Slushed Away | 10 | completed | 6993.8 | 7235.2 | 241.4 |
| 8857 | Crushing the Crowes | 10 | completed | 7236.0 | 7236.7 | 0.7 |
| 4711 | Prohibition | 10 | completed | 7237.9 | 7244.0 | 6.1 |
| 4718 | Rummage for Clues | 10 | completed | 7245.0 | 7294.5 | 49.5 |
| 6973 | Careful Pickings | 10 | completed | 7315.0 | 7360.6 | 45.6 |
| 8825 | Popping Spiders | 11 | completed | 7361.7 | 7387.5 | 25.8 |
| 8816 | Unwinding Webs | 11 | completed | 7407.3 | 7470.1 | 62.8 |
| 8842 | Invading Arachnids | 11 | completed | 7490.1 | 7726.4 | 236.3 |
| 8853 | Silk Prison | 11 | completed | 7727.2 | 7735.6 | 8.4 |
| 7051 | Covert Communications | 11 | completed | 7736.6 | 7737.3 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 7738.1 | 7743.9 | 5.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 7744.7 | 7747.0 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 7748.6 | 8166.5 | 417.9 |
| 6984 | Divert Attention | 11 | completed | 8167.3 | 8227.7 | 60.4 |
| 6985 | Going Out with a Blast | 11 | completed | 8228.5 | 8236.0 | 7.5 |
| 6986 | Shoot for the Stars | 11 | completed | 8236.8 | 8239.9 | 3.1 |
| 6987 | Invasive Intelligence | 11 | accepted | 8240.7 |  |  |
| 6990 | Research and Development | 11 | completed | 8255.7 | 8567.9 | 312.1 |
| 6989 | Listen Like Shadows | 11 | completed | 8568.9 | 8576.9 | 8.0 |
| 7617 | Rockridge Rascals | 11 | completed | 8578.3 | 8620.4 | 42.1 |
| 7618 | Small But Effective | 11 | completed | 8621.2 | 8624.8 | 3.5 |
| 7627 | Cat Burglary | 11 | completed | 8625.6 | 8633.0 | 7.4 |
| 5408 | A Grim Inquisition | 11 | completed | 8634.3 | 8832.4 | 198.1 |
| 4737 | Freedom at Any Cost | 11 | completed | 8833.2 | 8858.1 | 24.9 |
| 4741 | Breakout | 11 | accepted | 8858.9 |  |  |
| 4294 | A Call to Arm | 11 | completed | 8931.5 | 8934.7 | 3.2 |
| 3939 | Alpha Strike | 11 | completed | 8935.5 | 8977.9 | 42.4 |
| 3930 | The Final Showdown | 11 | completed | 8978.7 | 9060.2 | 81.5 |
| 5425 | Gallow's Savior | 11 | completed | 9061.1 | 9062.2 | 1.1 |
| 3918 | Too Many Girrok! | 11 | completed | 9063.2 | 9253.5 | 190.3 |
| 4771 | Automated Demolition | 11 | accepted | 9254.5 |  |  |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 9256.4 | 9395.5 | 139.1 |
| 4743 | Fiery Vengeance | 11 | accepted | 9396.4 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 9398.2 | 9514.8 | 116.6 |
| 4830 | Dangerous Science | 12 | completed | 9515.6 | 9516.8 | 1.1 |
| 4978 | Coming in Hot! | 12 | completed | 9517.6 | 9519.9 | 2.4 |
| 4856 | The Best Offense | 12 | completed | 9520.8 | 9998.4 | 477.6 |
| 4842 | Power Surge | 12 | completed | 10018.2 | 10062.0 | 43.8 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 10062.8 | 10067.9 | 5.1 |
| 5465 | Shields Up | 12 | completed | 10068.7 | 10079.5 | 10.8 |
| 4989 | Clear a Path to Belle | 12 | completed | 10080.3 | 10265.9 | 185.5 |
| 5469 | Scientific Sampling | 12 | completed | 10285.8 | 10886.9 | 601.2 |
| 7635 | Augmentation Case Study | 12 | completed | 10887.8 | 10896.5 | 8.8 |
| 4826 | Power Struggle  | 12 | completed | 10897.4 | 10898.4 | 1.1 |
| 4984 | Death from Above | 12 | completed | 10899.4 | 10914.4 | 15.1 |
| 4987 | Spawned Out | 12 | completed | 10915.6 | 11336.3 | 420.6 |
| 5318 | Grafted Gronyx | 12 | completed | 11337.1 | 12146.3 | 809.1 |
| 4825 | Closing the Circuit | 12 | completed | 12147.5 | 12154.3 | 6.7 |
| 4982 | Following Orders | 12 | accepted | 12155.7 |  |  |
| 6961 | A Meeting of Minds | 12 | completed | 12157.8 | 12159.8 | 2.0 |
| 6995 | Primal Extraction | 12 | accepted | 12160.6 |  |  |
| 6953 | Trespasser | 12 | completed | 12161.5 | 12163.5 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 12164.4 | 12457.9 | 293.5 |
| 6955 | Seeking the Source | 12 | completed | 12459.0 | 12464.2 | 5.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 12465.1 | 12467.5 | 2.5 |
| 6964 | Spilling Lifeblood | 12 | completed | 12468.4 | 12558.6 | 90.2 |
| 6959 | Horizon | 12 | completed | 12559.9 | 12567.1 | 7.2 |
| 6960 | Revealing the Source | 12 | completed | 12567.9 | 12570.5 | 2.6 |
| 6952 | Primal Blades | 12 | completed | 12571.4 | 12797.6 | 226.2 |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (192 s last) |  |
| teleport_failed | 1 | 10043  | a GM teleport was refused | interacting with teleporter 71123 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10043  | a creature the quest needs has no spawn in the world data | no spawn of [70967] ("M.A.C.") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | activate [33126]; objective text: "Hack $m(creature=33126)"; progress 3/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | location [{51, {3211.072021, -898.179871, -2157.401855}}]; objective text: "Return to Shroud Gloom"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4741 Breakout | the objective didn't advance in three tries | activate [17614]; objective text: "Disable the third $(creature=17614)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4771  |  | the quest's item 12452 is not in the bags |  |
| objective_stuck | 1 | 4771 Automated Demolition | the objective didn't advance in three tries | {:use_item, 12452, [17581]}; objective text: "Use $m(creature=17573) to destroy $m(creature=17581) "; progress 0/3 after 3 attempts (0 s last) |  |
| oracle_rejected | 1 |  | the client's parser rejected a server packet | :server_entity_command: {:error, "client consumed 29374 of 127680 bits"} |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 7
- action_set_in_combat: 261
- action_set_updates: 6
- activations: 398
- amps_taken: 8
- bags_full: 328
- cast_refused_0xA7: 349
- cast_refused_0xD: 1
- cast_refused_0xF: 33
- casts: 6855
- client_packets_received: 355156
- combat_log_entries: 22110
- creatures_avoided: 6
- csi_answered: 37
- deaths: 35
- equipped_upgrades: 1
- fight_notes: 40
- fight_seconds: 6897
- fight_secs_died: 244
- fight_secs_futile: 561
- fight_secs_killed: 6092
- fights_died: 17
- fights_futile: 27
- fights_killed: 336
- fights_unfinished: 44
- group_quests_skipped: 10
- heals_cast: 546
- holocrypt_wakes: 25
- junk_deleted: 13
- kills: 336
- loot_granted: 723
- loot_offered: 734
- objective_attempts: 385
- quest_abilities_granted: 36
- quest_abilities_removed: 15
- quest_ability_casts: 39
- quests_completed: 185
- repairs: 8
- repairs_refused: 1
- rest_heals: 637
- retreats: 20
- server_warnings_by_tag: {'Ability': 268, 'Challenge': 22, 'Instance': 1, 'Repair': 1, 'Terrain': 1}
- shields_cast: 334
- spells_started: 28120
- teleports: 99
- time_combat_s: 7102
- time_dialog_s: 135
- time_housekeeping_s: 49
- time_loot_s: 304
- time_overhead_s: 256
- time_pump_s: 12595
- time_recover_s: 3805
- time_stuck_s: 597
- time_travel_s: 477
- time_using_s: 671
- vacuums: 308
- xp_kill: 28648
- xp_kill_events: 391
- xp_other: 3065
- xp_quest: 68478
- xp_rest_bonus: 0
- zone_changes: 363
