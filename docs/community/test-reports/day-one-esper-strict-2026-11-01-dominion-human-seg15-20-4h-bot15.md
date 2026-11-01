# Day one: esper (Dominion), strict mode, 2026-11-01

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `022d92f2` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 13635.9 s (budget 14400 s) |
| Quests | 74 completed of 76 attempted |
| Deaths | 3 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/warrior/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/spellslinger/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/esper/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/medic/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/stalker/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/engineer/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|dominion/warrior/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/spellslinger/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/esper/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/medic/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/stalker/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/engineer/human/strict/15-20/22:-2180.897,-904.715,-805.933:15' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=20 DAY_ONE_TIME_BUDGET=14400 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 45.9 |
| 16 | 2532.8 |
| 17 | 4768.2 |
| 18 | 8004.9 |
| 19 | 10978.0 |
| 20 | 13635.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6324 | Defenses Offline | 18 | completed | 331.5 | 395.1 | 63.7 |
| 6403 | Blackheart Slayer | 18 | completed | 395.8 | 673.8 | 278.1 |
| 6332 | Disable the Detonators | 18 | completed | 692.4 | 756.0 | 63.5 |
| 6440 | Dominion Reserves | 18 | completed | 758.0 | 850.1 | 92.0 |
| 6346 | Detonator Duplicates | 18 | achieved | 851.6 |  |  |
| 6571 | Scrap for Enhancements | 18 | completed | 986.0 | 1027.7 | 41.6 |
| 6565 | Scrap for Damage Booster | 18 | completed | 1028.5 | 1029.2 | 0.8 |
| 6569 | Scrap for Heal Booster | 18 | completed | 1030.2 | 1030.9 | 0.8 |
| 6570 | Scrap for Defense Booster | 18 | completed | 1031.8 | 1032.5 | 0.7 |
| 5651 | Redsnout the Ravenous | 15 | completed | 1077.6 | 1133.9 | 56.2 |
| 5652 | Strangling Strangleweed | 15 | completed | 1137.1 | 1178.9 | 41.7 |
| 5880 | Resuming Production | 16 | completed | 1224.2 | 1355.4 | 131.2 |
| 5931 | Robo Recycling | 16 | completed | 1366.6 | 1807.2 | 440.6 |
| 3896 | Robo Resurrection | 16 | completed | 1807.8 | 1841.5 | 33.7 |
| 3904 | Hostile Geomorphs | 16 | completed | 1842.2 | 2394.9 | 552.7 |
| 5843 | Positive Probability | 16 | completed | 2395.6 | 2519.4 | 123.8 |
| 3970 | Freebots Don't Work For Free | 16 | completed | 2533.7 | 2594.6 | 60.8 |
| 6011 | Pink Slips For Everyone | 16 | completed | 2595.7 | 2689.9 | 94.2 |
| 6012 | Freebot Negotiations | 16 | completed | 2690.9 | 2744.6 | 53.7 |
| 3905 | Getting Out the Code | 16 | completed | 2745.3 | 2984.3 | 239.0 |
| 3947 | Another Successful Procedure | 17 | completed | 3018.5 | 3038.6 | 20.1 |
| 3900 | Honey Troubles | 17 | completed | 3040.7 | 3043.9 | 3.2 |
| 6029 | Distress Call | 17 | completed | 3044.6 | 3077.3 | 32.7 |
| 5910 | Station A-22 Relief | 17 | completed | 3078.0 | 3096.3 | 18.2 |
| 5980 | Buzzbing Onslaught | 17 | completed | 3097.0 | 3118.3 | 21.3 |
| 5928 | Honeyhive Defenders | 17 | completed | 3120.6 | 3668.0 | 547.4 |
| 5973 | Top Tier Taste | 15 | completed | 3669.1 | 3824.6 | 155.5 |
| 6006 | Death to the Queen | 17 | completed | 3848.3 | 3941.7 | 93.4 |
| 5977 | Station B-34 Relief | 17 | completed | 3942.7 | 3964.1 | 21.4 |
| 6021 | Station B-34 SOS | 17 | completed | 3964.9 | 3965.5 | 0.6 |
| 5991 | Artillery for Breakfast | 17 | completed | 3981.2 | 4088.7 | 107.5 |
| 6032 | Order of Battle | 17 | completed | 4089.4 | 4386.7 | 297.3 |
| 6010 | Extreme Prejudice | 17 | completed | 4387.6 | 4487.9 | 100.3 |
| 6051 | Invasion Averted | 17 | completed | 4488.7 | 4490.2 | 1.4 |
| 7698 | Miner Yeti Report | 16 | completed | 4517.2 | 4600.1 | 82.9 |
| 5976 | A Dishonest Mistake | 16 | completed | 4622.0 | 4651.5 | 29.5 |
| 5955 | The Red Tape of Courage | 16 | completed | 4652.3 | 4682.2 | 29.9 |
| 3890 | Security Upgrades | 16 | completed | 4696.2 | 4772.4 | 76.2 |
| 3891 | The Great Cubig Heist | 16 | completed | 4773.4 | 4844.6 | 71.3 |
| 3901 | Not Fit For Consumption | 16 | completed | 4852.7 | 4884.1 | 31.4 |
| 5944 | Here a Minute Ago | 16 | completed | 4884.8 | 4914.3 | 29.4 |
| 3902 | The Prime Cubig | 16 | completed | 4915.1 | 5175.9 | 260.8 |
| 3932 | Cuboar Whitewash | 16 | completed | 5180.9 | 5648.0 | 467.1 |
| 6008 | Unscheduled Maintenance | 16 | completed | 5665.9 | 5918.1 | 252.1 |
| 5970 | Survey Says | 17 | completed | 5953.0 | 6018.9 | 65.9 |
| 5969 | Marked Territory | 17 | completed | 6019.5 | 6440.6 | 421.1 |
| 5971 | Leader of the Pack | 17 | completed | 6441.4 | 6562.2 | 120.9 |
| 6046 | Life Found a Way | 16 | completed | 6582.7 | 6637.9 | 55.1 |
| 5613 | Radio Silence | 15 | completed | 6684.9 | 6740.6 | 55.7 |
| 5614 | Self-Reliance | 15 | completed | 6745.0 | 7020.8 | 275.8 |
| 5615 | Search Party | 15 | completed | 7024.8 | 7139.6 | 114.8 |
| 6442 | More Scrap for the Pile | 19 | completed | 7183.8 | 8022.9 | 839.0 |
| 6421 | Medical Defense | 19 | completed | 8025.4 | 8035.8 | 10.4 |
| 6439 | Disrupting Power | 19 | completed | 8036.7 | 8151.5 | 114.8 |
| 6427 | Priceless Cargo | 19 | completed | 8152.2 | 8268.5 | 116.3 |
| 6540 | Abandoned Tech | 19 | completed | 8277.9 | 8397.9 | 120.0 |
| 6466 | Administrative Error | 19 | completed | 8400.3 | 8602.5 | 202.2 |
| 6522 | Clouds on the Horizon | 19 | completed | 8603.4 | 8628.2 | 24.8 |
| 6327 | Crystalline Immunity  | 19 | completed | 8629.0 | 9327.7 | 698.7 |
| 6330 | We'll Need Something Sticky... | 19 | completed | 9328.4 | 10545.2 | 1216.9 |
| 6329 | Terminite Termination | 19 | completed | 10546.1 | 11136.1 | 590.0 |
| 6331 | The Ground Beneath Your Feet | 19 | completed | 11136.9 | 11190.0 | 53.0 |
| 6614 | On To Glory! | 20 | completed | 11190.8 | 11223.0 | 32.2 |
| 6716 | Give me the SitRep | 20 | completed | 11223.7 | 11302.1 | 78.4 |
| 6726 | Osun Hurdles | 20 | completed | 11307.7 | 11398.5 | 90.8 |
| 6720 | Running Dry | 20 | completed | 11402.7 | 11495.7 | 93.0 |
| 6730 | Reply In Kind | 20 | completed | 11496.4 | 11879.3 | 383.0 |
| 6718 | Refit and Refuel | 20 | completed | 11887.3 | 11935.5 | 48.2 |
| 10127 | Expedition: Infestation | 20 | completed | 11944.2 | 11950.8 | 6.6 |
| 9139 | Megadroid Positronic Chip | 22 | accepted | 11952.4 |  |  |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 11953.9 | 12535.4 | 581.5 |
| 6820 | Leave No Trace | 21 | completed | 12559.7 | 12873.4 | 313.7 |
| 6736 | Break of Dawn | 21 | completed | 12874.1 | 12897.4 | 23.3 |
| 6738 | Osun Oversight | 21 | completed | 12898.1 | 13014.7 | 116.6 |
| 6749 | Overrun and Overgrown | 21 | completed | 13015.4 | 13635.4 | 619.9 |
| 6313 | Citizens Under Siege | 18 | completed |  | 329.7 |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| action_set_refused | 3 |  | an action set change was refused | no ServerActionSet after ClientRequestActionSetChanges |  |
| no_dialog | 1 | 6313  | no ServerDialogStart after talking to the giver | no ServerDialogStart from 28064 |  |
| accept_refused | 1 | 6313 Citizens Under Siege | the server didn't accept the quest | no ServerQuestStateChange Accepted from Aviator Ralyus (28064) |  |
| turn_in_refused | 1 | 6346 Detonator Duplicates | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| no_spawn | 3 | 9139  | a creature the quest needs has no spawn in the world data | no spawn of [53813] ("Megadroid Positronic Chip Display") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 9139 Megadroid Positronic Chip | the objective didn't advance in three tries | activate [53813]; objective text: "Take the Megadroid Positronic Chip to the New Imperial Museum of Illium"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_in_combat: 1
- action_set_updates: 5
- activations: 164
- amps_taken: 16
- attackers_cleared: 73
- bags_equipped: 0
- bags_full: 20
- cast_refused_0x11: 1
- cast_refused_0x33: 435
- cast_refused_0xA6: 28
- cast_refused_0xB6: 660
- cast_refused_0xD: 26
- cast_refused_0xF: 5
- casts: 6334
- client_packets_received: 1059199
- combat_log_entries: 102157
- csi_answered: 44
- deaths: 3
- equipped_upgrades: 10
- fight_notes: 40
- fight_seconds: 6628
- fight_secs_futile: 208
- fight_secs_goal: 0
- fight_secs_killed: 4680
- fight_secs_timeout: 1740
- fights_futile: 11
- fights_goal: 1
- fights_killed: 242
- fights_timeout: 29
- fights_unfinished: 41
- gm_commands: 12
- group_quests_skipped: 12
- heals_cast: 301
- holocrypt_wakes: 2
- items_discarded: 91
- items_sold: 69
- junk_deleted: 83
- kills: 242
- loot_granted: 532
- loot_offered: 540
- metres_straight: 42407.69788664056
- metres_walked: 42341.90101436089
- objective_attempts: 153
- position_resyncs: 2
- quest_abilities_granted: 5
- quest_abilities_removed: 5
- quest_ability_casts: 12
- quests_completed: 74
- repairs: 1
- rest_heals: 100
- scenario_kit_equipped: 10
- scenario_kit_refused: 1
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 4, 'Quest': 1, 'Terrain': 1, 'ZoneChange': 10, 'untagged': 4}
- shields_cast: 112
- spell_cast_notes: 6
- spells_started: 121880
- taxi_flights: 2
- taxi_gate_other_world: 2
- taxi_no_margin: 18
- taxi_no_no_node_near_target: 95
- taxi_no_no_unlocked_nodes: 4
- taxi_no_no_vendor_in_reach: 131
- taxi_notes: 80
- taxi_s: 547
- teleports: 8
- time_combat_s: 6776
- time_dialog_s: 107
- time_housekeeping_s: 68
- time_loot_s: 225
- time_overhead_s: 357
- time_pump_s: 12481
- time_recover_s: 401
- time_stuck_s: 6
- time_travel_s: 5224
- time_using_s: 479
- travel_calls: 252
- turn_in_room_made: 0
- units_credited: 180
- units_missed: 2
- vacuums: 245
- xp_gm: 99820
- xp_kill: 125245
- xp_kill_events: 260
- xp_other: 2031
- xp_quest: 112620
- xp_rest_bonus: 0
- zone_changes: 104
