# Day one: warrior (Exile), strict mode, 2026-10-15

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `482a3a49` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 7209.9 s (budget 7200 s) |
| Quests | 112 completed of 125 attempted |
| Deaths | 44 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m DAY_ONE_CLASSES=warrior ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.1 |
| 4 | 506.9 |
| 5 | 883.8 |
| 6 | 1200.2 |
| 7 | 2086.4 |
| 8 | 2507.4 |
| 9 | 3397.3 |
| 10 | 4915.0 |
| 11 | 5558.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 5.4 | 212.0 | 206.6 |
| 8961 | Wreckage Refuge | 3 | completed | 212.9 | 213.5 | 0.6 |
| 3667 | The Tower | 3 | completed | 214.3 | 216.2 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 216.8 | 322.5 | 105.7 |
| 10138 | Stormy Weather | 3 | completed | 323.4 | 324.0 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 324.9 | 325.5 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 326.3 | 326.9 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 327.4 | 506.9 | 179.5 |
| 3741 | Scattered Supplies | 4 | completed | 507.6 | 528.2 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 528.7 | 543.0 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 543.7 | 680.5 | 136.7 |
| 4526 | Spatial Anomaly | 4 | completed | 681.2 | 683.2 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 684.0 | 693.5 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 694.5 | 695.0 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 696.0 | 696.6 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 697.3 | 903.3 | 206.1 |
| 3963 | More Important Than Revenge | 5 | completed | 903.9 | 906.5 | 2.6 |
| 3781 | Captives of the Dominion | 5 | completed | 907.3 | 913.5 | 6.2 |
| 8962 | A Banner Day | 5 | completed | 914.3 | 914.9 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 915.9 | 916.9 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | accepted | 917.4 |  |  |
| 9153 | A Widow's Closure | 4 | completed | 1159.8 | 1160.4 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1161.6 | 1176.4 | 14.9 |
| 4948 | Release the Hounds  | 6 | completed | 1177.4 | 1188.1 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 1188.7 | 1198.9 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1199.5 | 1200.2 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1200.7 | 1211.7 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1212.3 |  |  |
| 5317 | An Eye for the Color | 6 | completed | 1774.2 | 1775.0 | 0.8 |
| 8953 | The Algoroc Accord | 6 | completed | 1775.6 | 1776.2 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1776.8 | 1822.8 | 46.0 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1823.4 | 1827.7 | 4.2 |
| 10070 | Support Training: Tanking | 6 | accepted | 1828.3 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1891.5 | 1896.1 | 4.6 |
| 6680 | Nature's Nightlight | 6 | completed | 1898.8 | 1903.2 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 1904.2 | 1909.8 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 1910.7 | 2508.0 | 597.3 |
| 6679 | Flower Brigade | 6 | completed | 1914.3 | 2062.8 | 148.6 |
| 6674 | Catch and Release | 6 | completed | 2063.9 | 2086.4 | 22.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2087.1 | 2104.2 | 17.0 |
| 6671 | A Fiery Escape | 6 | accepted | 2104.9 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 2110.4 | 2113.5 | 3.1 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2114.6 | 2180.8 | 66.1 |
| 6677 | Restoring the Balance | 6 | completed | 2181.3 | 2203.9 | 22.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 2205.1 | 2206.3 | 1.2 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2206.9 | 2211.6 | 4.7 |
| 4519 | Protostar SOS | 7 | completed | 2212.3 | 2213.3 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 2213.9 | 2225.0 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2225.6 | 2233.0 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2233.6 | 2284.4 | 50.8 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2285.2 | 2299.7 | 14.6 |
| 4536 | Yeti Extermination | 7 | completed | 2300.3 | 2341.1 | 40.8 |
| 4946 | Dragged Off.... | 7 | completed | 2341.7 | 2355.8 | 14.1 |
| 4951 | Weapons of War | 7 | completed | 2357.0 | 2365.2 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 2366.4 | 2369.9 | 3.5 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2370.5 | 2382.9 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 2383.5 | 2507.4 | 124.0 |
| 6621 | Tools of the Trade | 7 | completed | 2508.7 | 2523.6 | 14.9 |
| 6623 | Stitched Together | 7 | completed | 2524.4 | 2535.7 | 11.3 |
| 6628 | A Heralded Horn | 7 | completed | 2536.5 | 2570.1 | 33.6 |
| 6629 | Watcher's Warning | 7 | completed | 2570.7 | 2680.1 | 109.5 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2681.1 | 2681.6 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2682.8 | 2704.5 | 21.7 |
| 6797 | Tampered Signals | 8 | completed | 2705.1 | 2717.6 | 12.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2718.1 | 2762.2 | 44.1 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted | 2763.1 |  |  |
| 6660 | Information Extraction | 8 | completed | 2956.6 | 2986.9 | 30.3 |
| 6661 | Moodie Necropsy | 8 | completed | 2987.5 | 2997.5 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2998.1 | 3006.6 | 8.5 |
| 6663 | Relic Calling | 8 | completed | 3007.2 | 3029.9 | 22.7 |
| 6668 | Science Lesson | 8 | completed | 3030.5 | 3035.9 | 5.4 |
| 6666 | Bad Vibes | 8 | completed | 3036.5 | 3043.5 | 7.0 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 3044.4 | 3047.0 | 2.6 |
| 6667 | Moodoo Voodoo | 8 | accepted | 3047.6 |  |  |
| 6665 | Vegging Out | 8 | completed | 3341.3 | 3397.3 | 56.0 |
| 6659 | A Visit to the Doctor | 8 | completed | 3398.4 | 3399.6 | 1.2 |
| 4971 | Marooned | 8 | completed | 3400.8 | 3405.5 | 4.8 |
| 3786 | Technical Difficulties | 8 | completed | 3422.2 | 3437.2 | 14.9 |
| 4952 | DRED Reckoning | 8 | accepted | 3437.8 |  |  |
| 3771 | Disturbing Data | 8 | completed | 3470.7 | 3484.9 | 14.2 |
| 3785 | Unwelcome Guests | 8 | completed | 3485.5 | 3582.1 | 96.6 |
| 3765 | He's the Brains | 8 | accepted | 3582.7 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | accepted | 3726.1 |  |  |
| 4538 | Expensive Diet | 8 | completed | 3924.5 | 4134.7 | 210.3 |
| 4714 | Miner Savior | 9 | completed | 4135.7 | 4224.5 | 88.8 |
| 5024 | Rotten Roan | 9 | completed | 4225.2 | 4236.0 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 4236.6 | 4554.5 | 317.9 |
| 4764 | A Noble Deed | 9 | completed | 4555.1 | 4558.9 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 4559.5 | 4560.1 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 4560.7 | 4561.2 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 4562.3 | 4595.1 | 32.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted | 4615.3 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 4752.1 | 4755.2 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 4755.8 | 4915.0 | 159.2 |
| 7000 | Rowsdower at Stake | 9 | completed | 4915.8 | 4925.7 | 10.0 |
| 7002 | Breaking Free | 9 | completed | 4926.3 | 4935.4 | 9.1 |
| 7055 | Wayfarer's Passage | 9 | completed | 4936.4 | 4938.5 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 4939.6 | 4959.4 | 19.9 |
| 7004 | Biting Back | 9 | completed | 4960.0 | 5118.0 | 158.0 |
| 7006 | On to Sylvan Glade | 9 | completed | 5119.1 | 5121.1 | 2.0 |
| 7022 | Herbal Remedy | 9 | completed | 5121.7 | 5128.4 | 6.7 |
| 7357 | Trials of a Matria | 9 | completed | 5129.0 | 5130.3 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 5130.9 | 5150.1 | 19.1 |
| 7024 | Sylvan Test of Courage | 9 | completed | 5150.7 | 5178.0 | 27.4 |
| 7025 | Sylvan Test of Heart | 9 | completed | 5178.6 | 5260.3 | 81.6 |
| 6968 | Gather the Crew | 10 | completed | 5281.0 | 5318.5 | 37.5 |
| 6969 | Making Contact | 10 | completed | 5319.1 | 5332.9 | 13.8 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 5333.5 | 5463.9 | 130.4 |
| 6970 | Follow the Data | 10 | completed | 5464.5 | 5481.5 | 17.1 |
| 6971 | A Taste of Augmentation | 10 | completed | 5482.1 | 5506.8 | 24.7 |
| 6972 | Caretaker Showdown | 10 | completed | 5507.4 | 5558.9 | 51.5 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 5559.8 | 5560.3 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 5561.5 | 5791.7 | 230.1 |
| 6973 | Careful Pickings | 10 | completed | 5792.9 | 5804.9 | 12.1 |
| 5034 | The Lurking Terror | 10 | completed | 5806.2 | 5858.7 | 52.6 |
| 4723 | Thieving Skeech | 10 | completed | 5859.4 | 5872.9 | 13.5 |
| 3915 | A Freebot Puzzle | 10 | completed | 5873.7 | 5925.6 | 51.8 |
| 4711 | Prohibition | 10 | completed | 5945.3 | 5998.6 | 53.3 |
| 3927 | The War On Slush | 10 | completed | 5999.2 | 6232.3 | 233.2 |
| 3925 | Slushed Away | 10 | completed | 6253.0 | 6626.9 | 374.0 |
| 8857 | Crushing the Crowes | 10 | completed | 6627.5 | 6628.1 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 6628.9 | 6640.7 | 11.7 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | accepted | 6641.6 |  |  |
| 5408 | A Grim Inquisition | 11 | accepted | 6801.4 |  |  |
| 4743 | Fiery Vengeance | 11 | accepted | 7209.7 |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 3 | 3780  | a creature the quest needs has no spawn in the world data | no spawn of [20811, 20792, 20793, 20806, 61523, 61551, 13669] ("Deadstar Trained Dagun{p:Deadstar Trained Dagun}", "Deadstar Brawler", "Deadstar Rifleman{p:Deadstar Riflemen}") in world 426 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3780 Deadstar Annihilation | the objective didn't advance in three tries | kill [20811, 20792, 20793, 20806, 61523, 61551, 13669]; objective text: "INVISIBLE"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 3780  | a creature the quest needs has no spawn in the world data | no spawn of [13669] ("Lieutenant Pragg") in world 426 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3780 Deadstar Annihilation | the objective didn't advance in three tries | kill [13669]; objective text: "Kill $(creature=13669)"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (186 s last) |  |
| teleport_failed | 3 | 10070  | a GM teleport was refused | interacting with teleporter 71124 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | {:training_room, 4819}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10070  | a creature the quest needs has no spawn in the world data | no spawn of [70975] ("Holo-Assailant") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | activate [70975]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 940/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | the objective didn't advance in three tries | kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 13866 (type 2) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| no_live_target | 3 | 4952  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [18957] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18957]; objective text: "Kill $(creature=18957)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 4952  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [18958] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18958]; objective text: "Kill $(creature=18958)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 4952 DRED Reckoning | only blocked or optional objectives were left | objectives left: #0 7010 (type 2), #1 7011 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 3765  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13081] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3765 He's the Brains | the objective didn't advance in three tries | kill [13081]; objective text: "Kill $(creature=13081)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 3765 He's the Brains | only blocked or optional objectives were left | objectives left: #0 4848 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3889 WANTED: Demonclaw [GROUP 2+] | the objective didn't advance in three tries | kill [13639]; objective text: "Find and kill $(creature=13639)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 3889 WANTED: Demonclaw [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 5057 (type 2) |  |
| objective_stuck | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | the objective didn't advance in three tries | kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 12705 (type 2) |  |
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld or ServerLoadingScreen for world 51 {2773.578464461624, -931.9553, -2448.0213157021485}; server said [""] |  |
| objective_stuck | 1 | 3913 WANTED: Blackpaw [GROUP 2+] | the objective didn't advance in three tries | kill [13803]; objective text: "Kill $(creature=13803)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 3913 WANTED: Blackpaw [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 5097 (type 2) |  |
| objective_stuck | 1 | 5408 A Grim Inquisition | the objective didn't advance in three tries | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 5408 A Grim Inquisition | only blocked or optional objectives were left | objectives left: #1 7910 (type 2) |  |

