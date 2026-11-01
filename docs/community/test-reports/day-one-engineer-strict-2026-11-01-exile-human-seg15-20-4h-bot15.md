# Day one: engineer (Exile), strict mode, 2026-11-01

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `022d92f2` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 8135.2 s (budget 14400 s) |
| Quests | 45 completed of 45 attempted |
| Deaths | 4 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/warrior/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/spellslinger/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/esper/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/medic/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/stalker/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/engineer/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|dominion/warrior/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/spellslinger/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/esper/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/medic/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/stalker/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/engineer/human/strict/15-20/22:-2180.897,-904.715,-805.933:15' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=20 DAY_ONE_TIME_BUDGET=14400 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 12.4 |
| 16 | 1901.2 |
| 17 | 2834.1 |
| 18 | 5127.6 |
| 19 | 6554.9 |
| 20 | 8134.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4532 | Blow Them Away | 18 | completed | 885.1 | 1642.9 | 757.8 |
| 4928 | High Cliff Research | 18 | completed | 1661.7 | 1705.7 | 44.0 |
| 4929 | Delicious Datachron | 18 | completed | 1706.3 | 1771.7 | 65.4 |
| 4514 | Darkspur Payback | 18 | completed | 1773.5 | 2004.7 | 231.2 |
| 4516 | Boss Xagg's Due | 18 | completed | 2006.2 | 2203.4 | 197.2 |
| 4717 | Moving Forward | 18 | completed | 2204.2 | 2310.6 | 106.4 |
| 4506 | Missing Scientists | 19 | completed | 2311.2 | 2423.9 | 112.6 |
| 4507 | Establish a Perimeter | 19 | completed | 2424.8 | 2479.8 | 55.0 |
| 4508 | Taken Away | 19 | completed | 2480.5 | 2591.2 | 110.7 |
| 4510 | Rescuing the Taken | 19 | completed | 2592.3 | 2831.9 | 239.5 |
| 5500 | Pell Interrogation | 19 | completed | 2832.9 | 2834.0 | 1.1 |
| 4509 | Urgent Rescue | 19 | completed | 2835.1 | 3202.9 | 367.8 |
| 4512 | Power Unleashed | 19 | completed | 3203.6 | 3453.2 | 249.6 |
| 4963 | Signal after the Storm | 20 | completed | 3455.0 | 3479.6 | 24.5 |
| 4665 | The Dominion Is Coming! | 20 | completed | 3480.8 | 3537.4 | 56.6 |
| 4663 | Emergency Rescue | 20 | completed | 3538.3 | 3966.2 | 427.9 |
| 4664 | Under Attack | 20 | completed | 3967.0 | 4058.5 | 91.5 |
| 4993 | Hostile Harvest | 20 | completed | 4065.3 | 4460.6 | 395.3 |
| 4621 | Training the XAS | 19 | completed | 4478.9 | 4494.2 | 15.3 |
| 4617 | All's Well that Ends Pell | 19 | completed | 4499.3 | 4915.2 | 415.9 |
| 4534 | Equipment Recovery | 19 | completed | 4933.3 | 5127.3 | 194.0 |
| 4606 | To Pell and Back | 19 | completed | 5161.4 | 5200.2 | 38.9 |
| 5346 | Expedition: Salvage Rights | 20 | completed | 5233.6 | 5255.3 | 21.7 |
| 10127 | Expedition: Infestation | 20 | completed | 5256.1 | 5262.5 | 6.4 |
| 5491 | Peril at Crosswind Post | 21 | completed | 5270.6 | 5271.2 | 0.6 |
| 5324 | Set Them Free | 21 | completed | 5272.1 | 5345.4 | 73.3 |
| 5325 | Suffering of the Soulrotted | 21 | completed | 5346.2 | 5527.9 | 181.7 |
| 4937 | The Interloper | 21 | completed | 5546.7 | 5547.4 | 0.6 |
| 4938 | One Last Haircut | 21 | completed | 5548.1 | 5904.8 | 356.7 |
| 4683 | Exotic Game | 21 | completed | 5905.5 | 6020.5 | 115.0 |
| 4731 | Summoning the Ravager | 20 | completed | 6037.2 | 6366.6 | 329.4 |
| 4732 | Defeating the Ravager | 20 | completed | 6367.6 | 6468.4 | 100.8 |
| 5323 | Strange Idol | 20 | completed | 6508.9 | 6554.9 | 46.0 |
| 4615 | Mysterious Mixture | 19 | completed | 6595.9 | 6629.1 | 33.2 |
| 4511 | Storm's Breath | 19 | completed | 6630.2 | 6797.4 | 167.2 |
| 5497 | [Dungeon] The Eye of the Storm | 19 | completed | 6842.0 | 6843.2 | 1.2 |
| 5328 | Marching Orders | 21 | completed | 6880.0 | 6881.2 | 1.2 |
| 7346 | Sic 'Em! | 20 | completed | 6932.0 | 7324.5 | 392.5 |
| 7347 | Sniffing Out Poul | 20 | completed | 7325.2 | 7359.7 | 34.6 |
| 7348 | Freeing Feathers | 20 | completed | 7360.5 | 7578.0 | 217.5 |
| 7350 | Dog Eat Dog | 20 | completed | 7578.8 | 7617.0 | 38.2 |
| 5333 | Playing With Fire | 21 | completed | 7618.6 | 7850.0 | 231.4 |
| 5332 | Broodlord of the Stormwing | 21 | completed | 7850.7 | 7953.9 | 103.3 |
| 5334 | Reading the Bones | 21 | completed | 7984.9 | 8134.6 | 149.7 |
| 4531 | Clearing the Canyon | 18 | completed |  | 884.2 |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| action_set_refused | 3 |  | an action set change was refused | no ServerActionSet after ClientRequestActionSetChanges |  |
| no_dialog | 1 | 4531  | no ServerDialogStart after talking to the giver | no ServerDialogStart from 16677 |  |
| accept_refused | 1 | 4531 Clearing the Canyon | the server didn't accept the quest | no ServerQuestStateChange Accepted from Vera Thinbranch (16677) |  |
| no_spawn | 1 | 4516  | a creature the quest needs has no spawn in the world data | no spawn of [16670] ("Dust Stalker's Access Panel") in world 1138 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 5346  | a creature the quest needs has no spawn in the world data | no spawn of [22988] ("Transport to Blue Sparrow") in world 1232 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_in_combat: 4
- action_set_updates: 5
- activations: 95
- amps_taken: 16
- attackers_cleared: 47
- bags_equipped: 0
- bags_full: 24
- cast_refused_0x33: 45
- cast_refused_0xD: 209
- cast_refused_0xF: 3
- casts: 3104
- client_packets_received: 724894
- combat_log_entries: 65607
- csi_answered: 1
- deaths: 4
- equipped_upgrades: 9
- fight_notes: 9
- fight_seconds: 3419
- fight_secs_died: 12
- fight_secs_killed: 2927
- fight_secs_timeout: 480
- fights_died: 1
- fights_killed: 148
- fights_timeout: 8
- fights_unfinished: 9
- gm_commands: 12
- group_quests_skipped: 13
- holocrypt_wakes: 2
- items_discarded: 109
- items_sold: 16
- junk_deleted: 87
- kills: 148
- loot_granted: 323
- loot_offered: 327
- metres_straight: 30139.879070045412
- metres_walked: 30139.879070045787
- objective_attempts: 77
- quests_completed: 45
- repairs: 2
- retreats: 1
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 4, 'Challenge': 59, 'Terrain': 1, 'ZoneChange': 3, 'untagged': 7}
- spells_started: 78950
- taxi_gate_other_world: 1
- taxi_no_margin: 27
- taxi_no_no_node_near_target: 72
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 58
- taxi_notes: 80
- teleports: 6
- time_combat_s: 3512
- time_dialog_s: 80
- time_housekeeping_s: 84
- time_loot_s: 141
- time_overhead_s: 281
- time_pump_s: 6952
- time_recover_s: 392
- time_stuck_s: 0
- time_travel_s: 3366
- time_using_s: 280
- travel_calls: 160
- turn_in_room_made: 0
- units_credited: 93
- units_missed: 2
- vacuums: 146
- xp_gm: 99820
- xp_kill: 95686
- xp_kill_events: 166
- xp_other: 6026
- xp_quest: 138126
- xp_rest_bonus: 0
- zone_changes: 77
