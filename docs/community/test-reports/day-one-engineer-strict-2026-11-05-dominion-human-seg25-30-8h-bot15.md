# Day one: engineer (Dominion), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 30: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `5ff2d1a7` |
| Race | human |
| Start | veteran |
| Segment | levels 25 to 30: A segment of a lane: the character was created at level 25 by a test command and placed at the start point, and was levelled to level 30. The levels before it were not played in this run. |
| Result | reached_target, level 30 of 30 |
| Runtime | 12893.0 s (budget 28800 s) |
| Quests | 50 completed of 53 attempted |
| Deaths | 11 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.7 |
| 26 | 1520.1 |
| 27 | 3224.5 |
| 28 | 5458.3 |
| 29 | 7787.6 |
| 30 | 12892.2 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5823 | Into Augment Facility X426 | 28 | completed | 19.1 | 1109.0 | 1089.9 |
| 5934 | The Beckoning Hand  | 28 | completed | 1128.0 | 1128.6 | 0.6 |
| 5826 | The Fall of the Ascendancy | 28 | completed | 1143.7 | 1190.8 | 47.1 |
| 5825 | Destroying Corrupting Tools | 28 | completed | 1191.6 | 1314.7 | 123.1 |
| 5824 | Indoctrination Denied | 28 | completed | 1315.3 | 1438.4 | 123.1 |
| 5827 | Meeting with Metal Maw Prime | 28 | completed | 1439.0 | 1520.1 | 81.1 |
| 5838 | Exotic Furs | 26 | completed | 1597.0 | 1912.5 | 315.6 |
| 5840 | ZubbleBubble Trouble | 26 | completed | 1913.2 | 2241.1 | 327.9 |
| 5839 | On The Rocks | 26 | completed | 2242.0 | 2730.9 | 488.9 |
| 5849 | Changing of the Tides | 28 | completed | 2771.2 | 2862.6 | 91.4 |
| 5882 | Converted Casualties | 28 | completed | 2863.2 | 3278.8 | 415.6 |
| 5850 | Leaking Propaganda | 28 | completed | 3279.4 | 3452.0 | 172.5 |
| 5851 | Unwavering Faith | 28 | completed | 3452.6 | 3601.0 | 148.4 |
| 5852 | Offerings from the Deep | 28 | completed | 3601.8 | 3709.1 | 107.4 |
| 5853 | The Calmwater Ritual | 28 | accepted | 3709.8 |  |  |
| 5832 | The Intern | 26 | completed | 3804.8 | 3810.0 | 5.2 |
| 5833 | Abduction Junction | 26 | completed | 3810.6 | 4066.3 | 255.7 |
| 5834 | Minimizing Losses | 26 | completed | 4067.0 | 5071.3 | 1004.2 |
| 5835 | Creative Marketing | 26 | completed | 5071.9 | 5458.3 | 386.4 |
| 6025 | Calculated Hostility | 26 | completed | 5459.1 | 5723.2 | 264.1 |
| 5836 | You're Fired! | 26 | completed | 5723.8 | 5777.2 | 53.4 |
| 5841 | Hostile Takeover | 26 | completed | 5787.6 | 5814.1 | 26.4 |
| 5946 | Glacial Relations | 27 | completed | 5814.7 | 5815.8 | 1.2 |
| 5890 | Tempest Tides | 28 | completed | 5818.8 | 6711.7 | 892.9 |
| 5888 | Into the Undertow | 27 | completed | 6712.3 | 7592.8 | 880.5 |
| 5892 | Darkwater Abyss | 27 | completed | 7593.4 | 7787.6 | 194.2 |
| 5896 | Primal Powers and Triton's Dread | 27 | completed | 7788.6 | 7846.5 | 57.9 |
| 5898 | Stirring Interstellar Waves | 27 | completed | 7847.4 | 7853.1 | 5.6 |
| 5894 | Splitting the Spatial Sea | 28 | completed | 7853.7 | 8486.0 | 632.4 |
| 5900 | Pathway to Pell | 28 | completed | 8486.8 | 8488.0 | 1.2 |
| 5884 | Disrupting Deadly Interrogations | 28 | completed | 8489.3 | 8583.2 | 93.9 |
| 8768 | Return to Illium | 28 | completed | 8584.4 | 8588.2 | 3.8 |
| 6836 | Expedition: Help Request | 28 | completed | 8589.5 | 8597.4 | 7.9 |
| 6837 | Expedition: Rage Logic | 28 | completed | 8598.0 | 8600.6 | 2.6 |
| 8818 | An All-Consuming Passion | 25 | accepted | 8630.2 |  |  |
| 7332 | A Real Fixer-Upper | 25 | completed | 9197.6 | 9445.4 | 247.9 |
| 5721 | Four Deadly Sins | 25 | completed | 9446.2 | 9604.5 | 158.3 |
| 5720 | The Dead Walking | 25 | completed | 9608.4 | 9972.1 | 363.7 |
| 5717 | No Man Left For Dead | 25 | completed | 9973.0 | 10057.9 | 84.9 |
| 5723 | Walking on Eggshells | 25 | completed | 10058.5 | 10164.2 | 105.7 |
| 8817 | The Squirg and I | 25 | completed | 10114.0 | 10565.6 | 451.6 |
| 5725 | Critical Condition | 25 | completed | 10616.0 | 11374.7 | 758.7 |
| 5726 | For Science | 25 | completed | 11385.1 | 11401.0 | 15.9 |
| 5718 | Extra Crispy | 25 | completed | 11406.2 | 11513.5 | 107.3 |
| 5719 | If You Can't Beat Them, Blow Them Up | 25 | completed | 11514.1 | 11600.3 | 86.2 |
| 5700 | Mutagenocide | 25 | completed | 11600.9 | 11986.4 | 385.5 |
| 5702 | Datachrons of the Departed | 25 | completed | 11992.1 | 12333.8 | 341.7 |
| 5727 | Mutually Assured Destruction | 25 | accepted | 12334.4 |  |  |
| 5722 | Road Kill | 25 | completed | 12437.1 | 12546.8 | 109.7 |
| 5578 | Portside of Starboard | 25 | completed | 12600.7 | 12802.0 | 201.3 |
| 5571 | Treasure Hunter in Trouble | 25 | completed | 12830.9 | 12831.6 | 0.7 |
| 5572 | Charting the Course | 25 | completed | 12832.3 | 12841.2 | 8.9 |
| 5574 | In the Bosun's Brig | 25 | completed | 12841.9 | 12892.2 | 50.3 |
| 8109 | A Loyal Subject | 28 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 8109 A Loyal Subject | a creature the quest needs has no spawn in the world data | quest giver 40432 (Scientist Bizi) not found live near {1939, -1029, 724} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 5853 The Calmwater Ritual | the objective didn't advance in three tries | talk [25575]; objective text: "Give the $(vitem=28) to the $m(creature=34846)"; progress 1/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8818 An All-Consuming Passion | the objective didn't advance in three tries | activate [46429]; objective text: "Lure the $(creature=46429) back to $(creature=46676)"; progress 0/1 after 3 attempts (225 s last) |  |
| objective_stuck | 1 | 5723 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 5727 Mutually Assured Destruction | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Escape the Terraformer!"; progress 0/1 after 1 attempts (11 s last) |  |

