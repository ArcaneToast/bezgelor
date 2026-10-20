# Day one: esper (Exile), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `eb46f339` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 11042.2 s (budget 14400 s) |
| Quests | 189 completed of 208 attempted |
| Deaths | 26 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.3 |
| 4 | 778.3 |
| 5 | 1146.0 |
| 6 | 1508.6 |
| 7 | 2583.7 |
| 8 | 3061.1 |
| 9 | 3887.9 |
| 10 | 4768.7 |
| 11 | 5233.4 |
| 12 | 5991.7 |
| 13 | 7649.8 |
| 14 | 9181.9 |
| 15 | 11041.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 7.3 | 221.1 | 213.8 |
| 8961 | Wreckage Refuge | 3 | completed | 222.1 | 222.7 | 0.6 |
| 3667 | The Tower | 3 | completed | 223.5 | 225.5 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 226.0 | 343.4 | 117.3 |
| 10138 | Stormy Weather | 3 | completed | 344.2 | 344.7 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 345.7 | 346.2 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 347.1 | 347.6 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 348.2 | 778.3 | 430.1 |
| 3741 | Scattered Supplies | 4 | completed | 779.0 | 787.9 | 8.9 |
| 3886 | Fiery Distraction | 4 | completed | 788.5 | 794.8 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 795.3 | 945.5 | 150.2 |
| 4526 | Spatial Anomaly | 4 | completed | 946.2 | 948.2 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 949.0 | 954.1 | 5.1 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 955.0 | 955.5 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 956.5 | 957.1 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 957.8 | 1315.5 | 357.7 |
| 3963 | More Important Than Revenge | 5 | completed | 1316.0 | 1318.8 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 1319.5 | 1343.0 | 23.4 |
| 8962 | A Banner Day | 5 | completed | 1362.8 | 1382.4 | 19.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1383.5 | 1384.4 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 1385.0 | 1476.6 | 91.6 |
| 9153 | A Widow's Closure | 4 | completed | 1477.8 | 1478.4 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1479.6 | 1501.8 | 22.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1502.4 | 1503.0 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1503.6 | 1508.6 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1509.2 |  |  |
| 4544 | Sweep and Clear | 6 | completed | 2038.6 | 2046.5 | 7.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2047.2 | 2052.3 | 5.2 |
| 6680 | Nature's Nightlight | 6 | completed | 2055.0 | 2059.4 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 2060.4 | 2066.1 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 2066.9 | 2704.5 | 637.6 |
| 6679 | Flower Brigade | 6 | completed | 2070.6 | 2362.7 | 292.1 |
| 6674 | Catch and Release | 6 | accepted | 2363.7 |  |  |
| 6671 | A Fiery Escape | 6 | completed | 2469.6 | 2485.0 | 15.4 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2485.6 | 2577.7 | 92.1 |
| 6672 | Greenbough Guardian | 6 | completed | 2578.3 | 2583.7 | 5.4 |
| 6673 | Firefighting | 6 | completed | 2584.4 | 2590.8 | 6.4 |
| 6805 | Journey to Woodhaven | 6 | completed | 2591.5 | 2599.4 | 7.8 |
| 10072 | Support Training: Healing | 6 | accepted | 2600.6 |  |  |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2667.4 | 2674.1 | 6.7 |
| 6677 | Restoring the Balance | 6 | completed | 2674.7 | 2703.4 | 28.7 |
| 6678 | Dear to My Heart | 6 | completed | 2705.7 | 2707.5 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 2708.7 | 2713.4 | 4.7 |
| 8953 | The Algoroc Accord | 6 | completed | 2714.1 | 2714.7 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2715.3 | 2742.9 | 27.5 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2743.5 | 2756.7 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 2757.6 | 2758.4 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2759.1 | 2763.8 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 2765.0 | 2766.2 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 2766.9 | 2767.9 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 2768.5 | 2773.7 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2774.3 | 2796.8 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2797.4 | 2867.8 | 70.4 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2868.6 | 2875.6 | 7.0 |
| 4536 | Yeti Extermination | 7 | completed | 2876.2 | 2990.2 | 114.1 |
| 4946 | Dragged Off.... | 7 | completed | 2990.9 | 2997.0 | 6.1 |
| 3792 | Trapped | 7 | completed | 2998.2 | 3061.1 | 62.9 |
| 4951 | Weapons of War | 7 | completed | 3062.3 | 4222.9 | 1160.6 |
| 6619 | The Watcher's Way | 7 | completed | 3063.6 | 3067.2 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 3067.8 | 3080.2 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 3080.9 | 3265.7 | 184.9 |
| 6621 | Tools of the Trade | 7 | completed | 3266.3 | 3273.3 | 6.9 |
| 6625 | Flush the Ambush | 7 | accepted | 3274.2 |  |  |
| 6623 | Stitched Together | 7 | completed | 3347.0 | 3358.3 | 11.3 |
| 6624 | Composing a Toxoid | 7 | completed | 3358.9 | 3557.6 | 198.7 |
| 6628 | A Heralded Horn | 7 | completed | 3559.3 | 3588.2 | 28.9 |
| 6629 | Watcher's Warning | 7 | completed | 3588.9 | 3690.3 | 101.4 |
| 9025 | An Explorer's Delicacy | 7 | completed | 3691.2 | 3691.8 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 3693.0 | 3731.9 | 38.9 |
| 6797 | Tampered Signals | 8 | completed | 3732.5 | 3756.0 | 23.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 3775.6 | 3815.0 | 39.3 |
| 6659 | A Visit to the Doctor | 8 | completed | 3815.9 | 3817.0 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 3817.7 | 3828.8 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 3829.4 | 3839.4 | 10.1 |
| 6662 | Grave Robbery | 8 | completed | 3840.1 | 3849.4 | 9.4 |
| 6663 | Relic Calling | 8 | completed | 3850.0 | 3889.0 | 39.0 |
| 6668 | Science Lesson | 8 | completed | 3889.7 | 3895.3 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 3895.9 | 3919.1 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 3920.0 | 3922.8 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 3923.4 |  |  |
| 6665 | Vegging Out | 8 | completed | 4037.1 | 4070.0 | 32.9 |
| 4971 | Marooned | 8 | completed | 4071.2 | 4073.0 | 1.8 |
| 5284 | Mining Opportunity | 8 | completed | 4073.9 | 4074.5 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 4075.5 | 4082.0 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 4082.6 | 4146.8 | 64.2 |
| 3785 | Unwelcome Guests | 8 | completed | 4147.4 | 4222.4 | 75.0 |
| 3765 | He's the Brains | 8 | completed | 4223.6 | 4296.3 | 72.7 |
| 3766 | They're Back! | 8 | accepted | 4296.9 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 4297.8 |  |  |
| 4538 | Expensive Diet | 8 | completed | 4298.6 | 4424.0 | 125.3 |
| 3782 | Dead Silence | 8 | completed | 4425.0 | 4426.9 | 1.9 |
| 3771 | Disturbing Data | 8 | accepted | 4428.0 |  |  |
| 4714 | Miner Savior | 9 | completed | 4493.3 | 4564.8 | 71.6 |
| 5024 | Rotten Roan | 9 | completed | 4565.5 | 4570.4 | 4.9 |
| 3912 | Roan Killers | 9 | completed | 4571.0 | 4768.7 | 197.7 |
| 4764 | A Noble Deed | 9 | completed | 4769.5 | 4771.4 | 1.9 |
| 4780 | Sizing Up the Situation | 9 | completed | 4772.0 | 4772.6 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 4773.2 | 4774.0 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 4774.6 | 4778.4 | 3.8 |
| 4789 | The Next Steps | 9 | completed | 4779.0 | 4779.9 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 4780.5 | 4785.7 | 5.2 |
| 4705 | Vigilante Justice | 9 | completed | 4786.3 | 4805.5 | 19.2 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 4806.3 | 4806.9 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 4807.5 | 4894.5 | 87.0 |
| 5021 | Fire and Forget | 9 | completed | 4895.2 | 4899.7 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 4900.9 | 4945.5 | 44.6 |
| 7022 | Herbal Remedy | 9 | completed | 4965.8 | 5022.9 | 57.2 |
| 7357 | Trials of a Matria | 9 | completed | 5023.6 | 5024.9 | 1.4 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 5025.6 | 5038.8 | 13.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 5039.5 | 5062.4 | 22.9 |
| 7025 | Sylvan Test of Heart | 9 | completed | 5063.0 | 5129.2 | 66.2 |
| 8759 | Crowning Ceremony | 9 | completed | 5129.8 | 5131.5 | 1.7 |
| 6998 | Gargantuan Tale | 9 | completed | 5132.8 | 5136.0 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 5136.6 | 5226.7 | 90.1 |
| 7000 | Rowsdower at Stake | 9 | completed | 5227.4 | 5233.4 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 5234.2 | 5244.7 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 5245.7 | 5247.9 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 5249.0 | 5257.8 | 8.8 |
| 7004 | Biting Back | 9 | completed | 5258.5 | 5341.2 | 82.7 |
| 7005 | Risky Riches | 9 | completed | 5342.1 | 5353.8 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 5355.0 | 5357.1 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 5357.7 | 5358.4 | 0.7 |
| 6968 | Gather the Crew | 10 | completed | 5359.0 | 5372.0 | 13.0 |
| 6969 | Making Contact | 10 | completed | 5372.7 | 5382.7 | 10.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 5383.3 | 5489.3 | 106.0 |
| 6970 | Follow the Data | 10 | completed | 5490.0 | 5502.6 | 12.6 |
| 6971 | A Taste of Augmentation | 10 | completed | 5503.2 | 5511.7 | 8.6 |
| 6972 | Caretaker Showdown | 10 | completed | 5512.4 | 5520.2 | 7.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 5520.9 | 5521.5 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 5522.7 | 5684.3 | 161.6 |
| 8813 | In Memory | 10 | completed | 5685.5 | 5691.2 | 5.6 |
| 5034 | The Lurking Terror | 10 | completed | 5692.4 | 5737.2 | 44.8 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 5737.8 | 5740.9 | 3.1 |
| 4785 | Emergency Extraction | 10 | completed | 5741.6 | 5902.0 | 160.4 |
| 4023 | Gallow's Departed | 9 | completed | 5902.6 | 5904.1 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 5904.8 | 5912.4 | 7.6 |
| 3915 | A Freebot Puzzle | 10 | accepted | 5913.3 |  |  |
| 3927 | The War On Slush | 10 | completed | 5982.8 | 5991.7 | 8.9 |
| 3925 | Slushed Away | 10 | completed | 5992.6 | 6197.3 | 204.7 |
| 8857 | Crushing the Crowes | 10 | completed | 6198.1 | 6198.8 | 0.7 |
| 4711 | Prohibition | 10 | completed | 6199.9 | 6206.0 | 6.2 |
| 4718 | Rummage for Clues | 10 | completed | 6207.1 | 6272.0 | 64.9 |
| 6973 | Careful Pickings | 10 | completed | 6273.4 | 6299.9 | 26.5 |
| 8825 | Popping Spiders | 11 | completed | 6320.1 | 6364.9 | 44.8 |
| 8816 | Unwinding Webs | 11 | completed | 6384.8 | 6430.7 | 45.8 |
| 8842 | Invading Arachnids | 11 | completed | 6431.6 | 6541.3 | 109.7 |
| 8853 | Silk Prison | 11 | completed | 6542.1 | 6550.6 | 8.5 |
| 7051 | Covert Communications | 11 | completed | 6551.6 | 6552.3 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 6553.2 | 6559.0 | 5.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 6559.8 | 6562.1 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 6563.7 | 6749.0 | 185.3 |
| 6984 | Divert Attention | 11 | completed | 6749.8 | 6756.8 | 6.9 |
| 6985 | Going Out with a Blast | 11 | accepted | 6757.6 |  |  |
| 6989 | Listen Like Shadows | 11 | completed | 6829.9 | 6837.9 | 8.0 |
| 6987 | Invasive Intelligence | 11 | accepted | 6838.9 |  |  |
| 6990 | Research and Development | 11 | accepted | 6854.0 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 7011.8 | 7035.3 | 23.6 |
| 7618 | Small But Effective | 11 | completed | 7036.1 | 7039.7 | 3.5 |
| 7627 | Cat Burglary | 11 | completed | 7040.5 | 7048.0 | 7.5 |
| 5408 | A Grim Inquisition | 11 | accepted | 7049.2 |  |  |
| 4743 | Fiery Vengeance | 11 | accepted | 7247.9 |  |  |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 7249.5 | 7378.7 | 129.2 |
| 4737 | Freedom at Any Cost | 11 | completed | 7379.6 | 7385.4 | 5.9 |
| 4741 | Breakout | 11 | completed | 7386.2 | 7398.8 | 12.5 |
| 4771 | Automated Demolition | 11 | accepted | 7399.9 |  |  |
| 3939 | Alpha Strike | 11 | completed | 7460.6 | 7588.6 | 128.1 |
| 4294 | A Call to Arm | 11 | completed | 7608.5 | 7649.8 | 41.3 |
| 3930 | The Final Showdown | 11 | completed | 7669.7 | 7773.8 | 104.1 |
| 5425 | Gallow's Savior | 11 | completed | 7774.6 | 7775.8 | 1.1 |
| 3918 | Too Many Girrok! | 11 | completed | 7776.9 | 7919.5 | 142.6 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 7920.9 | 8036.6 | 115.7 |
| 4830 | Dangerous Science | 12 | completed | 8037.5 | 8038.6 | 1.2 |
| 4978 | Coming in Hot! | 12 | completed | 8039.5 | 8041.9 | 2.4 |
| 4856 | The Best Offense | 12 | completed | 8042.9 | 8323.2 | 280.4 |
| 4842 | Power Surge | 12 | completed | 8324.1 | 8328.8 | 4.7 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 8329.6 | 8334.8 | 5.1 |
| 5465 | Shields Up | 12 | completed | 8335.6 | 8346.5 | 10.9 |
| 4989 | Clear a Path to Belle | 12 | completed | 8347.4 | 8552.0 | 204.7 |
| 5469 | Scientific Sampling | 12 | completed | 8571.9 | 8938.8 | 366.8 |
| 4826 | Power Struggle  | 12 | completed | 8939.6 | 8940.8 | 1.2 |
| 4984 | Death from Above | 12 | completed | 8941.7 | 8956.9 | 15.1 |
| 7635 | Augmentation Case Study | 12 | completed | 8958.1 | 8966.9 | 8.8 |
| 4987 | Spawned Out | 12 | accepted | 8967.8 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 9183.1 | 9560.5 | 377.4 |
| 4982 | Following Orders | 12 | accepted | 9580.8 |  |  |
| 6995 | Primal Extraction | 12 | accepted | 9658.9 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 9678.8 | 9780.3 | 101.4 |
| 6962 | A Caring Nurturer | 12 | completed | 9800.4 | 9845.4 | 45.1 |
| 6963 | Indigenous Mapping | 12 | completed | 9865.3 | 9927.4 | 62.1 |
| 8991 | Expedition: The Steady Traveler | 13 | completed | 9947.9 | 9988.6 | 40.7 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 10008.5 | 10032.1 | 23.7 |
| 7118 | Helping Hamhorn | 13 | completed | 10035.5 | 10250.2 | 214.6 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 10040.8 | 10043.8 | 3.1 |
| 7064 | Desperate Times | 13 | completed | 10045.3 | 10065.2 | 19.9 |
| 6897 | Decontamination | 13 | completed | 10066.1 | 10093.3 | 27.2 |
| 6898 | On Chernobog's Trail | 13 | completed | 10094.1 | 10098.2 | 4.1 |
| 6899 | Ring of Fire | 13 | completed | 10099.1 | 10117.4 | 18.3 |
| 6900 | Ravenous Dusk | 13 | completed | 10118.3 | 10120.1 | 1.8 |
| 6901 | The Reaper's Harvest | 13 | completed | 10121.0 | 10127.5 | 6.5 |
| 8750 | To the City of Thayd | 13 | completed | 10128.4 | 10131.4 | 3.0 |
| 6903 | Sparks | 13 | completed | 10132.9 | 10216.9 | 84.0 |
| 6904 | Tinder | 13 | completed | 10217.7 | 10248.8 | 31.1 |
| 6905 | Vital Recovery | 13 | completed | 10251.6 | 10263.7 | 12.0 |
| 6902 | Ravenous Reaping | 13 | completed | 10264.7 | 10526.7 | 261.9 |
| 9136 | Loftite Crystal Skull | 13 | completed | 10528.1 | 10531.2 | 3.0 |
| 8986 | A Dangerous Discovery | 13 | completed | 10532.6 | 10676.8 | 144.2 |
| 4814 | Keeping the Lights On | 14 | completed | 10678.2 | 10868.2 | 189.9 |
| 4876 | Migrant Mootation | 14 | achieved | 10869.0 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (149 s last) |  |
| objective_stuck | 1 | 6674 Catch and Release | the objective didn't advance in three tries | {:spell, 34448, []}; objective text: "Release Saved critters in a safe place"; progress 3/5 after 3 attempts (2 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 3/4 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 0/5 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3771 Disturbing Data | the objective didn't advance in three tries | activate [13096]; objective text: "Recover designs from $m(creature=13096)"; progress 0/4 after 3 attempts (2 s last) |  |
| objective_stuck | 1 | 3915 A Freebot Puzzle | the objective didn't advance in three tries | {:spell, 25306, []}; objective text: "Rebuild Helix"; progress 0/1 after 3 attempts (2 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6985 Going Out with a Blast | the objective didn't advance in three tries | {:spell, 36290, []}; objective text: "Detonate Bombs"; progress 0/1 after 3 attempts (2 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | activate [33126]; objective text: "Hack $m(creature=33126)"; progress 3/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | location [{51, {3211.072021, -898.179871, -2157.401855}}]; objective text: "Return to Shroud Gloom"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6990 Research and Development | the objective didn't advance in three tries | {:mixed, [], [32589]}; objective text: "Collect $m(vitem=227)"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5408 A Grim Inquisition | the objective didn't advance in three tries | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4771  |  | the quest's item 12452 is not in the bags |  |
| objective_stuck | 1 | 4771 Automated Demolition | the objective didn't advance in three tries | {:use_item, 12452, [17581]}; objective text: "Use $m(creature=17573) to destroy $m(creature=17581) "; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | activate [21655]; objective text: "Deactivate the third $(creature=21655)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7118 Helping Hamhorn | the objective didn't advance in three tries | {:zone, 1805}; objective text: "Head to District Falls"; progress 0/1 after 3 attempts (1 s last) |  |

## Counters

- action_set_dead_retry: 10
- action_set_in_combat: 275
- action_set_updates: 6
- activations: 439
- amps_taken: 8
- bags_full: 299
- cast_refused_0x33: 339
- cast_refused_0xB6: 468
- cast_refused_0xD: 20
- cast_refused_0xF: 20
- casts: 5631
- client_packets_received: 251074
- combat_log_entries: 8376
- creatures_avoided: 2
- csi_answered: 37
- deaths: 26
- equipped_upgrades: 3
- fight_notes: 25
- fight_seconds: 5434
- fight_secs_died: 83
- fight_secs_futile: 318
- fight_secs_killed: 5033
- fights_died: 6
- fights_futile: 19
- fights_killed: 336
- fights_unfinished: 25
- group_quests_skipped: 10
- heals_cast: 373
- holocrypt_wakes: 18
- junk_deleted: 13
- kills: 336
- loot_granted: 673
- loot_offered: 683
- objective_attempts: 408
- quest_abilities_granted: 78
- quest_abilities_removed: 13
- quest_ability_casts: 71
- quests_completed: 189
- repairs: 5
- rest_heals: 326
- retreats: 8
- server_warnings_by_tag: {'Ability': 285, 'Challenge': 7, 'Terrain': 1}
- shields_cast: 81
- spells_started: 12970
- teleports: 117
- time_combat_s: 5679
- time_dialog_s: 125
- time_housekeeping_s: 51
- time_loot_s: 316
- time_overhead_s: 369
- time_pump_s: 10863
- time_recover_s: 3311
- time_stuck_s: 714
- time_travel_s: 408
- time_using_s: 785
- training_room_entries: 1
- vacuums: 294
- xp_kill: 28972
- xp_kill_events: 388
- xp_other: 2130
- xp_quest: 69485
- xp_rest_bonus: 0
- zone_changes: 372
