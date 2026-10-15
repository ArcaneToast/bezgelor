# Day one: esper (Exile, aurin), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `11203e63` |
| Race | aurin |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 7220.9 s (budget 7200 s) |
| Quests | 103 completed of 117 attempted |
| Deaths | 34 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m DAY_ONE_CLASSES=esper DAY_ONE_RACE=aurin ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.8 |
| 4 | 232.9 |
| 5 | 1243.6 |
| 6 | 1626.1 |
| 7 | 2348.3 |
| 8 | 3005.7 |
| 9 | 4239.0 |
| 10 | 5057.7 |
| 11 | 6037.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6296 | Nature's Uprising | 3 | completed | 6.6 | 89.3 | 82.7 |
| 8804 | The Arboretum | 3 | completed | 89.8 | 162.7 | 72.9 |
| 6298 | Living Batteries | 3 | completed | 163.3 | 217.4 | 54.2 |
| 6301 | Root Resuscitation | 3 | completed | 218.0 | 225.8 | 7.8 |
| 6302 | Waking Elderoot | 3 | completed | 226.4 | 230.1 | 3.8 |
| 10137 | Crazy Experiments | 3 | completed | 230.9 | 231.5 | 0.6 |
| 8978 | Trampled Under Hoof | 3 | completed | 232.3 | 232.9 | 0.6 |
| 8970 | Perils of Alchemy | 3 | completed | 233.8 | 234.3 | 0.6 |
| 7540 | Elderoot's Request | 4 | accepted | 235.4 |  |  |
| 6303 | A Plagued Forest | 4 | completed | 236.0 | 339.4 | 103.4 |
| 6305 | Queen of the Blight | 4 | completed | 339.9 | 378.3 | 38.4 |
| 8977 | For the Glory of the Dominion | 5 | completed | 379.6 | 380.2 | 0.6 |
| 6680 | Nature's Nightlight | 6 | completed | 750.5 | 754.9 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 756.0 | 761.7 | 5.6 |
| 8860 | The Protectors of Celestion | 6 | completed | 762.5 | 2832.1 | 2069.6 |
| 6679 | Flower Brigade | 6 | completed | 766.0 | 1243.6 | 477.6 |
| 6674 | Catch and Release | 6 | completed | 1244.7 | 1363.9 | 119.1 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1383.6 | 1400.3 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 1400.9 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1405.4 | 1408.2 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1409.2 | 1542.6 | 133.4 |
| 6677 | Restoring the Balance | 6 | completed | 1543.2 | 1565.8 | 22.6 |
| 4949 | Tree Hugger | 6 | completed | 1567.1 | 1590.6 | 23.5 |
| 4948 | Release the Hounds  | 6 | completed | 1591.6 | 1602.3 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 1603.0 | 1613.2 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1613.9 | 1614.5 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1615.1 | 1626.1 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1626.6 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2183.9 | 2188.4 | 4.5 |
| 10072 | Support Training: Healing | 6 | accepted | 2191.3 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 2200.1 | 2201.4 | 1.3 |
| 5410 | Serve and Protect | 6 | completed | 2202.0 | 2202.6 | 0.6 |
| 3780 | Deadstar Annihilation | 6 | completed | 2203.2 | 2262.1 | 58.9 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2262.6 | 2313.9 | 51.2 |
| 8953 | The Algoroc Accord | 6 | completed | 2314.4 | 2315.0 | 0.6 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2315.7 | 2320.4 | 4.7 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2321.0 | 2325.2 | 4.2 |
| 5317 | An Eye for the Color | 6 | completed | 2326.1 | 2326.9 | 0.8 |
| 4519 | Protostar SOS | 7 | completed | 2327.5 | 2328.5 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 2329.1 | 2340.2 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2340.8 | 2348.3 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2349.0 | 2424.8 | 75.8 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2425.6 | 2440.2 | 14.6 |
| 4536 | Yeti Extermination | 7 | completed | 2440.8 | 2486.1 | 45.3 |
| 4946 | Dragged Off.... | 7 | completed | 2486.7 | 2500.8 | 14.1 |
| 4951 | Weapons of War | 7 | completed | 2502.1 | 2510.3 | 8.1 |
| 6619 | The Watcher's Way | 7 | completed | 2511.6 | 2515.2 | 3.5 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2515.7 | 2528.1 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 2528.7 | 2831.5 | 302.8 |
| 6621 | Tools of the Trade | 7 | completed | 2832.8 | 2848.0 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 2848.8 | 2861.3 | 12.4 |
| 6628 | A Heralded Horn | 7 | completed | 2862.1 | 2900.3 | 38.1 |
| 6629 | Watcher's Warning | 7 | completed | 2900.9 | 3005.7 | 104.9 |
| 9025 | An Explorer's Delicacy | 7 | completed | 3006.6 | 3007.2 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 3008.5 | 3038.9 | 30.3 |
| 6797 | Tampered Signals | 8 | completed | 3039.5 | 3052.2 | 12.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 3052.8 | 3072.6 | 19.8 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted | 3073.5 |  |  |
| 6660 | Information Extraction | 8 | completed | 3342.5 | 3391.9 | 49.4 |
| 6661 | Moodie Necropsy | 8 | completed | 3392.5 | 3402.4 | 9.9 |
| 6662 | Grave Robbery | 8 | completed | 3403.0 | 3411.5 | 8.5 |
| 6663 | Relic Calling | 8 | completed | 3412.1 | 3436.7 | 24.7 |
| 6668 | Science Lesson | 8 | completed | 3437.3 | 3442.8 | 5.4 |
| 6666 | Bad Vibes | 8 | completed | 3443.4 | 3450.4 | 7.0 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 3451.2 | 3453.8 | 2.6 |
| 6667 | Moodoo Voodoo | 8 | accepted | 3454.4 |  |  |
| 6665 | Vegging Out | 8 | completed | 3735.5 | 3775.5 | 40.0 |
| 6659 | A Visit to the Doctor | 8 | completed | 3776.5 | 3777.9 | 1.4 |
| 4971 | Marooned | 8 | completed | 3779.2 | 3784.0 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 3784.8 | 3785.4 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 3786.4 | 3801.3 | 14.9 |
| 4952 | DRED Reckoning | 8 | accepted | 3801.9 |  |  |
| 3771 | Disturbing Data | 8 | completed | 3834.9 | 3849.1 | 14.2 |
| 3785 | Unwelcome Guests | 8 | completed | 3849.7 | 3929.9 | 80.3 |
| 3765 | He's the Brains | 8 | accepted | 3930.5 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | completed | 4047.2 | 4257.5 | 210.2 |
| 3782 | Dead Silence | 8 | completed | 4258.0 | 4261.1 | 3.1 |
| 4538 | Expensive Diet | 8 | completed | 4262.0 | 4362.6 | 100.5 |
| 4714 | Miner Savior | 9 | completed | 4363.5 | 4430.0 | 66.5 |
| 5024 | Rotten Roan | 9 | completed | 4430.7 | 4441.5 | 10.8 |
| 3912 | Roan Killers | 9 | completed | 4442.1 | 4621.8 | 179.6 |
| 4764 | A Noble Deed | 9 | completed | 4622.4 | 4626.2 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 4626.7 | 4627.3 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 4627.9 | 4628.5 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 4629.5 | 4643.3 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted | 4644.7 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 4913.4 | 4935.5 | 22.1 |
| 6999 | Hijunga Defenses | 9 | completed | 4936.1 | 5047.1 | 111.1 |
| 7000 | Rowsdower at Stake | 9 | completed | 5047.7 | 5057.7 | 9.9 |
| 7002 | Breaking Free | 9 | completed | 5058.4 | 5067.7 | 9.3 |
| 7055 | Wayfarer's Passage | 9 | completed | 5068.6 | 5070.8 | 2.2 |
| 7022 | Herbal Remedy | 9 | completed | 5072.2 | 5078.9 | 6.7 |
| 7357 | Trials of a Matria | 9 | completed | 5079.5 | 5080.8 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 5081.4 | 5100.5 | 19.1 |
| 7024 | Sylvan Test of Courage | 9 | completed | 5101.1 | 5124.6 | 23.5 |
| 7025 | Sylvan Test of Heart | 9 | accepted | 5125.2 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 5673.0 | 5673.5 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 5674.2 | 5692.7 | 18.4 |
| 6969 | Making Contact | 10 | completed | 5693.3 | 5708.2 | 15.0 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 5708.9 | 5794.0 | 85.2 |
| 6970 | Follow the Data | 10 | completed | 5794.6 | 5812.6 | 18.0 |
| 6971 | A Taste of Augmentation | 10 | completed | 5813.2 | 5838.9 | 25.7 |
| 6972 | Caretaker Showdown | 10 | accepted | 5839.6 |  |  |
| 6975 | GOOPed! | 10 | completed | 5844.4 | 5989.7 | 145.3 |
| 6973 | Careful Pickings | 10 | completed | 5991.9 | 6004.0 | 12.1 |
| 5034 | The Lurking Terror | 10 | completed | 6006.2 | 6036.2 | 30.0 |
| 4723 | Thieving Skeech | 10 | completed | 6037.8 | 6051.3 | 13.5 |
| 3915 | A Freebot Puzzle | 10 | completed | 6052.2 | 6104.1 | 51.9 |
| 4711 | Prohibition | 10 | completed | 6125.4 | 6177.1 | 51.8 |
| 3927 | The War On Slush | 10 | completed | 6196.7 | 6304.6 | 107.8 |
| 3925 | Slushed Away | 10 | completed | 6324.2 | 6464.6 | 140.4 |
| 8857 | Crushing the Crowes | 10 | completed | 6465.2 | 6465.8 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 6466.6 | 6478.3 | 11.7 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 6479.2 | 6638.9 | 159.6 |
| 5408 | A Grim Inquisition | 11 | accepted | 6640.2 |  |  |
| 4743 | Fiery Vengeance | 11 | accepted | 6865.2 |  |  |
| 4029 | Choppin' Down Stumpkins | 11 | achieved | 7089.5 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 7540 Elderoot's Request | the objective didn't advance in three tries | {:quest, 6305}; objective text: "Help $(creature=27725)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7540 Elderoot's Request | the objective didn't advance in three tries | {:quest, 6306}; objective text: "Help $(creature=28789)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7540 Elderoot's Request | only blocked or optional objectives were left | objectives left: #0 13654 (type 24), #1 13655 (type 24) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1513 (type 0, object 245) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1514 (type 0, object 246) not completed |  |
| holdout_not_finished | 1 |  | a holdout didn't end | holdout at {463, -949, -3621} didn't end |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1515 (type 0, object 248) not completed |  |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 188/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (186 s last) |  |
| no_heal | 3 |  |  | no healing ability in the action set [19102, 19019, 19022, 28756, 19136] |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | the objective didn't advance in three tries | kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 13866 (type 2) |  |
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
| objective_stuck | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | the objective didn't advance in three tries | kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 12705 (type 2) |  |
| objective_stuck | 1 | 7025 Sylvan Test of Heart | the objective didn't advance in three tries | activate [32586, 32587, 32588, 32589, 33608, 33609, 33133]; objective text: ""; progress 0/5 after 3 attempts (13 s last) |  |
| objective_stuck | 1 | 7025 Sylvan Test of Heart | the objective didn't advance in three tries | activate [32581]; objective text: ""; progress 0/5 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7025 Sylvan Test of Heart | only blocked or optional objectives were left | objectives left: #3 12833 (type 5), #4 12834 (type 5) |  |
| objective_stuck | 1 | 6972 Caretaker Showdown | the objective didn't advance in three tries | activate []; objective text: "Destroy the $m(creature=33721)"; progress 0/2 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5408 A Grim Inquisition | the objective didn't advance in three tries | kill [20902]; objective text: "Kill $creature=20902"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 5408 A Grim Inquisition | only blocked or optional objectives were left | objectives left: #1 7910 (type 2) |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | activate [17397, 17398, 17399]; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (44 s last) |  |
| quest_not_achieved | 1 | 4743 Fiery Vengeance | only blocked or optional objectives were left | objectives left: #0 6553 (type 14), #1 7616 (type 12), #2 7617 (type 12), #3 7618 (type 12) |  |

