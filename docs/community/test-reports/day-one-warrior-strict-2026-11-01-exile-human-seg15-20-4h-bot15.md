# Day one: warrior (Exile), strict mode, 2026-11-01

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `022d92f2` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 8823.5 s (budget 14400 s) |
| Quests | 44 completed of 45 attempted |
| Deaths | 6 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/warrior/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/spellslinger/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/esper/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/medic/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/stalker/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/engineer/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|dominion/warrior/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/spellslinger/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/esper/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/medic/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/stalker/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/engineer/human/strict/15-20/22:-2180.897,-904.715,-805.933:15' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=20 DAY_ONE_TIME_BUDGET=14400 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 10.4 |
| 16 | 1596.4 |
| 17 | 2577.1 |
| 18 | 4697.2 |
| 19 | 6743.0 |
| 20 | 8823.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4531 | Clearing the Canyon | 18 | completed | 29.7 | 569.0 | 539.3 |
| 4532 | Blow Them Away | 18 | completed | 571.6 | 1324.9 | 753.3 |
| 4928 | High Cliff Research | 18 | completed | 1343.5 | 1388.3 | 44.8 |
| 4929 | Delicious Datachron | 18 | completed | 1389.0 | 1420.1 | 31.1 |
| 4514 | Darkspur Payback | 18 | completed | 1422.0 | 1745.8 | 323.8 |
| 4516 | Boss Xagg's Due | 18 | completed | 1746.6 | 1958.4 | 211.8 |
| 4717 | Moving Forward | 18 | completed | 1959.3 | 2070.4 | 111.1 |
| 4506 | Missing Scientists | 19 | completed | 2071.0 | 2263.8 | 192.8 |
| 4507 | Establish a Perimeter | 19 | completed | 2264.8 | 2356.0 | 91.2 |
| 4508 | Taken Away | 19 | completed | 2356.6 | 2448.0 | 91.4 |
| 4510 | Rescuing the Taken | 19 | completed | 2449.8 | 2574.8 | 125.0 |
| 5500 | Pell Interrogation | 19 | completed | 2576.4 | 2577.1 | 0.7 |
| 4509 | Urgent Rescue | 19 | completed | 2578.0 | 2885.2 | 307.2 |
| 4512 | Power Unleashed | 19 | completed | 2886.8 | 3155.3 | 268.5 |
| 4963 | Signal after the Storm | 20 | completed | 3157.0 | 3181.3 | 24.3 |
| 4665 | The Dominion Is Coming! | 20 | completed | 3182.1 | 3237.7 | 55.6 |
| 4663 | Emergency Rescue | 20 | completed | 3238.4 | 3472.6 | 234.2 |
| 4664 | Under Attack | 20 | completed | 3473.4 | 3564.6 | 91.3 |
| 4993 | Hostile Harvest | 20 | completed | 3571.9 | 4052.8 | 481.0 |
| 4621 | Training the XAS | 19 | completed | 4071.6 | 4122.9 | 51.3 |
| 4617 | All's Well that Ends Pell | 19 | completed | 4127.7 | 4526.5 | 398.8 |
| 4534 | Equipment Recovery | 19 | completed | 4545.0 | 4697.1 | 152.2 |
| 4606 | To Pell and Back | 19 | completed | 4731.0 | 4770.0 | 39.0 |
| 5346 | Expedition: Salvage Rights | 20 | completed | 4803.5 | 4825.5 | 22.0 |
| 10127 | Expedition: Infestation | 20 | completed | 4826.2 | 4832.6 | 6.3 |
| 5491 | Peril at Crosswind Post | 21 | completed | 4840.3 | 4840.9 | 0.6 |
| 5324 | Set Them Free | 21 | completed | 4841.6 | 4929.7 | 88.1 |
| 5325 | Suffering of the Soulrotted | 21 | completed | 4930.3 | 5131.3 | 200.9 |
| 4937 | The Interloper | 21 | completed | 5150.0 | 5150.6 | 0.6 |
| 4938 | One Last Haircut | 21 | completed | 5151.2 | 5551.3 | 400.0 |
| 4683 | Exotic Game | 21 | completed | 5551.9 | 5712.1 | 160.2 |
| 4731 | Summoning the Ravager | 20 | completed | 5729.0 | 6622.2 | 893.2 |
| 4732 | Defeating the Ravager | 20 | completed | 6622.8 | 6743.0 | 120.1 |
| 5323 | Strange Idol | 20 | completed | 6783.7 | 6829.9 | 46.2 |
| 4615 | Mysterious Mixture | 19 | completed | 6870.9 | 6904.1 | 33.2 |
| 4511 | Storm's Breath | 19 | completed | 6905.0 | 7073.1 | 168.1 |
| 5497 | [Dungeon] The Eye of the Storm | 19 | completed | 7118.6 | 7120.1 | 1.5 |
| 5328 | Marching Orders | 21 | completed | 7156.7 | 7158.3 | 1.5 |
| 7346 | Sic 'Em! | 20 | completed | 7208.5 | 7833.0 | 624.5 |
| 7347 | Sniffing Out Poul | 20 | completed | 7834.0 | 7868.8 | 34.7 |
| 7348 | Freeing Feathers | 20 | completed | 7869.7 | 8049.5 | 179.8 |
| 7350 | Dog Eat Dog | 20 | completed | 8050.2 | 8096.0 | 45.7 |
| 5333 | Playing With Fire | 21 | completed | 8097.5 | 8424.1 | 326.7 |
| 5332 | Broodlord of the Stormwing | 21 | completed | 8424.9 | 8540.3 | 115.4 |
| 5334 | Reading the Bones | 21 | achieved | 8570.9 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 4516  | a creature the quest needs has no spawn in the world data | no spawn of [16670] ("Dust Stalker's Access Panel") in world 1138 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 5346  | a creature the quest needs has no spawn in the world data | no spawn of [22988] ("Transport to Blue Sparrow") in world 1232 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_in_combat: 2
- action_set_updates: 5
- activations: 100
- amps_taken: 16
- attackers_cleared: 43
- bags_equipped: 0
- bags_full: 30
- cast_refused_0x33: 76
- cast_refused_0xD: 59
- cast_refused_0xF: 155
- casts: 5724
- client_packets_received: 711263
- combat_log_entries: 67680
- creatures_avoided: 1
- csi_answered: 1
- deaths: 6
- equipped_upgrades: 6
- fight_notes: 35
- fight_seconds: 4185
- fight_secs_died: 111
- fight_secs_futile: 495
- fight_secs_goal: 0
- fight_secs_killed: 2979
- fight_secs_timeout: 600
- fights_died: 4
- fights_futile: 21
- fights_goal: 2
- fights_killed: 127
- fights_timeout: 10
- fights_unfinished: 37
- gm_commands: 12
- group_quests_skipped: 13
- holocrypt_wakes: 6
- items_discarded: 111
- items_sold: 27
- junk_deleted: 93
- kills: 127
- loot_granted: 385
- loot_offered: 399
- metres_straight: 31410.815908856144
- metres_walked: 30817.81429454659
- objective_attempts: 83
- position_resyncs: 250
- quests_completed: 44
- repair_not_reached: 2
- repairs: 2
- retreats: 1
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 77, 'MoveCheck': 1, 'Terrain': 1, 'ZoneChange': 7, 'untagged': 12}
- spells_started: 81740
- taxi_gate_other_world: 1
- taxi_no_margin: 26
- taxi_no_no_node_near_target: 73
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 63
- taxi_notes: 80
- teleports: 13
- time_combat_s: 4287
- time_dialog_s: 34
- time_housekeeping_s: 31
- time_loot_s: 140
- time_overhead_s: 125
- time_pump_s: 7791
- time_recover_s: 550
- time_stuck_s: 469
- time_travel_s: 3346
- time_using_s: 310
- travel_calls: 165
- turn_in_room_made: 0
- units_credited: 91
- units_missed: 5
- vacuums: 137
- xp_gm: 99820
- xp_kill: 100597
- xp_kill_events: 189
- xp_other: 6026
- xp_quest: 134843
- xp_rest_bonus: 0
- zone_changes: 90
