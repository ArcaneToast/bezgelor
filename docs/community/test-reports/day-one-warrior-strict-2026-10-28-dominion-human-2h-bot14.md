# Day one: warrior (Dominion), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 3: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2ecc0e9f` |
| Race | human |
| Start | novice |
| Result | reached_target, level 3 of 3 |
| Runtime | 453.1 s (budget 7200 s) |
| Quests | 4 completed of 4 attempted |
| Deaths | 0 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 1 | 3.5 |
| 2 | 267.8 |
| 3 | 452.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10526 | A Claim to Stake | 2 | completed | 271.6 | 340.2 | 68.6 |
| 10541 | Lots in Store! | 2 | completed | 340.8 | 348.0 | 7.2 |
| 10522 | Servicing Circuitry | 2 | completed | 348.5 | 382.5 | 34.0 |
| 10523 | Deconstruct the Construct | 2 | completed | 383.1 | 452.9 | 69.9 |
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
- cast_refused_0x33: 3
- cast_refused_0xF: 5
- casts: 199
- client_packets_received: 4001
- combat_log_entries: 186
- fight_seconds: 83
- fight_secs_goal: 0
- fight_secs_killed: 83
- fights_goal: 1
- fights_killed: 9
- fights_unfinished: 1
- interrupts_cast: 5
- items_discarded: 0
- items_sold: 0
- kills: 9
- loot_granted: 14
- loot_offered: 14
- metres_straight: 2834.694554434028
- metres_walked: 2834.694554434008
- objective_attempts: 28
- quests_completed: 4
- server_warnings_by_tag: {'untagged': 2}
- spells_started: 425
- taxi_gate_npe: 18
- time_combat_s: 87
- time_dialog_s: 2
- time_housekeeping_s: 0
- time_loot_s: 7
- time_overhead_s: 20
- time_pump_s: 445
- time_recover_s: 0
- time_stuck_s: 0
- time_travel_s: 280
- time_using_s: 56
- travel_calls: 18
- turn_in_room_made: 0
- units_credited: 20
- units_missed: 1
- vacuums: 9
- xp_kill: 26
- xp_kill_events: 11
- xp_quest: 1710
- xp_rest_bonus: 0