## Counters

- action_set_in_combat: 13
- action_set_updates: 6
- activations: 318
- amps_taken: 8
- bags_full: 155
- cast_refused_0x33: 114
- cast_refused_0xF: 172
- casts: 6227
- client_packets_received: 193994
- combat_log_entries: 8167
- creatures_avoided: 5
- csi_answered: 32
- deaths: 44
- equipped_upgrades: 7
- events_not_started: 1
- fight_notes: 18
- fight_seconds: 3313
- fight_secs_died: 364
- fight_secs_futile: 98
- fight_secs_killed: 2851
- fights_died: 14
- fights_futile: 4
- fights_killed: 254
- fights_unfinished: 18
- holdouts_ended: 3
- junk_deleted: 10
- kills: 254
- loot_granted: 460
- loot_offered: 468
- objective_attempts: 275
- path_missions_completed: 3
- path_missions_tried: 3
- quest_abilities_granted: 10
- quest_abilities_removed: 9
- quest_ability_casts: 23
- quests_completed: 112
- repairs: 7
- retreats: 18
- server_warnings_by_tag: {'Ability': 13, 'Challenge': 5, 'Instance': 3}
- spells_started: 13638
- teleports: 77
- time_combat_s: 3441
- time_dialog_s: 88
- time_housekeeping_s: 9
- time_loot_s: 246
- time_overhead_s: 243
- time_pump_s: 7111
- time_recover_s: 2115
- time_side_s: 74
- time_stuck_s: 1147
- time_travel_s: 268
- time_using_s: 727
- vacuums: 201
- xp_kill: 10047
- xp_kill_events: 297
- xp_other: 1115
- xp_quest: 28516
- xp_rest_bonus: 0
- zone_changes: 247
