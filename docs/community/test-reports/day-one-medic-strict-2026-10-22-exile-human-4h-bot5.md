# Day one: medic (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `57a78aa2` |
| Race | human |
| Start | veteran |
| Result | stopped, level 6 of 15 |
| Runtime | 1004.8 s (budget 14400 s) |
| Quests | 27 completed of 28 attempted |
| Deaths | 2 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.7 |
| 4 | 397.1 |
| 5 | 619.5 |
| 6 | 973.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 8.5 | 129.2 | 120.7 |
| 3667 | The Tower | 3 | completed | 129.9 | 131.9 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 132.5 | 205.6 | 73.1 |
| 8961 | Wreckage Refuge | 3 | completed | 206.4 | 207.0 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 207.8 | 208.4 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 209.3 | 209.8 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 210.7 | 211.2 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 211.8 | 397.1 | 185.3 |
| 3741 | Scattered Supplies | 4 | completed | 397.9 | 418.5 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 419.2 | 433.4 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 434.0 | 500.1 | 66.1 |
| 4526 | Spatial Anomaly | 4 | completed | 501.0 | 503.0 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 503.8 | 513.3 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 514.3 | 514.9 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 515.8 | 516.4 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 517.1 | 636.2 | 119.1 |
| 3963 | More Important Than Revenge | 5 | completed | 636.8 | 932.5 | 295.7 |
| 8962 | A Banner Day | 5 | completed | 639.4 | 640.0 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 640.6 | 649.6 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 650.6 | 651.6 | 1.1 |
| 9153 | A Widow's Closure | 4 | completed | 935.2 | 935.8 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 937.0 | 943.8 | 6.8 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 944.4 | 945.1 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 945.7 | 956.7 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 957.3 | 973.5 | 16.2 |
| 4544 | Sweep and Clear | 6 | completed | 974.1 | 994.1 | 19.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 994.7 | 1000.1 | 5.4 |
| 10073 | Support Training: Healing | 6 | accepted | 1000.8 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| crash | 1 |  | the run stopped on an exception | key :respawn_ms not found in:      %{       position: {214.907, -118.071, 445.791},       live: true,       entity_type: 0,       area_id: 0     }  |  |

## Counters

- action_set_updates: 2
- activations: 51
- amps_taken: 0
- bags_equipped: 1
- bags_full: 5
- cast_refused_0x33: 64
- cast_refused_0xD: 91
- casts: 483
- client_packets_received: 31939
- combat_log_entries: 1556
- csi_answered: 5
- deaths: 2
- equipped_upgrades: 5
- events_not_started: 1
- fight_seconds: 370
- fight_secs_killed: 370
- fights_killed: 84
- group_quests_skipped: 3
- holdouts_ended: 3
- holocrypt_wakes: 1
- items_discarded: 32
- items_sold: 4
- junk_deleted: 25
- kills: 84
- loot_granted: 152
- loot_offered: 152
- objective_attempts: 30
- path_missions_completed: 2
- path_missions_tried: 3
- quests_completed: 27
- retreats: 1
- server_warnings_by_tag: {'Challenge': 3}
- spells_started: 2581
- teleports: 11
- time_combat_s: 411
- time_dialog_s: 17
- time_housekeeping_s: 7
- time_loot_s: 72
- time_overhead_s: 16
- time_pump_s: 993
- time_recover_s: 243
- time_side_s: 63
- time_stuck_s: 4
- time_travel_s: 44
- time_using_s: 132
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 81
- xp_kill: 866
- xp_kill_events: 92
- xp_other: 456
- xp_quest: 3860
- xp_rest_bonus: 0
- zone_changes: 43
