# Day one: esper (Exile), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 30: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `5ff2d1a7` |
| Race | human |
| Start | veteran |
| Segment | levels 25 to 30: A segment of a lane: the character was created at level 25 by a test command and placed at the start point, and was levelled to level 30. The levels before it were not played in this run. |
| Result | reached_target, level 30 of 30 |
| Runtime | 16682.7 s (budget 28800 s) |
| Quests | 45 completed of 48 attempted |
| Deaths | 10 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 11.0 |
| 26 | 1640.0 |
| 27 | 4201.6 |
| 28 | 7543.1 |
| 29 | 10803.3 |
| 30 | 16682.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5823 | Into Augment Facility X426 | 28 | completed | 26.6 | 1173.6 | 1146.9 |
| 5934 | The Beckoning Hand  | 28 | completed | 1192.5 | 1193.1 | 0.6 |
| 5826 | The Fall of the Ascendancy | 28 | completed | 1208.4 | 1257.3 | 48.9 |
| 5825 | Destroying Corrupting Tools | 28 | completed | 1258.2 | 1411.8 | 153.5 |
| 5824 | Indoctrination Denied | 28 | completed | 1412.4 | 1558.5 | 146.1 |
| 5827 | Meeting with Metal Maw Prime | 28 | completed | 1559.1 | 1640.0 | 80.9 |
| 5932 | The Rending of Belle | 28 | completed | 1690.2 | 1923.5 | 233.3 |
| 8767 | Back to Thayd | 28 | completed | 1979.4 | 1984.8 | 5.4 |
| 8730 | Report to Walker's Landing | 29 | achieved | 1991.3 |  |  |
| 5838 | Exotic Furs | 26 | completed | 1998.0 | 2426.9 | 428.9 |
| 5840 | ZubbleBubble Trouble | 26 | completed | 2427.6 | 3209.5 | 781.9 |
| 5839 | On The Rocks | 26 | completed | 3210.5 | 4069.5 | 859.0 |
| 5849 | Changing of the Tides | 28 | completed | 4109.9 | 4201.6 | 91.6 |
| 5882 | Converted Casualties | 28 | completed | 4202.4 | 5673.9 | 1471.4 |
| 5850 | Leaking Propaganda | 28 | completed | 5674.5 | 5890.8 | 216.3 |
| 5851 | Unwavering Faith | 28 | completed | 5891.5 | 6177.3 | 285.8 |
| 5852 | Offerings from the Deep | 28 | completed | 6178.1 | 6285.3 | 107.2 |
| 5853 | The Calmwater Ritual | 28 | accepted | 6286.0 |  |  |
| 5832 | The Intern | 26 | completed | 6381.0 | 6386.2 | 5.2 |
| 5833 | Abduction Junction | 26 | completed | 6386.8 | 6856.0 | 469.2 |
| 5834 | Minimizing Losses | 26 | completed | 6856.7 | 8115.9 | 1259.2 |
| 5835 | Creative Marketing | 26 | completed | 8116.5 | 8503.2 | 386.7 |
| 6025 | Calculated Hostility | 26 | completed | 8528.4 | 8913.1 | 384.7 |
| 5836 | You're Fired! | 26 | completed | 8913.8 | 8966.8 | 53.0 |
| 5841 | Hostile Takeover | 26 | completed | 8977.3 | 9003.7 | 26.4 |
| 5945 | Glacial Relations | 27 | completed | 9004.4 | 9005.6 | 1.2 |
| 5887 | Into the Undertow | 27 | completed | 9008.3 | 10609.3 | 1601.0 |
| 5893 | Splitting the Spatial Sea | 28 | completed | 10610.1 | 11122.7 | 512.5 |
| 5891 | Darkwater Abyss | 27 | completed | 11123.5 | 11349.0 | 225.5 |
| 5895 | Primal Powers and Triton's Dread | 27 | completed | 11349.7 | 11425.4 | 75.7 |
| 5897 | Stirring Interstellar Waves | 27 | completed | 11426.1 | 11431.7 | 5.6 |
| 5899 | Pathway to Pell | 28 | completed | 11432.3 | 11433.5 | 1.2 |
| 5884 | Disrupting Deadly Interrogations | 28 | completed | 11434.8 | 11544.2 | 109.4 |
| 6836 | Expedition: Help Request | 28 | completed | 11545.6 | 11553.3 | 7.7 |
| 6837 | Expedition: Rage Logic | 28 | completed | 11554.0 | 11556.6 | 2.6 |
| 5889 | Tempest Tides | 28 | completed | 11595.7 | 12275.5 | 679.7 |
| 8811 | The Squirg and I | 25 | completed | 12312.6 | 12983.9 | 671.3 |
| 5706 | For Science | 25 | completed | 13001.2 | 13024.4 | 23.2 |
| 5533 | The Dead Walking | 25 | completed | 13030.4 | 13579.0 | 548.6 |
| 5534 | Four Deadly Sins | 25 | completed | 13579.7 | 13919.0 | 339.3 |
| 5530 | No Man Left For Dead | 25 | completed | 13925.0 | 14005.0 | 79.9 |
| 5531 | Extra Crispy | 25 | completed | 14005.6 | 14204.0 | 198.3 |
| 5532 | If You Can't Beat Them, Blow Them Up | 25 | completed | 14204.6 | 14333.3 | 128.7 |
| 5699 | Mutagenocide | 25 | completed | 14334.0 | 15036.1 | 702.1 |
| 5536 | Walking on Eggshells | 25 | completed | 15036.8 | 15128.9 | 92.1 |
| 8806 | An All-Consuming Passion | 25 | accepted | 15085.7 |  |  |
| 7331 | A Real Fixer-Upper | 25 | completed | 15664.0 | 15923.3 | 259.3 |
| 5689 | Datachrons of the Departed | 25 | completed | 15929.2 | 16682.3 | 753.1 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_receiver | 1 | 8730 Report to Walker's Landing | no receiver spawned in the worlds played | receivers [38561] ("Researcher Dunfield") have no spawn in any world played ([51, 22]) and the quest can't be turned in by communicator |  |
| objective_stuck | 1 | 5853 The Calmwater Ritual | the objective didn't advance in three tries | talk [25575]; objective text: "Give the $(vitem=28) to the $m(creature=34846)"; progress 1/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5536 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8806 An All-Consuming Passion | the objective didn't advance in three tries | activate [56731]; objective text: "Lure the $(creature=46429) to $(creature=46440)"; progress 0/1 after 3 attempts (43 s last) |  |

