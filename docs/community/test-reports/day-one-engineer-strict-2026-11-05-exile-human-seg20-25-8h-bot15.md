# Day one: engineer (Exile), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 25: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `829bc8d5` |
| Race | human |
| Start | veteran |
| Segment | levels 20 to 25: A segment of a lane: the character was created at level 20 by a test command and placed at the start point, and was levelled to level 25. The levels before it were not played in this run. |
| Result | reached_target, level 25 of 25 |
| Runtime | 12191.0 s (budget 28800 s) |
| Quests | 50 completed of 56 attempted |
| Deaths | 14 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.7 |
| 21 | 1938.0 |
| 22 | 3526.6 |
| 23 | 5371.7 |
| 24 | 8811.3 |
| 25 | 12190.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5026 | Last Man Standing | 23 | completed | 22.5 | 64.6 | 42.1 |
| 5027 | No Beer, No Business | 23 | completed | 65.3 | 143.6 | 78.3 |
| 5260 | Immediate Report | 23 | completed | 144.2 | 176.7 | 32.5 |
| 5263 | The Emissary | 23 | completed | 179.5 | 342.2 | 162.7 |
| 5070 | The Black Hoods | 23 | completed | 343.1 | 425.2 | 82.2 |
| 5315 | Freedom at Snowshadow | 23 | completed | 425.9 | 492.5 | 66.6 |
| 5074 | Bug Sweep | 23 | completed | 493.4 | 678.1 | 184.7 |
| 5288 | A Box of Stogies | 23 | completed | 679.8 | 720.7 | 40.8 |
| 10112 | Expedition: Evil from the Ether! | 23 | completed | 731.7 | 752.1 | 20.4 |
| 10114 | Expedition: Evil from the Ether! | 23 | accepted | 752.7 |  |  |
| 9140 | The Eye of Hydris | 22 | completed | 755.7 | 764.9 | 9.3 |
| 5256 | Runok's in the Red | 23 | completed | 766.2 | 832.1 | 66.0 |
| 5257 | You Can Run... | 23 | completed | 832.8 | 901.9 | 69.1 |
| 5258 | ... But You Can't Hide | 23 | completed | 902.5 | 946.9 | 44.4 |
| 5075 | Spy Hunter | 23 | completed | 958.5 | 1073.1 | 114.6 |
| 5028 | Butchering for the Butcher | 23 | completed | 1077.4 | 1430.2 | 352.7 |
| 5134 | Smuggler Shakedown | 23 | completed | 1458.2 | 1572.6 | 114.5 |
| 5078 | Breaking and Entering | 23 | accepted | 1587.9 |  |  |
| 5029 | Raxen's Riders | 23 | completed | 1682.9 | 1684.9 | 2.0 |
| 5038 | Take Me To Your Leader | 23 | completed | 1685.5 | 1743.4 | 57.9 |
| 5039 | Sentinels | 23 | completed | 1745.2 | 2173.9 | 428.7 |
| 5040 | Brain Dump | 23 | completed | 2175.4 | 2329.3 | 153.9 |
| 5304 | Distress Call | 23 | completed | 2332.4 | 2333.8 | 1.4 |
| 5162 | Where There's Smoke... | 23 | completed | 2336.0 | 2424.1 | 88.2 |
| 5044 | To the Botcave! | 23 | completed | 2464.2 | 2727.4 | 263.2 |
| 5045 | The Dominion Did It | 23 | completed | 2728.3 | 3320.6 | 592.3 |
| 5251 | Mathematically Speaking | 23 | completed | 3336.5 | 3696.6 | 360.1 |
| 5054 | Peculiar Flora | 23 | completed | 3740.2 | 3967.9 | 227.7 |
| 5056 | Obligatory Volunteers | 23 | completed | 3968.6 | 4040.0 | 71.5 |
| 5057 | Some Testing Required | 23 | completed | 4040.7 | 4058.8 | 18.2 |
| 5058 | Be Off to Thermock Hold | 23 | completed | 4059.8 | 4061.0 | 1.2 |
| 5669 | Convoy to Wigwalli | 25 | completed | 4107.3 | 4108.4 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 4109.1 | 4120.1 | 11.0 |
| 5572 | Charting the Course | 25 | completed | 4120.8 | 4129.8 | 9.0 |
| 5574 | In the Bosun's Brig | 25 | completed | 4130.4 | 4185.8 | 55.4 |
| 5578 | Portside of Starboard | 25 | completed | 4186.8 | 4392.1 | 205.3 |
| 5576 | Redmoon's Reekage | 25 | accepted | 4393.1 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 4417.9 | 4820.3 | 402.4 |
| 5705 | Critical Condition | 25 | completed | 4841.3 | 5152.6 | 311.3 |
| 5706 | For Science | 25 | completed | 5153.3 | 5176.3 | 23.0 |
| 5533 | The Dead Walking | 25 | completed | 5182.3 | 5686.3 | 503.9 |
| 5534 | Four Deadly Sins | 25 | completed | 5686.9 | 6018.1 | 331.2 |
| 5530 | No Man Left For Dead | 25 | completed | 6024.5 | 6104.4 | 79.9 |
| 5531 | Extra Crispy | 25 | completed | 6105.1 | 6535.9 | 430.8 |
| 5532 | If You Can't Beat Them, Blow Them Up | 25 | completed | 6536.6 | 6981.3 | 444.7 |
| 5699 | Mutagenocide | 25 | completed | 6982.0 | 7747.6 | 765.6 |
| 5536 | Walking on Eggshells | 25 | completed | 7749.2 | 7841.4 | 92.3 |
| 8806 | An All-Consuming Passion | 25 | accepted | 7798.1 |  |  |
| 7331 | A Real Fixer-Upper | 25 | completed | 8439.7 | 8931.9 | 492.2 |
| 5689 | Datachrons of the Departed | 25 | completed | 8939.0 | 9429.7 | 490.7 |
| 5707 | Mutually Assured Destruction | 25 | completed | 9430.4 | 9537.8 | 107.4 |
| 5655 | Here They Come | 25 | accepted | 9538.5 |  |  |
| 8811 | The Squirg and I | 25 | completed | 9581.4 | 10351.2 | 769.7 |
| 5535 | Road Kill | 25 | completed | 10377.0 | 10829.5 | 452.5 |
| 5586 | Deep Sea Diving | 25 | completed | 10873.6 | 11537.4 | 663.9 |
| 5587 | Blood Moonshine | 25 | accepted | 11538.1 |  |  |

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

