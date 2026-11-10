# Day one: stalker (Exile), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 30: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `5ff2d1a7` |
| Race | human |
| Start | veteran |
| Segment | levels 25 to 30: A segment of a lane: the character was created at level 25 by a test command and placed at the start point, and was levelled to level 30. The levels before it were not played in this run. |
| Result | reached_target, level 30 of 30 |
| Runtime | 13893.9 s (budget 28800 s) |
| Quests | 50 completed of 54 attempted |
| Deaths | 13 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.1 |
| 26 | 930.1 |
| 27 | 3092.5 |
| 28 | 5468.1 |
| 29 | 7268.5 |
| 30 | 13893.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5823 | Into Augment Facility X426 | 28 | completed | 19.1 | 584.7 | 565.5 |
| 5934 | The Beckoning Hand  | 28 | completed | 603.7 | 604.2 | 0.6 |
| 5826 | The Fall of the Ascendancy | 28 | completed | 619.4 | 650.1 | 30.7 |
| 5825 | Destroying Corrupting Tools | 28 | completed | 650.9 | 767.9 | 117.0 |
| 5824 | Indoctrination Denied | 28 | completed | 768.7 | 848.5 | 79.8 |
| 5827 | Meeting with Metal Maw Prime | 28 | completed | 849.2 | 930.1 | 80.9 |
| 5932 | The Rending of Belle | 28 | completed | 980.3 | 1153.5 | 173.2 |
| 8767 | Back to Thayd | 28 | completed | 1210.2 | 1215.6 | 5.3 |
| 8730 | Report to Walker's Landing | 29 | achieved | 1222.2 |  |  |
| 5838 | Exotic Furs | 26 | completed | 1228.8 | 1477.5 | 248.7 |
| 5840 | ZubbleBubble Trouble | 26 | completed | 1478.2 | 1812.1 | 333.9 |
| 5839 | On The Rocks | 26 | completed | 1813.0 | 2450.9 | 637.9 |
| 5849 | Changing of the Tides | 28 | completed | 2491.4 | 2583.0 | 91.6 |
| 5882 | Converted Casualties | 28 | completed | 2583.6 | 3400.0 | 816.3 |
| 5850 | Leaking Propaganda | 28 | completed | 3400.7 | 3584.5 | 183.8 |
| 5851 | Unwavering Faith | 28 | completed | 3585.2 | 3750.0 | 164.8 |
| 5852 | Offerings from the Deep | 28 | completed | 3767.7 | 3877.0 | 109.3 |
| 5853 | The Calmwater Ritual | 28 | accepted | 3877.8 |  |  |
| 5832 | The Intern | 26 | completed | 3974.1 | 3979.4 | 5.3 |
| 5833 | Abduction Junction | 26 | completed | 3980.1 | 4332.1 | 352.0 |
| 5834 | Minimizing Losses | 26 | completed | 4332.9 | 5058.5 | 725.6 |
| 5835 | Creative Marketing | 26 | completed | 5059.1 | 5443.4 | 384.2 |
| 6025 | Calculated Hostility | 26 | completed | 5468.9 | 5707.3 | 238.4 |
| 5836 | You're Fired! | 26 | completed | 5707.9 | 5764.7 | 56.7 |
| 5841 | Hostile Takeover | 26 | completed | 5775.3 | 5801.7 | 26.4 |
| 5945 | Glacial Relations | 27 | completed | 5802.3 | 5803.6 | 1.2 |
| 5887 | Into the Undertow | 27 | completed | 5806.3 | 6598.3 | 792.1 |
| 5893 | Splitting the Spatial Sea | 28 | completed | 6599.2 | 7055.8 | 456.6 |
| 5891 | Darkwater Abyss | 27 | completed | 7056.6 | 7268.5 | 211.8 |
| 5895 | Primal Powers and Triton's Dread | 27 | completed | 7269.3 | 7312.3 | 43.0 |
| 5897 | Stirring Interstellar Waves | 27 | completed | 7312.9 | 7318.5 | 5.6 |
| 5899 | Pathway to Pell | 28 | completed | 7319.2 | 7320.4 | 1.2 |
| 5884 | Disrupting Deadly Interrogations | 28 | completed | 7321.7 | 7421.3 | 99.6 |
| 6836 | Expedition: Help Request | 28 | completed | 7422.7 | 7430.5 | 7.8 |
| 6837 | Expedition: Rage Logic | 28 | completed | 7431.1 | 7433.8 | 2.6 |
| 5889 | Tempest Tides | 28 | completed | 7472.9 | 7820.7 | 347.8 |
| 8811 | The Squirg and I | 25 | completed | 7857.9 | 8487.5 | 629.6 |
| 5706 | For Science | 25 | completed | 8504.8 | 8527.8 | 23.1 |
| 5533 | The Dead Walking | 25 | completed | 8533.8 | 8885.2 | 351.4 |
| 5534 | Four Deadly Sins | 25 | completed | 8885.8 | 9536.0 | 650.1 |
| 5530 | No Man Left For Dead | 25 | completed | 9537.2 | 9617.2 | 80.1 |
| 5531 | Extra Crispy | 25 | completed | 9617.9 | 9778.3 | 160.3 |
| 5532 | If You Can't Beat Them, Blow Them Up | 25 | completed | 9778.9 | 9907.5 | 128.6 |
| 5699 | Mutagenocide | 25 | completed | 9908.1 | 10481.4 | 573.2 |
| 5536 | Walking on Eggshells | 25 | completed | 10482.0 | 10574.2 | 92.1 |
| 8806 | An All-Consuming Passion | 25 | accepted | 10530.9 |  |  |
| 7331 | A Real Fixer-Upper | 25 | completed | 11446.3 | 11644.7 | 198.5 |
| 5689 | Datachrons of the Departed | 25 | completed | 11650.7 | 12092.4 | 441.7 |
| 5707 | Mutually Assured Destruction | 25 | completed | 12093.1 | 12195.2 | 102.2 |
| 5655 | Here They Come | 25 | accepted | 12195.9 |  |  |
| 5535 | Road Kill | 25 | completed | 12242.8 | 12439.5 | 196.7 |
| 5705 | Critical Condition | 25 | completed | 12476.6 | 12613.9 | 137.4 |
| 5586 | Deep Sea Diving | 25 | completed | 12663.5 | 13160.4 | 496.9 |
| 5587 | Blood Moonshine | 25 | completed | 13161.1 | 13893.3 | 732.2 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_receiver | 1 | 8730 Report to Walker's Landing | no receiver spawned in the worlds played | receivers [38561] ("Researcher Dunfield") have no spawn in any world played ([51, 22]) and the quest can't be turned in by communicator |  |
| objective_stuck | 1 | 5853 The Calmwater Ritual | the objective didn't advance in three tries | talk [25575]; objective text: "Give the $(vitem=28) to the $m(creature=34846)"; progress 1/3 after 3 attempts (0 s last) |  |
| no_live_target | 1 | 5534  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [24035] near their spawns in world 51 |  |
| no_live_target | 1 | 5534  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [24037] near their spawns in world 51 |  |
| no_live_target | 1 | 5534  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [24038] near their spawns in world 51 |  |
| objective_stuck | 1 | 5536 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8806 An All-Consuming Passion | the objective didn't advance in three tries | activate [56731]; objective text: "Lure the $(creature=46429) to $(creature=46440)"; progress 0/1 after 3 attempts (0 s last) |  |
| event_objective | 3 | 5655  | a public event objective (CompleteEvent) | CompleteEvent 163: public event objective | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5655 Here They Come | the objective didn't advance in three tries | {:event, 163}; objective text: "Ignite 2nd Signal Flare and repel Zombies"; progress 0/1 after 3 attempts (0 s last) | [#95](https://github.com/jrimmer/bezgelor/issues/95) |

