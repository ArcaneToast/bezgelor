# Day one: spellslinger (Exile), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 25: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `829bc8d5` |
| Race | human |
| Start | veteran |
| Segment | levels 20 to 25: A segment of a lane: the character was created at level 20 by a test command and placed at the start point, and was levelled to level 25. The levels before it were not played in this run. |
| Result | reached_target, level 25 of 25 |
| Runtime | 16444.9 s (budget 28800 s) |
| Quests | 52 completed of 59 attempted |
| Deaths | 27 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.0 |
| 21 | 2338.4 |
| 22 | 4646.7 |
| 23 | 7255.0 |
| 24 | 12774.6 |
| 25 | 16444.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5026 | Last Man Standing | 23 | completed | 15.1 | 56.7 | 41.6 |
| 5027 | No Beer, No Business | 23 | completed | 57.4 | 138.4 | 81.0 |
| 5260 | Immediate Report | 23 | completed | 139.1 | 171.1 | 32.1 |
| 5263 | The Emissary | 23 | completed | 174.0 | 299.4 | 125.5 |
| 5070 | The Black Hoods | 23 | completed | 300.3 | 479.9 | 179.5 |
| 5315 | Freedom at Snowshadow | 23 | completed | 480.6 | 502.1 | 21.5 |
| 5074 | Bug Sweep | 23 | completed | 503.0 | 596.1 | 93.1 |
| 5288 | A Box of Stogies | 23 | completed | 597.9 | 638.7 | 40.9 |
| 10112 | Expedition: Evil from the Ether! | 23 | completed | 649.8 | 670.2 | 20.3 |
| 10114 | Expedition: Evil from the Ether! | 23 | accepted | 670.7 |  |  |
| 9140 | The Eye of Hydris | 22 | completed | 673.7 | 683.0 | 9.3 |
| 5256 | Runok's in the Red | 23 | completed | 684.2 | 827.8 | 143.6 |
| 5257 | You Can Run... | 23 | completed | 828.5 | 897.5 | 69.0 |
| 5258 | ... But You Can't Hide | 23 | completed | 898.2 | 945.9 | 47.7 |
| 5075 | Spy Hunter | 23 | completed | 957.6 | 1108.6 | 151.0 |
| 5028 | Butchering for the Butcher | 23 | completed | 1132.2 | 1785.3 | 653.1 |
| 5134 | Smuggler Shakedown | 23 | completed | 1813.7 | 1928.3 | 114.5 |
| 5078 | Breaking and Entering | 23 | accepted | 1943.6 |  |  |
| 5029 | Raxen's Riders | 23 | completed | 2084.7 | 2086.7 | 2.0 |
| 5038 | Take Me To Your Leader | 23 | completed | 2087.3 | 2144.5 | 57.2 |
| 5039 | Sentinels | 23 | completed | 2145.2 | 2638.7 | 493.5 |
| 5304 | Distress Call | 23 | completed | 2640.2 | 2642.4 | 2.2 |
| 5040 | Brain Dump | 23 | completed | 2644.0 | 2900.5 | 256.6 |
| 5162 | Where There's Smoke... | 23 | completed | 2903.7 | 3001.0 | 97.3 |
| 5044 | To the Botcave! | 23 | completed | 3040.3 | 3357.0 | 316.7 |
| 5045 | The Dominion Did It | 23 | completed | 3358.0 | 4254.0 | 895.9 |
| 5251 | Mathematically Speaking | 23 | completed | 4270.2 | 4815.3 | 545.1 |
| 5054 | Peculiar Flora | 23 | completed | 4858.7 | 5134.3 | 275.6 |
| 5056 | Obligatory Volunteers | 23 | completed | 5135.0 | 5233.5 | 98.5 |
| 5057 | Some Testing Required | 23 | completed | 5234.1 | 5252.4 | 18.3 |
| 5058 | Be Off to Thermock Hold | 23 | completed | 5253.2 | 5254.4 | 1.2 |
| 5669 | Convoy to Wigwalli | 25 | completed | 5300.7 | 5301.9 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 5302.5 | 5313.5 | 11.0 |
| 5572 | Charting the Course | 25 | completed | 5314.2 | 5323.2 | 9.1 |
| 5574 | In the Bosun's Brig | 25 | completed | 5323.9 | 5394.2 | 70.3 |
| 5578 | Portside of Starboard | 25 | completed | 5395.0 | 5604.6 | 209.6 |
| 5576 | Redmoon's Reekage | 25 | accepted | 5605.5 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 5630.3 | 6080.8 | 450.5 |
| 5529 | Priorities | 25 | completed | 6091.7 | 6143.0 | 51.4 |
| 5530 | No Man Left For Dead | 25 | completed | 6143.7 | 6223.2 | 79.5 |
| 5531 | Extra Crispy | 25 | completed | 6223.9 | 6671.8 | 447.9 |
| 5532 | If You Can't Beat Them, Blow Them Up | 25 | completed | 6672.5 | 7255.0 | 582.5 |
| 5699 | Mutagenocide | 25 | completed | 7255.9 | 8769.0 | 1513.1 |
| 5536 | Walking on Eggshells | 25 | completed | 8769.6 | 8861.8 | 92.2 |
| 8806 | An All-Consuming Passion | 25 | accepted | 8818.5 |  |  |
| 7331 | A Real Fixer-Upper | 25 | completed | 9535.8 | 10087.5 | 551.7 |
| 5533 | The Dead Walking | 25 | completed | 10088.2 | 10775.9 | 687.7 |
| 5534 | Four Deadly Sins | 25 | completed | 10776.6 | 11293.7 | 517.1 |
| 5706 | For Science | 25 | completed | 11304.2 | 11402.1 | 97.9 |
| 5689 | Datachrons of the Departed | 25 | completed | 11402.9 | 11745.1 | 342.2 |
| 5707 | Mutually Assured Destruction | 25 | completed | 11746.8 | 11861.3 | 114.5 |
| 5655 | Here They Come | 25 | accepted | 11862.2 |  |  |
| 8811 | The Squirg and I | 25 | completed | 11905.6 | 12526.0 | 620.5 |
| 5535 | Road Kill | 25 | completed | 12552.0 | 13043.9 | 491.9 |
| 5705 | Critical Condition | 25 | completed | 13081.1 | 13586.3 | 505.1 |
| 5586 | Deep Sea Diving | 25 | completed | 13635.9 | 14368.0 | 732.1 |
| 5587 | Blood Moonshine | 25 | completed | 14369.2 | 15837.8 | 1468.6 |
| 9212 | Wigwalli Treasure | 25 | accepted | 15842.4 |  |  |
| 10591 | Redmoon Recon | 25 | accepted | 15849.6 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 10112  | a creature the quest needs has no spawn in the world data | no spawn of [70993] ("Go to Zarkhov's Shade") in world 3404 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10114  | a creature the quest needs has no spawn in the world data | no spawn of [32326] ("Axiom") in world 3404 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10114 Expedition: Evil from the Ether! | the objective didn't advance in three tries | activate [32326]; objective text: "Explore the Zarkhov's Shade"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| event_objective | 3 | 5078  | a public event objective (CompleteEvent) | CompleteEvent 100: public event objective | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5078 Breaking and Entering | the objective didn't advance in three tries | {:event, 100}; objective text: "Defend against ICI Snowshadow attackers"; progress 0/1 after 3 attempts (0 s last) | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5576 Redmoon's Reekage | the objective didn't advance in three tries | {:spell, 30832, []}; objective text: "Use Migisi's stinkbombs on Redmoon Marauders"; progress 0/10 after 3 attempts (10 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 5536 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8806 An All-Consuming Passion | the objective didn't advance in three tries | activate [56731]; objective text: "Lure the $(creature=46429) to $(creature=46440)"; progress 0/1 after 3 attempts (0 s last) |  |
| event_objective | 3 | 5655  | a public event objective (CompleteEvent) | CompleteEvent 163: public event objective | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5655 Here They Come | the objective didn't advance in three tries | {:event, 163}; objective text: "Ignite 2nd Signal Flare and repel Zombies"; progress 0/1 after 3 attempts (0 s last) | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| unsupported_objective | 1 | 9212 Wigwalli Treasure | an objective type nothing drives | {:unsupported, "CollectItem 27373 without a TargetGroup (gathering, salvage or crafting)"}; objective text: "Find a Wigwalli Buried Shiny"; progress 0/1 after 1 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 1
- action_set_updates: 6
- activations: 162
- amps_taken: 22
- attackers_cleared: 104
- bags_equipped: 0
- bags_full: 27
- cast_refused_0xA7: 9
- cast_refused_0xF: 389
- casts: 6946
- client_packets_received: 599159
- combat_log_entries: 53928
- creatures_avoided: 3
- csi_answered: 11
- deaths: 27
- equipped_upgrades: 19
- fight_notes: 40
- fight_seconds: 8554
- fight_secs_died: 440
- fight_secs_futile: 20
- fight_secs_killed: 6114
- fight_secs_timeout: 1980
- fights_died: 18
- fights_futile: 2
- fights_killed: 230
- fights_timeout: 33
- fights_unfinished: 53
- gm_commands: 12
- group_quests_skipped: 16
- heals_cast: 408
- holocrypt_wakes: 25
- items_discarded: 81
- items_sold: 108
- junk_deleted: 76
- kills: 230
- loot_granted: 549
- loot_offered: 559
- metres_straight: 49881.501735659025
- metres_walked: 49709.463748592774
- move_corrections: 1
- objective_attempts: 165
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 6
- quest_abilities_granted: 30
- quest_abilities_removed: 1
- quest_ability_awaited: 1
- quest_ability_casts: 18
- quests_completed: 52
- repair_not_reached: 1
- repairs: 6
- rest_heals: 73
- retreats: 2
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 54, 'MoveCheck': 4, 'ZoneChange': 25, 'untagged': 2}
- side_content_checks: 1
- side_content_foreign_world: 1
- spell_cast_notes: 13
- spells_started: 70406
- taxi_gate_other_world: 1
- taxi_no_margin: 1
- taxi_no_no_node_near_target: 101
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 165
- taxi_notes: 80
- teleports: 23
- time_combat_s: 8725
- time_dialog_s: 39
- time_housekeeping_s: 41
- time_loot_s: 195
- time_overhead_s: 333
- time_pump_s: 16052
- time_recover_s: 1416
- time_stuck_s: 1467
- time_travel_s: 5242
- time_using_s: 455
- travel_calls: 270
- turn_in_room_made: 0
- units_credited: 170
- units_missed: 4
- vacuums: 238
- xp_gm: 339240
- xp_kill: 332456
- xp_kill_events: 240
- xp_other: 14156
- xp_quest: 250765
- xp_rest_bonus: 0
- zone_changes: 185
