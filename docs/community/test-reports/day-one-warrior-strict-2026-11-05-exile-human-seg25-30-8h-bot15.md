# Day one: warrior (Exile), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 30: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `5ff2d1a7` |
| Race | human |
| Start | veteran |
| Segment | levels 25 to 30: A segment of a lane: the character was created at level 25 by a test command and placed at the start point, and was levelled to level 30. The levels before it were not played in this run. |
| Result | reached_target, level 30 of 30 |
| Runtime | 18830.7 s (budget 28800 s) |
| Quests | 52 completed of 57 attempted |
| Deaths | 18 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 9.0 |
| 26 | 942.0 |
| 27 | 3903.5 |
| 28 | 6882.5 |
| 29 | 9023.4 |
| 30 | 18830.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5823 | Into Augment Facility X426 | 28 | completed | 23.9 | 542.9 | 519.0 |
| 5934 | The Beckoning Hand  | 28 | completed | 561.9 | 562.5 | 0.6 |
| 5826 | The Fall of the Ascendancy | 28 | completed | 577.8 | 630.1 | 52.3 |
| 5825 | Destroying Corrupting Tools | 28 | completed | 630.9 | 779.6 | 148.7 |
| 5824 | Indoctrination Denied | 28 | completed | 780.2 | 860.4 | 80.2 |
| 5827 | Meeting with Metal Maw Prime | 28 | completed | 861.1 | 942.0 | 80.9 |
| 5932 | The Rending of Belle | 28 | completed | 992.2 | 1186.3 | 194.1 |
| 8767 | Back to Thayd | 28 | completed | 1242.5 | 1247.8 | 5.3 |
| 8730 | Report to Walker's Landing | 29 | achieved | 1254.4 |  |  |
| 5838 | Exotic Furs | 26 | completed | 1260.9 | 1659.1 | 398.2 |
| 5840 | ZubbleBubble Trouble | 26 | completed | 1659.7 | 2074.9 | 415.2 |
| 5839 | On The Rocks | 26 | completed | 2075.9 | 3093.9 | 1018.0 |
| 5849 | Changing of the Tides | 28 | completed | 3134.2 | 3225.8 | 91.5 |
| 5882 | Converted Casualties | 28 | completed | 3226.5 | 4227.5 | 1001.0 |
| 5850 | Leaking Propaganda | 28 | completed | 4228.2 | 4415.7 | 187.5 |
| 5851 | Unwavering Faith | 28 | completed | 4416.4 | 4645.1 | 228.8 |
| 5852 | Offerings from the Deep | 28 | completed | 4646.9 | 4754.5 | 107.5 |
| 5853 | The Calmwater Ritual | 28 | accepted | 4755.2 |  |  |
| 5832 | The Intern | 26 | completed | 4850.4 | 4855.6 | 5.2 |
| 5833 | Abduction Junction | 26 | completed | 4856.3 | 5131.2 | 274.9 |
| 5834 | Minimizing Losses | 26 | completed | 5131.9 | 6183.5 | 1051.7 |
| 5835 | Creative Marketing | 26 | completed | 6184.2 | 6581.8 | 397.7 |
| 6025 | Calculated Hostility | 26 | completed | 6582.6 | 6882.5 | 299.9 |
| 5836 | You're Fired! | 26 | completed | 6883.3 | 6936.6 | 53.3 |
| 5841 | Hostile Takeover | 26 | completed | 6947.4 | 6973.8 | 26.5 |
| 5945 | Glacial Relations | 27 | completed | 6974.5 | 6975.7 | 1.2 |
| 5887 | Into the Undertow | 27 | completed | 6978.4 | 7996.8 | 1018.4 |
| 5893 | Splitting the Spatial Sea | 28 | completed | 7997.6 | 8666.8 | 669.2 |
| 5891 | Darkwater Abyss | 27 | completed | 8667.7 | 8954.2 | 286.5 |
| 5895 | Primal Powers and Triton's Dread | 27 | completed | 8954.9 | 9023.4 | 68.5 |
| 5897 | Stirring Interstellar Waves | 27 | completed | 9024.2 | 9029.8 | 5.6 |
| 5899 | Pathway to Pell | 28 | completed | 9030.6 | 9031.8 | 1.2 |
| 5884 | Disrupting Deadly Interrogations | 28 | completed | 9033.1 | 9129.1 | 96.0 |
| 6836 | Expedition: Help Request | 28 | completed | 9130.6 | 9138.3 | 7.8 |
| 6837 | Expedition: Rage Logic | 28 | completed | 9139.0 | 9141.6 | 2.6 |
| 5889 | Tempest Tides | 28 | completed | 9180.7 | 9666.4 | 485.7 |
| 8811 | The Squirg and I | 25 | completed | 9703.5 | 10480.0 | 776.5 |
| 5706 | For Science | 25 | completed | 10547.4 | 10570.5 | 23.1 |
| 5533 | The Dead Walking | 25 | completed | 10576.5 | 11149.4 | 572.9 |
| 5534 | Four Deadly Sins | 25 | completed | 11150.1 | 11603.1 | 453.0 |
| 5530 | No Man Left For Dead | 25 | completed | 11609.1 | 11689.0 | 79.9 |
| 5531 | Extra Crispy | 25 | completed | 11689.7 | 11916.3 | 226.6 |
| 5532 | If You Can't Beat Them, Blow Them Up | 25 | completed | 11917.0 | 12045.8 | 128.7 |
| 5699 | Mutagenocide | 25 | completed | 12046.4 | 13273.1 | 1226.7 |
| 5536 | Walking on Eggshells | 25 | completed | 13273.9 | 13366.5 | 92.6 |
| 8806 | An All-Consuming Passion | 25 | accepted | 13323.1 |  |  |
| 7331 | A Real Fixer-Upper | 25 | completed | 13848.6 | 14380.3 | 531.7 |
| 5689 | Datachrons of the Departed | 25 | completed | 14386.3 | 14825.8 | 439.5 |
| 5707 | Mutually Assured Destruction | 25 | completed | 14826.5 | 15000.1 | 173.7 |
| 5655 | Here They Come | 25 | accepted | 15017.3 |  |  |
| 5535 | Road Kill | 25 | completed | 15064.3 | 15211.1 | 146.8 |
| 5705 | Critical Condition | 25 | completed | 15248.1 | 15428.9 | 180.7 |
| 5586 | Deep Sea Diving | 25 | completed | 15478.4 | 16750.1 | 1271.7 |
| 5587 | Blood Moonshine | 25 | completed | 16750.8 | 17716.3 | 965.4 |
| 9212 | Wigwalli Treasure | 25 | accepted | 17720.7 |  |  |
| 10591 | Redmoon Recon | 25 | completed | 17727.8 | 18580.6 | 852.8 |
| 5578 | Portside of Starboard | 25 | completed | 18606.8 | 18830.2 | 223.4 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_receiver | 1 | 8730 Report to Walker's Landing | no receiver spawned in the worlds played | receivers [38561] ("Researcher Dunfield") have no spawn in any world played ([51, 22]) and the quest can't be turned in by communicator |  |
| objective_stuck | 1 | 5853 The Calmwater Ritual | the objective didn't advance in three tries | talk [25575]; objective text: "Give the $(vitem=28) to the $m(creature=34846)"; progress 1/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5536 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8806 An All-Consuming Passion | the objective didn't advance in three tries | activate [56731]; objective text: "Lure the $(creature=46429) to $(creature=46440)"; progress 0/1 after 3 attempts (0 s last) |  |
| event_objective | 3 | 5655  | a public event objective (CompleteEvent) | CompleteEvent 163: public event objective | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5655 Here They Come | the objective didn't advance in three tries | {:event, 163}; objective text: "Ignite 2nd Signal Flare and repel Zombies"; progress 0/1 after 3 attempts (0 s last) | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| unsupported_objective | 1 | 9212 Wigwalli Treasure | an objective type nothing drives | {:unsupported, "CollectItem 27373 without a TargetGroup (gathering, salvage or crafting)"}; objective text: "Find a Wigwalli Buried Shiny"; progress 0/1 after 1 attempts (0 s last) |  |

