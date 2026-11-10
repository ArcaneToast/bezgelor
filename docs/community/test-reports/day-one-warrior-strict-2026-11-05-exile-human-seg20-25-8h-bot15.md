# Day one: warrior (Exile), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 25: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `829bc8d5` |
| Race | human |
| Start | veteran |
| Segment | levels 20 to 25: A segment of a lane: the character was created at level 20 by a test command and placed at the start point, and was levelled to level 25. The levels before it were not played in this run. |
| Result | reached_target, level 25 of 25 |
| Runtime | 14551.0 s (budget 28800 s) |
| Quests | 53 completed of 60 attempted |
| Deaths | 24 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.7 |
| 21 | 2070.1 |
| 22 | 3788.1 |
| 23 | 5783.8 |
| 24 | 11086.8 |
| 25 | 14550.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5026 | Last Man Standing | 23 | completed | 20.8 | 62.6 | 41.8 |
| 5027 | No Beer, No Business | 23 | completed | 63.2 | 139.0 | 75.7 |
| 5260 | Immediate Report | 23 | completed | 139.6 | 172.8 | 33.2 |
| 5263 | The Emissary | 23 | completed | 175.8 | 316.6 | 140.8 |
| 5070 | The Black Hoods | 23 | completed | 317.4 | 399.6 | 82.3 |
| 5315 | Freedom at Snowshadow | 23 | completed | 400.3 | 438.2 | 37.9 |
| 5074 | Bug Sweep | 23 | completed | 439.1 | 563.0 | 123.9 |
| 5288 | A Box of Stogies | 23 | completed | 564.8 | 605.6 | 40.8 |
| 10112 | Expedition: Evil from the Ether! | 23 | completed | 616.7 | 637.1 | 20.4 |
| 10114 | Expedition: Evil from the Ether! | 23 | accepted | 637.6 |  |  |
| 9140 | The Eye of Hydris | 22 | completed | 640.7 | 650.0 | 9.4 |
| 5256 | Runok's in the Red | 23 | completed | 651.3 | 759.8 | 108.5 |
| 5257 | You Can Run... | 23 | completed | 760.4 | 829.5 | 69.1 |
| 5258 | ... But You Can't Hide | 23 | completed | 830.2 | 1060.1 | 229.9 |
| 5075 | Spy Hunter | 23 | completed | 1071.7 | 1168.3 | 96.6 |
| 5028 | Butchering for the Butcher | 23 | completed | 1172.5 | 1537.7 | 365.3 |
| 5134 | Smuggler Shakedown | 23 | completed | 1566.1 | 1680.6 | 114.6 |
| 5078 | Breaking and Entering | 23 | accepted | 1695.9 |  |  |
| 5029 | Raxen's Riders | 23 | completed | 1715.6 | 1717.7 | 2.0 |
| 5038 | Take Me To Your Leader | 23 | completed | 1718.3 | 1776.2 | 57.9 |
| 5039 | Sentinels | 23 | completed | 1778.0 | 2095.1 | 317.1 |
| 5304 | Distress Call | 23 | completed | 2097.3 | 2099.8 | 2.5 |
| 5040 | Brain Dump | 23 | completed | 2100.9 | 2283.9 | 183.0 |
| 5162 | Where There's Smoke... | 23 | completed | 2286.6 | 2403.3 | 116.8 |
| 5044 | To the Botcave! | 23 | completed | 2443.4 | 2593.1 | 149.7 |
| 5045 | The Dominion Did It | 23 | completed | 2593.7 | 3225.8 | 632.1 |
| 5251 | Mathematically Speaking | 23 | completed | 3243.2 | 3583.4 | 340.2 |
| 5054 | Peculiar Flora | 23 | completed | 3626.9 | 3848.4 | 221.5 |
| 5056 | Obligatory Volunteers | 23 | completed | 3849.2 | 3929.4 | 80.2 |
| 5057 | Some Testing Required | 23 | completed | 3930.0 | 3948.2 | 18.2 |
| 5058 | Be Off to Thermock Hold | 23 | completed | 3949.2 | 3950.4 | 1.2 |
| 5669 | Convoy to Wigwalli | 25 | completed | 3996.7 | 3997.9 | 1.3 |
| 5570 | Missing Migisi | 25 | completed | 3998.6 | 4009.6 | 11.0 |
| 5572 | Charting the Course | 25 | completed | 4010.2 | 4019.3 | 9.1 |
| 5574 | In the Bosun's Brig | 25 | completed | 4020.0 | 4081.4 | 61.4 |
| 5578 | Portside of Starboard | 25 | completed | 4082.4 | 4287.0 | 204.6 |
| 5576 | Redmoon's Reekage | 25 | accepted | 4287.9 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 4312.7 | 4790.6 | 477.9 |
| 5529 | Priorities | 25 | completed | 4801.5 | 4847.2 | 45.7 |
| 5530 | No Man Left For Dead | 25 | completed | 4847.9 | 4927.3 | 79.4 |
| 5531 | Extra Crispy | 25 | completed | 4928.0 | 5238.1 | 310.1 |
| 5532 | If You Can't Beat Them, Blow Them Up | 25 | completed | 5238.7 | 5597.2 | 358.5 |
| 5699 | Mutagenocide | 25 | accepted | 5597.9 |  |  |
| 7331 | A Real Fixer-Upper | 25 | completed | 7160.2 | 7525.3 | 365.1 |
| 5533 | The Dead Walking | 25 | completed | 7526.0 | 7950.6 | 424.6 |
| 5534 | Four Deadly Sins | 25 | completed | 7951.3 | 8549.5 | 598.2 |
| 5536 | Walking on Eggshells | 25 | completed | 8554.5 | 8646.6 | 92.1 |
| 8806 | An All-Consuming Passion | 25 | accepted | 8603.4 |  |  |
| 8811 | The Squirg and I | 25 | completed | 9267.5 | 9921.3 | 653.8 |
| 5706 | For Science | 25 | completed | 9988.3 | 10011.4 | 23.1 |
| 5689 | Datachrons of the Departed | 25 | completed | 10012.0 | 10447.0 | 435.0 |
| 5707 | Mutually Assured Destruction | 25 | completed | 10447.7 | 10518.3 | 70.5 |
| 5655 | Here They Come | 25 | accepted | 10534.4 |  |  |
| 5535 | Road Kill | 25 | completed | 10581.6 | 10896.6 | 314.9 |
| 5705 | Critical Condition | 25 | completed | 10937.7 | 11242.2 | 304.4 |
| 5586 | Deep Sea Diving | 25 | completed | 11292.2 | 12317.1 | 1024.9 |
| 5587 | Blood Moonshine | 25 | completed | 12317.8 | 13067.7 | 749.9 |
| 9212 | Wigwalli Treasure | 25 | accepted | 13072.7 |  |  |
| 10591 | Redmoon Recon | 25 | completed | 13079.9 | 14405.2 | 1325.3 |
| 5544 | The Complete Guest List | 25 | completed | 14449.0 | 14550.4 | 101.4 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 10112  | a creature the quest needs has no spawn in the world data | no spawn of [70993] ("Go to Zarkhov's Shade") in world 3404 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10114  | a creature the quest needs has no spawn in the world data | no spawn of [32326] ("Axiom") in world 3404 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10114 Expedition: Evil from the Ether! | the objective didn't advance in three tries | activate [32326]; objective text: "Explore the Zarkhov's Shade"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| event_objective | 3 | 5078  | a public event objective (CompleteEvent) | CompleteEvent 100: public event objective | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5078 Breaking and Entering | the objective didn't advance in three tries | {:event, 100}; objective text: "Defend against ICI Snowshadow attackers"; progress 0/1 after 3 attempts (0 s last) | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| no_live_target | 1 | 5045  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [19873] near their spawns in world 51 |  |
| objective_stuck | 1 | 5576 Redmoon's Reekage | the objective didn't advance in three tries | {:spell, 30832, []}; objective text: "Use Migisi's stinkbombs on Redmoon Marauders"; progress 0/10 after 3 attempts (10 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 5699 Mutagenocide | the objective didn't advance in three tries | kill [24745, 61919]; objective text: "Kill $m(creature=24745)"; progress 200/1000 after 3 attempts (31 s last) |  |
| objective_stuck | 1 | 5536 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8806 An All-Consuming Passion | the objective didn't advance in three tries | activate [56731]; objective text: "Lure the $(creature=46429) to $(creature=46440)"; progress 0/1 after 3 attempts (0 s last) |  |
| event_objective | 3 | 5655  | a public event objective (CompleteEvent) | CompleteEvent 163: public event objective | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5655 Here They Come | the objective didn't advance in three tries | {:event, 163}; objective text: "Ignite 2nd Signal Flare and repel Zombies"; progress 0/1 after 3 attempts (0 s last) | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| unsupported_objective | 1 | 9212 Wigwalli Treasure | an objective type nothing drives | {:unsupported, "CollectItem 27373 without a TargetGroup (gathering, salvage or crafting)"}; objective text: "Find a Wigwalli Buried Shiny"; progress 0/1 after 1 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 2
- action_set_in_combat: 8
- action_set_updates: 6
- activations: 165
- amps_taken: 22
- attackers_cleared: 104
- bags_equipped: 0
- bags_full: 35
- cast_refused_0x33: 77
- cast_refused_0xD: 186
- cast_refused_0xF: 256
- casts: 9722
- client_packets_received: 473483
- combat_log_entries: 43089
- creatures_avoided: 6
- csi_answered: 11
- deaths: 24
- equipped_upgrades: 17
- fight_notes: 40
- fight_seconds: 6293
- fight_secs_died: 327
- fight_secs_futile: 1481
- fight_secs_killed: 3585
- fight_secs_timeout: 900
- fights_died: 16
- fights_futile: 73
- fights_killed: 214
- fights_timeout: 15
- fights_unfinished: 104
- gm_commands: 12
- group_quests_skipped: 16
- holocrypt_wakes: 19
- items_discarded: 126
- items_sold: 78
- junk_deleted: 103
- kills: 214
- loot_granted: 622
- loot_offered: 644
- metres_straight: 54004.29383424954
- metres_walked: 53665.665742521465
- move_corrections: 1
- objective_attempts: 159
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 370
- quest_abilities_granted: 24
- quest_abilities_removed: 1
- quest_ability_casts: 16
- quests_completed: 53
- repairs: 5
- retreats: 3
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 10, 'Challenge': 57, 'MoveCheck': 2, 'ZoneChange': 21, 'untagged': 3}
- side_content_checks: 1
- side_content_foreign_world: 1
- spell_cast_notes: 11
- spells_started: 49854
- taxi_gate_other_world: 1
- taxi_no_margin: 1
- taxi_no_no_node_near_target: 101
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 178
- taxi_notes: 80
- teleports: 20
- time_combat_s: 6470
- time_dialog_s: 42
- time_housekeeping_s: 55
- time_loot_s: 187
- time_overhead_s: 703
- time_pump_s: 14223
- time_recover_s: 1031
- time_stuck_s: 2769
- time_travel_s: 5613
- time_using_s: 449
- travel_calls: 283
- turn_in_room_made: 0
- units_credited: 177
- units_missed: 4
- vacuums: 222
- xp_gm: 339240
- xp_kill: 324760
- xp_kill_events: 274
- xp_other: 14339
- xp_quest: 256920
- xp_rest_bonus: 0
- zone_changes: 162
