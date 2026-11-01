# Day one: spellslinger (Exile), strict mode, 2026-11-01

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `022d92f2` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 11628.1 s (budget 14400 s) |
| Quests | 45 completed of 45 attempted |
| Deaths | 14 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/warrior/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/spellslinger/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/esper/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/medic/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/stalker/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/engineer/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|dominion/warrior/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/spellslinger/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/esper/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/medic/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/stalker/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/engineer/human/strict/15-20/22:-2180.897,-904.715,-805.933:15' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=20 DAY_ONE_TIME_BUDGET=14400 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.9 |
| 16 | 2079.3 |
| 17 | 3739.8 |
| 18 | 6377.4 |
| 19 | 8689.0 |
| 20 | 11627.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4531 | Clearing the Canyon | 18 | completed | 25.4 | 448.0 | 422.6 |
| 4532 | Blow Them Away | 18 | completed | 449.5 | 1544.5 | 1095.1 |
| 4928 | High Cliff Research | 18 | completed | 1564.2 | 1608.8 | 44.6 |
| 4929 | Delicious Datachron | 18 | completed | 1609.6 | 1686.7 | 77.2 |
| 4514 | Darkspur Payback | 18 | completed | 1688.7 | 2330.1 | 641.3 |
| 4516 | Boss Xagg's Due | 18 | completed | 2330.7 | 2515.9 | 185.2 |
| 4717 | Moving Forward | 18 | completed | 2516.8 | 2602.2 | 85.4 |
| 4506 | Missing Scientists | 19 | completed | 2602.9 | 2833.1 | 230.2 |
| 4507 | Establish a Perimeter | 19 | completed | 2834.4 | 2966.4 | 132.1 |
| 4508 | Taken Away | 19 | completed | 2967.2 | 3259.4 | 292.2 |
| 4510 | Rescuing the Taken | 19 | completed | 3260.3 | 3581.7 | 321.5 |
| 5500 | Pell Interrogation | 19 | completed | 3582.5 | 3583.2 | 0.7 |
| 4509 | Urgent Rescue | 19 | completed | 3584.1 | 3918.4 | 334.3 |
| 4512 | Power Unleashed | 19 | completed | 3919.8 | 4143.4 | 223.6 |
| 4963 | Signal after the Storm | 20 | completed | 4145.2 | 4169.2 | 24.0 |
| 4665 | The Dominion Is Coming! | 20 | completed | 4170.1 | 4226.3 | 56.2 |
| 4663 | Emergency Rescue | 20 | completed | 4227.0 | 4869.3 | 642.3 |
| 4664 | Under Attack | 20 | completed | 4870.0 | 4960.6 | 90.6 |
| 4993 | Hostile Harvest | 20 | completed | 4967.3 | 5519.4 | 552.0 |
| 4621 | Training the XAS | 19 | completed | 5556.7 | 5571.0 | 14.3 |
| 4617 | All's Well that Ends Pell | 19 | completed | 5575.7 | 6107.7 | 532.0 |
| 4534 | Equipment Recovery | 19 | completed | 6125.9 | 6377.3 | 251.4 |
| 4606 | To Pell and Back | 19 | completed | 6411.2 | 6450.5 | 39.3 |
| 5346 | Expedition: Salvage Rights | 20 | completed | 6484.7 | 6506.9 | 22.1 |
| 10127 | Expedition: Infestation | 20 | completed | 6507.6 | 6514.0 | 6.5 |
| 5491 | Peril at Crosswind Post | 21 | completed | 6522.2 | 6522.8 | 0.6 |
| 5324 | Set Them Free | 21 | completed | 6523.6 | 6622.5 | 99.0 |
| 5325 | Suffering of the Soulrotted | 21 | completed | 6624.0 | 6920.1 | 296.1 |
| 4937 | The Interloper | 21 | completed | 6938.9 | 6939.7 | 0.8 |
| 4938 | One Last Haircut | 21 | completed | 6941.1 | 7809.0 | 867.9 |
| 4683 | Exotic Game | 21 | completed | 7809.8 | 7937.8 | 128.0 |
| 4731 | Summoning the Ravager | 20 | completed | 7954.6 | 8561.7 | 607.1 |
| 4732 | Defeating the Ravager | 20 | completed | 8562.5 | 8689.0 | 126.5 |
| 5323 | Strange Idol | 20 | completed | 8729.5 | 8775.5 | 46.0 |
| 4615 | Mysterious Mixture | 19 | completed | 8816.2 | 8848.9 | 32.7 |
| 4511 | Storm's Breath | 19 | completed | 8849.7 | 9043.3 | 193.6 |
| 5497 | [Dungeon] The Eye of the Storm | 19 | completed | 9087.4 | 9088.6 | 1.3 |
| 5328 | Marching Orders | 21 | completed | 9124.7 | 9125.3 | 0.6 |
| 7346 | Sic 'Em! | 20 | completed | 9174.9 | 10263.0 | 1088.1 |
| 7347 | Sniffing Out Poul | 20 | completed | 10263.7 | 10298.1 | 34.4 |
| 7348 | Freeing Feathers | 20 | completed | 10298.8 | 10562.7 | 263.9 |
| 7350 | Dog Eat Dog | 20 | completed | 10563.3 | 10715.6 | 152.2 |
| 5492 | The Chompacabra Menace | 21 | completed | 10833.6 | 11162.9 | 329.3 |
| 4666 | Take the Fight to Them | 20 | completed | 11190.0 | 11214.5 | 24.5 |
| 4667 | Burn It Down | 20 | completed | 11215.3 | 11627.6 | 412.3 |
| 5333 | Playing With Fire | 21 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 4516  | a creature the quest needs has no spawn in the world data | no spawn of [16670] ("Dust Stalker's Access Panel") in world 1138 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 5346  | a creature the quest needs has no spawn in the world data | no spawn of [22988] ("Transport to Blue Sparrow") in world 1232 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| accept_refused | 1 | 5333 Playing With Fire | the server didn't accept the quest | no ServerQuestStateChange Accepted from Trooper Riverbend (22336) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 1
- action_set_updates: 6
- activations: 84
- amps_taken: 17
- attackers_cleared: 44
- bags_equipped: 0
- bags_full: 27
- cast_refused_0xD: 1
- cast_refused_0xF: 209
- casts: 4690
- client_packets_received: 769499
- combat_log_entries: 74500
- creatures_avoided: 1
- csi_answered: 1
- deaths: 14
- equipped_upgrades: 9
- fight_notes: 29
- fight_seconds: 6004
- fight_secs_died: 123
- fight_secs_goal: 0
- fight_secs_killed: 4441
- fight_secs_timeout: 1440
- fights_died: 5
- fights_goal: 1
- fights_killed: 167
- fights_timeout: 24
- fights_unfinished: 30
- gm_commands: 12
- group_quests_skipped: 13
- heals_cast: 233
- holocrypt_wakes: 10
- items_discarded: 108
- items_sold: 34
- junk_deleted: 96
- kills: 167
- loot_granted: 371
- loot_offered: 379
- metres_straight: 32518.169771634133
- metres_walked: 32025.650647195307
- objective_attempts: 93
- position_resyncs: 1
- quests_completed: 45
- repairs: 3
- rest_heals: 81
- retreats: 1
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 49, 'MoveCheck': 1, 'Terrain': 1, 'ZoneChange': 5, 'untagged': 11}
- spells_started: 89574
- taxi_gate_other_world: 1
- taxi_no_margin: 26
- taxi_no_no_node_near_target: 78
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 58
- taxi_notes: 80
- teleports: 9
- time_combat_s: 6122
- time_dialog_s: 89
- time_housekeeping_s: 33
- time_loot_s: 164
- time_overhead_s: 232
- time_pump_s: 10506
- time_recover_s: 1285
- time_stuck_s: 156
- time_travel_s: 3448
- time_using_s: 256
- travel_calls: 165
- turn_in_room_made: 0
- units_credited: 81
- units_missed: 3
- vacuums: 170
- xp_gm: 99820
- xp_kill: 99249
- xp_kill_events: 192
- xp_other: 4824
- xp_quest: 136485
- xp_rest_bonus: 0
- zone_changes: 100
