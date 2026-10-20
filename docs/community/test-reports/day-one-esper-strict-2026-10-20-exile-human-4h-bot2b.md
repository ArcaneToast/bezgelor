# Day one: esper (Exile), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `9aae214e` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 10323.7 s (budget 14400 s) |
| Quests | 185 completed of 198 attempted |
| Deaths | 20 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.0 |
| 4 | 804.7 |
| 5 | 1212.9 |
| 6 | 1524.7 |
| 7 | 2445.8 |
| 8 | 2847.1 |
| 9 | 3846.1 |
| 10 | 4647.4 |
| 11 | 5156.5 |
| 12 | 5821.5 |
| 13 | 7432.4 |
| 14 | 8938.2 |
| 15 | 10323.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 6.9 | 218.1 | 211.3 |
| 3667 | The Tower | 3 | completed | 218.7 | 220.6 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 221.2 | 341.2 | 120.0 |
| 8961 | Wreckage Refuge | 3 | completed | 342.0 | 342.5 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 343.4 | 343.9 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 344.8 | 345.4 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 346.2 | 346.8 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 347.3 | 804.7 | 457.4 |
| 3741 | Scattered Supplies | 4 | completed | 824.4 | 852.2 | 27.8 |
| 3886 | Fiery Distraction | 4 | completed | 852.8 | 859.0 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 859.6 | 1004.5 | 144.9 |
| 4526 | Spatial Anomaly | 4 | completed | 1005.2 | 1007.2 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 1008.0 | 1013.0 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1013.9 | 1014.4 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1015.4 | 1016.0 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1016.7 | 1314.0 | 297.3 |
| 3963 | More Important Than Revenge | 5 | completed | 1314.6 | 1317.3 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 1318.1 | 1322.5 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 1323.4 | 1323.9 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1325.0 | 1325.9 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 1326.5 | 1435.4 | 108.9 |
| 9153 | A Widow's Closure | 4 | completed | 1455.7 | 1475.2 | 19.6 |
| 4949 | Tree Hugger | 6 | completed | 1476.4 | 1517.8 | 41.4 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1518.4 | 1519.1 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1519.6 | 1524.7 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1525.3 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2071.0 | 2076.1 | 5.1 |
| 6680 | Nature's Nightlight | 6 | completed | 2078.7 | 2083.2 | 4.5 |
| 9087 | Touring Woodhaven | 6 | completed | 2084.2 | 2089.9 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 2090.8 | 2459.4 | 368.6 |
| 6679 | Flower Brigade | 6 | completed | 2094.3 | 2305.4 | 211.1 |
| 6674 | Catch and Release | 6 | completed | 2306.5 | 2326.5 | 20.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2327.1 | 2333.9 | 6.7 |
| 6671 | A Fiery Escape | 6 | completed | 2334.5 | 2346.4 | 11.9 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2347.0 | 2445.8 | 98.8 |
| 6672 | Greenbough Guardian | 6 | completed | 2446.5 | 2451.9 | 5.4 |
| 6673 | Firefighting | 6 | completed | 2452.5 | 2458.2 | 5.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 2460.6 | 2468.1 | 7.5 |
| 10072 | Support Training: Healing | 6 | accepted | 2469.3 |  |  |
| 6677 | Restoring the Balance | 6 | completed | 2536.1 | 2564.8 | 28.7 |
| 6678 | Dear to My Heart | 6 | completed | 2565.8 | 2567.6 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 2568.8 | 2573.5 | 4.7 |
| 4544 | Sweep and Clear | 6 | completed | 2574.1 | 2582.0 | 7.9 |
| 8953 | The Algoroc Accord | 6 | completed | 2582.7 | 2583.3 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2583.9 | 2617.7 | 33.8 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2618.3 | 2631.5 | 13.2 |
| 5317 | An Eye for the Color | 6 | completed | 2632.4 | 2633.2 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2633.9 | 2638.7 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 2639.9 | 2641.1 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 2641.7 | 2642.8 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 2643.4 | 2648.5 | 5.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2649.1 | 2671.6 | 22.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2672.2 | 2749.2 | 76.9 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2750.0 | 2757.0 | 7.1 |
| 4536 | Yeti Extermination | 7 | completed | 2757.6 | 2840.3 | 82.6 |
| 4946 | Dragged Off.... | 7 | completed | 2840.9 | 2847.1 | 6.1 |
| 3792 | Trapped | 7 | completed | 2848.3 | 2920.8 | 72.6 |
| 4951 | Weapons of War | 7 | completed | 2922.0 | 4151.6 | 1229.6 |
| 6619 | The Watcher's Way | 7 | completed | 2923.3 | 2926.8 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2927.4 | 2940.0 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 2940.6 | 3083.4 | 142.8 |
| 6621 | Tools of the Trade | 7 | completed | 3084.0 | 3091.0 | 6.9 |
| 6625 | Flush the Ambush | 7 | accepted | 3091.9 |  |  |
| 6623 | Stitched Together | 7 | completed | 3138.5 | 3149.8 | 11.3 |
| 6624 | Composing a Toxoid | 7 | completed | 3150.4 | 3552.2 | 401.8 |
| 6628 | A Heralded Horn | 7 | completed | 3553.9 | 3581.4 | 27.5 |
| 6629 | Watcher's Warning | 7 | completed | 3582.0 | 3690.1 | 108.1 |
| 9025 | An Explorer's Delicacy | 7 | completed | 3691.0 | 3691.6 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 3692.8 | 3742.4 | 49.6 |
| 6797 | Tampered Signals | 8 | completed | 3743.0 | 3766.5 | 23.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 3786.1 | 3811.8 | 25.6 |
| 6659 | A Visit to the Doctor | 8 | completed | 3812.6 | 3813.8 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 3814.4 | 3825.5 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 3826.1 | 3836.1 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 3836.7 | 3846.1 | 9.4 |
| 6663 | Relic Calling | 8 | completed | 3846.9 | 3870.9 | 24.1 |
| 6668 | Science Lesson | 8 | completed | 3871.5 | 3877.2 | 5.6 |
| 6666 | Bad Vibes | 8 | completed | 3877.8 | 3900.9 | 23.2 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 3901.8 | 3904.6 | 2.8 |
| 6667 | Moodoo Voodoo | 8 | accepted | 3905.2 |  |  |
| 6665 | Vegging Out | 8 | completed | 4009.5 | 4040.9 | 31.4 |
| 4971 | Marooned | 8 | completed | 4042.1 | 4043.9 | 1.8 |
| 5284 | Mining Opportunity | 8 | completed | 4044.7 | 4045.3 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 4046.4 | 4052.9 | 6.5 |
| 4952 | DRED Reckoning | 8 | completed | 4053.5 | 4077.3 | 23.8 |
| 3785 | Unwelcome Guests | 8 | completed | 4077.9 | 4151.1 | 73.2 |
| 3765 | He's the Brains | 8 | completed | 4152.2 | 4230.7 | 78.5 |
| 3766 | They're Back! | 8 | accepted | 4231.3 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 4232.3 |  |  |
| 4538 | Expensive Diet | 8 | completed | 4233.1 | 4347.2 | 114.1 |
| 3782 | Dead Silence | 8 | completed | 4348.2 | 4350.1 | 1.9 |
| 3771 | Disturbing Data | 8 | completed | 4351.2 | 4357.4 | 6.3 |
| 4714 | Miner Savior | 9 | completed | 4358.4 | 4461.8 | 103.4 |
| 5024 | Rotten Roan | 9 | completed | 4462.5 | 4467.5 | 5.0 |
| 3912 | Roan Killers | 9 | completed | 4468.1 | 4647.4 | 179.3 |
| 4764 | A Noble Deed | 9 | completed | 4648.2 | 4650.0 | 1.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 4650.6 | 4651.2 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 4651.8 | 4652.6 | 0.8 |
| 4784 | The Justice Assembly | 9 | completed | 4653.2 | 4656.9 | 3.7 |
| 4789 | The Next Steps | 9 | completed | 4657.5 | 4658.5 | 0.9 |
| 4786 | An Explosive Disruption | 9 | completed | 4659.1 | 4664.2 | 5.1 |
| 4705 | Vigilante Justice | 9 | completed | 4664.8 | 4689.2 | 24.4 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 4690.0 | 4690.6 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 4691.2 | 4810.5 | 119.3 |
| 5021 | Fire and Forget | 9 | completed | 4811.1 | 4815.7 | 4.5 |
| 4109 | Stop the Drilling | 9 | completed | 4816.9 | 4859.9 | 43.0 |
| 7022 | Herbal Remedy | 9 | completed | 4888.4 | 4945.6 | 57.1 |
| 7357 | Trials of a Matria | 9 | completed | 4946.2 | 4947.5 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 4948.1 | 4961.3 | 13.2 |
| 7024 | Sylvan Test of Courage | 9 | completed | 4961.9 | 4988.7 | 26.7 |
| 7025 | Sylvan Test of Heart | 9 | completed | 4989.3 | 5055.2 | 65.9 |
| 8759 | Crowning Ceremony | 9 | completed | 5055.8 | 5057.5 | 1.7 |
| 6998 | Gargantuan Tale | 9 | completed | 5058.7 | 5061.9 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 5062.5 | 5149.8 | 87.3 |
| 7000 | Rowsdower at Stake | 9 | completed | 5150.4 | 5156.5 | 6.0 |
| 7002 | Breaking Free | 9 | completed | 5157.3 | 5167.5 | 10.2 |
| 7055 | Wayfarer's Passage | 9 | completed | 5168.5 | 5170.7 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 5171.8 | 5180.7 | 8.8 |
| 7004 | Biting Back | 9 | completed | 5181.3 | 5264.4 | 83.0 |
| 7005 | Risky Riches | 9 | completed | 5265.3 | 5277.0 | 11.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 5278.2 | 5280.3 | 2.1 |
| 7590 | Meet the Explorers Union | 10 | completed | 5280.9 | 5281.6 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 5282.2 | 5295.3 | 13.1 |
| 6969 | Making Contact | 10 | completed | 5296.0 | 5306.1 | 10.2 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 5306.7 | 5416.8 | 110.0 |
| 6970 | Follow the Data | 10 | completed | 5417.4 | 5430.0 | 12.6 |
| 6971 | A Taste of Augmentation | 10 | completed | 5430.6 | 5439.1 | 8.5 |
| 6972 | Caretaker Showdown | 10 | completed | 5439.8 | 5447.5 | 7.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 5448.3 | 5448.8 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 5450.1 | 5632.3 | 182.2 |
| 8813 | In Memory | 10 | completed | 5633.5 | 5639.1 | 5.6 |
| 5034 | The Lurking Terror | 10 | completed | 5640.4 | 5676.0 | 35.6 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 5676.6 | 5679.7 | 3.0 |
| 4785 | Emergency Extraction | 10 | completed | 5680.3 | 5811.1 | 130.8 |
| 4023 | Gallow's Departed | 9 | completed | 5811.7 | 5813.2 | 1.5 |
| 4723 | Thieving Skeech | 10 | completed | 5813.9 | 5821.5 | 7.6 |
| 3915 | A Freebot Puzzle | 10 | completed | 5822.6 | 5850.4 | 27.8 |
| 4711 | Prohibition | 10 | completed | 5870.5 | 5914.8 | 44.3 |
| 3927 | The War On Slush | 10 | completed | 5934.8 | 5957.0 | 22.2 |
| 3925 | Slushed Away | 10 | completed | 5957.8 | 6423.0 | 465.2 |
| 8857 | Crushing the Crowes | 10 | completed | 6423.8 | 6424.6 | 0.7 |
| 4718 | Rummage for Clues | 10 | completed | 6425.6 | 6454.5 | 28.9 |
| 6973 | Careful Pickings | 10 | completed | 6474.9 | 6520.5 | 45.6 |
| 8825 | Popping Spiders | 11 | completed | 6521.6 | 6528.4 | 6.8 |
| 8816 | Unwinding Webs | 11 | completed | 6529.2 | 6573.0 | 43.8 |
| 8842 | Invading Arachnids | 11 | completed | 6592.9 | 6753.4 | 160.5 |
| 8853 | Silk Prison | 11 | completed | 6754.2 | 6762.7 | 8.5 |
| 7051 | Covert Communications | 11 | completed | 6763.6 | 6764.4 | 0.8 |
| 6981 | Ghost Intel | 11 | completed | 6765.2 | 6771.0 | 5.8 |
| 6982 | Reprogramming Interrogation | 11 | completed | 6771.8 | 6774.1 | 2.3 |
| 6983 | Sum Zero Aggressor | 11 | completed | 6775.7 | 6967.6 | 191.9 |
| 6984 | Divert Attention | 11 | completed | 6968.4 | 6975.2 | 6.9 |
| 6985 | Going Out with a Blast | 11 | completed | 6976.0 | 6983.4 | 7.4 |
| 6986 | Shoot for the Stars | 11 | completed | 6984.2 | 6987.3 | 3.1 |
| 6987 | Invasive Intelligence | 11 | accepted | 6988.1 |  |  |
| 6990 | Research and Development | 11 | completed | 7071.3 | 7255.1 | 183.8 |
| 6989 | Listen Like Shadows | 11 | completed | 7256.2 | 7264.2 | 8.0 |
| 7617 | Rockridge Rascals | 11 | completed | 7265.6 | 7303.1 | 37.5 |
| 7618 | Small But Effective | 11 | completed | 7304.0 | 7307.5 | 3.5 |
| 7627 | Cat Burglary | 11 | completed | 7308.3 | 7315.7 | 7.4 |
| 5408 | A Grim Inquisition | 11 | completed | 7317.0 | 7473.0 | 156.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 7473.8 | 7498.8 | 25.0 |
| 4741 | Breakout | 11 | completed | 7499.6 | 7531.0 | 31.4 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 7550.9 | 7715.7 | 164.8 |
| 4743 | Fiery Vengeance | 11 | accepted | 7716.6 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 7718.4 | 7824.2 | 105.9 |
| 4294 | A Call to Arm | 11 | completed | 7825.0 | 7828.4 | 3.3 |
| 3939 | Alpha Strike | 11 | completed | 7829.2 | 7860.5 | 31.3 |
| 3930 | The Final Showdown | 11 | accepted | 7861.4 |  |  |
| 4771 | Automated Demolition | 11 | accepted | 7975.8 |  |  |
| 3918 | Too Many Girrok! | 11 | completed | 8043.6 | 8189.9 | 146.3 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 8191.1 | 8196.3 | 5.2 |
| 4978 | Coming in Hot! | 12 | completed | 8197.2 | 8199.6 | 2.4 |
| 4856 | The Best Offense | 12 | completed | 8200.4 | 8464.5 | 264.0 |
| 4842 | Power Surge | 12 | completed | 8465.3 | 8470.0 | 4.7 |
| 5465 | Shields Up | 12 | completed | 8470.8 | 8481.7 | 10.9 |
| 4989 | Clear a Path to Belle | 12 | completed | 8482.5 | 8639.4 | 156.9 |
| 5469 | Scientific Sampling | 12 | completed | 8640.3 | 8939.2 | 298.9 |
| 4826 | Power Struggle  | 12 | completed | 8940.0 | 8941.2 | 1.2 |
| 4984 | Death from Above | 12 | completed | 8942.1 | 8957.1 | 15.0 |
| 7635 | Augmentation Case Study | 12 | completed | 8958.3 | 8967.0 | 8.7 |
| 4987 | Spawned Out | 12 | completed | 8967.9 | 9312.7 | 344.8 |
| 5318 | Grafted Gronyx | 12 | completed | 9313.5 | 9658.7 | 345.2 |
| 4825 | Closing the Circuit | 12 | completed | 9659.9 | 9666.6 | 6.7 |
| 4982 | Following Orders | 12 | accepted | 9668.1 |  |  |
| 6961 | A Meeting of Minds | 12 | completed | 9670.1 | 9672.1 | 2.0 |
| 6995 | Primal Extraction | 12 | accepted | 9673.0 |  |  |
| 6953 | Trespasser | 12 | completed | 9673.8 | 9675.9 | 2.1 |
| 6957 | Further Analysis | 12 | completed | 9676.7 | 9923.2 | 246.5 |
| 6955 | Seeking the Source | 12 | completed | 9924.4 | 9929.6 | 5.3 |
| 6956 | The Lifeblood Pool | 12 | completed | 9930.5 | 9932.9 | 2.4 |
| 6964 | Spilling Lifeblood | 12 | completed | 9933.8 | 10026.3 | 92.5 |
| 6959 | Horizon | 12 | completed | 10027.6 | 10034.8 | 7.2 |
| 6960 | Revealing the Source | 12 | completed | 10035.6 | 10038.2 | 2.6 |
| 6952 | Primal Blades | 12 | completed | 10039.1 | 10258.8 | 219.7 |
| 6978 | Auger Enhancements | 12 | completed | 10259.6 | 10268.4 | 8.8 |
| 6909 | Botched Negotiations | 12 | completed | 10269.2 | 10277.5 | 8.3 |
| 6979 | Godwood Ascension | 12 | accepted | 10278.4 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (167 s last) |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 3/4 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 0/5 after 3 attempts (0 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | activate [33126]; objective text: "Hack $m(creature=33126)"; progress 3/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6987 Invasive Intelligence | the objective didn't advance in three tries | location [{51, {3211.072021, -898.179871, -2157.401855}}]; objective text: "Return to Shroud Gloom"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3930 The Final Showdown | the objective didn't advance in three tries | kill [13981]; objective text: "Kill $(creature=13981)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4771  |  | the quest's item 12452 is not in the bags |  |
| objective_stuck | 1 | 4771 Automated Demolition | the objective didn't advance in three tries | {:use_item, 12452, [17581]}; objective text: "Use $m(creature=17573) to destroy $m(creature=17581) "; progress 0/3 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 8
- action_set_in_combat: 239
- action_set_updates: 6
- activations: 411
- amps_taken: 8
- bags_full: 323
- cast_refused_0x33: 375
- cast_refused_0xB6: 495
- cast_refused_0xD: 18
- cast_refused_0xF: 11
- casts: 5981
- client_packets_received: 244553
- combat_log_entries: 8490
- creatures_avoided: 3
- csi_answered: 37
- deaths: 20
- equipped_upgrades: 4
- fight_notes: 40
- fight_seconds: 5769
- fight_secs_died: 55
- fight_secs_futile: 383
- fight_secs_killed: 5091
- fight_secs_timeout: 240
- fights_died: 7
- fights_futile: 31
- fights_killed: 351
- fights_timeout: 4
- fights_unfinished: 42
- group_quests_skipped: 10
- heals_cast: 405
- holocrypt_wakes: 13
- junk_deleted: 19
- kills: 351
- loot_granted: 700
- loot_offered: 702
- objective_attempts: 381
- quest_abilities_granted: 29
- quest_abilities_removed: 14
- quest_ability_casts: 37
- quests_completed: 185
- repairs: 4
- rest_heals: 353
- retreats: 8
- server_warnings_by_tag: {'Ability': 247, 'Challenge': 16, 'Terrain': 1}
- shields_cast: 90
- spells_started: 13332
- teleports: 94
- time_combat_s: 6009
- time_dialog_s: 120
- time_housekeeping_s: 46
- time_loot_s: 326
- time_overhead_s: 227
- time_pump_s: 10161
- time_recover_s: 2533
- time_stuck_s: 782
- time_travel_s: 390
- time_using_s: 673
- training_room_entries: 1
- vacuums: 308
- xp_kill: 28365
- xp_kill_events: 396
- xp_other: 2581
- xp_quest: 68895
- xp_rest_bonus: 0
- zone_changes: 355
