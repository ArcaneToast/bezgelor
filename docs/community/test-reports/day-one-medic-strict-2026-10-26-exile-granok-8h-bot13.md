# Day one: medic (Exile, granok), strict mode, 2026-10-26

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `fff1e4c8` |
| Race | granok |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 19991.2 s (budget 28800 s) |
| Quests | 171 completed of 180 attempted |
| Deaths | 12 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_FACTION=exile DAY_ONE_RACE=granok DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.8 |
| 4 | 673.7 |
| 5 | 1699.9 |
| 6 | 2591.4 |
| 7 | 4337.1 |
| 8 | 6040.3 |
| 9 | 7627.3 |
| 10 | 9462.9 |
| 11 | 11528.6 |
| 12 | 13229.3 |
| 13 | 15650.3 |
| 14 | 17218.6 |
| 15 | 19990.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 18.7 | 202.5 | 183.8 |
| 8961 | Wreckage Refuge | 3 | completed | 238.7 | 239.3 | 0.6 |
| 3667 | The Tower | 3 | completed | 251.2 | 258.6 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 259.2 | 361.3 | 102.1 |
| 10138 | Stormy Weather | 3 | completed | 378.2 | 378.8 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 413.2 | 413.7 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 434.1 | 434.7 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 435.3 | 673.7 | 238.4 |
| 3741 | Scattered Supplies | 4 | completed | 676.2 | 769.9 | 93.8 |
| 3886 | Fiery Distraction | 4 | achieved | 770.7 |  |  |
| 3797 | Securing the Area | 4 | completed | 976.2 | 1079.8 | 103.6 |
| 4526 | Spatial Anomaly | 4 | completed | 1084.8 | 1194.0 | 109.2 |
| 3712 | Final Farewell | 4 | completed | 1213.3 | 1213.9 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1214.6 | 1215.1 | 0.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1264.8 | 1265.3 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1266.5 | 1725.4 | 458.9 |
| 3963 | More Important Than Revenge | 5 | completed | 1725.9 | 2298.0 | 572.0 |
| 8962 | A Banner Day | 5 | completed | 1763.8 | 1764.3 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1783.8 | 1859.6 | 75.8 |
| 3780 | Deadstar Annihilation | 6 | completed | 2303.5 | 2455.5 | 152.0 |
| 4520 | Tremor Ridge Kidnappings | 6 | accepted | 2459.3 |  |  |
| 4948 | Release the Hounds  | 6 | completed | 2700.4 | 2773.0 | 72.6 |
| 4544 | Sweep and Clear | 6 | completed | 2783.6 | 2821.8 | 38.2 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2829.4 | 2835.7 | 6.2 |
| 10073 | Support Training: Healing | 6 | accepted | 2839.0 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 3410.4 | 3513.2 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 3557.9 | 3590.7 | 32.8 |
| 8860 | The Protectors of Celestion | 6 | completed | 3608.6 | 4695.7 | 1087.0 |
| 6679 | Flower Brigade | 6 | completed | 3704.2 | 3886.8 | 182.6 |
| 6674 | Catch and Release | 6 | completed | 3933.8 | 4012.3 | 78.4 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 4026.2 | 4093.5 | 67.3 |
| 6671 | A Fiery Escape | 6 | completed | 4098.2 | 4192.4 | 94.1 |
| 6670 | Reclaiming Greenbough | 6 | completed | 4203.7 | 4369.9 | 166.2 |
| 6672 | Greenbough Guardian | 6 | completed | 4370.5 | 4517.4 | 146.9 |
| 6673 | Firefighting | 6 | completed | 4518.0 | 4683.8 | 165.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 4696.9 | 4847.8 | 150.9 |
| 10072 | Support Training: Healing | 6 | completed | 4849.0 | 4872.3 | 23.3 |
| 6677 | Restoring the Balance | 6 | completed | 4877.4 | 5015.5 | 138.2 |
| 6678 | Dear to My Heart | 6 | completed | 5056.2 | 5070.1 | 14.0 |
| 4949 | Tree Hugger | 6 | completed | 5071.3 | 5078.5 | 7.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 5084.4 | 5098.6 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 5099.3 | 5157.1 | 57.8 |
| 3777 | By Leaps and Bounds | 6 | completed | 5157.7 | 5184.4 | 26.7 |
| 8953 | The Algoroc Accord | 6 | completed | 5198.8 | 5208.2 | 9.4 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5216.0 | 5273.7 | 57.7 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5289.4 | 5317.0 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 5331.9 | 5346.5 | 14.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 5503.1 | 5623.7 | 120.6 |
| 4519 | Protostar SOS | 7 | completed | 5641.3 | 5699.6 | 58.3 |
| 4525 | Repairing the Core | 7 | completed | 5700.2 | 5753.7 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 5754.5 | 5836.2 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 5836.8 | 5910.6 | 73.8 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 5914.2 | 6040.1 | 125.9 |
| 4536 | Yeti Extermination | 7 | completed | 6040.9 | 6134.4 | 93.5 |
| 4946 | Dragged Off.... | 7 | completed | 6143.3 | 6225.8 | 82.5 |
| 3792 | Trapped | 7 | completed | 6227.0 | 6252.1 | 25.1 |
| 4951 | Weapons of War | 7 | completed | 6257.9 | 6339.9 | 82.0 |
| 6619 | The Watcher's Way | 7 | completed | 6341.3 | 6430.4 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6431.0 | 6520.4 | 89.4 |
| 6620 | Predators and Prey | 7 | completed | 6521.0 | 6888.6 | 367.6 |
| 6621 | Tools of the Trade | 7 | completed | 6893.3 | 6955.0 | 61.6 |
| 6625 | Flush the Ambush | 7 | completed | 6977.3 | 7142.9 | 165.6 |
| 6624 | Composing a Toxoid | 7 | completed | 7143.5 | 7265.1 | 121.7 |
| 6623 | Stitched Together | 7 | completed | 7268.2 | 7305.6 | 37.4 |
| 6628 | A Heralded Horn | 7 | completed | 7367.1 | 7508.0 | 140.9 |
| 6629 | Watcher's Warning | 7 | completed | 7508.6 | 7627.2 | 118.5 |
| 9025 | An Explorer's Delicacy | 7 | completed | 7655.8 | 7656.4 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 7657.6 | 7701.9 | 44.3 |
| 6797 | Tampered Signals | 8 | completed | 7706.1 | 7737.6 | 31.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 7738.2 | 7779.7 | 41.5 |
| 6659 | A Visit to the Doctor | 8 | completed | 7806.0 | 7807.2 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 7807.8 | 7822.1 | 14.3 |
| 6661 | Moodie Necropsy | 8 | completed | 7822.7 | 7904.6 | 81.9 |
| 6662 | Grave Robbery | 8 | completed | 7905.3 | 8042.4 | 137.2 |
| 6663 | Relic Calling | 8 | completed | 8043.2 | 8152.3 | 109.1 |
| 6668 | Science Lesson | 8 | completed | 8159.1 | 8169.8 | 10.7 |
| 6666 | Bad Vibes | 8 | completed | 8172.5 | 8301.4 | 128.8 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 8315.6 | 8359.7 | 44.2 |
| 6667 | Moodoo Voodoo | 8 | completed | 8361.2 | 8624.4 | 263.3 |
| 4971 | Marooned | 8 | completed | 8675.5 | 8688.5 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 8807.4 | 8916.1 | 108.7 |
| 4952 | DRED Reckoning | 8 | completed | 8916.8 | 8993.2 | 76.4 |
| 3785 | Unwelcome Guests | 8 | completed | 8993.8 | 9062.9 | 69.1 |
| 3765 | He's the Brains | 8 | completed | 9063.6 | 9249.3 | 185.7 |
| 3766 | They're Back! | 8 | completed | 9250.1 | 9313.6 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 9314.3 | 9383.3 | 69.0 |
| 3769 | Up, Up, and Away | 8 | completed | 9404.0 | 9462.9 | 58.9 |
| 4538 | Expensive Diet | 8 | completed | 9492.0 | 9583.0 | 91.0 |
| 3770 | Finish Him! | 8 | completed | 9622.6 | 9704.4 | 81.9 |
| 3771 | Disturbing Data | 8 | completed | 9711.3 | 9821.5 | 110.2 |
| 4714 | Miner Savior | 9 | completed | 9851.0 | 9963.2 | 112.2 |
| 5024 | Rotten Roan | 9 | completed | 9979.6 | 10038.3 | 58.7 |
| 3912 | Roan Killers | 9 | completed | 10039.0 | 10312.5 | 273.6 |
| 4764 | A Noble Deed | 9 | completed | 10319.7 | 10325.9 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 10326.5 | 10332.7 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 10333.4 | 10337.7 | 4.3 |
| 4784 | The Justice Assembly | 9 | accepted | 10338.3 |  |  |
| 4109 | Stop the Drilling | 9 | completed | 10374.1 | 10438.1 | 64.0 |
| 7022 | Herbal Remedy | 9 | completed | 10664.7 | 10812.9 | 148.2 |
| 7357 | Trials of a Matria | 9 | completed | 10826.9 | 10839.0 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 10839.6 | 10935.1 | 95.4 |
| 7024 | Sylvan Test of Courage | 9 | completed | 10935.7 | 10984.2 | 48.5 |
| 7025 | Sylvan Test of Heart | 9 | completed | 10984.9 | 11274.2 | 289.3 |
| 8759 | Crowning Ceremony | 9 | completed | 11288.3 | 11302.9 | 14.6 |
| 6998 | Gargantuan Tale | 9 | completed | 11304.2 | 11349.2 | 45.0 |
| 6999 | Hijunga Defenses | 9 | completed | 11349.8 | 11528.6 | 178.8 |
| 7000 | Rowsdower at Stake | 9 | completed | 11529.4 | 11646.8 | 117.4 |
| 7002 | Breaking Free | 9 | completed | 11659.8 | 11780.6 | 120.9 |
| 7055 | Wayfarer's Passage | 9 | completed | 11824.3 | 11866.6 | 42.3 |
| 7003 | Swapping Troubles | 9 | completed | 11922.8 | 11998.3 | 75.5 |
| 7004 | Biting Back | 9 | completed | 11999.9 | 12120.3 | 120.4 |
| 7005 | Risky Riches | 9 | completed | 12145.6 | 12253.1 | 107.5 |
| 7006 | On to Sylvan Glade | 9 | completed | 12254.3 | 12262.2 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 12262.8 | 12276.3 | 13.4 |
| 6968 | Gather the Crew | 10 | completed | 12276.9 | 12331.2 | 54.2 |
| 6969 | Making Contact | 10 | accepted | 12331.9 |  |  |
| 8813 | In Memory | 10 | completed | 12380.5 | 12393.3 | 12.8 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 12435.0 | 12435.6 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 12454.5 | 12497.6 | 43.1 |
| 4723 | Thieving Skeech | 10 | completed | 12508.5 | 12620.2 | 111.6 |
| 3927 | The War On Slush | 10 | completed | 12669.9 | 12786.9 | 117.0 |
| 3925 | Slushed Away | 10 | completed | 12787.6 | 12959.2 | 171.6 |
| 8857 | Crushing the Crowes | 10 | completed | 12960.1 | 12960.8 | 0.6 |
| 4711 | Prohibition | 10 | completed | 12972.7 | 13052.3 | 79.6 |
| 4718 | Rummage for Clues | 10 | completed | 13065.0 | 13133.8 | 68.7 |
| 5408 | A Grim Inquisition | 11 | accepted | 13135.1 |  |  |
| 4743 | Fiery Vengeance | 11 | completed | 13541.4 | 13845.7 | 304.3 |
| 4737 | Freedom at Any Cost | 11 | completed | 13846.3 | 13907.5 | 61.2 |
| 4741 | Breakout | 11 | completed | 13908.2 | 14010.3 | 102.2 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 14030.0 | 14129.9 | 99.9 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 14165.9 | 14246.6 | 80.7 |
| 7617 | Rockridge Rascals | 11 | completed | 14247.9 | 14317.8 | 69.9 |
| 7618 | Small But Effective | 11 | completed | 14318.4 | 14323.2 | 4.7 |
| 7627 | Cat Burglary | 11 | completed | 14323.8 | 14382.6 | 58.8 |
| 8842 | Invading Arachnids | 11 | completed | 14383.9 | 14485.6 | 101.7 |
| 8853 | Silk Prison | 11 | completed | 14486.2 | 14577.3 | 91.1 |
| 8816 | Unwinding Webs | 11 | completed | 14601.6 | 14687.5 | 85.9 |
| 8825 | Popping Spiders | 11 | completed | 14688.9 | 14705.2 | 16.3 |
| 6995 | Primal Extraction | 12 | accepted | 14731.8 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 14734.3 | 14854.4 | 120.1 |
| 6962 | A Caring Nurturer | 12 | completed | 14863.7 | 14901.3 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 14901.9 | 14925.8 | 23.9 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 15129.9 | 15177.2 | 47.2 |
| 4978 | Coming in Hot! | 12 | completed | 15183.8 | 15230.4 | 46.5 |
| 4856 | The Best Offense | 12 | completed | 15231.1 | 15554.4 | 323.2 |
| 4842 | Power Surge | 12 | completed | 15555.7 | 15650.3 | 94.6 |
| 5465 | Shields Up | 12 | completed | 15651.1 | 15755.1 | 104.0 |
| 4989 | Clear a Path to Belle | 12 | completed | 15764.3 | 15835.1 | 70.8 |
| 5469 | Scientific Sampling | 12 | completed | 15835.8 | 15976.9 | 141.1 |
| 4826 | Power Struggle  | 12 | completed | 15977.5 | 16009.8 | 32.3 |
| 4984 | Death from Above | 12 | completed | 16032.2 | 16082.9 | 50.7 |
| 7635 | Augmentation Case Study | 12 | completed | 16109.6 | 16230.3 | 120.7 |
| 4987 | Spawned Out | 12 | accepted | 16231.8 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 16627.8 | 16839.2 | 211.3 |
| 4982 | Following Orders | 12 | completed | 16891.7 | 16953.2 | 61.5 |
| 8986 | A Dangerous Discovery | 13 | completed | 16953.9 | 17143.0 | 189.2 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 17152.5 | 17156.9 | 4.4 |
| 7118 | Helping Hamhorn | 13 | completed | 17182.9 | 17218.6 | 35.7 |
| 7064 | Desperate Times | 13 | completed | 17252.1 | 17303.9 | 51.8 |
| 6897 | Decontamination | 13 | completed | 17304.6 | 17345.2 | 40.6 |
| 6898 | On Chernobog's Trail | 13 | completed | 17367.1 | 17462.5 | 95.4 |
| 6899 | Ring of Fire | 13 | completed | 17463.1 | 17617.7 | 154.6 |
| 6900 | Ravenous Dusk | 13 | completed | 17618.4 | 17623.0 | 4.6 |
| 6901 | The Reaper's Harvest | 13 | completed | 17623.7 | 17644.9 | 21.3 |
| 8750 | To the City of Thayd | 13 | completed | 17666.7 | 17801.6 | 134.9 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 17826.8 | 17837.9 | 11.1 |
| 6905 | Vital Recovery | 13 | completed | 17839.3 | 18034.9 | 195.7 |
| 6902 | Ravenous Reaping | 13 | completed | 18042.2 | 18248.7 | 206.6 |
| 6903 | Sparks | 13 | completed | 18259.2 | 18366.2 | 107.0 |
| 6904 | Tinder | 13 | completed | 18367.0 | 18508.0 | 141.0 |
| 9136 | Loftite Crystal Skull | 13 | completed | 18510.1 | 18522.2 | 12.1 |
| 9160 | Housing of the Future | 14 | completed | 18552.0 | 18583.8 | 31.9 |
| 4944 | Unlikely Heroes | 14 | accepted | 18614.1 |  |  |
| 5182 | Dominion Crash Data | 14 | completed | 19016.8 | 19293.1 | 276.3 |
| 4876 | Migrant Mootation | 14 | completed | 19303.1 | 19467.4 | 164.3 |
| 4760 | The Medical Station | 14 | completed | 19478.4 | 19493.2 | 14.8 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 19523.8 | 19524.4 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 19550.1 | 19671.4 | 121.3 |
| 5187 | Ammunition Reloaded! | 14 | completed | 19696.5 | 19841.1 | 144.6 |
| 5101 | A Sticky Situation | 14 | completed | 19865.0 | 19990.0 | 125.0 |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 6665 | Vegging Out | 8 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3886 Fiery Distraction | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 4520 Tremor Ridge Kidnappings | the objective didn't advance in three tries | activate [20263]; objective text: "Rescue $(creature=20264)"; progress 0/1 after 3 attempts (0 s last) | [#96](https://github.com/jrimmer/bezgelor/issues/96) |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (188 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| accept_refused | 1 | 6665 Vegging Out | the server didn't accept the quest | no ServerQuestStateChange Accepted from Ashrynn Strongstem (30524) |  |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 4784 The Justice Assembly | the objective didn't advance in three tries | activate [17559, 17560, 17558]; objective text: "Defend $(creature=21348)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| objective_stuck | 1 | 5408 A Grim Inquisition | the objective didn't advance in three tries | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |  |
| no_live_target | 3 | 4987  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [20996] near their spawns in world 51 |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 0/1000 after 3 attempts (56 s last) |  |
| objective_stuck | 1 | 4944 Unlikely Heroes | the objective didn't advance in three tries | {:use_item, 12573, [19197, 19199, 19201]}; objective text: "Use the Roll Call Sheet to muster recruits"; progress 0/3 after 3 attempts (127 s last) |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_dead_retry: 5
- action_set_in_combat: 5
- action_set_updates: 11
- activations: 369
- amps_taken: 12
- attackers_cleared: 146
- bags_equipped: 1
- bags_full: 135
- cast_refused_0x33: 504
- cast_refused_0x4: 12
- cast_refused_0xA6: 1
- cast_refused_0xA7: 278
- cast_refused_0xB6: 12
- cast_refused_0xD: 592
- cast_refused_0xF: 12
- casts: 3571
- client_packets_received: 316878
- combat_log_entries: 12689
- csi_answered: 38
- deaths: 12
- equipped_upgrades: 25
- events_finished: 1
- events_joined: 1
- fight_notes: 21
- fight_seconds: 2545
- fight_secs_died: 14
- fight_secs_futile: 241
- fight_secs_goal: 0
- fight_secs_killed: 2162
- fight_secs_unproven: 128
- fights_died: 1
- fights_futile: 15
- fights_goal: 1
- fights_killed: 427
- fights_unfinished: 22
- fights_unproven: 5
- group_quests_skipped: 10
- heals_cast: 278
- holdouts_ended: 3
- holocrypt_wakes: 8
- item_uses: 40
- items_discarded: 302
- items_sold: 64
- junk_deleted: 233
- kills: 427
- loot_granted: 1021
- loot_offered: 1044
- metres_straight: 117517.49774566227
- metres_walked: 117343.89967712793
- move_corrections: 1
- objective_attempts: 330
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 17
- quest_abilities_granted: 16
- quest_abilities_removed: 16
- quest_ability_casts: 54
- quests_completed: 171
- repairs: 1
- rest_heals: 22
- retreats: 3
- server_warnings_by_tag: {'Ability': 10, 'Challenge': 12, 'MoveCheck': 7, 'Quest': 3, 'Terrain': 1, 'ZoneChange': 30, 'ZoneMap': 2}
- spell_cast_notes: 31
- spells_started: 18803
- taxi_flights: 5
- taxi_gate_other_world: 8
- taxi_no_margin: 18
- taxi_no_no_node_near_target: 290
- taxi_no_no_unlocked_nodes: 60
- taxi_no_no_vendor_in_reach: 310
- taxi_notes: 80
- taxi_s: 636
- teleports: 82
- time_combat_s: 3353
- time_dialog_s: 339
- time_housekeeping_s: 76
- time_loot_s: 363
- time_overhead_s: 1143
- time_pump_s: 19692
- time_recover_s: 650
- time_side_s: 47
- time_stuck_s: 1746
- time_travel_s: 12587
- time_using_s: 1434
- training_room_entries: 2
- travel_calls: 691
- turn_in_room_made: 0
- units_credited: 392
- units_missed: 44
- vacuums: 442
- xp_kill: 34380
- xp_kill_events: 530
- xp_other: 3040
- xp_quest: 62874
- xp_rest_bonus: 0
- zone_changes: 363
