# Day one: engineer (Dominion), strict mode, 2026-11-01

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `022d92f2` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 12466.5 s (budget 14400 s) |
| Quests | 75 completed of 75 attempted |
| Deaths | 11 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/warrior/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/spellslinger/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/esper/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/medic/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/stalker/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/engineer/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|dominion/warrior/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/spellslinger/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/esper/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/medic/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/stalker/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/engineer/human/strict/15-20/22:-2180.897,-904.715,-805.933:15' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=20 DAY_ONE_TIME_BUDGET=14400 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 59.0 |
| 16 | 2387.6 |
| 17 | 4642.1 |
| 18 | 6791.7 |
| 19 | 10126.8 |
| 20 | 12466.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6324 | Defenses Offline | 18 | completed | 304.8 | 376.6 | 71.8 |
| 6403 | Blackheart Slayer | 18 | completed | 377.4 | 852.4 | 475.0 |
| 6332 | Disable the Detonators | 18 | completed | 868.1 | 925.8 | 57.8 |
| 6440 | Dominion Reserves | 18 | completed | 927.5 | 1019.6 | 92.1 |
| 6346 | Detonator Duplicates | 18 | completed | 1020.7 | 1108.6 | 87.9 |
| 6355 | Close The Portals | 18 | completed | 1109.4 | 1301.9 | 192.5 |
| 6388 | Blackheart Prisoners | 18 | completed | 1302.6 | 1729.9 | 427.3 |
| 6397 | Ritual Intervention | 18 | completed | 1730.6 | 1763.8 | 33.2 |
| 6571 | Scrap for Enhancements | 18 | completed | 1787.8 | 1822.3 | 34.5 |
| 6565 | Scrap for Damage Booster | 18 | completed | 1822.9 | 1823.5 | 0.6 |
| 6569 | Scrap for Heal Booster | 18 | completed | 1824.2 | 1824.8 | 0.6 |
| 6570 | Scrap for Defense Booster | 18 | completed | 1825.4 | 1826.0 | 0.6 |
| 5651 | Redsnout the Ravenous | 15 | completed | 1869.6 | 1920.3 | 50.6 |
| 5652 | Strangling Strangleweed | 15 | completed | 1923.4 | 1964.4 | 40.9 |
| 5880 | Resuming Production | 16 | completed | 2009.3 | 2171.3 | 162.0 |
| 5931 | Robo Recycling | 16 | completed | 2181.8 | 2813.7 | 631.8 |
| 3896 | Robo Resurrection | 16 | completed | 2815.5 | 2859.5 | 44.0 |
| 3904 | Hostile Geomorphs | 16 | completed | 2860.5 | 3257.8 | 397.3 |
| 5843 | Positive Probability | 16 | completed | 3258.5 | 3378.4 | 120.0 |
| 3970 | Freebots Don't Work For Free | 16 | completed | 3379.3 | 3440.8 | 61.5 |
| 6011 | Pink Slips For Everyone | 16 | completed | 3441.6 | 3533.6 | 92.0 |
| 6012 | Freebot Negotiations | 16 | completed | 3534.3 | 3581.4 | 47.1 |
| 3905 | Getting Out the Code | 16 | completed | 3582.3 | 3799.3 | 217.1 |
| 3947 | Another Successful Procedure | 17 | completed | 3852.7 | 3880.9 | 28.2 |
| 3900 | Honey Troubles | 17 | completed | 3883.1 | 3886.1 | 3.0 |
| 6029 | Distress Call | 17 | completed | 3886.9 | 3919.7 | 32.8 |
| 5910 | Station A-22 Relief | 17 | completed | 3920.4 | 3939.0 | 18.5 |
| 5980 | Buzzbing Onslaught | 17 | completed | 3939.7 | 3961.2 | 21.6 |
| 5928 | Honeyhive Defenders | 17 | completed | 3963.7 | 4289.6 | 326.0 |
| 5973 | Top Tier Taste | 15 | completed | 4291.1 | 4475.6 | 184.5 |
| 6006 | Death to the Queen | 17 | completed | 4498.9 | 4641.8 | 142.8 |
| 5977 | Station B-34 Relief | 17 | completed | 4643.0 | 4664.1 | 21.2 |
| 6021 | Station B-34 SOS | 17 | completed | 4665.1 | 4665.7 | 0.6 |
| 5991 | Artillery for Breakfast | 17 | completed | 4681.4 | 4780.7 | 99.3 |
| 6032 | Order of Battle | 17 | completed | 4781.4 | 4957.0 | 175.7 |
| 6010 | Extreme Prejudice | 17 | completed | 4957.7 | 5045.2 | 87.5 |
| 6051 | Invasion Averted | 17 | completed | 5046.1 | 5047.3 | 1.2 |
| 7698 | Miner Yeti Report | 16 | completed | 5074.2 | 5132.8 | 58.6 |
| 5976 | A Dishonest Mistake | 16 | completed | 5154.8 | 5184.4 | 29.6 |
| 5955 | The Red Tape of Courage | 16 | completed | 5185.2 | 5215.3 | 30.1 |
| 3890 | Security Upgrades | 16 | completed | 5229.6 | 5295.4 | 65.8 |
| 3891 | The Great Cubig Heist | 16 | completed | 5296.0 | 5367.1 | 71.1 |
| 3901 | Not Fit For Consumption | 16 | completed | 5375.3 | 5402.7 | 27.4 |
| 5944 | Here a Minute Ago | 16 | completed | 5403.5 | 5433.2 | 29.7 |
| 3902 | The Prime Cubig | 16 | completed | 5434.0 | 5600.7 | 166.8 |
| 3932 | Cuboar Whitewash | 16 | completed | 5605.7 | 5949.3 | 343.5 |
| 6008 | Unscheduled Maintenance | 16 | completed | 5966.7 | 6283.2 | 316.5 |
| 5970 | Survey Says | 17 | completed | 6318.1 | 6383.9 | 65.7 |
| 5969 | Marked Territory | 17 | completed | 6384.6 | 6791.6 | 407.0 |
| 5971 | Leader of the Pack | 17 | completed | 6792.7 | 6985.2 | 192.4 |
| 6046 | Life Found a Way | 16 | completed | 7005.9 | 7061.4 | 55.5 |
| 6559 | Reporting In | 17 | completed | 7118.5 | 7119.1 | 0.6 |
| 6562 | Flying South for the War | 18 | completed | 7120.0 | 7219.3 | 99.3 |
| 6820 | Leave No Trace | 21 | completed | 7236.3 | 7590.4 | 354.1 |
| 6736 | Break of Dawn | 21 | completed | 7594.1 | 7617.8 | 23.7 |
| 6738 | Osun Oversight | 21 | completed | 7618.6 | 7736.4 | 117.7 |
| 6749 | Overrun and Overgrown | 21 | completed | 7737.1 | 8489.7 | 752.6 |
| 6750 | Flip the Switch | 21 | completed | 8490.5 | 8894.0 | 403.5 |
| 6404 | Dust to Dust | 18 | completed | 8922.8 | 9194.3 | 271.5 |
| 6520 | Bought the Farm | 19 | completed | 9195.1 | 9213.3 | 18.2 |
| 6188 | Breaker of Bonds | 19 | completed | 9214.1 | 9587.2 | 373.0 |
| 6207 | Bingberry Bootlegging | 19 | completed | 9587.9 | 9927.9 | 340.0 |
| 6245 | Loading Zone: No Landing | 19 | completed | 9956.2 | 10099.4 | 143.2 |
| 6265 | Stomping Out the Embers | 19 | completed | 10127.7 | 10322.5 | 194.8 |
| 6544 | Contraband Cleanup | 19 | completed | 10323.2 | 10712.5 | 389.3 |
| 6295 | Fallow Fields | 19 | completed | 10714.0 | 10939.0 | 225.0 |
| 6315 | Put Him Down | 19 | completed | 10967.9 | 11051.6 | 83.7 |
| 6521 | A Digging Interest | 19 | completed | 11080.2 | 11100.8 | 20.6 |
| 6421 | Medical Defense | 19 | completed | 11101.5 | 11112.1 | 10.6 |
| 6439 | Disrupting Power | 19 | completed | 11112.8 | 11292.8 | 180.0 |
| 6427 | Priceless Cargo | 19 | completed | 11293.7 | 11458.7 | 165.0 |
| 6540 | Abandoned Tech | 19 | completed | 11467.2 | 11561.3 | 94.1 |
| 6442 | More Scrap for the Pile | 19 | completed | 11562.0 | 12320.1 | 758.2 |
| 6466 | Administrative Error | 19 | completed | 12322.8 | 12463.5 | 140.7 |
| 6313 | Citizens Under Siege | 18 | completed |  | 304.0 |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| action_set_refused | 3 |  | an action set change was refused | no ServerActionSet after ClientRequestActionSetChanges |  |
| no_dialog | 1 | 6313  | no ServerDialogStart after talking to the giver | no ServerDialogStart from 28064 |  |
| accept_refused | 1 | 6313 Citizens Under Siege | the server didn't accept the quest | no ServerQuestStateChange Accepted from Aviator Ralyus (28064) |  |
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld or ServerLoadingScreen for world 22 {-2180.3724507469387, -904.7151, -807.2952945310234}; server said [] |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 5
- action_set_updates: 6
- activations: 167
- amps_taken: 17
- attackers_cleared: 138
- bags_equipped: 0
- bags_full: 33
- cast_refused_0x11: 1
- cast_refused_0x33: 42
- cast_refused_0xD: 383
- cast_refused_0xF: 3
- casts: 4710
- client_packets_received: 1095383
- combat_log_entries: 98053
- creatures_avoided: 1
- csi_answered: 37
- deaths: 11
- equipped_upgrades: 14
- fight_notes: 16
- fight_seconds: 4936
- fight_secs_died: 116
- fight_secs_killed: 4280
- fight_secs_timeout: 540
- fights_died: 7
- fights_killed: 301
- fights_timeout: 9
- fights_unfinished: 16
- gm_commands: 12
- group_quests_skipped: 12
- holocrypt_wakes: 8
- items_discarded: 102
- items_sold: 92
- junk_deleted: 92
- kills: 301
- loot_granted: 604
- loot_offered: 607
- metres_straight: 49137.067146595204
- metres_walked: 48237.29850583819
- move_corrections: 1
- objective_attempts: 137
- position_resyncs: 10
- quest_abilities_granted: 4
- quest_abilities_removed: 4
- quest_ability_casts: 11
- quests_completed: 75
- repair_not_reached: 2
- repairs: 4
- retreats: 4
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 6, 'Challenge': 26, 'MoveCheck': 4, 'Quest': 1, 'Terrain': 1, 'ZoneChange': 21, 'untagged': 1}
- spell_cast_notes: 6
- spells_started: 117276
- taxi_flights: 2
- taxi_no_margin: 15
- taxi_no_no_node_near_target: 100
- taxi_no_no_vendor_in_reach: 183
- taxi_notes: 80
- taxi_s: 70
- teleports: 9
- time_combat_s: 5117
- time_dialog_s: 129
- time_housekeeping_s: 111
- time_loot_s: 279
- time_overhead_s: 484
- time_pump_s: 11315
- time_recover_s: 540
- time_stuck_s: 90
- time_travel_s: 5280
- time_using_s: 526
- travel_calls: 300
- turn_in_room_made: 0
- units_credited: 174
- units_missed: 3
- vacuums: 298
- xp_gm: 99820
- xp_kill: 126645
- xp_kill_events: 322
- xp_other: 1447
- xp_quest: 114162
- xp_rest_bonus: 0
- zone_changes: 145
