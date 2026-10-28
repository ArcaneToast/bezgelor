# Day one: spellslinger (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 12: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7d4bfe74` |
| Race | human |
| Start | veteran |
| Segment | levels 9 to 12: A segment of a lane: the character was created at level 9 by a test command and placed at the start point, and was levelled to level 12. The levels before it were not played in this run. |
| Result | reached_target, level 12 of 12 |
| Runtime | 3887.2 s (budget 10800 s) |
| Quests | 23 completed of 23 attempted |
| Deaths | 3 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/spellslinger/human/strict/3-6/51:3831.782,-1018.094,-4640.777:3|exile/spellslinger/human/strict/6-9/51:4107.234,-1057.083,-4062.268:6|exile/spellslinger/human/strict/9-12/51:4587.529,-1109.604,-4053.051:9|exile/spellslinger/human/strict/12-15/51:5211.1,-884.204,-2338.369:12' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=15 DAY_ONE_TIME_BUDGET=10800 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.2 |
| 10 | 779.7 |
| 11 | 2367.5 |
| 12 | 3886.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4826 | Power Struggle  | 12 | completed | 15.8 | 65.9 | 50.1 |
| 4984 | Death from Above | 12 | completed | 89.4 | 141.2 | 51.9 |
| 4983 | Stone Compatriot Rescue | 12 | completed | 187.0 | 284.6 | 97.6 |
| 4978 | Coming in Hot! | 12 | completed | 285.5 | 332.8 | 47.2 |
| 4856 | The Best Offense | 12 | completed | 333.4 | 683.9 | 350.5 |
| 4842 | Power Surge | 12 | completed | 685.1 | 779.7 | 94.6 |
| 5465 | Shields Up | 12 | completed | 780.4 | 911.3 | 130.8 |
| 4989 | Clear a Path to Belle | 12 | completed | 921.9 | 1108.7 | 186.8 |
| 5469 | Scientific Sampling | 12 | completed | 1128.4 | 1406.5 | 278.1 |
| 4987 | Spawned Out | 12 | completed | 1407.1 | 2112.9 | 705.8 |
| 7635 | Augmentation Case Study | 12 | completed | 2113.6 | 2367.5 | 253.9 |
| 5318 | Grafted Gronyx | 12 | completed | 2368.8 | 2839.1 | 470.3 |
| 8986 | A Dangerous Discovery | 13 | completed | 2862.0 | 3094.4 | 232.4 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 3103.9 | 3111.2 | 7.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3136.4 | 3139.1 | 2.7 |
| 7005 | Risky Riches | 9 | completed | 3142.1 | 3260.3 | 118.2 |
| 8825 | Popping Spiders | 11 | completed | 3309.7 | 3325.5 | 15.8 |
| 8816 | Unwinding Webs | 11 | completed | 3326.2 | 3424.6 | 98.4 |
| 6968 | Gather the Crew | 10 | completed | 3426.4 | 3480.6 | 54.2 |
| 6969 | Making Contact | 10 | completed | 3481.3 | 3536.1 | 54.8 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 3536.7 | 3648.4 | 111.7 |
| 6970 | Follow the Data | 10 | completed | 3649.0 | 3757.4 | 108.4 |
| 6971 | A Taste of Augmentation | 10 | completed | 3758.1 | 3885.9 | 127.8 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|

## Counters

- action_set_updates: 4
- activations: 52
- amps_taken: 9
- attackers_cleared: 27
- bags_equipped: 0
- bags_full: 4
- cast_refused_0xF: 24
- casts: 1051
- client_packets_received: 198775
- combat_log_entries: 16622
- csi_answered: 7
- deaths: 3
- equipped_upgrades: 3
- fight_notes: 1
- fight_seconds: 1338
- fight_secs_died: 4
- fight_secs_killed: 1334
- fights_died: 1
- fights_killed: 80
- fights_unfinished: 1
- gm_commands: 12
- group_quests_skipped: 7
- heals_cast: 14
- holocrypt_wakes: 3
- items_discarded: 22
- items_sold: 20
- junk_deleted: 22
- kills: 80
- loot_granted: 180
- loot_offered: 180
- metres_straight: 16536.874146274648
- metres_walked: 16536.874146275335
- objective_attempts: 58
- quest_abilities_granted: 1
- quest_abilities_removed: 1
- quest_ability_casts: 2
- quests_completed: 23
- rest_heals: 13
- retreats: 1
- scenario_kit_equipped: 11
- server_warnings_by_tag: {}
- spell_cast_notes: 2
- spells_started: 19553
- taxi_gate_other_world: 2
- taxi_no_no_node_near_target: 44
- taxi_no_no_unlocked_nodes: 7
- taxi_no_no_vendor_in_reach: 47
- taxi_notes: 70
- teleports: 15
- time_combat_s: 1381
- time_dialog_s: 15
- time_housekeeping_s: 9
- time_loot_s: 66
- time_overhead_s: 123
- time_pump_s: 3770
- time_recover_s: 410
- time_stuck_s: 52
- time_travel_s: 1708
- time_using_s: 176
- travel_calls: 100
- turn_in_room_made: 0
- units_credited: 62
- vacuums: 81
- xp_gm: 15620
- xp_kill: 7034
- xp_kill_events: 91
- xp_quest: 19978
- xp_rest_bonus: 0
- zone_changes: 48
