# Day one: engineer (Exile, aurin), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `b3095e60` |
| Race | aurin |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 24374.0 s (budget 28800 s) |
| Quests | 163 completed of 181 attempted |
| Deaths | 27 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_FACTION=exile DAY_ONE_RACE=aurin DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.6 |
| 4 | 1537.4 |
| 5 | 2396.4 |
| 6 | 3622.0 |
| 7 | 5145.6 |
| 8 | 6856.7 |
| 9 | 8363.0 |
| 10 | 10628.1 |
| 11 | 12517.1 |
| 12 | 14822.1 |
| 13 | 17165.1 |
| 14 | 20175.5 |
| 15 | 24373.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6296 | Nature's Uprising | 3 | completed | 10.2 | 185.2 | 175.0 |
| 8804 | The Arboretum | 3 | accepted | 185.8 |  |  |
| 8978 | Trampled Under Hoof | 3 | completed | 269.2 | 269.7 | 0.6 |
| 10137 | Crazy Experiments | 3 | completed | 295.6 | 296.1 | 0.6 |
| 8970 | Perils of Alchemy | 3 | completed | 321.3 | 321.9 | 0.6 |
| 8977 | For the Glory of the Dominion | 5 | completed | 323.1 | 323.7 | 0.6 |
| 6680 | Nature's Nightlight | 6 | completed | 1542.5 | 1645.2 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 1690.2 | 1722.9 | 32.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1740.8 | 3918.4 | 2177.6 |
| 6679 | Flower Brigade | 6 | completed | 1836.4 | 2067.6 | 231.3 |
| 6674 | Catch and Release | 6 | completed | 2114.6 | 2207.1 | 92.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2221.6 | 2294.8 | 73.3 |
| 6671 | A Fiery Escape | 6 | completed | 2299.5 | 2396.4 | 97.0 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2416.2 | 2604.2 | 188.1 |
| 6672 | Greenbough Guardian | 6 | completed | 2604.8 | 2940.2 | 335.4 |
| 6673 | Firefighting | 6 | completed | 2940.8 | 3117.7 | 176.8 |
| 6805 | Journey to Woodhaven | 6 | completed | 3118.4 | 3269.0 | 150.6 |
| 6677 | Restoring the Balance | 6 | completed | 3270.2 | 3423.4 | 153.2 |
| 6678 | Dear to My Heart | 6 | completed | 3464.0 | 3521.8 | 57.8 |
| 4949 | Tree Hugger | 6 | completed | 3523.0 | 3543.6 | 20.6 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3549.5 | 3563.7 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 3564.3 | 3622.0 | 57.8 |
| 3777 | By Leaps and Bounds | 6 | completed | 3622.6 | 3649.3 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3654.9 | 3693.2 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3701.0 | 3706.0 | 4.9 |
| 10037 | Support Training: Tanking | 6 | achieved | 3709.7 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 4007.9 | 4128.3 | 120.4 |
| 5410 | Serve and Protect | 6 | completed | 4128.9 | 4143.9 | 14.9 |
| 3780 | Deadstar Annihilation | 6 | completed | 4144.5 | 4343.8 | 199.3 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 4347.7 | 4672.2 | 324.4 |
| 8953 | The Algoroc Accord | 6 | completed | 4681.6 | 4690.4 | 8.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 4698.2 | 4755.8 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 4771.5 | 4799.1 | 27.5 |
| 10070 | Support Training: Tanking | 6 | completed | 4803.8 | 5011.4 | 207.6 |
| 5317 | An Eye for the Color | 6 | completed | 5029.2 | 5043.9 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 5086.0 | 5177.3 | 91.3 |
| 4519 | Protostar SOS | 7 | completed | 5208.9 | 5266.8 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 5267.4 | 5320.8 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 5321.4 | 5403.1 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 5403.7 | 5517.9 | 114.1 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 5521.4 | 5683.6 | 162.1 |
| 4536 | Yeti Extermination | 7 | completed | 5684.3 | 5802.2 | 117.8 |
| 4946 | Dragged Off.... | 7 | completed | 5811.0 | 5893.4 | 82.5 |
| 3792 | Trapped | 7 | completed | 5894.6 | 5983.1 | 88.4 |
| 4951 | Weapons of War | 7 | completed | 5988.9 | 6091.5 | 102.7 |
| 6619 | The Watcher's Way | 7 | completed | 6092.8 | 6181.8 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6182.4 | 6271.7 | 89.3 |
| 6620 | Predators and Prey | 7 | completed | 6272.3 | 6703.1 | 430.8 |
| 6621 | Tools of the Trade | 7 | completed | 6707.7 | 6856.5 | 148.8 |
| 6625 | Flush the Ambush | 7 | completed | 6897.9 | 7088.2 | 190.3 |
| 6624 | Composing a Toxoid | 7 | completed | 7088.8 | 7269.7 | 180.9 |
| 6623 | Stitched Together | 7 | completed | 7272.8 | 7324.5 | 51.8 |
| 6628 | A Heralded Horn | 7 | completed | 7385.9 | 7535.7 | 149.8 |
| 6629 | Watcher's Warning | 7 | completed | 7536.3 | 7698.2 | 161.9 |
| 9025 | An Explorer's Delicacy | 7 | completed | 7726.7 | 7727.2 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 7728.4 | 7779.6 | 51.2 |
| 6797 | Tampered Signals | 8 | completed | 7784.0 | 7820.9 | 36.9 |
| 6622 | Preyfinder's Demise | 8 | completed | 7821.5 | 7839.1 | 17.6 |
| 6659 | A Visit to the Doctor | 8 | completed | 7865.5 | 7866.6 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 7867.2 | 7881.5 | 14.2 |
| 6661 | Moodie Necropsy | 8 | completed | 7882.1 | 8003.7 | 121.7 |
| 6662 | Grave Robbery | 8 | completed | 8004.3 | 8219.4 | 215.1 |
| 6663 | Relic Calling | 8 | completed | 8220.1 | 8345.8 | 125.6 |
| 6668 | Science Lesson | 8 | completed | 8352.5 | 8363.0 | 10.5 |
| 6666 | Bad Vibes | 8 | completed | 8365.8 | 8516.4 | 150.7 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 8530.6 | 8578.8 | 48.2 |
| 6667 | Moodoo Voodoo | 8 | completed | 8579.4 | 8975.5 | 396.1 |
| 6665 | Vegging Out | 8 | completed | 8987.2 | 9102.9 | 115.8 |
| 4971 | Marooned | 8 | completed | 9104.3 | 9117.4 | 13.1 |
| 3786 | Technical Difficulties | 8 | completed | 9236.1 | 9363.9 | 127.8 |
| 4952 | DRED Reckoning | 8 | completed | 9364.5 | 9450.0 | 85.4 |
| 3785 | Unwelcome Guests | 8 | completed | 9450.6 | 9569.8 | 119.2 |
| 3765 | He's the Brains | 8 | completed | 9570.4 | 9754.7 | 184.3 |
| 3766 | They're Back! | 8 | completed | 9755.5 | 9819.0 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 9819.6 | 9888.5 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 9909.3 | 9980.8 | 71.5 |
| 4538 | Expensive Diet | 8 | completed | 10009.7 | 10125.3 | 115.6 |
| 3770 | Finish Him! | 8 | accepted | 10164.9 |  |  |
| 3771 | Disturbing Data | 8 | completed | 10252.8 | 10378.2 | 125.4 |
| 4714 | Miner Savior | 9 | completed | 10407.7 | 10553.0 | 145.3 |
| 5024 | Rotten Roan | 9 | completed | 10569.4 | 10628.1 | 58.7 |
| 3912 | Roan Killers | 9 | completed | 10628.9 | 10857.0 | 228.1 |
| 4764 | A Noble Deed | 9 | completed | 10864.2 | 10870.3 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 10871.0 | 10877.2 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 10877.9 | 10882.2 | 4.3 |
| 4784 | The Justice Assembly | 9 | accepted | 10882.9 |  |  |
| 4109 | Stop the Drilling | 9 | completed | 10924.1 | 11018.4 | 94.3 |
| 7022 | Herbal Remedy | 9 | completed | 11244.9 | 11393.2 | 148.2 |
| 7357 | Trials of a Matria | 9 | completed | 11407.1 | 11419.2 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 11419.9 | 11515.7 | 95.8 |
| 7024 | Sylvan Test of Courage | 9 | completed | 11516.3 | 11575.4 | 59.0 |
| 7025 | Sylvan Test of Heart | 9 | completed | 11576.0 | 11721.9 | 145.9 |
| 8759 | Crowning Ceremony | 9 | completed | 11755.9 | 11770.7 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 11772.0 | 11817.0 | 45.1 |
| 6999 | Hijunga Defenses | 9 | completed | 11817.7 | 12030.3 | 212.6 |
| 7000 | Rowsdower at Stake | 9 | completed | 12030.9 | 12148.3 | 117.4 |
| 7002 | Breaking Free | 9 | completed | 12161.3 | 12298.6 | 137.3 |
| 7055 | Wayfarer's Passage | 9 | completed | 12342.3 | 12384.6 | 42.3 |
| 7003 | Swapping Troubles | 9 | completed | 12440.7 | 12516.2 | 75.5 |
| 7004 | Biting Back | 9 | completed | 12517.9 | 12730.6 | 212.8 |
| 7005 | Risky Riches | 9 | completed | 12756.2 | 12885.6 | 129.4 |
| 7006 | On to Sylvan Glade | 9 | completed | 12886.8 | 12894.8 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 12895.5 | 12908.9 | 13.4 |
| 6968 | Gather the Crew | 10 | completed | 12909.6 | 12964.1 | 54.5 |
| 6969 | Making Contact | 10 | accepted | 12964.8 |  |  |
| 8813 | In Memory | 10 | completed | 13013.3 | 13026.0 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 13067.7 | 13068.3 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 13087.1 | 13150.9 | 63.8 |
| 4723 | Thieving Skeech | 10 | completed | 13161.8 | 13278.4 | 116.6 |
| 3927 | The War On Slush | 10 | achieved | 13325.9 |  |  |
| 4711 | Prohibition | 10 | completed | 13500.7 | 13606.4 | 105.8 |
| 3925 | Slushed Away | 10 | completed | 13607.9 | 13969.3 | 361.3 |
| 8857 | Crushing the Crowes | 10 | completed | 13970.1 | 13970.7 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 13983.2 | 14112.5 | 129.2 |
| 5408 | A Grim Inquisition | 11 | completed | 14113.8 | 14648.8 | 535.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 14649.9 | 14735.2 | 85.3 |
| 4741 | Breakout | 11 | completed | 14735.9 | 15009.3 | 273.4 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 15030.1 | 15175.8 | 145.7 |
| 4743 | Fiery Vengeance | 11 | completed | 15197.1 | 15304.7 | 107.6 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 15340.8 | 15442.8 | 102.1 |
| 7617 | Rockridge Rascals | 11 | completed | 15444.1 | 15525.1 | 81.0 |
| 7618 | Small But Effective | 11 | completed | 15525.9 | 15530.7 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 15531.4 | 15590.4 | 59.0 |
| 8842 | Invading Arachnids | 11 | completed | 15591.8 | 15709.4 | 117.6 |
| 8853 | Silk Prison | 11 | completed | 15710.1 | 15801.4 | 91.3 |
| 8816 | Unwinding Webs | 11 | completed | 15825.7 | 15924.0 | 98.2 |
| 8825 | Popping Spiders | 11 | completed | 15925.3 | 15941.6 | 16.3 |
| 6995 | Primal Extraction | 12 | accepted | 15968.2 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 15970.6 | 16090.5 | 119.9 |
| 6962 | A Caring Nurturer | 12 | completed | 16099.9 | 16137.6 | 37.7 |
| 6963 | Indigenous Mapping | 12 | completed | 16138.3 | 16162.5 | 24.1 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 16366.7 | 16451.5 | 84.8 |
| 4978 | Coming in Hot! | 12 | completed | 16478.0 | 16524.7 | 46.7 |
| 4856 | The Best Offense | 12 | completed | 16544.6 | 17165.1 | 620.5 |
| 4842 | Power Surge | 12 | completed | 17166.6 | 17261.3 | 94.7 |
| 5465 | Shields Up | 12 | completed | 17262.0 | 17378.9 | 116.9 |
| 4989 | Clear a Path to Belle | 12 | completed | 17388.1 | 17498.5 | 110.4 |
| 5469 | Scientific Sampling | 12 | completed | 17499.2 | 17749.3 | 250.2 |
| 4826 | Power Struggle  | 12 | completed | 17750.0 | 17782.3 | 32.3 |
| 7635 | Augmentation Case Study | 12 | completed | 17846.2 | 18008.7 | 162.5 |
| 4987 | Spawned Out | 12 | completed | 18009.4 | 18676.6 | 667.2 |
| 5318 | Grafted Gronyx | 12 | achieved | 18677.8 |  |  |
| 8986 | A Dangerous Discovery | 13 | completed | 19143.8 | 19331.6 | 187.8 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 19341.1 |  |  |
| 7118 | Helping Hamhorn | 13 | completed | 19349.1 | 19384.8 | 35.7 |
| 7064 | Desperate Times | 13 | completed | 19418.2 | 19470.1 | 51.9 |
| 6897 | Decontamination | 13 | achieved | 19470.8 |  |  |
| 6905 | Vital Recovery | 13 | completed | 19518.3 | 19756.8 | 238.4 |
| 6903 | Sparks | 13 | completed | 19765.3 | 19872.1 | 106.8 |
| 6904 | Tinder | 13 | achieved | 19872.8 |  |  |
| 9137 | Eldan Prismatic Lens | 13 | completed | 20015.5 | 20026.7 | 11.1 |
| 9136 | Loftite Crystal Skull | 13 | completed | 20028.8 | 20040.9 | 12.1 |
| 5101 | A Sticky Situation | 14 | completed | 20096.6 | 20255.7 | 159.1 |
| 5187 | Ammunition Reloaded! | 14 | completed | 20259.6 | 20728.0 | 468.5 |
| 5182 | Dominion Crash Data | 14 | completed | 20823.4 | 21064.5 | 241.1 |
| 4876 | Migrant Mootation | 14 | completed | 21074.6 | 21323.1 | 248.5 |
| 4760 | The Medical Station | 14 | completed | 21334.1 | 21349.0 | 14.9 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 21379.6 | 21380.2 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 21405.8 | 21717.4 | 311.6 |
| 5014 | The Focus of Air | 14 | completed | 21762.4 | 21786.8 | 24.4 |
| 5183 | Out on a Whim | 14 | completed | 21787.6 | 21899.6 | 112.0 |
| 9083 | Chromatic Magnificence | 14 | accepted | 21934.9 |  |  |
| 5181 | Exile Express | 14 | completed | 22291.6 | 22396.5 | 104.9 |
| 9459 | Venture into Galeras! | 14 | completed | 22400.7 | 22414.7 | 14.0 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 22434.5 | 22661.9 | 227.4 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 22662.6 | 22851.7 | 189.0 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | achieved | 22852.4 |  |  |
| 9160 | Housing of the Future | 14 | achieved | 23049.4 |  |  |
| 9093 | Talon of Osiric | 14 | completed | 23083.2 | 23090.4 | 7.2 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 23148.8 | 23149.4 | 0.6 |
| 4745 | Chemical Warfare | 15 | achieved | 23196.4 |  |  |
| 4816 | Last Moments | 15 | completed | 23278.1 | 23334.1 | 56.0 |
| 5207 | Evacuate Tempest Refuge | 15 | completed | 23336.4 | 23368.5 | 32.1 |
| 5124 | Beyond the Barricades | 15 | completed | 23369.2 | 23470.0 | 100.8 |
| 4753 | Defense Breach | 15 | completed | 23470.8 | 23630.2 | 159.5 |
| 4926 | Calling the Arkship | 15 | achieved | 23631.0 |  |  |
| 4756 | Sabotage | 15 | completed | 23693.8 | 24033.1 | 339.3 |
| 4961 | Double Trouble | 15 | achieved | 24033.9 |  |  |
| 4758 | Target This | 15 | achieved | 24136.3 |  |  |
| 5205 | Secret Plans: Project Groundswell | 15 | completed | 24211.0 | 24211.6 | 0.6 |
| 4980 | In Memoriam | 15 | completed | 24246.0 | 24373.6 | 127.6 |
| 4982 | Following Orders | 12 | offered |  |  |  |
| 4984 | Death from Above | 12 | offered |  |  |  |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 4825 | Closing the Circuit | 12 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |
| 4944 | Unlikely Heroes | 14 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 8804 The Arboretum | the objective didn't advance in three tries | {:zone, 1477}; objective text: "Gain access to Exo-Lab 71"; progress 0/1 after 3 attempts (5 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1513 (type 0, object 245) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1515 (type 0, object 248) not completed |  |
| no_receiver | 1 | 10037 Support Training: Tanking | no receiver spawned in the worlds played | receivers [70963] ("M.A.C.") have no spawn in any world played ([990, 51]) and the quest can't be turned in by communicator | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | activate [13306]; objective text: "Enter the Skull's Eye Escape Pod"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4784 The Justice Assembly | the objective didn't advance in three tries | activate [17559, 17560, 17558]; objective text: "Defend $(creature=21348)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| turn_in_refused | 1 | 3927 The War On Slush | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| accept_refused | 1 | 4984 Death from Above | the server didn't accept the quest | no ServerQuestStateChange Accepted from Mercenary Terek (19340) |  |
| turn_in_refused | 1 | 5318 Grafted Gronyx | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 89422x1/f1/q3/- 40203x1/f15/q3/- 27898x1/f15/q3/- 16319x1/f15/q3/- 76527x1/f15/q3/- 76408x1/f15/q3/- 54678x1/f15/q4/- 89434x1/f1/q3/- 89442x1/f1/q3/- 19064x1/f15/q3/- 89668x1/f1/q4/ |  |
| accept_refused | 1 | 4825 Closing the Circuit | the server didn't accept the quest | no ServerQuestStateChange Accepted from Bolt (23449) |  |
| accept_refused | 1 | 4982 Following Orders | the server didn't accept the quest | no ServerQuestStateChange Accepted from Fallen Mercenary (19307) |  |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 2 slots, 0 free; bags: 28053x1/f15/q3/- 89422x1/f1/q3/- 40203x1/f15/q3/- 27898x1/f15/q3/- 16319x1/f15/q3/- 76527x1/f15/q3/- 76408x1/f15/q3/- 54678x1/f15/q4/- 89434x1/f1/q3/- 89442x1/f1/q3/- 19064x1/f15/q3/- 89668x1/f1/q4/ |  |
| turn_in_refused | 1 | 6897 Decontamination | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 89422x1/f1/q3/- 40203x1/f15/q3/- 27898x1/f15/q3/- 16319x1/f15/q3/- 76527x1/f15/q3/- 76408x1/f15/q3/- 54678x1/f15/q4/- 89434x1/f1/q3/- 89442x1/f1/q3/- 19064x1/f15/q3/- 89668x1/f1/q4/ |  |
| turn_in_refused | 1 | 6904 Tinder | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 89422x1/f1/q3/- 40203x1/f15/q3/- 27898x1/f15/q3/- 16319x1/f15/q3/- 76527x1/f15/q3/- 76408x1/f15/q3/- 54678x1/f15/q4/- 89434x1/f1/q3/- 89442x1/f1/q3/- 19064x1/f15/q3/- 89668x1/f1/q4/ |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| accept_refused | 1 | 4944 Unlikely Heroes | the server didn't accept the quest | no ServerQuestStateChange Accepted from Sergeant Renzig (19263) |  |
| objective_stuck | 1 | 9083 Chromatic Magnificence | the objective didn't advance in three tries | activate [53310]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (122 s last) |  |
| turn_in_refused | 1 | 9900 Thayd Tour: Gate to Galeras | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 89422x1/f1/q3/- 40203x1/f15/q3/- 27898x1/f15/q3/- 16319x1/f15/q3/- 76527x1/f15/q3/- 76408x1/f15/q3/- 54678x1/f15/q4/- 89434x1/f1/q3/- 89442x1/f1/q3/- 19064x1/f15/q3/- 89668x1/f1/q4/ |  |
| turn_in_refused | 1 | 9160 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 89422x1/f1/q3/- 40203x1/f15/q3/- 27898x1/f15/q3/- 16319x1/f15/q3/- 76527x1/f15/q3/- 76408x1/f15/q3/- 54678x1/f15/q4/- 89434x1/f1/q3/- 89442x1/f1/q3/- 19064x1/f15/q3/- 89668x1/f1/q4/ |  |
| turn_in_refused | 1 | 4745 Chemical Warfare | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 89422x1/f1/q3/- 40203x1/f15/q3/- 27898x1/f15/q3/- 16319x1/f15/q3/- 76527x1/f15/q3/- 76408x1/f15/q3/- 54678x1/f15/q4/- 89434x1/f1/q3/- 89442x1/f1/q3/- 19064x1/f15/q3/- 89668x1/f1/q4/ |  |
| turn_in_refused | 1 | 4926 Calling the Arkship | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 89422x1/f1/q3/- 40203x1/f15/q3/- 27898x1/f15/q3/- 16319x1/f15/q3/- 76527x1/f15/q3/- 76408x1/f15/q3/- 54678x1/f15/q4/- 89434x1/f1/q3/- 89442x1/f1/q3/- 19064x1/f15/q3/- 89668x1/f1/q4/ |  |
| turn_in_refused | 1 | 4961 Double Trouble | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 89422x1/f1/q3/- 40203x1/f15/q3/- 27898x1/f15/q3/- 16319x1/f15/q3/- 76527x1/f15/q3/- 76408x1/f15/q3/- 54678x1/f15/q4/- 89434x1/f1/q3/- 89442x1/f1/q3/- 19064x1/f15/q3/- 89668x1/f1/q4/ |  |
| turn_in_refused | 1 | 4758 Target This | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28053x1/f15/q3/- 89422x1/f1/q3/- 40203x1/f15/q3/- 27898x1/f15/q3/- 16319x1/f15/q3/- 76527x1/f15/q3/- 76408x1/f15/q3/- 54678x1/f15/q4/- 89434x1/f1/q3/- 89442x1/f1/q3/- 19064x1/f15/q3/- 89668x1/f1/q4/ |  |

