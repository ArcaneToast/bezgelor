# Day one: spellslinger (Exile), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7e041ebf` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 12002.7 s (budget 28800 s) |
| Quests | 43 completed of 44 attempted |
| Deaths | 18 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.6 |
| 16 | 2134.1 |
| 17 | 3702.2 |
| 18 | 6693.7 |
| 19 | 8903.4 |
| 20 | 12002.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4531 | Clearing the Canyon | 18 | completed | 17.0 | 545.9 | 528.9 |
| 4532 | Blow Them Away | 18 | completed | 547.4 | 1815.1 | 1267.7 |
| 4928 | High Cliff Research | 18 | completed | 1833.2 | 1876.1 | 42.9 |
| 4929 | Delicious Datachron | 18 | completed | 1876.7 | 1948.4 | 71.7 |
| 4514 | Darkspur Payback | 18 | completed | 1950.2 | 2584.3 | 634.0 |
| 4516 | Boss Xagg's Due | 18 | completed | 2584.9 | 2805.2 | 220.3 |
| 4717 | Moving Forward | 18 | completed | 2806.2 | 2917.6 | 111.5 |
| 4506 | Missing Scientists | 19 | completed | 2918.3 | 3148.8 | 230.5 |
| 4507 | Establish a Perimeter | 19 | completed | 3149.7 | 3262.8 | 113.1 |
| 4508 | Taken Away | 19 | completed | 3263.5 | 3575.1 | 311.6 |
| 4510 | Rescuing the Taken | 19 | completed | 3576.0 | 3702.0 | 126.1 |
| 5500 | Pell Interrogation | 19 | completed | 3703.0 | 3703.5 | 0.6 |
| 4509 | Urgent Rescue | 19 | completed | 3704.3 | 4476.7 | 772.4 |
| 4512 | Power Unleashed | 19 | completed | 4477.5 | 4717.0 | 239.5 |
| 4963 | Signal after the Storm | 20 | completed | 4718.7 | 4742.3 | 23.6 |
| 4665 | The Dominion Is Coming! | 20 | completed | 4742.9 | 4797.9 | 55.0 |
| 4663 | Emergency Rescue | 20 | completed | 4798.5 | 5805.8 | 1007.2 |
| 4664 | Under Attack | 20 | completed | 5812.1 | 5902.1 | 90.0 |
| 4993 | Hostile Harvest | 20 | completed | 5908.8 | 6428.8 | 520.0 |
| 4621 | Training the XAS | 19 | completed | 6446.8 | 6460.8 | 14.0 |
| 4617 | All's Well that Ends Pell | 19 | completed | 6465.5 | 7134.5 | 669.1 |
| 4534 | Equipment Recovery | 19 | completed | 7152.6 | 7415.2 | 262.6 |
| 4606 | To Pell and Back | 19 | completed | 7448.9 | 7487.6 | 38.7 |
| 5346 | Expedition: Salvage Rights | 20 | completed | 7521.1 | 7542.7 | 21.6 |
| 10127 | Expedition: Infestation | 20 | completed | 7543.4 | 7549.7 | 6.3 |
| 5491 | Peril at Crosswind Post | 21 | completed | 7557.8 | 7558.3 | 0.6 |
| 5324 | Set Them Free | 21 | completed | 7559.0 | 7655.1 | 96.1 |
| 5325 | Suffering of the Soulrotted | 21 | completed | 7655.7 | 7941.5 | 285.8 |
| 4937 | The Interloper | 21 | completed | 7960.0 | 7960.6 | 0.6 |
| 4938 | One Last Haircut | 21 | completed | 7961.3 | 8530.9 | 569.6 |
| 4683 | Exotic Game | 21 | completed | 8531.6 | 8663.7 | 132.1 |
| 4731 | Summoning the Ravager | 20 | completed | 8680.3 | 9258.0 | 577.7 |
| 4732 | Defeating the Ravager | 20 | completed | 9258.8 | 9380.1 | 121.3 |
| 5323 | Strange Idol | 20 | completed | 9420.2 | 9465.9 | 45.6 |
| 4615 | Mysterious Mixture | 19 | completed | 9506.4 | 9539.1 | 32.7 |
| 4511 | Storm's Breath | 19 | completed | 9539.7 | 9726.9 | 187.2 |
| 5497 | [Dungeon] The Eye of the Storm | 19 | completed | 9770.9 | 9772.1 | 1.2 |
| 5328 | Marching Orders | 21 | completed | 9808.0 | 9808.6 | 0.6 |
| 7346 | Sic 'Em! | 20 | completed | 9858.1 | 10763.0 | 904.9 |
| 7347 | Sniffing Out Poul | 20 | completed | 10763.7 | 10817.0 | 53.4 |
| 7348 | Freeing Feathers | 20 | completed | 10817.7 | 11082.1 | 264.4 |
| 7350 | Dog Eat Dog | 20 | completed | 11082.8 | 11172.6 | 89.9 |
| 4675 | In Our Sights | 21 | accepted | 11193.2 |  |  |
| 5333 | Playing With Fire | 21 | completed | 11568.2 | 12002.3 | 434.1 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 4516  | a creature the quest needs has no spawn in the world data | no spawn of [16670] ("Dust Stalker's Access Panel") in world 1138 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 5346  | a creature the quest needs has no spawn in the world data | no spawn of [22988] ("Transport to Blue Sparrow") in world 1232 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 4675 In Our Sights | the objective didn't advance in three tries | activate [17076, 17406, 17407, 17408, 18478]; objective text: "Mark $m(creature=17076) for artillery strikes"; progress 0/3 after 3 attempts (46 s last) |  |

