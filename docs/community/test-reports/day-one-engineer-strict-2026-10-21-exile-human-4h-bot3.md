# Day one: engineer (Exile), strict mode, 2026-10-21

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `3bcf46c0` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 14462.2 s (budget 14400 s) |
| Quests | 82 completed of 122 attempted |
| Deaths | 60 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.6 |
| 4 | 347.9 |
| 5 | 613.7 |
| 6 | 1603.3 |
| 7 | 2356.8 |
| 8 | 3448.8 |
| 9 | 4436.1 |
| 10 | 5663.5 |
| 11 | 9555.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 11.1 | 143.9 | 132.8 |
| 3667 | The Tower | 3 | completed | 144.5 | 146.5 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 147.0 | 204.4 | 57.4 |
| 8961 | Wreckage Refuge | 3 | completed | 205.6 | 206.1 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 206.9 | 207.5 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 208.4 | 209.0 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 209.8 | 210.4 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 211.0 | 347.9 | 136.9 |
| 3741 | Scattered Supplies | 4 | completed | 348.6 | 369.3 | 20.7 |
| 3886 | Fiery Distraction | 4 | completed | 369.9 | 384.2 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 384.9 | 455.1 | 70.2 |
| 4526 | Spatial Anomaly | 4 | completed | 455.8 | 457.8 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 458.6 | 468.2 | 9.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 469.1 | 469.7 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 470.6 | 471.2 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 471.9 | 635.5 | 163.6 |
| 3963 | More Important Than Revenge | 5 | achieved | 636.1 |  |  |
| 8962 | A Banner Day | 5 | completed | 638.8 | 639.4 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 640.0 | 649.0 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 650.0 | 650.9 | 1.0 |
| 9153 | A Widow's Closure | 4 | completed | 977.4 | 978.0 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 979.2 | 1000.4 | 21.1 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1001.0 | 1001.6 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1002.2 | 1013.3 | 11.1 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1013.9 |  |  |
| 5317 | An Eye for the Color | 6 | completed | 1602.4 | 1603.3 | 0.8 |
| 8953 | The Algoroc Accord | 6 | completed | 1603.9 | 1618.5 | 14.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1604.5 | 1617.7 | 13.2 |
| 3780 | Deadstar Annihilation | 6 | achieved | 1619.1 |  |  |
| 4520 | Tremor Ridge Kidnappings | 6 | achieved | 1705.8 |  |  |
| 10070 | Support Training: Tanking | 6 | accepted | 1770.3 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | achieved | 1791.9 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 1815.4 | 1819.8 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1820.8 | 1826.5 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1827.5 | 3419.6 | 1592.0 |
| 6679 | Flower Brigade | 6 | achieved | 1831.1 |  |  |
| 6674 | Catch and Release | 6 | achieved | 2027.9 |  |  |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2066.1 | 2082.8 | 16.7 |
| 6671 | A Fiery Escape | 6 | achieved | 2083.4 |  |  |
| 6670 | Reclaiming Greenbough | 6 | completed | 2108.9 | 2181.6 | 72.7 |
| 6677 | Restoring the Balance | 6 | completed | 2182.2 | 2204.9 | 22.7 |
| 6678 | Dear to My Heart | 6 | completed | 2205.9 | 2208.7 | 2.8 |
| 4948 | Release the Hounds  | 6 | achieved | 2209.9 |  |  |
| 4544 | Sweep and Clear | 6 | completed | 2236.2 | 2256.2 | 20.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2256.9 | 2261.6 | 4.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 2262.8 | 2264.1 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 2264.7 | 2265.8 | 1.1 |
| 4525 | Repairing the Core | 7 | achieved | 2266.4 |  |  |
| 4527 | Irradiated Creatures | 7 | completed | 2293.1 | 2356.8 | 63.8 |
| 4946 | Dragged Off.... | 7 | completed | 2357.8 | 2371.6 | 13.8 |
| 3792 | Trapped | 7 | achieved | 2372.8 |  |  |
| 4951 | Weapons of War | 7 | completed | 2465.3 | 3647.8 | 1182.5 |
| 6619 | The Watcher's Way | 7 | completed | 2466.5 | 2470.1 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2470.7 | 2483.2 | 12.5 |
| 6620 | Predators and Prey | 7 | achieved | 2483.8 |  |  |
| 6621 | Tools of the Trade | 7 | completed | 2682.9 | 2697.8 | 14.9 |
| 6625 | Flush the Ambush | 7 | completed | 2698.7 | 2817.2 | 118.5 |
| 6624 | Composing a Toxoid | 7 | completed | 2817.8 | 3010.6 | 192.7 |
| 6623 | Stitched Together | 7 | achieved | 3012.0 |  |  |
| 6628 | A Heralded Horn | 7 | completed | 3039.1 | 3077.9 | 38.8 |
| 6629 | Watcher's Warning | 7 | achieved | 3078.5 |  |  |
| 9025 | An Explorer's Delicacy | 7 | completed | 3216.7 | 3217.3 | 0.6 |
| 6667 | Moodoo Voodoo | 8 | accepted | 3218.5 |  |  |
| 6666 | Bad Vibes | 8 | completed | 3395.3 | 3418.4 | 23.1 |
| 6668 | Science Lesson | 8 | completed | 3420.8 | 3426.4 | 5.7 |
| 6660 | Information Extraction | 8 | completed | 3427.1 | 3438.2 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 3438.8 | 3448.8 | 10.1 |
| 6662 | Grave Robbery | 8 | achieved | 3449.4 |  |  |
| 4971 | Marooned | 8 | completed | 3475.0 | 3479.8 | 4.8 |
| 3786 | Technical Difficulties | 8 | achieved | 3496.8 |  |  |
| 4952 | DRED Reckoning | 8 | completed | 3526.9 | 3559.8 | 33.0 |
| 3785 | Unwelcome Guests | 8 | completed | 3560.4 | 3647.2 | 86.7 |
| 3765 | He's the Brains | 8 | achieved | 3648.4 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 3725.9 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3726.7 | 3867.5 | 140.7 |
| 3771 | Disturbing Data | 8 | achieved | 3868.7 |  |  |
| 4714 | Miner Savior | 9 | achieved | 3898.9 |  |  |
| 5024 | Rotten Roan | 9 | completed | 4014.3 | 4025.2 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 4025.8 | 4194.7 | 168.8 |
| 4764 | A Noble Deed | 9 | completed | 4195.3 | 4199.1 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 4199.7 | 4200.3 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 4200.9 | 4201.7 | 0.8 |
| 4784 | The Justice Assembly | 9 | achieved | 4202.3 |  |  |
| 4109 | Stop the Drilling | 9 | achieved | 4222.2 |  |  |
| 7022 | Herbal Remedy | 9 | achieved | 4290.3 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 4433.0 | 4436.1 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 4436.9 | 4560.4 | 123.5 |
| 7000 | Rowsdower at Stake | 9 | achieved | 4561.0 |  |  |
| 7004 | Biting Back | 9 | achieved | 4583.0 |  |  |
| 7005 | Risky Riches | 9 | completed | 4769.1 | 4796.8 | 27.7 |
| 6968 | Gather the Crew | 10 | completed | 4798.0 | 4817.1 | 19.0 |
| 6969 | Making Contact | 10 | completed | 4817.7 | 4831.7 | 14.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 4832.3 | 4951.4 | 119.1 |
| 6970 | Follow the Data | 10 | completed | 4952.0 | 4968.7 | 16.7 |
| 6971 | A Taste of Augmentation | 10 | completed | 4969.3 | 4993.8 | 24.5 |
| 6972 | Caretaker Showdown | 10 | achieved | 4994.4 |  |  |
| 6975 | GOOPed! | 10 | accepted | 5076.9 |  |  |
| 6973 | Careful Pickings | 10 | completed | 5265.4 | 5277.5 | 12.1 |
| 5034 | The Lurking Terror | 10 | accepted | 5278.7 |  |  |
| 4723 | Thieving Skeech | 10 | achieved | 5469.0 |  |  |
| 3915 | A Freebot Puzzle | 10 | completed | 5498.4 | 5552.1 | 53.7 |
| 4711 | Prohibition | 10 | completed | 5571.9 | 5623.9 | 52.0 |
| 3927 | The War On Slush | 10 | completed | 5643.7 | 5663.5 | 19.8 |
| 3925 | Slushed Away | 10 | achieved | 5664.2 |  |  |
| 8857 | Crushing the Crowes | 10 | completed | 6471.9 | 6472.6 | 0.7 |
| 4718 | Rummage for Clues | 10 | completed | 6473.6 | 6491.1 | 17.4 |
| 9763 | [Dungeon] Protogames Preparations | 10 | accepted | 6492.2 |  |  |
| 8813 | In Memory | 10 | accepted | 6509.3 |  |  |
| 8842 | Invading Arachnids | 11 | completed | 6564.3 | 6851.2 | 287.0 |
| 8853 | Silk Prison | 11 | completed | 6871.0 | 6917.5 | 46.5 |
| 8816 | Unwinding Webs | 11 | completed | 6937.6 | 7001.4 | 63.8 |
| 8825 | Popping Spiders | 11 | achieved | 7021.8 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 7092.0 | 7198.2 | 106.2 |
| 7618 | Small But Effective | 11 | completed | 7218.0 | 7259.5 | 41.5 |
| 7627 | Cat Burglary | 11 | completed | 7279.3 | 7334.7 | 55.4 |
| 5408 | A Grim Inquisition | 11 | accepted | 7354.9 |  |  |
| 4743 | Fiery Vengeance | 11 | accepted | 8023.5 |  |  |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 8025.0 | 8516.1 | 491.0 |
| 4737 | Freedom at Any Cost | 11 | completed | 8516.9 | 8547.8 | 31.0 |
| 4741 | Breakout | 11 | accepted | 8548.6 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | achieved | 8610.1 |  |  |
| 4982 | Following Orders | 12 | accepted | 9230.3 |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| turn_in_refused | 1 | 3963 More Important Than Revenge | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (194 s last) |  |
| turn_in_refused | 1 | 3780 Deadstar Annihilation | the server didn't complete the quest | no ServerQuestStateChange Completed | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| turn_in_refused | 1 | 4520 Tremor Ridge Kidnappings | the server didn't complete the quest | no ServerQuestStateChange Completed | [#96](https://github.com/jrimmer/bezgelor/issues/96) |
| teleport_failed | 1 | 10070  | a GM teleport was refused | interacting with teleporter 71124 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10070  | a creature the quest needs has no spawn in the world data | no spawn of [70975] ("Holo-Assailant") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | activate [70975]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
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
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| turn_in_refused | 1 | 3786 Technical Difficulties | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18957]; objective text: "Kill $(creature=18957)"; progress 0/1 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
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
| objective_stuck | 1 | 5034 The Lurking Terror | the objective didn't advance in three tries | kill [14136]; objective text: "Kill the Lurking Terror"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 4723 Thieving Skeech | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 3925 Slushed Away | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 9763 [Dungeon] Protogames Preparations | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 8813 In Memory | the objective didn't advance in three tries | activate [46632]; objective text: "Find Arvine Moonleaf"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 8825 Popping Spiders | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 5408 A Grim Inquisition | the objective didn't advance in three tries | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_item_missing | 3 | 4743  |  | the quest's item 12444 is not in the bags |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | {:use_item, 12444, [17397, 17398, 17399]}; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4741 Breakout | the objective didn't advance in three tries | activate [17614]; objective text: "Disable the third $(creature=17614)"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 7616 Corrupted Reconnaissance | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| quest_item_missing | 3 | 4982  |  | the quest's item 12689 is not in the bags |  |
| objective_stuck | 1 | 4982 Following Orders | the objective didn't advance in three tries | {:use_item, 12689, [19308]}; objective text: "Use the Exile Targeting Laser on $m(creature=19308)"; progress 0/3 after 3 attempts (0 s last) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 264 (Hidden Mine (Algoroc)) joined but not finished in 4 minutes (units [21559]) |  |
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

