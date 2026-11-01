# Day one: stalker (Dominion), strict mode, 2026-11-01

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `022d92f2` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 11349.6 s (budget 14400 s) |
| Quests | 74 completed of 75 attempted |
| Deaths | 13 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/warrior/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/spellslinger/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/esper/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/medic/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/stalker/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/engineer/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|dominion/warrior/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/spellslinger/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/esper/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/medic/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/stalker/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/engineer/human/strict/15-20/22:-2180.897,-904.715,-805.933:15' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=20 DAY_ONE_TIME_BUDGET=14400 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 63.4 |
| 16 | 2278.1 |
| 17 | 4420.2 |
| 18 | 6542.7 |
| 19 | 8897.5 |
| 20 | 11349.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6324 | Defenses Offline | 18 | completed | 319.8 | 389.6 | 69.8 |
| 6403 | Blackheart Slayer | 18 | completed | 390.5 | 852.0 | 461.5 |
| 6332 | Disable the Detonators | 18 | completed | 852.8 | 961.5 | 108.6 |
| 6440 | Dominion Reserves | 18 | completed | 963.8 | 1045.5 | 81.7 |
| 6346 | Detonator Duplicates | 18 | completed | 1046.3 | 1110.6 | 64.3 |
| 6355 | Close The Portals | 18 | completed | 1125.5 | 1376.9 | 251.4 |
| 6388 | Blackheart Prisoners | 18 | completed | 1377.8 | 1819.4 | 441.6 |
| 6397 | Ritual Intervention | 18 | completed | 1820.1 | 1953.0 | 132.8 |
| 6571 | Scrap for Enhancements | 18 | completed | 1976.7 | 2002.6 | 25.9 |
| 6565 | Scrap for Damage Booster | 18 | completed | 2003.4 | 2004.0 | 0.6 |
| 6569 | Scrap for Heal Booster | 18 | completed | 2004.7 | 2005.4 | 0.6 |
| 6570 | Scrap for Defense Booster | 18 | completed | 2006.1 | 2006.9 | 0.7 |
| 5651 | Redsnout the Ravenous | 15 | completed | 2050.9 | 2097.0 | 46.1 |
| 5652 | Strangling Strangleweed | 15 | completed | 2100.2 | 2141.2 | 41.0 |
| 5880 | Resuming Production | 16 | completed | 2186.0 | 2306.3 | 120.3 |
| 5931 | Robo Recycling | 16 | completed | 2316.8 | 3019.2 | 702.3 |
| 3896 | Robo Resurrection | 16 | completed | 3039.1 | 3073.9 | 34.8 |
| 3904 | Hostile Geomorphs | 16 | completed | 3074.6 | 3454.1 | 379.5 |
| 5843 | Positive Probability | 16 | completed | 3455.0 | 3563.9 | 108.9 |
| 3970 | Freebots Don't Work For Free | 16 | completed | 3578.5 | 3639.5 | 61.0 |
| 6011 | Pink Slips For Everyone | 16 | completed | 3640.3 | 3733.7 | 93.3 |
| 6012 | Freebot Negotiations | 16 | completed | 3734.4 | 3781.9 | 47.5 |
| 3905 | Getting Out the Code | 16 | completed | 3782.6 | 3893.7 | 111.0 |
| 3947 | Another Successful Procedure | 17 | completed | 3927.3 | 3947.4 | 20.1 |
| 3900 | Honey Troubles | 17 | completed | 3950.1 | 3953.1 | 3.0 |
| 6029 | Distress Call | 17 | completed | 3953.7 | 3986.6 | 32.8 |
| 5910 | Station A-22 Relief | 17 | completed | 3987.3 | 4005.7 | 18.4 |
| 5980 | Buzzbing Onslaught | 17 | completed | 4006.5 | 4027.9 | 21.3 |
| 5928 | Honeyhive Defenders | 17 | completed | 4030.2 | 4255.8 | 225.6 |
| 5973 | Top Tier Taste | 15 | completed | 4257.2 | 4420.2 | 163.0 |
| 6006 | Death to the Queen | 17 | completed | 4444.2 | 4523.6 | 79.4 |
| 5977 | Station B-34 Relief | 17 | completed | 4524.5 | 4545.7 | 21.2 |
| 6021 | Station B-34 SOS | 17 | completed | 4546.3 | 4546.9 | 0.6 |
| 5991 | Artillery for Breakfast | 17 | completed | 4562.4 | 4646.6 | 84.2 |
| 6032 | Order of Battle | 17 | completed | 4647.3 | 4827.3 | 180.0 |
| 6010 | Extreme Prejudice | 17 | completed | 4828.0 | 4910.7 | 82.8 |
| 6051 | Invasion Averted | 17 | completed | 4911.7 | 4912.9 | 1.2 |
| 7698 | Miner Yeti Report | 16 | completed | 4939.9 | 5000.1 | 60.3 |
| 5976 | A Dishonest Mistake | 16 | completed | 5021.9 | 5051.5 | 29.6 |
| 5955 | The Red Tape of Courage | 16 | completed | 5052.2 | 5082.2 | 30.0 |
| 3890 | Security Upgrades | 16 | completed | 5096.4 | 5147.1 | 50.7 |
| 3891 | The Great Cubig Heist | 16 | completed | 5147.8 | 5219.8 | 72.0 |
| 3901 | Not Fit For Consumption | 16 | completed | 5227.9 | 5265.0 | 37.2 |
| 5944 | Here a Minute Ago | 16 | completed | 5265.7 | 5295.2 | 29.6 |
| 3902 | The Prime Cubig | 16 | completed | 5295.9 | 5511.0 | 215.1 |
| 3932 | Cuboar Whitewash | 16 | completed | 5516.0 | 5980.4 | 464.4 |
| 6008 | Unscheduled Maintenance | 16 | completed | 5997.9 | 6185.1 | 187.2 |
| 5970 | Survey Says | 17 | completed | 6220.2 | 6287.3 | 67.2 |
| 5969 | Marked Territory | 17 | completed | 6288.3 | 6542.7 | 254.4 |
| 5971 | Leader of the Pack | 17 | completed | 6543.6 | 6683.5 | 139.8 |
| 6046 | Life Found a Way | 16 | completed | 6704.6 | 6759.6 | 55.0 |
| 6559 | Reporting In | 17 | completed | 6816.7 | 6817.4 | 0.7 |
| 6562 | Flying South for the War | 18 | completed | 6818.4 | 6930.7 | 112.3 |
| 6820 | Leave No Trace | 21 | completed | 6948.3 | 7207.5 | 259.3 |
| 6736 | Break of Dawn | 21 | completed | 7208.8 | 7232.6 | 23.8 |
| 6738 | Osun Oversight | 21 | completed | 7233.5 | 7351.6 | 118.1 |
| 6749 | Overrun and Overgrown | 21 | completed | 7352.5 | 7755.1 | 402.6 |
| 6750 | Flip the Switch | 21 | completed | 7755.8 | 7873.0 | 117.2 |
| 6404 | Dust to Dust | 18 | completed | 7879.5 | 8082.4 | 202.9 |
| 6520 | Bought the Farm | 19 | completed | 8083.3 | 8101.4 | 18.2 |
| 6188 | Breaker of Bonds | 19 | completed | 8102.2 | 8374.9 | 272.7 |
| 6207 | Bingberry Bootlegging | 19 | completed | 8375.6 | 8736.2 | 360.5 |
| 6245 | Loading Zone: No Landing | 19 | completed | 8737.0 | 8870.0 | 133.0 |
| 6265 | Stomping Out the Embers | 19 | completed | 8898.5 | 9126.5 | 228.0 |
| 6544 | Contraband Cleanup | 19 | completed | 9127.2 | 9720.4 | 593.1 |
| 6295 | Fallow Fields | 19 | completed | 9740.3 | 9941.3 | 201.0 |
| 6315 | Put Him Down | 19 | completed | 9970.8 | 10051.1 | 80.3 |
| 6521 | A Digging Interest | 19 | completed | 10052.0 | 10072.7 | 20.7 |
| 6421 | Medical Defense | 19 | completed | 10073.4 | 10084.1 | 10.7 |
| 6439 | Disrupting Power | 19 | completed | 10084.8 | 10265.1 | 180.3 |
| 6427 | Priceless Cargo | 19 | completed | 10265.9 | 10399.4 | 133.5 |
| 6540 | Abandoned Tech | 19 | completed | 10407.9 | 10477.3 | 69.4 |
| 6442 | More Scrap for the Pile | 19 | completed | 10478.0 | 11252.5 | 774.5 |
| 6466 | Administrative Error | 19 | accepted | 11255.1 |  |  |
| 6313 | Citizens Under Siege | 18 | completed |  | 319.1 |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| action_set_refused | 2 |  | an action set change was refused | no ServerActionSet after ClientRequestActionSetChanges |  |
| no_dialog | 1 | 6313  | no ServerDialogStart after talking to the giver | no ServerDialogStart from 28064 |  |
| accept_refused | 1 | 6313 Citizens Under Siege | the server didn't accept the quest | no ServerQuestStateChange Accepted from Aviator Ralyus (28064) |  |
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld or ServerLoadingScreen for world 22 {-2180.3724507469387, -904.7151, -807.2952945310235}; server said [] |  |

