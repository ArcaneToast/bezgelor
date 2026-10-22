# Day one: engineer (Exile), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `57a78aa2` |
| Race | human |
| Start | veteran |
| Result | stopped, level 6 of 15 |
| Runtime | 1370.1 s (budget 14400 s) |
| Quests | 31 completed of 33 attempted |
| Deaths | 4 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.5 |
| 4 | 388.0 |
| 5 | 687.6 |
| 6 | 1130.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 10.0 | 136.3 | 126.3 |
| 3667 | The Tower | 3 | completed | 136.9 | 138.9 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 139.4 | 211.1 | 71.7 |
| 8961 | Wreckage Refuge | 3 | completed | 212.1 | 212.7 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 213.5 | 214.0 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 215.0 | 215.5 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 216.4 | 216.9 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 217.5 | 388.0 | 170.5 |
| 3741 | Scattered Supplies | 4 | completed | 388.7 | 409.6 | 20.9 |
| 3886 | Fiery Distraction | 4 | completed | 410.4 | 424.6 | 14.3 |
| 3797 | Securing the Area | 4 | completed | 425.4 | 496.7 | 71.3 |
| 4526 | Spatial Anomaly | 4 | completed | 497.5 | 499.5 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 500.4 | 509.9 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 510.9 | 511.5 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 512.4 | 513.0 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 513.7 | 707.8 | 194.1 |
| 3963 | More Important Than Revenge | 5 | completed | 708.4 | 1045.0 | 336.6 |
| 8962 | A Banner Day | 5 | completed | 711.0 | 711.6 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 712.2 | 721.2 | 8.9 |
| 3670 | Calm Before the Storm | 5 | completed | 722.2 | 723.1 | 1.0 |
| 9153 | A Widow's Closure | 4 | completed | 1047.9 | 1048.5 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1049.7 | 1068.4 | 18.7 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1069.0 | 1069.6 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1070.2 | 1081.3 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 1081.9 | 1108.9 | 27.1 |
| 4544 | Sweep and Clear | 6 | completed | 1109.7 | 1129.6 | 19.9 |
| 8953 | The Algoroc Accord | 6 | completed | 1130.2 | 1130.8 | 0.6 |
| 3780 | Deadstar Annihilation | 6 | completed | 1131.4 | 1208.5 | 77.1 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1209.1 | 1271.3 | 62.2 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1272.9 | 1286.1 | 13.2 |
| 10070 | Support Training: Tanking | 6 | accepted | 1286.7 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1349.9 | 1355.2 | 5.3 |
| 10037 | Support Training: Tanking | 6 | accepted | 1356.0 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| teleport_failed | 3 | 10070  | a GM teleport was refused | stepping onto teleporter 71124 gave no ServerChangeWorld |  |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | {:training_room, 4819}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) |  |
| crash | 1 |  | the run stopped on an exception | key :respawn_ms not found in:      %{       position: {-255.862, -118.78, 439.579},       live: true,       entity_type: 0,       area_id: 0     }  |  |

## Counters

- action_set_in_combat: 2
- action_set_updates: 2
- activations: 61
- amps_taken: 0
- bags_equipped: 1
- bags_full: 4
- cast_refused_0x33: 9
- cast_refused_0xD: 7
- casts: 472
- client_packets_received: 36248
- combat_log_entries: 1876
- csi_answered: 5
- deaths: 4
- equipped_upgrades: 6
- events_not_started: 1
- fight_notes: 2
- fight_seconds: 582
- fight_secs_died: 1
- fight_secs_futile: 10
- fight_secs_killed: 571
- fights_died: 1
- fights_futile: 1
- fights_killed: 89
- fights_unfinished: 2
- group_quests_skipped: 3
- holdouts_ended: 3
- holocrypt_wakes: 1
- items_discarded: 30
- items_sold: 8
- junk_deleted: 28
- kills: 89
- loot_granted: 147
- loot_offered: 147
- objective_attempts: 41
- path_missions_tried: 3
- quests_completed: 31
- retreats: 1
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 3, 'Instance': 3}
- spells_started: 1950
- teleports: 13
- time_combat_s: 619
- time_dialog_s: 21
- time_housekeeping_s: 8
- time_loot_s: 76
- time_overhead_s: 80
- time_pump_s: 1353
- time_recover_s: 296
- time_side_s: 46
- time_stuck_s: 66
- time_travel_s: 51
- time_using_s: 174
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 86
- xp_kill: 963
- xp_kill_events: 92
- xp_other: 456
- xp_quest: 4533
- xp_rest_bonus: 0
- zone_changes: 47
