# Day one: stalker (Dominion), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 30: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `5ff2d1a7` |
| Race | human |
| Start | veteran |
| Segment | levels 25 to 30: A segment of a lane: the character was created at level 25 by a test command and placed at the start point, and was levelled to level 30. The levels before it were not played in this run. |
| Result | reached_target, level 30 of 30 |
| Runtime | 11081.2 s (budget 28800 s) |
| Quests | 51 completed of 57 attempted |
| Deaths | 6 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 10.1 |
| 26 | 1237.5 |
| 27 | 3862.6 |
| 28 | 5267.8 |
| 29 | 7053.4 |
| 30 | 11080.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5823 | Into Augment Facility X426 | 28 | completed | 39.5 | 881.7 | 842.2 |
| 5934 | The Beckoning Hand  | 28 | completed | 900.7 | 901.3 | 0.6 |
| 5826 | The Fall of the Ascendancy | 28 | completed | 916.4 | 958.9 | 42.4 |
| 5825 | Destroying Corrupting Tools | 28 | completed | 959.6 | 1093.2 | 133.6 |
| 5824 | Indoctrination Denied | 28 | completed | 1093.8 | 1237.5 | 143.6 |
| 5827 | Meeting with Metal Maw Prime | 28 | completed | 1238.2 | 1319.3 | 81.0 |
| 8109 | A Loyal Subject | 28 | completed | 1340.8 | 1389.2 | 48.4 |
| 8768 | Return to Illium | 28 | completed | 1445.2 | 1449.0 | 3.8 |
| 5669 | Convoy to Wigwalli | 25 | completed | 1501.5 | 1502.7 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 1503.4 | 1514.8 | 11.4 |
| 5572 | Charting the Course | 25 | completed | 1515.4 | 1524.5 | 9.1 |
| 5574 | In the Bosun's Brig | 25 | completed | 1525.1 | 1639.6 | 114.5 |
| 5578 | Portside of Starboard | 25 | completed | 1640.4 | 1836.8 | 196.3 |
| 5576 | Redmoon's Reekage | 25 | accepted | 1837.5 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 1862.3 | 1942.5 | 80.2 |
| 5725 | Critical Condition | 25 | completed | 1964.6 | 2758.2 | 793.6 |
| 5726 | For Science | 25 | completed | 2768.5 | 2818.6 | 50.1 |
| 5721 | Four Deadly Sins | 25 | completed | 2823.6 | 2991.9 | 168.3 |
| 5720 | The Dead Walking | 25 | completed | 2992.5 | 3337.8 | 345.2 |
| 5717 | No Man Left For Dead | 25 | completed | 3338.7 | 3451.6 | 112.9 |
| 5723 | Walking on Eggshells | 25 | completed | 3452.2 | 3481.9 | 29.7 |
| 5890 | Tempest Tides | 28 | completed | 3480.7 | 3932.9 | 452.1 |
| 5888 | Into the Undertow | 27 | completed | 3933.5 | 4650.8 | 717.3 |
| 5892 | Darkwater Abyss | 27 | completed | 4651.5 | 4833.0 | 181.5 |
| 5896 | Primal Powers and Triton's Dread | 27 | completed | 4833.6 | 4876.8 | 43.2 |
| 5898 | Stirring Interstellar Waves | 27 | completed | 4877.6 | 4883.2 | 5.6 |
| 5894 | Splitting the Spatial Sea | 28 | completed | 4883.8 | 5318.7 | 434.9 |
| 5900 | Pathway to Pell | 28 | completed | 5319.7 | 5320.9 | 1.2 |
| 5849 | Changing of the Tides | 28 | completed | 5321.5 | 5413.6 | 92.0 |
| 5882 | Converted Casualties | 28 | completed | 5414.2 | 5825.9 | 411.7 |
| 5850 | Leaking Propaganda | 28 | completed | 5826.5 | 5970.4 | 143.9 |
| 5851 | Unwavering Faith | 28 | completed | 5971.0 | 6031.1 | 60.1 |
| 5852 | Offerings from the Deep | 28 | completed | 6031.9 | 6139.1 | 107.2 |
| 5853 | The Calmwater Ritual | 28 | accepted | 6139.7 |  |  |
| 5838 | Exotic Furs | 26 | completed | 6222.5 | 6436.6 | 214.1 |
| 5840 | ZubbleBubble Trouble | 26 | completed | 6437.2 | 7053.1 | 615.8 |
| 6836 | Expedition: Help Request | 28 | completed | 7104.4 | 7112.5 | 8.0 |
| 6837 | Expedition: Rage Logic | 28 | completed | 7113.2 | 7115.9 | 2.6 |
| 5884 | Disrupting Deadly Interrogations | 28 | accepted | 7117.5 |  |  |
| 5839 | On The Rocks | 26 | completed | 7193.1 | 7674.1 | 481.0 |
| 5832 | The Intern | 26 | completed | 7675.3 | 7680.4 | 5.1 |
| 5833 | Abduction Junction | 26 | completed | 7681.1 | 7916.5 | 235.5 |
| 5834 | Minimizing Losses | 26 | completed | 7917.1 | 8638.7 | 721.6 |
| 5835 | Creative Marketing | 26 | completed | 8639.3 | 9030.4 | 391.0 |
| 6025 | Calculated Hostility | 26 | completed | 9031.0 | 9269.3 | 238.3 |
| 5836 | You're Fired! | 26 | completed | 9269.9 | 9324.9 | 55.0 |
| 5841 | Hostile Takeover | 26 | completed | 9335.5 | 9362.0 | 26.4 |
| 5946 | Glacial Relations | 27 | completed | 9362.6 | 9363.8 | 1.2 |
| 8817 | The Squirg and I | 25 | accepted | 9400.9 |  |  |
| 7332 | A Real Fixer-Upper | 25 | completed | 9426.9 | 9596.8 | 169.9 |
| 5718 | Extra Crispy | 25 | completed | 9597.6 | 9741.8 | 144.1 |
| 5719 | If You Can't Beat Them, Blow Them Up | 25 | completed | 9742.4 | 9819.9 | 77.5 |
| 5700 | Mutagenocide | 25 | completed | 9820.5 | 10090.1 | 269.6 |
| 5702 | Datachrons of the Departed | 25 | completed | 10095.8 | 10286.4 | 190.6 |
| 5727 | Mutually Assured Destruction | 25 | accepted | 10287.0 |  |  |
| 8818 | An All-Consuming Passion | 25 | accepted | 10372.4 |  |  |
| 5722 | Road Kill | 25 | completed | 10956.0 | 11080.5 | 124.5 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5576 Redmoon's Reekage | the objective didn't advance in three tries | {:spell, 30832, []}; objective text: "Use Migisi's stinkbombs on Redmoon Marauders"; progress 0/10 after 3 attempts (10 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 5723 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5853 The Calmwater Ritual | the objective didn't advance in three tries | talk [25575]; objective text: "Give the $(vitem=28) to the $m(creature=34846)"; progress 1/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5884 Disrupting Deadly Interrogations | the objective didn't advance in three tries | kill [26095]; objective text: "Destroy $m(creature=26095)"; progress 0/1000 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8817 The Squirg and I | the objective didn't advance in three tries | {:spell, 45317, [24033]}; objective text: "Use the $(creature=46520) on Exile players and troops"; progress 0/10 after 3 attempts (0 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| unsupported_objective | 1 | 5727 Mutually Assured Destruction | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Escape the Terraformer!"; progress 0/1 after 1 attempts (11 s last) |  |
| objective_stuck | 1 | 8818 An All-Consuming Passion | the objective didn't advance in three tries | activate [46429]; objective text: "Lure the $(creature=46429) back to $(creature=46676)"; progress 0/1 after 3 attempts (165 s last) |  |

## Counters

- action_set_updates: 6
- activations: 221
- amps_taken: 27
- attackers_cleared: 68
- bags_equipped: 0
- bags_full: 35
- cast_refused_0x35: 695
- cast_refused_0xB6: 343
- cast_refused_0xD: 133
- cast_refused_0xF: 2
- casts: 5816
- client_packets_received: 457208
- combat_log_entries: 42271
- creatures_avoided: 2
- csi_answered: 16
- deaths: 6
- equipped_upgrades: 19
- fight_notes: 20
- fight_seconds: 4134
- fight_secs_died: 36
- fight_secs_futile: 59
- fight_secs_goal: 0
- fight_secs_killed: 3379
- fight_secs_timeout: 660
- fights_died: 5
- fights_futile: 4
- fights_goal: 1
- fights_killed: 253
- fights_timeout: 11
- fights_unfinished: 21
- gm_commands: 12
- group_quests_skipped: 5
- holocrypt_wakes: 5
- items_discarded: 145
- items_sold: 56
- junk_deleted: 117
- kills: 253
- loot_granted: 611
- loot_offered: 615
- metres_straight: 44038.644086772176
- metres_walked: 44011.32916136474
- move_corrections: 1
- objective_attempts: 125
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 3
- quest_abilities_granted: 9
- quest_ability_casts: 5
- quests_completed: 51
- repairs: 3
- repairs_refused: 2
- retreats: 3
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Challenge': 79, 'MoveCheck': 1, 'Repair': 2, 'ZoneChange': 3, 'ZoneMap': 1, 'untagged': 1}
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 49077
- taxi_gate_other_world: 1
- taxi_no_no_node_near_target: 53
- taxi_no_no_vendor_in_reach: 175
- taxi_notes: 80
- teleports: 32
- time_combat_s: 4277
- time_dialog_s: 38
- time_housekeeping_s: 43
- time_loot_s: 214
- time_overhead_s: 819
- time_pump_s: 10785
- time_recover_s: 509
- time_stuck_s: 841
- time_travel_s: 4631
- time_using_s: 550
- travel_calls: 229
- turn_in_room_made: 0
- units_credited: 190
- units_missed: 32
- vacuums: 246
- xp_gm: 934600
- xp_kill: 567542
- xp_kill_events: 239
- xp_other: 39470
- xp_quest: 668696
- xp_rest_bonus: 0
- zone_changes: 111
