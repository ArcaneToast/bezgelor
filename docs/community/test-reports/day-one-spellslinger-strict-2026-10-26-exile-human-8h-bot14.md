# Day one: spellslinger (Exile), strict mode, 2026-10-26

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `28e69070` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 28802.0 s (budget 28800 s) |
| Quests | 159 completed of 171 attempted |
| Deaths | 87 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.9 |
| 4 | 830.9 |
| 5 | 3251.2 |
| 6 | 5505.0 |
| 7 | 7831.0 |
| 8 | 10211.6 |
| 9 | 12888.9 |
| 10 | 15857.1 |
| 11 | 18167.8 |
| 12 | 21942.3 |
| 13 | 24420.4 |
| 14 | 27821.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 18.9 | 202.6 | 183.8 |
| 3667 | The Tower | 3 | completed | 203.3 | 210.6 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 211.2 | 341.5 | 130.3 |
| 8961 | Wreckage Refuge | 3 | completed | 358.0 | 358.6 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 375.3 | 375.9 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 410.3 | 410.8 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 431.3 | 431.8 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 432.4 | 830.7 | 398.4 |
| 3741 | Scattered Supplies | 4 | completed | 833.4 | 943.5 | 110.1 |
| 3886 | Fiery Distraction | 4 | completed | 944.2 | 1109.4 | 165.2 |
| 3797 | Securing the Area | 4 | completed | 1110.0 | 1315.3 | 205.3 |
| 4526 | Spatial Anomaly | 4 | completed | 1320.4 | 1429.4 | 109.1 |
| 3673 | Contact with Thayd | 4 | completed | 1448.6 | 1500.8 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1527.4 | 1527.9 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1577.2 | 1577.8 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1578.4 | 1579.0 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 1614.6 |  |  |
| 3781 | Captives of the Dominion | 5 | completed | 3038.5 | 3251.2 | 212.7 |
| 8962 | A Banner Day | 5 | completed | 3275.6 | 3295.1 | 19.6 |
| 3670 | Calm Before the Storm | 5 | completed | 3372.6 | 3417.6 | 45.0 |
| 6680 | Nature's Nightlight | 6 | completed | 4267.5 | 4370.2 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 4414.9 | 4450.4 | 35.6 |
| 8860 | The Protectors of Celestion | 6 | completed | 4468.4 | 10231.8 | 5763.5 |
| 6679 | Flower Brigade | 6 | completed | 4563.9 | 5274.8 | 710.9 |
| 6674 | Catch and Release | 6 | completed | 5321.6 | 5413.6 | 92.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 5428.2 | 5505.0 | 76.8 |
| 6671 | A Fiery Escape | 6 | achieved | 5509.8 |  |  |
| 6670 | Reclaiming Greenbough | 6 | completed | 5710.4 | 5890.2 | 179.8 |
| 10072 | Support Training: Healing | 6 | completed | 5895.1 | 5947.0 | 51.9 |
| 6677 | Restoring the Balance | 6 | completed | 5952.0 | 6165.5 | 213.5 |
| 6678 | Dear to My Heart | 6 | completed | 6206.1 | 6229.8 | 23.7 |
| 4949 | Tree Hugger | 6 | completed | 6231.1 | 6256.6 | 25.5 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 6262.5 | 6276.7 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 6277.3 | 6335.5 | 58.2 |
| 3777 | By Leaps and Bounds | 6 | completed | 6336.1 | 6362.8 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 6367.9 | 6406.3 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6414.0 | 6420.2 | 6.3 |
| 10073 | Support Training: Healing | 6 | accepted | 6423.6 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 6992.6 | 7113.6 | 121.0 |
| 5410 | Serve and Protect | 6 | completed | 7114.2 | 7129.1 | 15.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 7129.8 | 7831.0 | 701.3 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 7835.1 | 8156.1 | 321.0 |
| 8953 | The Algoroc Accord | 6 | completed | 8165.5 | 8174.4 | 8.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 8182.1 | 8239.7 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 8255.5 | 8283.1 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 8297.9 | 8312.5 | 14.7 |
| 4948 | Release the Hounds  | 6 | completed | 8354.7 | 8540.8 | 186.2 |
| 4519 | Protostar SOS | 7 | completed | 8563.0 | 8620.9 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 8621.5 | 8675.0 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 8675.9 | 8757.6 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 8758.2 | 8900.7 | 142.5 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 8904.3 | 9216.6 | 312.3 |
| 4536 | Yeti Extermination | 7 | completed | 9217.5 | 9331.4 | 113.9 |
| 4946 | Dragged Off.... | 7 | completed | 9340.2 | 9422.7 | 82.4 |
| 3792 | Trapped | 7 | completed | 9423.9 | 9558.7 | 134.8 |
| 4951 | Weapons of War | 7 | completed | 9564.5 | 9776.6 | 212.1 |
| 6619 | The Watcher's Way | 7 | completed | 9777.8 | 9866.9 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 9867.5 | 9956.7 | 89.2 |
| 6620 | Predators and Prey | 7 | completed | 9957.3 | 10422.7 | 465.4 |
| 6621 | Tools of the Trade | 7 | completed | 10427.3 | 10535.5 | 108.1 |
| 6625 | Flush the Ambush | 7 | accepted | 10557.7 |  |  |
| 6623 | Stitched Together | 7 | completed | 10996.8 | 11063.3 | 66.5 |
| 6624 | Composing a Toxoid | 7 | completed | 11070.9 | 11308.9 | 238.0 |
| 6628 | A Heralded Horn | 7 | completed | 11366.7 | 11522.6 | 155.9 |
| 6629 | Watcher's Warning | 7 | completed | 11523.2 | 11758.7 | 235.5 |
| 9025 | An Explorer's Delicacy | 7 | completed | 11787.2 | 11787.7 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 11788.9 | 11935.8 | 146.9 |
| 6797 | Tampered Signals | 8 | completed | 11940.0 | 11988.7 | 48.7 |
| 6622 | Preyfinder's Demise | 8 | completed | 11989.3 | 12207.3 | 218.0 |
| 6659 | A Visit to the Doctor | 8 | completed | 12233.7 | 12234.8 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 12235.4 | 12249.6 | 14.2 |
| 6661 | Moodie Necropsy | 8 | completed | 12250.2 | 12473.3 | 223.1 |
| 6662 | Grave Robbery | 8 | completed | 12473.9 | 12888.6 | 414.7 |
| 6663 | Relic Calling | 8 | completed | 12889.7 | 13017.4 | 127.8 |
| 6668 | Science Lesson | 8 | completed | 13024.3 | 13034.8 | 10.5 |
| 6666 | Bad Vibes | 8 | completed | 13037.4 | 13185.9 | 148.5 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 13200.0 | 13265.2 | 65.2 |
| 6667 | Moodoo Voodoo | 8 | completed | 13265.9 | 13804.3 | 538.4 |
| 6665 | Vegging Out | 8 | completed | 13815.7 | 13942.2 | 126.5 |
| 4971 | Marooned | 8 | completed | 13943.7 | 13956.7 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 14075.4 | 14224.4 | 149.0 |
| 4952 | DRED Reckoning | 8 | completed | 14225.0 | 14322.9 | 97.9 |
| 3785 | Unwelcome Guests | 8 | completed | 14323.5 | 14479.1 | 155.6 |
| 3765 | He's the Brains | 8 | completed | 14479.7 | 14730.8 | 251.1 |
| 3766 | They're Back! | 8 | completed | 14731.6 | 14795.1 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 14795.7 | 14864.6 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 14885.3 | 15103.8 | 218.4 |
| 4538 | Expensive Diet | 8 | completed | 15132.3 | 15346.3 | 214.0 |
| 3770 | Finish Him! | 8 | completed | 15385.8 | 15478.0 | 92.2 |
| 3771 | Disturbing Data | 8 | completed | 15484.8 | 15629.3 | 144.5 |
| 4714 | Miner Savior | 9 | completed | 15658.7 | 15856.9 | 198.2 |
| 5024 | Rotten Roan | 9 | completed | 15873.5 | 15932.1 | 58.6 |
| 3912 | Roan Killers | 9 | completed | 15932.7 | 16306.6 | 373.9 |
| 4764 | A Noble Deed | 9 | completed | 16313.6 | 16319.7 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 16320.3 | 16326.6 | 6.2 |
| 5234 | Alerting the Judge | 9 | completed | 16327.2 | 16331.5 | 4.3 |
| 4784 | The Justice Assembly | 9 | accepted | 16332.1 |  |  |
| 4109 | Stop the Drilling | 9 | completed | 16376.7 | 16479.4 | 102.7 |
| 7022 | Herbal Remedy | 9 | completed | 16706.0 | 16854.2 | 148.2 |
| 7357 | Trials of a Matria | 9 | completed | 16868.2 | 16880.3 | 12.0 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 16880.9 | 16976.2 | 95.3 |
| 7024 | Sylvan Test of Courage | 9 | completed | 16976.8 | 17042.2 | 65.3 |
| 7025 | Sylvan Test of Heart | 9 | accepted | 17042.8 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 17224.4 | 17269.2 | 44.8 |
| 6999 | Hijunga Defenses | 9 | completed | 17269.8 | 17480.2 | 210.4 |
| 7000 | Rowsdower at Stake | 9 | completed | 17480.8 | 17598.2 | 117.3 |
| 7002 | Breaking Free | 9 | completed | 17611.1 | 17753.6 | 142.5 |
| 7055 | Wayfarer's Passage | 9 | completed | 17797.3 | 17839.5 | 42.2 |
| 7003 | Swapping Troubles | 9 | completed | 17895.6 | 17971.0 | 75.4 |
| 7004 | Biting Back | 9 | completed | 17972.5 | 18228.2 | 255.7 |
| 7005 | Risky Riches | 9 | completed | 18253.6 | 18372.1 | 118.5 |
| 7006 | On to Sylvan Glade | 9 | completed | 18373.4 | 18381.2 | 7.9 |
| 6968 | Gather the Crew | 10 | completed | 18394.5 | 18448.4 | 53.9 |
| 6969 | Making Contact | 10 | accepted | 18449.1 |  |  |
| 8813 | In Memory | 10 | completed | 18497.4 | 18509.9 | 12.6 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 18551.6 | 18552.2 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 18571.0 | 18635.4 | 64.4 |
| 4723 | Thieving Skeech | 10 | completed | 18646.4 | 18885.6 | 239.3 |
| 3927 | The War On Slush | 10 | completed | 18935.4 | 19291.0 | 355.6 |
| 3925 | Slushed Away | 10 | completed | 19291.7 | 20052.6 | 760.9 |
| 8857 | Crushing the Crowes | 10 | completed | 20053.5 | 20054.0 | 0.6 |
| 4711 | Prohibition | 10 | completed | 20065.8 | 20125.9 | 60.0 |
| 4718 | Rummage for Clues | 10 | completed | 20138.4 | 20315.1 | 176.7 |
| 5408 | A Grim Inquisition | 11 | completed | 20316.4 | 20892.2 | 575.8 |
| 4737 | Freedom at Any Cost | 11 | completed | 20893.1 | 21241.6 | 348.5 |
| 4741 | Breakout | 11 | completed | 21242.2 | 21483.7 | 241.5 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 21503.4 | 21690.0 | 186.6 |
| 4743 | Fiery Vengeance | 11 | achieved | 21710.9 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | completed | 22021.0 | 22141.7 | 120.7 |
| 7617 | Rockridge Rascals | 11 | completed | 22143.1 | 22227.1 | 84.0 |
| 7618 | Small But Effective | 11 | completed | 22228.0 | 22232.8 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 22233.6 | 22292.8 | 59.2 |
| 8842 | Invading Arachnids | 11 | completed | 22294.2 | 22593.4 | 299.2 |
| 8853 | Silk Prison | 11 | completed | 22594.1 | 22685.2 | 91.1 |
| 8816 | Unwinding Webs | 11 | completed | 22709.5 | 22808.5 | 98.9 |
| 8825 | Popping Spiders | 11 | completed | 22809.9 | 22826.3 | 16.4 |
| 6995 | Primal Extraction | 12 | accepted | 22853.0 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 22855.6 | 22975.5 | 119.9 |
| 6962 | A Caring Nurturer | 12 | completed | 22984.9 | 23022.6 | 37.7 |
| 6963 | Indigenous Mapping | 12 | completed | 23023.2 | 23047.2 | 24.0 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 23251.3 | 23313.2 | 61.9 |
| 4978 | Coming in Hot! | 12 | completed | 23319.6 | 23366.3 | 46.6 |
| 4856 | The Best Offense | 12 | completed | 23386.0 | 23875.7 | 489.7 |
| 4842 | Power Surge | 12 | completed | 23877.1 | 23971.7 | 94.6 |
| 5465 | Shields Up | 12 | completed | 23972.4 | 24151.3 | 178.9 |
| 4989 | Clear a Path to Belle | 12 | completed | 24160.5 | 24438.6 | 278.1 |
| 5469 | Scientific Sampling | 12 | completed | 24439.3 | 25161.9 | 722.6 |
| 4826 | Power Struggle  | 12 | completed | 25162.6 | 25194.9 | 32.3 |
| 4984 | Death from Above | 12 | completed | 25217.3 | 25268.0 | 50.7 |
| 7635 | Augmentation Case Study | 12 | completed | 25294.8 | 25488.8 | 194.0 |
| 4987 | Spawned Out | 12 | accepted | 25489.5 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 26247.1 | 26786.7 | 539.5 |
| 4982 | Following Orders | 12 | completed | 26839.3 | 26900.7 | 61.4 |
| 8986 | A Dangerous Discovery | 13 | completed | 26901.5 | 27160.8 | 259.3 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 27170.4 | 27174.7 | 4.3 |
| 7118 | Helping Hamhorn | 13 | completed | 27200.7 | 27236.4 | 35.8 |
| 7064 | Desperate Times | 13 | completed | 27269.9 | 27321.9 | 52.1 |
| 6897 | Decontamination | 13 | completed | 27322.7 | 27363.5 | 40.8 |
| 6898 | On Chernobog's Trail | 13 | completed | 27385.6 | 27481.3 | 95.6 |
| 6899 | Ring of Fire | 13 | completed | 27482.2 | 27637.3 | 155.1 |
| 6900 | Ravenous Dusk | 13 | completed | 27638.1 | 27642.7 | 4.7 |
| 6901 | The Reaper's Harvest | 13 | completed | 27643.5 | 27664.8 | 21.4 |
| 8750 | To the City of Thayd | 13 | completed | 27686.8 | 27821.6 | 134.8 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 27847.0 | 27858.1 | 11.1 |
| 6905 | Vital Recovery | 13 | completed | 27859.4 | 28094.5 | 235.1 |
| 6902 | Ravenous Reaping | 13 | completed | 28101.8 | 28374.1 | 272.3 |
| 6903 | Sparks | 13 | completed | 28384.4 | 28484.9 | 100.5 |
| 6904 | Tinder | 13 | completed | 28486.4 | 28627.3 | 140.9 |
| 9136 | Loftite Crystal Skull | 13 | completed | 28629.4 | 28641.5 | 12.1 |
| 9160 | Housing of the Future | 14 | achieved | 28671.3 |  |  |
| 9083 | Chromatic Magnificence | 14 | accepted | 28724.1 |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |
| 4944 | Unlikely Heroes | 14 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | activate [11251]; objective text: "Overload $m(creature=11251)"; progress 3/4 after 3 attempts (52 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| turn_in_refused | 1 | 6671 A Fiery Escape | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (187 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 4/5 after 3 attempts (0 s last) |  |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 4784 The Justice Assembly | the objective didn't advance in three tries | activate [17559, 17560, 17558]; objective text: "Defend $(creature=21348)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7025 Sylvan Test of Heart | the objective didn't advance in three tries | activate [32581]; objective text: ""; progress 2/5 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| turn_in_refused | 1 | 4743 Fiery Vengeance | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 0/1000 after 3 attempts (194 s last) |  |
| turn_in_refused | 1 | 9160 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 76408x1/f15/q3/- 28053x1/f15/q3/- 40203x1/f15/q3/- 28076x1/f15/q3/- 12444x1/f24/q2/P 89498x1/f1/q3/- 19064x1/f15/q3/- 54678x1/f15/q4/- 76504x1/f1/q3/- 27898x1/f15/q3/- 28056x1/f15/q3/- 76527x1/f15/q |  |
| accept_refused | 1 | 4944 Unlikely Heroes | the server didn't accept the quest | no ServerQuestStateChange Accepted from Sergeant Renzig (19263) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 6
- action_set_updates: 10
- activations: 357
- amps_taken: 11
- attackers_cleared: 162
- bags_equipped: 1
- bags_full: 143
- cast_refused_0x4: 3
- cast_refused_0xA6: 1
- cast_refused_0xA7: 71
- cast_refused_0xD: 1
- cast_refused_0xF: 166
- casts: 5966
- client_packets_received: 408817
- combat_log_entries: 20885
- creatures_avoided: 11
- csi_answered: 33
- deaths: 87
- equipped_upgrades: 25
- events_finished: 1
- events_joined: 1
- fight_notes: 40
- fight_seconds: 7383
- fight_secs_died: 362
- fight_secs_futile: 1667
- fight_secs_killed: 5225
- fight_secs_timeout: 60
- fight_secs_unproven: 69
- fights_died: 51
- fights_futile: 124
- fights_killed: 357
- fights_timeout: 1
- fights_unfinished: 181
- fights_unproven: 5
- group_quests_skipped: 10
- heals_cast: 707
- holdouts_ended: 9
- holocrypt_wakes: 67
- item_uses: 12
- items_discarded: 252
- items_sold: 68
- junk_deleted: 200
- kills: 357
- loot_granted: 805
- loot_offered: 826
- metres_straight: 130053.69747599757
- metres_walked: 128798.71860954692
- objective_attempts: 372
- path_missions_tried: 3
- position_resyncs: 15
- quest_abilities_granted: 50
- quest_abilities_removed: 13
- quest_ability_casts: 51
- quests_completed: 159
- repairs: 10
- repairs_refused: 2
- rest_heals: 190
- retreats: 7
- server_warnings_by_tag: {'Ability': 7, 'Challenge': 17, 'MoveCheck': 6, 'Quest': 6, 'Repair': 2, 'Terrain': 1, 'ZoneChange': 30, 'ZoneMap': 2}
- spell_cast_notes: 30
- spells_started: 24568
- taxi_flights: 4
- taxi_gate_other_world: 8
- taxi_no_margin: 21
- taxi_no_no_node_near_target: 318
- taxi_no_no_unlocked_nodes: 102
- taxi_no_no_vendor_in_reach: 279
- taxi_notes: 80
- taxi_s: 500
- teleports: 98
- time_combat_s: 8290
- time_dialog_s: 281
- time_housekeeping_s: 70
- time_loot_s: 306
- time_overhead_s: 868
- time_pump_s: 28374
- time_recover_s: 3736
- time_side_s: 71
- time_stuck_s: 1962
- time_travel_s: 13860
- time_using_s: 1320
- training_room_entries: 2
- travel_calls: 732
- turn_in_room_made: 3
- units_credited: 377
- units_missed: 18
- vacuums: 358
- xp_kill: 25224
- xp_kill_events: 418
- xp_other: 2130
- xp_quest: 56345
- xp_rest_bonus: 0
- zone_changes: 364
