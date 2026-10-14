# Day one: stalker (Dominion, draken), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `194fb8c8` |
| Race | draken |
| Start | veteran |
| Result | stopped, level 8 of 15 |
| Runtime | 3038.8 s (budget 3000 s) |
| Quests | 59 completed of 66 attempted |
| Deaths | 17 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=dominion DAY_ONE_RACE=draken DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=3000 DAY_ONE_ORACLE=0 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 2.8 |
| 4 | 219.5 |
| 5 | 773.8 |
| 6 | 1391.4 |
| 7 | 1508.1 |
| 8 | 2018.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5593 | Mind the Mines, Scrap the Scrab | 3 | completed | 5.0 | 38.6 | 33.6 |
| 5573 | Powering Down | 3 | completed | 39.2 | 51.5 | 12.3 |
| 5596 | Ordnance Recovery | 3 | completed | 52.0 | 63.8 | 11.7 |
| 5814 | Forward March | 3 | completed | 64.5 | 65.0 | 0.6 |
| 8855 | Stasis, Interrupted | 3 | completed | 65.6 | 136.2 | 70.6 |
| 10139 | The Eldan Enigma | 3 | completed | 136.8 | 137.3 | 0.6 |
| 5684 | Spatial Anomaly  | 3 | completed | 138.2 | 139.8 | 1.7 |
| 5584 | Venomous Intent | 3 | completed | 140.8 | 216.7 | 75.9 |
| 8980 | Don't Anger the Zax | 3 | completed | 217.6 | 218.1 | 0.6 |
| 8973 | Look What the Eldan Dregged In | 3 | completed | 218.9 | 219.5 | 0.6 |
| 8976 | Death Before Dishonor | 3 | completed | 220.9 | 221.6 | 0.7 |
| 5582 | Data Grab | 4 | completed | 222.7 | 230.7 | 8.0 |
| 5597 | Dregs and Thieves | 4 | completed | 231.4 | 271.6 | 40.1 |
| 5604 | Tactical Demolitions  | 4 | completed | 291.3 | 301.5 | 10.2 |
| 6232 | It Smells Worse on the Inside | 4 | completed | 302.4 | 303.0 | 0.6 |
| 5609 | Fire and Brimstone | 4 | completed | 303.8 | 406.1 | 102.4 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1010.7 | 1022.1 | 11.3 |
| 6602 | First Impressions | 6 | completed | 1022.7 | 1023.3 | 0.6 |
| 6603 | Lightreach Mission | 6 | completed | 1023.9 | 1256.6 | 232.7 |
| 6607 | Heightened Security | 6 | completed | 1024.5 | 1083.3 | 58.8 |
| 6608 | Building Up the Mission | 6 | completed | 1084.0 | 1252.6 | 168.5 |
| 6609 | Mysteries from the Lake | 6 | completed | 1253.4 | 1256.0 | 2.6 |
| 6604 | Vigilance | 6 | completed | 1257.2 | 1266.2 | 9.0 |
| 6605 | Against All Odds | 6 | completed | 1266.7 | 1270.5 | 3.8 |
| 6606 | Recognition of Faith | 6 | accepted | 1271.2 |  |  |
| 6610 | Glitterfur Assistance | 6 | completed | 1274.7 | 1392.3 | 117.6 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1393.0 | 1406.9 | 13.9 |
| 6785 | Boon of Hydris | 6 | completed | 1407.9 | 1412.4 | 4.4 |
| 9453 | Venture into Deradune! | 6 | completed | 1413.7 | 1415.0 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 1415.6 | 1450.7 | 35.1 |
| 3167 | Scent of Blood | 6 | completed | 1451.3 | 1474.4 | 23.1 |
| 3170 | Blood for Blood | 6 | completed | 1475.0 | 1483.8 | 8.9 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1484.4 | 1490.7 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 1491.3 | 1491.9 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1492.5 | 1494.2 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1494.9 | 1497.6 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1498.5 | 1500.6 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1501.2 | 1502.6 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1503.5 | 1505.6 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1506.3 | 1508.1 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1508.9 | 1748.2 | 239.3 |
| 3316 | Blasphemous Moodies | 7 | completed | 1748.8 | 1749.8 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 1750.3 | 1841.3 | 91.0 |
| 3304 | Tamolo's Necromojo | 7 | completed | 1841.9 | 1856.7 | 14.8 |
| 5799 | The Staff and the Shaman | 7 | completed | 1857.3 | 1858.3 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 1859.2 | 1869.8 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 1870.6 | 1878.6 | 8.0 |
| 6334 | Surface-to-Air | 7 | completed | 1879.6 | 1883.2 | 3.6 |
| 6593 | Spirits To Tend | 7 | completed | 1884.5 | 1901.2 | 16.7 |
| 6592 | Mouths To Feed  | 7 | completed | 1901.8 | 2001.7 | 99.9 |
| 6594 | Hearts To Grow | 7 | completed | 2002.3 | 2011.1 | 8.7 |
| 6779 | No Refunds | 7 | accepted | 2012.0 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2017.4 | 2018.0 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | accepted | 2018.6 |  |  |
| 6581 | Better Than This | 8 | completed | 2058.8 | 2085.2 | 26.4 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2085.7 | 2097.2 | 11.5 |
| 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | accepted | 2097.8 |  |  |
| 6582 | Dangerous Highlands | 8 | completed | 2282.0 | 2528.9 | 246.9 |
| 6599 | Shrine of the Masters | 8 | completed | 2529.8 | 2530.4 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | accepted | 2531.7 |  |  |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | accepted | 2532.8 |  |  |
| 3369 | Clanlord Makaza | 8 | completed | 2685.6 | 2686.2 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2686.8 | 2687.9 | 1.0 |
| 5606 | Soften Them Up | 8 | completed | 2688.4 | 2836.9 | 148.4 |
| 5607 | Capture the Mercenary | 8 | completed | 2837.5 | 2843.9 | 6.4 |
| 5608 | What's Mine is Mine | 8 | accepted | 2844.5 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1053 (type 0, object 157) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1328 (type 0, object 197) not completed |  |
| holdout_not_finished | 1 |  | a holdout didn't end | holdout at {-7064, -991, -783} didn't end |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1766 (type 0, object 308) not completed |  |
| objective_stuck | 1 | 6603 Lightreach Mission | the objective didn't advance in three tries | {:quest, 6607}; objective text: "Help $(creature=30343)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6603 Lightreach Mission | the objective didn't advance in three tries | {:quest, 6608}; objective text: "Help $(creature=30457)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6603 Lightreach Mission | the objective didn't advance in three tries | {:quest, 6609}; objective text: "Help $(creature=30240)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 6603 Lightreach Mission | only blocked or optional objectives were left | objectives left: #0 10269 (type 24), #1 10267 (type 24), #2 10268 (type 24) |  |
| event_objective | 3 | 6606  | a public event objective (CompleteEvent) | CompleteEvent 289: public event objective | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 6606 Recognition of Faith | the objective didn't advance in three tries | {:event, 289}; objective text: "Protect the $(creature=30662) from enraged wildlife"; progress 0/1 after 3 attempts (0 s last) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 6606 Recognition of Faith | the objective didn't advance in three tries | location [{22, {-2412.221191, -780.231506, -3532.022705}}]; objective text: "Meet $(creature=30238)"; progress 0/1 after 3 attempts (0 s last) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 6779 No Refunds | the objective didn't advance in three tries | location [{22, {-2620.413086, -798.955078, -3722.522705}}]; objective text: "Use Prototype Veggie Cannon 3.0 on the Target"; progress 0/1 after 3 attempts (0 s last) | [#345](https://github.com/jrimmer/bezgelor/issues/345) |
| objective_stuck | 1 | 6584 Tracking Mistclaw | the objective didn't advance in three tries | activate [32369]; objective text: "Follow the mist trail"; progress 0/1 after 3 attempts (0 s last) | [#344](https://github.com/jrimmer/bezgelor/issues/344) |
| no_live_target | 3 | 6584  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [30928] near their spawns in world 22 | [#344](https://github.com/jrimmer/bezgelor/issues/344) |
| objective_stuck | 1 | 6584 Tracking Mistclaw | the objective didn't advance in three tries | kill [30928]; objective text: "Kill $(creature=30928)"; progress 0/1 after 3 attempts (5 s last) | [#344](https://github.com/jrimmer/bezgelor/issues/344) |
| objective_stuck | 1 | 8830 WANTED: Unbound Hydroguard [GROUP 2+] | the objective didn't advance in three tries | kill [47026]; objective text: "Kill the $(creature=47026)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8830 WANTED: Unbound Hydroguard [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 15859 (type 2) |  |
| event_objective | 3 | 5501  | a public event objective (CompleteEvent) | CompleteEvent 148: public event objective | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 5501 Dark Moodie Magic | the objective didn't advance in three tries | {:event, 148}; objective text: "Eliminate the Ancient Skeletons"; progress 0/1 after 3 attempts (0 s last) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| quest_not_achieved | 1 | 5501 Dark Moodie Magic | only blocked or optional objectives were left | objectives left: #0 8159 (type 12), #1 16341 (type 25) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 5474 WANTED: Chompy the Devourer [GROUP 2+] | the objective didn't advance in three tries | activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (42 s last) |  |
| quest_not_achieved | 1 | 5474 WANTED: Chompy the Devourer [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 8080 (type 4) |  |

## Counters

- action_set_in_combat: 9
- action_set_updates: 3
- activations: 112
- amps_taken: 0
- bags_full: 94
- cast_refused_0x35: 155
- cast_refused_0xB6: 51
- cast_refused_0xF: 4
- casts: 2755
- client_packets_received: 92867
- combat_log_entries: 6500
- creatures_avoided: 4
- csi_answered: 20
- deaths: 17
- equipped_upgrades: 3
- events_finished: 1
- events_joined: 1
- fight_notes: 20
- fight_seconds: 1526
- fight_secs_died: 266
- fight_secs_futile: 122
- fight_secs_killed: 1138
- fights_died: 10
- fights_futile: 10
- fights_killed: 150
- fights_unfinished: 20
- holdouts_ended: 2
- junk_deleted: 17
- kills: 150
- loot_granted: 264
- loot_offered: 264
- objective_attempts: 119
- path_missions_tried: 3
- quest_abilities_granted: 1
- quest_abilities_removed: 1
- quest_ability_casts: 1
- quests_completed: 59
- repairs: 3
- retreats: 14
- server_warnings_by_tag: {'Ability': 9, 'Challenge': 1}
- spells_started: 6280
- teleports: 32
- time_combat_s: 1601
- time_dialog_s: 39
- time_housekeeping_s: 7
- time_loot_s: 126
- time_overhead_s: 45
- time_pump_s: 3009
- time_recover_s: 601
- time_side_s: 263
- time_stuck_s: 263
- time_travel_s: 118
- time_using_s: 238
- vacuums: 144
- xp_kill: 3492
- xp_kill_events: 147
- xp_other: 456
- xp_quest: 9581
- xp_rest_bonus: 0
- zone_changes: 128
