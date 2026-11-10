# Day one: engineer (Exile), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7e041ebf` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 8125.5 s (budget 28800 s) |
| Quests | 43 completed of 44 attempted |
| Deaths | 4 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.4 |
| 16 | 1292.2 |
| 17 | 2546.3 |
| 18 | 4288.8 |
| 19 | 5988.2 |
| 20 | 8125.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4531 | Clearing the Canyon | 18 | completed | 19.9 | 405.2 | 385.3 |
| 4532 | Blow Them Away | 18 | completed | 405.9 | 1173.3 | 767.5 |
| 4928 | High Cliff Research | 18 | completed | 1191.7 | 1234.7 | 43.0 |
| 4929 | Delicious Datachron | 18 | completed | 1235.3 | 1292.2 | 56.8 |
| 4514 | Darkspur Payback | 18 | completed | 1294.1 | 1676.5 | 382.4 |
| 4516 | Boss Xagg's Due | 18 | completed | 1677.2 | 1871.4 | 194.2 |
| 4717 | Moving Forward | 18 | completed | 1872.1 | 1977.2 | 105.0 |
| 4506 | Missing Scientists | 19 | completed | 1977.8 | 2210.6 | 232.8 |
| 4507 | Establish a Perimeter | 19 | completed | 2211.4 | 2315.3 | 103.9 |
| 4508 | Taken Away | 19 | completed | 2315.9 | 2479.1 | 163.2 |
| 4510 | Rescuing the Taken | 19 | completed | 2479.9 | 2600.2 | 120.3 |
| 5500 | Pell Interrogation | 19 | completed | 2601.1 | 2601.7 | 0.6 |
| 4509 | Urgent Rescue | 19 | completed | 2602.4 | 2829.5 | 227.1 |
| 4512 | Power Unleashed | 19 | completed | 2830.3 | 3067.9 | 237.7 |
| 4963 | Signal after the Storm | 20 | completed | 3069.6 | 3093.2 | 23.6 |
| 4665 | The Dominion Is Coming! | 20 | completed | 3093.8 | 3148.8 | 54.9 |
| 4663 | Emergency Rescue | 20 | completed | 3149.4 | 3572.3 | 422.9 |
| 4664 | Under Attack | 20 | completed | 3573.0 | 3662.9 | 90.0 |
| 4993 | Hostile Harvest | 20 | completed | 3669.7 | 4067.7 | 398.1 |
| 4621 | Training the XAS | 19 | completed | 4085.7 | 4099.8 | 14.0 |
| 4617 | All's Well that Ends Pell | 19 | completed | 4104.4 | 4593.5 | 489.0 |
| 4534 | Equipment Recovery | 19 | completed | 4611.6 | 4840.2 | 228.6 |
| 4606 | To Pell and Back | 19 | completed | 4873.8 | 4912.5 | 38.7 |
| 5346 | Expedition: Salvage Rights | 20 | completed | 4945.7 | 4967.4 | 21.7 |
| 10127 | Expedition: Infestation | 20 | completed | 4968.1 | 4974.4 | 6.3 |
| 5491 | Peril at Crosswind Post | 21 | completed | 4982.1 | 4982.7 | 0.6 |
| 5324 | Set Them Free | 21 | completed | 4983.3 | 5051.9 | 68.6 |
| 5325 | Suffering of the Soulrotted | 21 | completed | 5052.6 | 5229.8 | 177.3 |
| 4937 | The Interloper | 21 | completed | 5248.4 | 5248.9 | 0.6 |
| 4938 | One Last Haircut | 21 | completed | 5249.6 | 5652.4 | 402.8 |
| 4683 | Exotic Game | 21 | completed | 5653.1 | 5759.5 | 106.4 |
| 4731 | Summoning the Ravager | 20 | completed | 5776.1 | 6246.0 | 469.9 |
| 4732 | Defeating the Ravager | 20 | completed | 6246.9 | 6327.8 | 80.9 |
| 5323 | Strange Idol | 20 | completed | 6367.8 | 6413.5 | 45.7 |
| 4615 | Mysterious Mixture | 19 | completed | 6454.0 | 6486.7 | 32.7 |
| 4511 | Storm's Breath | 19 | completed | 6487.3 | 6648.0 | 160.7 |
| 5497 | [Dungeon] The Eye of the Storm | 19 | completed | 6692.2 | 6693.4 | 1.2 |
| 5328 | Marching Orders | 21 | completed | 6729.3 | 6729.9 | 0.6 |
| 7346 | Sic 'Em! | 20 | completed | 6779.4 | 7242.9 | 463.5 |
| 7347 | Sniffing Out Poul | 20 | completed | 7243.6 | 7278.0 | 34.4 |
| 7348 | Freeing Feathers | 20 | completed | 7278.6 | 7494.2 | 215.6 |
| 7350 | Dog Eat Dog | 20 | completed | 7494.9 | 7544.0 | 49.2 |
| 4675 | In Our Sights | 21 | accepted | 7545.5 |  |  |
| 5333 | Playing With Fire | 21 | completed | 7864.2 | 8125.0 | 260.8 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 4516  | a creature the quest needs has no spawn in the world data | no spawn of [16670] ("Dust Stalker's Access Panel") in world 1138 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 5346  | a creature the quest needs has no spawn in the world data | no spawn of [22988] ("Transport to Blue Sparrow") in world 1232 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 4675 In Our Sights | the objective didn't advance in three tries | activate [17076, 17406, 17407, 17408, 18478]; objective text: "Mark $m(creature=17076) for artillery strikes"; progress 0/3 after 3 attempts (46 s last) |  |

## Counters

- action_set_in_combat: 2
- action_set_updates: 5
- activations: 89
- amps_taken: 16
- attackers_cleared: 55
- bags_equipped: 0
- bags_full: 22
- cast_refused_0x33: 31
- cast_refused_0xD: 345
- casts: 3743
- client_packets_received: 334718
- combat_log_entries: 30072
- csi_answered: 1
- deaths: 4
- equipped_upgrades: 8
- fight_notes: 15
- fight_seconds: 3851
- fight_secs_died: 21
- fight_secs_futile: 20
- fight_secs_killed: 3150
- fight_secs_timeout: 660
- fights_died: 2
- fights_futile: 2
- fights_killed: 169
- fights_timeout: 11
- fights_unfinished: 15
- gm_commands: 12
- group_quests_skipped: 13
- holocrypt_wakes: 2
- items_discarded: 112
- items_sold: 28
- junk_deleted: 102
- kills: 169
- loot_granted: 367
- loot_offered: 374
- metres_straight: 29498.294915068946
- metres_walked: 29498.294915068713
- objective_attempts: 78
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- quests_completed: 43
- repairs: 3
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 67, 'Terrain': 1, 'ZoneChange': 2, 'ZoneMap': 2, 'untagged': 3}
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 33310
- taxi_gate_other_world: 1
- taxi_no_margin: 25
- taxi_no_no_node_near_target: 62
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 61
- taxi_notes: 80
- teleports: 6
- time_combat_s: 3944
- time_dialog_s: 28
- time_housekeeping_s: 28
- time_loot_s: 143
- time_overhead_s: 86
- time_pump_s: 7927
- time_recover_s: 552
- time_stuck_s: 304
- time_travel_s: 3088
- time_using_s: 256
- travel_calls: 151
- turn_in_room_made: 0
- units_credited: 83
- units_missed: 6
- vacuums: 172
- xp_gm: 99820
- xp_kill: 103319
- xp_kill_events: 194
- xp_other: 7268
- xp_quest: 129919
- xp_rest_bonus: 0
- zone_changes: 80
