# Day one: medic (Exile), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 30: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `5ff2d1a7` |
| Race | human |
| Start | veteran |
| Segment | levels 25 to 30: A segment of a lane: the character was created at level 25 by a test command and placed at the start point, and was levelled to level 30. The levels before it were not played in this run. |
| Result | reached_target, level 30 of 30 |
| Runtime | 16698.0 s (budget 28800 s) |
| Quests | 48 completed of 54 attempted |
| Deaths | 8 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 9.5 |
| 26 | 1210.1 |
| 27 | 3157.2 |
| 28 | 5804.0 |
| 29 | 8189.4 |
| 30 | 16697.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5823 | Into Augment Facility X426 | 28 | completed | 24.2 | 740.1 | 715.8 |
| 5934 | The Beckoning Hand  | 28 | completed | 759.0 | 759.6 | 0.6 |
| 5826 | The Fall of the Ascendancy | 28 | completed | 774.9 | 805.7 | 30.8 |
| 5825 | Destroying Corrupting Tools | 28 | completed | 806.6 | 975.3 | 168.7 |
| 5824 | Indoctrination Denied | 28 | completed | 976.0 | 1128.4 | 152.4 |
| 5827 | Meeting with Metal Maw Prime | 28 | completed | 1129.0 | 1210.1 | 81.1 |
| 5932 | The Rending of Belle | 28 | completed | 1260.4 | 1453.9 | 193.5 |
| 8767 | Back to Thayd | 28 | completed | 1509.9 | 1515.2 | 5.4 |
| 8730 | Report to Walker's Landing | 29 | achieved | 1521.8 |  |  |
| 5838 | Exotic Furs | 26 | completed | 1528.5 | 1745.8 | 217.3 |
| 5840 | ZubbleBubble Trouble | 26 | completed | 1746.6 | 2118.8 | 372.2 |
| 5839 | On The Rocks | 26 | completed | 2119.7 | 2609.6 | 489.9 |
| 5849 | Changing of the Tides | 28 | completed | 2650.3 | 2741.8 | 91.4 |
| 5882 | Converted Casualties | 28 | completed | 2742.4 | 3614.5 | 872.0 |
| 5850 | Leaking Propaganda | 28 | completed | 3615.2 | 3986.3 | 371.2 |
| 5851 | Unwavering Faith | 28 | completed | 3987.0 | 4169.2 | 182.2 |
| 5852 | Offerings from the Deep | 28 | completed | 4170.1 | 4277.8 | 107.8 |
| 5853 | The Calmwater Ritual | 28 | accepted | 4278.5 |  |  |
| 5832 | The Intern | 26 | completed | 4374.4 | 4379.7 | 5.3 |
| 5833 | Abduction Junction | 26 | completed | 4380.5 | 4902.6 | 522.2 |
| 5834 | Minimizing Losses | 26 | completed | 4904.1 | 5879.2 | 975.2 |
| 5835 | Creative Marketing | 26 | accepted | 5879.9 |  |  |
| 6025 | Calculated Hostility | 26 | completed | 5979.2 | 6565.1 | 586.0 |
| 6836 | Expedition: Help Request | 28 | completed | 6620.2 | 6628.1 | 7.9 |
| 6837 | Expedition: Rage Logic | 28 | completed | 6628.8 | 6631.5 | 2.7 |
| 5887 | Into the Undertow | 27 | completed | 6670.5 | 7540.1 | 869.7 |
| 5893 | Splitting the Spatial Sea | 28 | completed | 7541.0 | 7971.7 | 430.7 |
| 5891 | Darkwater Abyss | 27 | completed | 7972.5 | 8163.0 | 190.5 |
| 5895 | Primal Powers and Triton's Dread | 27 | completed | 8163.7 | 8227.0 | 63.3 |
| 5897 | Stirring Interstellar Waves | 27 | completed | 8227.7 | 8233.3 | 5.6 |
| 5899 | Pathway to Pell | 28 | completed | 8234.0 | 8235.2 | 1.2 |
| 5884 | Disrupting Deadly Interrogations | 28 | completed | 8236.4 | 8325.5 | 89.1 |
| 5889 | Tempest Tides | 28 | completed | 8327.0 | 8820.2 | 493.2 |
| 8811 | The Squirg and I | 25 | completed | 8857.2 | 9379.4 | 522.2 |
| 5706 | For Science | 25 | completed | 9447.0 | 9470.2 | 23.2 |
| 5533 | The Dead Walking | 25 | completed | 9476.1 | 9988.4 | 512.2 |
| 5534 | Four Deadly Sins | 25 | completed | 9989.0 | 10197.3 | 208.3 |
| 5530 | No Man Left For Dead | 25 | completed | 10203.2 | 10283.1 | 79.9 |
| 5531 | Extra Crispy | 25 | completed | 10283.8 | 10476.1 | 192.3 |
| 5532 | If You Can't Beat Them, Blow Them Up | 25 | completed | 10476.7 | 10605.3 | 128.6 |
| 5699 | Mutagenocide | 25 | completed | 10606.0 | 11257.1 | 651.1 |
| 5536 | Walking on Eggshells | 25 | completed | 11257.8 | 11350.0 | 92.2 |
| 8806 | An All-Consuming Passion | 25 | accepted | 11306.7 |  |  |
| 5689 | Datachrons of the Departed | 25 | completed | 12171.4 | 12826.9 | 655.4 |
| 5707 | Mutually Assured Destruction | 25 | completed | 12827.7 | 12949.0 | 121.3 |
| 5655 | Here They Come | 25 | accepted | 12949.8 |  |  |
| 5535 | Road Kill | 25 | completed | 12996.9 | 13172.0 | 175.1 |
| 5705 | Critical Condition | 25 | completed | 13209.0 | 13393.4 | 184.3 |
| 7331 | A Real Fixer-Upper | 25 | completed | 13430.3 | 13709.9 | 279.6 |
| 5586 | Deep Sea Diving | 25 | completed | 13753.9 | 14417.2 | 663.3 |
| 5587 | Blood Moonshine | 25 | completed | 14417.9 | 15397.6 | 979.7 |
| 9212 | Wigwalli Treasure | 25 | accepted | 15403.5 |  |  |
| 10591 | Redmoon Recon | 25 | completed | 15410.7 | 16440.5 | 1029.8 |
| 5578 | Portside of Starboard | 25 | completed | 16480.3 | 16697.6 | 217.3 |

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

