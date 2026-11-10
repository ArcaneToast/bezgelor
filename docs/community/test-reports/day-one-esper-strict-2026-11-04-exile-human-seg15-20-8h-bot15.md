# Day one: esper (Exile), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7e041ebf` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 10276.3 s (budget 28800 s) |
| Quests | 46 completed of 47 attempted |
| Deaths | 6 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.4 |
| 16 | 1756.3 |
| 17 | 3272.1 |
| 18 | 5740.0 |
| 19 | 7647.6 |
| 20 | 10275.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4531 | Clearing the Canyon | 18 | completed | 19.2 | 393.0 | 373.8 |
| 4532 | Blow Them Away | 18 | completed | 393.6 | 1397.6 | 1003.9 |
| 4928 | High Cliff Research | 18 | completed | 1416.0 | 1458.8 | 42.9 |
| 4929 | Delicious Datachron | 18 | completed | 1459.4 | 1520.5 | 61.0 |
| 4514 | Darkspur Payback | 18 | completed | 1522.3 | 1981.8 | 459.6 |
| 4516 | Boss Xagg's Due | 18 | completed | 1982.4 | 2217.9 | 235.5 |
| 4717 | Moving Forward | 18 | completed | 2218.7 | 2329.6 | 110.9 |
| 4506 | Missing Scientists | 19 | completed | 2330.2 | 2520.9 | 190.7 |
| 4507 | Establish a Perimeter | 19 | completed | 2521.8 | 2686.7 | 164.9 |
| 4508 | Taken Away | 19 | completed | 2706.5 | 2949.0 | 242.6 |
| 4510 | Rescuing the Taken | 19 | completed | 2949.8 | 3270.7 | 320.9 |
| 5500 | Pell Interrogation | 19 | completed | 3271.5 | 3272.1 | 0.6 |
| 4509 | Urgent Rescue | 19 | completed | 3272.9 | 3587.2 | 314.3 |
| 4512 | Power Unleashed | 19 | completed | 3605.1 | 3815.7 | 210.6 |
| 4963 | Signal after the Storm | 20 | completed | 3817.3 | 3840.9 | 23.6 |
| 4665 | The Dominion Is Coming! | 20 | completed | 3841.5 | 3896.4 | 54.9 |
| 4663 | Emergency Rescue | 20 | completed | 3897.1 | 4651.4 | 754.3 |
| 4664 | Under Attack | 20 | completed | 4652.0 | 4742.0 | 90.0 |
| 4993 | Hostile Harvest | 20 | completed | 4748.7 | 4956.9 | 208.2 |
| 4621 | Training the XAS | 19 | completed | 4974.9 | 4988.8 | 14.0 |
| 4617 | All's Well that Ends Pell | 19 | completed | 4993.5 | 5442.2 | 448.7 |
| 4534 | Equipment Recovery | 19 | completed | 5460.3 | 5667.7 | 207.3 |
| 4606 | To Pell and Back | 19 | completed | 5701.3 | 5740.0 | 38.7 |
| 5346 | Expedition: Salvage Rights | 20 | completed | 5773.4 | 5795.0 | 21.7 |
| 10127 | Expedition: Infestation | 20 | completed | 5796.0 | 5802.2 | 6.3 |
| 5491 | Peril at Crosswind Post | 21 | completed | 5810.3 | 5810.8 | 0.6 |
| 5324 | Set Them Free | 21 | completed | 5811.5 | 5886.3 | 74.8 |
| 5325 | Suffering of the Soulrotted | 21 | completed | 5887.0 | 6136.3 | 249.4 |
| 4937 | The Interloper | 21 | completed | 6154.8 | 6155.4 | 0.6 |
| 4938 | One Last Haircut | 21 | completed | 6156.1 | 6747.5 | 591.5 |
| 4683 | Exotic Game | 21 | completed | 6748.2 | 6866.9 | 118.7 |
| 4731 | Summoning the Ravager | 20 | completed | 6883.6 | 7462.0 | 578.4 |
| 4732 | Defeating the Ravager | 20 | completed | 7462.8 | 7561.9 | 99.1 |
| 5323 | Strange Idol | 20 | completed | 7602.0 | 7647.6 | 45.6 |
| 4615 | Mysterious Mixture | 19 | completed | 7688.3 | 7721.2 | 32.8 |
| 4511 | Storm's Breath | 19 | completed | 7722.1 | 7903.2 | 181.1 |
| 5497 | [Dungeon] The Eye of the Storm | 19 | completed | 7947.3 | 7948.5 | 1.2 |
| 5328 | Marching Orders | 21 | completed | 7984.4 | 7985.0 | 0.6 |
| 7346 | Sic 'Em! | 20 | completed | 8034.5 | 8704.5 | 670.0 |
| 7347 | Sniffing Out Poul | 20 | completed | 8705.1 | 8739.4 | 34.2 |
| 7348 | Freeing Feathers | 20 | completed | 8740.0 | 8999.5 | 259.5 |
| 7350 | Dog Eat Dog | 20 | completed | 9000.1 | 9076.7 | 76.5 |
| 4675 | In Our Sights | 21 | accepted | 9097.3 |  |  |
| 5333 | Playing With Fire | 21 | completed | 9407.2 | 9654.0 | 246.8 |
| 5332 | Broodlord of the Stormwing | 21 | completed | 9654.6 | 9850.7 | 196.1 |
| 5334 | Reading the Bones | 21 | completed | 9900.2 | 10170.4 | 270.1 |
| 4666 | Take the Fight to Them | 20 | completed | 10251.8 | 10275.6 | 23.8 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 4516  | a creature the quest needs has no spawn in the world data | no spawn of [16670] ("Dust Stalker's Access Panel") in world 1138 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 5346  | a creature the quest needs has no spawn in the world data | no spawn of [22988] ("Transport to Blue Sparrow") in world 1232 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 4675 In Our Sights | the objective didn't advance in three tries | activate [17076, 17406, 17407, 17408, 18478]; objective text: "Mark $m(creature=17076) for artillery strikes"; progress 0/3 after 3 attempts (46 s last) |  |

