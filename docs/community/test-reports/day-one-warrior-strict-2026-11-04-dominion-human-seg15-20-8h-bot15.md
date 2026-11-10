# Day one: warrior (Dominion), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7e041ebf` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 12335.2 s (budget 28800 s) |
| Quests | 74 completed of 75 attempted |
| Deaths | 13 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.3 |
| 16 | 1962.4 |
| 17 | 4877.8 |
| 18 | 7390.6 |
| 19 | 9859.5 |
| 20 | 12334.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6313 | Citizens Under Siege | 18 | completed | 15.9 | 46.6 | 30.6 |
| 6324 | Defenses Offline | 18 | completed | 47.2 | 102.2 | 55.0 |
| 6403 | Blackheart Slayer | 18 | completed | 102.8 | 471.9 | 369.1 |
| 6332 | Disable the Detonators | 18 | completed | 487.0 | 600.9 | 113.9 |
| 6440 | Dominion Reserves | 18 | completed | 602.0 | 691.9 | 89.9 |
| 6346 | Detonator Duplicates | 18 | completed | 692.5 | 776.5 | 83.9 |
| 6355 | Close The Portals | 18 | completed | 777.2 | 1072.0 | 294.8 |
| 6388 | Blackheart Prisoners | 18 | completed | 1072.6 | 1449.9 | 377.3 |
| 6397 | Ritual Intervention | 18 | completed | 1450.5 | 1487.5 | 37.0 |
| 6571 | Scrap for Enhancements | 18 | completed | 1511.3 | 1552.6 | 41.4 |
| 6565 | Scrap for Damage Booster | 18 | completed | 1553.3 | 1553.8 | 0.6 |
| 6569 | Scrap for Heal Booster | 18 | completed | 1554.5 | 1555.1 | 0.6 |
| 6570 | Scrap for Defense Booster | 18 | completed | 1555.7 | 1556.3 | 0.6 |
| 5651 | Redsnout the Ravenous | 15 | completed | 1599.6 | 1655.5 | 55.9 |
| 5652 | Strangling Strangleweed | 15 | completed | 1658.6 | 1699.3 | 40.7 |
| 5880 | Resuming Production | 16 | completed | 1743.9 | 2007.7 | 263.8 |
| 5931 | Robo Recycling | 16 | completed | 2018.4 | 3102.2 | 1083.8 |
| 3896 | Robo Resurrection | 16 | completed | 3121.8 | 3155.0 | 33.2 |
| 3904 | Hostile Geomorphs | 16 | completed | 3156.4 | 3560.1 | 403.7 |
| 5843 | Positive Probability | 16 | completed | 3560.8 | 3714.1 | 153.4 |
| 3970 | Freebots Don't Work For Free | 16 | completed | 3714.8 | 3774.3 | 59.5 |
| 6011 | Pink Slips For Everyone | 16 | completed | 3774.9 | 3864.6 | 89.7 |
| 6012 | Freebot Negotiations | 16 | completed | 3865.2 | 3911.7 | 46.5 |
| 3905 | Getting Out the Code | 16 | completed | 3912.3 | 4153.2 | 240.9 |
| 3947 | Another Successful Procedure | 17 | completed | 4169.2 | 4197.5 | 28.3 |
| 3900 | Honey Troubles | 17 | completed | 4199.6 | 4202.5 | 3.0 |
| 6029 | Distress Call | 17 | completed | 4203.2 | 4235.6 | 32.4 |
| 5910 | Station A-22 Relief | 17 | completed | 4236.2 | 4253.9 | 17.7 |
| 5980 | Buzzbing Onslaught | 17 | completed | 4254.6 | 4275.7 | 21.1 |
| 5928 | Honeyhive Defenders | 17 | completed | 4277.9 | 4661.1 | 383.2 |
| 5973 | Top Tier Taste | 15 | completed | 4662.3 | 4789.4 | 127.2 |
| 6006 | Death to the Queen | 17 | completed | 4812.7 | 4904.9 | 92.2 |
| 5977 | Station B-34 Relief | 17 | completed | 4905.7 | 4926.8 | 21.0 |
| 6021 | Station B-34 SOS | 17 | completed | 4927.4 | 4928.0 | 0.6 |
| 5991 | Artillery for Breakfast | 17 | completed | 4943.4 | 5032.4 | 89.0 |
| 6032 | Order of Battle | 17 | completed | 5033.1 | 5266.2 | 233.2 |
| 6010 | Extreme Prejudice | 17 | completed | 5266.9 | 5367.1 | 100.2 |
| 6051 | Invasion Averted | 17 | completed | 5367.7 | 5368.9 | 1.2 |
| 7698 | Miner Yeti Report | 16 | completed | 5395.7 | 5497.6 | 101.9 |
| 5976 | A Dishonest Mistake | 16 | completed | 5519.4 | 5548.9 | 29.4 |
| 5955 | The Red Tape of Courage | 16 | completed | 5549.5 | 5579.4 | 29.8 |
| 3890 | Security Upgrades | 16 | completed | 5593.1 | 5669.9 | 76.8 |
| 3891 | The Great Cubig Heist | 16 | completed | 5670.5 | 5741.3 | 70.8 |
| 3901 | Not Fit For Consumption | 16 | completed | 5749.4 | 5785.7 | 36.4 |
| 5944 | Here a Minute Ago | 16 | completed | 5786.4 | 5815.8 | 29.4 |
| 3902 | The Prime Cubig | 16 | completed | 5816.4 | 6042.6 | 226.1 |
| 3932 | Cuboar Whitewash | 16 | completed | 6078.3 | 6488.4 | 410.0 |
| 6008 | Unscheduled Maintenance | 16 | completed | 6505.9 | 6799.0 | 293.1 |
| 5970 | Survey Says | 17 | completed | 6833.6 | 6898.8 | 65.2 |
| 5969 | Marked Territory | 17 | completed | 6899.4 | 7390.6 | 491.2 |
| 5971 | Leader of the Pack | 17 | completed | 7391.4 | 7512.5 | 121.0 |
| 6046 | Life Found a Way | 16 | completed | 7532.8 | 7587.4 | 54.6 |
| 6559 | Reporting In | 17 | completed | 7643.2 | 7643.8 | 0.6 |
| 6562 | Flying South for the War | 18 | completed | 7644.4 | 7743.0 | 98.6 |
| 6820 | Leave No Trace | 21 | completed | 7759.7 | 8233.0 | 473.3 |
| 6736 | Break of Dawn | 21 | completed | 8233.7 | 8256.9 | 23.3 |
| 6738 | Osun Oversight | 21 | completed | 8257.6 | 8373.9 | 116.3 |
| 6749 | Overrun and Overgrown | 21 | completed | 8374.6 | 8741.5 | 366.9 |
| 6750 | Flip the Switch | 21 | completed | 8742.1 | 8852.2 | 110.1 |
| 6404 | Dust to Dust | 18 | completed | 8856.8 | 9083.6 | 226.7 |
| 6520 | Bought the Farm | 19 | completed | 9084.4 | 9102.4 | 18.1 |
| 6188 | Breaker of Bonds | 19 | completed | 9103.1 | 9309.6 | 206.5 |
| 6207 | Bingberry Bootlegging | 19 | completed | 9310.3 | 9745.8 | 435.6 |
| 6245 | Loading Zone: No Landing | 19 | completed | 9746.5 | 9885.4 | 138.9 |
| 6265 | Stomping Out the Embers | 19 | completed | 9914.1 | 10136.3 | 222.2 |
| 6544 | Contraband Cleanup | 19 | completed | 10136.9 | 10632.7 | 495.8 |
| 6295 | Fallow Fields | 19 | completed | 10633.4 | 10826.9 | 193.5 |
| 6315 | Put Him Down | 19 | completed | 10856.4 | 10951.9 | 95.5 |
| 6521 | A Digging Interest | 19 | completed | 10952.5 | 10973.2 | 20.6 |
| 6421 | Medical Defense | 19 | completed | 10973.8 | 10984.4 | 10.6 |
| 6439 | Disrupting Power | 19 | completed | 10985.1 | 11184.3 | 199.2 |
| 6427 | Priceless Cargo | 19 | completed | 11184.9 | 11332.9 | 148.0 |
| 6540 | Abandoned Tech | 19 | completed | 11341.4 | 11421.8 | 80.4 |
| 6442 | More Scrap for the Pile | 19 | completed | 11422.5 | 12248.1 | 825.7 |
| 6466 | Administrative Error | 19 | accepted | 12250.7 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld or ServerLoadingScreen for world 22 {-2180.3724507469387, -904.7151, -807.2952945310234}; server said ["ServerGenericError 34"] |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 6
- activations: 162
- amps_taken: 17
- attackers_cleared: 136
- bags_equipped: 0
- bags_full: 14
- cast_refused_0x11: 1
- cast_refused_0x33: 68
- cast_refused_0xD: 199
- cast_refused_0xF: 220
- casts: 8541
- client_packets_received: 414516
- combat_log_entries: 41755
- csi_answered: 36
- deaths: 13
- equipped_upgrades: 12
- fight_notes: 40
- fight_seconds: 5531
- fight_secs_died: 59
- fight_secs_futile: 461
- fight_secs_killed: 3691
- fight_secs_timeout: 1320
- fights_died: 7
- fights_futile: 23
- fights_killed: 255
- fights_timeout: 22
- fights_unfinished: 52
- gm_commands: 12
- group_quests_skipped: 12
- holocrypt_wakes: 8
- items_discarded: 53
- items_sold: 115
- junk_deleted: 53
- kills: 255
- loot_granted: 647
- loot_offered: 658
- metres_straight: 44326.21654860443
- metres_walked: 44205.12075076701
- move_corrections: 1
- objective_attempts: 134
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 337
- quest_abilities_granted: 4
- quest_abilities_removed: 4
- quest_ability_casts: 11
- quests_completed: 74
- repairs: 3
- retreats: 1
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 5, 'MoveCheck': 1, 'Terrain': 1, 'ZoneChange': 16, 'untagged': 2}
- side_content_checks: 0
- side_content_foreign_world: 0
- spell_cast_notes: 6
- spells_started: 43520
- taxi_flights: 1
- taxi_no_margin: 17
- taxi_no_no_node_near_target: 91
- taxi_no_no_vendor_in_reach: 156
- taxi_notes: 80
- taxi_s: 3
- teleports: 8
- time_combat_s: 5687
- time_dialog_s: 82
- time_housekeeping_s: 34
- time_loot_s: 231
- time_overhead_s: 164
- time_pump_s: 12101
- time_recover_s: 1011
- time_stuck_s: 3
- time_travel_s: 4632
- time_using_s: 494
- travel_calls: 265
- turn_in_room_made: 0
- units_credited: 172
- units_missed: 1
- vacuums: 266
- xp_gm: 99820
- xp_kill: 129117
- xp_kill_events: 351
- xp_other: 2031
- xp_quest: 110237
- xp_rest_bonus: 0
- zone_changes: 128
