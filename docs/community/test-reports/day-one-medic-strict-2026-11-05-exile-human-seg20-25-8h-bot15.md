# Day one: medic (Exile), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 25: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `829bc8d5` |
| Race | human |
| Start | veteran |
| Segment | levels 20 to 25: A segment of a lane: the character was created at level 20 by a test command and placed at the start point, and was levelled to level 25. The levels before it were not played in this run. |
| Result | reached_target, level 25 of 25 |
| Runtime | 14941.6 s (budget 28800 s) |
| Quests | 50 completed of 56 attempted |
| Deaths | 15 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.5 |
| 21 | 2496.7 |
| 22 | 4246.0 |
| 23 | 6936.9 |
| 24 | 11290.6 |
| 25 | 14940.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5026 | Last Man Standing | 23 | completed | 21.7 | 63.6 | 42.0 |
| 5027 | No Beer, No Business | 23 | completed | 64.3 | 146.4 | 82.1 |
| 5260 | Immediate Report | 23 | completed | 147.2 | 180.1 | 32.9 |
| 5263 | The Emissary | 23 | completed | 183.4 | 338.8 | 155.4 |
| 5070 | The Black Hoods | 23 | completed | 339.6 | 506.7 | 167.1 |
| 5315 | Freedom at Snowshadow | 23 | completed | 507.3 | 577.1 | 69.8 |
| 5074 | Bug Sweep | 23 | completed | 578.0 | 788.9 | 211.0 |
| 5288 | A Box of Stogies | 23 | completed | 790.7 | 831.6 | 40.9 |
| 10112 | Expedition: Evil from the Ether! | 23 | completed | 842.7 | 863.1 | 20.4 |
| 10114 | Expedition: Evil from the Ether! | 23 | accepted | 863.7 |  |  |
| 9140 | The Eye of Hydris | 22 | completed | 866.7 | 876.0 | 9.3 |
| 5256 | Runok's in the Red | 23 | completed | 877.3 | 962.3 | 85.1 |
| 5257 | You Can Run... | 23 | completed | 963.0 | 1032.2 | 69.2 |
| 5258 | ... But You Can't Hide | 23 | completed | 1032.9 | 1095.0 | 62.1 |
| 5075 | Spy Hunter | 23 | completed | 1106.7 | 1266.3 | 159.6 |
| 5028 | Butchering for the Butcher | 23 | completed | 1270.6 | 1985.7 | 715.1 |
| 5134 | Smuggler Shakedown | 23 | completed | 2014.0 | 2128.4 | 114.5 |
| 5078 | Breaking and Entering | 23 | accepted | 2143.7 |  |  |
| 5029 | Raxen's Riders | 23 | completed | 2247.6 | 2249.5 | 2.0 |
| 5038 | Take Me To Your Leader | 23 | completed | 2250.2 | 2308.1 | 57.9 |
| 5039 | Sentinels | 23 | completed | 2309.8 | 2734.8 | 425.0 |
| 5304 | Distress Call | 23 | completed | 2736.0 | 2737.7 | 1.7 |
| 5162 | Where There's Smoke... | 23 | completed | 2740.2 | 2850.2 | 110.1 |
| 5040 | Brain Dump | 23 | completed | 2852.5 | 3056.8 | 204.3 |
| 5044 | To the Botcave! | 23 | completed | 3097.8 | 3302.9 | 205.0 |
| 5045 | The Dominion Did It | 23 | completed | 3303.5 | 4045.5 | 741.9 |
| 5251 | Mathematically Speaking | 23 | completed | 4061.4 | 4495.3 | 433.9 |
| 5054 | Peculiar Flora | 23 | completed | 4538.9 | 4812.2 | 273.3 |
| 5056 | Obligatory Volunteers | 23 | completed | 4812.9 | 4888.1 | 75.2 |
| 5057 | Some Testing Required | 23 | completed | 4888.7 | 4906.9 | 18.2 |
| 5058 | Be Off to Thermock Hold | 23 | completed | 4907.7 | 4908.9 | 1.2 |
| 5669 | Convoy to Wigwalli | 25 | completed | 4955.1 | 4956.3 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 4957.0 | 4967.9 | 11.0 |
| 5572 | Charting the Course | 25 | completed | 4968.6 | 4977.6 | 9.0 |
| 5574 | In the Bosun's Brig | 25 | completed | 4978.3 | 5040.3 | 62.0 |
| 5578 | Portside of Starboard | 25 | completed | 5041.1 | 5256.5 | 215.4 |
| 5576 | Redmoon's Reekage | 25 | accepted | 5257.6 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 5301.5 | 5863.2 | 561.7 |
| 5705 | Critical Condition | 25 | completed | 5904.1 | 6273.3 | 369.3 |
| 5706 | For Science | 25 | completed | 6274.0 | 6297.0 | 23.1 |
| 5533 | The Dead Walking | 25 | completed | 6303.0 | 6936.9 | 633.9 |
| 5534 | Four Deadly Sins | 25 | completed | 6937.7 | 7427.4 | 489.6 |
| 5530 | No Man Left For Dead | 25 | completed | 7428.7 | 7508.6 | 79.9 |
| 5531 | Extra Crispy | 25 | completed | 7509.3 | 7897.6 | 388.3 |
| 5532 | If You Can't Beat Them, Blow Them Up | 25 | completed | 7898.3 | 8296.2 | 398.0 |
| 5699 | Mutagenocide | 25 | completed | 8297.0 | 9243.3 | 946.2 |
| 5536 | Walking on Eggshells | 25 | completed | 9244.0 | 9336.1 | 92.2 |
| 8806 | An All-Consuming Passion | 25 | accepted | 9292.8 |  |  |
| 7331 | A Real Fixer-Upper | 25 | completed | 9847.4 | 10890.9 | 1043.5 |
| 5689 | Datachrons of the Departed | 25 | completed | 10896.9 | 11880.5 | 983.6 |
| 5707 | Mutually Assured Destruction | 25 | completed | 11900.4 | 12025.4 | 124.9 |
| 5655 | Here They Come | 25 | accepted | 12042.5 |  |  |
| 8811 | The Squirg and I | 25 | completed | 12085.6 | 12628.3 | 542.7 |
| 5535 | Road Kill | 25 | completed | 12654.2 | 13260.7 | 606.6 |
| 5586 | Deep Sea Diving | 25 | completed | 13304.6 | 14033.6 | 729.0 |
| 5587 | Blood Moonshine | 25 | accepted | 14034.4 |  |  |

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

