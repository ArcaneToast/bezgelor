# Day one: esper (Exile), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 25: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `829bc8d5` |
| Race | human |
| Start | veteran |
| Segment | levels 20 to 25: A segment of a lane: the character was created at level 20 by a test command and placed at the start point, and was levelled to level 25. The levels before it were not played in this run. |
| Result | reached_target, level 25 of 25 |
| Runtime | 15239.2 s (budget 28800 s) |
| Quests | 51 completed of 56 attempted |
| Deaths | 17 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.8 |
| 21 | 2519.9 |
| 22 | 4376.4 |
| 23 | 6787.2 |
| 24 | 11184.4 |
| 25 | 15238.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5026 | Last Man Standing | 23 | completed | 21.9 | 63.7 | 41.8 |
| 5027 | No Beer, No Business | 23 | completed | 64.3 | 145.2 | 80.9 |
| 5260 | Immediate Report | 23 | completed | 145.9 | 178.0 | 32.1 |
| 5263 | The Emissary | 23 | completed | 180.8 | 352.9 | 172.0 |
| 5070 | The Black Hoods | 23 | completed | 353.7 | 511.1 | 157.5 |
| 5315 | Freedom at Snowshadow | 23 | completed | 511.8 | 585.0 | 73.2 |
| 5074 | Bug Sweep | 23 | completed | 585.9 | 771.7 | 185.8 |
| 5288 | A Box of Stogies | 23 | completed | 773.4 | 814.3 | 40.9 |
| 10112 | Expedition: Evil from the Ether! | 23 | completed | 825.4 | 845.7 | 20.4 |
| 10114 | Expedition: Evil from the Ether! | 23 | accepted | 846.3 |  |  |
| 9140 | The Eye of Hydris | 22 | completed | 849.3 | 858.7 | 9.4 |
| 5256 | Runok's in the Red | 23 | completed | 859.9 | 950.1 | 90.2 |
| 5257 | You Can Run... | 23 | completed | 950.8 | 1019.8 | 69.1 |
| 5258 | ... But You Can't Hide | 23 | completed | 1020.5 | 1095.2 | 74.7 |
| 5075 | Spy Hunter | 23 | completed | 1106.8 | 1278.2 | 171.4 |
| 5028 | Butchering for the Butcher | 23 | completed | 1282.5 | 1796.1 | 513.6 |
| 5134 | Smuggler Shakedown | 23 | completed | 1824.6 | 1939.3 | 114.7 |
| 5078 | Breaking and Entering | 23 | accepted | 1954.5 |  |  |
| 5029 | Raxen's Riders | 23 | completed | 2066.3 | 2068.3 | 2.0 |
| 5038 | Take Me To Your Leader | 23 | completed | 2068.9 | 2126.8 | 57.9 |
| 5039 | Sentinels | 23 | completed | 2128.6 | 2671.8 | 543.2 |
| 5304 | Distress Call | 23 | completed | 2673.2 | 2674.4 | 1.2 |
| 5162 | Where There's Smoke... | 23 | completed | 2675.3 | 2766.7 | 91.4 |
| 5040 | Brain Dump | 23 | completed | 2769.0 | 2961.8 | 192.8 |
| 5044 | To the Botcave! | 23 | completed | 3002.9 | 3240.6 | 237.7 |
| 5045 | The Dominion Did It | 23 | completed | 3241.3 | 3958.9 | 717.7 |
| 5251 | Mathematically Speaking | 23 | completed | 3975.3 | 4427.3 | 452.0 |
| 5054 | Peculiar Flora | 23 | completed | 4470.7 | 4759.4 | 288.7 |
| 5056 | Obligatory Volunteers | 23 | completed | 4760.0 | 4844.4 | 84.4 |
| 5057 | Some Testing Required | 23 | completed | 4845.1 | 4863.3 | 18.2 |
| 5058 | Be Off to Thermock Hold | 23 | completed | 4864.1 | 4865.2 | 1.2 |
| 5669 | Convoy to Wigwalli | 25 | completed | 4911.5 | 4912.7 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 4913.3 | 4924.3 | 11.0 |
| 5572 | Charting the Course | 25 | completed | 4925.0 | 4934.1 | 9.1 |
| 5574 | In the Bosun's Brig | 25 | completed | 4934.7 | 4995.3 | 60.5 |
| 5578 | Portside of Starboard | 25 | completed | 4996.1 | 5213.1 | 217.0 |
| 5576 | Redmoon's Reekage | 25 | accepted | 5214.0 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 5257.8 | 5716.8 | 459.0 |
| 5705 | Critical Condition | 25 | completed | 5738.1 | 6170.2 | 432.1 |
| 5706 | For Science | 25 | completed | 6170.8 | 6193.9 | 23.1 |
| 5533 | The Dead Walking | 25 | completed | 6199.9 | 6805.1 | 605.2 |
| 5534 | Four Deadly Sins | 25 | completed | 6806.7 | 7269.7 | 463.0 |
| 5530 | No Man Left For Dead | 25 | completed | 7275.7 | 7355.7 | 80.0 |
| 5531 | Extra Crispy | 25 | completed | 7356.4 | 7712.8 | 356.4 |
| 5532 | If You Can't Beat Them, Blow Them Up | 25 | completed | 7713.7 | 8171.8 | 458.1 |
| 5699 | Mutagenocide | 25 | completed | 8172.5 | 9048.1 | 875.6 |
| 5536 | Walking on Eggshells | 25 | completed | 9048.8 | 9141.0 | 92.1 |
| 8806 | An All-Consuming Passion | 25 | accepted | 9097.7 |  |  |
| 7331 | A Real Fixer-Upper | 25 | completed | 10243.2 | 10697.7 | 454.5 |
| 5689 | Datachrons of the Departed | 25 | completed | 10703.7 | 11904.2 | 1200.5 |
| 5707 | Mutually Assured Destruction | 25 | completed | 11905.2 | 11976.0 | 70.8 |
| 5655 | Here They Come | 25 | accepted | 11992.6 |  |  |
| 8811 | The Squirg and I | 25 | completed | 12035.5 | 12843.9 | 808.4 |
| 5535 | Road Kill | 25 | completed | 12918.7 | 13372.7 | 454.0 |
| 5586 | Deep Sea Diving | 25 | completed | 13416.8 | 14163.2 | 746.5 |
| 5587 | Blood Moonshine | 25 | completed | 14164.0 | 15238.5 | 1074.5 |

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
| objective_stuck | 1 | 8806 An All-Consuming Passion | the objective didn't advance in three tries | activate [56731]; objective text: "Lure the $(creature=46429) to $(creature=46440)"; progress 0/1 after 3 attempts (205 s last) |  |
| event_objective | 3 | 5655  | a public event objective (CompleteEvent) | CompleteEvent 163: public event objective | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5655 Here They Come | the objective didn't advance in three tries | {:event, 163}; objective text: "Ignite 2nd Signal Flare and repel Zombies"; progress 0/1 after 3 attempts (0 s last) | [#95](https://github.com/jrimmer/bezgelor/issues/95) |