## Counters

- action_set_updates: 6
- activations: 212
- amps_taken: 27
- attackers_cleared: 61
- bags_equipped: 0
- bags_full: 34
- cast_refused_0x33: 60
- cast_refused_0xD: 490
- cast_refused_0xF: 1
- casts: 5088
- client_packets_received: 717438
- combat_log_entries: 57140
- creatures_avoided: 1
- csi_answered: 16
- deaths: 11
- equipped_upgrades: 13
- fight_notes: 19
- fight_seconds: 5174
- fight_secs_died: 64
- fight_secs_goal: 0
- fight_secs_killed: 4210
- fight_secs_timeout: 900
- fights_died: 4
- fights_goal: 2
- fights_killed: 243
- fights_timeout: 15
- fights_unfinished: 21
- gm_commands: 12
- group_quests_skipped: 5
- holocrypt_wakes: 8
- items_discarded: 128
- items_sold: 63
- junk_deleted: 108
- kills: 243
- loot_granted: 605
- loot_offered: 610
- metres_straight: 48937.74210124575
- metres_walked: 48787.98537522337
- move_corrections: 2
- objective_attempts: 119
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 3
- quest_abilities_granted: 4
- quest_abilities_removed: 1
- quest_ability_casts: 10
- quests_completed: 50
- repairs: 4
- repairs_refused: 1
- retreats: 2
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Challenge': 85, 'Repair': 1, 'ZoneChange': 3, 'untagged': 2}
- side_content_checks: 1
- side_content_foreign_world: 1
- spell_cast_notes: 10
- spells_started: 77596
- taxi_gate_other_world: 1
- taxi_no_no_node_near_target: 46
- taxi_no_no_vendor_in_reach: 178
- taxi_notes: 80
- teleports: 27
- time_combat_s: 5314
- time_dialog_s: 34
- time_housekeeping_s: 37
- time_loot_s: 206
- time_overhead_s: 731
- time_pump_s: 12500
- time_recover_s: 971
- time_stuck_s: 804
- time_travel_s: 5079
- time_using_s: 522
- travel_calls: 225
- turn_in_room_made: 0
- units_credited: 197
- units_missed: 28
- vacuums: 244
- xp_gm: 934600
- xp_kill: 574887
- xp_kill_events: 207
- xp_other: 31672
- xp_quest: 668698
- xp_rest_bonus: 0
- zone_changes: 118
