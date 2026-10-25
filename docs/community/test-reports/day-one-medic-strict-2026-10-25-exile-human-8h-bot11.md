# Day one: medic (Exile), strict mode, 2026-10-25

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `faa6bcee` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 20367.6 s (budget 28800 s) |
| Quests | 178 completed of 191 attempted |
| Deaths | 27 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 9.5 |
| 4 | 690.5 |
| 5 | 1584.1 |
| 6 | 3091.2 |
| 7 | 4770.7 |
| 8 | 6389.0 |
| 9 | 9039.1 |
| 10 | 10738.1 |
| 11 | 12545.4 |
| 12 | 14220.1 |
| 13 | 16145.4 |
| 14 | 17850.1 |
| 15 | 20367.2 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 22.4 | 197.0 | 174.6 |
| 8961 | Wreckage Refuge | 3 | completed | 233.2 | 233.8 | 0.6 |
| 3667 | The Tower | 3 | completed | 245.7 | 253.1 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 253.7 | 354.2 | 100.5 |
| 10138 | Stormy Weather | 3 | completed | 371.1 | 371.7 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 406.0 | 406.5 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 427.0 | 427.5 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 428.1 | 690.5 | 262.5 |
| 3741 | Scattered Supplies | 4 | completed | 693.0 | 780.5 | 87.5 |
| 3886 | Fiery Distraction | 4 | achieved | 781.2 |  |  |
| 3797 | Securing the Area | 4 | completed | 969.1 | 1068.9 | 99.8 |
| 4526 | Spatial Anomaly | 4 | completed | 1073.9 | 1183.0 | 109.1 |
| 3712 | Final Farewell | 4 | completed | 1202.3 | 1202.8 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1203.5 | 1204.1 | 0.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1253.7 | 1254.3 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1255.5 | 1584.1 | 328.7 |
| 3963 | More Important Than Revenge | 5 | completed | 1603.8 | 2488.5 | 884.7 |
| 8962 | A Banner Day | 5 | completed | 1641.8 | 1642.3 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1661.9 | 1839.6 | 177.7 |
| 3780 | Deadstar Annihilation | 6 | completed | 2494.8 | 2649.9 | 155.1 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2653.8 | 3091.2 | 437.4 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3113.5 | 3147.1 | 33.6 |
| 4541 | Troublesome Tremors | 6 | completed | 3147.9 | 3204.3 | 56.4 |
| 3777 | By Leaps and Bounds | 6 | completed | 3204.9 | 3231.5 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3236.8 | 3275.1 | 38.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3282.8 | 3289.1 | 6.3 |
| 10073 | Support Training: Healing | 6 | accepted | 3292.5 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 3909.1 | 4011.9 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 4056.5 | 4089.7 | 33.2 |
| 8860 | The Protectors of Celestion | 6 | completed | 4107.7 | 5157.1 | 1049.5 |
| 6679 | Flower Brigade | 6 | completed | 4203.2 | 4382.7 | 179.4 |
| 6674 | Catch and Release | 6 | completed | 4429.6 | 4490.2 | 60.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 4504.8 | 4566.6 | 61.8 |
| 6671 | A Fiery Escape | 6 | completed | 4571.3 | 4665.1 | 93.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 4665.7 | 4810.9 | 145.2 |
| 6672 | Greenbough Guardian | 6 | completed | 4811.5 | 4967.4 | 155.9 |
| 6673 | Firefighting | 6 | completed | 4968.0 | 5144.9 | 176.9 |
| 6805 | Journey to Woodhaven | 6 | completed | 5158.4 | 5309.3 | 150.9 |
| 10072 | Support Training: Healing | 6 | completed | 5310.5 | 5331.1 | 20.6 |
| 6677 | Restoring the Balance | 6 | completed | 5336.1 | 5462.3 | 126.2 |
| 6678 | Dear to My Heart | 6 | completed | 5502.9 | 5511.3 | 8.4 |
| 4949 | Tree Hugger | 6 | completed | 5512.5 | 5517.8 | 5.3 |
| 8953 | The Algoroc Accord | 6 | completed | 5523.7 | 5532.8 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5540.6 | 5598.1 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5613.9 | 5641.4 | 27.5 |
| 5317 | An Eye for the Color | 6 | completed | 5656.2 | 5670.9 | 14.7 |
| 4948 | Release the Hounds  | 6 | completed | 5713.0 | 5759.7 | 46.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 5760.9 | 5762.1 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 5779.7 | 5837.9 | 58.2 |
| 4525 | Repairing the Core | 7 | completed | 5838.5 | 5892.0 | 53.4 |
| 4528 | Bots Can't Swim | 7 | completed | 5892.6 | 5974.2 | 81.6 |
| 4527 | Irradiated Creatures | 7 | completed | 5974.8 | 6048.1 | 73.3 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6051.7 | 6168.1 | 116.4 |
| 4536 | Yeti Extermination | 7 | completed | 6168.9 | 6267.1 | 98.2 |
| 4946 | Dragged Off.... | 7 | completed | 6275.9 | 6358.3 | 82.4 |
| 3792 | Trapped | 7 | completed | 6359.6 | 6384.4 | 24.8 |
| 4951 | Weapons of War | 7 | completed | 6409.3 | 6713.5 | 304.2 |
| 6619 | The Watcher's Way | 7 | completed | 6714.7 | 6803.8 | 89.0 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6804.4 | 6897.3 | 93.0 |
| 6620 | Predators and Prey | 7 | achieved | 6897.9 |  |  |
| 6623 | Stitched Together | 7 | completed | 7168.3 | 7235.9 | 67.6 |
| 6625 | Flush the Ambush | 7 | completed | 7243.3 | 7410.5 | 167.2 |
| 6624 | Composing a Toxoid | 7 | completed | 7411.2 | 7516.5 | 105.3 |
| 6621 | Tools of the Trade | 7 | achieved | 7539.8 |  |  |
| 9025 | An Explorer's Delicacy | 7 | completed | 7688.2 | 7691.0 | 2.8 |
| 6628 | A Heralded Horn | 7 | completed | 7719.0 | 7859.5 | 140.5 |
| 6629 | Watcher's Warning | 7 | completed | 7860.1 | 7987.0 | 126.9 |
| 6667 | Moodoo Voodoo | 8 | accepted | 7988.4 |  |  |
| 6666 | Bad Vibes | 8 | completed | 8377.8 | 8505.8 | 128.0 |
| 6668 | Science Lesson | 8 | completed | 8508.8 | 8519.2 | 10.5 |
| 6660 | Information Extraction | 8 | completed | 8526.2 | 8540.0 | 13.9 |
| 6661 | Moodie Necropsy | 8 | completed | 8540.7 | 8621.6 | 80.9 |
| 6662 | Grave Robbery | 8 | completed | 8622.2 | 8741.0 | 118.9 |
| 6663 | Relic Calling | 8 | completed | 8741.8 | 8855.2 | 113.4 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 8877.4 | 8918.9 | 41.5 |
| 6665 | Vegging Out | 8 | completed | 8930.3 | 9039.0 | 108.7 |
| 4971 | Marooned | 8 | completed | 9040.5 | 9053.5 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 9172.1 | 9279.1 | 107.0 |
| 4952 | DRED Reckoning | 8 | completed | 9298.7 | 9386.0 | 87.3 |
| 3785 | Unwelcome Guests | 8 | completed | 9386.6 | 9460.4 | 73.8 |
| 3765 | He's the Brains | 8 | completed | 9461.0 | 9641.1 | 180.1 |
| 3766 | They're Back! | 8 | completed | 9641.9 | 9705.4 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 9706.0 | 9774.9 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 9795.7 | 9873.3 | 77.6 |
| 4538 | Expensive Diet | 8 | completed | 9921.2 | 10017.1 | 95.9 |
| 3770 | Finish Him! | 8 | accepted | 10056.6 |  |  |
| 3771 | Disturbing Data | 8 | completed | 10144.9 | 10257.7 | 112.7 |
| 4714 | Miner Savior | 9 | completed | 10287.1 | 10429.4 | 142.3 |
| 5024 | Rotten Roan | 9 | completed | 10445.8 | 10504.4 | 58.6 |
| 3912 | Roan Killers | 9 | accepted | 10505.0 |  |  |
| 4764 | A Noble Deed | 9 | completed | 10658.8 | 10664.8 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 10665.5 | 10671.7 | 6.2 |
| 5234 | Alerting the Judge | 9 | completed | 10672.3 | 10676.6 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 10677.2 | 10708.6 | 31.3 |
| 4789 | The Next Steps | 9 | completed | 10709.5 | 10738.1 | 28.6 |
| 4786 | An Explosive Disruption | 9 | completed | 10738.9 | 10777.8 | 38.9 |
| 4705 | Vigilante Justice | 9 | completed | 10778.4 | 10805.8 | 27.4 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 10808.9 | 10809.5 | 0.6 |
| 4713 | Medical Mishap | 9 | completed | 10810.1 | 10929.6 | 119.5 |
| 5021 | Fire and Forget | 9 | completed | 10947.9 | 10985.7 | 37.8 |
| 4109 | Stop the Drilling | 9 | completed | 10992.1 | 11040.4 | 48.2 |
| 7022 | Herbal Remedy | 9 | completed | 11041.8 | 11189.9 | 148.1 |
| 7357 | Trials of a Matria | 9 | completed | 11203.8 | 11215.8 | 12.0 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 11216.4 | 11311.7 | 95.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 11312.4 | 11360.5 | 48.2 |
| 7025 | Sylvan Test of Heart | 9 | achieved | 11361.1 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 11646.6 | 11691.4 | 44.8 |
| 6999 | Hijunga Defenses | 9 | completed | 11692.0 | 11892.2 | 200.2 |
| 7000 | Rowsdower at Stake | 9 | completed | 11892.8 | 12010.1 | 117.3 |
| 7002 | Breaking Free | 9 | completed | 12023.1 | 12128.4 | 105.3 |
| 7003 | Swapping Troubles | 9 | completed | 12184.4 | 12259.7 | 75.3 |
| 7004 | Biting Back | 9 | completed | 12261.2 | 12418.8 | 157.6 |
| 7005 | Risky Riches | 9 | completed | 12443.9 | 12545.4 | 101.5 |
| 7006 | On to Sylvan Glade | 9 | completed | 12546.8 | 12554.7 | 7.9 |
| 6968 | Gather the Crew | 10 | completed | 12567.9 | 12621.7 | 53.7 |
| 6969 | Making Contact | 10 | accepted | 12622.3 |  |  |
| 8813 | In Memory | 10 | completed | 12670.6 | 12683.1 | 12.5 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 12724.8 | 12725.4 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 12744.1 | 12778.3 | 34.2 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 12780.9 | 12845.7 | 64.7 |
| 4785 | Emergency Extraction | 10 | completed | 12846.3 | 12983.1 | 136.8 |
| 4023 | Gallow's Departed | 9 | completed | 12986.1 | 13001.6 | 15.6 |
| 4723 | Thieving Skeech | 10 | completed | 13012.4 | 13104.0 | 91.6 |
| 3927 | The War On Slush | 10 | completed | 13153.8 | 13250.6 | 96.9 |
| 3925 | Slushed Away | 10 | completed | 13251.3 | 13416.9 | 165.6 |
| 8857 | Crushing the Crowes | 10 | completed | 13417.7 | 13418.2 | 0.6 |
| 4711 | Prohibition | 10 | completed | 13430.0 | 13477.1 | 47.1 |
| 4718 | Rummage for Clues | 10 | completed | 13508.7 | 13553.2 | 44.5 |
| 4294 | A Call to Arm | 11 | completed | 13616.6 | 13701.5 | 84.9 |
| 3939 | Alpha Strike | 11 | completed | 13702.1 | 13816.4 | 114.2 |
| 3930 | The Final Showdown | 11 | completed | 13822.6 | 13946.6 | 124.1 |
| 5425 | Gallow's Savior | 11 | completed | 13947.3 | 13982.8 | 35.6 |
| 4727 | Seeking Forster | 11 | completed | 13992.5 | 14031.5 | 39.0 |
| 5407 | Tracking the Trapper | 11 | completed | 14032.2 | 14129.4 | 97.2 |
| 3918 | Too Many Girrok! | 11 | completed | 14134.5 | 14220.1 | 85.6 |
| 4771 | Automated Demolition | 11 | completed | 14248.9 | 14340.7 | 91.8 |
| 5408 | A Grim Inquisition | 11 | completed | 14390.5 | 14593.7 | 203.3 |
| 4737 | Freedom at Any Cost | 11 | completed | 14594.6 | 14628.4 | 33.9 |
| 4741 | Breakout | 11 | accepted | 14648.1 |  |  |
| 4743 | Fiery Vengeance | 11 | completed | 14813.4 | 14882.6 | 69.2 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 14902.3 | 15000.5 | 98.2 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 15036.5 | 15112.1 | 75.5 |
| 7617 | Rockridge Rascals | 11 | completed | 15113.4 | 15183.1 | 69.7 |
| 7618 | Small But Effective | 11 | completed | 15183.8 | 15188.6 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 15189.2 | 15248.0 | 58.7 |
| 8842 | Invading Arachnids | 11 | completed | 15249.2 | 15357.9 | 108.7 |
| 8853 | Silk Prison | 11 | completed | 15358.6 | 15449.5 | 90.9 |
| 8816 | Unwinding Webs | 11 | completed | 15473.8 | 15550.4 | 76.6 |
| 8825 | Popping Spiders | 11 | completed | 15551.7 | 15564.1 | 12.4 |
| 6995 | Primal Extraction | 12 | accepted | 15590.7 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 15593.2 | 15713.0 | 119.8 |
| 6962 | A Caring Nurturer | 12 | completed | 15722.4 | 15759.8 | 37.4 |
| 6963 | Indigenous Mapping | 12 | completed | 15760.4 | 15784.3 | 23.8 |
| 4830 | Dangerous Science | 12 | completed | 15785.6 | 15818.1 | 32.5 |
| 4978 | Coming in Hot! | 12 | completed | 15818.8 | 15865.1 | 46.3 |
| 4856 | The Best Offense | 12 | completed | 15865.8 | 16049.5 | 183.7 |
| 4842 | Power Surge | 12 | completed | 16050.8 | 16145.4 | 94.6 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 16146.3 | 16182.8 | 36.5 |
| 5465 | Shields Up | 12 | completed | 16188.3 | 16273.7 | 85.4 |
| 4989 | Clear a Path to Belle | 12 | completed | 16283.1 | 16357.8 | 74.7 |
| 5469 | Scientific Sampling | 12 | completed | 16358.5 | 16525.4 | 167.0 |
| 7635 | Augmentation Case Study | 12 | completed | 16526.1 | 16617.1 | 91.0 |
| 4826 | Power Struggle  | 12 | completed | 16617.8 | 16650.0 | 32.2 |
| 4984 | Death from Above | 12 | completed | 16672.3 | 16723.0 | 50.6 |
| 4987 | Spawned Out | 12 | accepted | 16749.7 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 17071.7 | 17290.5 | 218.8 |
| 4982 | Following Orders | 12 | completed | 17342.9 | 17404.2 | 61.3 |
| 8986 | A Dangerous Discovery | 13 | completed | 17404.9 | 17689.1 | 284.2 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 17698.6 | 17703.1 | 4.5 |
| 7118 | Helping Hamhorn | 13 | completed | 17729.3 | 17765.0 | 35.7 |
| 7064 | Desperate Times | 13 | completed | 17798.4 | 17850.1 | 51.7 |
| 6897 | Decontamination | 13 | completed | 17851.0 | 17891.5 | 40.5 |
| 6898 | On Chernobog's Trail | 13 | completed | 17913.4 | 18008.8 | 95.3 |
| 6899 | Ring of Fire | 13 | completed | 18009.4 | 18164.0 | 154.5 |
| 6900 | Ravenous Dusk | 13 | completed | 18164.7 | 18169.3 | 4.6 |
| 6901 | The Reaper's Harvest | 13 | completed | 18170.0 | 18191.2 | 21.2 |
| 8750 | To the City of Thayd | 13 | completed | 18212.9 | 18246.4 | 33.5 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 18271.6 | 18282.7 | 11.0 |
| 6905 | Vital Recovery | 13 | completed | 18284.0 | 18449.4 | 165.4 |
| 6902 | Ravenous Reaping | 13 | completed | 18456.6 | 18621.5 | 165.0 |
| 6903 | Sparks | 13 | completed | 18653.3 | 18759.9 | 106.6 |
| 6904 | Tinder | 13 | completed | 18760.6 | 18900.2 | 139.5 |
| 9136 | Loftite Crystal Skull | 13 | completed | 18905.6 | 18917.6 | 12.0 |
| 9160 | Housing of the Future | 14 | completed | 18947.4 | 18979.1 | 31.7 |
| 4944 | Unlikely Heroes | 14 | accepted | 19009.3 |  |  |
| 5182 | Dominion Crash Data | 14 | completed | 19485.3 | 19565.7 | 80.5 |
| 4876 | Migrant Mootation | 14 | completed | 19575.6 | 19738.8 | 163.1 |
| 4760 | The Medical Station | 14 | completed | 19749.8 | 19764.5 | 14.7 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 19795.2 | 19795.8 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 19841.6 | 20016.6 | 175.0 |
| 5187 | Ammunition Reloaded! | 14 | completed | 20041.6 | 20367.2 | 325.6 |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3886 Fiery Distraction | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (185 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| turn_in_refused | 1 | 6620 Predators and Prey | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6621 Tools of the Trade | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 2/5 after 3 attempts (104 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| no_live_target | 3 | 3770  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13147] near their spawns in world 930 |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | kill [13147]; objective text: "Kill $(creature=13147)"; progress 0/1 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 3912 Roan Killers | the objective didn't advance in three tries | kill [20992]; objective text: "Kill $m(creature=20992)"; progress 0/4 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 7025 Sylvan Test of Heart | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| objective_stuck | 1 | 4741 Breakout | the objective didn't advance in three tries | activate [17371]; objective text: "Disable the first $(creature=17371)"; progress 0/1 after 3 attempts (0 s last) |  |
| no_live_target | 3 | 4987  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [20996] near their spawns in world 51 |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 0/1000 after 3 attempts (54 s last) |  |
| objective_stuck | 1 | 4944 Unlikely Heroes | the objective didn't advance in three tries | {:use_item, 12573, [19197, 19199, 19201]}; objective text: "Use the Roll Call Sheet to muster recruits"; progress 0/3 after 3 attempts (133 s last) |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_updates: 11
- activations: 386
- amps_taken: 12
- bags_equipped: 1
- bags_full: 56
- cast_refused_0x33: 374
- cast_refused_0x4: 14
- cast_refused_0xA6: 1
- cast_refused_0xA7: 188
- cast_refused_0xD: 480
- cast_refused_0xF: 22
- casts: 2706
- client_packets_received: 297990
- combat_log_entries: 10582
- csi_answered: 35
- deaths: 27
- equipped_upgrades: 28
- events_finished: 1
- events_joined: 1
- fight_notes: 6
- fight_seconds: 1829
- fight_secs_died: 11
- fight_secs_futile: 79
- fight_secs_killed: 1679
- fight_secs_timeout: 60
- fights_died: 1
- fights_futile: 4
- fights_killed: 315
- fights_timeout: 1
- fights_unfinished: 6
- group_quests_skipped: 10
- heals_cast: 24
- holdouts_ended: 5
- holocrypt_wakes: 10
- item_uses: 49
- items_discarded: 216
- items_sold: 74
- junk_deleted: 164
- kills: 315
- loot_granted: 743
- loot_offered: 746
- metres_straight: 128354.94064425086
- metres_walked: 128381.53166161897
- move_corrections: 1
- objective_attempts: 347
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 22
- quest_abilities_granted: 23
- quest_abilities_removed: 15
- quest_ability_casts: 85
- quests_completed: 178
- repairs: 3
- rest_heals: 27
- retreats: 3
- server_warnings_by_tag: {'Challenge': 10, 'Inventory': 7, 'MoveCheck': 12, 'Quest': 8, 'Terrain': 1, 'ZoneChange': 30, 'ZoneMap': 2}
- spells_started: 15554
- teleports: 81
- time_combat_s: 2507
- time_dialog_s: 412
- time_housekeeping_s: 62
- time_loot_s: 269
- time_overhead_s: 1070
- time_pump_s: 20104
- time_recover_s: 1007
- time_side_s: 82
- time_stuck_s: 1419
- time_travel_s: 13264
- time_using_s: 1695
- training_room_entries: 2
- turn_in_room_made: 0
- vacuums: 323
- xp_kill: 28769
- xp_kill_events: 381
- xp_other: 3986
- xp_quest: 67519
- xp_rest_bonus: 0
- zone_changes: 375
