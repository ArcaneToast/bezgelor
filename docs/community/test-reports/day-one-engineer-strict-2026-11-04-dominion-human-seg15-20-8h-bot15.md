# Day one: engineer (Dominion), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7e041ebf` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 11719.9 s (budget 28800 s) |
| Quests | 72 completed of 73 attempted |
| Deaths | 11 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.0 |
| 16 | 1932.6 |
| 17 | 4222.4 |
| 18 | 6354.6 |
| 19 | 9116.7 |
| 20 | 11719.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6313 | Citizens Under Siege | 18 | completed | 15.4 | 46.0 | 30.7 |
| 6324 | Defenses Offline | 18 | completed | 46.7 | 101.7 | 55.1 |
| 6403 | Blackheart Slayer | 18 | completed | 102.4 | 291.2 | 188.8 |
| 6332 | Disable the Detonators | 18 | completed | 306.2 | 418.2 | 112.0 |
| 6440 | Dominion Reserves | 18 | completed | 419.3 | 509.2 | 89.9 |
| 6346 | Detonator Duplicates | 18 | completed | 509.9 | 572.4 | 62.5 |
| 6355 | Close The Portals | 18 | completed | 593.0 | 851.3 | 258.3 |
| 6388 | Blackheart Prisoners | 18 | completed | 870.9 | 1510.5 | 639.6 |
| 6397 | Ritual Intervention | 18 | completed | 1511.1 | 1544.5 | 33.4 |
| 6571 | Scrap for Enhancements | 18 | completed | 1568.2 | 1614.9 | 46.6 |
| 6565 | Scrap for Damage Booster | 18 | completed | 1615.5 | 1616.1 | 0.6 |
| 6569 | Scrap for Heal Booster | 18 | completed | 1616.7 | 1617.3 | 0.6 |
| 6570 | Scrap for Defense Booster | 18 | completed | 1617.9 | 1618.5 | 0.6 |
| 5651 | Redsnout the Ravenous | 15 | completed | 1661.8 | 1711.3 | 49.4 |
| 5652 | Strangling Strangleweed | 15 | completed | 1714.4 | 1755.0 | 40.6 |
| 5880 | Resuming Production | 16 | completed | 1799.7 | 1960.5 | 160.8 |
| 5931 | Robo Recycling | 16 | completed | 1970.9 | 2690.7 | 719.8 |
| 3896 | Robo Resurrection | 16 | completed | 2710.8 | 2772.3 | 61.5 |
| 3904 | Hostile Geomorphs | 16 | completed | 2773.1 | 3186.8 | 413.7 |
| 5843 | Positive Probability | 16 | completed | 3198.5 | 3314.1 | 115.7 |
| 3970 | Freebots Don't Work For Free | 16 | completed | 3328.3 | 3387.8 | 59.5 |
| 6011 | Pink Slips For Everyone | 16 | completed | 3388.4 | 3478.1 | 89.7 |
| 6012 | Freebot Negotiations | 16 | completed | 3478.7 | 3525.1 | 46.4 |
| 3905 | Getting Out the Code | 16 | completed | 3525.8 | 3773.4 | 247.6 |
| 3947 | Another Successful Procedure | 17 | completed | 3825.6 | 3864.2 | 38.6 |
| 3900 | Honey Troubles | 17 | completed | 3866.2 | 3869.2 | 3.0 |
| 6029 | Distress Call | 17 | completed | 3869.8 | 3902.2 | 32.4 |
| 5910 | Station A-22 Relief | 17 | completed | 3902.8 | 3920.6 | 17.7 |
| 5980 | Buzzbing Onslaught | 17 | completed | 3921.2 | 3942.3 | 21.1 |
| 5928 | Honeyhive Defenders | 17 | completed | 3944.6 | 4236.2 | 291.5 |
| 6006 | Death to the Queen | 17 | completed | 4240.8 | 4314.6 | 73.8 |
| 5977 | Station B-34 Relief | 17 | completed | 4315.4 | 4336.4 | 21.0 |
| 6021 | Station B-34 SOS | 17 | completed | 4337.1 | 4337.7 | 0.6 |
| 5991 | Artillery for Breakfast | 17 | completed | 4353.1 | 4451.6 | 98.5 |
| 6032 | Order of Battle | 17 | completed | 4452.3 | 4631.3 | 179.0 |
| 6010 | Extreme Prejudice | 17 | completed | 4632.0 | 4719.4 | 87.4 |
| 6051 | Invasion Averted | 17 | completed | 4720.2 | 4721.3 | 1.2 |
| 7698 | Miner Yeti Report | 16 | completed | 4748.2 | 4803.5 | 55.3 |
| 5976 | A Dishonest Mistake | 16 | completed | 4825.3 | 4854.7 | 29.4 |
| 5955 | The Red Tape of Courage | 16 | completed | 4855.3 | 4885.1 | 29.8 |
| 3890 | Security Upgrades | 16 | completed | 4899.1 | 4965.3 | 66.2 |
| 3891 | The Great Cubig Heist | 16 | completed | 4966.0 | 5036.9 | 70.9 |
| 3901 | Not Fit For Consumption | 16 | completed | 5044.9 | 5070.3 | 25.4 |
| 5944 | Here a Minute Ago | 16 | completed | 5071.0 | 5100.4 | 29.4 |
| 3902 | The Prime Cubig | 16 | completed | 5101.0 | 5290.9 | 189.9 |
| 3932 | Cuboar Whitewash | 16 | completed | 5295.8 | 5646.6 | 350.8 |
| 6008 | Unscheduled Maintenance | 16 | completed | 5663.9 | 5893.7 | 229.8 |
| 5970 | Survey Says | 17 | completed | 5928.5 | 5993.7 | 65.2 |
| 5969 | Marked Territory | 17 | completed | 5994.3 | 6392.9 | 398.6 |
| 5971 | Leader of the Pack | 17 | completed | 6393.6 | 6503.1 | 109.5 |
| 6046 | Life Found a Way | 16 | completed | 6523.5 | 6578.1 | 54.6 |
| 6559 | Reporting In | 17 | completed | 6633.9 | 6634.5 | 0.6 |
| 6562 | Flying South for the War | 18 | completed | 6635.1 | 6733.8 | 98.7 |
| 6820 | Leave No Trace | 21 | completed | 6750.6 | 7116.0 | 365.5 |
| 6736 | Break of Dawn | 21 | completed | 7116.7 | 7140.0 | 23.3 |
| 6738 | Osun Oversight | 21 | completed | 7140.6 | 7256.9 | 116.3 |
| 6749 | Overrun and Overgrown | 21 | completed | 7257.6 | 7852.5 | 594.9 |
| 6750 | Flip the Switch | 21 | accepted | 7853.2 |  |  |
| 6404 | Dust to Dust | 18 | completed | 8151.1 | 8363.9 | 212.9 |
| 6520 | Bought the Farm | 19 | completed | 8364.6 | 8382.6 | 18.1 |
| 6188 | Breaker of Bonds | 19 | completed | 8383.3 | 8740.6 | 357.3 |
| 6207 | Bingberry Bootlegging | 19 | completed | 8741.3 | 9116.7 | 375.4 |
| 6245 | Loading Zone: No Landing | 19 | completed | 9117.5 | 9216.5 | 99.0 |
| 6265 | Stomping Out the Embers | 19 | completed | 9244.6 | 9484.9 | 240.3 |
| 6544 | Contraband Cleanup | 19 | completed | 9485.6 | 9970.6 | 485.0 |
| 6295 | Fallow Fields | 19 | completed | 9971.3 | 10131.0 | 159.8 |
| 6315 | Put Him Down | 19 | completed | 10159.9 | 10255.8 | 95.9 |
| 6521 | A Digging Interest | 19 | completed | 10284.5 | 10305.1 | 20.6 |
| 6421 | Medical Defense | 19 | completed | 10305.8 | 10316.5 | 10.7 |
| 6439 | Disrupting Power | 19 | completed | 10317.1 | 10506.4 | 189.3 |
| 6427 | Priceless Cargo | 19 | completed | 10507.1 | 10669.6 | 162.5 |
| 6540 | Abandoned Tech | 19 | completed | 10678.0 | 10771.4 | 93.3 |
| 6442 | More Scrap for the Pile | 19 | completed | 10772.0 | 11719.5 | 947.5 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld or ServerLoadingScreen for world 22 {-2180.372450746939, -904.7151, -807.2952945310234}; server said ["ServerGenericError 34"] |  |
| objective_stuck | 1 | 6750 Flip the Switch | the objective didn't advance in three tries | kill [31894]; objective text: "Kill $(creature=31894)"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_updates: 6
- activations: 165
- amps_taken: 17
- attackers_cleared: 155
- bags_equipped: 0
- bags_full: 21
- cast_refused_0x11: 1
- cast_refused_0x33: 36
- cast_refused_0xA6: 3
- cast_refused_0xD: 404
- cast_refused_0xF: 3
- casts: 4737
- client_packets_received: 471664
- combat_log_entries: 39683
- creatures_avoided: 2
- csi_answered: 36
- deaths: 11
- equipped_upgrades: 15
- fight_notes: 19
- fight_seconds: 4846
- fight_secs_died: 154
- fight_secs_killed: 4032
- fight_secs_timeout: 660
- fights_died: 8
- fights_killed: 307
- fights_timeout: 11
- fights_unfinished: 19
- gm_commands: 12
- group_quests_skipped: 12
- holocrypt_wakes: 8
- items_discarded: 91
- items_sold: 105
- junk_deleted: 87
- kills: 307
- loot_granted: 686
- loot_offered: 692
- metres_straight: 44770.50435479107
- metres_walked: 44568.539138129534
- move_corrections: 1
- objective_attempts: 134
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 5
- quest_abilities_granted: 4
- quest_abilities_removed: 4
- quest_ability_casts: 11
- quests_completed: 72
- repair_not_reached: 1
- repairs: 4
- retreats: 5
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Challenge': 29, 'MoveCheck': 2, 'Quest': 1, 'Terrain': 1, 'ZoneChange': 17, 'untagged': 2}
- side_content_checks: 0
- side_content_foreign_world: 0
- spell_cast_notes: 6
- spells_started: 42873
- taxi_flights: 1
- taxi_no_margin: 17
- taxi_no_no_node_near_target: 93
- taxi_no_no_vendor_in_reach: 165
- taxi_notes: 80
- taxi_s: 3
- teleports: 14
- time_combat_s: 5010
- time_dialog_s: 81
- time_housekeeping_s: 38
- time_loot_s: 268
- time_overhead_s: 186
- time_pump_s: 11447
- time_recover_s: 914
- time_stuck_s: 194
- time_travel_s: 4707
- time_using_s: 515
- travel_calls: 276
- turn_in_room_made: 0
- units_credited: 172
- units_missed: 1
- vacuums: 311
- xp_gm: 99820
- xp_kill: 132780
- xp_kill_events: 362
- xp_other: 2617
- xp_quest: 106437
- xp_rest_bonus: 0
- zone_changes: 131
