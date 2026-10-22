# Day one: warrior (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `57a78aa2` |
| Race | human |
| Start | veteran |
| Result | stopped, level 6 of 15 |
| Runtime | 1377.4 s (budget 14400 s) |
| Quests | 27 completed of 28 attempted |
| Deaths | 3 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.1 |
| 4 | 644.8 |
| 5 | 1018.9 |
| 6 | 1336.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 9.2 | 259.8 | 250.6 |
| 3667 | The Tower | 3 | completed | 260.4 | 262.4 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 262.9 | 371.5 | 108.6 |
| 8961 | Wreckage Refuge | 3 | completed | 372.5 | 373.0 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 373.8 | 374.4 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 375.3 | 375.9 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 376.7 | 377.3 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 377.8 | 644.8 | 266.9 |
| 3741 | Scattered Supplies | 4 | completed | 645.5 | 666.2 | 20.7 |
| 3886 | Fiery Distraction | 4 | completed | 666.9 | 681.2 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 681.9 | 811.3 | 129.4 |
| 4526 | Spatial Anomaly | 4 | completed | 812.2 | 814.2 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 815.0 | 824.5 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 825.7 | 826.3 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 827.2 | 827.8 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 828.5 | 1034.8 | 206.3 |
| 3963 | More Important Than Revenge | 5 | completed | 1035.4 | 1280.6 | 245.2 |
| 8962 | A Banner Day | 5 | completed | 1038.1 | 1038.6 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1039.3 | 1048.2 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 1049.3 | 1050.3 | 1.0 |
| 9153 | A Widow's Closure | 4 | completed | 1283.2 | 1283.8 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1285.0 | 1299.7 | 14.7 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1300.3 | 1300.9 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1301.5 | 1312.5 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 1313.1 | 1336.0 | 22.8 |
| 4544 | Sweep and Clear | 6 | completed | 1336.7 | 1356.6 | 19.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1357.3 | 1362.6 | 5.3 |
| 10037 | Support Training: Tanking | 6 | accepted | 1363.3 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| crash | 1 |  | the run stopped on an exception | key :respawn_ms not found in:      %{       position: {-255.862, -118.78, 439.579},       live: true,       entity_type: 0,       area_id: 0     }  |  |

## Counters

- action_set_updates: 2
- activations: 50
- amps_taken: 0
- bags_equipped: 1
- bags_full: 4
- cast_refused_0x33: 39
- cast_refused_0xF: 41
- casts: 1635
- client_packets_received: 36632
- combat_log_entries: 1679
- csi_answered: 5
- deaths: 3
- equipped_upgrades: 8
- events_not_started: 1
- fight_notes: 4
- fight_seconds: 666
- fight_secs_died: 2
- fight_secs_futile: 28
- fight_secs_killed: 636
- fights_died: 2
- fights_futile: 2
- fights_killed: 68
- fights_unfinished: 4
- group_quests_skipped: 3
- holdouts_ended: 3
- holocrypt_wakes: 2
- items_discarded: 25
- items_sold: 4
- junk_deleted: 20
- kills: 68
- loot_granted: 169
- loot_offered: 169
- objective_attempts: 32
- path_missions_completed: 3
- path_missions_tried: 3
- quests_completed: 27
- retreats: 2
- server_warnings_by_tag: {'Challenge': 3}
- spells_started: 3132
- teleports: 12
- time_combat_s: 704
- time_dialog_s: 17
- time_housekeeping_s: 6
- time_loot_s: 58
- time_overhead_s: 17
- time_pump_s: 1361
- time_recover_s: 326
- time_side_s: 72
- time_stuck_s: 4
- time_travel_s: 46
- time_using_s: 131
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 68
- xp_kill: 954
- xp_kill_events: 101
- xp_other: 456
- xp_quest: 3860
- xp_rest_bonus: 0
- zone_changes: 45