## Counters

- action_set_updates: 6
- activations: 217
- amps_taken: 27
- attackers_cleared: 77
- bags_equipped: 0
- bags_full: 42
- cast_refused_0x33: 131
- cast_refused_0xA6: 1
- cast_refused_0xD: 130
- cast_refused_0xF: 377
- casts: 14243
- client_packets_received: 665454
- combat_log_entries: 62256
- creatures_avoided: 5
- csi_answered: 16
- deaths: 18
- equipped_upgrades: 17
- fight_notes: 40
- fight_seconds: 9384
- fight_secs_died: 265
- fight_secs_futile: 2170
- fight_secs_killed: 5509
- fight_secs_timeout: 1440
- fights_died: 14
- fights_futile: 93
- fights_killed: 287
- fights_timeout: 24
- fights_unfinished: 131
- gm_commands: 12
- group_quests_skipped: 17
- holocrypt_wakes: 15
- items_discarded: 192
- items_sold: 80
- junk_deleted: 165
- kills: 287
- loot_granted: 763
- loot_offered: 791
- metres_straight: 58611.29097658195
- metres_walked: 58611.29097248568
- move_corrections: 3
- objective_attempts: 158
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 550
- quest_abilities_granted: 7
- quest_abilities_removed: 1
- quest_ability_casts: 14
- quests_completed: 52
- repairs: 5
- retreats: 2
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Challenge': 120, 'MoveCheck': 2, 'ZoneChange': 15, 'untagged': 3}
- side_content_checks: 2
- side_content_foreign_world: 2
- spell_cast_notes: 14
- spells_started: 76806
- taxi_gate_other_world: 3
- taxi_no_no_node_near_target: 68
- taxi_no_no_vendor_in_reach: 195
- taxi_notes: 80
- teleports: 29
- time_combat_s: 9625
- time_dialog_s: 35
- time_housekeeping_s: 50
- time_loot_s: 252
- time_overhead_s: 884
- time_pump_s: 18368
- time_recover_s: 1353
- time_stuck_s: 1333
- time_travel_s: 6115
- time_using_s: 516
- travel_calls: 266
- turn_in_room_made: 0
- units_credited: 209
- units_missed: 28
- vacuums: 303
- xp_gm: 934600
- xp_kill: 513883
- xp_kill_events: 232
- xp_other: 56982
- xp_quest: 707152
- xp_rest_bonus: 0
- zone_changes: 158
