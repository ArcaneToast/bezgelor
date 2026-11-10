# Day one: medic (Dominion), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 25: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `829bc8d5` |
| Race | human |
| Start | veteran |
| Segment | levels 20 to 25: A segment of a lane: the character was created at level 20 by a test command and placed at the start point, and was levelled to level 25. The levels before it were not played in this run. |
| Result | reached_target, level 25 of 25 |
| Runtime | 17418.1 s (budget 28800 s) |
| Quests | 81 completed of 86 attempted |
| Deaths | 10 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.7 |
| 21 | 2294.3 |
| 22 | 5692.3 |
| 23 | 9724.9 |
| 24 | 13771.0 |
| 25 | 17417.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5364 | Toxic Test Bed | 23 | completed | 15.9 | 16.5 | 0.6 |
| 5343 | Hazmat Training Course | 23 | completed | 17.1 | 39.1 | 22.1 |
| 5344 | Research Reclamation | 23 | completed | 39.7 | 219.2 | 179.5 |
| 5347 | Toxin Feeders | 23 | completed | 219.8 | 442.0 | 222.2 |
| 5353 | Data Recovery | 23 | completed | 442.6 | 733.5 | 290.9 |
| 5348 | Neurotoxin Samples | 23 | completed | 736.2 | 1008.2 | 272.0 |
| 5349 | Reclaiming the Lower Levels | 23 | completed | 1008.9 | 1104.3 | 95.4 |
| 5350 | Subterranean Grave | 23 | completed | 1104.9 | 1474.5 | 369.6 |
| 5352 | Elemental Origins | 23 | completed | 1492.2 | 1628.9 | 136.6 |
| 5358 | Power of a Frozen Heart | 23 | completed | 1658.7 | 1934.7 | 276.0 |
| 5369 | Digging for Clues | 23 | completed | 1941.0 | 2118.7 | 177.7 |
| 5370 | Scrapping the Scramblers | 23 | completed | 2119.3 | 2294.3 | 175.1 |
| 5367 | Finding Frozen Fuzzies | 23 | completed | 2297.4 | 2452.0 | 154.7 |
| 5368 | Evolving Eldan Tech | 23 | completed | 2453.0 | 2507.5 | 54.5 |
| 5450 | Demolitions Disposal | 23 | completed | 2513.4 | 2546.4 | 33.0 |
| 5354 | To Camp Virtue | 23 | completed | 2586.0 | 2586.6 | 0.6 |
| 5479 | Escaped | 23 | completed | 2587.2 | 2593.2 | 6.0 |
| 5478 | A Slight Discomfort | 23 | completed | 2593.8 | 2617.2 | 23.4 |
| 5393 | Bot's Eye View | 23 | completed | 2617.8 | 2721.5 | 103.7 |
| 5396 | The Source of Their Power | 23 | completed | 2722.1 | 2978.9 | 256.8 |
| 5395 | Nanite Negation | 23 | completed | 2979.5 | 3104.7 | 125.2 |
| 5398 | The Ascendant Champion | 23 | accepted | 3105.3 |  |  |
| 5394 | Uncovering the Truth | 23 | completed | 3154.8 | 3310.7 | 155.9 |
| 5397 | Purging the Truth(bound) | 23 | accepted | 3317.0 |  |  |
| 6820 | Leave No Trace | 21 | completed | 3673.9 | 3946.7 | 272.8 |
| 6736 | Break of Dawn | 21 | completed | 3947.4 | 3970.6 | 23.3 |
| 6738 | Osun Oversight | 21 | completed | 3971.3 | 4087.5 | 116.3 |
| 6749 | Overrun and Overgrown | 21 | completed | 4088.2 | 4550.2 | 462.0 |
| 6750 | Flip the Switch | 21 | completed | 4550.9 | 4745.5 | 194.6 |
| 6752 | Smoke Signals | 21 | completed | 4775.5 | 5078.7 | 303.2 |
| 9446 | [Dungeon] Into the Flames | 20 | completed | 5092.4 | 5093.7 | 1.2 |
| 6733 | Exanite Examination | 20 | completed | 5094.9 | 6890.2 | 1795.3 |
| 6726 | Osun Hurdles | 20 | completed | 6895.2 | 6984.3 | 89.0 |
| 10127 | Expedition: Infestation | 20 | completed | 7003.4 | 7008.7 | 5.2 |
| 10113 | Expedition: Evil from the Ether! | 23 | completed | 7010.1 | 7030.4 | 20.3 |
| 10114 | Expedition: Evil from the Ether! | 23 | accepted | 7031.0 |  |  |
| 6710 | Extinguishing the Embers | 21 | completed | 7034.1 | 7231.6 | 197.4 |
| 6716 | Give me the SitRep | 20 | completed | 7263.4 | 7341.2 | 77.7 |
| 6720 | Running Dry | 20 | completed | 7347.0 | 7435.5 | 88.5 |
| 6730 | Reply In Kind | 20 | completed | 7436.2 | 7798.7 | 362.5 |
| 6718 | Refit and Refuel | 20 | completed | 7806.9 | 7854.7 | 47.9 |
| 6725 | Clean Dressings and Dirty Jokes | 20 | completed | 7867.0 | 7914.8 | 47.8 |
| 6719 | Alloy Allies | 20 | completed | 7935.4 | 7963.6 | 28.2 |
| 7660 | What is going on here? | 50 | completed | 7985.0 | 7985.6 | 0.6 |
| 7657 | Debugging the System | 20 | completed | 7989.4 | 8003.9 | 14.5 |
| 7658 | Outing the Mole | 20 | completed | 8004.6 | 8054.1 | 49.5 |
| 6721 | Find Your Quarry | 20 | completed | 8100.4 | 8710.8 | 610.4 |
| 6723 | Severing the Rotten | 20 | completed | 8711.5 | 8850.3 | 138.9 |
| 6724 | Blind Hunt | 20 | completed | 8851.0 | 8965.8 | 114.8 |
| 6732 | Into the Fires | 21 | completed | 8968.7 | 9026.5 | 57.8 |
| 6703 | Into the Warhound's Maw | 21 | completed | 9027.1 | 9099.0 | 71.9 |
| 6708 | The Hammer of Sundering | 21 | completed | 9099.7 | 9268.2 | 168.5 |
| 6727 | Like the Voreth | 21 | completed | 9268.9 | 9357.7 | 88.8 |
| 6822 | Chain Sunderer | 21 | completed | 9358.4 | 9631.9 | 273.5 |
| 6714 | Fire in the Sky | 21 | completed | 9632.6 | 9724.7 | 92.2 |
| 6713 | The Chainforgers | 21 | completed | 9725.7 | 10005.5 | 279.8 |
| 6711 | Smite the Smiths | 21 | completed | 10006.2 | 10410.7 | 404.5 |
| 6706 | Fall of the Bladevault Keeper | 21 | completed | 10411.4 | 10425.0 | 13.7 |
| 6751 | Long Shelf Life | 21 | completed | 10478.3 | 10688.9 | 210.6 |
| 6753 | While You're Here... | 21 | completed | 10705.1 | 10705.7 | 0.6 |
| 6754 | Can You Keep a Secret? | 21 | completed | 10706.4 | 10818.3 | 111.9 |
| 6755 | XAS Should Be KOS | 21 | completed | 10818.9 | 11240.3 | 421.3 |
| 6788 | No Granok Unturned | 21 | completed | 11240.9 | 11280.9 | 39.9 |
| 6783 | Mistakes Do Happen | 21 | completed | 11293.8 | 11706.0 | 412.2 |
| 6771 | Within a Stone's Throw | 21 | completed | 11744.8 | 11817.4 | 72.7 |
| 6772 | Rock Crusher | 21 | completed | 11818.1 | 12727.9 | 909.7 |
| 6776 | Dropped and Gone | 21 | completed | 12728.5 | 12813.3 | 84.8 |
| 6810 | Data Loss | 21 | completed | 12814.0 | 13010.4 | 196.4 |
| 6707 | Bladebane | 21 | completed | 13035.2 | 13157.6 | 122.4 |
| 8126 | Report to Palerock Post | 23 | completed | 13216.3 | 13255.0 | 38.7 |
| 5355 | Strong Defenses | 23 | completed | 13255.6 | 13328.1 | 72.5 |
| 5357 | Miner Cutoff | 23 | completed | 13328.8 | 13703.8 | 375.1 |
| 5669 | Convoy to Wigwalli | 25 | completed | 13748.0 | 13749.2 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 13749.9 | 13761.3 | 11.4 |
| 5572 | Charting the Course | 25 | completed | 13761.9 | 13771.0 | 9.1 |
| 5574 | In the Bosun's Brig | 25 | completed | 13771.8 | 13831.4 | 59.6 |
| 5578 | Portside of Starboard | 25 | completed | 13832.4 | 14041.1 | 208.8 |
| 5576 | Redmoon's Reekage | 25 | accepted | 14042.1 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 14066.9 | 14430.8 | 363.9 |
| 5725 | Critical Condition | 25 | completed | 14452.2 | 15640.5 | 1188.4 |
| 5726 | For Science | 25 | completed | 15650.9 | 15727.7 | 76.8 |
| 5721 | Four Deadly Sins | 25 | completed | 15732.7 | 15960.4 | 227.7 |
| 5720 | The Dead Walking | 25 | completed | 15961.2 | 16474.0 | 512.8 |
| 5717 | No Man Left For Dead | 25 | completed | 16475.0 | 16619.4 | 144.4 |
| 5723 | Walking on Eggshells | 25 | completed | 16620.1 | 16650.7 | 30.6 |
| 5888 | Into the Undertow | 27 | accepted | 16649.5 |  |  |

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
| objective_stuck | 1 | 5723 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 7
- action_set_updates: 5
- activations: 246
- amps_taken: 21
- attackers_cleared: 154
- bags_equipped: 0
- bags_full: 32
- cast_refused_0x33: 2167
- cast_refused_0xA7: 3
- cast_refused_0xD: 2077
- cast_refused_0xF: 2
- casts: 9228
- client_packets_received: 477849
- combat_log_entries: 40652
- creatures_avoided: 2
- csi_answered: 57
- deaths: 10
- equipped_upgrades: 13
- fight_notes: 28
- fight_seconds: 8144
- fight_secs_died: 36
- fight_secs_futile: 103
- fight_secs_killed: 6985
- fight_secs_timeout: 1020
- fights_died: 4
- fights_futile: 7
- fights_killed: 412
- fights_timeout: 17
- fights_unfinished: 28
- gm_commands: 12
- group_quests_skipped: 16
- heals_cast: 366
- holocrypt_wakes: 9
- items_discarded: 164
- items_sold: 101
- junk_deleted: 156
- kills: 412
- loot_granted: 800
- loot_offered: 800
- metres_straight: 63781.77666047991
- metres_walked: 63767.404261448144
- objective_attempts: 180
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 2
- quest_abilities_granted: 11
- quest_abilities_removed: 1
- quest_ability_casts: 6
- quests_completed: 81
- repairs: 4
- repairs_refused: 1
- rest_heals: 72
- retreats: 2
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 7, 'Challenge': 16, 'MoveCheck': 2, 'Repair': 1, 'ZoneChange': 6, 'untagged': 1}
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 56190
- taxi_gate_other_world: 4
- taxi_no_no_node_near_target: 101
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 262
- taxi_notes: 80
- teleports: 43
- time_combat_s: 8375
- time_dialog_s: 54
- time_housekeeping_s: 52
- time_loot_s: 345
- time_overhead_s: 499
- time_pump_s: 16977
- time_recover_s: 572
- time_stuck_s: 863
- time_travel_s: 6721
- time_using_s: 801
- travel_calls: 369
- turn_in_room_made: 0
- units_credited: 237
- units_missed: 2
- vacuums: 406
- xp_gm: 339240
- xp_kill: 324720
- xp_kill_events: 411
- xp_other: 10873
- xp_quest: 278032
- xp_rest_bonus: 0
- zone_changes: 205