## Counters

- action_set_in_combat: 4
- action_set_updates: 5
- activations: 101
- amps_taken: 16
- attackers_cleared: 59
- bags_equipped: 0
- bags_full: 25
- cast_refused_0x33: 351
- cast_refused_0xB6: 523
- cast_refused_0xD: 17
- casts: 5280
- client_packets_received: 134122
- combat_log_entries: 9578
- csi_answered: 1
- deaths: 6
- equipped_upgrades: 10
- fight_notes: 40
- fight_seconds: 5521
- fight_secs_futile: 552
- fight_secs_goal: 0
- fight_secs_killed: 4069
- fight_secs_timeout: 900
- fights_futile: 39
- fights_goal: 1
- fights_killed: 154
- fights_timeout: 15
- fights_unfinished: 55
- gm_commands: 12
- group_quests_skipped: 13
- heals_cast: 633
- holocrypt_wakes: 4
- items_discarded: 127
- items_sold: 7
- junk_deleted: 95
- kills: 154
- loot_granted: 339
- loot_offered: 339
- metres_straight: 30263.10142246136
- metres_walked: 30170.667221270807
- objective_attempts: 89
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- quests_completed: 46
- repairs: 1
- rest_heals: 104
- retreats: 2
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 4, 'Challenge': 58, 'Terrain': 1, 'ZoneChange': 3, 'ZoneMap': 2, 'untagged': 3}
- shields_cast: 108
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 13653
- taxi_gate_other_world: 1
- taxi_no_margin: 24
- taxi_no_no_node_near_target: 61
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 75
- taxi_notes: 80
- teleports: 8
- time_combat_s: 5613
- time_dialog_s: 29
- time_housekeeping_s: 27
- time_loot_s: 126
- time_overhead_s: 302
- time_pump_s: 10130
- time_recover_s: 731
- time_stuck_s: 457
- time_travel_s: 3155
- time_using_s: 292
- travel_calls: 163
- turn_in_room_made: 0
- units_credited: 93
- units_missed: 8
- vacuums: 157
- xp_gm: 99820
- xp_kill: 94789
- xp_kill_events: 173
- xp_other: 5237
- xp_quest: 141409
- xp_rest_bonus: 0
- zone_changes: 84
