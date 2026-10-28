# Day one: stalker (Dominion), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 3: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2ecc0e9f` |
| Race | human |
| Start | novice |
| Result | reached_target, level 3 of 3 |
| Runtime | 423.1 s (budget 7200 s) |
| Quests | 4 completed of 4 attempted |
| Deaths | 0 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 1 | 2.5 |
| 2 | 259.9 |
| 3 | 423.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10526 | A Claim to Stake | 2 | completed | 263.9 | 332.5 | 68.6 |
| 10541 | Lots in Store! | 2 | completed | 333.1 | 340.3 | 7.2 |
| 10522 | Servicing Circuitry | 2 | completed | 340.8 | 374.8 | 34.0 |
| 10523 | Deconstruct the Construct | 2 | completed | 375.4 | 423.0 | 47.6 |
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
- cast_refused_0x35: 3
- casts: 108
- client_packets_received: 3499
- combat_log_entries: 215
- fight_seconds: 48
- fight_secs_goal: 0
- fight_secs_killed: 48
- fights_goal: 1
- fights_killed: 10
- fights_unfinished: 1
- interrupts_cast: 4
- items_discarded: 0
- items_sold: 0
- kills: 10
- loot_granted: 11
- loot_offered: 11
- metres_straight: 2824.028268497671
- metres_walked: 2824.0282684976573
- objective_attempts: 28
- quests_completed: 4
- server_warnings_by_tag: {'untagged': 1}
- spells_started: 266
- taxi_gate_npe: 18
- time_combat_s: 53
- time_dialog_s: 2
- time_housekeeping_s: 0
- time_loot_s: 12
- time_overhead_s: 19
- time_pump_s: 417
- time_recover_s: 0
- time_stuck_s: 0
- time_travel_s: 281
- time_using_s: 56
- travel_calls: 18
- turn_in_room_made: 0
- units_credited: 20
- units_missed: 1
- vacuums: 7
- xp_kill: 26
- xp_kill_events: 11
- xp_quest: 1710
- xp_rest_bonus: 0
