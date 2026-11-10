# Day one: esper (Dominion), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 25: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `829bc8d5` |
| Race | human |
| Start | veteran |
| Segment | levels 20 to 25: A segment of a lane: the character was created at level 20 by a test command and placed at the start point, and was levelled to level 25. The levels before it were not played in this run. |
| Result | reached_target, level 25 of 25 |
| Runtime | 17572.2 s (budget 28800 s) |
| Quests | 80 completed of 86 attempted |
| Deaths | 8 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.7 |
| 21 | 2715.6 |
| 22 | 6246.7 |
| 23 | 10229.9 |
| 24 | 13988.0 |
| 25 | 17571.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5364 | Toxic Test Bed | 23 | completed | 15.6 | 16.2 | 0.6 |
| 5343 | Hazmat Training Course | 23 | completed | 17.0 | 38.8 | 21.8 |
| 5344 | Research Reclamation | 23 | completed | 39.4 | 218.6 | 179.2 |
| 5347 | Toxin Feeders | 23 | completed | 219.2 | 488.9 | 269.7 |
| 5353 | Data Recovery | 23 | completed | 501.2 | 805.3 | 304.2 |
| 5348 | Neurotoxin Samples | 23 | completed | 808.0 | 1247.5 | 439.6 |
| 5349 | Reclaiming the Lower Levels | 23 | completed | 1248.3 | 1361.5 | 113.2 |
| 5350 | Subterranean Grave | 23 | completed | 1362.1 | 1873.5 | 511.5 |
| 5352 | Elemental Origins | 23 | completed | 1891.2 | 2080.5 | 189.3 |
| 5358 | Power of a Frozen Heart | 23 | completed | 2110.3 | 2369.7 | 259.3 |
| 5369 | Digging for Clues | 23 | completed | 2375.9 | 2569.7 | 193.8 |
| 5370 | Scrapping the Scramblers | 23 | completed | 2570.3 | 2715.6 | 145.3 |
| 5367 | Finding Frozen Fuzzies | 23 | completed | 2718.7 | 2878.2 | 159.5 |
| 5368 | Evolving Eldan Tech | 23 | completed | 2879.1 | 2938.8 | 59.7 |
| 5450 | Demolitions Disposal | 23 | completed | 2944.6 | 2977.5 | 32.9 |
| 5354 | To Camp Virtue | 23 | completed | 3017.0 | 3017.6 | 0.6 |
| 5479 | Escaped | 23 | completed | 3018.2 | 3024.2 | 6.0 |
| 5478 | A Slight Discomfort | 23 | completed | 3024.8 | 3048.2 | 23.4 |
| 5393 | Bot's Eye View | 23 | completed | 3048.8 | 3162.6 | 113.8 |
| 5396 | The Source of Their Power | 23 | completed | 3163.3 | 3394.9 | 231.6 |
| 5395 | Nanite Negation | 23 | completed | 3395.5 | 3541.2 | 145.7 |
| 5398 | The Ascendant Champion | 23 | accepted | 3541.8 |  |  |
| 5394 | Uncovering the Truth | 23 | completed | 3591.4 | 3758.3 | 166.9 |
| 5397 | Purging the Truth(bound) | 23 | accepted | 3764.6 |  |  |
| 6820 | Leave No Trace | 21 | completed | 4122.0 | 4405.0 | 283.1 |
| 6736 | Break of Dawn | 21 | completed | 4405.8 | 4429.1 | 23.3 |
| 6738 | Osun Oversight | 21 | completed | 4429.8 | 4546.1 | 116.3 |
| 6749 | Overrun and Overgrown | 21 | completed | 4546.7 | 4941.6 | 394.9 |
| 6750 | Flip the Switch | 21 | completed | 4942.3 | 5072.9 | 130.6 |
| 6752 | Smoke Signals | 21 | completed | 5103.0 | 5377.9 | 275.0 |
| 9446 | [Dungeon] Into the Flames | 20 | completed | 5391.8 | 5393.0 | 1.2 |
| 6733 | Exanite Examination | 20 | completed | 5394.2 | 7400.8 | 2006.6 |
| 6726 | Osun Hurdles | 20 | completed | 7405.9 | 7524.1 | 118.2 |
| 10127 | Expedition: Infestation | 20 | completed | 7543.3 | 7548.9 | 5.6 |
| 10113 | Expedition: Evil from the Ether! | 23 | completed | 7550.5 | 7570.9 | 20.4 |
| 10114 | Expedition: Evil from the Ether! | 23 | accepted | 7571.4 |  |  |
| 6710 | Extinguishing the Embers | 21 | completed | 7574.5 | 7764.9 | 190.4 |
| 6716 | Give me the SitRep | 20 | completed | 7796.8 | 7874.6 | 77.8 |
| 6720 | Running Dry | 20 | completed | 7880.5 | 7971.3 | 90.9 |
| 6730 | Reply In Kind | 20 | completed | 7972.0 | 8333.6 | 361.6 |
| 6718 | Refit and Refuel | 20 | completed | 8341.6 | 8389.4 | 47.9 |
| 6725 | Clean Dressings and Dirty Jokes | 20 | completed | 8401.7 | 8449.4 | 47.7 |
| 6719 | Alloy Allies | 20 | completed | 8470.0 | 8498.2 | 28.2 |
| 7660 | What is going on here? | 50 | completed | 8519.6 | 8520.2 | 0.6 |
| 7657 | Debugging the System | 20 | completed | 8524.0 | 8538.6 | 14.6 |
| 7658 | Outing the Mole | 20 | completed | 8539.2 | 8596.6 | 57.3 |
| 6721 | Find Your Quarry | 20 | completed | 8642.4 | 9108.0 | 465.6 |
| 6723 | Severing the Rotten | 20 | completed | 9108.6 | 9272.4 | 163.8 |
| 6724 | Blind Hunt | 20 | completed | 9273.1 | 9423.4 | 150.3 |
| 6732 | Into the Fires | 21 | completed | 9426.1 | 9483.9 | 57.8 |
| 6703 | Into the Warhound's Maw | 21 | completed | 9484.6 | 9556.5 | 72.0 |
| 6708 | The Hammer of Sundering | 21 | completed | 9557.2 | 9742.6 | 185.4 |
| 6727 | Like the Voreth | 21 | completed | 9743.3 | 9833.4 | 90.1 |
| 6822 | Chain Sunderer | 21 | completed | 9834.1 | 10127.2 | 293.1 |
| 6714 | Fire in the Sky | 21 | completed | 10127.9 | 10229.9 | 102.0 |
| 6713 | The Chainforgers | 21 | completed | 10230.7 | 10531.2 | 300.5 |
| 6711 | Smite the Smiths | 21 | completed | 10531.9 | 10969.6 | 437.8 |
| 6706 | Fall of the Bladevault Keeper | 21 | completed | 10970.3 | 10984.0 | 13.7 |
| 6751 | Long Shelf Life | 21 | completed | 11037.2 | 11240.4 | 203.2 |
| 6753 | While You're Here... | 21 | completed | 11256.6 | 11257.2 | 0.6 |
| 6754 | Can You Keep a Secret? | 21 | completed | 11257.9 | 11362.5 | 104.6 |
| 6755 | XAS Should Be KOS | 21 | completed | 11363.2 | 11724.6 | 361.4 |
| 6788 | No Granok Unturned | 21 | completed | 11725.5 | 11765.5 | 40.1 |
| 6783 | Mistakes Do Happen | 21 | completed | 11778.5 | 12144.3 | 365.8 |
| 6771 | Within a Stone's Throw | 21 | completed | 12183.0 | 12255.6 | 72.6 |
| 6772 | Rock Crusher | 21 | completed | 12256.3 | 12963.5 | 707.3 |
| 6776 | Dropped and Gone | 21 | completed | 12964.2 | 13049.1 | 84.8 |
| 6810 | Data Loss | 21 | completed | 13049.7 | 13210.0 | 160.3 |
| 6707 | Bladebane | 21 | completed | 13234.8 | 13360.3 | 125.5 |
| 8126 | Report to Palerock Post | 23 | completed | 13419.1 | 13457.7 | 38.7 |
| 5355 | Strong Defenses | 23 | completed | 13458.4 | 13530.7 | 72.3 |
| 5357 | Miner Cutoff | 23 | completed | 13531.3 | 13872.1 | 340.8 |
| 5669 | Convoy to Wigwalli | 25 | completed | 13916.0 | 13917.2 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 13917.8 | 13929.2 | 11.4 |
| 5572 | Charting the Course | 25 | completed | 13929.8 | 13938.9 | 9.0 |
| 5574 | In the Bosun's Brig | 25 | completed | 13939.5 | 13998.2 | 58.7 |
| 5578 | Portside of Starboard | 25 | completed | 13999.1 | 14213.2 | 214.1 |
| 5576 | Redmoon's Reekage | 25 | accepted | 14214.1 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 14239.1 | 14506.8 | 267.8 |
| 5725 | Critical Condition | 25 | accepted | 14528.2 |  |  |
| 5726 | For Science | 25 | completed | 15459.5 | 15536.8 | 77.4 |
| 5721 | Four Deadly Sins | 25 | completed | 15541.9 | 15814.2 | 272.3 |
| 5720 | The Dead Walking | 25 | completed | 15817.8 | 16287.5 | 469.7 |
| 5717 | No Man Left For Dead | 25 | completed | 16288.5 | 16429.9 | 141.4 |
| 5723 | Walking on Eggshells | 25 | completed | 16430.6 | 16460.2 | 29.7 |
| 5888 | Into the Undertow | 27 | accepted | 16459.0 |  |  |
| 8817 | The Squirg and I | 25 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5398 The Ascendant Champion | the objective didn't advance in three tries | {:zone, 1288}; objective text: "Use the Eldan Teleporter"; progress 0/1 after 3 attempts (1 s last) |  |
| no_live_target | 1 | 5397  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [23050, 23051, 23052, 23053, 22890, 22807, 22809] near their spawns in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_live_target | 1 | 5397  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [23050, 23052, 23053, 22807, 22809] near their spawns in world 22 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 5397  | a creature the quest needs has no spawn in the world data | no spawn of [23050, 23052, 23053, 22809] (nil, nil, nil) in world 22 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 5397 Purging the Truth(bound) | the objective didn't advance in three tries | kill [23050, 23051, 23052, 23053, 22890, 22807, 22809]; objective text: "Kill Truthbound cultists"; progress 0/1000 after 3 attempts (50 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 10113  | a creature the quest needs has no spawn in the world data | no spawn of [70993] ("Go to Zarkhov's Shade") in world 3404 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10114  | a creature the quest needs has no spawn in the world data | no spawn of [32326] ("Axiom") in world 3404 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10114 Expedition: Evil from the Ether! | the objective didn't advance in three tries | activate [32326]; objective text: "Explore the Zarkhov's Shade"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 5576 Redmoon's Reekage | the objective didn't advance in three tries | {:spell, 30832, []}; objective text: "Use Migisi's stinkbombs on Redmoon Marauders"; progress 0/10 after 3 attempts (10 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 5725 Critical Condition | the objective didn't advance in three tries | activate [45547]; objective text: "Restock empty $m(creature=45547)"; progress 0/2 after 3 attempts (69 s last) |  |
| accept_refused | 1 | 8817 The Squirg and I | the server didn't accept the quest | no ServerQuestStateChange Accepted from Odd Squirg{p:Odd Squirg} (46520) |  |
| objective_stuck | 1 | 5723 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 6
- action_set_updates: 5
- activations: 241
- amps_taken: 21
- attackers_cleared: 148
- bags_equipped: 0
- bags_full: 35
- cast_refused_0x33: 649
- cast_refused_0xB6: 1003
- cast_refused_0xD: 13
- cast_refused_0xF: 2
- casts: 8687
- client_packets_received: 351723
- combat_log_entries: 26289
- creatures_avoided: 2
- csi_answered: 57
- deaths: 8
- equipped_upgrades: 9
- fight_notes: 40
- fight_seconds: 8755
- fight_secs_died: 26
- fight_secs_futile: 693
- fight_secs_killed: 6956
- fight_secs_timeout: 1080
- fights_died: 4
- fights_futile: 37
- fights_killed: 394
- fights_timeout: 18
- fights_unfinished: 59
- gm_commands: 12
- group_quests_skipped: 16
- heals_cast: 348
- holocrypt_wakes: 7
- items_discarded: 165
- items_sold: 86
- junk_deleted: 155
- kills: 394
- loot_granted: 805
- loot_offered: 806
- metres_straight: 59682.08462128151
- metres_walked: 59624.527391682685
- objective_attempts: 179
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- quest_abilities_granted: 8
- quest_abilities_removed: 1
- quest_ability_casts: 6
- quests_completed: 80
- repairs: 2
- rest_heals: 100
- retreats: 3
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 6, 'Challenge': 21, 'ZoneChange': 6, 'untagged': 1}
- shields_cast: 75
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 34832
- taxi_gate_other_world: 4
- taxi_no_no_node_near_target: 95
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 250
- taxi_notes: 80
- teleports: 42
- time_combat_s: 8986
- time_dialog_s: 75
- time_housekeeping_s: 48
- time_loot_s: 334
- time_overhead_s: 483
- time_pump_s: 17230
- time_recover_s: 599
- time_stuck_s: 880
- time_travel_s: 6266
- time_using_s: 780
- travel_calls: 351
- turn_in_room_made: 0
- units_credited: 234
- units_missed: 2
- vacuums: 397
- xp_gm: 339240
- xp_kill: 320982
- xp_kill_events: 411
- xp_other: 7796
- xp_quest: 268800
- xp_rest_bonus: 0
- zone_changes: 192
