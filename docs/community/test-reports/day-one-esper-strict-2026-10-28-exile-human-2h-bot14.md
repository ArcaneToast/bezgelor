# Day one: esper (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 3: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2ecc0e9f` |
| Race | human |
| Start | novice |
| Result | reached_target, level 3 of 3 |
| Runtime | 501.0 s (budget 7200 s) |
| Quests | 4 completed of 4 attempted |
| Deaths | 0 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 1 | 5.2 |
| 2 | 313.1 |
| 3 | 500.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10525 | A Claim to Stake | 2 | completed | 319.0 | 387.5 | 68.5 |
| 10540 | Lots in Store! | 2 | completed | 388.1 | 395.3 | 7.2 |
| 10519 | Servicing Circuitry | 2 | completed | 395.8 | 429.8 | 34.0 |
| 10520 | Deconstruct the Construct | 2 | completed | 430.4 | 500.3 | 70.0 |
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
- casts: 82
- client_packets_received: 3746
- combat_log_entries: 190
- fight_seconds: 118
- fight_secs_goal: 0
- fight_secs_killed: 118
- fights_goal: 1
- fights_killed: 9
- fights_unfinished: 1
- interrupts_cast: 4
- items_discarded: 0
- items_sold: 0
- kills: 9
- loot_granted: 7
- loot_offered: 7
- metres_straight: 2874.600295562167
- metres_walked: 2874.6002955621393
- objective_attempts: 28
- quests_completed: 4
- server_warnings_by_tag: {'untagged': 4}
- spells_started: 299
- taxi_gate_npe: 18
- time_combat_s: 122
- time_dialog_s: 2
- time_housekeeping_s: 0
- time_loot_s: 11
- time_overhead_s: 23
- time_pump_s: 492
- time_recover_s: 0
- time_stuck_s: 0
- time_travel_s: 287
- time_using_s: 56
- travel_calls: 18
- turn_in_room_made: 0
- units_credited: 20
- vacuums: 6
- xp_kill: 30
- xp_kill_events: 15
- xp_quest: 1710
- xp_rest_bonus: 0
