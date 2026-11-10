# Day one: esper (Dominion), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 30: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `5ff2d1a7` |
| Race | human |
| Start | veteran |
| Segment | levels 25 to 30: A segment of a lane: the character was created at level 25 by a test command and placed at the start point, and was levelled to level 30. The levels before it were not played in this run. |
| Result | reached_target, level 30 of 30 |
| Runtime | 17123.0 s (budget 28800 s) |
| Quests | 48 completed of 55 attempted |
| Deaths | 13 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 12.8 |
| 26 | 983.4 |
| 27 | 3731.4 |
| 28 | 6458.0 |
| 29 | 10029.1 |
| 30 | 17122.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5823 | Into Augment Facility X426 | 28 | completed | 53.1 | 540.4 | 487.3 |
| 5934 | The Beckoning Hand  | 28 | completed | 559.4 | 560.0 | 0.6 |
| 5826 | The Fall of the Ascendancy | 28 | completed | 575.2 | 605.9 | 30.7 |
| 5825 | Destroying Corrupting Tools | 28 | completed | 606.8 | 725.9 | 119.1 |
| 5824 | Indoctrination Denied | 28 | completed | 726.5 | 901.8 | 175.3 |
| 5827 | Meeting with Metal Maw Prime | 28 | completed | 902.4 | 983.4 | 81.0 |
| 8109 | A Loyal Subject | 28 | completed | 1004.9 | 1060.4 | 55.4 |
| 8768 | Return to Illium | 28 | completed | 1116.3 | 1120.0 | 3.8 |
| 5669 | Convoy to Wigwalli | 25 | completed | 1172.6 | 1173.8 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 1174.4 | 1185.9 | 11.5 |
| 5572 | Charting the Course | 25 | completed | 1186.5 | 1195.5 | 9.0 |
| 5574 | In the Bosun's Brig | 25 | completed | 1196.2 | 1253.1 | 57.0 |
| 5578 | Portside of Starboard | 25 | completed | 1253.9 | 1468.0 | 214.1 |
| 5576 | Redmoon's Reekage | 25 | accepted | 1468.9 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 1493.7 | 1792.3 | 298.6 |
| 5725 | Critical Condition | 25 | achieved | 1813.6 |  |  |
| 5726 | For Science | 25 | completed | 2392.9 | 2408.8 | 15.9 |
| 5721 | Four Deadly Sins | 25 | completed | 2413.8 | 2674.4 | 260.6 |
| 5720 | The Dead Walking | 25 | completed | 2678.1 | 3136.6 | 458.5 |
| 5717 | No Man Left For Dead | 25 | completed | 3137.7 | 3277.5 | 139.8 |
| 5723 | Walking on Eggshells | 25 | completed | 3278.1 | 3308.0 | 29.9 |
| 5890 | Tempest Tides | 28 | completed | 3306.7 | 4021.6 | 715.0 |
| 5888 | Into the Undertow | 27 | completed | 4022.3 | 5780.8 | 1758.5 |
| 5892 | Darkwater Abyss | 27 | completed | 5781.4 | 6007.0 | 225.7 |
| 5896 | Primal Powers and Triton's Dread | 27 | completed | 6007.7 | 6083.4 | 75.7 |
| 5898 | Stirring Interstellar Waves | 27 | completed | 6084.2 | 6089.8 | 5.6 |
| 5894 | Splitting the Spatial Sea | 28 | completed | 6090.4 | 6606.4 | 516.0 |
| 5900 | Pathway to Pell | 28 | completed | 6607.2 | 6608.4 | 1.2 |
| 5849 | Changing of the Tides | 28 | completed | 6609.0 | 6701.0 | 92.0 |
| 5882 | Converted Casualties | 28 | completed | 6701.6 | 8118.8 | 1417.2 |
| 5850 | Leaking Propaganda | 28 | completed | 8119.4 | 8318.8 | 199.4 |
| 5851 | Unwavering Faith | 28 | completed | 8319.4 | 8563.7 | 244.4 |
| 5852 | Offerings from the Deep | 28 | completed | 8564.5 | 8672.0 | 107.5 |
| 5853 | The Calmwater Ritual | 28 | accepted | 8672.6 |  |  |
| 5838 | Exotic Furs | 26 | completed | 8755.7 | 9207.1 | 451.5 |
| 5840 | ZubbleBubble Trouble | 26 | completed | 9207.7 | 10065.1 | 857.4 |
| 6836 | Expedition: Help Request | 28 | completed | 10116.6 | 10124.6 | 8.0 |
| 6837 | Expedition: Rage Logic | 28 | completed | 10125.2 | 10127.9 | 2.6 |
| 5884 | Disrupting Deadly Interrogations | 28 | completed | 10129.5 | 10240.4 | 110.9 |
| 5839 | On The Rocks | 26 | completed | 10273.4 | 11024.4 | 750.9 |
| 5832 | The Intern | 26 | completed | 11025.6 | 11030.7 | 5.2 |
| 5833 | Abduction Junction | 26 | completed | 11031.3 | 11318.7 | 287.4 |
| 5834 | Minimizing Losses | 26 | completed | 11319.4 | 12623.9 | 1304.5 |
| 5835 | Creative Marketing | 26 | accepted | 12624.5 |  |  |
| 6025 | Calculated Hostility | 26 | completed | 12719.4 | 13133.4 | 414.0 |
| 8818 | An All-Consuming Passion | 25 | accepted | 13134.7 |  |  |
| 7332 | A Real Fixer-Upper | 25 | completed | 14221.7 | 14845.5 | 623.8 |
| 5718 | Extra Crispy | 25 | completed | 14846.4 | 14953.8 | 107.5 |
| 5719 | If You Can't Beat Them, Blow Them Up | 25 | completed | 14954.4 | 15020.9 | 66.5 |
| 5700 | Mutagenocide | 25 | completed | 15024.8 | 15403.6 | 378.8 |
| 5702 | Datachrons of the Departed | 25 | completed | 15409.3 | 15779.7 | 370.4 |
| 5727 | Mutually Assured Destruction | 25 | accepted | 15780.3 |  |  |
| 5722 | Road Kill | 25 | completed | 15899.6 | 16092.3 | 192.7 |
| 8817 | The Squirg and I | 25 | completed | 16142.3 | 16633.7 | 491.4 |
| 5586 | Deep Sea Diving | 25 | accepted | 16634.9 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5576 Redmoon's Reekage | the objective didn't advance in three tries | {:spell, 30832, []}; objective text: "Use Migisi's stinkbombs on Redmoon Marauders"; progress 0/10 after 3 attempts (10 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 5725 Critical Condition | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 5723 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5853 The Calmwater Ritual | the objective didn't advance in three tries | talk [25575]; objective text: "Give the $(vitem=28) to the $m(creature=34846)"; progress 1/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5835 Creative Marketing | the objective didn't advance in three tries | activate [31757, 26359]; objective text: "Use the $(creature=26359)"; progress 12/22 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8818 An All-Consuming Passion | the objective didn't advance in three tries | activate [46429]; objective text: "Lure the $(creature=46429) back to $(creature=46676)"; progress 0/1 after 3 attempts (213 s last) |  |
| unsupported_objective | 1 | 5727 Mutually Assured Destruction | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Escape the Terraformer!"; progress 0/1 after 1 attempts (11 s last) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 6
- activations: 203
- amps_taken: 27
- attackers_cleared: 86
- bags_equipped: 0
- bags_full: 42
- cast_refused_0x33: 626
- cast_refused_0xB6: 1015
- cast_refused_0xD: 40
- cast_refused_0xF: 2
- casts: 9428
- client_packets_received: 605903
- combat_log_entries: 59515
- creatures_avoided: 1
- csi_answered: 16
- deaths: 13
- equipped_upgrades: 13
- fight_notes: 40
- fight_seconds: 9733
- fight_secs_died: 4
- fight_secs_futile: 843
- fight_secs_killed: 6486
- fight_secs_timeout: 2400
- fights_died: 3
- fights_futile: 37
- fights_killed: 297
- fights_timeout: 40
- fights_unfinished: 80
- gm_commands: 12
- group_quests_skipped: 5
- heals_cast: 774
- holocrypt_wakes: 12
- items_discarded: 188
- items_sold: 52
- junk_deleted: 134
- kills: 297
- loot_granted: 731
- loot_offered: 733
- metres_straight: 44757.09849166491
- metres_walked: 44400.95582208892
- move_corrections: 2
- objective_attempts: 147
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 4
- quest_abilities_granted: 20
- quest_abilities_removed: 1
- quest_ability_casts: 16
- quests_completed: 48
- repairs: 2
- rest_heals: 125
- retreats: 3
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 98, 'ZoneChange': 3, 'untagged': 1}
- side_content_checks: 1
- side_content_foreign_world: 1
- spell_cast_notes: 11
- spells_started: 72651
- taxi_gate_other_world: 1
- taxi_no_no_node_near_target: 45
- taxi_no_no_vendor_in_reach: 176
- taxi_notes: 80
- teleports: 34
- time_combat_s: 9922
- time_dialog_s: 94
- time_housekeeping_s: 51
- time_loot_s: 246
- time_overhead_s: 788
- time_pump_s: 16659
- time_recover_s: 894
- time_stuck_s: 1281
- time_travel_s: 4626
- time_using_s: 501
- travel_calls: 222
- turn_in_room_made: 0
- units_credited: 185
- units_missed: 28
- vacuums: 301
- xp_gm: 934600
- xp_kill: 600475
- xp_kill_events: 277
- xp_other: 59759
- xp_quest: 622310
- xp_rest_bonus: 0
- zone_changes: 124
