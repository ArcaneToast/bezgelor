# Day one: esper (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `827d6e66` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 9704.8 s (budget 14400 s) |
| Quests | 184 completed of 197 attempted |
| Deaths | 17 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.6 |
| 4 | 687.0 |
| 5 | 1099.6 |
| 6 | 1546.1 |
| 7 | 2049.4 |
| 8 | 2602.3 |
| 9 | 3329.6 |
| 10 | 4355.4 |
| 11 | 4824.5 |
| 12 | 5581.6 |
| 13 | 7028.1 |
| 14 | 8403.3 |
| 15 | 9704.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.6 | 227.8 | 219.2 |
| 8961 | Wreckage Refuge | 3 | completed | 228.8 | 229.3 | 0.6 |
| 3667 | The Tower | 3 | completed | 230.1 | 232.1 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 232.6 | 318.4 | 85.8 |
| 10138 | Stormy Weather | 3 | completed | 319.2 | 319.8 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 320.7 | 321.3 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 322.1 | 322.7 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 323.2 | 687.0 | 363.7 |
| 3741 | Scattered Supplies | 4 | completed | 687.7 | 708.3 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 709.0 | 723.3 | 14.4 |
| 3797 | Securing the Area | 4 | completed | 723.9 | 871.3 | 147.4 |
| 4526 | Spatial Anomaly | 4 | completed | 872.2 | 874.2 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 875.0 | 884.5 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 885.6 | 886.1 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 887.1 | 887.7 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 888.4 | 1167.2 | 278.8 |
| 3963 | More Important Than Revenge | 5 | completed | 1167.7 | 1463.9 | 296.2 |
| 8962 | A Banner Day | 5 | completed | 1170.4 | 1170.9 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1171.6 | 1180.5 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 1181.5 | 1182.5 | 1.0 |
| 9153 | A Widow's Closure | 4 | completed | 1466.4 | 1467.0 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1468.2 | 1485.4 | 17.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1486.0 | 1486.6 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1487.2 | 1498.2 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 1498.8 | 1524.4 | 25.6 |
| 4544 | Sweep and Clear | 6 | completed | 1525.0 | 1544.9 | 19.9 |
| 8953 | The Algoroc Accord | 6 | completed | 1545.5 | 1546.1 | 0.6 |
| 3780 | Deadstar Annihilation | 6 | achieved | 1546.7 |  |  |
| 4948 | Release the Hounds  | 6 | completed | 1685.6 | 1696.3 | 10.7 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1698.0 | 1703.4 | 5.4 |
| 10073 | Support Training: Healing | 6 | accepted | 1704.1 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 1714.2 | 1718.6 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1719.6 | 1725.3 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1726.1 | 2602.3 | 876.2 |
| 6679 | Flower Brigade | 6 | completed | 1729.7 | 1911.5 | 181.8 |
| 6674 | Catch and Release | 6 | completed | 1912.6 | 1935.2 | 22.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1936.8 | 1953.5 | 16.7 |
| 6671 | A Fiery Escape | 6 | completed | 1954.1 | 1966.1 | 12.0 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1967.5 | 2049.4 | 81.9 |
| 6672 | Greenbough Guardian | 6 | accepted | 2050.2 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 2063.1 | 2065.9 | 2.8 |
| 6677 | Restoring the Balance | 6 | completed | 2066.9 | 2089.5 | 22.6 |
| 10072 | Support Training: Healing | 6 | completed | 2090.1 | 2176.1 | 86.0 |
| 9452 | Venture into Algoroc! | 6 | completed | 2177.3 | 2178.5 | 1.2 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2179.1 | 2183.9 | 4.8 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2184.5 | 2234.4 | 49.8 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2235.8 | 2249.0 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 2249.9 | 2250.7 | 0.8 |
| 4519 | Protostar SOS | 7 | completed | 2251.3 | 2252.4 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 2253.0 | 2264.2 | 11.2 |
| 4528 | Bots Can't Swim | 7 | completed | 2264.9 | 2287.5 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2288.1 | 2349.2 | 61.1 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2350.0 | 2365.0 | 15.0 |
| 4536 | Yeti Extermination | 7 | completed | 2365.8 | 2443.6 | 77.8 |
| 4946 | Dragged Off.... | 7 | completed | 2444.3 | 2458.5 | 14.2 |
| 3792 | Trapped | 7 | completed | 2459.7 | 2513.4 | 53.7 |
| 4951 | Weapons of War | 7 | completed | 2515.4 | 2583.8 | 68.4 |
| 6619 | The Watcher's Way | 7 | completed | 2585.0 | 2588.6 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2589.2 | 2601.7 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2603.0 | 2752.9 | 149.9 |
| 6621 | Tools of the Trade | 7 | completed | 2754.6 | 2769.6 | 14.9 |
| 6625 | Flush the Ambush | 7 | completed | 2770.5 | 2866.6 | 96.1 |
| 6624 | Composing a Toxoid | 7 | completed | 2867.2 | 3014.7 | 147.5 |
| 6623 | Stitched Together | 7 | completed | 3016.1 | 3027.4 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 3030.6 | 3067.4 | 36.8 |
| 6629 | Watcher's Warning | 7 | completed | 3068.0 | 3166.7 | 98.6 |
| 9025 | An Explorer's Delicacy | 7 | completed | 3167.7 | 3168.3 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 3169.6 | 3198.4 | 28.8 |
| 6797 | Tampered Signals | 8 | completed | 3199.8 | 3212.3 | 12.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 3212.9 | 3240.5 | 27.6 |
| 6659 | A Visit to the Doctor | 8 | completed | 3242.2 | 3243.4 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 3244.0 | 3255.1 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 3255.7 | 3265.7 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 3266.3 | 3275.7 | 9.3 |
| 6663 | Relic Calling | 8 | completed | 3276.4 | 3329.3 | 52.8 |
| 6668 | Science Lesson | 8 | completed | 3330.3 | 3336.0 | 5.7 |
| 6666 | Bad Vibes | 8 | completed | 3336.6 | 3359.7 | 23.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 3360.6 | 3363.4 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 3364.0 |  |  |
| 6665 | Vegging Out | 8 | accepted | 3586.0 |  |  |
| 4971 | Marooned | 8 | completed | 3701.1 | 3705.9 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 3722.9 | 3737.5 | 14.6 |
| 4952 | DRED Reckoning | 8 | completed | 3738.1 | 3769.4 | 31.3 |
| 3785 | Unwelcome Guests | 8 | completed | 3770.0 | 3840.1 | 70.1 |
| 3765 | He's the Brains | 8 | completed | 3840.7 | 3892.6 | 51.9 |
| 3769 | Up, Up, and Away | 8 | completed | 3893.7 | 3928.5 | 34.8 |
| 4538 | Expensive Diet | 8 | completed | 3929.5 | 4044.5 | 115.0 |
| 3771 | Disturbing Data | 8 | completed | 4045.7 | 4059.9 | 14.2 |
| 4714 | Miner Savior | 9 | completed | 4061.0 | 4156.3 | 95.3 |
| 5024 | Rotten Roan | 9 | completed | 4157.1 | 4168.0 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 4168.6 | 4349.8 | 181.1 |
| 4764 | A Noble Deed | 9 | completed | 4350.4 | 4354.2 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 4354.8 | 4355.4 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 4356.2 | 4356.9 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 4357.5 | 4361.4 | 3.8 |
| 4789 | The Next Steps | 9 | completed | 4362.1 | 4363.0 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 4363.6 | 4375.6 | 12.0 |
| 4705 | Vigilante Justice | 9 | completed | 4376.2 | 4407.4 | 31.2 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 4408.2 | 4408.8 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 4409.4 | 4503.7 | 94.3 |
| 5021 | Fire and Forget | 9 | completed | 4505.2 | 4515.8 | 10.5 |
| 4109 | Stop the Drilling | 9 | completed | 4518.3 | 4532.1 | 13.8 |
| 7022 | Herbal Remedy | 9 | completed | 4533.5 | 4641.1 | 107.6 |
| 7357 | Trials of a Matria | 9 | completed | 4642.6 | 4643.9 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 4644.5 | 4657.7 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 4658.4 | 4679.7 | 21.3 |
| 7025 | Sylvan Test of Heart | 9 | completed | 4680.3 | 4698.8 | 18.5 |
| 8759 | Crowning Ceremony | 9 | completed | 4700.3 | 4701.8 | 1.5 |
| 6998 | Gargantuan Tale | 9 | completed | 4703.0 | 4706.2 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 4706.8 | 4806.0 | 99.2 |
| 7000 | Rowsdower at Stake | 9 | completed | 4806.6 | 4812.6 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 4814.1 | 4824.5 | 10.4 |
| 7055 | Wayfarer's Passage | 9 | completed | 4825.6 | 4828.2 | 2.6 |
| 7003 | Swapping Troubles | 9 | completed | 4829.5 | 4849.8 | 20.3 |
| 7004 | Biting Back | 9 | completed | 4851.2 | 4917.5 | 66.3 |
| 7005 | Risky Riches | 9 | completed | 4919.3 | 4947.0 | 27.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 4948.2 | 4950.3 | 2.0 |
| 7590 | Meet the Explorers Union | 10 | completed | 4950.9 | 4951.5 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 4952.2 | 4971.2 | 19.0 |
| 6969 | Making Contact | 10 | completed | 4971.8 | 4985.8 | 14.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4986.5 | 5087.9 | 101.4 |
| 6970 | Follow the Data | 10 | completed | 5088.5 | 5106.0 | 17.4 |
| 6971 | A Taste of Augmentation | 10 | completed | 5106.6 | 5131.2 | 24.6 |
| 6972 | Caretaker Showdown | 10 | completed | 5131.8 | 5185.8 | 53.9 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 5187.4 | 5188.0 | 0.6 |
| 6975 | GOOPed! | 10 | accepted | 5190.1 |  |  |
| 6973 | Careful Pickings | 10 | completed | 5307.4 | 5319.6 | 12.1 |
| 8813 | In Memory | 10 | completed | 5320.6 | 5332.3 | 11.6 |
| 5034 | The Lurking Terror | 10 | completed | 5333.5 | 5373.4 | 39.9 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 5374.1 | 5377.1 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 5377.7 | 5514.3 | 136.6 |
| 4023 | Gallow's Departed | 9 | completed | 5515.0 | 5516.5 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 5517.2 | 5530.7 | 13.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 5532.5 | 5548.2 | 15.7 |
| 4711 | Prohibition | 10 | completed | 5548.8 | 5581.6 | 32.8 |
| 3927 | The War On Slush | 10 | achieved | 5601.4 |  |  |
| 3925 | Slushed Away | 10 | completed | 5694.5 | 5891.7 | 197.2 |
| 8857 | Crushing the Crowes | 10 | completed | 5892.7 | 5893.4 | 0.7 |
| 4718 | Rummage for Clues | 10 | completed | 5894.5 | 5912.0 | 17.5 |
| 4294 | A Call to Arm | 11 | completed | 5913.2 | 5918.4 | 5.2 |
| 3939 | Alpha Strike | 11 | accepted | 5919.2 |  |  |
| 5408 | A Grim Inquisition | 11 | completed | 6069.5 | 6207.1 | 137.6 |
| 4737 | Freedom at Any Cost | 11 | completed | 6208.1 | 6238.9 | 30.9 |
| 4741 | Breakout | 11 | accepted | 6258.7 |  |  |
| 4743 | Fiery Vengeance | 11 | completed | 6354.5 | 6365.7 | 11.2 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 6366.6 | 6460.1 | 93.5 |
| 4771 | Automated Demolition | 11 | completed | 6461.3 | 6482.0 | 20.8 |
| 3918 | Too Many Girrok! | 11 | completed | 6483.1 | 6607.9 | 124.8 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 6609.3 | 6708.1 | 98.7 |
| 7617 | Rockridge Rascals | 11 | accepted | 6709.5 |  |  |
| 8842 | Invading Arachnids | 11 | completed | 6723.1 | 6840.7 | 117.7 |
| 8853 | Silk Prison | 11 | completed | 6841.6 | 6850.0 | 8.4 |
| 8816 | Unwinding Webs | 11 | completed | 6851.1 | 6857.9 | 6.8 |
| 7051 | Covert Communications | 11 | completed | 6858.8 | 6859.5 | 0.7 |
| 6981 | Ghost Intel | 11 | completed | 6860.4 | 6866.1 | 5.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 6866.9 | 6869.2 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 6871.0 | 7030.3 | 159.3 |
| 6984 | Divert Attention | 11 | completed | 7031.1 | 7082.0 | 50.9 |
| 6985 | Going Out with a Blast | 11 | completed | 7101.8 | 7150.4 | 48.6 |
| 6986 | Shoot for the Stars | 11 | completed | 7151.2 | 7154.4 | 3.1 |
| 6987 | Invasive Intelligence | 11 | completed | 7155.4 | 7250.7 | 95.4 |
| 6990 | Research and Development | 11 | completed | 7270.8 | 7583.9 | 313.1 |
| 6989 | Listen Like Shadows | 11 | completed | 7585.1 | 7608.1 | 23.0 |
| 8825 | Popping Spiders | 11 | completed | 7609.4 | 7616.1 | 6.8 |
| 6961 | A Meeting of Minds | 12 | completed | 7617.0 | 7619.0 | 2.0 |
| 6995 | Primal Extraction | 12 | accepted | 7619.9 |  |  |
| 6953 | Trespasser | 12 | completed | 7620.7 | 7622.8 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 7623.7 | 7823.1 | 199.4 |
| 6955 | Seeking the Source | 12 | completed | 7824.2 | 7835.4 | 11.2 |
| 6956 | The Lifeblood Pool | 12 | completed | 7836.3 | 7838.7 | 2.5 |
| 6964 | Spilling Lifeblood | 12 | completed | 7839.6 | 7935.4 | 95.8 |
| 6959 | Horizon | 12 | completed | 7936.7 | 7945.8 | 9.1 |
| 6960 | Revealing the Source | 12 | completed | 7946.8 | 7949.4 | 2.6 |
| 6952 | Primal Blades | 12 | completed | 7950.2 | 8200.4 | 250.2 |
| 6978 | Auger Enhancements | 12 | completed | 8202.2 | 8219.1 | 16.9 |
| 6909 | Botched Negotiations | 12 | completed | 8220.1 | 8236.4 | 16.3 |
| 6979 | Godwood Ascension | 12 | completed | 8237.3 | 8315.0 | 77.7 |
| 6966 | Sapwork | 12 | completed | 8315.8 | 8403.3 | 87.4 |
| 6954 | Alchemy Hunt | 12 | completed | 8404.1 | 8667.5 | 263.4 |
| 7028 | Surf's Way Up | 12 | completed | 8668.4 | 8674.7 | 6.3 |
| 7027 | Data Mining | 12 | accepted | 8675.5 |  |  |
| 6962 | A Caring Nurturer | 12 | completed | 8684.2 | 8706.2 | 22.1 |
| 6963 | Indigenous Mapping | 12 | completed | 8707.1 | 8712.0 | 5.0 |
| 9073 | Protective Weaves | 12 | completed | 8713.3 | 8719.4 | 6.1 |
| 4982 | Following Orders | 12 | completed | 8720.9 | 8734.6 | 13.8 |
| 4978 | Coming in Hot! | 12 | completed | 8735.5 | 8737.9 | 2.4 |
| 4856 | The Best Offense | 12 | completed | 8738.7 | 8915.9 | 177.2 |
| 4842 | Power Surge | 12 | completed | 8916.8 | 8921.6 | 4.8 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 8922.5 | 8927.6 | 5.2 |
| 5465 | Shields Up | 12 | completed | 8929.5 | 8956.4 | 26.9 |
| 4989 | Clear a Path to Belle | 12 | completed | 8958.1 | 9072.7 | 114.6 |
| 5469 | Scientific Sampling | 12 | completed | 9073.6 | 9259.4 | 185.8 |
| 4826 | Power Struggle  | 12 | completed | 9260.3 | 9261.4 | 1.2 |
| 4984 | Death from Above | 12 | completed | 9262.4 | 9277.6 | 15.2 |
| 7635 | Augmentation Case Study | 12 | completed | 9278.9 | 9296.7 | 17.8 |
| 4987 | Spawned Out | 12 | completed | 9297.5 | 9539.0 | 241.5 |
| 5318 | Grafted Gronyx | 12 | accepted | 9540.0 |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| turn_in_refused | 1 | 3780 Deadstar Annihilation | the server didn't complete the quest | no ServerQuestStateChange Completed | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_heal | 4 |  |  | no healing ability in the action set [19102, 19019, 19022, 28756, 19136] |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6672 Greenbough Guardian | the objective didn't advance in three tries | activate [30840]; objective text: "Call a $(creature=51696) to destroy Firestorm Flingatrons"; progress 0/3 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6665 Vegging Out | the objective didn't advance in three tries | kill [30925]; objective text: "Defeat the $(creature=30925)"; progress 0/1 after 3 attempts (0 s last) |  |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| spell_not_known | 3 | 6975  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 69964 (base 47040): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 0/10 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 3927 The War On Slush | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3939 Alpha Strike | the objective didn't advance in three tries | kill [17278]; objective text: "Kill $(creature=17278)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3939 Alpha Strike | the objective didn't advance in three tries | kill [17721]; objective text: "Kill $(creature=17721)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4741 Breakout | the objective didn't advance in three tries | activate [17383]; objective text: "Disable the second $(creature=17383)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7617 Rockridge Rascals | the objective didn't advance in three tries | {:mixed, [], [37336]}; objective text: "Recover $(vitem=425) from $(creature=37336)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7027 Data Mining | the objective didn't advance in three tries | location [{51, {2416.097168, -919.731384, -2481.664795}}]; objective text: "Hit Colors at the right time"; progress 16/30 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 4
- action_set_in_combat: 245
- action_set_updates: 6
- activations: 402
- amps_taken: 8
- bags_equipped: 1
- bags_full: 95
- cast_refused_0x33: 316
- cast_refused_0xB6: 449
- cast_refused_0xD: 6
- cast_refused_0xF: 6
- casts: 4950
- client_packets_received: 235392
- combat_log_entries: 7227
- creatures_avoided: 2
- csi_answered: 38
- deaths: 17
- equipped_upgrades: 24
- events_not_started: 1
- fight_notes: 12
- fight_seconds: 4721
- fight_secs_died: 31
- fight_secs_futile: 100
- fight_secs_killed: 4590
- fights_died: 4
- fights_futile: 8
- fights_killed: 360
- fights_unfinished: 12
- group_quests_skipped: 10
- heals_cast: 83
- holdouts_ended: 3
- holocrypt_wakes: 11
- item_uses: 17
- items_discarded: 277
- items_sold: 65
- junk_deleted: 210
- kills: 360
- loot_granted: 796
- loot_offered: 803
- objective_attempts: 377
- path_missions_tried: 3
- quest_abilities_granted: 30
- quest_abilities_removed: 12
- quest_ability_casts: 26
- quests_completed: 184
- repairs: 1
- rest_heals: 270
- retreats: 8
- server_warnings_by_tag: {'Ability': 249, 'Challenge': 21, 'Inventory': 2, 'Quest': 1, 'Terrain': 1}
- shields_cast: 53
- spells_started: 11253
- teleports: 104
- time_combat_s: 4978
- time_dialog_s: 165
- time_housekeeping_s: 106
- time_loot_s: 300
- time_overhead_s: 223
- time_pump_s: 9558
- time_recover_s: 2005
- time_side_s: 42
- time_stuck_s: 141
- time_travel_s: 388
- time_using_s: 1497
- training_room_entries: 2
- turn_in_room_made: 0
- vacuums: 359
- xp_kill: 30512
- xp_kill_events: 399
- xp_other: 1546
- xp_quest: 68754
- xp_rest_bonus: 0
- zone_changes: 394
