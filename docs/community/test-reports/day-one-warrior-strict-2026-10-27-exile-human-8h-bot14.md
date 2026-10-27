# Day one: warrior (Exile), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `b3095e60` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 23767.3 s (budget 28800 s) |
| Quests | 173 completed of 184 attempted |
| Deaths | 19 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.4 |
| 4 | 762.5 |
| 5 | 1751.4 |
| 6 | 2894.5 |
| 7 | 4361.9 |
| 8 | 6072.7 |
| 9 | 8359.2 |
| 10 | 11055.1 |
| 11 | 13260.0 |
| 12 | 15370.8 |
| 13 | 17340.7 |
| 14 | 19586.3 |
| 15 | 23766.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 18.3 | 250.0 | 231.6 |
| 3667 | The Tower | 3 | completed | 250.5 | 257.8 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 258.3 | 398.9 | 140.5 |
| 8961 | Wreckage Refuge | 3 | completed | 415.4 | 415.9 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 432.7 | 433.2 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 467.7 | 468.2 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 488.6 | 489.2 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 489.7 | 762.5 | 272.8 |
| 3741 | Scattered Supplies | 4 | completed | 765.0 | 882.8 | 117.8 |
| 3886 | Fiery Distraction | 4 | completed | 883.5 | 1043.2 | 159.6 |
| 3797 | Securing the Area | 4 | completed | 1043.9 | 1235.5 | 191.6 |
| 4526 | Spatial Anomaly | 4 | completed | 1240.5 | 1349.5 | 109.0 |
| 3673 | Contact with Thayd | 4 | completed | 1368.7 | 1420.9 | 52.2 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1447.7 | 1448.2 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 1497.5 | 1498.0 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1498.7 | 1499.3 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 1534.9 | 2028.3 | 493.5 |
| 3963 | More Important Than Revenge | 5 | completed | 2047.9 | 2917.5 | 869.6 |
| 8962 | A Banner Day | 5 | completed | 2085.6 | 2086.1 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 2105.6 | 2184.9 | 79.3 |
| 3670 | Calm Before the Storm | 5 | completed | 2249.5 | 2294.5 | 45.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 2923.3 | 3197.3 | 273.9 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 3201.9 | 3533.3 | 331.4 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 3542.6 | 3557.1 | 14.6 |
| 4541 | Troublesome Tremors | 6 | completed | 3557.7 | 3615.5 | 57.8 |
| 3777 | By Leaps and Bounds | 6 | completed | 3616.1 | 3642.7 | 26.6 |
| 4544 | Sweep and Clear | 6 | completed | 3647.9 | 3686.3 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3693.9 | 3698.8 | 4.8 |
| 10037 | Support Training: Tanking | 6 | achieved | 3702.4 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 3913.4 | 4016.2 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 4060.8 | 4086.4 | 25.6 |
| 8860 | The Protectors of Celestion | 6 | completed | 4104.3 | 5210.3 | 1106.0 |
| 6679 | Flower Brigade | 6 | completed | 4199.9 | 4378.7 | 178.8 |
| 6674 | Catch and Release | 6 | completed | 4425.7 | 4503.9 | 78.2 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 4517.8 | 4587.8 | 70.0 |
| 6671 | A Fiery Escape | 6 | completed | 4592.5 | 4690.2 | 97.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 4701.5 | 4906.0 | 204.6 |
| 6672 | Greenbough Guardian | 6 | completed | 4906.6 | 5056.4 | 149.8 |
| 6673 | Firefighting | 6 | completed | 5057.0 | 5198.5 | 141.5 |
| 6805 | Journey to Woodhaven | 6 | completed | 5211.5 | 5362.4 | 150.9 |
| 10071 | Support Training: Tanking | 6 | completed | 5363.6 | 5574.5 | 210.8 |
| 6677 | Restoring the Balance | 6 | completed | 5579.5 | 5726.7 | 147.2 |
| 6678 | Dear to My Heart | 6 | completed | 5767.3 | 5791.5 | 24.2 |
| 4949 | Tree Hugger | 6 | completed | 5792.7 | 5808.2 | 15.4 |
| 8953 | The Algoroc Accord | 6 | completed | 5814.1 | 5823.1 | 9.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5830.9 | 5888.5 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5904.2 | 5931.7 | 27.5 |
| 5317 | An Eye for the Color | 6 | completed | 5946.5 | 5961.2 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 6003.3 | 6062.5 | 59.2 |
| 9452 | Venture into Algoroc! | 6 | completed | 6235.9 | 6356.3 | 120.4 |
| 4519 | Protostar SOS | 7 | completed | 6374.1 | 6432.3 | 58.2 |
| 4525 | Repairing the Core | 7 | completed | 6432.9 | 6486.4 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 6487.1 | 6568.8 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 6569.4 | 6661.6 | 92.2 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6665.2 | 6819.4 | 154.2 |
| 4536 | Yeti Extermination | 7 | completed | 6820.3 | 6918.1 | 97.8 |
| 4946 | Dragged Off.... | 7 | completed | 6927.0 | 7009.4 | 82.5 |
| 3792 | Trapped | 7 | completed | 7010.6 | 7046.0 | 35.4 |
| 4951 | Weapons of War | 7 | completed | 7051.8 | 7127.8 | 75.9 |
| 6619 | The Watcher's Way | 7 | completed | 7129.1 | 7218.2 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 7218.8 | 7308.0 | 89.3 |
| 6620 | Predators and Prey | 7 | completed | 7308.6 | 7698.4 | 389.7 |
| 6621 | Tools of the Trade | 7 | achieved | 7703.0 |  |  |
| 9025 | An Explorer's Delicacy | 7 | completed | 7897.2 | 7897.8 | 0.6 |
| 6628 | A Heralded Horn | 7 | completed | 7925.8 | 8074.1 | 148.3 |
| 6629 | Watcher's Warning | 7 | completed | 8074.7 | 8236.0 | 161.3 |
| 6623 | Stitched Together | 7 | completed | 8292.8 | 8353.4 | 60.6 |
| 6625 | Flush the Ambush | 7 | completed | 8361.8 | 8552.8 | 191.0 |
| 6624 | Composing a Toxoid | 7 | completed | 8553.4 | 8697.2 | 143.8 |
| 6667 | Moodoo Voodoo | 8 | completed | 8745.3 | 9192.6 | 447.3 |
| 6666 | Bad Vibes | 8 | completed | 9207.9 | 9335.9 | 128.0 |
| 6668 | Science Lesson | 8 | completed | 9338.9 | 9349.5 | 10.6 |
| 6660 | Information Extraction | 8 | completed | 9356.4 | 9370.4 | 14.0 |
| 6661 | Moodie Necropsy | 8 | completed | 9371.1 | 9482.6 | 111.6 |
| 6662 | Grave Robbery | 8 | completed | 9483.3 | 9645.4 | 162.1 |
| 6663 | Relic Calling | 8 | completed | 9646.1 | 9775.6 | 129.4 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 9797.9 | 9916.0 | 118.2 |
| 6665 | Vegging Out | 8 | completed | 9927.5 | 10074.2 | 146.8 |
| 4971 | Marooned | 8 | completed | 10075.6 | 10088.6 | 13.1 |
| 3786 | Technical Difficulties | 8 | completed | 10207.5 | 10344.1 | 136.6 |
| 4952 | DRED Reckoning | 8 | completed | 10344.7 | 10448.4 | 103.7 |
| 3785 | Unwelcome Guests | 8 | completed | 10449.0 | 10608.2 | 159.1 |
| 3765 | He's the Brains | 8 | completed | 10608.8 | 10843.6 | 234.8 |
| 3766 | They're Back! | 8 | completed | 10844.3 | 10907.9 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 10908.5 | 10977.4 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 10998.3 | 11078.1 | 79.8 |
| 4538 | Expensive Diet | 8 | completed | 11107.0 | 11237.3 | 130.2 |
| 3770 | Finish Him! | 8 | accepted | 11276.8 |  |  |
| 3771 | Disturbing Data | 8 | completed | 11370.3 | 11500.9 | 130.6 |
| 4714 | Miner Savior | 9 | completed | 11530.5 | 11646.7 | 116.2 |
| 5024 | Rotten Roan | 9 | completed | 11663.2 | 11721.9 | 58.7 |
| 3912 | Roan Killers | 9 | completed | 11722.6 | 12096.5 | 373.9 |
| 4764 | A Noble Deed | 9 | completed | 12103.6 | 12109.7 | 6.2 |
| 4780 | Sizing Up the Situation | 9 | completed | 12110.4 | 12116.6 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 12117.3 | 12121.6 | 4.3 |
| 4784 | The Justice Assembly | 9 | accepted | 12122.2 |  |  |
| 4109 | Stop the Drilling | 9 | completed | 12161.8 | 12275.7 | 113.9 |
| 7022 | Herbal Remedy | 9 | completed | 12502.3 | 12650.6 | 148.3 |
| 7357 | Trials of a Matria | 9 | completed | 12664.6 | 12676.7 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 12677.4 | 12773.0 | 95.5 |
| 7024 | Sylvan Test of Courage | 9 | completed | 12773.6 | 12824.9 | 51.3 |
| 7025 | Sylvan Test of Heart | 9 | completed | 12825.6 | 12969.0 | 143.4 |
| 8759 | Crowning Ceremony | 9 | completed | 12983.7 | 12998.6 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 12999.9 | 13044.9 | 45.0 |
| 6999 | Hijunga Defenses | 9 | completed | 13045.5 | 13334.7 | 289.2 |
| 7000 | Rowsdower at Stake | 9 | completed | 13335.4 | 13453.2 | 117.7 |
| 7002 | Breaking Free | 9 | completed | 13466.3 | 13606.1 | 139.8 |
| 7003 | Swapping Troubles | 9 | completed | 13662.2 | 13737.7 | 75.5 |
| 7004 | Biting Back | 9 | completed | 13739.2 | 13924.5 | 185.4 |
| 7005 | Risky Riches | 9 | completed | 13949.8 | 14070.7 | 120.8 |
| 7006 | On to Sylvan Glade | 9 | completed | 14071.9 | 14079.8 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 14080.4 | 14093.8 | 13.4 |
| 6968 | Gather the Crew | 10 | completed | 14094.5 | 14148.6 | 54.1 |
| 6969 | Making Contact | 10 | accepted | 14149.2 |  |  |
| 8813 | In Memory | 10 | completed | 14197.5 | 14210.1 | 12.6 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 14251.9 | 14252.5 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 14271.3 | 14324.1 | 52.8 |
| 4723 | Thieving Skeech | 10 | completed | 14335.0 | 14448.5 | 113.5 |
| 3927 | The War On Slush | 10 | completed | 14498.4 | 14625.3 | 126.9 |
| 3925 | Slushed Away | 10 | completed | 14626.1 | 14829.0 | 202.9 |
| 8857 | Crushing the Crowes | 10 | completed | 14830.7 | 14831.3 | 0.6 |
| 4711 | Prohibition | 10 | completed | 14843.1 | 14933.8 | 90.7 |
| 4718 | Rummage for Clues | 10 | completed | 14946.4 | 15063.6 | 117.2 |
| 5408 | A Grim Inquisition | 11 | completed | 15064.8 | 15370.4 | 305.6 |
| 4737 | Freedom at Any Cost | 11 | completed | 15371.6 | 15453.0 | 81.4 |
| 4741 | Breakout | 11 | completed | 15454.0 | 15574.6 | 120.5 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 15594.3 | 15720.5 | 126.2 |
| 4743 | Fiery Vengeance | 11 | completed | 15741.5 | 15845.3 | 103.8 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 15881.2 | 15984.1 | 102.9 |
| 7617 | Rockridge Rascals | 11 | completed | 15985.4 | 16068.7 | 83.3 |
| 7618 | Small But Effective | 11 | completed | 16069.4 | 16074.2 | 4.8 |
| 7627 | Cat Burglary | 11 | completed | 16074.9 | 16133.9 | 59.0 |
| 8842 | Invading Arachnids | 11 | completed | 16135.2 | 16260.2 | 125.0 |
| 8853 | Silk Prison | 11 | completed | 16261.3 | 16352.9 | 91.6 |
| 8816 | Unwinding Webs | 11 | completed | 16377.4 | 16465.3 | 87.9 |
| 8825 | Popping Spiders | 11 | completed | 16467.5 | 16484.0 | 16.4 |
| 6995 | Primal Extraction | 12 | accepted | 16511.5 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 16514.1 | 16634.4 | 120.3 |
| 6962 | A Caring Nurturer | 12 | completed | 16643.7 | 16681.3 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 16682.0 | 16706.0 | 24.0 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 16910.2 | 16971.4 | 61.2 |
| 4978 | Coming in Hot! | 12 | completed | 16977.9 | 17024.4 | 46.5 |
| 4856 | The Best Offense | 12 | completed | 17025.1 | 17340.7 | 315.6 |
| 4842 | Power Surge | 12 | completed | 17342.3 | 17436.9 | 94.7 |
| 5465 | Shields Up | 12 | completed | 17437.6 | 17545.2 | 107.6 |
| 4989 | Clear a Path to Belle | 12 | completed | 17554.4 | 17676.7 | 122.2 |
| 5469 | Scientific Sampling | 12 | completed | 17677.4 | 17903.5 | 226.2 |
| 4826 | Power Struggle  | 12 | completed | 17904.2 | 17936.7 | 32.5 |
| 4984 | Death from Above | 12 | completed | 17959.1 | 18009.7 | 50.6 |
| 7635 | Augmentation Case Study | 12 | completed | 18036.4 | 18191.3 | 154.9 |
| 4987 | Spawned Out | 12 | accepted | 18192.0 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 18842.6 | 19217.1 | 374.5 |
| 4982 | Following Orders | 12 | completed | 19269.3 | 19330.4 | 61.1 |
| 8986 | A Dangerous Discovery | 13 | completed | 19331.1 | 19549.5 | 218.4 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 19559.0 | 19563.5 | 4.5 |
| 7118 | Helping Hamhorn | 13 | completed | 19589.7 | 19625.4 | 35.7 |
| 7064 | Desperate Times | 13 | completed | 19658.9 | 19710.9 | 52.0 |
| 6897 | Decontamination | 13 | completed | 19711.6 | 19752.2 | 40.6 |
| 6898 | On Chernobog's Trail | 13 | completed | 19774.1 | 19869.6 | 95.5 |
| 6899 | Ring of Fire | 13 | completed | 19870.3 | 20025.3 | 154.9 |
| 6900 | Ravenous Dusk | 13 | completed | 20026.1 | 20030.8 | 4.7 |
| 6901 | The Reaper's Harvest | 13 | completed | 20031.6 | 20052.9 | 21.4 |
| 8750 | To the City of Thayd | 13 | completed | 20074.7 | 20209.6 | 134.9 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 20234.9 | 20246.0 | 11.1 |
| 6905 | Vital Recovery | 13 | completed | 20247.4 | 20479.5 | 232.1 |
| 6902 | Ravenous Reaping | 13 | completed | 20486.7 | 20697.4 | 210.7 |
| 6903 | Sparks | 13 | completed | 20707.8 | 20809.0 | 101.2 |
| 6904 | Tinder | 13 | completed | 20809.8 | 20950.7 | 140.9 |
| 9136 | Loftite Crystal Skull | 13 | completed | 20952.8 | 20964.9 | 12.1 |
| 9160 | Housing of the Future | 14 | achieved | 20994.7 |  |  |
| 9083 | Chromatic Magnificence | 14 | accepted | 21047.6 |  |  |
| 5014 | The Focus of Air | 14 | completed | 21384.6 | 21408.9 | 24.3 |
| 5183 | Out on a Whim | 14 | completed | 21409.6 | 21799.9 | 390.3 |
| 9459 | Venture into Galeras! | 14 | completed | 21828.1 | 21841.8 | 13.7 |
| 5181 | Exile Express | 14 | completed | 21857.5 | 21962.4 | 104.9 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 21967.4 | 22194.9 | 227.5 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 22195.6 | 22384.8 | 189.2 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | achieved | 22385.5 |  |  |
| 5182 | Dominion Crash Data | 14 | completed | 22642.6 | 22907.6 | 264.9 |
| 4876 | Migrant Mootation | 14 | completed | 22936.6 | 23175.2 | 238.6 |
| 4760 | The Medical Station | 14 | completed | 23186.2 | 23201.0 | 14.8 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 23231.7 | 23232.3 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 23257.9 | 23460.8 | 202.9 |
| 5187 | Ammunition Reloaded! | 14 | accepted | 23485.9 |  |  |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |
| 4944 | Unlikely Heroes | 14 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| no_receiver | 1 | 10037 Support Training: Tanking | no receiver spawned in the worlds played | receivers [70963] ("M.A.C.") have no spawn in any world played ([426, 51]) and the quest can't be turned in by communicator | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| turn_in_refused | 1 | 6621 Tools of the Trade | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | activate [13306]; objective text: "Enter the Skull's Eye Escape Pod"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4784 The Justice Assembly | the objective didn't advance in three tries | activate [17559, 17560, 17558]; objective text: "Defend $(creature=21348)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| no_live_target | 3 | 4987  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [20996] near their spawns in world 51 |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 666/1000 after 3 attempts (56 s last) |  |
| turn_in_refused | 1 | 9160 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 76527x1/f15/q3/- 28053x1/f15/q3/- 27898x1/f15/q3/- 89434x1/f1/q3/- 89479x1/f1/q3/- 28056x1/f15/q3/- 16319x1/f15/q3/- 54678x1/f15/q4/- 81334x1/f1/q3/- 89434x1/f1/q3/- 40203x1/f15/q3/- 28041x1/f15/q3/ |  |
| accept_refused | 1 | 4944 Unlikely Heroes | the server didn't accept the quest | no ServerQuestStateChange Accepted from Sergeant Renzig (19263) |  |
| objective_stuck | 1 | 9083 Chromatic Magnificence | the objective didn't advance in three tries | activate [53310]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (122 s last) |  |
| turn_in_refused | 1 | 9900 Thayd Tour: Gate to Galeras | the server didn't complete the quest | ServerGenericError ItemInventoryFull again after making room: the rewards take 1 slots, 0 free; bags: 76527x1/f15/q3/- 28053x1/f15/q3/- 27898x1/f15/q3/- 89434x1/f1/q3/- 89479x1/f1/q3/- 28056x1/f15/q3/- 16319x1/f15/q3/- 54678x1/f15/q4/- 81334x1/f1/q3/- 89434x1/f1/q3/- 40203x1/f15/q3/- 28041x1/f15/q3/ |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_dead_retry: 3
- action_set_in_combat: 7
- action_set_updates: 10
- activations: 447
- amps_taken: 12
- attackers_cleared: 141
- bags_equipped: 1
- bags_full: 248
- cast_refused_0x33: 207
- cast_refused_0xA6: 1
- cast_refused_0xD: 67
- cast_refused_0xF: 202
- casts: 8779
- client_packets_received: 545149
- combat_log_entries: 26474
- creatures_avoided: 1
- csi_answered: 35
- deaths: 19
- equipped_upgrades: 22
- events_finished: 1
- events_joined: 1
- fight_notes: 18
- fight_seconds: 5335
- fight_secs_died: 56
- fight_secs_futile: 33
- fight_secs_goal: 26
- fight_secs_killed: 4789
- fight_secs_timeout: 420
- fight_secs_unproven: 11
- fights_died: 7
- fights_futile: 3
- fights_goal: 4
- fights_killed: 423
- fights_timeout: 7
- fights_unfinished: 22
- fights_unproven: 1
- group_quests_skipped: 10
- holdouts_ended: 5
- holocrypt_wakes: 8
- item_uses: 10
- items_discarded: 291
- items_sold: 53
- junk_deleted: 229
- kills: 423
- loot_granted: 1085
- loot_offered: 1108
- metres_straight: 128901.5614035603
- metres_walked: 128901.56142276812
- move_corrections: 1
- objective_attempts: 340
- path_missions_completed: 2
- path_missions_tried: 3
- position_resyncs: 351
- quest_abilities_granted: 16
- quest_abilities_removed: 16
- quest_ability_casts: 57
- quests_completed: 173
- repairs: 3
- retreats: 2
- server_warnings_by_tag: {'Ability': 10, 'Challenge': 15, 'MoveCheck': 5, 'Quest': 9, 'Terrain': 1, 'ZoneChange': 26}
- spell_cast_notes: 32
- spells_started: 38307
- taxi_flights: 5
- taxi_gate_other_world: 8
- taxi_no_margin: 21
- taxi_no_no_node_near_target: 276
- taxi_no_no_unlocked_nodes: 72
- taxi_no_no_vendor_in_reach: 313
- taxi_notes: 80
- taxi_s: 636
- teleports: 72
- time_combat_s: 5561
- time_dialog_s: 323
- time_housekeeping_s: 72
- time_loot_s: 361
- time_overhead_s: 1611
- time_pump_s: 23415
- time_recover_s: 1140
- time_side_s: 72
- time_stuck_s: 690
- time_travel_s: 13181
- time_using_s: 1446
- training_room_entries: 2
- travel_calls: 695
- turn_in_room_made: 5
- units_credited: 409
- units_missed: 10
- vacuums: 439
- xp_kill: 34118
- xp_kill_events: 574
- xp_other: 3402
- xp_quest: 63561
- xp_rest_bonus: 0
- zone_changes: 357