## Counters

- action_set_updates: 6
- activations: 318
- amps_taken: 8
- bags_full: 135
- cast_refused_0x33: 209
- cast_refused_0xB6: 286
- casts: 3995
- client_packets_received: 148522
- combat_log_entries: 6380
- creatures_avoided: 1
- csi_answered: 31
- deaths: 34
- equipped_upgrades: 5
- events_finished: 1
- events_joined: 1
- fight_notes: 40
- fight_seconds: 4213
- fight_secs_died: 84
- fight_secs_futile: 361
- fight_secs_killed: 3108
- fight_secs_timeout: 660
- fights_died: 4
- fights_futile: 27
- fights_killed: 225
- fights_timeout: 11
- fights_unfinished: 42
- heals_cast: 561
- holdouts_ended: 2
- junk_deleted: 23
- kills: 225
- loot_granted: 381
- loot_offered: 396
- objective_attempts: 276
- path_missions_tried: 3
- quest_abilities_granted: 45
- quest_abilities_removed: 9
- quest_ability_casts: 23
- quests_completed: 103
- repairs: 6
- rest_heals: 112
- retreats: 17
- server_warnings_by_tag: {'Challenge': 10}
- shields_cast: 41
- spells_started: 9683
- teleports: 72
- time_combat_s: 4328
- time_dialog_s: 68
- time_housekeeping_s: 9
- time_loot_s: 227
- time_overhead_s: 199
- time_pump_s: 7111
- time_recover_s: 1268
- time_side_s: 198
- time_stuck_s: 1876
- time_travel_s: 230
- time_using_s: 695
- training_room_entries: 1
- vacuums: 179
- xp_kill: 11004
- xp_kill_events: 249
- xp_other: 1530
- xp_quest: 26129
- xp_rest_bonus: 0
- zone_changes: 231
