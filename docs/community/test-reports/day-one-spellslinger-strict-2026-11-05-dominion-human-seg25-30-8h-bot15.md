# Day one: spellslinger (Dominion), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 30: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `5ff2d1a7` |
| Race | human |
| Start | veteran |
| Segment | levels 25 to 30: A segment of a lane: the character was created at level 25 by a test command and placed at the start point, and was levelled to level 30. The levels before it were not played in this run. |
| Result | reached_target, level 30 of 30 |
| Runtime | 22353.4 s (budget 28800 s) |
| Quests | 53 completed of 60 attempted |
| Deaths | 29 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 12.3 |
| 26 | 1396.8 |
| 27 | 3258.4 |
| 28 | 6543.5 |
| 29 | 8875.3 |
| 30 | 22353.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5823 | Into Augment Facility X426 | 28 | completed | 50.9 | 849.9 | 799.0 |
| 5934 | The Beckoning Hand  | 28 | completed | 868.8 | 869.4 | 0.6 |
| 5826 | The Fall of the Ascendancy | 28 | completed | 885.4 | 943.6 | 58.2 |
| 5825 | Destroying Corrupting Tools | 28 | completed | 944.5 | 1130.4 | 185.9 |
| 5824 | Indoctrination Denied | 28 | completed | 1131.1 | 1315.2 | 184.1 |
| 5827 | Meeting with Metal Maw Prime | 28 | completed | 1315.8 | 1396.8 | 81.0 |
| 5838 | Exotic Furs | 26 | completed | 1473.7 | 1706.3 | 232.6 |
| 5840 | ZubbleBubble Trouble | 26 | completed | 1706.9 | 2078.6 | 371.8 |
| 5839 | On The Rocks | 26 | completed | 2079.6 | 2655.6 | 576.0 |
| 5849 | Changing of the Tides | 28 | completed | 2695.9 | 2787.3 | 91.4 |
| 5882 | Converted Casualties | 28 | completed | 2788.0 | 3258.4 | 470.5 |
| 5850 | Leaking Propaganda | 28 | completed | 3259.3 | 3459.7 | 200.4 |
| 5851 | Unwavering Faith | 28 | completed | 3461.2 | 3563.5 | 102.3 |
| 5852 | Offerings from the Deep | 28 | completed | 3564.3 | 3671.8 | 107.5 |
| 5853 | The Calmwater Ritual | 28 | accepted | 3672.4 |  |  |
| 5832 | The Intern | 26 | completed | 3767.7 | 3772.9 | 5.3 |
| 5833 | Abduction Junction | 26 | completed | 3773.5 | 4212.7 | 439.2 |
| 5834 | Minimizing Losses | 26 | completed | 4213.3 | 5579.7 | 1366.3 |
| 5835 | Creative Marketing | 26 | completed | 5599.3 | 5983.8 | 384.5 |
| 6025 | Calculated Hostility | 26 | completed | 6008.7 | 6454.4 | 445.7 |
| 5836 | You're Fired! | 26 | completed | 6455.8 | 6506.6 | 50.8 |
| 5841 | Hostile Takeover | 26 | completed | 6517.2 | 6543.5 | 26.4 |
| 5946 | Glacial Relations | 27 | completed | 6544.6 | 6545.8 | 1.2 |
| 5890 | Tempest Tides | 28 | completed | 6548.9 | 7134.2 | 585.2 |
| 5888 | Into the Undertow | 27 | completed | 7134.8 | 8267.1 | 1132.3 |
| 5892 | Darkwater Abyss | 27 | completed | 8267.8 | 8495.9 | 228.2 |
| 5896 | Primal Powers and Triton's Dread | 27 | completed | 8496.5 | 8641.6 | 145.1 |
| 5898 | Stirring Interstellar Waves | 27 | completed | 8642.5 | 8648.0 | 5.6 |
| 5894 | Splitting the Spatial Sea | 28 | completed | 8648.7 | 9225.4 | 576.7 |
| 5900 | Pathway to Pell | 28 | completed | 9226.2 | 9227.4 | 1.2 |
| 5884 | Disrupting Deadly Interrogations | 28 | completed | 9228.6 | 9354.5 | 125.9 |
| 8768 | Return to Illium | 28 | completed | 9355.9 | 9359.9 | 4.1 |
| 6836 | Expedition: Help Request | 28 | completed | 9361.2 | 9369.1 | 7.9 |
| 6837 | Expedition: Rage Logic | 28 | completed | 9369.7 | 9372.5 | 2.8 |
| 8818 | An All-Consuming Passion | 25 | accepted | 9402.6 |  |  |
| 7332 | A Real Fixer-Upper | 25 | completed | 10944.9 | 12042.1 | 1097.2 |
| 5721 | Four Deadly Sins | 25 | completed | 12043.5 | 12347.2 | 303.7 |
| 5720 | The Dead Walking | 25 | completed | 12350.6 | 12980.4 | 629.8 |
| 5717 | No Man Left For Dead | 25 | completed | 12981.4 | 13067.3 | 85.9 |
| 5723 | Walking on Eggshells | 25 | completed | 13067.9 | 13174.1 | 106.2 |
| 8817 | The Squirg and I | 25 | achieved | 13123.8 |  |  |
| 5726 | For Science | 25 | completed | 13893.9 | 13909.8 | 15.9 |
| 5718 | Extra Crispy | 25 | completed | 13915.0 | 14022.3 | 107.3 |
| 5719 | If You Can't Beat Them, Blow Them Up | 25 | completed | 14022.9 | 14116.8 | 93.9 |
| 5700 | Mutagenocide | 25 | completed | 14117.4 | 15315.4 | 1198.0 |
| 5702 | Datachrons of the Departed | 25 | completed | 15321.0 | 15671.0 | 350.0 |
| 5727 | Mutually Assured Destruction | 25 | accepted | 15671.7 |  |  |
| 5725 | Critical Condition | 25 | completed | 15802.0 | 16867.2 | 1065.2 |
| 5722 | Road Kill | 25 | completed | 16897.0 | 17027.9 | 130.9 |
| 5578 | Portside of Starboard | 25 | completed | 17079.0 | 17287.6 | 208.7 |
| 5571 | Treasure Hunter in Trouble | 25 | completed | 17316.7 | 17317.3 | 0.6 |
| 5572 | Charting the Course | 25 | completed | 17317.9 | 17326.8 | 8.8 |
| 5574 | In the Bosun's Brig | 25 | completed | 17327.4 | 17393.4 | 66.0 |
| 5576 | Redmoon's Reekage | 25 | accepted | 17394.1 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 17418.9 | 17499.1 | 80.2 |
| 5587 | Blood Moonshine | 25 | completed | 17529.9 | 19048.5 | 1518.5 |
| 9212 | Wigwalli Treasure | 25 | accepted | 19054.0 |  |  |
| 10566 | Redmoon Recon | 25 | completed | 19060.9 | 20766.4 | 1705.5 |
| 5544 | The Complete Guest List | 25 | completed | 20810.3 | 20911.1 | 100.8 |
| 5545 | The Lighting of the Lanterns | 25 | accepted | 20911.7 |  |  |
| 8109 | A Loyal Subject | 28 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 8109 A Loyal Subject | a creature the quest needs has no spawn in the world data | quest giver 40432 (Scientist Bizi) not found live near {1939, -1029, 724} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 5853 The Calmwater Ritual | the objective didn't advance in three tries | talk [25575]; objective text: "Give the $(vitem=28) to the $m(creature=34846)"; progress 1/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8818 An All-Consuming Passion | the objective didn't advance in three tries | activate [46429]; objective text: "Lure the $(creature=46429) back to $(creature=46676)"; progress 0/1 after 3 attempts (414 s last) |  |
| objective_stuck | 1 | 5723 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 8817 The Squirg and I | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| unsupported_objective | 1 | 5727 Mutually Assured Destruction | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Escape the Terraformer!"; progress 0/1 after 1 attempts (11 s last) |  |
| objective_stuck | 1 | 5576 Redmoon's Reekage | the objective didn't advance in three tries | {:spell, 30832, []}; objective text: "Use Migisi's stinkbombs on Redmoon Marauders"; progress 0/10 after 3 attempts (10 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| unsupported_objective | 1 | 9212 Wigwalli Treasure | an objective type nothing drives | {:unsupported, "CollectItem 27373 without a TargetGroup (gathering, salvage or crafting)"}; objective text: "Find a Wigwalli Buried Shiny"; progress 0/1 after 1 attempts (0 s last) |  |

## Counters

- action_set_updates: 6
- activations: 226
- amps_taken: 27
- attackers_cleared: 75
- bags_equipped: 0
- bags_full: 36
- cast_refused_0xA7: 158
- cast_refused_0xF: 526
- casts: 9610
- client_packets_received: 844353
- combat_log_entries: 75166
- creatures_avoided: 4
- csi_answered: 16
- deaths: 29
- equipped_upgrades: 15
- fight_notes: 40
- fight_seconds: 11661
- fight_secs_died: 276
- fight_secs_goal: 0
- fight_secs_killed: 7545
- fight_secs_timeout: 3840
- fights_died: 14
- fights_goal: 2
- fights_killed: 320
- fights_timeout: 64
- fights_unfinished: 80
- gm_commands: 12
- group_quests_skipped: 5
- heals_cast: 603
- holocrypt_wakes: 25
- items_discarded: 179
- items_sold: 112
- junk_deleted: 144
- kills: 320
- loot_granted: 806
- loot_offered: 817
- metres_straight: 65213.63878691381
- metres_walked: 65170.484866684754
- move_corrections: 2
- objective_attempts: 168
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 5
- quest_abilities_granted: 8
- quest_abilities_removed: 1
- quest_ability_casts: 17
- quests_completed: 53
- repairs: 7
- repairs_refused: 1
- rest_heals: 150
- retreats: 5
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Challenge': 127, 'MoveCheck': 1, 'Repair': 1, 'ZoneChange': 7, 'untagged': 1}
- side_content_checks: 1
- side_content_foreign_world: 1
- spell_cast_notes: 12
- spells_started: 104143
- taxi_gate_other_world: 1
- taxi_no_no_node_near_target: 91
- taxi_no_no_vendor_in_reach: 213
- taxi_notes: 80
- teleports: 28
- time_combat_s: 11870
- time_dialog_s: 66
- time_housekeeping_s: 61
- time_loot_s: 274
- time_overhead_s: 653
- time_pump_s: 21831
- time_recover_s: 1999
- time_stuck_s: 2484
- time_travel_s: 6877
- time_using_s: 554
- travel_calls: 305
- turn_in_room_made: 0
- units_credited: 209
- units_missed: 27
- vacuums: 327
- xp_gm: 934600
- xp_kill: 512856
- xp_kill_events: 227
- xp_other: 62511
- xp_quest: 696394
- xp_rest_bonus: 0
- zone_changes: 187
