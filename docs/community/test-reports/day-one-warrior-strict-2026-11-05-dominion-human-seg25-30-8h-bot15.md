# Day one: warrior (Dominion), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 30: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `5ff2d1a7` |
| Race | human |
| Start | veteran |
| Segment | levels 25 to 30: A segment of a lane: the character was created at level 25 by a test command and placed at the start point, and was levelled to level 30. The levels before it were not played in this run. |
| Result | reached_target, level 30 of 30 |
| Runtime | 18424.2 s (budget 28800 s) |
| Quests | 65 completed of 73 attempted |
| Deaths | 11 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.0 |
| 26 | 1177.6 |
| 27 | 3910.9 |
| 28 | 5301.9 |
| 29 | 7572.1 |
| 30 | 18423.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5823 | Into Augment Facility X426 | 28 | completed | 18.9 | 782.0 | 763.0 |
| 5934 | The Beckoning Hand  | 28 | completed | 801.1 | 801.7 | 0.6 |
| 5826 | The Fall of the Ascendancy | 28 | completed | 817.1 | 869.9 | 52.8 |
| 5825 | Destroying Corrupting Tools | 28 | completed | 870.7 | 1030.0 | 159.4 |
| 5824 | Indoctrination Denied | 28 | completed | 1030.6 | 1177.6 | 147.0 |
| 5827 | Meeting with Metal Maw Prime | 28 | completed | 1178.4 | 1259.5 | 81.1 |
| 8109 | A Loyal Subject | 28 | completed | 1281.2 | 1346.9 | 65.6 |
| 8768 | Return to Illium | 28 | completed | 1402.8 | 1406.7 | 3.9 |
| 5669 | Convoy to Wigwalli | 25 | completed | 1459.2 | 1460.4 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 1461.0 | 1472.4 | 11.4 |
| 5572 | Charting the Course | 25 | completed | 1473.0 | 1482.0 | 9.0 |
| 5574 | In the Bosun's Brig | 25 | completed | 1482.6 | 1539.8 | 57.2 |
| 5578 | Portside of Starboard | 25 | completed | 1540.6 | 1743.0 | 202.4 |
| 5576 | Redmoon's Reekage | 25 | accepted | 1743.9 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 1768.6 | 1989.0 | 220.4 |
| 5725 | Critical Condition | 25 | achieved | 2010.4 |  |  |
| 5726 | For Science | 25 | completed | 2824.0 | 2841.8 | 17.8 |
| 5721 | Four Deadly Sins | 25 | completed | 2846.8 | 3118.4 | 271.6 |
| 5720 | The Dead Walking | 25 | completed | 3119.1 | 3430.3 | 311.3 |
| 5717 | No Man Left For Dead | 25 | completed | 3431.3 | 3538.8 | 107.5 |
| 5723 | Walking on Eggshells | 25 | completed | 3540.2 | 3570.1 | 29.8 |
| 5890 | Tempest Tides | 28 | completed | 3568.9 | 3928.8 | 359.9 |
| 5888 | Into the Undertow | 27 | completed | 3929.9 | 4712.3 | 782.4 |
| 5892 | Darkwater Abyss | 27 | completed | 4712.9 | 4863.5 | 150.5 |
| 5896 | Primal Powers and Triton's Dread | 27 | completed | 4864.1 | 4897.1 | 33.0 |
| 5898 | Stirring Interstellar Waves | 27 | completed | 4897.8 | 4903.4 | 5.6 |
| 5894 | Splitting the Spatial Sea | 28 | completed | 4904.0 | 5301.7 | 397.7 |
| 5900 | Pathway to Pell | 28 | completed | 5302.7 | 5303.9 | 1.2 |
| 5849 | Changing of the Tides | 28 | completed | 5304.5 | 5396.5 | 92.0 |
| 5882 | Converted Casualties | 28 | completed | 5397.1 | 5817.3 | 420.1 |
| 5850 | Leaking Propaganda | 28 | completed | 5817.9 | 6024.7 | 206.8 |
| 5851 | Unwavering Faith | 28 | completed | 6025.3 | 6109.2 | 83.9 |
| 5852 | Offerings from the Deep | 28 | completed | 6110.0 | 6217.2 | 107.2 |
| 5853 | The Calmwater Ritual | 28 | accepted | 6217.8 |  |  |
| 5838 | Exotic Furs | 26 | completed | 6300.7 | 6662.1 | 361.4 |
| 5840 | ZubbleBubble Trouble | 26 | completed | 6662.8 | 6965.1 | 302.3 |
| 5839 | On The Rocks | 26 | completed | 6966.0 | 7592.0 | 626.0 |
| 5884 | Disrupting Deadly Interrogations | 28 | completed | 7625.1 | 7758.3 | 133.2 |
| 6836 | Expedition: Help Request | 28 | completed | 7759.5 | 7767.5 | 8.0 |
| 6837 | Expedition: Rage Logic | 28 | completed | 7768.1 | 7770.7 | 2.6 |
| 8818 | An All-Consuming Passion | 25 | accepted | 7800.3 |  |  |
| 7332 | A Real Fixer-Upper | 25 | completed | 8781.1 | 9048.1 | 267.0 |
| 5718 | Extra Crispy | 25 | completed | 9049.0 | 9156.5 | 107.5 |
| 5719 | If You Can't Beat Them, Blow Them Up | 25 | completed | 9157.1 | 9290.9 | 133.8 |
| 5700 | Mutagenocide | 25 | completed | 9291.5 | 10086.7 | 795.2 |
| 5702 | Datachrons of the Departed | 25 | completed | 10092.4 | 10657.4 | 565.1 |
| 5727 | Mutually Assured Destruction | 25 | accepted | 10658.0 |  |  |
| 5722 | Road Kill | 25 | completed | 10879.8 | 11053.5 | 173.7 |
| 8817 | The Squirg and I | 25 | accepted | 11103.6 |  |  |
| 5586 | Deep Sea Diving | 25 | completed | 11104.8 | 12709.6 | 1604.7 |
| 5587 | Blood Moonshine | 25 | completed | 12710.2 | 13820.9 | 1110.7 |
| 9212 | Wigwalli Treasure | 25 | accepted | 13826.2 |  |  |
| 10566 | Redmoon Recon | 25 | completed | 13833.1 | 14846.9 | 1013.8 |
| 5544 | The Complete Guest List | 25 | completed | 14890.8 | 14991.8 | 100.9 |
| 5545 | The Lighting of the Lanterns | 25 | completed | 14992.4 | 16172.8 | 1180.4 |
| 5546 | Something Old, New, Eldan, and Blue | 25 | completed | 16178.4 | 16364.2 | 185.8 |
| 5543 | Bountiful Floral Bouquet | 25 | completed | 16364.8 | 16572.8 | 208.0 |
| 5539 | Where Have All the Groomsmen Gone? | 25 | completed | 16574.2 | 16643.8 | 69.6 |
| 5540 | Shattered in the Snow | 25 | completed | 16644.4 | 16707.5 | 63.1 |
| 5541 | Not Without a Fight | 25 | completed | 16708.1 | 17158.5 | 450.4 |
| 5542 | The Stolen Engagement Shiny | 25 | completed | 17159.2 | 17251.6 | 92.4 |
| 5547 | A Shiny Wedding at Last | 25 | completed | 17254.2 | 17298.0 | 43.8 |
| 5588 | A Frosty Request | 25 | completed | 17341.6 | 17432.9 | 91.2 |
| 5716 | Priorities | 25 | accepted | 17438.8 |  |  |
| 5585 | Spring After Sprouts | 25 | completed | 17555.5 | 17584.5 | 29.0 |
| 5411 | Proof of the Fallen | 23 | completed | 17624.8 | 17666.7 | 41.9 |
| 5364 | Toxic Test Bed | 23 | completed | 17667.3 | 17667.9 | 0.6 |
| 5343 | Hazmat Training Course | 23 | completed | 17668.5 | 17689.7 | 21.2 |
| 5344 | Research Reclamation | 23 | completed | 17690.3 | 17769.6 | 79.2 |
| 5347 | Toxin Feeders | 23 | completed | 17770.2 | 18011.9 | 241.8 |
| 5353 | Data Recovery | 23 | completed | 18022.4 | 18146.1 | 123.8 |
| 5348 | Neurotoxin Samples | 23 | completed | 18148.7 | 18373.8 | 225.0 |
| 5349 | Reclaiming the Lower Levels | 23 | completed | 18374.5 | 18423.8 | 49.3 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5576 Redmoon's Reekage | the objective didn't advance in three tries | {:spell, 30832, []}; objective text: "Use Migisi's stinkbombs on Redmoon Marauders"; progress 0/10 after 3 attempts (10 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 5725 Critical Condition | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 5723 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5853 The Calmwater Ritual | the objective didn't advance in three tries | talk [25575]; objective text: "Give the $(vitem=28) to the $m(creature=34846)"; progress 1/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8818 An All-Consuming Passion | the objective didn't advance in three tries | activate [46429]; objective text: "Lure the $(creature=46429) back to $(creature=46676)"; progress 0/1 after 3 attempts (291 s last) |  |
| unsupported_objective | 1 | 5727 Mutually Assured Destruction | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Escape the Terraformer!"; progress 0/1 after 1 attempts (11 s last) |  |
| objective_stuck | 1 | 8817 The Squirg and I | the objective didn't advance in three tries | {:spell, 45317, [24033]}; objective text: "Use the $(creature=46520) on Exile players and troops"; progress 0/10 after 3 attempts (0 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| unsupported_objective | 1 | 9212 Wigwalli Treasure | an objective type nothing drives | {:unsupported, "CollectItem 27373 without a TargetGroup (gathering, salvage or crafting)"}; objective text: "Find a Wigwalli Buried Shiny"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 5716 Priorities | the objective didn't advance in three tries | activate [25120]; objective text: "Take Kezzia's Mount"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_updates: 6
- activations: 235
- amps_taken: 27
- attackers_cleared: 75
- bags_equipped: 0
- bags_full: 50
- cast_refused_0x33: 123
- cast_refused_0xD: 117
- cast_refused_0xF: 372
- casts: 13910
- client_packets_received: 620287
- combat_log_entries: 55345
- creatures_avoided: 3
- csi_answered: 26
- deaths: 11
- equipped_upgrades: 16
- fight_notes: 40
- fight_seconds: 9156
- fight_secs_died: 117
- fight_secs_futile: 1705
- fight_secs_killed: 6014
- fight_secs_timeout: 1320
- fights_died: 9
- fights_futile: 73
- fights_killed: 305
- fights_timeout: 22
- fights_unfinished: 104
- gm_commands: 12
- group_quests_skipped: 5
- holocrypt_wakes: 10
- items_discarded: 214
- items_sold: 76
- junk_deleted: 178
- kills: 305
- loot_granted: 826
- loot_offered: 841
- metres_straight: 60831.3458512503
- metres_walked: 60323.034425905746
- objective_attempts: 177
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 534
- purchases: 1
- quest_abilities_granted: 14
- quest_abilities_removed: 1
- quest_ability_casts: 8
- quests_completed: 65
- repairs: 4
- retreats: 7
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Challenge': 125, 'MoveCheck': 1, 'ZoneChange': 3, 'untagged': 2}
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 70538
- taxi_gate_other_world: 1
- taxi_no_no_node_near_target: 79
- taxi_no_no_vendor_in_reach: 250
- taxi_notes: 80
- teleports: 48
- time_combat_s: 9362
- time_dialog_s: 102
- time_housekeeping_s: 54
- time_loot_s: 265
- time_overhead_s: 929
- time_pump_s: 18008
- time_recover_s: 780
- time_stuck_s: 1567
- time_travel_s: 6259
- time_using_s: 672
- travel_calls: 330
- turn_in_room_made: 0
- units_credited: 229
- units_missed: 12
- vacuums: 318
- xp_gm: 934600
- xp_kill: 495667
- xp_kill_events: 219
- xp_other: 81691
- xp_quest: 692343
- xp_rest_bonus: 0
- zone_changes: 174
