# Day one: esper (Exile, aurin), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `b3095e60` |
| Race | aurin |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 26534.6 s (budget 28800 s) |
| Quests | 157 completed of 174 attempted |
| Deaths | 31 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_FACTION=exile DAY_ONE_RACE=aurin DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.5 |
| 4 | 1621.0 |
| 5 | 3317.4 |
| 6 | 5167.9 |
| 7 | 7295.9 |
| 8 | 10054.4 |
| 9 | 12134.0 |
| 10 | 13918.7 |
| 11 | 15893.3 |
| 12 | 17766.4 |
| 13 | 19710.9 |
| 14 | 22262.7 |
| 15 | 26534.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6296 | Nature's Uprising | 3 | completed | 12.1 | 212.6 | 200.6 |
| 8804 | The Arboretum | 3 | accepted | 213.2 |  |  |
| 8978 | Trampled Under Hoof | 3 | completed | 296.6 | 297.2 | 0.6 |
| 10137 | Crazy Experiments | 3 | completed | 323.0 | 323.6 | 0.6 |
| 8970 | Perils of Alchemy | 3 | completed | 348.8 | 349.3 | 0.6 |
| 8977 | For the Glory of the Dominion | 5 | completed | 350.5 | 351.1 | 0.6 |
| 6680 | Nature's Nightlight | 6 | completed | 1518.1 | 1620.8 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 1665.7 | 1698.5 | 32.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1716.5 | 7746.7 | 6030.2 |
| 6679 | Flower Brigade | 6 | completed | 1812.1 | 2342.1 | 530.0 |
| 6674 | Catch and Release | 6 | completed | 2388.9 | 2486.1 | 97.2 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2501.1 | 2581.9 | 80.8 |
| 6671 | A Fiery Escape | 6 | achieved | 2586.5 |  |  |
| 6670 | Reclaiming Greenbough | 6 | completed | 2788.2 | 3146.9 | 358.6 |
| 6677 | Restoring the Balance | 6 | completed | 3152.3 | 3317.4 | 165.1 |
| 6678 | Dear to My Heart | 6 | completed | 3358.2 | 3366.5 | 8.4 |
| 4949 | Tree Hugger | 6 | completed | 3367.8 | 3390.6 | 22.9 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3396.5 | 3410.7 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 3411.3 | 3467.8 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 3468.4 | 3495.0 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3500.1 | 3538.5 | 38.4 |
| 8953 | The Algoroc Accord | 6 | completed | 3555.0 | 3564.3 | 9.3 |
| 3780 | Deadstar Annihilation | 6 | completed | 3569.9 | 4381.8 | 811.9 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 4404.7 | 5107.8 | 703.2 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5111.0 | 5138.4 | 27.4 |
| 5317 | An Eye for the Color | 6 | completed | 5153.2 | 5167.9 | 14.7 |
| 10043 | Support Training: Healing | 6 | completed | 5173.2 | 5288.0 | 114.8 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5292.9 | 5297.9 | 5.0 |
| 10073 | Support Training: Healing | 6 | accepted | 5301.8 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 5873.2 | 5994.1 | 120.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5998.1 | 6056.1 | 58.0 |
| 4948 | Release the Hounds  | 6 | completed | 6100.9 | 6147.7 | 46.7 |
| 4519 | Protostar SOS | 7 | completed | 6179.5 | 6237.4 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 6238.0 | 6291.5 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 6292.3 | 6374.0 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 6374.6 | 6526.9 | 152.3 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6530.8 | 6742.5 | 211.7 |
| 4536 | Yeti Extermination | 7 | completed | 6743.5 | 6886.9 | 143.4 |
| 4946 | Dragged Off.... | 7 | completed | 6895.7 | 6978.1 | 82.4 |
| 3792 | Trapped | 7 | completed | 6979.4 | 7138.9 | 159.5 |
| 4951 | Weapons of War | 7 | completed | 7144.7 | 7295.9 | 151.2 |
| 6619 | The Watcher's Way | 7 | completed | 7297.3 | 7386.7 | 89.4 |
| 6618 | Sanctuary Enshrined | 7 | completed | 7387.5 | 7476.9 | 89.4 |
| 6620 | Predators and Prey | 7 | achieved | 7477.5 |  |  |
| 6623 | Stitched Together | 7 | completed | 7937.1 | 8092.6 | 155.5 |
| 6625 | Flush the Ambush | 7 | accepted | 8100.0 |  |  |
| 6624 | Composing a Toxoid | 7 | completed | 8233.4 | 8630.6 | 397.2 |
| 6621 | Tools of the Trade | 7 | completed | 8653.9 | 8699.1 | 45.2 |
| 6628 | A Heralded Horn | 7 | completed | 8742.3 | 8900.0 | 157.7 |
| 6629 | Watcher's Warning | 7 | completed | 8900.6 | 9163.8 | 263.1 |
| 9025 | An Explorer's Delicacy | 7 | completed | 9192.2 | 9192.8 | 0.6 |
| 6667 | Moodoo Voodoo | 8 | completed | 9194.8 | 9892.2 | 697.4 |
| 6666 | Bad Vibes | 8 | completed | 9926.5 | 10054.4 | 128.0 |
| 6668 | Science Lesson | 8 | completed | 10057.5 | 10068.0 | 10.5 |
| 6660 | Information Extraction | 8 | completed | 10075.1 | 10089.1 | 14.1 |
| 6661 | Moodie Necropsy | 8 | completed | 10089.8 | 10267.4 | 177.6 |
| 6662 | Grave Robbery | 8 | completed | 10268.0 | 10479.8 | 211.8 |
| 6663 | Relic Calling | 8 | completed | 10480.5 | 10613.5 | 132.9 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 10635.9 | 10677.4 | 41.5 |
| 6665 | Vegging Out | 8 | completed | 10688.8 | 10817.6 | 128.7 |
| 4971 | Marooned | 8 | completed | 10819.0 | 10832.2 | 13.2 |
| 3786 | Technical Difficulties | 8 | completed | 10951.5 | 11123.8 | 172.4 |
| 4952 | DRED Reckoning | 8 | completed | 11124.4 | 11242.9 | 118.5 |
| 3785 | Unwelcome Guests | 8 | completed | 11243.6 | 11362.5 | 119.0 |
| 3765 | He's the Brains | 8 | completed | 11363.2 | 11621.9 | 258.7 |
| 3766 | They're Back! | 8 | completed | 11622.7 | 11686.2 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 11686.9 | 11755.9 | 69.0 |
| 3769 | Up, Up, and Away | 8 | completed | 11776.6 | 11894.4 | 117.8 |
| 4538 | Expensive Diet | 8 | completed | 11923.5 | 12141.1 | 217.6 |
| 3770 | Finish Him! | 8 | accepted | 12180.7 |  |  |
| 3771 | Disturbing Data | 8 | completed | 12272.9 | 12402.7 | 129.9 |
| 4714 | Miner Savior | 9 | completed | 12432.3 | 12554.6 | 122.3 |
| 5024 | Rotten Roan | 9 | completed | 12571.2 | 12630.2 | 59.0 |
| 3912 | Roan Killers | 9 | completed | 12630.9 | 12953.9 | 323.1 |
| 4764 | A Noble Deed | 9 | completed | 12961.0 | 12967.2 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 12967.8 | 12974.1 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 12974.8 | 12979.1 | 4.3 |
| 4784 | The Justice Assembly | 9 | accepted | 12979.7 |  |  |
| 4109 | Stop the Drilling | 9 | completed | 13024.9 | 13132.4 | 107.4 |
| 7022 | Herbal Remedy | 9 | completed | 13359.0 | 13507.3 | 148.3 |
| 7357 | Trials of a Matria | 9 | completed | 13521.4 | 13533.5 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 13534.1 | 13629.6 | 95.5 |
| 7024 | Sylvan Test of Courage | 9 | completed | 13630.2 | 13694.9 | 64.7 |
| 7025 | Sylvan Test of Heart | 9 | completed | 13695.5 | 13904.6 | 209.0 |
| 8759 | Crowning Ceremony | 9 | completed | 13919.5 | 13934.2 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 13935.5 | 13980.4 | 45.0 |
| 6999 | Hijunga Defenses | 9 | completed | 13981.1 | 14217.1 | 236.1 |
| 7000 | Rowsdower at Stake | 9 | completed | 14217.8 | 14335.3 | 117.5 |
| 7002 | Breaking Free | 9 | completed | 14348.3 | 14484.7 | 136.4 |
| 7003 | Swapping Troubles | 9 | completed | 14540.8 | 14616.5 | 75.8 |
| 7004 | Biting Back | 9 | completed | 14618.0 | 14826.9 | 208.9 |
| 7005 | Risky Riches | 9 | completed | 14852.2 | 14985.3 | 133.1 |
| 7006 | On to Sylvan Glade | 9 | completed | 14986.6 | 14994.5 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 14995.1 | 15008.6 | 13.5 |
| 6968 | Gather the Crew | 10 | completed | 15009.2 | 15063.7 | 54.5 |
| 6969 | Making Contact | 10 | accepted | 15064.4 |  |  |
| 8813 | In Memory | 10 | completed | 15112.9 | 15125.6 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 15167.3 | 15167.9 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 15186.6 | 15251.4 | 64.8 |
| 4723 | Thieving Skeech | 10 | completed | 15262.3 | 15402.5 | 140.3 |
| 3927 | The War On Slush | 10 | achieved | 15452.3 |  |  |
| 4711 | Prohibition | 10 | completed | 15660.0 | 15820.7 | 160.6 |
| 3925 | Slushed Away | 10 | completed | 15821.3 | 16197.6 | 376.3 |
| 8857 | Crushing the Crowes | 10 | completed | 16198.5 | 16199.1 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 16211.7 | 16372.2 | 160.5 |
| 5408 | A Grim Inquisition | 11 | completed | 16392.5 | 16704.0 | 311.5 |
| 4737 | Freedom at Any Cost | 11 | completed | 16704.8 | 16793.6 | 88.8 |
| 4741 | Breakout | 11 | completed | 16794.3 | 16933.5 | 139.2 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 16972.2 | 17145.6 | 173.4 |
| 4743 | Fiery Vengeance | 11 | completed | 17166.5 | 17321.0 | 154.5 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 17357.1 | 17483.7 | 126.6 |
| 7617 | Rockridge Rascals | 11 | completed | 17484.9 | 17569.6 | 84.6 |
| 7618 | Small But Effective | 11 | completed | 17570.2 | 17574.9 | 4.7 |
| 7627 | Cat Burglary | 11 | completed | 17575.6 | 17634.4 | 58.8 |
| 8842 | Invading Arachnids | 11 | completed | 17635.6 | 17766.4 | 130.7 |
| 8853 | Silk Prison | 11 | completed | 17767.2 | 17858.2 | 91.0 |
| 8816 | Unwinding Webs | 11 | completed | 17882.5 | 17982.9 | 100.4 |
| 8825 | Popping Spiders | 11 | completed | 17984.2 | 18000.5 | 16.3 |
| 6995 | Primal Extraction | 12 | accepted | 18027.2 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 18029.6 | 18149.6 | 120.0 |
| 6962 | A Caring Nurturer | 12 | completed | 18159.0 | 18196.6 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 18197.3 | 18221.2 | 23.9 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 18425.4 | 18491.8 | 66.4 |
| 4978 | Coming in Hot! | 12 | completed | 18498.2 | 18544.7 | 46.5 |
| 4856 | The Best Offense | 12 | completed | 18545.4 | 19054.9 | 509.4 |
| 4842 | Power Surge | 12 | completed | 19056.2 | 19150.8 | 94.6 |
| 5465 | Shields Up | 12 | completed | 19151.5 | 19288.4 | 137.0 |
| 4989 | Clear a Path to Belle | 12 | completed | 19297.6 | 19447.2 | 149.5 |
| 5469 | Scientific Sampling | 12 | completed | 19447.8 | 19735.4 | 287.6 |
| 4826 | Power Struggle  | 12 | completed | 19736.2 | 19768.5 | 32.4 |
| 4984 | Death from Above | 12 | completed | 19791.0 | 19841.8 | 50.8 |
| 7635 | Augmentation Case Study | 12 | completed | 19868.6 | 20048.0 | 179.4 |
| 4987 | Spawned Out | 12 | completed | 20048.7 | 20522.0 | 473.2 |
| 5318 | Grafted Gronyx | 12 | completed | 20523.1 | 20891.9 | 368.8 |
| 4825 | Closing the Circuit | 12 | completed | 20923.6 | 21058.4 | 134.8 |
| 4982 | Following Orders | 12 | completed | 21060.0 | 21118.3 | 58.3 |
| 8986 | A Dangerous Discovery | 13 | completed | 21119.0 | 21340.8 | 221.9 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 21350.3 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 21358.2 | 21393.9 | 35.8 |
| 7064 | Desperate Times | 13 | completed | 21427.4 | 21479.4 | 52.0 |
| 6897 | Decontamination | 13 | completed | 21480.1 | 21520.8 | 40.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 21542.9 | 21638.5 | 95.6 |
| 6899 | Ring of Fire | 13 | completed | 21639.3 | 21794.1 | 154.7 |
| 6900 | Ravenous Dusk | 13 | completed | 21794.8 | 21799.4 | 4.6 |
| 6901 | The Reaper's Harvest | 13 | completed | 21800.1 | 21821.4 | 21.3 |
| 8750 | To the City of Thayd | 13 | completed | 21843.3 | 21978.1 | 134.8 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 22003.4 | 22014.5 | 11.1 |
| 6905 | Vital Recovery | 13 | completed | 22015.9 | 22262.7 | 246.8 |
| 6902 | Ravenous Reaping | 13 | completed | 22270.1 | 22590.6 | 320.5 |
| 6903 | Sparks | 13 | completed | 22601.0 | 22707.9 | 106.8 |
| 6904 | Tinder | 13 | achieved | 22708.6 |  |  |
| 9136 | Loftite Crystal Skull | 13 | completed | 22850.9 | 22863.0 | 12.1 |
| 4853 | Last One In, Shut the Door  | 13 | completed | 22865.1 | 22943.0 | 77.9 |
| 4899 | Confronting the Caretaker | 13 | completed | 22943.7 | 22945.8 | 2.1 |
| 4828 | Breaching Security | 13 | achieved | 22946.5 |  |  |
| 5261 | Caged Science | 13 | achieved | 22989.0 |  |  |
| 4814 | Keeping the Lights On | 14 | completed | 23035.1 | 23395.7 | 360.6 |
| 4876 | Migrant Mootation | 14 | completed | 23396.5 | 23665.0 | 268.5 |
| 4760 | The Medical Station | 14 | completed | 23676.1 | 23691.0 | 14.9 |
| 5182 | Dominion Crash Data | 14 | completed | 23713.1 | 24013.5 | 300.5 |
| 5101 | A Sticky Situation | 14 | completed | 24032.8 | 24178.8 | 146.0 |
| 5187 | Ammunition Reloaded! | 14 | completed | 24182.7 | 24792.0 | 609.4 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 24862.5 | 24863.1 | 0.6 |
| 5014 | The Focus of Air | 14 | completed | 24869.1 | 24893.4 | 24.4 |
| 5183 | Out on a Whim | 14 | completed | 24894.1 | 25284.6 | 390.5 |
| 9083 | Chromatic Magnificence | 14 | accepted | 25320.1 |  |  |
| 5181 | Exile Express | 14 | completed | 25676.8 | 25781.7 | 104.9 |
| 9459 | Venture into Galeras! | 14 | completed | 25786.0 | 25800.1 | 14.0 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 25819.9 | 26046.6 | 226.7 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 26047.3 | 26236.4 | 189.1 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | achieved | 26237.1 |  |  |
| 9160 | Housing of the Future | 14 | achieved | 26434.2 |  |  |
| 9093 | Talon of Osiric | 14 | completed | 26468.0 | 26475.2 | 7.1 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 26533.7 | 26534.3 | 0.6 |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |
| 4944 | Unlikely Heroes | 14 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 8804 The Arboretum | the objective didn't advance in three tries | {:zone, 1477}; objective text: "Gain access to Exo-Lab 71"; progress 0/1 after 3 attempts (5 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1513 (type 0, object 245) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1514 (type 0, object 246) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1515 (type 0, object 248) not completed |  |
| turn_in_refused | 1 | 6671 A Fiery Escape | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (188 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| turn_in_refused | 1 | 6620 Predators and Prey | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 1/5 after 3 attempts (0 s last) |  |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | activate [13306]; objective text: "Enter the Skull's Eye Escape Pod"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4784 The Justice Assembly | the objective didn't advance in three tries | activate [17559, 17560, 17558]; objective text: "Defend $(creature=21348)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| turn_in_refused | 1 | 3927 The War On Slush | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 2 slots, 1 free; bags: 28041x1/f15/q3/- 40203x1/f15/q3/- 76408x1/f15/q3/- 28056x1/f15/q3/- 19064x1/f15/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 54678x1/f15/q4/- 89462x1/f1/q3/- 28053x1/f15/q3/- 7233x1/f24/q2/P 28076x1/f15/q |  |
| turn_in_refused | 1 | 6904 Tinder | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28041x1/f15/q3/- 40203x1/f15/q3/- 76408x1/f15/q3/- 28056x1/f15/q3/- 19064x1/f15/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 54678x1/f15/q4/- 89462x1/f1/q3/- 28053x1/f15/q3/- 7233x1/f24/q2/P 28076x1/f15/q |  |
| turn_in_refused | 1 | 4828 Breaching Security | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28041x1/f15/q3/- 40203x1/f15/q3/- 76408x1/f15/q3/- 28056x1/f15/q3/- 19064x1/f15/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 54678x1/f15/q4/- 89462x1/f1/q3/- 28053x1/f15/q3/- 7233x1/f24/q2/P 28076x1/f15/q |  |
| turn_in_refused | 1 | 5261 Caged Science | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28041x1/f15/q3/- 40203x1/f15/q3/- 76408x1/f15/q3/- 28056x1/f15/q3/- 19064x1/f15/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 54678x1/f15/q4/- 89462x1/f1/q3/- 28053x1/f15/q3/- 7233x1/f24/q2/P 28076x1/f15/q |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| accept_refused | 1 | 4944 Unlikely Heroes | the server didn't accept the quest | no ServerQuestStateChange Accepted from Sergeant Renzig (19263) |  |
| objective_stuck | 1 | 9083 Chromatic Magnificence | the objective didn't advance in three tries | activate [53310]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (122 s last) |  |
| turn_in_refused | 1 | 9900 Thayd Tour: Gate to Galeras | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28041x1/f15/q3/- 40203x1/f15/q3/- 76408x1/f15/q3/- 28056x1/f15/q3/- 19064x1/f15/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 54678x1/f15/q4/- 89462x1/f1/q3/- 28053x1/f15/q3/- 7233x1/f24/q2/P 28076x1/f15/q |  |
| turn_in_refused | 1 | 9160 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28041x1/f15/q3/- 40203x1/f15/q3/- 76408x1/f15/q3/- 28056x1/f15/q3/- 19064x1/f15/q3/- 76527x1/f15/q3/- 27898x1/f15/q3/- 54678x1/f15/q4/- 89462x1/f1/q3/- 28053x1/f15/q3/- 7233x1/f24/q2/P 28076x1/f15/q |  |

## Counters

- action_set_in_combat: 3
- action_set_updates: 10
- activations: 454
- amps_taken: 11
- attackers_cleared: 153
- bags_equipped: 0
- bags_full: 501
- cast_refused_0x33: 318
- cast_refused_0xA6: 2
- cast_refused_0xB6: 515
- cast_refused_0xD: 8
- cast_refused_0xF: 14
- casts: 7069
- client_packets_received: 509835
- combat_log_entries: 25908
- creatures_avoided: 3
- csi_answered: 36
- deaths: 31
- doors: 2
- equipped_upgrades: 20
- events_finished: 1
- events_joined: 1
- fight_notes: 40
- fight_seconds: 7852
- fight_secs_died: 80
- fight_secs_futile: 897
- fight_secs_killed: 6700
- fight_secs_timeout: 120
- fight_secs_unproven: 55
- fights_died: 12
- fights_futile: 57
- fights_killed: 434
- fights_timeout: 2
- fights_unfinished: 76
- fights_unproven: 5
- group_quests_skipped: 10
- heals_cast: 577
- holdouts_ended: 9
- holocrypt_wakes: 14
- item_uses: 11
- items_discarded: 236
- items_sold: 82
- junk_deleted: 192
- kills: 434
- loot_granted: 924
- loot_offered: 931
- metres_straight: 117886.00396135225
- metres_walked: 117451.207578956
- objective_attempts: 348
- path_missions_tried: 3
- position_resyncs: 10
- quest_abilities_granted: 22
- quest_abilities_removed: 13
- quest_ability_casts: 53
- quests_completed: 157
- repairs: 6
- repairs_refused: 1
- rest_heals: 123
- retreats: 7
- server_warnings_by_tag: {'Ability': 3, 'Challenge': 27, 'MoveCheck': 4, 'Quest': 13, 'Repair': 1, 'Terrain': 1, 'ZoneChange': 34}
- shields_cast: 81
- spell_cast_notes: 29
- spells_started: 31166
- taxi_flights: 4
- taxi_gate_other_world: 8
- taxi_no_margin: 18
- taxi_no_no_node_near_target: 299
- taxi_no_no_unlocked_nodes: 46
- taxi_no_no_vendor_in_reach: 308
- taxi_notes: 80
- taxi_s: 501
- teleports: 87
- time_combat_s: 8759
- time_dialog_s: 308
- time_housekeeping_s: 69
- time_loot_s: 360
- time_overhead_s: 1536
- time_pump_s: 26146
- time_recover_s: 1578
- time_side_s: 74
- time_stuck_s: 1181
- time_travel_s: 12347
- time_using_s: 1502
- training_room_entries: 2
- travel_calls: 683
- turn_in_room_made: 17
- units_credited: 395
- units_missed: 20
- vacuums: 426
- xp_kill: 34219
- xp_kill_events: 472
- xp_other: 1358
- xp_quest: 64267
- xp_rest_bonus: 0
- zone_changes: 367
