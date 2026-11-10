# Day one: spellslinger (Exile), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 30: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `5ff2d1a7` |
| Race | human |
| Start | veteran |
| Segment | levels 25 to 30: A segment of a lane: the character was created at level 25 by a test command and placed at the start point, and was levelled to level 30. The levels before it were not played in this run. |
| Result | reached_target, level 30 of 30 |
| Runtime | 22042.0 s (budget 28800 s) |
| Quests | 50 completed of 54 attempted |
| Deaths | 27 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.7 |
| 26 | 1614.3 |
| 27 | 5794.3 |
| 28 | 9668.3 |
| 29 | 12864.3 |
| 30 | 22041.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5823 | Into Augment Facility X426 | 28 | completed | 17.7 | 1092.8 | 1075.1 |
| 5934 | The Beckoning Hand  | 28 | completed | 1111.8 | 1112.4 | 0.6 |
| 5826 | The Fall of the Ascendancy | 28 | completed | 1127.6 | 1185.3 | 57.7 |
| 5825 | Destroying Corrupting Tools | 28 | completed | 1186.3 | 1371.6 | 185.3 |
| 5824 | Indoctrination Denied | 28 | completed | 1372.5 | 1614.3 | 241.9 |
| 5827 | Meeting with Metal Maw Prime | 28 | completed | 1615.1 | 1696.2 | 81.0 |
| 5932 | The Rending of Belle | 28 | completed | 1746.5 | 2010.9 | 264.4 |
| 8767 | Back to Thayd | 28 | completed | 2086.0 | 2091.4 | 5.4 |
| 8730 | Report to Walker's Landing | 29 | achieved | 2097.9 |  |  |
| 5838 | Exotic Furs | 26 | completed | 2104.5 | 2850.2 | 745.7 |
| 5840 | ZubbleBubble Trouble | 26 | completed | 2850.9 | 3977.0 | 1126.1 |
| 5839 | On The Rocks | 26 | completed | 3977.8 | 5186.4 | 1208.6 |
| 5849 | Changing of the Tides | 28 | completed | 5226.9 | 5318.5 | 91.6 |
| 5882 | Converted Casualties | 28 | completed | 5319.2 | 6450.1 | 1131.0 |
| 5850 | Leaking Propaganda | 28 | completed | 6450.8 | 6754.4 | 303.6 |
| 5851 | Unwavering Faith | 28 | completed | 6755.0 | 7032.3 | 277.3 |
| 5852 | Offerings from the Deep | 28 | completed | 7052.1 | 7178.5 | 126.4 |
| 5853 | The Calmwater Ritual | 28 | accepted | 7179.2 |  |  |
| 5832 | The Intern | 26 | completed | 7274.1 | 7279.4 | 5.2 |
| 5833 | Abduction Junction | 26 | completed | 7280.0 | 7882.3 | 602.3 |
| 5834 | Minimizing Losses | 26 | completed | 7883.0 | 9076.1 | 1193.1 |
| 5835 | Creative Marketing | 26 | completed | 9076.8 | 9457.4 | 380.6 |
| 6025 | Calculated Hostility | 26 | completed | 9458.0 | 10042.6 | 584.5 |
| 5836 | You're Fired! | 26 | completed | 10043.2 | 10095.7 | 52.5 |
| 5841 | Hostile Takeover | 26 | completed | 10106.2 | 10132.6 | 26.4 |
| 5945 | Glacial Relations | 27 | completed | 10133.4 | 10134.6 | 1.2 |
| 5887 | Into the Undertow | 27 | completed | 10137.3 | 11674.9 | 1537.6 |
| 5893 | Splitting the Spatial Sea | 28 | completed | 11675.6 | 12421.6 | 746.1 |
| 5891 | Darkwater Abyss | 27 | completed | 12422.4 | 12677.0 | 254.6 |
| 5895 | Primal Powers and Triton's Dread | 27 | completed | 12677.6 | 12864.3 | 186.7 |
| 5897 | Stirring Interstellar Waves | 27 | completed | 12865.3 | 12871.2 | 6.0 |
| 5899 | Pathway to Pell | 28 | completed | 12872.0 | 12873.3 | 1.3 |
| 5884 | Disrupting Deadly Interrogations | 28 | completed | 12874.7 | 12993.9 | 119.3 |
| 6836 | Expedition: Help Request | 28 | completed | 12995.4 | 13003.2 | 7.8 |
| 6837 | Expedition: Rage Logic | 28 | completed | 13003.9 | 13006.5 | 2.6 |
| 5889 | Tempest Tides | 28 | completed | 13045.8 | 13760.3 | 714.4 |
| 8811 | The Squirg and I | 25 | completed | 13797.2 | 14541.7 | 744.6 |
| 5706 | For Science | 25 | completed | 14559.0 | 14582.1 | 23.1 |
| 5533 | The Dead Walking | 25 | completed | 14588.1 | 15311.9 | 723.9 |
| 5534 | Four Deadly Sins | 25 | completed | 15312.6 | 15744.0 | 431.4 |
| 5530 | No Man Left For Dead | 25 | completed | 15750.5 | 15830.5 | 80.0 |
| 5531 | Extra Crispy | 25 | completed | 15831.2 | 16049.3 | 218.1 |
| 5532 | If You Can't Beat Them, Blow Them Up | 25 | completed | 16050.0 | 16178.6 | 128.6 |
| 5699 | Mutagenocide | 25 | completed | 16179.3 | 17618.1 | 1438.8 |
| 5536 | Walking on Eggshells | 25 | completed | 17618.8 | 17710.9 | 92.1 |
| 8806 | An All-Consuming Passion | 25 | accepted | 17667.6 |  |  |
| 7331 | A Real Fixer-Upper | 25 | completed | 18493.9 | 18770.9 | 277.0 |
| 5689 | Datachrons of the Departed | 25 | completed | 18776.9 | 19247.8 | 470.9 |
| 5707 | Mutually Assured Destruction | 25 | completed | 19248.4 | 19371.9 | 123.5 |
| 5655 | Here They Come | 25 | accepted | 19372.6 |  |  |
| 5535 | Road Kill | 25 | completed | 19419.6 | 19625.6 | 206.0 |
| 5705 | Critical Condition | 25 | completed | 19662.6 | 19801.6 | 138.9 |
| 5586 | Deep Sea Diving | 25 | completed | 19851.1 | 20661.4 | 810.3 |
| 5587 | Blood Moonshine | 25 | completed | 20662.1 | 22040.1 | 1378.0 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_receiver | 1 | 8730 Report to Walker's Landing | no receiver spawned in the worlds played | receivers [38561] ("Researcher Dunfield") have no spawn in any world played ([51, 22]) and the quest can't be turned in by communicator |  |
| objective_stuck | 1 | 5853 The Calmwater Ritual | the objective didn't advance in three tries | talk [25575]; objective text: "Give the $(vitem=28) to the $m(creature=34846)"; progress 1/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5536 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8806 An All-Consuming Passion | the objective didn't advance in three tries | activate [56731]; objective text: "Lure the $(creature=46429) to $(creature=46440)"; progress 0/1 after 3 attempts (0 s last) |  |
| event_objective | 3 | 5655  | a public event objective (CompleteEvent) | CompleteEvent 163: public event objective | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5655 Here They Come | the objective didn't advance in three tries | {:event, 163}; objective text: "Ignite 2nd Signal Flare and repel Zombies"; progress 0/1 after 3 attempts (0 s last) | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| server_alert | 1 |  | the server raised an alert | [Alert] zone 51/1: tick p95 N ms exceeds N ms (max N ms) | [#93](https://github.com/jrimmer/bezgelor/issues/93) |

