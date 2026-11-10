# Day one: medic (Exile), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7e041ebf` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 7056.7 s (budget 28800 s) |
| Quests | 44 completed of 46 attempted |
| Deaths | 0 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.9 |
| 16 | 702.3 |
| 17 | 1578.5 |
| 18 | 2895.9 |
| 19 | 4347.5 |
| 20 | 7056.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4531 | Clearing the Canyon | 18 | completed | 18.5 | 251.7 | 233.2 |
| 4532 | Blow Them Away | 18 | completed | 252.4 | 615.1 | 362.8 |
| 4928 | High Cliff Research | 18 | completed | 633.5 | 676.4 | 42.9 |
| 4929 | Delicious Datachron | 18 | completed | 677.0 | 716.0 | 39.0 |
| 4514 | Darkspur Payback | 18 | completed | 718.1 | 932.9 | 214.8 |
| 4516 | Boss Xagg's Due | 18 | completed | 933.5 | 1114.4 | 180.9 |
| 4717 | Moving Forward | 18 | completed | 1115.1 | 1205.8 | 90.7 |
| 4506 | Missing Scientists | 19 | completed | 1206.5 | 1344.9 | 138.4 |
| 4507 | Establish a Perimeter | 19 | completed | 1345.9 | 1422.7 | 76.8 |
| 4508 | Taken Away | 19 | completed | 1423.3 | 1497.6 | 74.2 |
| 4510 | Rescuing the Taken | 19 | completed | 1498.4 | 1578.4 | 80.0 |
| 5500 | Pell Interrogation | 19 | completed | 1579.3 | 1579.9 | 0.6 |
| 4509 | Urgent Rescue | 19 | completed | 1580.7 | 1727.6 | 146.9 |
| 4512 | Power Unleashed | 19 | completed | 1728.3 | 1886.2 | 157.8 |
| 4963 | Signal after the Storm | 20 | completed | 1887.8 | 1911.4 | 23.6 |
| 4665 | The Dominion Is Coming! | 20 | completed | 1912.1 | 1967.0 | 54.9 |
| 4663 | Emergency Rescue | 20 | completed | 1967.6 | 2187.4 | 219.8 |
| 4664 | Under Attack | 20 | completed | 2188.8 | 2278.8 | 90.0 |
| 4993 | Hostile Harvest | 20 | completed | 2285.5 | 2500.9 | 215.4 |
| 4621 | Training the XAS | 19 | completed | 2518.9 | 2532.9 | 14.0 |
| 4617 | All's Well that Ends Pell | 19 | completed | 2537.5 | 2774.9 | 237.4 |
| 4534 | Equipment Recovery | 19 | completed | 2793.0 | 2918.7 | 125.6 |
| 4606 | To Pell and Back | 19 | completed | 2952.6 | 2991.3 | 38.7 |
| 5346 | Expedition: Salvage Rights | 20 | completed | 3024.5 | 3046.2 | 21.7 |
| 10127 | Expedition: Infestation | 20 | completed | 3046.8 | 3053.0 | 6.2 |
| 5491 | Peril at Crosswind Post | 21 | completed | 3061.0 | 3061.6 | 0.6 |
| 5324 | Set Them Free | 21 | completed | 3062.3 | 3127.3 | 65.0 |
| 5325 | Suffering of the Soulrotted | 21 | completed | 3127.9 | 3357.8 | 229.8 |
| 4937 | The Interloper | 21 | completed | 3376.5 | 3377.0 | 0.6 |
| 4938 | One Last Haircut | 21 | completed | 3377.7 | 3744.7 | 367.0 |
| 4683 | Exotic Game | 21 | completed | 3745.3 | 3852.6 | 107.2 |
| 4731 | Summoning the Ravager | 20 | completed | 3869.2 | 4257.6 | 388.3 |
| 4732 | Defeating the Ravager | 20 | completed | 4258.4 | 4347.5 | 89.1 |
| 5323 | Strange Idol | 20 | completed | 4387.7 | 4433.5 | 45.8 |
| 4615 | Mysterious Mixture | 19 | completed | 4474.2 | 4506.9 | 32.7 |
| 4511 | Storm's Breath | 19 | completed | 4507.5 | 4688.2 | 180.7 |
| 5497 | [Dungeon] The Eye of the Storm | 19 | completed | 4732.4 | 4733.6 | 1.2 |
| 5328 | Marching Orders | 21 | completed | 4769.5 | 4770.1 | 0.6 |
| 7346 | Sic 'Em! | 20 | completed | 4819.6 | 5550.1 | 730.5 |
| 7347 | Sniffing Out Poul | 20 | completed | 5550.7 | 5602.2 | 51.5 |
| 7348 | Freeing Feathers | 20 | completed | 5602.9 | 5823.7 | 220.8 |
| 7350 | Dog Eat Dog | 20 | completed | 5824.3 | 5895.5 | 71.2 |
| 4675 | In Our Sights | 21 | accepted | 5916.0 |  |  |
| 5334 | Reading the Bones | 21 | completed | 6259.1 | 6611.7 | 352.6 |
| 5333 | Playing With Fire | 21 | completed | 6662.1 | 6928.7 | 266.7 |
| 5332 | Broodlord of the Stormwing | 21 | achieved | 6929.4 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 4516  | a creature the quest needs has no spawn in the world data | no spawn of [16670] ("Dust Stalker's Access Panel") in world 1138 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 5346  | a creature the quest needs has no spawn in the world data | no spawn of [22988] ("Transport to Blue Sparrow") in world 1232 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 4675 In Our Sights | the objective didn't advance in three tries | activate [17076, 17406, 17407, 17408, 18478]; objective text: "Mark $m(creature=17076) for artillery strikes"; progress 0/3 after 3 attempts (44 s last) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 6
- activations: 97
- amps_taken: 17
- attackers_cleared: 47
- bags_equipped: 0
- bags_full: 27
- cast_refused_0x33: 804
- cast_refused_0xA7: 107
- cast_refused_0xD: 741
- casts: 3683
- client_packets_received: 138640
- combat_log_entries: 11648
- csi_answered: 1
- equipped_upgrades: 12
- fight_notes: 12
- fight_seconds: 3074
- fight_secs_futile: 20
- fight_secs_killed: 2454
- fight_secs_timeout: 600
- fights_futile: 2
- fights_killed: 155
- fights_timeout: 10
- fights_unfinished: 12
- gm_commands: 12
- group_quests_skipped: 13
- heals_cast: 403
- items_discarded: 133
- items_sold: 7
- junk_deleted: 111
- kills: 155
- loot_granted: 374
- loot_offered: 386
- metres_straight: 29860.45690143749
- metres_walked: 29860.45690143821
- objective_attempts: 78
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- quests_completed: 44
- rest_heals: 48
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 54, 'Terrain': 1, 'ZoneChange': 1, 'ZoneMap': 2, 'untagged': 3}
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 16278
- taxi_gate_other_world: 1
- taxi_no_margin: 24
- taxi_no_no_node_near_target: 63
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 68
- taxi_notes: 80
- teleports: 4
- time_combat_s: 3162
- time_dialog_s: 29
- time_housekeeping_s: 28
- time_loot_s: 131
- time_overhead_s: 85
- time_pump_s: 6934
- time_recover_s: 225
- time_stuck_s: 310
- time_travel_s: 3122
- time_using_s: 275
- travel_calls: 158
- turn_in_room_made: 0
- units_credited: 92
- units_missed: 6
- vacuums: 161
- xp_gm: 99820
- xp_kill: 104132
- xp_kill_events: 180
- xp_other: 4307
- xp_quest: 133202
- xp_rest_bonus: 0
- zone_changes: 71
