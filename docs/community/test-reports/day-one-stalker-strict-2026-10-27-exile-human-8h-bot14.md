# Day one: stalker (Exile), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `b3095e60` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 20552.7 s (budget 28800 s) |
| Quests | 176 completed of 183 attempted |
| Deaths | 17 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.1 |
| 4 | 595.1 |
| 5 | 1446.2 |
| 6 | 2846.9 |
| 7 | 4128.5 |
| 8 | 6166.1 |
| 9 | 8142.5 |
| 10 | 10058.4 |
| 11 | 12049.4 |
| 12 | 14096.4 |
| 13 | 15968.6 |
| 14 | 17662.8 |
| 15 | 20552.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 16.1 | 180.5 | 164.3 |
| 3667 | The Tower | 3 | completed | 181.0 | 188.4 | 7.4 |
| 3486 | Empowered Tower | 3 | completed | 189.0 | 286.6 | 97.6 |
| 8961 | Wreckage Refuge | 3 | completed | 303.2 | 303.8 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 320.5 | 321.1 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 355.5 | 356.1 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 376.5 | 377.0 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 377.6 | 595.1 | 217.5 |
| 3741 | Scattered Supplies | 4 | completed | 597.5 | 692.6 | 95.1 |
| 3886 | Fiery Distraction | 4 | completed | 693.3 | 821.5 | 128.2 |
| 3797 | Securing the Area | 4 | completed | 822.2 | 964.2 | 142.0 |
| 4526 | Spatial Anomaly | 4 | completed | 969.0 | 1078.0 | 109.0 |
| 3673 | Contact with Thayd | 4 | completed | 1097.2 | 1149.4 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1176.0 | 1176.6 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1225.9 | 1226.4 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1227.1 | 1227.7 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1263.2 | 1594.4 | 331.2 |
| 3963 | More Important Than Revenge | 5 | completed | 1614.0 | 2675.6 | 1061.6 |
| 8962 | A Banner Day | 5 | completed | 1651.7 | 1652.2 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1671.7 | 1759.0 | 87.3 |
| 3670 | Calm Before the Storm | 5 | completed | 1804.6 | 1849.6 | 45.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 2681.1 | 2903.8 | 222.7 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2907.7 | 3236.2 | 328.5 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3245.6 | 3260.1 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 3260.7 | 3317.2 | 56.4 |
| 3777 | By Leaps and Bounds | 6 | completed | 3317.8 | 3344.5 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3349.8 | 3388.1 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3395.8 | 3400.5 | 4.7 |
| 10037 | Support Training: Tanking | 6 | achieved | 3404.2 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 3613.6 | 3716.3 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 3761.0 | 3788.6 | 27.6 |
| 8860 | The Protectors of Celestion | 6 | completed | 3806.5 | 4954.5 | 1147.9 |
| 6679 | Flower Brigade | 6 | completed | 3902.1 | 4042.7 | 140.6 |
| 6674 | Catch and Release | 6 | completed | 4089.6 | 4163.9 | 74.3 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 4177.8 | 4246.1 | 68.3 |
| 6671 | A Fiery Escape | 6 | completed | 4250.8 | 4344.5 | 93.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 4355.8 | 4515.0 | 159.2 |
| 6672 | Greenbough Guardian | 6 | completed | 4515.6 | 4757.8 | 242.1 |
| 6673 | Firefighting | 6 | completed | 4758.4 | 4942.6 | 184.3 |
| 6805 | Journey to Woodhaven | 6 | completed | 4955.7 | 5106.6 | 150.9 |
| 10071 | Support Training: Tanking | 6 | completed | 5107.8 | 5318.7 | 210.9 |
| 6677 | Restoring the Balance | 6 | completed | 5323.8 | 5465.0 | 141.2 |
| 6678 | Dear to My Heart | 6 | completed | 5505.6 | 5521.4 | 15.8 |
| 4949 | Tree Hugger | 6 | completed | 5522.6 | 5534.6 | 12.0 |
| 8953 | The Algoroc Accord | 6 | completed | 5540.5 | 5549.5 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5557.3 | 5614.9 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5630.7 | 5658.2 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 5673.0 | 5687.7 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 5729.8 | 5796.9 | 67.1 |
| 9452 | Venture into Algoroc! | 6 | completed | 5969.8 | 6090.2 | 120.4 |
| 4519 | Protostar SOS | 7 | completed | 6107.8 | 6166.1 | 58.2 |
| 4525 | Repairing the Core | 7 | completed | 6166.7 | 6220.3 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 6221.2 | 6302.9 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 6303.5 | 6390.8 | 87.3 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6394.4 | 6546.7 | 152.3 |
| 4536 | Yeti Extermination | 7 | completed | 6547.5 | 6644.6 | 97.1 |
| 4946 | Dragged Off.... | 7 | completed | 6653.4 | 6735.9 | 82.5 |
| 3792 | Trapped | 7 | completed | 6737.1 | 6789.7 | 52.6 |
| 4951 | Weapons of War | 7 | completed | 6795.8 | 6883.4 | 87.6 |
| 6619 | The Watcher's Way | 7 | completed | 6884.6 | 6973.7 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6974.3 | 7063.6 | 89.3 |
| 6620 | Predators and Prey | 7 | completed | 7064.2 | 7368.5 | 304.2 |
| 6621 | Tools of the Trade | 7 | completed | 7369.2 | 7525.9 | 156.6 |
| 6625 | Flush the Ambush | 7 | completed | 7548.1 | 7721.9 | 173.8 |
| 6624 | Composing a Toxoid | 7 | completed | 7722.5 | 7870.7 | 148.2 |
| 6623 | Stitched Together | 7 | completed | 7873.7 | 7935.5 | 61.8 |
| 6628 | A Heralded Horn | 7 | completed | 7996.9 | 8142.5 | 145.6 |
| 6629 | Watcher's Warning | 7 | completed | 8143.3 | 8269.7 | 126.4 |
| 9025 | An Explorer's Delicacy | 7 | completed | 8298.1 | 8298.7 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 8300.7 | 8342.7 | 42.0 |
| 6797 | Tampered Signals | 8 | completed | 8347.1 | 8379.5 | 32.4 |
| 6622 | Preyfinder's Demise | 8 | completed | 8380.2 | 8393.6 | 13.4 |
| 6659 | A Visit to the Doctor | 8 | completed | 8416.2 | 8417.4 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 8418.0 | 8432.3 | 14.3 |
| 6661 | Moodie Necropsy | 8 | completed | 8432.9 | 8523.8 | 90.9 |
| 6662 | Grave Robbery | 8 | completed | 8524.5 | 8661.3 | 136.9 |
| 6663 | Relic Calling | 8 | completed | 8662.1 | 8777.8 | 115.8 |
| 6668 | Science Lesson | 8 | completed | 8784.5 | 8795.1 | 10.5 |
| 6666 | Bad Vibes | 8 | completed | 8797.7 | 8944.1 | 146.4 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 8958.3 | 9005.8 | 47.5 |
| 6667 | Moodoo Voodoo | 8 | completed | 9006.4 | 9370.8 | 364.4 |
| 6665 | Vegging Out | 8 | completed | 9382.3 | 9494.1 | 111.9 |
| 4971 | Marooned | 8 | completed | 9495.6 | 9508.6 | 13.1 |
| 3786 | Technical Difficulties | 8 | completed | 9627.5 | 9744.3 | 116.7 |
| 4952 | DRED Reckoning | 8 | completed | 9745.0 | 9827.2 | 82.2 |
| 3785 | Unwelcome Guests | 8 | completed | 9827.8 | 9896.3 | 68.5 |
| 3765 | He's the Brains | 8 | completed | 9897.0 | 10058.1 | 161.1 |
| 3766 | They're Back! | 8 | completed | 10059.2 | 10122.7 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 10123.4 | 10192.3 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 10213.0 | 10263.6 | 50.6 |
| 4538 | Expensive Diet | 8 | completed | 10292.6 | 10395.5 | 102.9 |
| 3770 | Finish Him! | 8 | completed | 10435.0 | 10514.6 | 79.6 |
| 3771 | Disturbing Data | 8 | completed | 10521.4 | 10635.7 | 114.3 |
| 4714 | Miner Savior | 9 | completed | 10665.3 | 10790.6 | 125.3 |
| 5024 | Rotten Roan | 9 | completed | 10807.1 | 10865.9 | 58.8 |
| 3912 | Roan Killers | 9 | completed | 10866.6 | 11169.9 | 303.3 |
| 4764 | A Noble Deed | 9 | completed | 11176.9 | 11183.0 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 11183.7 | 11190.0 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 11190.6 | 11194.9 | 4.3 |
| 4784 | The Justice Assembly | 9 | accepted | 11195.6 |  |  |
| 4109 | Stop the Drilling | 9 | completed | 11233.4 | 11314.5 | 81.0 |
| 7022 | Herbal Remedy | 9 | completed | 11541.4 | 11689.8 | 148.4 |
| 7357 | Trials of a Matria | 9 | completed | 11703.8 | 11716.0 | 12.2 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 11716.7 | 11812.4 | 95.6 |
| 7024 | Sylvan Test of Courage | 9 | completed | 11813.0 | 11866.1 | 53.1 |
| 7025 | Sylvan Test of Heart | 9 | completed | 11866.8 | 11973.3 | 106.5 |
| 8759 | Crowning Ceremony | 9 | completed | 11988.1 | 12002.9 | 14.9 |
| 6998 | Gargantuan Tale | 9 | completed | 12004.3 | 12049.4 | 45.2 |
| 6999 | Hijunga Defenses | 9 | completed | 12050.3 | 12308.0 | 257.7 |
| 7000 | Rowsdower at Stake | 9 | completed | 12308.7 | 12426.4 | 117.7 |
| 7002 | Breaking Free | 9 | completed | 12439.4 | 12562.5 | 123.0 |
| 7055 | Wayfarer's Passage | 9 | completed | 12606.3 | 12647.8 | 41.5 |
| 7003 | Swapping Troubles | 9 | completed | 12704.2 | 12780.3 | 76.2 |
| 7004 | Biting Back | 9 | completed | 12782.1 | 12891.8 | 109.6 |
| 7005 | Risky Riches | 9 | completed | 12917.1 | 13026.7 | 109.6 |
| 7006 | On to Sylvan Glade | 9 | completed | 13028.0 | 13035.9 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 13036.5 | 13050.0 | 13.4 |
| 6968 | Gather the Crew | 10 | completed | 13050.6 | 13105.2 | 54.6 |
| 6969 | Making Contact | 10 | accepted | 13105.9 |  |  |
| 8813 | In Memory | 10 | completed | 13154.3 | 13166.9 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 13208.6 | 13209.2 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 13228.0 | 13278.6 | 50.6 |
| 4723 | Thieving Skeech | 10 | completed | 13289.5 | 13402.6 | 113.1 |
| 3927 | The War On Slush | 10 | completed | 13452.4 | 13574.2 | 121.8 |
| 3925 | Slushed Away | 10 | completed | 13574.9 | 13799.8 | 225.0 |
| 8857 | Crushing the Crowes | 10 | completed | 13800.7 | 13801.3 | 0.6 |
| 4711 | Prohibition | 10 | completed | 13813.1 | 13905.1 | 92.0 |
| 4718 | Rummage for Clues | 10 | completed | 13917.7 | 13999.2 | 81.6 |
| 5408 | A Grim Inquisition | 11 | achieved | 14000.6 |  |  |
| 4743 | Fiery Vengeance | 11 | completed | 14238.0 | 14309.0 | 71.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 14309.7 | 14377.5 | 67.8 |
| 4741 | Breakout | 11 | completed | 14378.1 | 14488.7 | 110.6 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 14508.5 | 14630.3 | 121.8 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 14666.4 | 14753.8 | 87.4 |
| 7617 | Rockridge Rascals | 11 | completed | 14755.1 | 14830.6 | 75.5 |
| 7618 | Small But Effective | 11 | completed | 14831.3 | 14836.0 | 4.7 |
| 7627 | Cat Burglary | 11 | completed | 14836.6 | 14895.5 | 58.9 |
| 8842 | Invading Arachnids | 11 | completed | 14896.8 | 14990.9 | 94.1 |
| 8853 | Silk Prison | 11 | completed | 14991.7 | 15082.9 | 91.2 |
| 8816 | Unwinding Webs | 11 | completed | 15107.2 | 15195.5 | 88.3 |
| 8825 | Popping Spiders | 11 | completed | 15196.8 | 15213.1 | 16.3 |
| 6995 | Primal Extraction | 12 | accepted | 15239.7 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 15242.2 | 15362.1 | 119.9 |
| 6962 | A Caring Nurturer | 12 | completed | 15371.4 | 15409.0 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 15409.6 | 15433.5 | 23.9 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 15637.6 | 15691.4 | 53.8 |
| 4978 | Coming in Hot! | 12 | completed | 15698.0 | 15744.5 | 46.5 |
| 4856 | The Best Offense | 12 | completed | 15745.2 | 15968.6 | 223.4 |
| 4842 | Power Surge | 12 | completed | 15970.1 | 16064.6 | 94.6 |
| 5465 | Shields Up | 12 | completed | 16065.4 | 16166.9 | 101.6 |
| 4989 | Clear a Path to Belle | 12 | completed | 16176.4 | 16274.2 | 97.8 |
| 5469 | Scientific Sampling | 12 | completed | 16274.9 | 16475.9 | 201.0 |
| 4826 | Power Struggle  | 12 | completed | 16476.6 | 16509.3 | 32.7 |
| 4984 | Death from Above | 12 | completed | 16531.7 | 16582.4 | 50.8 |
| 7635 | Augmentation Case Study | 12 | completed | 16609.2 | 16743.0 | 133.8 |
| 4987 | Spawned Out | 12 | accepted | 16743.7 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 17059.6 | 17312.8 | 253.2 |
| 4982 | Following Orders | 12 | completed | 17365.1 | 17426.4 | 61.3 |
| 8986 | A Dangerous Discovery | 13 | completed | 17427.1 | 17625.8 | 198.7 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 17635.3 | 17639.9 | 4.5 |
| 7118 | Helping Hamhorn | 13 | completed | 17666.2 | 17701.9 | 35.7 |
| 7064 | Desperate Times | 13 | completed | 17735.3 | 17787.2 | 51.9 |
| 6897 | Decontamination | 13 | completed | 17787.9 | 17828.6 | 40.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 17850.5 | 17945.9 | 95.5 |
| 6899 | Ring of Fire | 13 | completed | 17946.7 | 18101.6 | 154.9 |
| 6900 | Ravenous Dusk | 13 | completed | 18102.3 | 18107.0 | 4.6 |
| 6901 | The Reaper's Harvest | 13 | completed | 18107.7 | 18129.1 | 21.4 |
| 8750 | To the City of Thayd | 13 | completed | 18150.9 | 18285.7 | 134.8 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 18311.0 | 18322.1 | 11.1 |
| 6905 | Vital Recovery | 13 | completed | 18323.4 | 18533.4 | 210.0 |
| 6902 | Ravenous Reaping | 13 | completed | 18540.6 | 18759.5 | 218.9 |
| 6903 | Sparks | 13 | completed | 18769.9 | 18876.7 | 106.8 |
| 6904 | Tinder | 13 | completed | 18877.4 | 19018.4 | 141.0 |
| 9136 | Loftite Crystal Skull | 13 | completed | 19020.5 | 19032.6 | 12.1 |
| 9160 | Housing of the Future | 14 | completed | 19062.4 | 19094.4 | 32.0 |
| 4944 | Unlikely Heroes | 14 | accepted | 19124.6 |  |  |
| 5182 | Dominion Crash Data | 14 | completed | 19527.3 | 19684.1 | 156.8 |
| 4876 | Migrant Mootation | 14 | completed | 19694.1 | 19897.3 | 203.2 |
| 4760 | The Medical Station | 14 | completed | 19908.4 | 19923.3 | 14.9 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 19954.0 | 19954.6 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 19980.3 | 20119.6 | 139.4 |
| 5187 | Ammunition Reloaded! | 14 | completed | 20144.8 | 20397.6 | 252.8 |
| 5101 | A Sticky Situation | 14 | completed | 20420.6 | 20552.4 | 131.8 |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| no_receiver | 1 | 10037 Support Training: Tanking | no receiver spawned in the worlds played | receivers [70963] ("M.A.C.") have no spawn in any world played ([426, 51]) and the quest can't be turned in by communicator | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 4784 The Justice Assembly | the objective didn't advance in three tries | activate [17559, 17560, 17558]; objective text: "Defend $(creature=21348)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| turn_in_refused | 1 | 5408 A Grim Inquisition | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| no_live_target | 3 | 4987  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [20996] near their spawns in world 51 |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 0/1000 after 3 attempts (56 s last) |  |
| objective_stuck | 1 | 4944 Unlikely Heroes | the objective didn't advance in three tries | {:use_item, 12573, [19197, 19199, 19201]}; objective text: "Use the Roll Call Sheet to muster recruits"; progress 0/3 after 3 attempts (127 s last) |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_in_combat: 3
- action_set_updates: 10
- activations: 352
- amps_taken: 12
- attackers_cleared: 158
- bags_equipped: 1
- bags_full: 128
- cast_refused_0x11: 3
- cast_refused_0x35: 393
- cast_refused_0xA6: 1
- cast_refused_0xB6: 209
- cast_refused_0xD: 42
- cast_refused_0xF: 13
- casts: 5387
- client_packets_received: 497458
- combat_log_entries: 25926
- csi_answered: 37
- deaths: 17
- equipped_upgrades: 23
- events_finished: 1
- events_joined: 1
- fight_notes: 16
- fight_seconds: 3335
- fight_secs_died: 17
- fight_secs_futile: 35
- fight_secs_goal: 26
- fight_secs_killed: 2884
- fight_secs_timeout: 360
- fight_secs_unproven: 13
- fights_died: 6
- fights_futile: 3
- fights_goal: 4
- fights_killed: 457
- fights_timeout: 6
- fights_unfinished: 20
- fights_unproven: 1
- group_quests_skipped: 10
- holdouts_ended: 7
- holocrypt_wakes: 7
- item_uses: 28
- items_discarded: 278
- items_sold: 66
- junk_deleted: 219
- kills: 457
- loot_granted: 970
- loot_offered: 981
- metres_straight: 118712.82388266805
- metres_walked: 118942.76285419129
- move_corrections: 1
- objective_attempts: 332
- path_missions_completed: 1
- path_missions_tried: 3
- position_resyncs: 14
- quest_abilities_granted: 17
- quest_abilities_removed: 16
- quest_ability_casts: 62
- quests_completed: 176
- repairs: 2
- retreats: 3
- server_warnings_by_tag: {'Ability': 3, 'Challenge': 14, 'MoveCheck': 2, 'Quest': 6, 'Terrain': 1, 'ZoneChange': 32, 'ZoneMap': 2}
- spell_cast_notes: 38
- spells_started: 28658
- taxi_flights: 5
- taxi_gate_other_world: 8
- taxi_no_margin: 19
- taxi_no_no_node_near_target: 281
- taxi_no_no_unlocked_nodes: 75
- taxi_no_no_vendor_in_reach: 312
- taxi_notes: 80
- taxi_s: 636
- teleports: 84
- time_combat_s: 3613
- time_dialog_s: 233
- time_housekeeping_s: 72
- time_loot_s: 381
- time_overhead_s: 984
- time_pump_s: 20261
- time_recover_s: 868
- time_side_s: 79
- time_stuck_s: 633
- time_travel_s: 12953
- time_using_s: 1371
- training_room_entries: 2
- travel_calls: 700
- turn_in_room_made: 0
- units_credited: 406
- units_missed: 26
- vacuums: 450
- xp_kill: 32599
- xp_kill_events: 502
- xp_other: 3369
- xp_quest: 64042
- xp_rest_bonus: 0
- zone_changes: 369