## Counters

- action_set_in_combat: 1
- action_set_updates: 6
- activations: 210
- amps_taken: 27
- attackers_cleared: 84
- bags_equipped: 0
- bags_full: 24
- cast_refused_0xA6: 1
- cast_refused_0xA7: 38
- cast_refused_0xD: 2
- cast_refused_0xF: 511
- casts: 9717
- client_packets_received: 845751
- combat_log_entries: 80308
- creatures_avoided: 8
- csi_answered: 15
- deaths: 27
- equipped_upgrades: 11
- fight_notes: 40
- fight_seconds: 11980
- fight_secs_died: 487
- fight_secs_futile: 20
- fight_secs_goal: 0
- fight_secs_killed: 7993
- fight_secs_timeout: 3480
- fights_died: 20
- fights_futile: 2
- fights_goal: 1
- fights_killed: 298
- fights_timeout: 58
- fights_unfinished: 81
- gm_commands: 12
- group_quests_skipped: 17
- heals_cast: 591
- holocrypt_wakes: 22
- items_discarded: 100
- items_sold: 113
- junk_deleted: 93
- kills: 298
- loot_granted: 729
- loot_offered: 739
- metres_straight: 57040.445455241395
- metres_walked: 57001.50560468349
- move_corrections: 2
- objective_attempts: 164
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 5
- quest_abilities_granted: 6
- quest_abilities_removed: 1
- quest_ability_casts: 14
- quests_completed: 50
- repairs: 7
- rest_heals: 221
- retreats: 6
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 1, 'Alert': 1, 'Challenge': 132, 'MoveCheck': 2, 'ZoneChange': 16, 'untagged': 2}
- side_content_checks: 2
- side_content_foreign_world: 2
- spell_cast_notes: 14
- spells_started: 110970
- taxi_gate_other_world: 3
- taxi_no_margin: 1
- taxi_no_no_node_near_target: 59
- taxi_no_no_vendor_in_reach: 196
- taxi_notes: 80
- teleports: 34
- time_combat_s: 12190
- time_dialog_s: 34
- time_housekeeping_s: 43
- time_loot_s: 254
- time_overhead_s: 652
- time_pump_s: 21462
- time_recover_s: 2408
- time_stuck_s: 2116
- time_travel_s: 5962
- time_using_s: 498
- travel_calls: 259
- turn_in_room_made: 0
- units_credited: 199
- units_missed: 25
- vacuums: 310
- xp_gm: 934600
- xp_kill: 543454
- xp_kill_events: 237
- xp_other: 43356
- xp_quest: 685610
- xp_rest_bonus: 0
- zone_changes: 167
