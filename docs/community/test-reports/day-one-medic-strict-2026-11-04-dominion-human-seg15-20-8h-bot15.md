# Day one: medic (Dominion), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7e041ebf` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 10628.0 s (budget 28800 s) |
| Quests | 74 completed of 74 attempted |
| Deaths | 6 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 11.3 |
| 16 | 1341.6 |
| 17 | 2766.2 |
| 18 | 4618.4 |
| 19 | 7557.9 |
| 20 | 10627.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6313 | Citizens Under Siege | 18 | completed | 22.9 | 52.0 | 29.1 |
| 6324 | Defenses Offline | 18 | completed | 52.6 | 107.3 | 54.7 |
| 6403 | Blackheart Slayer | 18 | completed | 107.9 | 299.7 | 191.8 |
| 6332 | Disable the Detonators | 18 | completed | 314.0 | 428.2 | 114.2 |
| 6440 | Dominion Reserves | 18 | completed | 429.4 | 519.3 | 89.9 |
| 6346 | Detonator Duplicates | 18 | completed | 519.9 | 603.2 | 83.3 |
| 6355 | Close The Portals | 18 | completed | 603.8 | 760.7 | 156.9 |
| 6388 | Blackheart Prisoners | 18 | completed | 761.3 | 1033.2 | 271.8 |
| 6397 | Ritual Intervention | 18 | completed | 1033.8 | 1042.7 | 8.9 |
| 6571 | Scrap for Enhancements | 18 | completed | 1066.3 | 1082.1 | 15.8 |
| 6565 | Scrap for Damage Booster | 18 | completed | 1082.7 | 1083.3 | 0.6 |
| 6569 | Scrap for Heal Booster | 18 | completed | 1083.9 | 1084.5 | 0.6 |
| 6570 | Scrap for Defense Booster | 18 | completed | 1085.1 | 1085.7 | 0.6 |
| 5651 | Redsnout the Ravenous | 15 | completed | 1129.0 | 1168.3 | 39.3 |
| 5652 | Strangling Strangleweed | 15 | completed | 1171.4 | 1212.1 | 40.6 |
| 5880 | Resuming Production | 16 | completed | 1256.8 | 1369.5 | 112.8 |
| 5931 | Robo Recycling | 16 | completed | 1380.0 | 1731.1 | 351.1 |
| 3896 | Robo Resurrection | 16 | completed | 1731.9 | 1745.9 | 14.0 |
| 3904 | Hostile Geomorphs | 16 | completed | 1746.7 | 2025.4 | 278.8 |
| 5843 | Positive Probability | 16 | completed | 2026.1 | 2124.1 | 98.0 |
| 3970 | Freebots Don't Work For Free | 16 | completed | 2138.1 | 2197.6 | 59.5 |
| 6011 | Pink Slips For Everyone | 16 | completed | 2198.2 | 2287.9 | 89.7 |
| 6012 | Freebot Negotiations | 16 | completed | 2288.6 | 2335.0 | 46.4 |
| 3905 | Getting Out the Code | 16 | completed | 2335.6 | 2459.6 | 124.0 |
| 3947 | Another Successful Procedure | 17 | completed | 2493.2 | 2521.1 | 27.9 |
| 3900 | Honey Troubles | 17 | completed | 2523.1 | 2526.0 | 3.0 |
| 6029 | Distress Call | 17 | completed | 2526.7 | 2559.1 | 32.4 |
| 5910 | Station A-22 Relief | 17 | completed | 2559.7 | 2577.4 | 17.7 |
| 5980 | Buzzbing Onslaught | 17 | completed | 2578.1 | 2599.2 | 21.1 |
| 5928 | Honeyhive Defenders | 17 | completed | 2601.4 | 2766.2 | 164.7 |
| 5973 | Top Tier Taste | 15 | completed | 2767.3 | 2872.3 | 105.0 |
| 6006 | Death to the Queen | 17 | completed | 2895.7 | 2963.7 | 68.0 |
| 5977 | Station B-34 Relief | 17 | completed | 2964.3 | 2985.3 | 21.0 |
| 6021 | Station B-34 SOS | 17 | completed | 2986.0 | 2986.6 | 0.6 |
| 5991 | Artillery for Breakfast | 17 | completed | 3002.0 | 3086.0 | 84.0 |
| 6032 | Order of Battle | 17 | completed | 3086.7 | 3248.3 | 161.6 |
| 6010 | Extreme Prejudice | 17 | completed | 3248.9 | 3319.9 | 71.0 |
| 6051 | Invasion Averted | 17 | completed | 3320.9 | 3322.1 | 1.2 |
| 7698 | Miner Yeti Report | 16 | completed | 3348.9 | 3396.0 | 47.2 |
| 5976 | A Dishonest Mistake | 16 | completed | 3417.8 | 3447.2 | 29.4 |
| 5955 | The Red Tape of Courage | 16 | completed | 3447.9 | 3477.7 | 29.8 |
| 3890 | Security Upgrades | 16 | completed | 3491.4 | 3542.2 | 50.8 |
| 3891 | The Great Cubig Heist | 16 | completed | 3542.9 | 3613.7 | 70.8 |
| 3901 | Not Fit For Consumption | 16 | completed | 3621.7 | 3634.5 | 12.8 |
| 5944 | Here a Minute Ago | 16 | completed | 3635.2 | 3664.6 | 29.4 |
| 3902 | The Prime Cubig | 16 | completed | 3665.2 | 3807.1 | 141.9 |
| 3932 | Cuboar Whitewash | 16 | completed | 3812.1 | 3995.4 | 183.3 |
| 6008 | Unscheduled Maintenance | 16 | completed | 4012.9 | 4204.1 | 191.2 |
| 5970 | Survey Says | 17 | completed | 4238.8 | 4304.0 | 65.2 |
| 5969 | Marked Territory | 17 | completed | 4304.7 | 4656.7 | 352.0 |
| 5971 | Leader of the Pack | 17 | completed | 4657.5 | 4770.5 | 113.0 |
| 6046 | Life Found a Way | 16 | completed | 4790.9 | 4845.4 | 54.6 |
| 6559 | Reporting In | 17 | completed | 4901.3 | 4901.9 | 0.6 |
| 6562 | Flying South for the War | 18 | completed | 4902.6 | 5001.2 | 98.6 |
| 6820 | Leave No Trace | 21 | completed | 5017.9 | 5325.9 | 308.0 |
| 6736 | Break of Dawn | 21 | completed | 5326.6 | 5349.8 | 23.3 |
| 6738 | Osun Oversight | 21 | completed | 5350.5 | 5466.8 | 116.3 |
| 6749 | Overrun and Overgrown | 21 | completed | 5467.5 | 6113.7 | 646.2 |
| 6750 | Flip the Switch | 21 | completed | 6114.3 | 6475.5 | 361.2 |
| 6404 | Dust to Dust | 18 | completed | 6482.0 | 6774.7 | 292.7 |
| 6520 | Bought the Farm | 19 | completed | 6775.4 | 6793.4 | 18.1 |
| 6188 | Breaker of Bonds | 19 | completed | 6794.1 | 7366.1 | 572.1 |
| 6207 | Bingberry Bootlegging | 19 | completed | 7366.8 | 7762.1 | 395.2 |
| 6245 | Loading Zone: No Landing | 19 | completed | 7762.7 | 7918.0 | 155.3 |
| 6265 | Stomping Out the Embers | 19 | completed | 7946.1 | 8191.4 | 245.3 |
| 6544 | Contraband Cleanup | 19 | completed | 8192.1 | 8801.7 | 609.6 |
| 6295 | Fallow Fields | 19 | completed | 8802.3 | 9150.1 | 347.8 |
| 6315 | Put Him Down | 19 | completed | 9178.8 | 9291.3 | 112.5 |
| 6521 | A Digging Interest | 19 | completed | 9319.9 | 9340.6 | 20.6 |
| 6421 | Medical Defense | 19 | completed | 9341.3 | 9351.9 | 10.6 |
| 6439 | Disrupting Power | 19 | completed | 9352.5 | 9473.8 | 121.3 |
| 6427 | Priceless Cargo | 19 | completed | 9474.5 | 9669.8 | 195.4 |
| 6540 | Abandoned Tech | 19 | completed | 9678.3 | 9740.2 | 61.9 |
| 6442 | More Scrap for the Pile | 19 | completed | 9740.8 | 10627.7 | 886.8 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld or ServerLoadingScreen for world 22 {-2180.3724507469387, -904.7151, -807.2952945310234}; server said ["ServerGenericError 34"] |  |