## Counters

- action_set_in_combat: 3
- action_set_updates: 6
- activations: 175
- amps_taken: 27
- attackers_cleared: 69
- bags_equipped: 0
- bags_full: 44
- cast_refused_0x33: 605
- cast_refused_0xA6: 1
- cast_refused_0xB6: 929
- cast_refused_0xD: 81
- casts: 9418
- client_packets_received: 561604
- combat_log_entries: 53773
- csi_answered: 15
- deaths: 10
- equipped_upgrades: 13
- fight_notes: 40
- fight_seconds: 9787
- fight_secs_died: 9
- fight_secs_futile: 774
- fight_secs_goal: 0
- fight_secs_killed: 6004
- fight_secs_timeout: 3000
- fights_died: 3
- fights_futile: 43
- fights_goal: 1
- fights_killed: 259
- fights_timeout: 50
- fights_unfinished: 97
- gm_commands: 12
- group_quests_skipped: 17
- heals_cast: 1164
- holocrypt_wakes: 8
- items_discarded: 187
- items_sold: 31
- junk_deleted: 150
- kills: 259
- loot_granted: 616
- loot_offered: 621
- metres_straight: 42354.80807235093
- metres_walked: 42354.807997773634
- move_corrections: 1
- objective_attempts: 128
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 5
- quest_abilities_granted: 6
- quest_abilities_removed: 1
- quest_ability_casts: 13
- quests_completed: 45
- repairs: 1
- rest_heals: 212
- retreats: 2
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 3, 'Challenge': 110, 'ZoneChange': 7, 'ZoneMap': 1, 'untagged': 3}
- side_content_checks: 2
- side_content_foreign_world: 2
- spell_cast_notes: 13
- spells_started: 68165
- taxi_gate_other_world: 3
- taxi_no_no_node_near_target: 40
- taxi_no_no_vendor_in_reach: 155
- taxi_notes: 80
- teleports: 24
- time_combat_s: 9955
- time_dialog_s: 30
- time_housekeeping_s: 39
- time_loot_s: 212
- time_overhead_s: 508
- time_pump_s: 16294
- time_recover_s: 1070
- time_stuck_s: 956
- time_travel_s: 4449
- time_using_s: 419
- travel_calls: 198
- turn_in_room_made: 0
- units_credited: 158
- units_missed: 27
- vacuums: 261
- xp_gm: 934600
- xp_kill: 612079
- xp_kill_events: 244
- xp_other: 19481
- xp_quest: 639449
- xp_rest_bonus: 0
- zone_changes: 109
