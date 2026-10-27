# Day one: medic (Exile, mordesh), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `b3095e60` |
| Race | mordesh |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 20412.4 s (budget 28800 s) |
| Quests | 162 completed of 174 attempted |
| Deaths | 15 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_FACTION=exile DAY_ONE_RACE=mordesh DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.8 |
| 4 | 1486.7 |
| 5 | 2442.6 |
| 6 | 3263.9 |
| 7 | 5298.8 |
| 8 | 6704.6 |
| 9 | 8017.9 |
| 10 | 9724.2 |
| 11 | 11479.4 |
| 12 | 12844.4 |
| 13 | 14507.8 |
| 14 | 16812.1 |
| 15 | 20411.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6296 | Nature's Uprising | 3 | completed | 10.4 | 201.3 | 190.9 |
| 7499 | The Arboretum | 3 | accepted | 201.9 |  |  |
| 8978 | Trampled Under Hoof | 3 | completed | 285.3 | 285.9 | 0.6 |
| 10137 | Crazy Experiments | 3 | completed | 311.7 | 312.3 | 0.6 |
| 8970 | Perils of Alchemy | 3 | completed | 337.5 | 338.0 | 0.6 |
| 8977 | For the Glory of the Dominion | 5 | completed | 339.2 | 339.7 | 0.6 |
| 6680 | Nature's Nightlight | 6 | completed | 1610.1 | 1712.9 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 1757.8 | 1790.5 | 32.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1808.5 | 3895.7 | 2087.3 |
| 6679 | Flower Brigade | 6 | completed | 1904.0 | 2021.8 | 117.8 |
| 6674 | Catch and Release | 6 | completed | 2068.8 | 2149.0 | 80.3 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2163.6 | 2230.8 | 67.3 |
| 6671 | A Fiery Escape | 6 | completed | 2235.4 | 2330.5 | 95.1 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2331.1 | 2465.5 | 134.3 |
| 6672 | Greenbough Guardian | 6 | completed | 2466.4 | 2635.4 | 169.0 |
| 6673 | Firefighting | 6 | completed | 2636.0 | 2801.9 | 165.9 |
| 6805 | Journey to Woodhaven | 6 | completed | 2813.9 | 2964.5 | 150.6 |
| 6677 | Restoring the Balance | 6 | completed | 2965.7 | 3099.9 | 134.2 |
| 6678 | Dear to My Heart | 6 | completed | 3140.5 | 3152.6 | 12.1 |
| 4949 | Tree Hugger | 6 | completed | 3153.8 | 3159.4 | 5.6 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3165.3 | 3179.5 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 3180.1 | 3236.5 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 3237.1 | 3263.8 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3269.2 | 3307.6 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3315.3 | 3321.2 | 5.9 |
| 10073 | Support Training: Healing | 6 | accepted | 3324.8 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 3985.2 | 4105.7 | 120.5 |
| 5410 | Serve and Protect | 6 | completed | 4106.3 | 4121.2 | 14.9 |
| 3780 | Deadstar Annihilation | 6 | completed | 4121.8 | 4398.7 | 276.9 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 4421.9 | 4779.7 | 357.8 |
| 8953 | The Algoroc Accord | 6 | completed | 4789.1 | 4798.0 | 8.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 4805.8 | 4863.4 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 4879.1 | 4906.7 | 27.5 |
| 10043 | Support Training: Healing | 6 | completed | 4911.4 | 4938.1 | 26.6 |
| 5317 | An Eye for the Color | 6 | completed | 4955.9 | 4970.5 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 5012.7 | 5073.0 | 60.3 |
| 4519 | Protostar SOS | 7 | completed | 5104.4 | 5162.3 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 5162.9 | 5216.4 | 53.4 |
| 4528 | Bots Can't Swim | 7 | completed | 5217.1 | 5298.8 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 5299.5 | 5369.5 | 70.0 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 5373.1 | 5504.6 | 131.5 |
| 4536 | Yeti Extermination | 7 | completed | 5505.4 | 5604.7 | 99.3 |
| 4946 | Dragged Off.... | 7 | completed | 5613.5 | 5696.0 | 82.4 |
| 3792 | Trapped | 7 | completed | 5697.2 | 5730.2 | 33.0 |
| 4951 | Weapons of War | 7 | completed | 5736.0 | 5816.5 | 80.6 |
| 6619 | The Watcher's Way | 7 | completed | 5817.8 | 5906.9 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 5907.5 | 5996.8 | 89.3 |
| 6620 | Predators and Prey | 7 | completed | 5997.4 | 6373.2 | 375.9 |
| 6621 | Tools of the Trade | 7 | completed | 6378.0 | 6432.4 | 54.4 |
| 6625 | Flush the Ambush | 7 | completed | 6454.6 | 6638.2 | 183.6 |
| 6624 | Composing a Toxoid | 7 | completed | 6638.8 | 6759.0 | 120.2 |
| 6623 | Stitched Together | 7 | completed | 6762.1 | 6799.6 | 37.5 |
| 6628 | A Heralded Horn | 7 | completed | 6861.7 | 7002.2 | 140.5 |
| 6629 | Watcher's Warning | 7 | completed | 7002.8 | 7133.1 | 130.2 |
| 9025 | An Explorer's Delicacy | 7 | completed | 7161.5 | 7162.1 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 7164.1 | 7203.0 | 38.9 |
| 6797 | Tampered Signals | 8 | completed | 7207.2 | 7232.2 | 25.0 |
| 6622 | Preyfinder's Demise | 8 | completed | 7232.8 | 7239.5 | 6.7 |
| 6659 | A Visit to the Doctor | 8 | completed | 7265.7 | 7266.9 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 7267.5 | 7281.7 | 14.2 |
| 6661 | Moodie Necropsy | 8 | completed | 7282.3 | 7363.7 | 81.4 |
| 6662 | Grave Robbery | 8 | completed | 7364.3 | 7538.2 | 173.8 |
| 6663 | Relic Calling | 8 | completed | 7538.9 | 7652.3 | 113.4 |
| 6668 | Science Lesson | 8 | completed | 7659.0 | 7669.5 | 10.5 |
| 6666 | Bad Vibes | 8 | completed | 7672.1 | 7805.2 | 133.1 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 7819.4 | 7863.3 | 44.0 |
| 6667 | Moodoo Voodoo | 8 | completed | 7863.9 | 8112.6 | 248.7 |
| 4971 | Marooned | 8 | completed | 8168.5 | 8181.5 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 8300.2 | 8403.8 | 103.6 |
| 4952 | DRED Reckoning | 8 | completed | 8404.4 | 8480.9 | 76.5 |
| 3785 | Unwelcome Guests | 8 | completed | 8481.5 | 8558.9 | 77.4 |
| 3765 | He's the Brains | 8 | completed | 8559.5 | 8712.1 | 152.5 |
| 3766 | They're Back! | 8 | completed | 8712.8 | 8776.4 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 8777.0 | 8845.9 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 8866.6 | 8933.2 | 66.6 |
| 4538 | Expensive Diet | 8 | completed | 8962.2 | 9047.7 | 85.6 |
| 3770 | Finish Him! | 8 | accepted | 9087.4 |  |  |
| 3771 | Disturbing Data | 8 | completed | 9166.3 | 9274.9 | 108.7 |
| 4714 | Miner Savior | 9 | completed | 9304.4 | 9362.3 | 57.9 |
| 5024 | Rotten Roan | 9 | completed | 9378.8 | 9437.5 | 58.7 |
| 3912 | Roan Killers | 9 | completed | 9438.2 | 9711.0 | 272.8 |
| 4764 | A Noble Deed | 9 | completed | 9718.0 | 9724.2 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 9725.0 | 9731.2 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 9731.9 | 9736.2 | 4.3 |
| 4784 | The Justice Assembly | 9 | accepted | 9736.8 |  |  |
| 4109 | Stop the Drilling | 9 | completed | 9773.0 | 9834.3 | 61.3 |
| 7022 | Herbal Remedy | 9 | completed | 10060.9 | 10209.2 | 148.2 |
| 7357 | Trials of a Matria | 9 | completed | 10223.1 | 10235.1 | 12.0 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 10235.8 | 10331.2 | 95.5 |
| 7024 | Sylvan Test of Courage | 9 | completed | 10331.9 | 10381.7 | 49.8 |
| 7025 | Sylvan Test of Heart | 9 | completed | 10382.3 | 10477.8 | 95.5 |
| 8759 | Crowning Ceremony | 9 | completed | 10492.4 | 10507.1 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 10508.4 | 10553.4 | 45.0 |
| 6999 | Hijunga Defenses | 9 | completed | 10554.0 | 10741.9 | 187.8 |
| 7000 | Rowsdower at Stake | 9 | completed | 10742.5 | 10859.9 | 117.4 |
| 7002 | Breaking Free | 9 | completed | 10872.8 | 10989.5 | 116.7 |
| 7055 | Wayfarer's Passage | 9 | completed | 11033.2 | 11075.5 | 42.3 |
| 7003 | Swapping Troubles | 9 | completed | 11131.7 | 11207.4 | 75.7 |
| 7004 | Biting Back | 9 | completed | 11209.0 | 11343.0 | 134.0 |
| 7005 | Risky Riches | 9 | completed | 11368.3 | 11479.4 | 111.1 |
| 7006 | On to Sylvan Glade | 9 | completed | 11480.9 | 11488.7 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 11489.4 | 11502.9 | 13.5 |
| 6968 | Gather the Crew | 10 | completed | 11503.5 | 11558.0 | 54.4 |
| 6969 | Making Contact | 10 | accepted | 11558.7 |  |  |
| 8813 | In Memory | 10 | completed | 11607.2 | 11619.9 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 11661.6 | 11662.2 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 11681.0 | 11705.3 | 24.3 |
| 4723 | Thieving Skeech | 10 | completed | 11716.2 | 11828.6 | 112.4 |
| 3927 | The War On Slush | 10 | completed | 11878.4 | 11998.7 | 120.3 |
| 3925 | Slushed Away | 10 | completed | 11999.4 | 12165.9 | 166.5 |
| 8857 | Crushing the Crowes | 10 | completed | 12166.7 | 12167.3 | 0.6 |
| 4711 | Prohibition | 10 | completed | 12179.2 | 12263.5 | 84.3 |
| 4718 | Rummage for Clues | 10 | completed | 12276.0 | 12351.3 | 75.2 |
| 5408 | A Grim Inquisition | 11 | completed | 12352.5 | 12596.2 | 243.6 |
| 4737 | Freedom at Any Cost | 11 | completed | 12597.0 | 12664.0 | 67.0 |
| 4741 | Breakout | 11 | completed | 12664.7 | 12768.3 | 103.7 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 12788.1 | 12886.4 | 98.3 |
| 4743 | Fiery Vengeance | 11 | completed | 12907.4 | 13040.8 | 133.5 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 13076.9 | 13147.3 | 70.4 |
| 7617 | Rockridge Rascals | 11 | completed | 13148.6 | 13218.4 | 69.8 |
| 7618 | Small But Effective | 11 | completed | 13219.1 | 13223.9 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 13224.6 | 13283.6 | 59.0 |
| 8842 | Invading Arachnids | 11 | completed | 13284.9 | 13365.9 | 81.0 |
| 8853 | Silk Prison | 11 | completed | 13366.6 | 13457.7 | 91.1 |
| 8816 | Unwinding Webs | 11 | completed | 13482.0 | 13558.9 | 76.9 |
| 8825 | Popping Spiders | 11 | completed | 13560.2 | 13576.5 | 16.3 |
| 6995 | Primal Extraction | 12 | accepted | 13603.2 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 13605.6 | 13725.5 | 119.9 |
| 6962 | A Caring Nurturer | 12 | completed | 13734.8 | 13772.4 | 37.5 |
| 6963 | Indigenous Mapping | 12 | completed | 13773.1 | 13796.9 | 23.8 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 14001.0 | 14047.8 | 46.8 |
| 4978 | Coming in Hot! | 12 | completed | 14055.0 | 14101.5 | 46.5 |
| 4856 | The Best Offense | 12 | completed | 14102.2 | 14306.3 | 204.1 |
| 4842 | Power Surge | 12 | completed | 14307.7 | 14402.5 | 94.8 |
| 5465 | Shields Up | 12 | completed | 14403.2 | 14501.4 | 98.2 |
| 4989 | Clear a Path to Belle | 12 | completed | 14511.1 | 14588.8 | 77.7 |
| 5469 | Scientific Sampling | 12 | completed | 14589.6 | 14728.6 | 139.0 |
| 4826 | Power Struggle  | 12 | completed | 14729.3 | 14761.6 | 32.3 |
| 4984 | Death from Above | 12 | completed | 14784.0 | 14834.7 | 50.7 |
| 7635 | Augmentation Case Study | 12 | completed | 14861.4 | 14984.9 | 123.4 |
| 4987 | Spawned Out | 12 | accepted | 14986.7 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 16120.0 | 16341.4 | 221.4 |
| 4982 | Following Orders | 12 | completed | 16394.2 | 16455.9 | 61.7 |
| 8986 | A Dangerous Discovery | 13 | completed | 16456.8 | 16650.0 | 193.2 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 16659.6 | 16664.7 | 5.1 |
| 7118 | Helping Hamhorn | 13 | completed | 16690.8 | 16726.6 | 35.8 |
| 7064 | Desperate Times | 13 | completed | 16760.0 | 16812.1 | 52.1 |
| 6897 | Decontamination | 13 | completed | 16813.1 | 16853.8 | 40.7 |
| 6898 | On Chernobog's Trail | 13 | completed | 16875.9 | 16971.3 | 95.4 |
| 6899 | Ring of Fire | 13 | completed | 16972.0 | 17127.0 | 155.0 |
| 6900 | Ravenous Dusk | 13 | completed | 17127.7 | 17132.4 | 4.7 |
| 6901 | The Reaper's Harvest | 13 | completed | 17133.2 | 17154.5 | 21.3 |
| 8750 | To the City of Thayd | 13 | completed | 17176.3 | 17311.1 | 134.8 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 17336.4 | 17347.5 | 11.1 |
| 6905 | Vital Recovery | 13 | completed | 17348.8 | 17538.7 | 189.8 |
| 6902 | Ravenous Reaping | 13 | completed | 17545.9 | 17710.2 | 164.2 |
| 6903 | Sparks | 13 | completed | 17720.5 | 17827.7 | 107.3 |
| 6904 | Tinder | 13 | achieved | 17828.4 |  |  |
| 9136 | Loftite Crystal Skull | 13 | completed | 17970.8 | 17982.9 | 12.1 |
| 9160 | Housing of the Future | 14 | achieved | 18013.5 |  |  |
| 9083 | Chromatic Magnificence | 14 | accepted | 18066.5 |  |  |
| 5014 | The Focus of Air | 14 | completed | 18403.6 | 18427.3 | 23.7 |
| 5183 | Out on a Whim | 14 | completed | 18428.2 | 18540.4 | 112.3 |
| 9459 | Venture into Galeras! | 14 | completed | 18568.6 | 18582.2 | 13.7 |
| 5181 | Exile Express | 14 | completed | 18597.9 | 18702.6 | 104.7 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 18707.6 | 18934.4 | 226.8 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 18935.2 | 19123.5 | 188.3 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | achieved | 19124.3 |  |  |
| 5182 | Dominion Crash Data | 14 | completed | 19381.2 | 19714.9 | 333.7 |
| 4876 | Migrant Mootation | 14 | completed | 19724.8 | 19887.3 | 162.6 |
| 4760 | The Medical Station | 14 | completed | 19898.4 | 19913.2 | 14.8 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 19943.9 | 19944.5 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 20067.2 | 20272.0 | 204.8 |
| 5187 | Ammunition Reloaded! | 14 | achieved | 20297.1 |  |  |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 6665 | Vegging Out | 8 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |
| 4944 | Unlikely Heroes | 14 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 7499 The Arboretum | the objective didn't advance in three tries | {:zone, 1477}; objective text: "Gain access to Exo-Lab 71"; progress 0/1 after 3 attempts (5 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1513 (type 0, object 245) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1515 (type 0, object 248) not completed |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (187 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| accept_refused | 1 | 6665 Vegging Out | the server didn't accept the quest | no ServerQuestStateChange Accepted from Ashrynn Strongstem (30524) |  |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | activate [13306]; objective text: "Enter the Skull's Eye Escape Pod"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4784 The Justice Assembly | the objective didn't advance in three tries | activate [17559, 17560, 17558]; objective text: "Defend $(creature=21348)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 666/1000 after 3 attempts (188 s last) |  |
| turn_in_refused | 1 | 6904 Tinder | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28041x1/f15/q3/- 16319x1/f15/q3/- 27898x1/f15/q3/- 19064x1/f15/q3/- 28053x1/f15/q3/- 40203x1/f15/q3/- 28056x1/f15/q3/- 89456x1/f1/q3/- 28076x1/f15/q3/- 76408x1/f15/q3/- 89471x1/f1/q3/- 76580x1/f15/q |  |
| turn_in_refused | 1 | 9160 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28041x1/f15/q3/- 16319x1/f15/q3/- 27898x1/f15/q3/- 19064x1/f15/q3/- 28053x1/f15/q3/- 40203x1/f15/q3/- 28056x1/f15/q3/- 89456x1/f1/q3/- 28076x1/f15/q3/- 76408x1/f15/q3/- 89471x1/f1/q3/- 76580x1/f15/q |  |
| accept_refused | 1 | 4944 Unlikely Heroes | the server didn't accept the quest | no ServerQuestStateChange Accepted from Sergeant Renzig (19263) |  |
| objective_stuck | 1 | 9083 Chromatic Magnificence | the objective didn't advance in three tries | activate [53310]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (122 s last) |  |
| turn_in_refused | 1 | 9900 Thayd Tour: Gate to Galeras | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 28041x1/f15/q3/- 16319x1/f15/q3/- 27898x1/f15/q3/- 19064x1/f15/q3/- 28053x1/f15/q3/- 40203x1/f15/q3/- 28056x1/f15/q3/- 89456x1/f1/q3/- 28076x1/f15/q3/- 76408x1/f15/q3/- 89471x1/f1/q3/- 76580x1/f15/q |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_updates: 11
- activations: 342
- amps_taken: 12
- attackers_cleared: 129
- bags_equipped: 0
- bags_full: 298
- cast_refused_0x33: 626
- cast_refused_0xA6: 1
- cast_refused_0xA7: 252
- cast_refused_0xB6: 19
- cast_refused_0xD: 727
- cast_refused_0xF: 13
- casts: 4023
- client_packets_received: 510993
- combat_log_entries: 24890
- csi_answered: 34
- deaths: 15
- doors: 2
- equipped_upgrades: 22
- events_finished: 1
- events_joined: 1
- fight_notes: 20
- fight_seconds: 2882
- fight_secs_died: 25
- fight_secs_futile: 58
- fight_secs_killed: 2599
- fight_secs_timeout: 60
- fight_secs_unproven: 140
- fights_died: 2
- fights_futile: 5
- fights_killed: 449
- fights_timeout: 1
- fights_unfinished: 20
- fights_unproven: 12
- group_quests_skipped: 10
- heals_cast: 373
- holdouts_ended: 8
- holocrypt_wakes: 6
- item_uses: 10
- items_discarded: 242
- items_sold: 65
- junk_deleted: 194
- kills: 449
- loot_granted: 980
- loot_offered: 1000
- metres_straight: 117894.81909120422
- metres_walked: 117761.03055532536
- move_corrections: 1
- objective_attempts: 318
- path_missions_completed: 1
- path_missions_tried: 3
- position_resyncs: 14
- quest_abilities_granted: 16
- quest_abilities_removed: 16
- quest_ability_casts: 55
- quests_completed: 162
- repairs: 3
- repairs_refused: 1
- rest_heals: 56
- retreats: 4
- server_warnings_by_tag: {'Challenge': 28, 'MoveCheck': 3, 'Quest': 5, 'Repair': 1, 'Terrain': 1, 'ZoneChange': 34, 'ZoneMap': 2}
- spell_cast_notes: 31
- spells_started: 35345
- taxi_flights: 5
- taxi_gate_other_world: 8
- taxi_no_margin: 19
- taxi_no_no_node_near_target: 302
- taxi_no_no_unlocked_nodes: 48
- taxi_no_no_vendor_in_reach: 310
- taxi_notes: 80
- taxi_s: 571
- teleports: 81
- time_combat_s: 3713
- time_dialog_s: 262
- time_housekeeping_s: 66
- time_loot_s: 385
- time_overhead_s: 1457
- time_pump_s: 20085
- time_recover_s: 628
- time_side_s: 111
- time_stuck_s: 1810
- time_travel_s: 12628
- time_using_s: 1161
- training_room_entries: 2
- travel_calls: 692
- turn_in_room_made: 10
- units_credited: 374
- units_missed: 19
- vacuums: 457
- xp_kill: 36134
- xp_kill_events: 527
- xp_other: 4627
- xp_quest: 61119
- xp_rest_bonus: 0
- zone_changes: 342