## Counters

- action_set_updates: 6
- activations: 169
- amps_taken: 17
- attackers_cleared: 129
- bags_equipped: 0
- bags_full: 23
- cast_refused_0x11: 1
- cast_refused_0x35: 600
- cast_refused_0xB6: 256
- cast_refused_0xD: 109
- cast_refused_0xF: 2
- casts: 5187
- client_packets_received: 994512
- combat_log_entries: 92377
- creatures_avoided: 1
- csi_answered: 36
- deaths: 13
- equipped_upgrades: 12
- fight_notes: 11
- fight_seconds: 3852
- fight_secs_died: 44
- fight_secs_killed: 3628
- fight_secs_timeout: 180
- fights_died: 8
- fights_killed: 295
- fights_timeout: 3
- fights_unfinished: 11
- gm_commands: 12
- group_quests_skipped: 12
- holocrypt_wakes: 8
- items_discarded: 79
- items_sold: 109
- junk_deleted: 76
- kills: 295
- loot_granted: 620
- loot_offered: 622
- metres_straight: 45777.90900052384
- metres_walked: 45605.337023398526
- move_corrections: 1
- objective_attempts: 130
- position_resyncs: 5
- quest_abilities_granted: 4
- quest_abilities_removed: 4
- quest_ability_casts: 10
- quests_completed: 74
- repair_not_reached: 1
- repairs: 4
- retreats: 3
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Challenge': 6, 'MoveCheck': 3, 'Terrain': 1, 'ZoneChange': 17, 'untagged': 2}
- spell_cast_notes: 6
- spells_started: 110518
- taxi_flights: 1
- taxi_no_margin: 17
- taxi_no_no_node_near_target: 91
- taxi_no_no_vendor_in_reach: 170
- taxi_notes: 80
- taxi_s: 4
- teleports: 11
- time_combat_s: 4046
- time_dialog_s: 141
- time_housekeeping_s: 94
- time_loot_s: 265
- time_overhead_s: 478
- time_pump_s: 10277
- time_recover_s: 819
- time_stuck_s: 3
- time_travel_s: 4962
- time_using_s: 543
- travel_calls: 279
- turn_in_room_made: 0
- units_credited: 173
- units_missed: 6
- vacuums: 290
- xp_gm: 99820
- xp_kill: 126404
- xp_kill_events: 324
- xp_other: 3925
- xp_quest: 110237
- xp_rest_bonus: 0
- zone_changes: 132