## Counters

- action_set_in_combat: 2
- action_set_updates: 6
- activations: 93
- amps_taken: 17
- attackers_cleared: 55
- bags_equipped: 0
- bags_full: 35
- cast_refused_0xF: 221
- casts: 5108
- client_packets_received: 356828
- combat_log_entries: 36475
- creatures_avoided: 3
- csi_answered: 1
- deaths: 18
- equipped_upgrades: 11
- fight_notes: 40
- fight_seconds: 6242
- fight_secs_died: 261
- fight_secs_futile: 20
- fight_secs_goal: 0
- fight_secs_killed: 4341
- fight_secs_timeout: 1620
- fights_died: 12
- fights_futile: 2
- fights_goal: 1
- fights_killed: 159
- fights_timeout: 27
- fights_unfinished: 42
- gm_commands: 12
- group_quests_skipped: 13
- heals_cast: 242
- holocrypt_wakes: 11
- items_discarded: 150
- items_sold: 18
- junk_deleted: 123
- kills: 159
- loot_granted: 397
- loot_offered: 400
- metres_straight: 33779.80393294052
- metres_walked: 33714.00618726416
- objective_attempts: 97
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 1
- quests_completed: 43
- repairs: 5
- rest_heals: 94
- retreats: 5
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 66, 'MoveCheck': 1, 'Terrain': 1, 'ZoneChange': 9, 'untagged': 2}
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 40021
- taxi_gate_other_world: 1
- taxi_no_margin: 30
- taxi_no_no_node_near_target: 77
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 64
- taxi_notes: 80
- teleports: 15
- time_combat_s: 6348
- time_dialog_s: 29
- time_housekeeping_s: 32
- time_loot_s: 134
- time_overhead_s: 98
- time_pump_s: 11776
- time_recover_s: 1542
- time_stuck_s: 423
- time_travel_s: 3539
- time_using_s: 281
- travel_calls: 174
- turn_in_room_made: 0
- units_credited: 83
- units_missed: 7
- vacuums: 166
- xp_gm: 99820
- xp_kill: 102107
- xp_kill_events: 195
- xp_other: 7851
- xp_quest: 129919
- xp_rest_bonus: 0
- zone_changes: 114