## Counters

- action_set_in_combat: 2
- action_set_updates: 6
- activations: 220
- amps_taken: 27
- attackers_cleared: 76
- bags_equipped: 0
- bags_full: 37
- cast_refused_0x33: 2352
- cast_refused_0xA7: 307
- cast_refused_0xD: 2186
- casts: 10094
- client_packets_received: 731415
- combat_log_entries: 66116
- csi_answered: 16
- deaths: 8
- equipped_upgrades: 14
- fight_notes: 40
- fight_seconds: 8697
- fight_secs_died: 70
- fight_secs_futile: 30
- fight_secs_goal: 0
- fight_secs_killed: 5897
- fight_secs_timeout: 2700
- fights_died: 4
- fights_futile: 3
- fights_goal: 2
- fights_killed: 308
- fights_timeout: 45
- fights_unfinished: 54
- gm_commands: 12
- group_quests_skipped: 17
- heals_cast: 1156
- holocrypt_wakes: 8
- items_discarded: 200
- items_sold: 65
- junk_deleted: 161
- kills: 308
- loot_granted: 753
- loot_offered: 767
- metres_straight: 55845.90460599706
- metres_walked: 55845.90465116049
- move_corrections: 1
- objective_attempts: 144
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 1
- quest_abilities_granted: 5
- quest_abilities_removed: 1
- quest_ability_casts: 11
- quests_completed: 48
- repairs: 4
- rest_heals: 117
- retreats: 1
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 132, 'ZoneChange': 13, 'ZoneMap': 2, 'untagged': 3}
- side_content_checks: 2
- side_content_foreign_world: 2
- spell_cast_notes: 11
- spells_started: 91301
- taxi_gate_other_world: 3
- taxi_no_no_node_near_target: 57
- taxi_no_no_vendor_in_reach: 180
- taxi_notes: 80
- teleports: 20
- time_combat_s: 8877
- time_dialog_s: 34
- time_housekeeping_s: 50
- time_loot_s: 254
- time_overhead_s: 513
- time_pump_s: 16219
- time_recover_s: 620
- time_stuck_s: 919
- time_travel_s: 5833
- time_using_s: 517
- travel_calls: 240
- turn_in_room_made: 0
- units_credited: 188
- units_missed: 8
- vacuums: 312
- xp_gm: 934600
- xp_kill: 571684
- xp_kill_events: 227
- xp_other: 58625
- xp_quest: 643854
- xp_rest_bonus: 0
- zone_changes: 137
