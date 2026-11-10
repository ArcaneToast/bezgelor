# Day one: stalker (Exile), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7e041ebf` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 7809.1 s (budget 28800 s) |
| Quests | 44 completed of 46 attempted |
| Deaths | 5 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.8 |
| 16 | 1121.6 |
| 17 | 2471.3 |
| 18 | 4029.3 |
| 19 | 5784.2 |
| 20 | 7808.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4531 | Clearing the Canyon | 18 | completed | 17.1 | 340.4 | 323.3 |
| 4532 | Blow Them Away | 18 | completed | 341.1 | 1005.9 | 664.7 |
| 4928 | High Cliff Research | 18 | completed | 1024.4 | 1067.3 | 42.9 |
| 4929 | Delicious Datachron | 18 | completed | 1067.9 | 1121.6 | 53.7 |
| 4514 | Darkspur Payback | 18 | completed | 1123.5 | 1495.0 | 371.5 |
| 4516 | Boss Xagg's Due | 18 | completed | 1495.7 | 1704.5 | 208.8 |
| 4717 | Moving Forward | 18 | completed | 1705.3 | 1806.6 | 101.3 |
| 4506 | Missing Scientists | 19 | completed | 1807.2 | 1991.5 | 184.3 |
| 4507 | Establish a Perimeter | 19 | completed | 1992.4 | 2116.6 | 124.2 |
| 4508 | Taken Away | 19 | completed | 2117.2 | 2354.7 | 237.5 |
| 4510 | Rescuing the Taken | 19 | completed | 2355.4 | 2471.3 | 116.0 |
| 5500 | Pell Interrogation | 19 | completed | 2472.1 | 2472.7 | 0.6 |
| 4509 | Urgent Rescue | 19 | completed | 2473.5 | 2640.1 | 166.6 |
| 4512 | Power Unleashed | 19 | completed | 2640.7 | 2812.6 | 171.9 |
| 4963 | Signal after the Storm | 20 | completed | 2814.2 | 2837.9 | 23.7 |
| 4665 | The Dominion Is Coming! | 20 | completed | 2838.6 | 2893.5 | 55.0 |
| 4663 | Emergency Rescue | 20 | completed | 2894.2 | 3270.5 | 376.3 |
| 4664 | Under Attack | 20 | completed | 3271.1 | 3361.1 | 90.0 |
| 4993 | Hostile Harvest | 20 | completed | 3367.8 | 3620.5 | 252.8 |
| 4621 | Training the XAS | 19 | completed | 3638.5 | 3652.5 | 14.0 |
| 4617 | All's Well that Ends Pell | 19 | completed | 3657.2 | 4029.3 | 372.1 |
| 4534 | Equipment Recovery | 19 | completed | 4047.5 | 4225.0 | 177.5 |
| 4606 | To Pell and Back | 19 | completed | 4259.0 | 4297.7 | 38.7 |
| 5346 | Expedition: Salvage Rights | 20 | completed | 4331.0 | 4352.7 | 21.7 |
| 10127 | Expedition: Infestation | 20 | completed | 4353.3 | 4359.6 | 6.3 |
| 5491 | Peril at Crosswind Post | 21 | completed | 4367.6 | 4368.2 | 0.6 |
| 5324 | Set Them Free | 21 | completed | 4368.8 | 4428.3 | 59.4 |
| 5325 | Suffering of the Soulrotted | 21 | completed | 4428.9 | 4638.2 | 209.3 |
| 4937 | The Interloper | 21 | completed | 4656.9 | 4657.5 | 0.6 |
| 4938 | One Last Haircut | 21 | completed | 4658.1 | 4943.0 | 284.9 |
| 4683 | Exotic Game | 21 | completed | 4943.7 | 5044.9 | 101.2 |
| 4731 | Summoning the Ravager | 20 | completed | 5061.5 | 5757.4 | 695.9 |
| 4732 | Defeating the Ravager | 20 | completed | 5758.1 | 5833.9 | 75.8 |
| 5323 | Strange Idol | 20 | completed | 5874.3 | 5920.0 | 45.7 |
| 4615 | Mysterious Mixture | 19 | completed | 5960.6 | 5993.3 | 32.7 |
| 4511 | Storm's Breath | 19 | completed | 5993.9 | 6142.0 | 148.1 |
| 5497 | [Dungeon] The Eye of the Storm | 19 | completed | 6186.0 | 6187.2 | 1.2 |
| 5328 | Marching Orders | 21 | completed | 6223.1 | 6223.6 | 0.6 |
| 7346 | Sic 'Em! | 20 | completed | 6273.2 | 6810.8 | 537.7 |
| 7347 | Sniffing Out Poul | 20 | completed | 6811.5 | 6845.9 | 34.4 |
| 7348 | Freeing Feathers | 20 | completed | 6846.5 | 7003.2 | 156.7 |
| 7350 | Dog Eat Dog | 20 | completed | 7003.9 | 7034.7 | 30.8 |
| 4675 | In Our Sights | 21 | accepted | 7036.1 |  |  |
| 5334 | Reading the Bones | 21 | completed | 7274.1 | 7476.3 | 202.2 |
| 5333 | Playing With Fire | 21 | completed | 7507.7 | 7638.5 | 130.8 |
| 5332 | Broodlord of the Stormwing | 21 | achieved | 7639.2 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 4516  | a creature the quest needs has no spawn in the world data | no spawn of [16670] ("Dust Stalker's Access Panel") in world 1138 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 5346  | a creature the quest needs has no spawn in the world data | no spawn of [22988] ("Transport to Blue Sparrow") in world 1232 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 4675 In Our Sights | the objective didn't advance in three tries | activate [17076, 17406, 17407, 17408, 18478]; objective text: "Mark $m(creature=17076) for artillery strikes"; progress 0/3 after 3 attempts (44 s last) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 5
- activations: 97
- amps_taken: 16
- attackers_cleared: 45
- bags_equipped: 0
- bags_full: 28
- cast_refused_0x35: 572
- cast_refused_0xB6: 290
- cast_refused_0xD: 131
- casts: 4732
- client_packets_received: 261806
- combat_log_entries: 26181
- csi_answered: 1
- deaths: 5
- equipped_upgrades: 9
- fight_notes: 19
- fight_seconds: 3270
- fight_secs_died: 50
- fight_secs_futile: 71
- fight_secs_killed: 2489
- fight_secs_timeout: 660
- fights_died: 4
- fights_futile: 4
- fights_killed: 154
- fights_timeout: 11
- fights_unfinished: 19
- gm_commands: 12
- group_quests_skipped: 13
- holocrypt_wakes: 3
- items_discarded: 118
- items_sold: 31
- junk_deleted: 105
- kills: 154
- loot_granted: 370
- loot_offered: 373
- metres_straight: 31591.457741656104
- metres_walked: 31591.457741656563
- objective_attempts: 80
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- quests_completed: 44
- repairs: 2
- retreats: 1
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 54, 'Terrain': 1, 'ZoneChange': 4, 'ZoneMap': 2, 'untagged': 2}
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 28450
- taxi_gate_other_world: 1
- taxi_no_margin: 25
- taxi_no_no_node_near_target: 66
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 71
- taxi_notes: 80
- teleports: 7
- time_combat_s: 3364
- time_dialog_s: 29
- time_housekeeping_s: 27
- time_loot_s: 128
- time_overhead_s: 100
- time_pump_s: 7655
- time_recover_s: 570
- time_stuck_s: 224
- time_travel_s: 3316
- time_using_s: 275
- travel_calls: 165
- turn_in_room_made: 0
- units_credited: 93
- units_missed: 5
- vacuums: 156
- xp_gm: 99820
- xp_kill: 101792
- xp_kill_events: 179
- xp_other: 6477
- xp_quest: 133202
- xp_rest_bonus: 0
- zone_changes: 89