- action_set_in_combat: 2
- action_set_updates: 5
- activations: 149
- amps_taken: 21
- attackers_cleared: 113
- bags_equipped: 0
- bags_full: 26
- cast_refused_0x33: 42
- cast_refused_0xD: 506
- cast_refused_0xF: 2
- casts: 5264
- client_packets_received: 555785
- combat_log_entries: 44212
- creatures_avoided: 2
- csi_answered: 11
- deaths: 14
- equipped_upgrades: 19
- fight_notes: 23
- fight_seconds: 5311
- fight_secs_died: 141
- fight_secs_futile: 20
- fight_secs_killed: 4430
- fight_secs_timeout: 720
- fights_died: 9
- fights_futile: 2
- fights_killed: 237
- fights_timeout: 12
- fights_unfinished: 23
- gm_commands: 12
- group_quests_skipped: 16
- holocrypt_wakes: 12
- items_discarded: 99
- items_sold: 102
- junk_deleted: 83
- kills: 237
- loot_granted: 608
- loot_offered: 627
- metres_straight: 46443.72117821595
- metres_walked: 46418.56360972375
- objective_attempts: 144
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 4
- quest_abilities_granted: 18
- quest_abilities_removed: 1
- quest_ability_casts: 17
- quests_completed: 50
- repairs: 3
- retreats: 2
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 41, 'MoveCheck': 2, 'ZoneChange': 14, 'untagged': 3}
- side_content_checks: 1
- side_content_foreign_world: 1
- spell_cast_notes: 12
- spells_started: 56164
- taxi_gate_other_world: 1
- taxi_no_margin: 1
- taxi_no_no_node_near_target: 70
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 173
- taxi_notes: 80
- teleports: 18
- time_combat_s: 5457
- time_dialog_s: 41
- time_housekeeping_s: 40
- time_loot_s: 206
- time_overhead_s: 371
- time_pump_s: 11861
- time_recover_s: 807
- time_stuck_s: 961
- time_travel_s: 4875
- time_using_s: 393
- travel_calls: 247
- turn_in_room_made: 0
- units_credited: 159
- units_missed: 5
- vacuums: 242
- xp_gm: 339240
- xp_kill: 356927
- xp_kill_events: 256
- xp_other: 11261
- xp_quest: 238456
- xp_rest_bonus: 0
- zone_changes: 140
