# Day one: medic (Dominion), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 30: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `5ff2d1a7` |
| Race | human |
| Start | veteran |
| Segment | levels 25 to 30: A segment of a lane: the character was created at level 25 by a test command and placed at the start point, and was levelled to level 30. The levels before it were not played in this run. |
| Result | reached_target, level 30 of 30 |
| Runtime | 13140.7 s (budget 28800 s) |
| Quests | 46 completed of 49 attempted |
| Deaths | 12 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 14.4 |
| 26 | 1230.2 |
| 27 | 4325.2 |
| 28 | 6257.9 |
| 29 | 9207.1 |
| 30 | 13139.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5823 | Into Augment Facility X426 | 28 | completed | 47.9 | 727.4 | 679.5 |
| 5934 | The Beckoning Hand  | 28 | completed | 746.4 | 747.1 | 0.8 |
| 5826 | The Fall of the Ascendancy | 28 | completed | 763.1 | 794.0 | 30.8 |
| 5825 | Destroying Corrupting Tools | 28 | completed | 794.7 | 1006.0 | 211.3 |
| 5824 | Indoctrination Denied | 28 | completed | 1025.8 | 1148.8 | 122.9 |
| 5827 | Meeting with Metal Maw Prime | 28 | completed | 1149.4 | 1230.2 | 80.8 |
| 8109 | A Loyal Subject | 28 | completed | 1251.8 | 1325.0 | 73.3 |
| 8768 | Return to Illium | 28 | completed | 1380.9 | 1384.6 | 3.7 |
| 5669 | Convoy to Wigwalli | 25 | completed | 1437.1 | 1438.3 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 1438.9 | 1450.3 | 11.4 |
| 5572 | Charting the Course | 25 | completed | 1450.9 | 1459.9 | 9.0 |
| 5574 | In the Bosun's Brig | 25 | completed | 1460.5 | 1513.5 | 53.0 |
| 5578 | Portside of Starboard | 25 | completed | 1514.3 | 1724.7 | 210.4 |
| 5576 | Redmoon's Reekage | 25 | accepted | 1725.6 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 1750.3 | 2061.2 | 310.9 |
| 5725 | Critical Condition | 25 | achieved | 2082.6 |  |  |
| 5726 | For Science | 25 | completed | 2746.1 | 2762.0 | 15.9 |
| 5721 | Four Deadly Sins | 25 | completed | 2767.0 | 3039.3 | 272.2 |
| 5720 | The Dead Walking | 25 | completed | 3042.4 | 3567.0 | 524.6 |
| 5717 | No Man Left For Dead | 25 | completed | 3568.0 | 3724.5 | 156.5 |
| 5723 | Walking on Eggshells | 25 | completed | 3725.1 | 3755.1 | 30.1 |
| 5890 | Tempest Tides | 28 | completed | 3753.9 | 4369.4 | 615.4 |
| 5888 | Into the Undertow | 27 | completed | 4370.0 | 5542.9 | 1172.9 |
| 5892 | Darkwater Abyss | 27 | completed | 5543.5 | 5751.4 | 207.9 |
| 5896 | Primal Powers and Triton's Dread | 27 | completed | 5752.1 | 5834.5 | 82.4 |
| 5898 | Stirring Interstellar Waves | 27 | completed | 5835.2 | 5840.8 | 5.6 |
| 5894 | Splitting the Spatial Sea | 28 | completed | 5841.4 | 6327.8 | 486.3 |
| 5900 | Pathway to Pell | 28 | completed | 6328.5 | 6329.7 | 1.2 |
| 5849 | Changing of the Tides | 28 | completed | 6330.3 | 6422.2 | 91.9 |
| 5882 | Converted Casualties | 28 | completed | 6422.8 | 7497.1 | 1074.3 |
| 5850 | Leaking Propaganda | 28 | completed | 7497.7 | 7811.0 | 313.3 |
| 5851 | Unwavering Faith | 28 | completed | 7811.6 | 7953.0 | 141.4 |
| 5852 | Offerings from the Deep | 28 | completed | 7953.7 | 8061.0 | 107.3 |
| 5853 | The Calmwater Ritual | 28 | accepted | 8061.7 |  |  |
| 5838 | Exotic Furs | 26 | completed | 8144.7 | 8522.6 | 377.9 |
| 5840 | ZubbleBubble Trouble | 26 | completed | 8523.2 | 9243.1 | 719.9 |
| 6836 | Expedition: Help Request | 28 | completed | 9294.5 | 9302.5 | 8.0 |
| 6837 | Expedition: Rage Logic | 28 | completed | 9303.1 | 9305.7 | 2.6 |
| 5884 | Disrupting Deadly Interrogations | 28 | completed | 9307.4 | 9386.0 | 78.6 |
| 5839 | On The Rocks | 26 | completed | 9418.9 | 10220.6 | 801.6 |
| 5832 | The Intern | 26 | completed | 10221.8 | 10226.9 | 5.1 |
| 5833 | Abduction Junction | 26 | completed | 10227.6 | 10598.1 | 370.6 |
| 5834 | Minimizing Losses | 26 | completed | 10598.8 | 11910.1 | 1311.4 |
| 5835 | Creative Marketing | 26 | completed | 11910.8 | 12304.4 | 393.6 |
| 6025 | Calculated Hostility | 26 | completed | 12329.2 | 12615.2 | 286.0 |
| 5836 | You're Fired! | 26 | completed | 12615.8 | 12666.5 | 50.7 |
| 5841 | Hostile Takeover | 26 | completed | 12677.1 | 12703.6 | 26.5 |
| 5946 | Glacial Relations | 27 | completed | 12704.3 | 12705.5 | 1.2 |
| 8817 | The Squirg and I | 25 | completed | 12743.0 | 13139.9 | 396.9 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5576 Redmoon's Reekage | the objective didn't advance in three tries | {:spell, 30832, []}; objective text: "Use Migisi's stinkbombs on Redmoon Marauders"; progress 0/10 after 3 attempts (10 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 5725 Critical Condition | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 5723 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5853 The Calmwater Ritual | the objective didn't advance in three tries | talk [25575]; objective text: "Give the $(vitem=28) to the $m(creature=34846)"; progress 1/3 after 3 attempts (0 s last) |  |

## Counters

- action_set_updates: 6
- activations: 152
- amps_taken: 27
- attackers_cleared: 63
- bags_equipped: 0
- bags_full: 40
- cast_refused_0x33: 1895
- cast_refused_0xA7: 140
- cast_refused_0xD: 1782
- cast_refused_0xF: 2
- casts: 8083
- client_packets_received: 640538
- combat_log_entries: 61185
- creatures_avoided: 2
- csi_answered: 16
- deaths: 12
- equipped_upgrades: 15
- fight_notes: 37
- fight_seconds: 7017
- fight_secs_died: 22
- fight_secs_futile: 56
- fight_secs_goal: 0
- fight_secs_killed: 5139
- fight_secs_timeout: 1800
- fights_died: 5
- fights_futile: 2
- fights_goal: 1
- fights_killed: 246
- fights_timeout: 30
- fights_unfinished: 38
- gm_commands: 12
- group_quests_skipped: 5
- heals_cast: 760
- holocrypt_wakes: 11
- items_discarded: 180
- items_sold: 29
- junk_deleted: 141
- kills: 246
- loot_granted: 546
- loot_offered: 553
- metres_straight: 38593.81147264325
- metres_walked: 38181.291908144805
- move_corrections: 2
- objective_attempts: 115
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 4
- quest_abilities_granted: 17
- quest_abilities_removed: 1
- quest_ability_casts: 15
- quests_completed: 46
- repairs: 3
- rest_heals: 148
- retreats: 2
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Challenge': 95, 'MoveCheck': 1, 'ZoneChange': 7, 'untagged': 1}
- side_content_checks: 1
- side_content_foreign_world: 1
- spell_cast_notes: 10
- spells_started: 85219
- taxi_gate_other_world: 1
- taxi_no_no_node_near_target: 56
- taxi_no_no_vendor_in_reach: 145
- taxi_notes: 80
- teleports: 29
- time_combat_s: 7170
- time_dialog_s: 100
- time_housekeeping_s: 42
- time_loot_s: 202
- time_overhead_s: 477
- time_pump_s: 12669
- time_recover_s: 825
- time_stuck_s: 81
- time_travel_s: 3974
- time_using_s: 350
- travel_calls: 202
- turn_in_room_made: 0
- units_credited: 140
- units_missed: 23
- vacuums: 247
- xp_gm: 934600
- xp_kill: 589084
- xp_kill_events: 253
- xp_other: 39470
- xp_quest: 639447
- xp_rest_bonus: 0
- zone_changes: 110
