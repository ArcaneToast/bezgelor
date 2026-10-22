# Day one: spellslinger (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `bb754426` |
| Race | human |
| Start | veteran |
| Result | stopped, level 6 of 15 |
| Runtime | 2133.8 s (budget 14400 s) |
| Quests | 30 completed of 31 attempted |
| Deaths | 9 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.3 |
| 4 | 639.9 |
| 5 | 1236.8 |
| 6 | 1724.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 9.4 | 242.1 | 232.7 |
| 3667 | The Tower | 3 | completed | 242.6 | 244.6 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 245.2 | 354.2 | 109.1 |
| 8961 | Wreckage Refuge | 3 | completed | 355.0 | 355.6 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 356.4 | 357.0 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 357.9 | 358.5 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 359.3 | 359.9 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 360.4 | 639.9 | 279.5 |
| 3741 | Scattered Supplies | 4 | completed | 640.6 | 661.2 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 662.0 | 676.2 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 676.8 | 853.8 | 177.0 |
| 4526 | Spatial Anomaly | 4 | completed | 854.7 | 856.7 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 857.5 | 867.0 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 868.0 | 868.6 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 869.5 | 870.1 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 870.9 | 1303.3 | 432.4 |
| 3963 | More Important Than Revenge | 5 | completed | 1303.9 | 1619.4 | 315.5 |
| 8962 | A Banner Day | 5 | completed | 1306.5 | 1307.1 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1307.8 | 1316.7 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 1317.7 | 1318.7 | 1.0 |
| 9153 | A Widow's Closure | 4 | completed | 1622.7 | 1623.2 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1624.4 | 1656.1 | 31.7 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1656.7 | 1657.3 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1657.9 | 1669.0 | 11.1 |
| 3777 | By Leaps and Bounds | 6 | completed | 1669.6 | 1702.5 | 32.9 |
| 4544 | Sweep and Clear | 6 | completed | 1703.1 | 1723.0 | 19.9 |
| 8953 | The Algoroc Accord | 6 | completed | 1723.7 | 1724.3 | 0.6 |
| 3780 | Deadstar Annihilation | 6 | completed | 1724.9 | 1974.6 | 249.7 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1975.2 | 2094.5 | 119.3 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2115.8 | 2129.0 | 13.2 |
| 10043 | Support Training: Healing | 6 | accepted | 2129.6 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| crash | 1 |  | the run stopped on an exception | key :respawn_ms not found in:      %{position: {214.9, -118.071, -242.872}, live: true, entity_type: 0, area_id: 0}  |  |

## Counters

- action_set_updates: 2
- activations: 61
- amps_taken: 0
- bags_equipped: 1
- bags_full: 2
- casts: 840
- client_packets_received: 52644
- combat_log_entries: 3096
- csi_answered: 5
- deaths: 9
- equipped_upgrades: 4
- events_not_started: 1
- fight_notes: 4
- fight_seconds: 958
- fight_secs_died: 37
- fight_secs_futile: 24
- fight_secs_killed: 897
- fights_died: 3
- fights_futile: 1
- fights_killed: 77
- fights_unfinished: 4
- group_quests_skipped: 3
- holdouts_ended: 3
- holocrypt_wakes: 5
- items_discarded: 19
- items_sold: 17
- junk_deleted: 18
- kills: 77
- loot_granted: 136
- loot_offered: 136
- objective_attempts: 39
- path_missions_tried: 3
- quests_completed: 30
- repairs: 1
- retreats: 5
- server_warnings_by_tag: {'Challenge': 4}
- spells_started: 4524
- teleports: 16
- time_combat_s: 992
- time_dialog_s: 19
- time_housekeeping_s: 7
- time_loot_s: 64
- time_overhead_s: 17
- time_pump_s: 2114
- time_recover_s: 757
- time_side_s: 43
- time_stuck_s: 0
- time_travel_s: 60
- time_using_s: 174
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 76
- xp_kill: 1014
- xp_kill_events: 86
- xp_other: 456
- xp_quest: 4043
- xp_rest_bonus: 0
- zone_changes: 56
