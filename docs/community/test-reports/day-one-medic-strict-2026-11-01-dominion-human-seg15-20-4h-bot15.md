# Day one: medic (Dominion), strict mode, 2026-11-01

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `022d92f2` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 11302.4 s (budget 14400 s) |
| Quests | 74 completed of 76 attempted |
| Deaths | 2 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/warrior/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/spellslinger/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/esper/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/medic/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/stalker/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/engineer/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|dominion/warrior/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/spellslinger/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/esper/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/medic/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/stalker/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/engineer/human/strict/15-20/22:-2180.897,-904.715,-805.933:15' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=20 DAY_ONE_TIME_BUDGET=14400 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 53.5 |
| 16 | 1956.7 |
| 17 | 3361.0 |
| 18 | 5332.2 |
| 19 | 8132.7 |
| 20 | 11301.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6324 | Defenses Offline | 18 | completed | 326.6 | 393.9 | 67.4 |
| 6403 | Blackheart Slayer | 18 | completed | 394.8 | 642.6 | 247.9 |
| 6332 | Disable the Detonators | 18 | completed | 661.5 | 778.5 | 117.1 |
| 6440 | Dominion Reserves | 18 | completed | 779.8 | 871.4 | 91.6 |
| 6346 | Detonator Duplicates | 18 | achieved | 872.1 |  |  |
| 6571 | Scrap for Enhancements | 18 | completed | 1007.2 | 1034.0 | 26.8 |
| 6565 | Scrap for Damage Booster | 18 | completed | 1034.7 | 1035.4 | 0.6 |
| 6569 | Scrap for Heal Booster | 18 | completed | 1036.2 | 1036.9 | 0.7 |
| 6570 | Scrap for Defense Booster | 18 | completed | 1037.9 | 1038.5 | 0.7 |
| 5651 | Redsnout the Ravenous | 15 | completed | 1083.2 | 1184.6 | 101.5 |
| 5652 | Strangling Strangleweed | 15 | completed | 1188.2 | 1245.3 | 57.1 |
| 5880 | Resuming Production | 16 | completed | 1290.5 | 1407.9 | 117.4 |
| 5931 | Robo Recycling | 16 | completed | 1418.9 | 1775.5 | 356.5 |
| 3896 | Robo Resurrection | 16 | completed | 1777.0 | 1791.3 | 14.3 |
| 3904 | Hostile Geomorphs | 16 | completed | 1792.1 | 1956.7 | 164.6 |
| 5843 | Positive Probability | 16 | completed | 1957.5 | 2055.8 | 98.3 |
| 3970 | Freebots Don't Work For Free | 16 | completed | 2070.9 | 2130.8 | 59.9 |
| 6011 | Pink Slips For Everyone | 16 | completed | 2131.5 | 2221.8 | 90.3 |
| 6012 | Freebot Negotiations | 16 | completed | 2222.5 | 2269.1 | 46.6 |
| 3905 | Getting Out the Code | 16 | completed | 2269.7 | 2393.7 | 124.0 |
| 3947 | Another Successful Procedure | 17 | completed | 2427.2 | 2447.1 | 19.9 |
| 3900 | Honey Troubles | 17 | completed | 2449.1 | 2452.2 | 3.0 |
| 6029 | Distress Call | 17 | completed | 2452.8 | 2485.4 | 32.5 |
| 5910 | Station A-22 Relief | 17 | completed | 2486.0 | 2503.9 | 17.8 |
| 5980 | Buzzbing Onslaught | 17 | completed | 2504.5 | 2525.8 | 21.3 |
| 5928 | Honeyhive Defenders | 17 | completed | 2528.3 | 2713.6 | 185.3 |
| 5973 | Top Tier Taste | 15 | completed | 2715.0 | 2820.6 | 105.6 |
| 6006 | Death to the Queen | 17 | completed | 2844.6 | 2915.1 | 70.6 |
| 5977 | Station B-34 Relief | 17 | completed | 2916.1 | 2937.8 | 21.6 |
| 6021 | Station B-34 SOS | 17 | completed | 2938.6 | 2939.2 | 0.6 |
| 5991 | Artillery for Breakfast | 17 | completed | 2955.0 | 3032.0 | 77.0 |
| 6032 | Order of Battle | 17 | completed | 3033.5 | 3154.2 | 120.6 |
| 6010 | Extreme Prejudice | 17 | completed | 3155.0 | 3230.5 | 75.6 |
| 6051 | Invasion Averted | 17 | completed | 3231.7 | 3232.9 | 1.3 |
| 7698 | Miner Yeti Report | 16 | completed | 3260.3 | 3308.7 | 48.4 |
| 5976 | A Dishonest Mistake | 16 | completed | 3331.0 | 3361.0 | 30.0 |
| 5955 | The Red Tape of Courage | 16 | completed | 3362.0 | 3393.0 | 31.0 |
| 3890 | Security Upgrades | 16 | completed | 3408.1 | 3451.8 | 43.6 |
| 3891 | The Great Cubig Heist | 16 | completed | 3453.4 | 3526.6 | 73.1 |
| 3901 | Not Fit For Consumption | 16 | completed | 3535.0 | 3551.7 | 16.7 |
| 5944 | Here a Minute Ago | 16 | completed | 3552.4 | 3582.1 | 29.7 |
| 3902 | The Prime Cubig | 16 | completed | 3583.0 | 3706.6 | 123.7 |
| 3932 | Cuboar Whitewash | 16 | completed | 3711.9 | 3927.7 | 215.8 |
| 6008 | Unscheduled Maintenance | 16 | completed | 3945.4 | 4080.8 | 135.4 |
| 5970 | Survey Says | 17 | completed | 4116.3 | 4183.1 | 66.7 |
| 5969 | Marked Territory | 17 | completed | 4183.9 | 4448.8 | 264.9 |
| 5971 | Leader of the Pack | 17 | completed | 4449.5 | 4550.2 | 100.7 |
| 6046 | Life Found a Way | 16 | completed | 4570.9 | 4625.6 | 54.8 |
| 5613 | Radio Silence | 15 | completed | 4672.5 | 4728.3 | 55.8 |
| 5614 | Self-Reliance | 15 | completed | 4732.5 | 4850.6 | 118.1 |
| 5615 | Search Party | 15 | completed | 4854.4 | 4949.9 | 95.5 |
| 6442 | More Scrap for the Pile | 19 | completed | 4993.4 | 5356.4 | 363.0 |
| 6421 | Medical Defense | 19 | completed | 5358.9 | 5369.3 | 10.3 |
| 6439 | Disrupting Power | 19 | completed | 5370.0 | 5554.3 | 184.3 |
| 6427 | Priceless Cargo | 19 | completed | 5555.0 | 5753.9 | 199.0 |
| 6540 | Abandoned Tech | 19 | completed | 5762.7 | 5824.8 | 62.1 |
| 6466 | Administrative Error | 19 | completed | 5827.3 | 5974.3 | 147.0 |
| 6522 | Clouds on the Horizon | 19 | completed | 5975.0 | 5998.8 | 23.9 |
| 6327 | Crystalline Immunity  | 19 | completed | 5999.5 | 6706.2 | 706.6 |
| 6330 | We'll Need Something Sticky... | 19 | completed | 6707.0 | 8132.6 | 1425.6 |
| 6329 | Terminite Termination | 19 | completed | 8133.6 | 8515.8 | 382.1 |
| 6331 | The Ground Beneath Your Feet | 19 | completed | 8516.7 | 8674.4 | 157.8 |
| 6614 | On To Glory! | 20 | completed | 8675.4 | 8707.6 | 32.2 |
| 6716 | Give me the SitRep | 20 | completed | 8708.3 | 8786.5 | 78.2 |
| 6726 | Osun Hurdles | 20 | completed | 8792.1 | 8880.2 | 88.1 |
| 6720 | Running Dry | 20 | completed | 8884.2 | 8976.2 | 92.0 |
| 6730 | Reply In Kind | 20 | completed | 8977.0 | 9408.3 | 431.3 |
| 6718 | Refit and Refuel | 20 | completed | 9416.4 | 9464.4 | 48.0 |
| 10127 | Expedition: Infestation | 20 | completed | 9473.2 | 9480.0 | 6.8 |
| 9139 | Megadroid Positronic Chip | 22 | accepted | 9481.4 |  |  |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 9483.3 | 10065.2 | 581.9 |
| 6820 | Leave No Trace | 21 | completed | 10089.6 | 10478.7 | 389.1 |
| 6736 | Break of Dawn | 21 | completed | 10479.4 | 10502.7 | 23.3 |
| 6738 | Osun Oversight | 21 | completed | 10503.6 | 10620.4 | 116.9 |
| 6749 | Overrun and Overgrown | 21 | completed | 10621.1 | 11301.8 | 680.7 |
| 6313 | Citizens Under Siege | 18 | completed |  | 325.5 |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| action_set_refused | 2 |  | an action set change was refused | no ServerActionSet after ClientRequestActionSetChanges |  |
| no_dialog | 1 | 6313  | no ServerDialogStart after talking to the giver | no ServerDialogStart from 28064 |  |
| accept_refused | 1 | 6313 Citizens Under Siege | the server didn't accept the quest | no ServerQuestStateChange Accepted from Aviator Ralyus (28064) |  |
| turn_in_refused | 1 | 6346 Detonator Duplicates | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| no_spawn | 3 | 9139  | a creature the quest needs has no spawn in the world data | no spawn of [53813] ("Megadroid Positronic Chip Display") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 9139 Megadroid Positronic Chip | the objective didn't advance in three tries | activate [53813]; objective text: "Take the Megadroid Positronic Chip to the New Imperial Museum of Illium"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_in_combat: 2
- action_set_updates: 5
- activations: 161
- amps_taken: 16
- attackers_cleared: 101
- bags_equipped: 0
- bags_full: 27
- cast_refused_0x11: 1
- cast_refused_0x33: 1012
- cast_refused_0xA7: 192
- cast_refused_0xD: 969
- cast_refused_0xF: 5
- casts: 4804
- client_packets_received: 955002
- combat_log_entries: 92012
- csi_answered: 44
- deaths: 2
- equipped_upgrades: 12
- fight_notes: 11
- fight_seconds: 4096
- fight_secs_futile: 10
- fight_secs_killed: 3486
- fight_secs_timeout: 600
- fights_futile: 1
- fights_killed: 274
- fights_timeout: 10
- fights_unfinished: 11
- gm_commands: 12
- group_quests_skipped: 12
- heals_cast: 791
- holocrypt_wakes: 2
- items_discarded: 102
- items_sold: 91
- junk_deleted: 93
- kills: 274
- loot_granted: 602
- loot_offered: 607
- metres_straight: 44930.46811073156
- metres_walked: 44879.02691968009
- objective_attempts: 137
- position_resyncs: 2
- quest_abilities_granted: 5
- quest_abilities_removed: 5
- quest_ability_casts: 12
- quests_completed: 74
- repairs: 1
- rest_heals: 52
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 17, 'MoveCheck': 1, 'Terrain': 1, 'ZoneChange': 9, 'untagged': 3}
- spell_cast_notes: 6
- spells_started: 110138
- taxi_flights: 2
- taxi_gate_other_world: 2
- taxi_no_margin: 18
- taxi_no_no_node_near_target: 103
- taxi_no_no_unlocked_nodes: 4
- taxi_no_no_vendor_in_reach: 159
- taxi_notes: 80
- taxi_s: 547
- teleports: 8
- time_combat_s: 4248
- time_dialog_s: 106
- time_housekeeping_s: 88
- time_loot_s: 265
- time_overhead_s: 396
- time_pump_s: 10190
- time_recover_s: 257
- time_stuck_s: 6
- time_travel_s: 5478
- time_using_s: 464
- travel_calls: 288
- turn_in_room_made: 0
- units_credited: 178
- units_missed: 2
- vacuums: 270
- xp_gm: 99820
- xp_kill: 128518
- xp_kill_events: 295
- xp_other: 1447
- xp_quest: 112620
- xp_rest_bonus: 0
- zone_changes: 114