## Counters

- action_set_in_combat: 6
- action_set_updates: 6
- activations: 148
- amps_taken: 22
- attackers_cleared: 116
- bags_equipped: 0
- bags_full: 20
- cast_refused_0x33: 2192
- cast_refused_0xA7: 802
- cast_refused_0xD: 2159
- cast_refused_0xF: 2
- casts: 10355
- client_packets_received: 440592
- combat_log_entries: 42882
- creatures_avoided: 3
- csi_answered: 11
- deaths: 15
- equipped_upgrades: 16
- fight_notes: 40
- fight_seconds: 8496
- fight_secs_died: 135
- fight_secs_futile: 63
- fight_secs_killed: 6078
- fight_secs_timeout: 2220
- fights_died: 7
- fights_futile: 5
- fights_killed: 244
- fights_timeout: 37
- fights_unfinished: 49
- gm_commands: 12
- group_quests_skipped: 16
- heals_cast: 2176
- holocrypt_wakes: 12
- items_discarded: 83
- items_sold: 85
- junk_deleted: 72
- kills: 244
- loot_granted: 574
- loot_offered: 574
- metres_straight: 41464.46682690795
- metres_walked: 41464.46682691148
- objective_attempts: 151
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 3
- quest_abilities_granted: 17
- quest_abilities_removed: 1
- quest_ability_casts: 17
- quests_completed: 50
- repairs: 4
- rest_heals: 81
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 6, 'Challenge': 47, 'ZoneChange': 12, 'untagged': 3}
- side_content_checks: 1
- side_content_foreign_world: 1
- spell_cast_notes: 12
- spells_started: 56958
- taxi_gate_other_world: 1
- taxi_no_margin: 1
- taxi_no_no_node_near_target: 72
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 147
- taxi_notes: 80
- teleports: 20
- time_combat_s: 8657
- time_dialog_s: 39
- time_housekeeping_s: 35
- time_loot_s: 200
- time_overhead_s: 343
- time_pump_s: 14577
- time_recover_s: 928
- time_stuck_s: 1219
- time_travel_s: 4356
- time_using_s: 383
- travel_calls: 223
- turn_in_room_made: 0
- units_credited: 160
- units_missed: 5
- vacuums: 246
- xp_gm: 339240
- xp_kill: 345235
- xp_kill_events: 250
- xp_other: 12515
- xp_quest: 238456
- xp_rest_bonus: 0
- zone_changes: 129
