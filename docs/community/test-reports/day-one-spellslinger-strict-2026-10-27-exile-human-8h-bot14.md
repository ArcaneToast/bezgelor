# Day one: spellslinger (Exile), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `cace644e` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 28860.3 s (budget 28800 s) |
| Quests | 169 completed of 181 attempted |
| Deaths | 63 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.7 |
| 4 | 863.5 |
| 5 | 5536.2 |
| 6 | 6801.7 |
| 7 | 9017.9 |
| 8 | 11134.8 |
| 9 | 13307.6 |
| 10 | 15792.2 |
| 11 | 17865.1 |
| 12 | 19970.9 |
| 13 | 22317.8 |
| 14 | 25918.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 19.7 | 201.6 | 181.8 |
| 3667 | The Tower | 3 | completed | 202.3 | 209.5 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 210.1 | 335.2 | 125.1 |
| 8961 | Wreckage Refuge | 3 | completed | 351.7 | 352.3 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 369.1 | 369.6 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 404.0 | 404.6 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 425.0 | 425.6 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 426.1 | 863.5 | 437.4 |
| 3741 | Scattered Supplies | 4 | completed | 866.0 | 976.6 | 110.6 |
| 3886 | Fiery Distraction | 4 | achieved | 977.3 |  |  |
| 3797 | Securing the Area | 4 | completed | 1165.1 | 1370.8 | 205.7 |
| 4526 | Spatial Anomaly | 4 | completed | 1375.9 | 1485.1 | 109.2 |
| 3712 | Final Farewell | 4 | completed | 1504.4 | 1504.9 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1505.6 | 1506.2 | 0.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1555.8 | 1556.4 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 1557.6 |  |  |
| 8962 | A Banner Day | 5 | completed | 3392.5 | 3393.1 | 0.6 |
| 3781 | Captives of the Dominion | 5 | achieved | 3412.7 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 4495.7 | 4598.5 | 102.8 |
| 9087 | Touring Woodhaven | 6 | completed | 4643.1 | 4679.1 | 36.0 |
| 8860 | The Protectors of Celestion | 6 | completed | 4697.1 | 7996.6 | 3299.5 |
| 6679 | Flower Brigade | 6 | completed | 4792.6 | 5566.2 | 773.5 |
| 6674 | Catch and Release | 6 | completed | 5612.8 | 5703.7 | 90.9 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 5723.6 | 5801.7 | 78.1 |
| 6671 | A Fiery Escape | 6 | completed | 5806.3 | 6012.3 | 206.0 |
| 6670 | Reclaiming Greenbough | 6 | completed | 6012.9 | 6249.8 | 236.9 |
| 6672 | Greenbough Guardian | 6 | completed | 6250.4 | 6434.2 | 183.8 |
| 6673 | Firefighting | 6 | completed | 6434.8 | 6801.7 | 366.9 |
| 6805 | Journey to Woodhaven | 6 | completed | 6802.5 | 6953.1 | 150.6 |
| 10072 | Support Training: Healing | 6 | completed | 6954.4 | 7014.8 | 60.4 |
| 6677 | Restoring the Balance | 6 | completed | 7019.8 | 7162.9 | 143.1 |
| 6678 | Dear to My Heart | 6 | completed | 7203.7 | 7230.8 | 27.2 |
| 4949 | Tree Hugger | 6 | completed | 7232.1 | 7258.4 | 26.4 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 7264.3 | 7278.5 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 7279.1 | 7337.6 | 58.5 |
| 3777 | By Leaps and Bounds | 6 | completed | 7338.2 | 7364.9 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 7370.0 | 7408.4 | 38.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 7416.0 | 7421.8 | 5.8 |
| 10073 | Support Training: Healing | 6 | accepted | 7425.7 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 8086.0 | 8206.4 | 120.4 |
| 5410 | Serve and Protect | 6 | completed | 8207.0 | 8221.9 | 14.9 |
| 3780 | Deadstar Annihilation | 6 | completed | 8222.5 | 8465.7 | 243.2 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 8489.2 | 9129.0 | 639.8 |
| 8953 | The Algoroc Accord | 6 | completed | 9132.3 | 9141.2 | 8.9 |
| 9164 | Touring Tremor Ridge | 6 | completed | 9149.0 | 9206.6 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 9222.3 | 9249.9 | 27.6 |
| 5317 | An Eye for the Color | 6 | completed | 9264.7 | 9279.3 | 14.6 |
| 4948 | Release the Hounds  | 6 | completed | 9321.5 | 9368.2 | 46.7 |
| 4519 | Protostar SOS | 7 | completed | 9390.2 | 9448.1 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 9448.7 | 9502.2 | 53.5 |
| 4528 | Bots Can't Swim | 7 | completed | 9503.1 | 9584.8 | 81.7 |
| 4527 | Irradiated Creatures | 7 | completed | 9585.4 | 9729.0 | 143.6 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 9732.6 | 9913.7 | 181.1 |
| 4536 | Yeti Extermination | 7 | completed | 9914.4 | 10060.1 | 145.7 |
| 4946 | Dragged Off.... | 7 | completed | 10069.0 | 10151.4 | 82.4 |
| 3792 | Trapped | 7 | completed | 10152.6 | 10290.6 | 138.0 |
| 4951 | Weapons of War | 7 | completed | 10296.5 | 10402.6 | 106.1 |
| 6619 | The Watcher's Way | 7 | completed | 10403.8 | 10493.0 | 89.2 |
| 6618 | Sanctuary Enshrined | 7 | completed | 10493.6 | 10583.0 | 89.4 |
| 6620 | Predators and Prey | 7 | completed | 10583.6 | 11130.8 | 547.2 |
| 6621 | Tools of the Trade | 7 | completed | 11135.4 | 11309.2 | 173.8 |
| 6625 | Flush the Ambush | 7 | completed | 11351.3 | 11671.0 | 319.7 |
| 6624 | Composing a Toxoid | 7 | completed | 11671.6 | 11922.9 | 251.3 |
| 6623 | Stitched Together | 7 | completed | 11945.0 | 12043.2 | 98.2 |
| 6628 | A Heralded Horn | 7 | completed | 12105.5 | 12262.1 | 156.6 |
| 6629 | Watcher's Warning | 7 | completed | 12262.7 | 12495.5 | 232.7 |
| 9025 | An Explorer's Delicacy | 7 | completed | 12523.9 | 12524.5 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 12525.7 | 12611.5 | 85.8 |
| 6797 | Tampered Signals | 8 | completed | 12634.8 | 12684.8 | 50.0 |
| 6622 | Preyfinder's Demise | 8 | completed | 12685.6 | 12716.6 | 31.0 |
| 6659 | A Visit to the Doctor | 8 | completed | 12743.0 | 12744.1 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 12744.8 | 12759.1 | 14.3 |
| 6661 | Moodie Necropsy | 8 | completed | 12759.7 | 12919.3 | 159.7 |
| 6662 | Grave Robbery | 8 | completed | 12920.0 | 13175.3 | 255.3 |
| 6663 | Relic Calling | 8 | completed | 13177.0 | 13307.3 | 130.3 |
| 6668 | Science Lesson | 8 | completed | 13314.3 | 13324.8 | 10.5 |
| 6666 | Bad Vibes | 8 | completed | 13327.4 | 13456.0 | 128.6 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 13470.2 | 13526.4 | 56.2 |
| 6667 | Moodoo Voodoo | 8 | completed | 13527.0 | 13892.6 | 365.7 |
| 6665 | Vegging Out | 8 | completed | 13923.3 | 14070.9 | 147.7 |
| 4971 | Marooned | 8 | completed | 14072.4 | 14085.5 | 13.1 |
| 5284 | Mining Opportunity | 8 | completed | 14133.9 | 14134.5 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 14189.9 | 14342.8 | 152.8 |
| 4952 | DRED Reckoning | 8 | completed | 14343.4 | 14442.3 | 99.0 |
| 3785 | Unwelcome Guests | 8 | completed | 14443.0 | 14575.3 | 132.3 |
| 3765 | He's the Brains | 8 | completed | 14575.9 | 14814.4 | 238.5 |
| 3766 | They're Back! | 8 | completed | 14815.2 | 14878.8 | 63.6 |
| 3782 | Dead Silence | 8 | completed | 14879.5 | 14948.4 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 14969.1 | 15062.7 | 93.5 |
| 4538 | Expensive Diet | 8 | completed | 15091.6 | 15299.7 | 208.0 |
| 3770 | Finish Him! | 8 | accepted | 15339.3 |  |  |
| 3771 | Disturbing Data | 8 | completed | 15435.1 | 15579.0 | 143.8 |
| 4714 | Miner Savior | 9 | completed | 15608.4 | 15716.8 | 108.4 |
| 5024 | Rotten Roan | 9 | completed | 15733.5 | 15792.2 | 58.7 |
| 3912 | Roan Killers | 9 | completed | 15793.0 | 16124.2 | 331.2 |
| 4764 | A Noble Deed | 9 | completed | 16131.3 | 16137.5 | 6.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 16138.1 | 16144.4 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 16145.0 | 16149.3 | 4.3 |
| 4784 | The Justice Assembly | 9 | accepted | 16149.9 |  |  |
| 4109 | Stop the Drilling | 9 | completed | 16191.5 | 16295.9 | 104.3 |
| 7022 | Herbal Remedy | 9 | completed | 16522.4 | 16670.6 | 148.2 |
| 7357 | Trials of a Matria | 9 | completed | 16684.5 | 16696.6 | 12.1 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 16697.2 | 16792.6 | 95.4 |
| 7024 | Sylvan Test of Courage | 9 | completed | 16793.3 | 16856.1 | 62.8 |
| 7025 | Sylvan Test of Heart | 9 | completed | 16856.8 | 17023.2 | 166.4 |
| 8759 | Crowning Ceremony | 9 | completed | 17038.0 | 17052.8 | 14.8 |
| 6998 | Gargantuan Tale | 9 | completed | 17054.2 | 17099.4 | 45.2 |
| 6999 | Hijunga Defenses | 9 | completed | 17100.1 | 17368.3 | 268.3 |
| 7000 | Rowsdower at Stake | 9 | completed | 17369.0 | 17486.7 | 117.7 |
| 7002 | Breaking Free | 9 | completed | 17499.7 | 17646.3 | 146.6 |
| 7055 | Wayfarer's Passage | 9 | completed | 17690.0 | 17732.5 | 42.4 |
| 7003 | Swapping Troubles | 9 | completed | 17788.6 | 17864.3 | 75.6 |
| 7004 | Biting Back | 9 | completed | 17866.0 | 18048.4 | 182.4 |
| 7005 | Risky Riches | 9 | completed | 18073.9 | 18193.7 | 119.7 |
| 7006 | On to Sylvan Glade | 9 | completed | 18195.1 | 18203.0 | 7.9 |
| 7590 | Meet the Explorers Union | 10 | completed | 18203.8 | 18217.2 | 13.5 |
| 6968 | Gather the Crew | 10 | completed | 18217.9 | 18272.4 | 54.5 |
| 6969 | Making Contact | 10 | accepted | 18273.1 |  |  |
| 8813 | In Memory | 10 | completed | 18321.9 | 18334.6 | 12.7 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 18376.4 | 18377.0 | 0.6 |
| 5034 | The Lurking Terror | 10 | completed | 18395.8 | 18465.5 | 69.8 |
| 4723 | Thieving Skeech | 10 | completed | 18477.2 | 18602.4 | 125.1 |
| 3927 | The War On Slush | 10 | completed | 18652.4 | 18812.4 | 160.0 |
| 3925 | Slushed Away | 10 | completed | 18813.0 | 19159.4 | 346.4 |
| 8857 | Crushing the Crowes | 10 | completed | 19177.4 | 19178.0 | 0.6 |
| 4711 | Prohibition | 10 | completed | 19189.8 | 19290.3 | 100.4 |
| 4718 | Rummage for Clues | 10 | completed | 19319.9 | 19455.9 | 136.0 |
| 5408 | A Grim Inquisition | 11 | completed | 19457.2 | 19862.4 | 405.2 |
| 4737 | Freedom at Any Cost | 11 | completed | 19863.2 | 19970.7 | 107.5 |
| 4741 | Breakout | 11 | achieved | 19990.8 |  |  |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 20202.0 | 20366.7 | 164.7 |
| 4743 | Fiery Vengeance | 11 | completed | 20387.7 | 20516.3 | 128.7 |
| 7616 | Corrupted Reconnaissance | 11 | completed | 20552.4 | 20661.2 | 108.8 |
| 7617 | Rockridge Rascals | 11 | completed | 20662.4 | 20749.0 | 86.6 |
| 7618 | Small But Effective | 11 | completed | 20749.6 | 20754.4 | 4.7 |
| 7627 | Cat Burglary | 11 | completed | 20755.0 | 20813.9 | 58.9 |
| 8842 | Invading Arachnids | 11 | completed | 20815.3 | 20976.7 | 161.4 |
| 8853 | Silk Prison | 11 | completed | 20977.5 | 21068.9 | 91.4 |
| 8816 | Unwinding Webs | 11 | completed | 21093.3 | 21191.9 | 98.6 |
| 8825 | Popping Spiders | 11 | completed | 21193.2 | 21209.4 | 16.2 |
| 6995 | Primal Extraction | 12 | accepted | 21236.0 |  |  |
| 7028 | Surf's Way Up | 12 | completed | 21238.5 | 21358.4 | 119.9 |
| 6962 | A Caring Nurturer | 12 | completed | 21367.7 | 21405.3 | 37.6 |
| 6963 | Indigenous Mapping | 12 | completed | 21406.0 | 21430.0 | 24.0 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 21634.1 | 21696.1 | 62.0 |
| 4978 | Coming in Hot! | 12 | completed | 21702.6 | 21749.1 | 46.5 |
| 4856 | The Best Offense | 12 | completed | 21749.9 | 22092.8 | 342.9 |
| 4842 | Power Surge | 12 | completed | 22113.1 | 22207.8 | 94.6 |
| 5465 | Shields Up | 12 | completed | 22208.5 | 22340.7 | 132.3 |
| 4989 | Clear a Path to Belle | 12 | completed | 22350.1 | 22552.5 | 202.4 |
| 5469 | Scientific Sampling | 12 | completed | 22572.2 | 22854.7 | 282.5 |
| 4826 | Power Struggle  | 12 | completed | 22855.3 | 22887.5 | 32.2 |
| 4984 | Death from Above | 12 | completed | 22909.9 | 22960.6 | 50.8 |
| 7635 | Augmentation Case Study | 12 | completed | 22987.4 | 23186.4 | 198.9 |
| 4987 | Spawned Out | 12 | accepted | 23187.1 |  |  |
| 5318 | Grafted Gronyx | 12 | completed | 24838.6 | 25305.0 | 466.4 |
| 4982 | Following Orders | 12 | completed | 25357.3 | 25418.4 | 61.1 |
| 8986 | A Dangerous Discovery | 13 | completed | 25419.1 | 25757.8 | 338.7 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 25767.3 | 25771.6 | 4.3 |
| 7118 | Helping Hamhorn | 13 | completed | 25797.4 | 25833.1 | 35.7 |
| 7064 | Desperate Times | 13 | completed | 25866.5 | 25918.4 | 51.9 |
| 6897 | Decontamination | 13 | completed | 25919.2 | 25959.8 | 40.6 |
| 6898 | On Chernobog's Trail | 13 | completed | 25981.8 | 26077.3 | 95.5 |
| 6899 | Ring of Fire | 13 | completed | 26078.0 | 26232.9 | 154.9 |
| 6900 | Ravenous Dusk | 13 | completed | 26233.6 | 26238.3 | 4.6 |
| 6901 | The Reaper's Harvest | 13 | completed | 26239.0 | 26260.4 | 21.3 |
| 8750 | To the City of Thayd | 13 | completed | 26282.2 | 26417.0 | 134.8 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 26442.3 | 26453.4 | 11.1 |
| 6905 | Vital Recovery | 13 | completed | 26454.7 | 26692.0 | 237.3 |
| 6902 | Ravenous Reaping | 13 | completed | 26699.2 | 26932.3 | 233.1 |
| 6903 | Sparks | 13 | completed | 26942.7 | 27049.4 | 106.7 |
| 6904 | Tinder | 13 | completed | 27050.1 | 27191.0 | 140.9 |
| 9136 | Loftite Crystal Skull | 13 | completed | 27193.1 | 27205.2 | 12.1 |
| 9160 | Housing of the Future | 14 | completed | 27235.0 | 27266.9 | 31.9 |
| 4944 | Unlikely Heroes | 14 | accepted | 27297.2 |  |  |
| 5182 | Dominion Crash Data | 14 | completed | 27699.8 | 28015.2 | 315.4 |
| 4876 | Migrant Mootation | 14 | completed | 28025.2 | 28309.7 | 284.5 |
| 4760 | The Medical Station | 14 | completed | 28320.7 | 28335.5 | 14.8 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 28366.1 | 28366.7 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 28392.4 | 28636.9 | 244.4 |
| 5187 | Ammunition Reloaded! | 14 | accepted | 28661.9 |  |  |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |
| 3915 | A Freebot Puzzle | 10 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3886 Fiery Distraction | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | kill [12526]; objective text: "Destroy the $(creature=12526)"; progress 0/1 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| turn_in_refused | 1 | 3781 Captives of the Dominion | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 154 (Dominion Ultrabot (Northern Wilds, Camp Icefury)) joined but not finished in 4 minutes (units [12526]) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (188 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | activate [13306]; objective text: "Enter the Skull's Eye Escape Pod"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4784 The Justice Assembly | the objective didn't advance in three tries | activate [17559, 17560, 17558]; objective text: "Defend $(creature=21348)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6969 Making Contact | the objective didn't advance in three tries | {:zone, 376}; objective text: "Enter the Augmentation Chamber"; progress 0/1 after 3 attempts (1 s last) |  |
| accept_refused | 1 | 3915 A Freebot Puzzle | the server didn't accept the quest | no ServerQuestStateChange Accepted from Helix's Head (13799) |  |
| turn_in_refused | 1 | 4741 Breakout | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 4987 Spawned Out | the objective didn't advance in three tries | kill [20996, 21534]; objective text: "Destroy $m(creature=20996)"; progress 333/1000 after 3 attempts (315 s last) |  |
| objective_stuck | 1 | 4944 Unlikely Heroes | the objective didn't advance in three tries | {:use_item, 12573, [19197, 19199, 19201]}; objective text: "Use the Roll Call Sheet to muster recruits"; progress 0/3 after 3 attempts (127 s last) |  |
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_dead_retry: 2
- action_set_in_combat: 6
- action_set_updates: 10
- activations: 360
- amps_taken: 11
- attackers_cleared: 145
- bags_equipped: 1
- bags_full: 136
- cast_refused_0x11: 1
- cast_refused_0xA6: 2
- cast_refused_0xA7: 59
- cast_refused_0xD: 1
- cast_refused_0xF: 190
- casts: 6030
- client_packets_received: 418391
- combat_log_entries: 22576
- creatures_avoided: 18
- csi_answered: 35
- deaths: 63
- equipped_upgrades: 21
- events_joined: 1
- events_timeout: 1
- fight_notes: 40
- fight_seconds: 7107
- fight_secs_died: 439
- fight_secs_futile: 25
- fight_secs_killed: 6453
- fight_secs_timeout: 60
- fight_secs_unproven: 130
- fights_died: 36
- fights_futile: 2
- fights_killed: 416
- fights_timeout: 1
- fights_unfinished: 50
- fights_unproven: 11
- group_quests_skipped: 10
- heals_cast: 49
- holdouts_ended: 9
- holocrypt_wakes: 48
- item_uses: 28
- items_discarded: 265
- items_sold: 71
- junk_deleted: 209
- kills: 416
- loot_granted: 918
- loot_offered: 937
- metres_straight: 132835.2136350727
- metres_walked: 132539.1958401593
- move_corrections: 1
- objective_attempts: 369
- path_missions_tried: 3
- position_resyncs: 17
- quest_abilities_granted: 17
- quest_abilities_removed: 16
- quest_ability_casts: 56
- quests_completed: 169
- repairs: 7
- rest_heals: 38
- retreats: 7
- server_warnings_by_tag: {'Ability': 8, 'Challenge': 13, 'MoveCheck': 4, 'Quest': 2, 'Terrain': 1, 'ZoneChange': 32, 'ZoneMap': 2}
- spell_cast_notes: 32
- spells_started: 26540
- taxi_flights: 5
- taxi_gate_other_world: 8
- taxi_no_margin: 21
- taxi_no_no_node_near_target: 296
- taxi_no_no_unlocked_nodes: 101
- taxi_no_no_vendor_in_reach: 315
- taxi_notes: 80
- taxi_s: 570
- teleports: 92
- time_combat_s: 7994
- time_dialog_s: 263
- time_housekeeping_s: 70
- time_loot_s: 352
- time_overhead_s: 902
- time_pump_s: 28460
- time_recover_s: 3506
- time_side_s: 150
- time_stuck_s: 3055
- time_travel_s: 14216
- time_using_s: 1405
- training_room_entries: 2
- travel_calls: 746
- turn_in_room_made: 1
- units_credited: 391
- units_missed: 32
- vacuums: 416
- xp_kill: 33307
- xp_kill_events: 476
- xp_other: 1628
- xp_quest: 61069
- xp_rest_bonus: 0
- zone_changes: 358
