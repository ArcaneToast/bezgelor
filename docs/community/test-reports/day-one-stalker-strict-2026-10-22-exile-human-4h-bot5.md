# Day one: stalker (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `57a78aa2` |
| Race | human |
| Start | veteran |
| Result | stopped, level 6 of 15 |
| Runtime | 1125.9 s (budget 14400 s) |
| Quests | 27 completed of 28 attempted |
| Deaths | 2 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.9 |
| 4 | 360.7 |
| 5 | 662.2 |
| 6 | 1105.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 9.0 | 173.3 | 164.4 |
| 3667 | The Tower | 3 | completed | 174.1 | 176.0 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 176.6 | 243.1 | 66.5 |
| 8961 | Wreckage Refuge | 3 | completed | 243.9 | 244.4 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 245.3 | 245.8 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 246.7 | 247.3 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 248.1 | 248.7 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 249.3 | 360.7 | 111.5 |
| 3741 | Scattered Supplies | 4 | completed | 361.4 | 382.0 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 382.7 | 397.0 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 397.6 | 492.9 | 95.3 |
| 4526 | Spatial Anomaly | 4 | completed | 493.8 | 495.8 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 496.6 | 506.1 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 507.1 | 507.7 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 508.7 | 509.2 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 510.0 | 693.2 | 183.2 |
| 3963 | More Important Than Revenge | 5 | completed | 693.7 | 1035.1 | 341.3 |
| 8962 | A Banner Day | 5 | completed | 696.4 | 697.0 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 697.6 | 706.6 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 707.5 | 708.6 | 1.1 |
| 9153 | A Widow's Closure | 4 | completed | 1038.6 | 1039.2 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1040.4 | 1052.5 | 12.1 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1053.1 | 1053.8 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1054.3 | 1065.4 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 1066.0 | 1084.7 | 18.8 |
| 4544 | Sweep and Clear | 6 | completed | 1085.3 | 1105.3 | 19.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1105.9 | 1111.2 | 5.3 |
| 10037 | Support Training: Tanking | 6 | accepted | 1111.8 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| crash | 1 |  | the run stopped on an exception | key :respawn_ms not found in:      %{       position: {-255.862, -118.78, 439.579},       live: true,       entity_type: 0,       area_id: 0     }  |  |

## Counters

- action_set_updates: 2
- activations: 51
- amps_taken: 0
- bags_equipped: 1
- bags_full: 3
- cast_refused_0x35: 118
- cast_refused_0xB6: 29
- casts: 1089
- client_packets_received: 33403
- combat_log_entries: 2060
- csi_answered: 5
- deaths: 2
- equipped_upgrades: 3
- events_not_started: 1
- fight_seconds: 462
- fight_secs_killed: 462
- fights_killed: 80
- group_quests_skipped: 3
- holdouts_ended: 3
- items_discarded: 27
- items_sold: 11
- junk_deleted: 27
- kills: 80
- loot_granted: 135
- loot_offered: 135
- objective_attempts: 30
- path_missions_completed: 1
- path_missions_tried: 3
- quests_completed: 27
- server_warnings_by_tag: {'Challenge': 3}
- spells_started: 1982
- teleports: 8
- time_combat_s: 509
- time_dialog_s: 17
- time_housekeeping_s: 7
- time_loot_s: 69
- time_overhead_s: 16
- time_pump_s: 1113
- time_recover_s: 278
- time_side_s: 56
- time_stuck_s: 4
- time_travel_s: 41
- time_using_s: 132
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 78
- xp_kill: 846
- xp_kill_events: 84
- xp_other: 456
- xp_quest: 3860
- xp_rest_bonus: 0
- zone_changes: 41