## Counters

- action_set_in_combat: 8
- action_set_updates: 6
- activations: 161
- amps_taken: 22
- attackers_cleared: 119
- bags_equipped: 0
- bags_full: 24
- cast_refused_0x33: 500
- cast_refused_0xB6: 777
- cast_refused_0xD: 43
- cast_refused_0xF: 2
- casts: 7773
- client_packets_received: 375898
- combat_log_entries: 33507
- creatures_avoided: 1
- csi_answered: 11
- deaths: 17
- equipped_upgrades: 21
- fight_notes: 40
- fight_seconds: 8124
- fight_secs_died: 9
- fight_secs_futile: 758
- fight_secs_killed: 5557
- fight_secs_timeout: 1800
- fights_died: 3
- fights_futile: 37
- fights_killed: 234
- fights_timeout: 30
- fights_unfinished: 70
- gm_commands: 12
- group_quests_skipped: 16
- heals_cast: 849
- holocrypt_wakes: 15
- items_discarded: 100
- items_sold: 87
- junk_deleted: 91
- kills: 234
- loot_granted: 561
- loot_offered: 564
- metres_straight: 45950.368593257
- metres_walked: 45950.368593260835
- objective_attempts: 151
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 3
- quest_abilities_granted: 22
- quest_abilities_removed: 1
- quest_ability_casts: 19
- quests_completed: 51
- repairs: 2
- rest_heals: 68
- retreats: 7
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 8, 'Challenge': 59, 'MoveCheck': 1, 'ZoneChange': 16, 'untagged': 3}
- shields_cast: 122
- side_content_checks: 1
- side_content_foreign_world: 1
- spell_cast_notes: 14
- spells_started: 39713
- taxi_gate_other_world: 1
- taxi_no_margin: 1
- taxi_no_no_node_near_target: 75
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 165
- taxi_notes: 80
- teleports: 20
- time_combat_s: 8278
- time_dialog_s: 38
- time_housekeeping_s: 39
- time_loot_s: 192
- time_overhead_s: 582
- time_pump_s: 14935
- time_recover_s: 876
- time_stuck_s: 1300
- time_travel_s: 4825
- time_using_s: 409
- travel_calls: 244
- turn_in_room_made: 0
- units_credited: 165
- units_missed: 15
- vacuums: 238
- xp_gm: 339240
- xp_kill: 344400
- xp_kill_events: 240
- xp_other: 11262
- xp_quest: 247688
- xp_rest_bonus: 0
- zone_changes: 139
