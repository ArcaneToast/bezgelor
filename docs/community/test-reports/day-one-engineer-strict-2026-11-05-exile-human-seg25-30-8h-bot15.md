# Day one: engineer (Exile), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 30: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `5ff2d1a7` |
| Race | human |
| Start | veteran |
| Segment | levels 25 to 30: A segment of a lane: the character was created at level 25 by a test command and placed at the start point, and was levelled to level 30. The levels before it were not played in this run. |
| Result | reached_target, level 30 of 30 |
| Runtime | 16575.1 s (budget 28800 s) |
| Quests | 50 completed of 56 attempted |
| Deaths | 13 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 10.3 |
| 26 | 1202.7 |
| 27 | 4035.6 |
| 28 | 6414.0 |
| 29 | 8594.8 |
| 30 | 16574.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5823 | Into Augment Facility X426 | 28 | completed | 24.2 | 762.6 | 738.4 |
| 5934 | The Beckoning Hand  | 28 | completed | 781.8 | 782.4 | 0.6 |
| 5826 | The Fall of the Ascendancy | 28 | completed | 797.7 | 849.4 | 51.8 |
| 5825 | Destroying Corrupting Tools | 28 | completed | 851.2 | 998.9 | 147.7 |
| 5824 | Indoctrination Denied | 28 | completed | 999.7 | 1120.9 | 121.2 |
| 5827 | Meeting with Metal Maw Prime | 28 | completed | 1121.6 | 1202.7 | 81.1 |
| 5932 | The Rending of Belle | 28 | completed | 1253.1 | 1428.5 | 175.4 |
| 8767 | Back to Thayd | 28 | completed | 1484.6 | 1489.9 | 5.4 |
| 8730 | Report to Walker's Landing | 29 | achieved | 1496.5 |  |  |
| 5838 | Exotic Furs | 26 | completed | 1503.2 | 1860.1 | 356.9 |
| 5840 | ZubbleBubble Trouble | 26 | completed | 1860.7 | 2333.9 | 473.1 |
| 5839 | On The Rocks | 26 | completed | 2334.8 | 3470.7 | 1135.9 |
| 5849 | Changing of the Tides | 28 | completed | 3511.2 | 3602.7 | 91.4 |
| 5882 | Converted Casualties | 28 | completed | 3603.4 | 4591.2 | 987.9 |
| 5850 | Leaking Propaganda | 28 | completed | 4591.9 | 4789.3 | 197.4 |
| 5851 | Unwavering Faith | 28 | completed | 4790.0 | 4963.1 | 173.2 |
| 5852 | Offerings from the Deep | 28 | completed | 4963.9 | 5071.4 | 107.5 |
| 5853 | The Calmwater Ritual | 28 | accepted | 5072.1 |  |  |
| 5832 | The Intern | 26 | completed | 5167.4 | 5172.7 | 5.3 |
| 5833 | Abduction Junction | 26 | completed | 5173.3 | 5594.0 | 420.7 |
| 5834 | Minimizing Losses | 26 | completed | 5594.7 | 6438.7 | 844.1 |
| 5835 | Creative Marketing | 26 | accepted | 6439.4 |  |  |
| 6025 | Calculated Hostility | 26 | completed | 6567.2 | 6981.5 | 414.3 |
| 6836 | Expedition: Help Request | 28 | completed | 7036.4 | 7044.2 | 7.7 |
| 6837 | Expedition: Rage Logic | 28 | completed | 7044.8 | 7047.5 | 2.6 |
| 5887 | Into the Undertow | 27 | completed | 7086.3 | 7977.6 | 891.3 |
| 5893 | Splitting the Spatial Sea | 28 | completed | 7978.5 | 8385.2 | 406.7 |
| 5891 | Darkwater Abyss | 27 | completed | 8386.1 | 8594.8 | 208.7 |
| 5895 | Primal Powers and Triton's Dread | 27 | completed | 8595.7 | 8659.3 | 63.7 |
| 5897 | Stirring Interstellar Waves | 27 | completed | 8660.0 | 8665.6 | 5.6 |
| 5899 | Pathway to Pell | 28 | completed | 8666.3 | 8667.5 | 1.2 |
| 5884 | Disrupting Deadly Interrogations | 28 | completed | 8668.8 | 8761.3 | 92.5 |
| 5889 | Tempest Tides | 28 | completed | 8762.7 | 9166.1 | 403.4 |
| 8811 | The Squirg and I | 25 | completed | 9203.3 | 9871.8 | 668.6 |
| 5706 | For Science | 25 | completed | 9889.3 | 9912.4 | 23.1 |
| 5533 | The Dead Walking | 25 | completed | 9918.3 | 10383.7 | 465.3 |
| 5534 | Four Deadly Sins | 25 | completed | 10384.3 | 10572.0 | 187.7 |
| 5530 | No Man Left For Dead | 25 | completed | 10578.0 | 10658.0 | 80.0 |
| 5531 | Extra Crispy | 25 | completed | 10658.7 | 10900.5 | 241.8 |
| 5532 | If You Can't Beat Them, Blow Them Up | 25 | completed | 10901.2 | 11029.7 | 128.5 |
| 5699 | Mutagenocide | 25 | completed | 11030.4 | 11673.2 | 642.8 |
| 5536 | Walking on Eggshells | 25 | completed | 11673.8 | 11765.9 | 92.1 |
| 8806 | An All-Consuming Passion | 25 | accepted | 11722.6 |  |  |
| 7331 | A Real Fixer-Upper | 25 | completed | 12458.5 | 12703.3 | 244.8 |
| 5689 | Datachrons of the Departed | 25 | completed | 12709.3 | 13254.4 | 545.1 |
| 5707 | Mutually Assured Destruction | 25 | completed | 13255.1 | 13368.1 | 113.0 |
| 5655 | Here They Come | 25 | accepted | 13368.9 |  |  |
| 5535 | Road Kill | 25 | completed | 13416.0 | 13596.7 | 180.7 |
| 5705 | Critical Condition | 25 | completed | 13633.8 | 13780.6 | 146.8 |
| 5586 | Deep Sea Diving | 25 | completed | 13830.1 | 14493.8 | 663.7 |
| 5587 | Blood Moonshine | 25 | completed | 14494.5 | 15421.3 | 926.9 |
| 9212 | Wigwalli Treasure | 25 | accepted | 15427.4 |  |  |
| 10591 | Redmoon Recon | 25 | completed | 15434.5 | 16272.3 | 837.8 |
| 5578 | Portside of Starboard | 25 | completed | 16312.0 | 16535.5 | 223.4 |
| 5571 | Treasure Hunter in Trouble | 25 | completed | 16564.5 | 16565.1 | 0.6 |
| 5572 | Charting the Course | 25 | completed | 16565.8 | 16574.6 | 8.9 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_receiver | 1 | 8730 Report to Walker's Landing | no receiver spawned in the worlds played | receivers [38561] ("Researcher Dunfield") have no spawn in any world played ([51, 22]) and the quest can't be turned in by communicator |  |
| objective_stuck | 1 | 5853 The Calmwater Ritual | the objective didn't advance in three tries | talk [25575]; objective text: "Give the $(vitem=28) to the $m(creature=34846)"; progress 1/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5835 Creative Marketing | the objective didn't advance in three tries | activate [31757, 26359]; objective text: "Use the $(creature=26359)"; progress 12/22 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5536 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8806 An All-Consuming Passion | the objective didn't advance in three tries | activate [56731]; objective text: "Lure the $(creature=46429) to $(creature=46440)"; progress 0/1 after 3 attempts (0 s last) |  |
| event_objective | 3 | 5655  | a public event objective (CompleteEvent) | CompleteEvent 163: public event objective | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5655 Here They Come | the objective didn't advance in three tries | {:event, 163}; objective text: "Ignite 2nd Signal Flare and repel Zombies"; progress 0/1 after 3 attempts (0 s last) | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| unsupported_objective | 1 | 9212 Wigwalli Treasure | an objective type nothing drives | {:unsupported, "CollectItem 27373 without a TargetGroup (gathering, salvage or crafting)"}; objective text: "Find a Wigwalli Buried Shiny"; progress 0/1 after 1 attempts (0 s last) |  |
| server_alert | 1 |  | the server raised an alert | [Alert] zone 51/1: tick p95 N ms exceeds N ms (max N ms) | [#93](https://github.com/jrimmer/bezgelor/issues/93) |

## Counters

- action_set_updates: 6
- activations: 208
- amps_taken: 27
- attackers_cleared: 85
- bags_equipped: 0
- bags_full: 36
- cast_refused_0x33: 97
- cast_refused_0xD: 724
- casts: 7866
- client_packets_received: 875121
- combat_log_entries: 71993
- creatures_avoided: 2
- csi_answered: 16
- deaths: 13
- equipped_upgrades: 17
- fight_notes: 40
- fight_seconds: 8055
- fight_secs_died: 192
- fight_secs_futile: 20
- fight_secs_killed: 5983
- fight_secs_timeout: 1860
- fights_died: 11
- fights_futile: 2
- fights_killed: 326
- fights_timeout: 31
- fights_unfinished: 44
- gm_commands: 12
- group_quests_skipped: 17
- holocrypt_wakes: 11
- items_discarded: 187
- items_sold: 81
- junk_deleted: 155
- kills: 326
- loot_granted: 796
- loot_offered: 799
- metres_straight: 57277.70790079543
- metres_walked: 57277.707832396794
- move_corrections: 1
- objective_attempts: 147
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 1
- quest_ability_casts: 14
- quests_completed: 50
- repairs: 5
- retreats: 2
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Alert': 1, 'Challenge': 136, 'MoveCheck': 1, 'ZoneChange': 13, 'ZoneMap': 2, 'untagged': 3}
- side_content_checks: 2
- side_content_foreign_world: 2
- spell_cast_notes: 14
- spells_started: 99820
- taxi_gate_other_world: 3
- taxi_no_no_node_near_target: 62
- taxi_no_no_vendor_in_reach: 189
- taxi_notes: 80
- teleports: 24
- time_combat_s: 8248
- time_dialog_s: 36
- time_housekeeping_s: 49
- time_loot_s: 279
- time_overhead_s: 453
- time_pump_s: 15992
- time_recover_s: 1004
- time_stuck_s: 765
- time_travel_s: 6011
- time_using_s: 495
- travel_calls: 254
- turn_in_room_made: 0
- units_credited: 186
- units_missed: 16
- vacuums: 332
- xp_gm: 934600
- xp_kill: 573689
- xp_kill_events: 240
- xp_other: 43356
- xp_quest: 656164
- xp_rest_bonus: 0
- zone_changes: 154
