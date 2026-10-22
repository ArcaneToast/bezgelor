# Day one: esper (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `57a78aa2` |
| Race | human |
| Start | veteran |
| Result | stopped, level 6 of 15 |
| Runtime | 1961.4 s (budget 14400 s) |
| Quests | 31 completed of 33 attempted |
| Deaths | 8 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.7 |
| 4 | 729.9 |
| 5 | 1145.7 |
| 6 | 1609.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 10.0 | 179.6 | 169.6 |
| 3667 | The Tower | 3 | completed | 180.3 | 182.3 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 182.8 | 293.9 | 111.1 |
| 8961 | Wreckage Refuge | 3 | completed | 294.9 | 295.5 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 296.3 | 296.9 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 297.8 | 298.3 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 299.2 | 299.8 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 300.3 | 729.9 | 429.6 |
| 3741 | Scattered Supplies | 4 | completed | 730.6 | 751.2 | 20.6 |
| 3886 | Fiery Distraction | 4 | completed | 751.9 | 766.2 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 766.8 | 911.3 | 144.6 |
| 4526 | Spatial Anomaly | 4 | completed | 912.2 | 914.2 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 915.0 | 924.5 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 925.5 | 926.1 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 927.1 | 927.6 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 928.3 | 1206.0 | 277.7 |
| 3963 | More Important Than Revenge | 5 | completed | 1206.6 | 1511.3 | 304.8 |
| 8962 | A Banner Day | 5 | completed | 1209.2 | 1209.8 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 1210.4 | 1219.4 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 1220.3 | 1221.3 | 1.0 |
| 9153 | A Widow's Closure | 4 | completed | 1512.5 | 1513.1 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1514.3 | 1540.5 | 26.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1541.1 | 1541.8 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1542.4 | 1553.4 | 11.1 |
| 3777 | By Leaps and Bounds | 6 | completed | 1554.0 | 1588.0 | 34.0 |
| 4544 | Sweep and Clear | 6 | completed | 1588.6 | 1608.5 | 19.9 |
| 8953 | The Algoroc Accord | 6 | completed | 1609.2 | 1609.8 | 0.6 |
| 3780 | Deadstar Annihilation | 6 | completed | 1610.4 | 1747.0 | 136.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1747.6 | 1834.2 | 86.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1854.9 | 1887.2 | 32.3 |
| 10043 | Support Training: Healing | 6 | accepted | 1887.8 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1951.0 | 1956.7 | 5.6 |
| 10073 | Support Training: Healing | 6 | accepted | 1957.3 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| teleport_failed | 3 | 10043  | a GM teleport was refused | stepping onto teleporter 71123 gave no ServerChangeWorld |  |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | {:training_room, 4821}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) |  |
| crash | 1 |  | the run stopped on an exception | key :respawn_ms not found in:      %{       position: {214.907, -118.071, 445.791},       live: true,       entity_type: 0,       area_id: 0     }  |  |

## Counters

- action_set_updates: 2
- activations: 61
- amps_taken: 0
- bags_equipped: 1
- bags_full: 5
- cast_refused_0x33: 19
- cast_refused_0xB6: 30
- casts: 643
- client_packets_received: 34656
- combat_log_entries: 1344
- creatures_avoided: 2
- csi_answered: 5
- deaths: 8
- equipped_upgrades: 5
- events_not_started: 1
- fight_notes: 4
- fight_seconds: 789
- fight_secs_died: 36
- fight_secs_futile: 10
- fight_secs_killed: 743
- fights_died: 3
- fights_futile: 1
- fights_killed: 69
- fights_unfinished: 4
- group_quests_skipped: 3
- holdouts_ended: 3
- holocrypt_wakes: 4
- items_discarded: 34
- items_sold: 8
- junk_deleted: 29
- kills: 69
- loot_granted: 133
- loot_offered: 134
- objective_attempts: 42
- path_missions_tried: 3
- quests_completed: 31
- repairs: 1
- retreats: 4
- server_warnings_by_tag: {'Challenge': 3, 'Instance': 3}
- spells_started: 1839
- teleports: 19
- time_combat_s: 821
- time_dialog_s: 20
- time_housekeeping_s: 8
- time_loot_s: 58
- time_overhead_s: 80
- time_pump_s: 1945
- time_recover_s: 698
- time_side_s: 42
- time_stuck_s: 67
- time_travel_s: 60
- time_using_s: 174
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 65
- xp_kill: 926
- xp_kill_events: 81
- xp_other: 456
- xp_quest: 4533
- xp_rest_bonus: 0
- zone_changes: 53
