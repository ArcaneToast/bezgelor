# Day one: spellslinger (Dominion), strict mode, 2026-11-01

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `175facc7` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | stopped, level 19 of 20 |
| Runtime | 14460.5 s (budget 14400 s) |
| Quests | 58 completed of 60 attempted |
| Deaths | 21 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_START=veteran DAY_ONE_START_AT=22:-2180.897,-904.715,-805.933:15 DAY_ONE_TARGET_LEVEL=20 DAY_ONE_TIME_BUDGET=14400 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.7 |
| 16 | 2965.6 |
| 17 | 5881.0 |
| 18 | 9441.5 |
| 19 | 14043.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6313 | Citizens Under Siege | 18 | completed | 19.2 | 47.6 | 28.4 |
| 6324 | Defenses Offline | 18 | completed | 48.2 | 102.9 | 54.7 |
| 6403 | Blackheart Slayer | 18 | completed | 103.5 | 668.4 | 564.9 |
| 6332 | Disable the Detonators | 18 | completed | 683.2 | 970.6 | 287.3 |
| 6440 | Dominion Reserves | 18 | accepted | 971.7 |  |  |
| 6571 | Scrap for Enhancements | 18 | completed | 1023.2 | 1064.8 | 41.6 |
| 6565 | Scrap for Damage Booster | 18 | completed | 1065.4 | 1066.0 | 0.6 |
| 6569 | Scrap for Heal Booster | 18 | completed | 1066.6 | 1067.2 | 0.6 |
| 6570 | Scrap for Defense Booster | 18 | completed | 1067.8 | 1068.4 | 0.6 |
| 5651 | Redsnout the Ravenous | 15 | completed | 1111.7 | 1169.5 | 57.8 |
| 5652 | Strangling Strangleweed | 15 | completed | 1172.6 | 1213.3 | 40.6 |
| 5880 | Resuming Production | 16 | completed | 1257.9 | 1476.5 | 218.6 |
| 5931 | Robo Recycling | 16 | completed | 1486.9 | 2950.8 | 1463.9 |
| 3896 | Robo Resurrection | 16 | completed | 2951.4 | 2965.6 | 14.2 |
| 3904 | Hostile Geomorphs | 16 | completed | 2966.4 | 3561.6 | 595.3 |
| 5843 | Positive Probability | 16 | completed | 3562.3 | 3688.9 | 126.6 |
| 3970 | Freebots Don't Work For Free | 16 | completed | 3689.5 | 3749.0 | 59.5 |
| 6011 | Pink Slips For Everyone | 16 | completed | 3749.6 | 3839.3 | 89.6 |
| 6012 | Freebot Negotiations | 16 | completed | 3839.9 | 3886.3 | 46.4 |
| 3905 | Getting Out the Code | 16 | completed | 3886.9 | 4232.0 | 345.1 |
| 3947 | Another Successful Procedure | 17 | completed | 4265.2 | 4284.7 | 19.5 |
| 3900 | Honey Troubles | 17 | completed | 4286.7 | 4289.7 | 3.0 |
| 6029 | Distress Call | 17 | completed | 4290.3 | 4322.7 | 32.4 |
| 5910 | Station A-22 Relief | 17 | completed | 4323.3 | 4341.1 | 17.8 |
| 5980 | Buzzbing Onslaught | 17 | completed | 4341.7 | 4362.8 | 21.1 |
| 5928 | Honeyhive Defenders | 17 | completed | 4365.1 | 5140.4 | 775.4 |
| 5973 | Top Tier Taste | 15 | completed | 5141.4 | 5317.9 | 176.5 |
| 6006 | Death to the Queen | 17 | completed | 5341.2 | 5436.8 | 95.6 |
| 5977 | Station B-34 Relief | 17 | completed | 5437.4 | 5458.4 | 21.0 |
| 6021 | Station B-34 SOS | 17 | completed | 5459.1 | 5459.7 | 0.6 |
| 5991 | Artillery for Breakfast | 17 | completed | 5475.1 | 5576.4 | 101.3 |
| 6032 | Order of Battle | 17 | completed | 5577.0 | 5816.3 | 239.3 |
| 6010 | Extreme Prejudice | 17 | completed | 5816.9 | 5916.3 | 99.4 |
| 6051 | Invasion Averted | 17 | completed | 5917.2 | 5918.4 | 1.2 |
| 7698 | Miner Yeti Report | 16 | completed | 5945.2 | 6020.0 | 74.8 |
| 5976 | A Dishonest Mistake | 16 | completed | 6041.8 | 6071.2 | 29.4 |
| 5955 | The Red Tape of Courage | 16 | completed | 6071.8 | 6101.6 | 29.8 |
| 3890 | Security Upgrades | 16 | completed | 6115.5 | 6200.7 | 85.2 |
| 3891 | The Great Cubig Heist | 16 | completed | 6201.3 | 6272.0 | 70.7 |
| 3901 | Not Fit For Consumption | 16 | completed | 6280.1 | 6321.7 | 41.6 |
| 5944 | Here a Minute Ago | 16 | completed | 6322.3 | 6351.7 | 29.4 |
| 3902 | The Prime Cubig | 16 | completed | 6352.3 | 6541.3 | 188.9 |
| 3932 | Cuboar Whitewash | 16 | completed | 6546.2 | 7131.7 | 585.6 |
| 6008 | Unscheduled Maintenance | 16 | completed | 7149.1 | 7733.8 | 584.7 |
| 5970 | Survey Says | 17 | completed | 7769.2 | 7834.4 | 65.2 |
| 5969 | Marked Territory | 17 | completed | 7835.8 | 8513.0 | 677.1 |
| 5971 | Leader of the Pack | 17 | completed | 8513.6 | 8635.8 | 122.2 |
| 6046 | Life Found a Way | 16 | completed | 8656.0 | 8710.6 | 54.6 |
| 5613 | Radio Silence | 15 | completed | 8757.2 | 8812.5 | 55.4 |
| 5614 | Self-Reliance | 15 | completed | 8816.6 | 9076.5 | 260.0 |
| 5615 | Search Party | 15 | completed | 9080.2 | 9201.4 | 121.2 |
| 6442 | More Scrap for the Pile | 19 | completed | 9244.8 | 9779.8 | 535.0 |
| 6421 | Medical Defense | 19 | completed | 9782.1 | 9792.2 | 10.1 |
| 6439 | Disrupting Power | 19 | completed | 9792.9 | 10049.2 | 256.3 |
| 6427 | Priceless Cargo | 19 | completed | 10049.8 | 10348.2 | 298.4 |
| 6540 | Abandoned Tech | 19 | completed | 10356.7 | 10501.4 | 144.7 |
| 6466 | Administrative Error | 19 | completed | 10503.8 | 10680.2 | 176.5 |
| 6522 | Clouds on the Horizon | 19 | completed | 10681.0 | 10704.9 | 23.8 |
| 6327 | Crystalline Immunity  | 19 | completed | 10705.5 | 12414.4 | 1708.9 |
| 6330 | We'll Need Something Sticky... | 19 | accepted | 12415.1 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6440 Dominion Reserves | the objective didn't advance in three tries | {:spell, 33665, [29056]}; objective text: "Create a projection of the $(creature=29056)"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 1
- action_set_updates: 4
- activations: 128
- amps_taken: 15
- attackers_cleared: 111
- bags_equipped: 0
- bags_full: 12
- cast_refused_0x11: 1
- cast_refused_0xA7: 40
- cast_refused_0xF: 224
- casts: 6459
- client_packets_received: 236070
- combat_log_entries: 25508
- creatures_avoided: 3
- csi_answered: 25
- deaths: 21
- equipped_upgrades: 9
- fight_notes: 40
- fight_seconds: 7840
- fight_secs_died: 263
- fight_secs_futile: 44
- fight_secs_killed: 5433
- fight_secs_timeout: 2100
- fights_died: 11
- fights_futile: 1
- fights_killed: 225
- fights_timeout: 35
- fights_unfinished: 47
- gm_commands: 12
- group_quests_skipped: 12
- heals_cast: 402
- holocrypt_wakes: 16
- items_discarded: 43
- items_sold: 92
- junk_deleted: 42
- kills: 225
- loot_granted: 546
- loot_offered: 567
- metres_straight: 39020.093945256696
- metres_walked: 38963.220906790506
- objective_attempts: 131
- position_resyncs: 2
- quest_abilities_granted: 15
- quest_ability_casts: 1
- quests_completed: 58
- repairs: 5
- rest_heals: 73
- retreats: 3
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 6, 'MoveCheck': 1, 'ZoneChange': 10, 'untagged': 1}
- spell_cast_notes: 1
- spells_started: 25930
- taxi_no_margin: 17
- taxi_no_no_node_near_target: 80
- taxi_no_no_vendor_in_reach: 119
- taxi_notes: 80
- teleports: 3
- time_combat_s: 7979
- time_dialog_s: 37
- time_housekeeping_s: 27
- time_loot_s: 191
- time_overhead_s: 90
- time_pump_s: 14272
- time_recover_s: 1624
- time_stuck_s: 314
- time_travel_s: 4087
- time_using_s: 425
- travel_calls: 216
- turn_in_room_made: 0
- units_credited: 126
- units_missed: 2
- vacuums: 236
- xp_gm: 99820
- xp_kill: 103998
- xp_kill_events: 277
- xp_other: 723
- xp_quest: 70673
- xp_rest_bonus: 0
- zone_changes: 116
