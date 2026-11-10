# Day one: stalker (Exile), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 25: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `829bc8d5` |
| Race | human |
| Start | veteran |
| Segment | levels 20 to 25: A segment of a lane: the character was created at level 20 by a test command and placed at the start point, and was levelled to level 25. The levels before it were not played in this run. |
| Result | reached_target, level 25 of 25 |
| Runtime | 11643.1 s (budget 28800 s) |
| Quests | 52 completed of 59 attempted |
| Deaths | 23 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.8 |
| 21 | 1979.9 |
| 22 | 3291.1 |
| 23 | 5138.3 |
| 24 | 9303.0 |
| 25 | 11642.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5026 | Last Man Standing | 23 | completed | 14.5 | 56.0 | 41.6 |
| 5027 | No Beer, No Business | 23 | completed | 56.6 | 133.5 | 76.8 |
| 5260 | Immediate Report | 23 | completed | 134.2 | 167.4 | 33.2 |
| 5263 | The Emissary | 23 | completed | 170.4 | 296.2 | 125.8 |
| 5070 | The Black Hoods | 23 | completed | 297.0 | 420.4 | 123.4 |
| 5315 | Freedom at Snowshadow | 23 | completed | 421.0 | 460.3 | 39.3 |
| 5074 | Bug Sweep | 23 | completed | 461.2 | 554.1 | 92.9 |
| 5288 | A Box of Stogies | 23 | completed | 555.9 | 596.7 | 40.9 |
| 10112 | Expedition: Evil from the Ether! | 23 | completed | 607.8 | 628.2 | 20.3 |
| 10114 | Expedition: Evil from the Ether! | 23 | accepted | 628.7 |  |  |
| 9140 | The Eye of Hydris | 22 | completed | 631.8 | 641.2 | 9.4 |
| 5256 | Runok's in the Red | 23 | completed | 642.4 | 708.2 | 65.8 |
| 5257 | You Can Run... | 23 | completed | 708.9 | 777.9 | 69.1 |
| 5258 | ... But You Can't Hide | 23 | completed | 778.6 | 839.0 | 60.4 |
| 5075 | Spy Hunter | 23 | completed | 850.6 | 960.2 | 109.6 |
| 5028 | Butchering for the Butcher | 23 | completed | 964.5 | 1494.3 | 529.8 |
| 5134 | Smuggler Shakedown | 23 | completed | 1522.7 | 1637.2 | 114.4 |
| 5078 | Breaking and Entering | 23 | accepted | 1652.4 |  |  |
| 5029 | Raxen's Riders | 23 | completed | 1727.1 | 1729.1 | 2.0 |
| 5038 | Take Me To Your Leader | 23 | completed | 1729.7 | 1787.7 | 58.0 |
| 5039 | Sentinels | 23 | completed | 1790.1 | 2200.1 | 410.0 |
| 5304 | Distress Call | 23 | completed | 2201.0 | 2202.5 | 1.5 |
| 5162 | Where There's Smoke... | 23 | completed | 2204.8 | 2300.7 | 95.9 |
| 5040 | Brain Dump | 23 | completed | 2302.4 | 2453.0 | 150.6 |
| 5044 | To the Botcave! | 23 | completed | 2494.2 | 2563.2 | 69.1 |
| 5045 | The Dominion Did It | 23 | completed | 2563.9 | 3013.4 | 449.5 |
| 5251 | Mathematically Speaking | 23 | completed | 3028.9 | 3299.2 | 270.4 |
| 5054 | Peculiar Flora | 23 | completed | 3343.4 | 3565.9 | 222.4 |
| 5056 | Obligatory Volunteers | 23 | completed | 3566.5 | 3644.8 | 78.3 |
| 5057 | Some Testing Required | 23 | completed | 3645.4 | 3663.6 | 18.2 |
| 5058 | Be Off to Thermock Hold | 23 | completed | 3664.4 | 3665.7 | 1.3 |
| 5669 | Convoy to Wigwalli | 25 | completed | 3711.9 | 3713.1 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 3713.9 | 3724.9 | 11.1 |
| 5572 | Charting the Course | 25 | completed | 3725.6 | 3734.6 | 9.0 |
| 5574 | In the Bosun's Brig | 25 | completed | 3735.3 | 3784.0 | 48.7 |
| 5578 | Portside of Starboard | 25 | completed | 3784.8 | 3981.2 | 196.3 |
| 5576 | Redmoon's Reekage | 25 | accepted | 3982.3 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 4007.1 | 4388.4 | 381.3 |
| 5529 | Priorities | 25 | completed | 4399.2 | 4435.9 | 36.7 |
| 5530 | No Man Left For Dead | 25 | completed | 4436.6 | 4532.3 | 95.8 |
| 5531 | Extra Crispy | 25 | completed | 4533.0 | 4819.4 | 286.4 |
| 5532 | If You Can't Beat Them, Blow Them Up | 25 | completed | 4820.1 | 5138.3 | 318.2 |
| 5699 | Mutagenocide | 25 | completed | 5139.1 | 6210.2 | 1071.1 |
| 5536 | Walking on Eggshells | 25 | completed | 6210.9 | 6303.1 | 92.2 |
| 8806 | An All-Consuming Passion | 25 | accepted | 6259.7 |  |  |
| 7331 | A Real Fixer-Upper | 25 | completed | 6726.6 | 7084.5 | 357.9 |
| 5533 | The Dead Walking | 25 | completed | 7085.2 | 7428.8 | 343.6 |
| 5534 | Four Deadly Sins | 25 | completed | 7429.5 | 7728.3 | 298.8 |
| 5706 | For Science | 25 | completed | 7738.8 | 7790.6 | 51.9 |
| 5689 | Datachrons of the Departed | 25 | completed | 7791.4 | 8099.6 | 308.2 |
| 5707 | Mutually Assured Destruction | 25 | completed | 8100.3 | 8170.9 | 70.6 |
| 5655 | Here They Come | 25 | accepted | 8171.6 |  |  |
| 8811 | The Squirg and I | 25 | completed | 8214.6 | 8959.9 | 745.3 |
| 5535 | Road Kill | 25 | completed | 9034.8 | 9356.5 | 321.8 |
| 5705 | Critical Condition | 25 | completed | 9394.1 | 9636.9 | 242.8 |
| 5586 | Deep Sea Diving | 25 | completed | 9686.4 | 10208.1 | 521.6 |
| 5587 | Blood Moonshine | 25 | completed | 10208.8 | 10814.5 | 605.8 |
| 9212 | Wigwalli Treasure | 25 | accepted | 10820.1 |  |  |
| 10591 | Redmoon Recon | 25 | accepted | 10827.2 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 10112  | a creature the quest needs has no spawn in the world data | no spawn of [70993] ("Go to Zarkhov's Shade") in world 3404 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10114  | a creature the quest needs has no spawn in the world data | no spawn of [32326] ("Axiom") in world 3404 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10114 Expedition: Evil from the Ether! | the objective didn't advance in three tries | activate [32326]; objective text: "Explore the Zarkhov's Shade"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| event_objective | 3 | 5078  | a public event objective (CompleteEvent) | CompleteEvent 100: public event objective | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5078 Breaking and Entering | the objective didn't advance in three tries | {:event, 100}; objective text: "Defend against ICI Snowshadow attackers"; progress 0/1 after 3 attempts (0 s last) | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5576 Redmoon's Reekage | the objective didn't advance in three tries | {:spell, 30832, []}; objective text: "Use Migisi's stinkbombs on Redmoon Marauders"; progress 0/10 after 3 attempts (10 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 5536 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8806 An All-Consuming Passion | the objective didn't advance in three tries | activate [56731]; objective text: "Lure the $(creature=46429) to $(creature=46440)"; progress 0/1 after 3 attempts (0 s last) |  |
| event_objective | 3 | 5655  | a public event objective (CompleteEvent) | CompleteEvent 163: public event objective | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| objective_stuck | 1 | 5655 Here They Come | the objective didn't advance in three tries | {:event, 163}; objective text: "Ignite 2nd Signal Flare and repel Zombies"; progress 0/1 after 3 attempts (0 s last) | [#95](https://github.com/jrimmer/bezgelor/issues/95) |
| unsupported_objective | 1 | 9212 Wigwalli Treasure | an objective type nothing drives | {:unsupported, "CollectItem 27373 without a TargetGroup (gathering, salvage or crafting)"}; objective text: "Find a Wigwalli Buried Shiny"; progress 0/1 after 1 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 6
- activations: 160
- amps_taken: 22
- attackers_cleared: 97
- bags_equipped: 0
- bags_full: 26
- cast_refused_0x35: 849
- cast_refused_0xB6: 400
- cast_refused_0xD: 155
- cast_refused_0xF: 2
- casts: 6697
- client_packets_received: 421727
- combat_log_entries: 39028
- creatures_avoided: 6
- csi_answered: 11
- deaths: 23
- equipped_upgrades: 21
- fight_notes: 31
- fight_seconds: 4588
- fight_secs_died: 224
- fight_secs_futile: 53
- fight_secs_goal: 0
- fight_secs_killed: 3411
- fight_secs_timeout: 900
- fights_died: 13
- fights_futile: 3
- fights_goal: 1
- fights_killed: 241
- fights_timeout: 15
- fights_unfinished: 32
- gm_commands: 12
- group_quests_skipped: 16
- holocrypt_wakes: 18
- items_discarded: 88
- items_sold: 97
- junk_deleted: 80
- kills: 241
- loot_granted: 587
- loot_offered: 594
- metres_straight: 46581.89352350261
- metres_walked: 46377.23919599308
- move_corrections: 1
- objective_attempts: 148
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 2
- quest_abilities_granted: 25
- quest_abilities_removed: 1
- quest_ability_casts: 19
- quests_completed: 52
- repairs: 5
- retreats: 1
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 54, 'ZoneChange': 19, 'untagged': 2}
- side_content_checks: 1
- side_content_foreign_world: 1
- spell_cast_notes: 14
- spells_started: 43004
- taxi_gate_other_world: 1
- taxi_no_margin: 1
- taxi_no_no_node_near_target: 79
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 160
- taxi_notes: 80
- teleports: 21
- time_combat_s: 4744
- time_dialog_s: 41
- time_housekeeping_s: 38
- time_loot_s: 199
- time_overhead_s: 273
- time_pump_s: 11384
- time_recover_s: 1057
- time_stuck_s: 766
- time_travel_s: 4864
- time_using_s: 427
- travel_calls: 243
- turn_in_room_made: 0
- units_credited: 169
- units_missed: 7
- vacuums: 241
- xp_gm: 339240
- xp_kill: 335128
- xp_kill_events: 252
- xp_other: 14339
- xp_quest: 250765
- xp_rest_bonus: 0
- zone_changes: 153