## Counters

- action_set_updates: 6
- activations: 202
- amps_taken: 27
- attackers_cleared: 68
- bags_equipped: 0
- bags_full: 26
- cast_refused_0x35: 850
- cast_refused_0xB6: 419
- cast_refused_0xD: 196
- casts: 7276
- client_packets_received: 572972
- combat_log_entries: 54275
- creatures_avoided: 3
- csi_answered: 15
- deaths: 13
- equipped_upgrades: 11
- fight_notes: 36
- fight_seconds: 5236
- fight_secs_died: 258
- fight_secs_futile: 173
- fight_secs_killed: 4025
- fight_secs_timeout: 780
- fights_died: 10
- fights_futile: 13
- fights_killed: 293
- fights_timeout: 13
- fights_unfinished: 36
- gm_commands: 12
- group_quests_skipped: 17
- holocrypt_wakes: 13
- items_discarded: 117
- items_sold: 98
- junk_deleted: 100
- kills: 293
- loot_granted: 689
- loot_offered: 697
- metres_straight: 54551.88172913167
- metres_walked: 54484.90892097011
- move_corrections: 1
- objective_attempts: 132
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 1
- quest_ability_casts: 13
- quests_completed: 50
- repairs: 6
- retreats: 3
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Challenge': 106, 'ZoneChange': 9, 'ZoneMap': 2, 'untagged': 2}
- side_content_checks: 2
- side_content_foreign_world: 2
- spell_cast_notes: 13
- spells_started: 63248
- taxi_gate_other_world: 3
- taxi_no_no_node_near_target: 50
- taxi_no_no_vendor_in_reach: 210
- taxi_notes: 80
- teleports: 30
- time_combat_s: 5417
- time_dialog_s: 35
- time_housekeeping_s: 42
- time_loot_s: 244
- time_overhead_s: 985
- time_pump_s: 13538
- time_recover_s: 971
- time_stuck_s: 1477
- time_travel_s: 5715
- time_using_s: 486
- travel_calls: 263
- turn_in_room_made: 0
- units_credited: 195
- units_missed: 25
- vacuums: 295
- xp_gm: 934600
- xp_kill: 539025
- xp_kill_events: 220
- xp_other: 46433
- xp_quest: 685610
- xp_rest_bonus: 0
- zone_changes: 146