## Counters

- action_set_in_combat: 2
- action_set_updates: 6
- activations: 161
- amps_taken: 17
- attackers_cleared: 149
- bags_equipped: 0
- bags_full: 23
- cast_refused_0x11: 1
- cast_refused_0x33: 1172
- cast_refused_0xA7: 283
- cast_refused_0xD: 1052
- cast_refused_0xF: 3
- casts: 5519
- client_packets_received: 223754
- combat_log_entries: 18089
- csi_answered: 36
- deaths: 6
- equipped_upgrades: 10
- fight_notes: 18
- fight_seconds: 4341
- fight_secs_died: 49
- fight_secs_futile: 16
- fight_secs_killed: 3436
- fight_secs_timeout: 840
- fights_died: 3
- fights_futile: 1
- fights_killed: 304
- fights_timeout: 14
- fights_unfinished: 18
- gm_commands: 12
- group_quests_skipped: 12
- heals_cast: 1195
- holocrypt_wakes: 3
- items_discarded: 83
- items_sold: 103
- junk_deleted: 82
- kills: 304
- loot_granted: 680
- loot_offered: 686
- metres_straight: 44398.14907736498
- metres_walked: 44279.45873890939
- move_corrections: 1
- objective_attempts: 127
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 3
- quest_abilities_granted: 4
- quest_abilities_removed: 4
- quest_ability_casts: 11
- quests_completed: 74
- repairs: 3
- rest_heals: 59
- retreats: 1
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 29, 'Terrain': 1, 'ZoneChange': 18, 'untagged': 1}
- side_content_checks: 0
- side_content_foreign_world: 0
- spell_cast_notes: 6
- spells_started: 25009
- taxi_flights: 1
- taxi_no_margin: 18
- taxi_no_no_node_near_target: 89
- taxi_no_no_vendor_in_reach: 163
- taxi_notes: 80
- taxi_s: 3
- teleports: 8
- time_combat_s: 4503
- time_dialog_s: 81
- time_housekeeping_s: 36
- time_loot_s: 263
- time_overhead_s: 190
- time_pump_s: 10397
- time_recover_s: 428
- time_stuck_s: 125
- time_travel_s: 4649
- time_using_s: 477
- travel_calls: 271
- turn_in_room_made: 0
- units_credited: 172
- units_missed: 1
- vacuums: 301
- xp_gm: 99820
- xp_kill: 128078
- xp_kill_events: 353
- xp_other: 2617
- xp_quest: 110237
- xp_rest_bonus: 0
- zone_changes: 123
