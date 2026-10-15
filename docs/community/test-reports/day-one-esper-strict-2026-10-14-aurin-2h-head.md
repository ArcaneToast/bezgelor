# Day one: esper (Exile, aurin), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `482a3a49` |
| Race | aurin |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 7207.8 s (budget 7200 s) |
| Quests | 118 completed of 128 attempted |
| Deaths | 27 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m DAY_ONE_CLASSES=esper DAY_ONE_RACE=aurin ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.1 |
| 4 | 240.4 |
| 5 | 602.4 |
| 6 | 1076.5 |
| 7 | 1548.9 |
| 8 | 2706.8 |
| 9 | 3522.4 |
| 10 | 4455.2 |
| 11 | 5160.0 |
| 12 | 7006.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6296 | Nature's Uprising | 3 | completed | 6.6 | 102.4 | 95.8 |
| 8804 | The Arboretum | 3 | completed | 103.0 | 166.9 | 63.9 |
| 6298 | Living Batteries | 3 | completed | 167.6 | 224.8 | 57.3 |
| 6301 | Root Resuscitation | 3 | completed | 225.4 | 233.2 | 7.8 |
| 6302 | Waking Elderoot | 3 | completed | 233.8 | 237.7 | 4.0 |
| 10137 | Crazy Experiments | 3 | completed | 238.4 | 238.9 | 0.6 |
| 8978 | Trampled Under Hoof | 3 | completed | 239.8 | 240.4 | 0.6 |
| 8970 | Perils of Alchemy | 3 | completed | 241.2 | 241.8 | 0.6 |
| 7540 | Elderoot's Request | 4 | completed | 242.8 | 462.3 | 219.5 |
| 6304 | Save the Keepers | 4 | completed | 243.5 | 266.1 | 22.5 |
| 6306 | Mender Bender | 4 | completed | 266.6 | 278.2 | 11.6 |
| 6303 | A Plagued Forest | 4 | completed | 278.8 | 422.3 | 143.5 |
| 6305 | Queen of the Blight | 4 | completed | 422.9 | 461.5 | 38.6 |
| 8784 | Everything You Ever Wanted to Know | 4 | completed | 463.0 | 464.8 | 1.8 |
| 6335 | Taking the Offensive | 5 | completed | 465.3 | 466.3 | 1.0 |
| 6310 | Arwick's Revenge | 5 | completed | 466.9 | 569.2 | 102.4 |
| 6312 | Dominion's Demise | 5 | completed | 569.8 | 603.2 | 33.4 |
| 8977 | For the Glory of the Dominion | 5 | completed | 604.2 | 604.8 | 0.6 |
| 6311 | No Escape | 5 | completed | 605.5 | 609.3 | 3.9 |
| 6844 | The Path to Celestion | 6 | completed | 610.5 | 841.9 | 231.4 |
| 6671 | A Fiery Escape | 6 | accepted | 842.5 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 847.1 | 849.8 | 2.8 |
| 6674 | Catch and Release | 6 | completed | 850.5 | 892.0 | 41.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 911.6 | 928.3 | 16.7 |
| 6670 | Reclaiming Greenbough | 6 | completed | 928.9 | 1053.3 | 124.5 |
| 6677 | Restoring the Balance | 6 | completed | 1053.9 | 1076.5 | 22.6 |
| 10072 | Support Training: Healing | 6 | accepted | 1077.1 |  |  |
| 6679 | Flower Brigade | 6 | completed | 1140.7 | 1368.3 | 227.5 |
| 8860 | The Protectors of Celestion | 6 | completed | 1368.8 | 2707.4 | 1338.5 |
| 9087 | Touring Woodhaven | 6 | completed | 1372.7 | 1378.3 | 5.7 |
| 6680 | Nature's Nightlight | 6 | completed | 1379.3 | 1383.7 | 4.4 |
| 4949 | Tree Hugger | 6 | completed | 1384.9 | 1400.3 | 15.5 |
| 4948 | Release the Hounds  | 6 | completed | 1401.3 | 1412.0 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 1412.6 | 1422.8 | 10.2 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1423.4 | 1428.0 | 4.5 |
| 9452 | Venture into Algoroc! | 6 | completed | 1430.6 | 1431.8 | 1.2 |
| 5410 | Serve and Protect | 6 | completed | 1432.4 | 1433.0 | 0.6 |
| 3780 | Deadstar Annihilation | 6 | completed | 1433.6 | 1499.4 | 65.8 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1500.0 | 1548.9 | 48.9 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1549.6 | 1550.4 | 0.8 |
| 4541 | Troublesome Tremors | 6 | completed | 1551.2 | 1562.5 | 11.3 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1563.1 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 2130.7 | 2131.3 | 0.6 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2131.9 | 2136.7 | 4.7 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2137.3 | 2141.5 | 4.2 |
| 5317 | An Eye for the Color | 6 | completed | 2142.4 | 2143.2 | 0.8 |
| 4519 | Protostar SOS | 7 | completed | 2143.8 | 2144.8 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 2145.4 | 2156.5 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2157.1 | 2164.6 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2165.1 | 2241.0 | 75.8 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2241.7 | 2256.3 | 14.6 |
| 4536 | Yeti Extermination | 7 | completed | 2256.9 | 2302.5 | 45.6 |
| 4946 | Dragged Off.... | 7 | completed | 2303.1 | 2317.2 | 14.1 |
| 4951 | Weapons of War | 7 | completed | 2318.4 | 2326.6 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 2327.8 | 2331.3 | 3.5 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2331.9 | 2344.3 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 2344.9 | 2706.8 | 361.9 |
| 6621 | Tools of the Trade | 7 | completed | 2708.0 | 2722.9 | 14.9 |
| 6623 | Stitched Together | 7 | completed | 2723.8 | 2754.1 | 30.3 |
| 6628 | A Heralded Horn | 7 | completed | 2754.9 | 2791.0 | 36.1 |
| 6629 | Watcher's Warning | 7 | completed | 2791.6 | 2902.3 | 110.7 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2903.3 | 2903.8 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2905.0 | 2926.7 | 21.7 |
| 6797 | Tampered Signals | 8 | completed | 2927.3 | 2958.8 | 31.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 2978.4 | 3034.9 | 56.5 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 3035.8 | 3244.5 | 208.7 |
| 6659 | A Visit to the Doctor | 8 | completed | 3245.3 | 3246.5 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 3247.1 | 3258.4 | 11.3 |
| 6661 | Moodie Necropsy | 8 | completed | 3259.0 | 3268.9 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 3269.5 | 3278.0 | 8.5 |
| 6663 | Relic Calling | 8 | completed | 3278.6 | 3317.7 | 39.0 |
| 6668 | Science Lesson | 8 | completed | 3318.3 | 3323.7 | 5.4 |
| 6666 | Bad Vibes | 8 | completed | 3324.3 | 3331.3 | 7.0 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 3332.2 | 3334.8 | 2.6 |
| 6667 | Moodoo Voodoo | 8 | accepted | 3335.4 |  |  |
| 6665 | Vegging Out | 8 | completed | 3618.1 | 3657.3 | 39.2 |
| 4971 | Marooned | 8 | completed | 3658.5 | 3663.3 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 3664.1 | 3664.7 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 3665.9 | 3680.8 | 14.9 |
| 4952 | DRED Reckoning | 8 | accepted | 3681.4 |  |  |
| 3771 | Disturbing Data | 8 | completed | 3714.4 | 3728.6 | 14.2 |
| 3785 | Unwelcome Guests | 8 | completed | 3729.2 | 3797.2 | 68.0 |
| 3765 | He's the Brains | 8 | accepted | 3797.8 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 3900.4 | 4039.8 | 139.4 |
| 3782 | Dead Silence | 8 | completed | 4040.4 | 4042.5 | 2.0 |
| 4538 | Expensive Diet | 8 | completed | 4043.4 | 4153.6 | 110.2 |
| 4714 | Miner Savior | 9 | completed | 4154.5 | 4232.5 | 78.0 |
| 5024 | Rotten Roan | 9 | completed | 4233.2 | 4244.0 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 4244.6 | 4449.6 | 205.0 |
| 4764 | A Noble Deed | 9 | completed | 4450.3 | 4454.0 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 4454.6 | 4455.2 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 4456.0 | 4456.5 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 4457.6 | 4471.4 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | completed | 4472.6 | 4643.0 | 170.4 |
| 6998 | Gargantuan Tale | 9 | completed | 4643.6 | 4646.7 | 3.1 |
| 6999 | Hijunga Defenses | 9 | completed | 4647.3 | 4751.8 | 104.5 |
| 7000 | Rowsdower at Stake | 9 | completed | 4752.4 | 4762.4 | 9.9 |
| 7002 | Breaking Free | 9 | completed | 4763.0 | 4772.0 | 9.1 |
| 7055 | Wayfarer's Passage | 9 | completed | 4773.0 | 4775.2 | 2.2 |
| 7003 | Swapping Troubles | 9 | completed | 4776.3 | 4796.1 | 19.9 |
| 7004 | Biting Back | 9 | completed | 4796.7 | 4881.6 | 84.8 |
| 7006 | On to Sylvan Glade | 9 | completed | 4882.6 | 4884.6 | 2.0 |
| 7022 | Herbal Remedy | 9 | completed | 4885.2 | 4892.0 | 6.7 |
| 7357 | Trials of a Matria | 9 | completed | 4892.5 | 4893.9 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 4894.5 | 4913.6 | 19.1 |
| 7024 | Sylvan Test of Courage | 9 | completed | 4914.2 | 4937.6 | 23.4 |
| 7025 | Sylvan Test of Heart | 9 | completed | 4938.2 | 4975.6 | 37.4 |
| 6968 | Gather the Crew | 10 | completed | 4995.3 | 5013.7 | 18.5 |
| 6969 | Making Contact | 10 | completed | 5014.3 | 5028.1 | 13.8 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 5028.7 | 5161.3 | 132.6 |
| 6970 | Follow the Data | 10 | completed | 5161.9 | 5178.9 | 17.0 |
| 6971 | A Taste of Augmentation | 10 | completed | 5179.6 | 5204.2 | 24.7 |
| 6972 | Caretaker Showdown | 10 | completed | 5204.8 | 5251.2 | 46.4 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 5251.9 | 5252.5 | 0.6 |
| 6975 | GOOPed! | 10 | completed | 5253.7 | 5410.2 | 156.5 |
| 6973 | Careful Pickings | 10 | completed | 5411.5 | 5423.5 | 12.1 |
| 5034 | The Lurking Terror | 10 | accepted | 5424.7 |  |  |
| 4723 | Thieving Skeech | 10 | completed | 5621.5 | 5673.0 | 51.5 |
| 3915 | A Freebot Puzzle | 10 | completed | 5692.9 | 5727.3 | 34.4 |
| 4711 | Prohibition | 10 | completed | 5728.0 | 5779.7 | 51.7 |
| 3927 | The War On Slush | 10 | completed | 5799.4 | 5972.1 | 172.8 |
| 3925 | Slushed Away | 10 | completed | 5972.7 | 6479.2 | 506.4 |
| 8857 | Crushing the Crowes | 10 | completed | 6479.8 | 6480.4 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 6481.2 | 6492.9 | 11.7 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 6493.9 | 6662.9 | 169.1 |
| 5408 | A Grim Inquisition | 11 | accepted | 6664.2 |  |  |
| 4743 | Fiery Vengeance | 11 | accepted | 6927.0 |  |  |
| 4029 | Choppin' Down Stumpkins | 11 | achieved | 7094.5 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 7540 Elderoot's Request | the objective didn't advance in three tries | {:quest, 6305}; objective text: "Help $(creature=27725)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7540 Elderoot's Request | the objective didn't advance in three tries | {:quest, 6306}; objective text: "Help $(creature=28789)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7540 Elderoot's Request | only blocked or optional objectives were left | objectives left: #0 13654 (type 24), #1 13655 (type 24) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1513 (type 0, object 245) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1514 (type 0, object 246) not completed |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| teleport_failed | 3 | 10072  | a GM teleport was refused | interacting with teleporter 71123 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | {:training_room, 4821}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10072  | a creature the quest needs has no spawn in the world data | no spawn of [70967] ("M.A.C.") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 2068/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (189 s last) |  |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 4952  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [18957] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18957]; objective text: "Kill $(creature=18957)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 4952  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [18958] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18958]; objective text: "Kill $(creature=18958)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 4952 DRED Reckoning | only blocked or optional objectives were left | objectives left: #0 7010 (type 2), #1 7011 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 3765  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13081] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3765 He's the Brains | the objective didn't advance in three tries | kill [13081]; objective text: "Kill $(creature=13081)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 3765 He's the Brains | only blocked or optional objectives were left | objectives left: #0 4848 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 5034 The Lurking Terror | the objective didn't advance in three tries | kill [14136]; objective text: "Kill the Lurking Terror"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 5034 The Lurking Terror | only blocked or optional objectives were left | objectives left: #0 7193 (type 2) |  |
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld or ServerLoadingScreen for world 51 {4115.617423183874, -1056.605, -4043.5291465014348}; server said [""] |  |
| objective_stuck | 1 | 5408 A Grim Inquisition | the objective didn't advance in three tries | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 5408 A Grim Inquisition | only blocked or optional objectives were left | objectives left: #1 7910 (type 2) |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | activate [17397, 17398, 17399]; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (65 s last) |  |
| quest_not_achieved | 1 | 4743 Fiery Vengeance | only blocked or optional objectives were left | objectives left: #0 6553 (type 14), #1 7616 (type 12), #2 7617 (type 12), #3 7618 (type 12) |  |

