# Day one: engineer (Exile, mordesh), strict mode, 2026-10-26

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `0efc6045` |
| Race | mordesh |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 24614.3 s (budget 28800 s) |
| Quests | 154 completed of 166 attempted |
| Deaths | 27 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_FACTION=exile DAY_ONE_RACE=mordesh DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.9 |
| 4 | 1503.1 |
| 5 | 2575.5 |
| 6 | 3605.8 |
| 7 | 6013.1 |
| 8 | 8032.6 |
| 9 | 10347.6 |
| 10 | 12073.9 |
| 11 | 14134.3 |
| 12 | 16744.8 |
| 13 | 18621.2 |
| 14 | 21220.9 |
| 15 | 24613.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6296 | Nature's Uprising | 3 | completed | 12.5 | 188.3 | 175.8 |
| 7499 | The Arboretum | 3 | accepted | 188.8 |  |  |
| 8978 | Trampled Under Hoof | 3 | completed | 272.3 | 272.8 | 0.6 |
| 10137 | Crazy Experiments | 3 | completed | 298.7 | 299.2 | 0.6 |
| 8970 | Perils of Alchemy | 3 | completed | 324.4 | 325.0 | 0.6 |
| 8977 | For the Glory of the Dominion | 5 | completed | 326.2 | 326.7 | 0.6 |
| 6680 | Nature's Nightlight | 6 | completed | 1508.5 | 1611.2 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 1655.9 | 1688.6 | 32.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1706.6 | 3834.3 | 2127.7 |
| 6679 | Flower Brigade | 6 | completed | 1802.1 | 2097.4 | 295.3 |
| 6674 | Catch and Release | 6 | completed | 2144.2 | 2230.8 | 86.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2231.5 | 2318.2 | 86.7 |
| 6671 | A Fiery Escape | 6 | completed | 2322.8 | 2419.8 | 97.0 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2431.7 | 2616.7 | 185.0 |
| 6672 | Greenbough Guardian | 6 | completed | 2617.3 | 2846.7 | 229.4 |
| 6673 | Firefighting | 6 | completed | 2847.3 | 3056.7 | 209.3 |
| 6805 | Journey to Woodhaven | 6 | completed | 3068.5 | 3219.2 | 150.6 |
| 6677 | Restoring the Balance | 6 | completed | 3220.4 | 3373.7 | 153.3 |
| 6678 | Dear to My Heart | 6 | completed | 3414.3 | 3436.2 | 21.9 |
| 4949 | Tree Hugger | 6 | completed | 3437.5 | 3457.9 | 20.3 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3463.7 | 3477.9 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 3478.5 | 3535.0 | 56.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 3535.6 | 3562.3 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 3567.4 | 3605.8 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3613.5 | 3619.5 | 6.0 |
| 10037 | Support Training: Tanking | 6 | achieved | 3623.2 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 3923.8 | 4044.3 | 120.5 |
| 5410 | Serve and Protect | 6 | completed | 4044.9 | 4059.9 | 15.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 4060.5 | 4409.2 | 348.7 |
| 4520 | Tremor Ridge Kidnappings | 6 | accepted | 4413.1 |  |  |
| 10070 | Support Training: Tanking | 6 | completed | 5131.3 | 5342.4 | 211.2 |
| 8953 | The Algoroc Accord | 6 | completed | 5347.2 | 5356.6 | 9.4 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5364.4 | 5422.0 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5437.7 | 5465.3 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 5480.1 | 5494.8 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 5536.9 | 5692.0 | 155.1 |
| 4519 | Protostar SOS | 7 | completed | 5723.4 | 5781.3 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 5781.9 | 5835.4 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 5836.2 | 5917.9 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 5918.5 | 6034.5 | 116.1 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6038.1 | 6200.4 | 162.3 |
| 4536 | Yeti Extermination | 7 | completed | 6201.2 | 6338.5 | 137.4 |
| 4946 | Dragged Off.... | 7 | completed | 6347.4 | 6429.9 | 82.6 |
| 3792 | Trapped | 7 | completed | 6431.2 | 6545.0 | 113.8 |
| 4951 | Weapons of War | 7 | completed | 6550.8 | 6656.6 | 105.8 |
| 6619 | The Watcher's Way | 7 | completed | 6657.9 | 6747.0 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6747.6 | 6837.0 | 89.4 |
| 6620 | Predators and Prey | 7 | accepted | 6837.6 |  |  |
| 6621 | Tools of the Trade | 7 | completed | 7426.4 | 7505.4 | 78.9 |
| 6625 | Flush the Ambush | 7 | completed | 7527.6 | 7755.9 | 228.3 |
| 6624 | Composing a Toxoid | 7 | completed | 7756.5 | 7951.8 | 195.3 |
| 6623 | Stitched Together | 7 | completed | 7954.8 | 8027.8 | 73.0 |
| 6628 | A Heralded Horn | 7 | completed | 8089.0 | 8240.7 | 151.7 |
| 6629 | Watcher's Warning | 7 | completed | 8241.5 | 8409.5 | 168.0 |
| 9025 | An Explorer's Delicacy | 7 | completed | 8437.9 | 8438.5 | 0.6 |
| 6667 | Moodoo Voodoo | 8 | completed | 8439.8 | 8976.9 | 537.1 |
| 6666 | Bad Vibes | 8 | completed | 8992.2 | 9211.7 | 219.5 |
| 6668 | Science Lesson | 8 | completed | 9214.7 | 9225.3 | 10.6 |
| 6660 | Information Extraction | 8 | completed | 9232.2 | 9246.2 | 14.0 |
| 6661 | Moodie Necropsy | 8 | completed | 9246.8 | 9362.0 | 115.2 |
| 6662 | Grave Robbery | 8 | completed | 9362.7 | 9581.9 | 219.2 |
| 6663 | Relic Calling | 8 | completed | 9582.7 | 9715.7 | 133.0 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 9737.9 | 9793.6 | 55.7 |
| 6665 | Vegging Out | 8 | completed | 9805.0 | 9955.9 | 150.9 |
| 4971 | Marooned | 8 | completed | 9957.3 | 9970.3 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 10089.1 | 10248.0 | 158.9 |
| 4952 | DRED Reckoning | 8 | completed | 10248.6 | 10347.6 | 99.0 |
| 3785 | Unwelcome Guests | 8 | completed | 10348.3 | 10465.8 | 117.5 |
| 3765 | He's the Brains | 8 | completed | 10466.4 | 10671.6 | 205.2 |
| 3766 | They're Back! | 8 | completed | 10672.4 | 10735.9 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 10736.5 | 10805.4 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 10826.1 | 10906.8 | 80.7 |
| 4538 | Expensive Diet | 8 | completed | 10935.8 | 11063.9 | 128.1 |
| 3770 | Finish Him! | 8 | completed | 11103.5 | 11196.5 | 92.9 |
| 3771 | Disturbing Data | 8 | completed | 11203.4 | 11331.9 | 128.5 |
| 4714 | Miner Savior | 9 | completed | 11361.4 | 11489.2 | 127.9 |
| 5024 | Rotten Roan | 9 | completed | 11505.7 | 11564.4 | 58.7 |
| 3912 | Roan Killers | 9 | completed | 11565.0 | 11921.8 | 356.8 |
| 4764 | A Noble Deed | 9 | completed | 11929.0 | 11935.1 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 11935.8 | 11942.0 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 11942.7 | 11947.0 | 4.3 |
| 4784 | The Justice Assembly | 9 | accepted | 11947.7 |  |  |
| 4109 | Stop the Drilling | 9 | completed | 11990.7 | 12091.8 | 101.1 |
| 7022 | Herbal Remedy | 9 | completed | 12318.5 | 12466.9 | 148.4 |
| 7357 | Trials of a Matria | 9 | completed | 12480.9 | 12493.0 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 12493.6 | 12589.1 | 95.5 |
| 7024 | Sylvan Test of Courage | 9 | completed | 12589.8 | 12651.4 | 61.6 |
| 7025 | Sylvan Test of Heart | 9 | completed | 12652.1 | 12794.7 | 142.7 |
| 8759 | Crowning Ceremony | 9 | completed | 12809.4 | 12824.2 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 12825.4 | 12870.4 | 45.0 |
| 6999 | Hijunga Defenses | 9 | completed | 12871.0 | 13114.3 | 243.3 |
| 7000 | Rowsdower at Stake | 9 | completed | 13115.0 | 13232.3 | 117.4 |
| 7002 | Breaking Free | 9 | completed | 13245.4 | 13383.5 | 138.0 |
| 7003 | Swapping Troubles | 9 | completed | 13439.5 | 13515.1 | 75.6 |
| 7004 | Biting Back | 9 | completed | 13516.6 | 13692.9 | 176.4 |
| 7005 | Risky Riches | 9 | completed | 13718.2 | 13866.8 | 148.5 |
| 7006 | On to Sylvan Glade | 9 | completed | 13868.0 | 13875.8 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 13876.5 | 13889.9 | 13.4 |
| 6968 | Gather the Crew | 10 | completed | 13890.6 | 13944.8 | 54.2 |
| 6969 | Making Contact | 10 | accepted | 13945.4 |  |  |
| 8813 | In Memory | 10 | completed | 13993.7 | 14006.3 | 12.6 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 14048.0 | 14048.6 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 14067.3 | 14135.6 | 68.3 |
| 4723 | Thieving Skeech | 10 | completed | 14146.7 | 14265.2 | 118.5 |
| 3927 | The War On Slush | 10 | completed | 14314.9 | 14458.2 | 143.2 |
| 3925 | Slushed Away | 10 | completed | 14458.9 | 15064.7 | 605.9 |
| 8857 | Crushing the Crowes | 10 | completed | 15065.5 | 15066.1 | 0.6 |
| 4711 | Prohibition | 10 | completed | 15077.9 | 15218.3 | 140.4 |
| 4718 | Rummage for Clues | 10 | completed | 15230.9 | 15368.4 | 137.5 |
| 5408 | A Grim Inquisition | 11 | achieved | 15390.5 |  |  |
| 4743 | Fiery Vengeance | 11 | completed | 15986.3 | 16079.4 | 93.1 |
| 4737 | Freedom at Any Cost | 11 | completed | 16080.3 | 16170.4 | 90.1 |
| 4741 | Breakout | 11 | completed | 16190.2 | 16559.2 | 369.0 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 16579.0 | 16744.8 | 165.8 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 16781.1 | 16902.9 | 121.8 |
| 7617 | Rockridge Rascals | 11 | completed | 16904.2 | 16988.4 | 84.2 |
| 7618 | Small But Effective | 11 | completed | 16989.1 | 16993.9 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 16994.6 | 17053.5 | 58.9 |
| 8842 | Invading Arachnids | 11 | completed | 17054.8 | 17178.6 | 123.8 |
| 8853 | Silk Prison | 11 | completed | 17179.3 | 17270.3 | 91.0 |
| 8816 | Unwinding Webs | 11 | completed | 17294.7 | 17393.8 | 99.2 |
| 8825 | Popping Spiders | 11 | completed | 17395.1 | 17411.3 | 16.2 |
| 6995 | Primal Extraction | 12 | accepted | 17437.9 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 17440.3 | 17560.1 | 119.8 |
| 6962 | A Caring Nurturer | 12 | completed | 17569.5 | 17607.0 | 37.5 |
| 6963 | Indigenous Mapping | 12 | completed | 17607.6 | 17631.5 | 23.8 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 17835.5 | 17900.0 | 64.5 |
| 4978 | Coming in Hot! | 12 | completed | 17906.5 | 17953.0 | 46.5 |
| 4856 | The Best Offense | 12 | completed | 17953.7 | 18214.6 | 260.9 |
| 4842 | Power Surge | 12 | completed | 18215.9 | 18310.6 | 94.7 |
| 5465 | Shields Up | 12 | completed | 18311.3 | 18425.7 | 114.4 |
| 4989 | Clear a Path to Belle | 12 | completed | 18435.2 | 18806.1 | 370.9 |
| 5469 | Scientific Sampling | 12 | completed | 18828.4 | 19278.8 | 450.4 |
| 4826 | Power Struggle  | 12 | completed | 19279.5 | 19312.3 | 32.8 |
| 4984 | Death from Above | 12 | completed | 19334.6 | 19385.2 | 50.6 |
| 7635 | Augmentation Case Study | 12 | completed | 19411.9 | 19583.0 | 171.1 |
| 4987 | Spawned Out | 12 | completed | 19583.7 | 20167.2 | 583.5 |
| 5318 | Grafted Gronyx | 12 | completed | 20168.3 | 20767.8 | 599.5 |
| 4825 | Closing the Circuit | 12 | completed | 20799.7 | 20906.1 | 106.4 |
| 4982 | Following Orders | 12 | completed | 20907.5 | 20965.8 | 58.3 |
| 8986 | A Dangerous Discovery | 13 | completed | 20966.5 | 21184.2 | 217.7 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 21193.7 | 21198.1 | 4.4 |
| 7118 | Helping Hamhorn | 13 | completed | 21224.4 | 21260.1 | 35.7 |
| 7064 | Desperate Times | 13 | completed | 21293.5 | 21345.5 | 52.0 |
| 6897 | Decontamination | 13 | completed | 21346.3 | 21387.1 | 40.8 |
| 6898 | On Chernobog's Trail | 13 | completed | 21409.1 | 21504.6 | 95.5 |
| 6899 | Ring of Fire | 13 | completed | 21505.3 | 21660.2 | 154.9 |
| 6900 | Ravenous Dusk | 13 | completed | 21660.9 | 21665.6 | 4.7 |
| 6901 | The Reaper's Harvest | 13 | completed | 21666.3 | 21687.6 | 21.3 |
| 8750 | To the City of Thayd | 13 | completed | 21709.3 | 21844.2 | 134.8 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 21869.5 | 21880.7 | 11.2 |
| 6905 | Vital Recovery | 13 | completed | 21882.0 | 22115.3 | 233.3 |
| 6902 | Ravenous Reaping | 13 | completed | 22122.6 | 22408.7 | 286.1 |
| 6903 | Sparks | 13 | completed | 22419.1 | 22525.9 | 106.8 |
| 6904 | Tinder | 13 | achieved | 22526.7 |  |  |
| 9136 | Loftite Crystal Skull | 13 | completed | 22669.0 | 22681.1 | 12.1 |
| 4853 | Last One In, Shut the Door  | 13 | completed | 22683.2 | 22761.2 | 78.0 |
| 4899 | Confronting the Caretaker | 13 | completed | 22761.9 | 22764.0 | 2.1 |
| 4828 | Breaching Security | 13 | achieved | 22764.7 |  |  |
| 5261 | Caged Science | 13 | achieved | 22807.1 |  |  |
| 4814 | Keeping the Lights On | 14 | completed | 22853.1 | 23156.5 | 303.4 |
| 4876 | Migrant Mootation | 14 | completed | 23157.4 | 23416.8 | 259.4 |
| 4760 | The Medical Station | 14 | completed | 23427.9 | 23442.7 | 14.8 |
| 5182 | Dominion Crash Data | 14 | completed | 23464.9 | 23742.0 | 277.1 |
| 5101 | A Sticky Situation | 14 | completed | 23761.4 | 23906.9 | 145.5 |
| 5187 | Ammunition Reloaded! | 14 | accepted | 23910.6 |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 7499 The Arboretum | the objective didn't advance in three tries | {:zone, 1477}; objective text: "Gain access to Exo-Lab 71"; progress 0/1 after 3 attempts (5 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1513 (type 0, object 245) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1515 (type 0, object 248) not completed |  |
| no_receiver | 1 | 10037 Support Training: Tanking | no receiver spawned in the worlds played | receivers [70963] ("M.A.C.") have no spawn in any world played ([990, 51]) and the quest can't be turned in by communicator | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 4520 Tremor Ridge Kidnappings | the objective didn't advance in three tries | activate [20263]; objective text: "Rescue $(creature=20264)"; progress 0/1 after 3 attempts (184 s last) | [#96](https://github.com/jrimmer/bezgelor/issues/96) |
| objective_stuck | 1 | 6620 Predators and Prey | the objective didn't advance in three tries | activate [30762]; objective text: "Open $m(creature=30762)"; progress 1/4 after 3 attempts (181 s last) |  |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 4784 The Justice Assembly | the objective didn't advance in three tries | activate [17559, 17560, 17558]; objective text: "Defend $(creature=21348)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| turn_in_refused | 1 | 5408 A Grim Inquisition | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6904 Tinder | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 16319x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 28056x1/f15/q3/- 28053x1/f15/q3/- 28076x1/f15/q3/- 76527x1/f15/q3/- 89423x1/f1/q3/- 76580x1/f15/q4/- 76408x1/f15/q3/- 19064x1/f15/q3/- 28041x1/f15/ |  |
| turn_in_refused | 1 | 4828 Breaching Security | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 16319x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 28056x1/f15/q3/- 28053x1/f15/q3/- 28076x1/f15/q3/- 76527x1/f15/q3/- 89423x1/f1/q3/- 76580x1/f15/q4/- 76408x1/f15/q3/- 19064x1/f15/q3/- 28041x1/f15/ |  |
| turn_in_refused | 1 | 5261 Caged Science | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 16319x1/f15/q3/- 27898x1/f15/q3/- 40203x1/f15/q3/- 28056x1/f15/q3/- 28053x1/f15/q3/- 28076x1/f15/q3/- 76527x1/f15/q3/- 89423x1/f1/q3/- 76580x1/f15/q4/- 76408x1/f15/q3/- 19064x1/f15/q3/- 28041x1/f15/ |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 5
- action_set_updates: 9
- activations: 390
- amps_taken: 11
- attackers_cleared: 150
- bags_equipped: 0
- bags_full: 285
- cast_refused_0x11: 2
- cast_refused_0x33: 98
- cast_refused_0xD: 403
- cast_refused_0xF: 12
- casts: 6262
- client_packets_received: 461261
- combat_log_entries: 24197
- csi_answered: 36
- deaths: 27
- doors: 2
- equipped_upgrades: 18
- events_finished: 1
- events_joined: 1
- fight_notes: 36
- fight_seconds: 7026
- fight_secs_died: 212
- fight_secs_goal: 28
- fight_secs_killed: 5506
- fight_secs_timeout: 1260
- fight_secs_unproven: 20
- fights_died: 13
- fights_goal: 4
- fights_killed: 482
- fights_timeout: 21
- fights_unfinished: 40
- fights_unproven: 2
- group_quests_skipped: 10
- holdouts_ended: 8
- holocrypt_wakes: 19
- item_uses: 10
- items_discarded: 257
- items_sold: 81
- junk_deleted: 205
- kills: 482
- loot_granted: 1016
- loot_offered: 1021
- metres_straight: 115317.67177803186
- metres_walked: 115018.64998649812
- move_corrections: 1
- objective_attempts: 331
- path_missions_completed: 1
- path_missions_tried: 3
- position_resyncs: 13
- quest_abilities_granted: 18
- quest_abilities_removed: 16
- quest_ability_awaited: 1
- quest_ability_casts: 60
- quests_completed: 154
- repairs: 7
- repairs_refused: 1
- retreats: 14
- server_warnings_by_tag: {'Ability': 6, 'Challenge': 32, 'MoveCheck': 3, 'Quest': 8, 'Repair': 1, 'Terrain': 1, 'ZoneChange': 31, 'ZoneMap': 2}
- spell_cast_notes: 38
- spells_started: 30108
- taxi_flights: 5
- taxi_gate_other_world: 8
- taxi_no_margin: 19
- taxi_no_no_node_near_target: 304
- taxi_no_no_unlocked_nodes: 45
- taxi_no_no_vendor_in_reach: 309
- taxi_notes: 80
- taxi_s: 570
- teleports: 91
- time_combat_s: 7278
- time_dialog_s: 247
- time_housekeeping_s: 74
- time_loot_s: 414
- time_overhead_s: 712
- time_pump_s: 24182
- time_recover_s: 1591
- time_side_s: 116
- time_stuck_s: 1241
- time_travel_s: 12414
- time_using_s: 1770
- training_room_entries: 2
- travel_calls: 690
- turn_in_room_made: 11
- units_credited: 369
- units_missed: 9
- vacuums: 482
- xp_kill: 35375
- xp_kill_events: 533
- xp_other: 1480
- xp_quest: 63344
- xp_rest_bonus: 0
- zone_changes: 372
