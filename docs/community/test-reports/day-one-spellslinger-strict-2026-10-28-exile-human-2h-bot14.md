# Day one: spellslinger (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 3: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2ecc0e9f` |
| Race | human |
| Start | novice |
| Result | reached_target, level 3 of 3 |
| Runtime | 516.3 s (budget 7200 s) |
| Quests | 4 completed of 4 attempted |
| Deaths | 0 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 1 | 2.4 |
| 2 | 334.9 |
| 3 | 516.2 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10525 | A Claim to Stake | 2 | completed | 339.6 | 408.1 | 68.5 |
| 10540 | Lots in Store! | 2 | completed | 408.7 | 415.9 | 7.2 |
| 10519 | Servicing Circuitry | 2 | completed | 416.4 | 450.4 | 34.0 |
| 10520 | Deconstruct the Construct | 2 | completed | 451.0 | 516.2 | 65.2 |
| 10513 |  |  | achieved |  |  |  |
| 10518 |  |  | achieved |  |  |  |
| 10527 |  |  | achieved |  |  |  |
| 10529 |  |  | achieved |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|

## Counters

- activations: 15
- attackers_cleared: 6
- bags_equipped: 0
- casts: 110
- client_packets_received: 5992
- combat_log_entries: 450
- fight_seconds: 121
- fight_secs_goal: 0
- fight_secs_killed: 121
- fights_goal: 1
- fights_killed: 14
- fights_unfinished: 1
- interrupts_cast: 5
- items_discarded: 0
- items_sold: 0
- kills: 14
- loot_granted: 11
- loot_offered: 11
- metres_straight: 2796.3845249153046
- metres_walked: 2796.384524915277
- objective_attempts: 28
- position_resyncs: 5
- quests_completed: 4
- server_warnings_by_tag: {'untagged': 3}
- spells_started: 681
- taxi_gate_npe: 18
- time_combat_s: 130
- time_dialog_s: 2
- time_housekeeping_s: 0
- time_loot_s: 17
- time_overhead_s: 19
- time_pump_s: 509
- time_recover_s: 13
- time_stuck_s: 0
- time_travel_s: 278
- time_using_s: 56
- travel_calls: 18
- turn_in_room_made: 0
- units_credited: 20
- units_missed: 1
- vacuums: 8
- xp_kill: 33
- xp_kill_events: 18
- xp_quest: 1710
- xp_rest_bonus: 0