## Counters

- action_set_in_combat: 4
- action_set_updates: 7
- activations: 322
- amps_taken: 9
- bags_full: 171
- cast_refused_0x33: 271
- cast_refused_0xB6: 374
- casts: 4353
- client_packets_received: 165367
- combat_log_entries: 6302
- csi_answered: 31
- deaths: 27
- doors: 3
- equipped_upgrades: 5
- events_not_started: 1
- fight_notes: 36
- fight_seconds: 4410
- fight_secs_died: 8
- fight_secs_futile: 299
- fight_secs_killed: 3323
- fight_secs_timeout: 780
- fights_died: 2
- fights_futile: 21
- fights_killed: 256
- fights_timeout: 13
- fights_unfinished: 36
- heals_cast: 442
- holdouts_ended: 3
- junk_deleted: 15
- kills: 256
- loot_granted: 443
- loot_offered: 443
- objective_attempts: 281
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 10
- quest_abilities_removed: 9
- quest_ability_casts: 23
- quests_completed: 118
- repairs: 5
- rest_heals: 121
- retreats: 8
- server_warnings_by_tag: {'Ability': 4, 'Challenge': 8, 'Instance': 3}
- shields_cast: 51
- spells_started: 9602
- teleports: 70
- time_combat_s: 4526
- time_dialog_s: 76
- time_housekeeping_s: 7
- time_loot_s: 249
- time_overhead_s: 245
- time_pump_s: 7110
- time_recover_s: 1078
- time_side_s: 32
- time_stuck_s: 1204
- time_travel_s: 260
- time_using_s: 733
- vacuums: 205
- xp_kill: 12410
- xp_kill_events: 286
- xp_other: 846
- xp_quest: 30477
- xp_rest_bonus: 0
- zone_changes: 223
