# Day one: esper (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `3bcf46c0` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 13794.1 s (budget 14400 s) |
| Quests | 81 completed of 121 attempted |
| Deaths | 50 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.1 |
| 4 | 560.3 |
| 5 | 1018.5 |
| 6 | 2007.1 |
| 7 | 2964.8 |
| 8 | 4345.1 |
| 9 | 5741.7 |
| 10 | 6908.5 |
| 11 | 9006.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.1 | 195.9 | 187.8 |
| 3667 | The Tower | 3 | completed | 196.4 | 198.4 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 198.9 | 287.9 | 89.0 |
| 8961 | Wreckage Refuge | 3 | completed | 288.7 | 289.3 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 290.1 | 290.7 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 291.6 | 292.2 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 293.1 | 293.6 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 294.2 | 560.3 | 266.1 |
| 3741 | Scattered Supplies | 4 | completed | 561.0 | 581.6 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 582.2 | 596.4 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 597.0 | 725.6 | 128.6 |
| 4526 | Spatial Anomaly | 4 | completed | 726.3 | 728.3 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 729.2 | 738.6 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 739.5 | 740.1 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 741.1 | 741.6 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 742.3 | 1065.3 | 322.9 |
| 3963 | More Important Than Revenge | 5 | achieved | 1065.8 |  |  |
| 8962 | A Banner Day | 5 | completed | 1068.5 | 1069.0 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1069.7 | 1078.6 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 1079.6 | 1080.6 | 1.0 |
| 9153 | A Widow's Closure | 4 | completed | 1369.6 | 1370.1 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1371.3 | 1392.6 | 21.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1393.1 | 1393.8 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1394.4 | 1405.4 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1406.0 |  |  |
| 4544 | Sweep and Clear | 6 | completed | 1972.6 | 1992.5 | 19.9 |
| 8953 | The Algoroc Accord | 6 | completed | 1993.2 | 2007.7 | 14.5 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1993.8 | 2007.1 | 13.3 |
| 3780 | Deadstar Annihilation | 6 | achieved | 2008.3 |  |  |
| 4520 | Tremor Ridge Kidnappings | 6 | achieved | 2077.7 |  |  |
| 10043 | Support Training: Healing | 6 | accepted | 2152.5 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | achieved | 2174.0 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 2197.0 | 2201.4 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 2202.4 | 2208.1 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 2209.0 | 4315.9 | 2106.9 |
| 6679 | Flower Brigade | 6 | achieved | 2212.5 |  |  |
| 6674 | Catch and Release | 6 | achieved | 2532.9 |  |  |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2571.0 | 2587.8 | 16.7 |
| 6671 | A Fiery Escape | 6 | achieved | 2588.4 |  |  |
| 6670 | Reclaiming Greenbough | 6 | completed | 2642.0 | 2762.8 | 120.8 |
| 6677 | Restoring the Balance | 6 | completed | 2763.4 | 2786.0 | 22.7 |
| 6678 | Dear to My Heart | 6 | completed | 2787.0 | 2789.8 | 2.8 |
| 4948 | Release the Hounds  | 6 | achieved | 2791.0 |  |  |
| 9164 | Touring Tremor Ridge | 6 | completed | 2817.3 | 2822.1 | 4.8 |
| 5317 | An Eye for the Color | 6 | completed | 2823.0 | 2823.9 | 0.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 2825.1 | 2826.2 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 2826.9 | 2828.0 | 1.1 |
| 4525 | Repairing the Core | 7 | achieved | 2828.5 |  |  |
| 4527 | Irradiated Creatures | 7 | completed | 2855.2 | 2950.2 | 94.9 |
| 4946 | Dragged Off.... | 7 | completed | 2951.0 | 2964.8 | 13.8 |
| 3792 | Trapped | 7 | achieved | 2966.1 |  |  |
| 4951 | Weapons of War | 7 | completed | 3113.5 | 4555.6 | 1442.1 |
| 6619 | The Watcher's Way | 7 | completed | 3114.8 | 3118.3 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 3118.9 | 3131.4 | 12.5 |
| 6620 | Predators and Prey | 7 | achieved | 3132.0 |  |  |
| 6621 | Tools of the Trade | 7 | completed | 3394.3 | 3409.3 | 14.9 |
| 6625 | Flush the Ambush | 7 | completed | 3410.2 | 3552.0 | 141.8 |
| 6624 | Composing a Toxoid | 7 | completed | 3552.6 | 3901.8 | 349.2 |
| 6623 | Stitched Together | 7 | achieved | 3903.2 |  |  |
| 6628 | A Heralded Horn | 7 | completed | 3930.3 | 3967.5 | 37.2 |
| 6629 | Watcher's Warning | 7 | achieved | 3968.1 |  |  |
| 9025 | An Explorer's Delicacy | 7 | completed | 4110.6 | 4111.2 | 0.6 |
| 6667 | Moodoo Voodoo | 8 | accepted | 4112.4 |  |  |
| 6666 | Bad Vibes | 8 | completed | 4291.6 | 4314.7 | 23.1 |
| 6668 | Science Lesson | 8 | completed | 4317.1 | 4322.7 | 5.6 |
| 6660 | Information Extraction | 8 | completed | 4323.4 | 4334.5 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 4335.1 | 4345.1 | 10.0 |
| 6662 | Grave Robbery | 8 | achieved | 4345.7 |  |  |
| 4971 | Marooned | 8 | completed | 4371.1 | 4376.0 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 4376.8 | 4377.4 | 0.7 |
| 3786 | Technical Difficulties | 8 | achieved | 4378.5 |  |  |
| 4952 | DRED Reckoning | 8 | completed | 4408.5 | 4470.7 | 62.2 |
| 3785 | Unwelcome Guests | 8 | completed | 4471.3 | 4555.0 | 83.8 |
| 3765 | He's the Brains | 8 | achieved | 4556.2 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 4687.6 |  |  |
| 4538 | Expensive Diet | 8 | completed | 4688.4 | 4839.7 | 151.3 |
| 3771 | Disturbing Data | 8 | achieved | 4840.9 |  |  |
| 4714 | Miner Savior | 9 | achieved | 4892.0 |  |  |
| 5024 | Rotten Roan | 9 | completed | 5117.5 | 5166.4 | 48.9 |
| 3912 | Roan Killers | 9 | completed | 5186.0 | 5498.3 | 312.3 |
| 4764 | A Noble Deed | 9 | completed | 5499.0 | 5502.8 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 5503.4 | 5504.0 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 5504.6 | 5505.4 | 0.8 |
| 4784 | The Justice Assembly | 9 | achieved | 5506.0 |  |  |
| 4109 | Stop the Drilling | 9 | achieved | 5584.8 |  |  |
| 7022 | Herbal Remedy | 9 | achieved | 5614.8 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 5738.5 | 5741.7 | 3.2 |
| 6999 | Hijunga Defenses | 9 | completed | 5742.4 | 5888.9 | 146.5 |
| 7000 | Rowsdower at Stake | 9 | achieved | 5889.7 |  |  |
| 7004 | Biting Back | 9 | achieved | 5912.4 |  |  |
| 7005 | Risky Riches | 9 | completed | 6056.0 | 6084.0 | 28.0 |
| 6968 | Gather the Crew | 10 | completed | 6085.3 | 6105.1 | 19.8 |
| 6969 | Making Contact | 10 | completed | 6105.9 | 6120.9 | 15.1 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 6121.7 | 6254.8 | 133.1 |
| 6970 | Follow the Data | 10 | completed | 6255.5 | 6273.1 | 17.5 |
| 6971 | A Taste of Augmentation | 10 | completed | 6273.8 | 6299.1 | 25.3 |
| 6972 | Caretaker Showdown | 10 | achieved | 6299.8 |  |  |
| 6975 | GOOPed! | 10 | accepted | 6375.5 |  |  |
| 6973 | Careful Pickings | 10 | completed | 6560.8 | 6573.2 | 12.4 |
| 5034 | The Lurking Terror | 10 | completed | 6574.5 | 6665.6 | 91.0 |
| 4723 | Thieving Skeech | 10 | achieved | 6666.4 |  |  |
| 3915 | A Freebot Puzzle | 10 | completed | 6767.3 | 6870.3 | 102.9 |
| 3927 | The War On Slush | 10 | completed | 6871.4 | 6908.5 | 37.1 |
| 3925 | Slushed Away | 10 | achieved | 6928.3 |  |  |
| 8857 | Crushing the Crowes | 10 | completed | 7255.8 | 7256.6 | 0.7 |
| 4711 | Prohibition | 10 | completed | 7257.6 | 7290.9 | 33.3 |
| 4718 | Rummage for Clues | 10 | accepted | 7311.1 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | accepted | 7431.4 |  |  |
| 8813 | In Memory | 10 | accepted | 7467.6 |  |  |
| 8842 | Invading Arachnids | 11 | completed | 7508.0 | 7665.0 | 157.0 |
| 8853 | Silk Prison | 11 | completed | 7684.8 | 7731.3 | 46.5 |
| 8816 | Unwinding Webs | 11 | completed | 7751.3 | 7796.2 | 44.9 |
| 8825 | Popping Spiders | 11 | completed | 7797.6 | 7823.4 | 25.8 |
| 7617 | Rockridge Rascals | 11 | accepted | 7843.8 |  |  |
| 5408 | A Grim Inquisition | 11 | accepted | 7935.5 |  |  |
| 4743 | Fiery Vengeance | 11 | accepted | 8350.3 |  |  |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 8351.8 | 8508.1 | 156.3 |
| 4737 | Freedom at Any Cost | 11 | completed | 8508.8 | 8539.8 | 31.0 |
| 4741 | Breakout | 11 | accepted | 8540.6 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 8613.4 |  |  |
| 4982 | Following Orders | 12 | accepted | 8712.0 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| turn_in_refused | 1 | 3963 More Important Than Revenge | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (185 s last) |  |
| turn_in_refused | 1 | 3780 Deadstar Annihilation | the server didn't complete the quest | no ServerQuestStateChange Completed | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| turn_in_refused | 1 | 4520 Tremor Ridge Kidnappings | the server didn't complete the quest | no ServerQuestStateChange Completed | [#96](https://github.com/jrimmer/bezgelor/issues/96) |
| teleport_failed | 1 | 10043  | a GM teleport was refused | interacting with teleporter 71123 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10043  | a creature the quest needs has no spawn in the world data | no spawn of [70967] ("M.A.C.") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| turn_in_refused | 1 | 10126 Expedition: They Came from Fragment Zero! | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6679 Flower Brigade | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6674 Catch and Release | the server didn't complete the quest | no ServerQuestStateChange Completed | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 6671 A Fiery Escape | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 4948 Release the Hounds  | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 4525 Repairing the Core | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 3792 Trapped | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 6620 Predators and Prey | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6623 Stitched Together | the server didn't complete the quest | no ServerQuestStateChange Completed | [#127](https://github.com/jrimmer/bezgelor/issues/127) |
| turn_in_refused | 1 | 6629 Watcher's Warning | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (3 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| turn_in_refused | 1 | 6662 Grave Robbery | the server didn't complete the quest | no ServerQuestStateChange Completed | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| turn_in_refused | 1 | 3786 Technical Difficulties | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 3765 He's the Brains | the server didn't complete the quest | no ServerQuestStateChange Completed | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 3771 Disturbing Data | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 4714 Miner Savior | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 4784 The Justice Assembly | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 4109 Stop the Drilling | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 7022 Herbal Remedy | the server didn't complete the quest | no ServerQuestStateChange Completed | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| turn_in_refused | 1 | 7000 Rowsdower at Stake | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 7004 Biting Back | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6972 Caretaker Showdown | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| spell_not_known | 3 | 6975  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 69964 (base 47040): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6975 GOOPed! | the objective didn't advance in three tries | {:spell, 69964, [32789, 32790, 32791, 32792, 33785, 33786, 32683, 32684, 33184, 33968, 33969, 33787, 61526, 32685, 32686, 46643]}; objective text: "GOOP Augmented Creatures and Constructs"; progress 0/10 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 4723 Thieving Skeech | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 3925 Slushed Away | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 4718 Rummage for Clues | the objective didn't advance in three tries | {:mixed, [17269], []}; objective text: "Search for $(vitem=415) in $m(creature=17269)"; progress 1/4 after 3 attempts (1 s last) |  |
| turn_in_refused | 1 | 9763 [Dungeon] Protogames Preparations | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 8813 In Memory | the objective didn't advance in three tries | activate [46632]; objective text: "Find Arvine Moonleaf"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7617 Rockridge Rascals | the objective didn't advance in three tries | {:mixed, [], [37336]}; objective text: "Recover $(vitem=425) from $(creature=37336)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5408 A Grim Inquisition | the objective didn't advance in three tries | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4741 Breakout | the objective didn't advance in three tries | activate [17614]; objective text: "Disable the third $(creature=17614)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7616 Corrupted Reconnaissance | the objective didn't advance in three tries | kill [37320]; objective text: "Kill $(creature=37320)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 49 (Pikefall Expedition (Algoroc, Demonclaw Pass)) joined but not finished in 4 minutes (units [22287, 21809, 18628]) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 43 (Tempest Refuge Invasion (Galeras)) joined but not finished in 4 minutes (units [19287, 22192, 22193, 37395]) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 401 (Zombie Invasion (Whitevale)) joined but not finished in 4 minutes (units []) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 784 (type 0, object 103) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 791 (type 7, object 17) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 797 (type 6, object 21) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 802 (type 5, object 22) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 804 (type 4, object 11) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 805 (type 0, object 104) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 200 (type 7, object 5) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 208 (type 0, object 38) not completed |  |
| holdout_not_started | 1 |  | a holdout didn't start from its beacon | holdout 256: activating beacon 14050 sent no ServerPathSoldierHoldoutStatus |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 256 (type 0, object 26) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 267 (type 0, object 28) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 314 (type 0, object 22) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 315 (type 7, object 9) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 679 (type 5, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 685 (type 7, object 7) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 716 (type 7, object 11) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 717 (type 6, object 15) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 830 (type 4, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1028 (type 7, object 27) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1029 (type 4, object 26) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 3170 (type 4, object 154) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 3172 (type 5, object 215) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 3174 (type 4, object 155) not completed |  |

## Counters

- action_set_dead_retry: 16
- action_set_in_combat: 163
- action_set_updates: 3
- activations: 473
- amps_taken: 0
- bags_full: 194
- cast_refused_0x33: 326
- cast_refused_0xB6: 443
- cast_refused_0xD: 18
- cast_refused_0xF: 5
- casts: 5773
- client_packets_received: 221770
- combat_log_entries: 8737
- creatures_avoided: 4
- csi_answered: 28
- deaths: 50
- equipped_upgrades: 2
- events_finished: 3
- events_joined: 6
- events_not_started: 2
- events_timeout: 3
- fight_notes: 40
- fight_seconds: 5841
- fight_secs_died: 113
- fight_secs_futile: 1111
- fight_secs_killed: 4617
- fights_died: 15
- fights_futile: 88
- fights_killed: 338
- fights_unfinished: 103
- group_quests_skipped: 7
- heals_cast: 888
- holdouts_ended: 8
- holocrypt_wakes: 29
- junk_deleted: 10
- kills: 338
- loot_granted: 628
- loot_offered: 633
- objective_attempts: 248
- path_missions_tried: 25
- quest_abilities_granted: 59
- quest_abilities_removed: 10
- quest_ability_casts: 25
- quests_completed: 81
- repairs: 9
- rest_heals: 316
- retreats: 19
- server_warnings_by_tag: {'Ability': 179, 'Challenge': 14, 'Instance': 1, 'Quest': 1, 'Terrain': 1}
- spells_started: 13707
- teleports: 122
- time_combat_s: 6049
- time_dialog_s: 475
- time_housekeeping_s: 34
- time_loot_s: 315
- time_overhead_s: 203
- time_pump_s: 13600
- time_recover_s: 3186
- time_side_s: 1348
- time_stuck_s: 674
- time_travel_s: 303
- time_using_s: 1882
- vacuums: 282
- xp_kill: 13179
- xp_kill_events: 324
- xp_other: 3800
- xp_quest: 19399
- xp_rest_bonus: 0
- zone_changes: 283