## Counters

- action_set_dead_retry: 2
- action_set_in_combat: 4
- action_set_updates: 10
- activations: 370
- amps_taken: 12
- attackers_cleared: 178
- bags_equipped: 0
- bags_full: 532
- cast_refused_0x11: 4
- cast_refused_0x33: 76
- cast_refused_0xD: 285
- cast_refused_0xF: 13
- casts: 5108
- client_packets_received: 660031
- combat_log_entries: 38811
- creatures_avoided: 1
- csi_answered: 36
- deaths: 27
- doors: 2
- equipped_upgrades: 18
- events_finished: 1
- events_joined: 1
- fight_notes: 23
- fight_seconds: 5704
- fight_secs_died: 113
- fight_secs_futile: 13
- fight_secs_goal: 22
- fight_secs_killed: 5196
- fight_secs_timeout: 360
- fights_died: 16
- fights_futile: 1
- fights_goal: 4
- fights_killed: 536
- fights_timeout: 6
- fights_unfinished: 27
- group_quests_skipped: 10
- holdouts_ended: 8
- holocrypt_wakes: 16
- item_uses: 8
- items_discarded: 215
- items_sold: 58
- junk_deleted: 169
- kills: 536
- loot_granted: 1105
- loot_offered: 1125
- metres_straight: 119077.30615987789
- metres_walked: 119353.5057326539
- move_corrections: 1
- objective_attempts: 341
- path_missions_completed: 1
- path_missions_tried: 3
- position_resyncs: 12
- quest_abilities_granted: 17
- quest_abilities_removed: 16
- quest_ability_casts: 63
- quests_completed: 163
- repairs: 6
- retreats: 3
- server_warnings_by_tag: {'Ability': 6, 'Challenge': 12, 'MoveCheck': 2, 'Quest': 7, 'Terrain': 1, 'ZoneChange': 33, 'ZoneMap': 2}
- spell_cast_notes: 39
- spells_started: 44133
- taxi_flights: 4
- taxi_gate_other_world: 8
- taxi_no_margin: 31
- taxi_no_no_node_near_target: 299
- taxi_no_no_unlocked_nodes: 41
- taxi_no_no_vendor_in_reach: 316
- taxi_notes: 80
- taxi_s: 514
- teleports: 88
- time_combat_s: 6003
- time_dialog_s: 225
- time_housekeeping_s: 63
- time_loot_s: 458
- time_overhead_s: 1591
- time_pump_s: 23942
- time_recover_s: 1735
- time_side_s: 112
- time_stuck_s: 998
- time_travel_s: 12910
- time_using_s: 1277
- training_room_entries: 2
- travel_calls: 699
- turn_in_room_made: 25
- units_credited: 408
- units_missed: 19
- vacuums: 535
- xp_kill: 38720
- xp_kill_events: 601
- xp_other: 1599
- xp_quest: 59783
- xp_rest_bonus: 0
- zone_changes: 368
