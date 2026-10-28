# Day one: warrior (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 3: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2ecc0e9f` |
| Race | human |
| Start | novice |
| Result | reached_target, level 3 of 3 |
| Runtime | 473.7 s (budget 7200 s) |
| Quests | 4 completed of 4 attempted |
| Deaths | 0 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 1 | 5.3 |
| 2 | 286.8 |
| 3 | 472.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10525 | A Claim to Stake | 2 | completed | 292.8 | 361.3 | 68.5 |
| 10540 | Lots in Store! | 2 | completed | 361.8 | 369.0 | 7.2 |
| 10519 | Servicing Circuitry | 2 | completed | 369.6 | 403.5 | 34.0 |
| 10520 | Deconstruct the Construct | 2 | completed | 404.1 | 472.9 | 68.8 |
| 10513 |  |  | achieved |  |  |  |
| 10518 |  |  | achieved |  |  |  |
| 10527 |  |  | achieved |  |  |  |
| 10529 |  |  | achieved |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|

## Counters

- activations: 15
- attackers_cleared: 1
- bags_equipped: 0
- cast_refused_0x33: 3
- cast_refused_0xF: 3
- casts: 223
- client_packets_received: 4544
- combat_log_entries: 224
- fight_seconds: 92
- fight_secs_goal: 0
- fight_secs_killed: 92
- fights_goal: 1
- fights_killed: 9
- fights_unfinished: 1
- interrupts_cast: 6
- items_discarded: 0
- items_sold: 0
- kills: 9
- loot_granted: 17
- loot_offered: 17
- metres_straight: 2877.1864273410383
- metres_walked: 2877.186427341005
- objective_attempts: 28
- quests_completed: 4
- server_warnings_by_tag: {'untagged': 4}
- spells_started: 495
- taxi_gate_npe: 18
- time_combat_s: 97
- time_dialog_s: 2
- time_housekeeping_s: 0
- time_loot_s: 9
- time_overhead_s: 23
- time_pump_s: 465
- time_recover_s: 0
- time_stuck_s: 0
- time_travel_s: 287
- time_using_s: 56
- travel_calls: 18
- turn_in_room_made: 0
- units_credited: 20
- vacuums: 9
- xp_kill: 29
- xp_kill_events: 14
- xp_quest: 1710
- xp_rest_bonus: 0
