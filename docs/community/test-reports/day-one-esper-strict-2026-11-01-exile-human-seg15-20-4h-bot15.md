# Day one: esper (Exile), strict mode, 2026-11-01

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `022d92f2` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 10551.2 s (budget 14400 s) |
| Quests | 46 completed of 47 attempted |
| Deaths | 7 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/warrior/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/spellslinger/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/esper/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/medic/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/stalker/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/engineer/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|dominion/warrior/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/spellslinger/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/esper/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/medic/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/stalker/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/engineer/human/strict/15-20/22:-2180.897,-904.715,-805.933:15' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=20 DAY_ONE_TIME_BUDGET=14400 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.7 |
| 16 | 1819.4 |
| 17 | 3517.9 |
| 18 | 6007.4 |
| 19 | 7941.9 |
| 20 | 10550.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4531 | Clearing the Canyon | 18 | completed | 88.3 | 531.9 | 443.6 |
| 4532 | Blow Them Away | 18 | completed | 533.8 | 1283.6 | 749.8 |
| 4928 | High Cliff Research | 18 | completed | 1302.6 | 1346.7 | 44.0 |
| 4929 | Delicious Datachron | 18 | completed | 1347.6 | 1411.6 | 63.9 |
| 4514 | Darkspur Payback | 18 | completed | 1413.4 | 1953.4 | 540.0 |
| 4516 | Boss Xagg's Due | 18 | completed | 1954.0 | 2149.1 | 195.1 |
| 4717 | Moving Forward | 18 | completed | 2150.0 | 2258.3 | 108.3 |
| 4506 | Missing Scientists | 19 | completed | 2259.0 | 2448.2 | 189.2 |
| 4507 | Establish a Perimeter | 19 | completed | 2449.2 | 2571.9 | 122.7 |
| 4508 | Taken Away | 19 | completed | 2573.3 | 2779.6 | 206.3 |
| 4510 | Rescuing the Taken | 19 | completed | 2780.6 | 3249.4 | 468.8 |
| 5500 | Pell Interrogation | 19 | completed | 3250.2 | 3250.8 | 0.6 |
| 4509 | Urgent Rescue | 19 | completed | 3251.5 | 3597.3 | 345.8 |
| 4512 | Power Unleashed | 19 | completed | 3598.8 | 3834.8 | 236.0 |
| 4963 | Signal after the Storm | 20 | completed | 3836.8 | 3861.4 | 24.6 |
| 4665 | The Dominion Is Coming! | 20 | completed | 3862.4 | 3918.8 | 56.4 |
| 4663 | Emergency Rescue | 20 | completed | 3919.6 | 4750.4 | 830.7 |
| 4664 | Under Attack | 20 | completed | 4751.1 | 4841.5 | 90.5 |
| 4993 | Hostile Harvest | 20 | completed | 4848.3 | 5140.0 | 291.8 |
| 4621 | Training the XAS | 19 | completed | 5158.1 | 5172.1 | 14.0 |
| 4617 | All's Well that Ends Pell | 19 | completed | 5176.8 | 5740.7 | 563.9 |
| 4534 | Equipment Recovery | 19 | completed | 5758.9 | 6007.1 | 248.1 |
| 4606 | To Pell and Back | 19 | completed | 6041.2 | 6080.4 | 39.1 |
| 5346 | Expedition: Salvage Rights | 20 | completed | 6113.9 | 6136.0 | 22.1 |
| 10127 | Expedition: Infestation | 20 | completed | 6136.7 | 6142.9 | 6.3 |
| 5491 | Peril at Crosswind Post | 21 | completed | 6151.0 | 6151.7 | 0.7 |
| 5324 | Set Them Free | 21 | completed | 6152.4 | 6286.6 | 134.2 |
| 5325 | Suffering of the Soulrotted | 21 | completed | 6287.3 | 6530.2 | 242.8 |
| 4937 | The Interloper | 21 | completed | 6548.8 | 6549.5 | 0.7 |
| 4938 | One Last Haircut | 21 | completed | 6550.3 | 6981.4 | 431.1 |
| 4683 | Exotic Game | 21 | completed | 6982.4 | 7108.0 | 125.6 |
| 4731 | Summoning the Ravager | 20 | completed | 7125.3 | 7733.0 | 607.7 |
| 4732 | Defeating the Ravager | 20 | completed | 7734.0 | 7855.7 | 121.7 |
| 5323 | Strange Idol | 20 | completed | 7896.1 | 7941.9 | 45.8 |
| 4615 | Mysterious Mixture | 19 | completed | 7982.8 | 8015.7 | 32.9 |
| 4511 | Storm's Breath | 19 | completed | 8017.0 | 8181.1 | 164.2 |
| 5497 | [Dungeon] The Eye of the Storm | 19 | completed | 8225.3 | 8226.5 | 1.3 |
| 5328 | Marching Orders | 21 | completed | 8262.6 | 8263.2 | 0.6 |
| 7346 | Sic 'Em! | 20 | completed | 8312.9 | 8974.9 | 662.0 |
| 7347 | Sniffing Out Poul | 20 | completed | 8975.6 | 9010.0 | 34.4 |
| 7348 | Freeing Feathers | 20 | completed | 9010.6 | 9252.9 | 242.3 |
| 7350 | Dog Eat Dog | 20 | completed | 9253.7 | 9301.8 | 48.1 |
| 5333 | Playing With Fire | 21 | completed | 9303.5 | 9502.8 | 199.3 |
| 5332 | Broodlord of the Stormwing | 21 | accepted | 9522.6 |  |  |
| 5334 | Reading the Bones | 21 | completed | 9631.0 | 9793.4 | 162.3 |
| 4666 | Take the Fight to Them | 20 | completed | 9854.1 | 9878.1 | 24.0 |
| 4667 | Burn It Down | 20 | completed | 9878.9 | 10550.7 | 671.8 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| action_set_refused | 1 |  | an action set change was refused | no ServerActionSet after ClientRequestActionSetChanges |  |
| no_dialog | 1 | 4531  | no ServerDialogStart after talking to the giver | no ServerDialogStart from 16677 |  |
| no_spawn | 1 | 4516  | a creature the quest needs has no spawn in the world data | no spawn of [16670] ("Dust Stalker's Access Panel") in world 1138 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 5346  | a creature the quest needs has no spawn in the world data | no spawn of [22988] ("Transport to Blue Sparrow") in world 1232 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 5332 Broodlord of the Stormwing | the objective didn't advance in three tries | kill [17340]; objective text: "Kill $(creature=17340)"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 3
- action_set_updates: 6
- activations: 98
- amps_taken: 17
- attackers_cleared: 58
- bags_equipped: 0
- bags_full: 27
- cast_refused_0x33: 380
- cast_refused_0xB6: 497
- cast_refused_0xD: 20
- cast_refused_0xF: 2
- casts: 5098
- client_packets_received: 738210
- combat_log_entries: 71767
- creatures_avoided: 1
- csi_answered: 1
- deaths: 7
- equipped_upgrades: 8
- fight_notes: 40
- fight_seconds: 5477
- fight_secs_died: 8
- fight_secs_futile: 696
- fight_secs_goal: 0
- fight_secs_killed: 3813
- fight_secs_timeout: 960
- fights_died: 3
- fights_futile: 33
- fights_goal: 1
- fights_killed: 151
- fights_timeout: 16
- fights_unfinished: 53
- gm_commands: 12
- group_quests_skipped: 13
- heals_cast: 402
- holocrypt_wakes: 5
- items_discarded: 125
- items_sold: 13
- junk_deleted: 107
- kills: 151
- loot_granted: 341
- loot_offered: 343
- metres_straight: 30219.968542235514
- metres_walked: 30219.968542234164
- objective_attempts: 93
- quests_completed: 46
- repairs: 1
- rest_heals: 105
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 3, 'Challenge': 33, 'Terrain': 1, 'ZoneChange': 3, 'untagged': 10}
- shields_cast: 99
- spells_started: 86722
- taxi_gate_other_world: 1
- taxi_no_margin: 25
- taxi_no_no_node_near_target: 74
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 63
- taxi_notes: 80
- teleports: 6
- time_combat_s: 5597
- time_dialog_s: 63
- time_housekeeping_s: 54
- time_loot_s: 146
- time_overhead_s: 406
- time_pump_s: 9417
- time_recover_s: 665
- time_stuck_s: 582
- time_travel_s: 3330
- time_using_s: 290
- travel_calls: 165
- turn_in_room_made: 0
- units_credited: 95
- units_missed: 4
- vacuums: 152
- xp_gm: 99820
- xp_kill: 98044
- xp_kill_events: 173
- xp_other: 4201
- xp_quest: 139768
- xp_rest_bonus: 0
- zone_changes: 79
