# Day one: spellslinger (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 6: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7d4bfe74` |
| Race | human |
| Start | veteran |
| Segment | levels 3 to 6: A segment of a lane: the character was created at level 3 by a test command and placed at the start point, and was levelled to level 6. The levels before it were not played in this run. |
| Result | reached_target, level 6 of 6 |
| Runtime | 4044.8 s (budget 10800 s) |
| Quests | 23 completed of 24 attempted |
| Deaths | 14 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/spellslinger/human/strict/3-6/51:3831.782,-1018.094,-4640.777:3|exile/spellslinger/human/strict/6-9/51:4107.234,-1057.083,-4062.268:6|exile/spellslinger/human/strict/9-12/51:4587.529,-1109.604,-4053.051:9|exile/spellslinger/human/strict/12-15/51:5211.1,-884.204,-2338.369:12' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=15 DAY_ONE_TIME_BUDGET=10800 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.7 |
| 4 | 1395.9 |
| 5 | 2578.0 |
| 6 | 4044.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3780 | Deadstar Annihilation | 6 | accepted | 13.9 |  |  |
| 4609 | The Loftite Hunt Begins | 6 | completed | 603.9 | 617.9 | 14.1 |
| 4541 | Troublesome Tremors | 6 | completed | 618.6 | 675.1 | 56.6 |
| 3777 | By Leaps and Bounds | 6 | completed | 675.7 | 702.4 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 707.6 | 746.0 | 38.4 |
| 8953 | The Algoroc Accord | 6 | completed | 762.5 | 799.3 | 36.8 |
| 4523 | Local Loftite Discoveries | 6 | completed | 763.1 | 789.4 | 26.3 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 805.4 | 1282.0 | 476.6 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1295.8 | 1354.0 | 58.2 |
| 5317 | An Eye for the Color | 6 | completed | 1381.0 | 1395.9 | 14.9 |
| 4519 | Protostar SOS | 7 | completed | 1401.7 | 1459.9 | 58.2 |
| 4525 | Repairing the Core | 7 | completed | 1460.5 | 1514.5 | 53.9 |
| 4528 | Bots Can't Swim | 7 | completed | 1515.3 | 1597.4 | 82.1 |
| 4527 | Irradiated Creatures | 7 | completed | 1598.1 | 1817.5 | 219.5 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1821.5 | 2205.1 | 383.6 |
| 4536 | Yeti Extermination | 7 | completed | 2205.9 | 2383.4 | 177.6 |
| 4946 | Dragged Off.... | 7 | completed | 2392.4 | 2475.0 | 82.6 |
| 4948 | Release the Hounds  | 6 | completed | 2520.7 | 2615.3 | 94.6 |
| 4538 | Expensive Diet | 8 | completed | 2649.9 | 2925.8 | 275.9 |
| 3786 | Technical Difficulties | 8 | completed | 2935.2 | 3106.6 | 171.4 |
| 4952 | DRED Reckoning | 8 | completed | 3107.2 | 3278.3 | 171.1 |
| 3785 | Unwelcome Guests | 8 | completed | 3278.9 | 3465.4 | 186.5 |
| 3765 | He's the Brains | 8 | completed | 3466.1 | 3835.7 | 369.7 |
| 3769 | Up, Up, and Away | 8 | completed | 3856.2 | 4044.5 | 188.3 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3780 Deadstar Annihilation | the objective didn't advance in three tries | kill [13669]; objective text: "Kill $(creature=13669)"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_in_combat: 1
- action_set_updates: 3
- activations: 45
- amps_taken: 0
- attackers_cleared: 22
- bags_equipped: 0
- bags_full: 4
- cast_refused_0x4: 1
- cast_refused_0xD: 3
- casts: 1036
- client_packets_received: 198095
- combat_log_entries: 16949
- creatures_avoided: 1
- deaths: 14
- equipped_upgrades: 4
- fight_notes: 8
- fight_seconds: 1259
- fight_secs_died: 125
- fight_secs_killed: 1134
- fights_died: 8
- fights_killed: 52
- fights_unfinished: 8
- gm_commands: 1
- group_quests_skipped: 2
- holocrypt_wakes: 9
- item_uses: 2
- items_discarded: 23
- items_sold: 10
- junk_deleted: 19
- kills: 52
- loot_granted: 117
- loot_offered: 117
- metres_straight: 16497.55048994251
- metres_walked: 16459.665393725
- objective_attempts: 45
- quests_completed: 23
- repairs: 2
- retreats: 1
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 4, 'MoveCheck': 1}
- spells_started: 19991
- taxi_no_margin: 1
- taxi_no_no_node_near_target: 41
- taxi_no_no_vendor_in_reach: 41
- taxi_notes: 65
- teleports: 8
- time_combat_s: 1299
- time_dialog_s: 16
- time_housekeeping_s: 8
- time_loot_s: 45
- time_overhead_s: 36
- time_pump_s: 3949
- time_recover_s: 737
- time_stuck_s: 219
- time_travel_s: 1709
- time_using_s: 194
- travel_calls: 83
- turn_in_room_made: 0
- units_credited: 47
- vacuums: 49
- xp_kill: 959
- xp_kill_events: 65
- xp_quest: 3853
- xp_rest_bonus: 0
- zone_changes: 43