## Counters

- action_set_dead_retry: 23
- action_set_in_combat: 87
- action_set_updates: 4
- activations: 492
- amps_taken: 0
- bags_full: 200
- cast_refused_0x33: 98
- cast_refused_0xD: 113
- cast_refused_0xF: 4
- casts: 4066
- client_packets_received: 283342
- combat_log_entries: 13967
- creatures_avoided: 13
- csi_answered: 28
- deaths: 60
- equipped_upgrades: 5
- events_finished: 2
- events_joined: 6
- events_not_started: 2
- events_timeout: 4
- fight_notes: 40
- fight_seconds: 4695
- fight_secs_died: 673
- fight_secs_futile: 40
- fight_secs_killed: 3922
- fight_secs_timeout: 60
- fights_died: 38
- fights_futile: 4
- fights_killed: 334
- fights_timeout: 1
- fights_unfinished: 43
- group_quests_skipped: 7
- holdouts_ended: 8
- holocrypt_wakes: 41
- junk_deleted: 12
- kills: 334
- loot_granted: 571
- loot_offered: 572
- objective_attempts: 248
- path_missions_completed: 1
- path_missions_tried: 25
- quest_abilities_granted: 93
- quest_abilities_removed: 11
- quest_ability_casts: 24
- quests_completed: 82
- repairs: 12
- retreats: 31
- server_warnings_by_tag: {'Ability': 110, 'Challenge': 5, 'Instance': 1, 'Quest': 1, 'Terrain': 1}
- spells_started: 15830
- teleports: 132
- time_combat_s: 4876
- time_dialog_s: 523
- time_housekeeping_s: 25
- time_loot_s: 327
- time_overhead_s: 203
- time_pump_s: 14197
- time_recover_s: 5319
- time_side_s: 1060
- time_stuck_s: 870
- time_travel_s: 339
- time_using_s: 1792
- vacuums: 271
- xp_kill: 12794
- xp_kill_events: 353
- xp_other: 2726
- xp_quest: 19397
- xp_rest_bonus: 0
- zone_changes: 297
