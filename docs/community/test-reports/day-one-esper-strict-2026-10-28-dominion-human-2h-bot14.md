# Day one: esper (Dominion), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 3: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2ecc0e9f` |
| Race | human |
| Start | novice |
| Result | reached_target, level 3 of 3 |
| Runtime | 471.2 s (budget 7200 s) |
| Quests | 4 completed of 4 attempted |
| Deaths | 0 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 1 | 2.5 |
| 2 | 289.2 |
| 3 | 471.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10526 | A Claim to Stake | 2 | completed | 293.0 | 361.6 | 68.6 |
| 10541 | Lots in Store! | 2 | completed | 362.2 | 369.4 | 7.2 |
| 10522 | Servicing Circuitry | 2 | completed | 369.9 | 403.9 | 34.0 |
| 10523 | Deconstruct the Construct | 2 | completed | 404.5 | 471.0 | 66.5 |
| 10521 |  |  | achieved |  |  |  |
| 10524 |  |  | achieved |  |  |  |
| 10532 |  |  | achieved |  |  |  |
| 10533 |  |  | achieved |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|

## Counters

- activations: 15
- bags_equipped: 0
- cast_refused_0x33: 1
- casts: 71
- client_packets_received: 3297
- combat_log_entries: 155
- fight_seconds: 96
- fight_secs_goal: 0
- fight_secs_killed: 96
- fights_goal: 1
- fights_killed: 10
- fights_unfinished: 1
- interrupts_cast: 4
- items_discarded: 0
- items_sold: 0
- kills: 10
- loot_granted: 9
- loot_offered: 9
- metres_straight: 2824.41578510394
- metres_walked: 2824.4157851039254
- objective_attempts: 28
- quests_completed: 4
- server_warnings_by_tag: {'untagged': 2}
- spells_started: 263
- taxi_gate_npe: 18
- time_combat_s: 101
- time_dialog_s: 2
- time_housekeeping_s: 0
- time_loot_s: 11
- time_overhead_s: 19
- time_pump_s: 465
- time_recover_s: 0
- time_stuck_s: 0
- time_travel_s: 281
- time_using_s: 56
- travel_calls: 18
- turn_in_room_made: 0
- units_credited: 20
- units_missed: 1
- vacuums: 6
- xp_kill: 26
- xp_kill_events: 11
- xp_quest: 1710
- xp_rest_bonus: 0
