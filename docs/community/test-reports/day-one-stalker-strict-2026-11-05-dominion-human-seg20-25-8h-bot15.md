# Day one: stalker (Dominion), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 25: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `829bc8d5` |
| Race | human |
| Start | veteran |
| Segment | levels 20 to 25: A segment of a lane: the character was created at level 20 by a test command and placed at the start point, and was levelled to level 25. The levels before it were not played in this run. |
| Result | reached_target, level 25 of 25 |
| Runtime | 13542.5 s (budget 28800 s) |
| Quests | 72 completed of 77 attempted |
| Deaths | 6 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.8 |
| 21 | 1887.9 |
| 22 | 4777.9 |
| 23 | 8090.7 |
| 24 | 10696.5 |
| 25 | 13541.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5364 | Toxic Test Bed | 23 | completed | 16.3 | 16.9 | 0.6 |
| 5343 | Hazmat Training Course | 23 | completed | 17.5 | 39.6 | 22.0 |
| 5344 | Research Reclamation | 23 | completed | 40.2 | 159.3 | 119.1 |
| 5347 | Toxin Feeders | 23 | completed | 159.9 | 381.1 | 221.2 |
| 5353 | Data Recovery | 23 | completed | 392.9 | 627.3 | 234.4 |
| 5348 | Neurotoxin Samples | 23 | completed | 629.9 | 814.5 | 184.6 |
| 5349 | Reclaiming the Lower Levels | 23 | completed | 815.3 | 880.2 | 64.9 |
| 5350 | Subterranean Grave | 23 | completed | 880.8 | 1096.6 | 215.8 |
| 5352 | Elemental Origins | 23 | completed | 1114.0 | 1242.1 | 128.1 |
| 5358 | Power of a Frozen Heart | 23 | completed | 1271.9 | 1483.8 | 211.9 |
| 5369 | Digging for Clues | 23 | completed | 1490.0 | 1635.5 | 145.5 |
| 5370 | Scrapping the Scramblers | 23 | completed | 1636.1 | 1760.2 | 124.0 |
| 5367 | Finding Frozen Fuzzies | 23 | completed | 1763.0 | 1929.0 | 165.9 |
| 5368 | Evolving Eldan Tech | 23 | completed | 1929.6 | 1979.2 | 49.6 |
| 5450 | Demolitions Disposal | 23 | completed | 1985.1 | 2018.0 | 32.9 |
| 5354 | To Camp Virtue | 23 | completed | 2057.5 | 2058.1 | 0.6 |
| 5479 | Escaped | 23 | completed | 2058.7 | 2064.7 | 6.0 |
| 5478 | A Slight Discomfort | 23 | completed | 2065.4 | 2088.8 | 23.5 |
| 5393 | Bot's Eye View | 23 | completed | 2089.5 | 2185.3 | 95.9 |
| 5396 | The Source of Their Power | 23 | completed | 2185.9 | 2380.1 | 194.1 |
| 5395 | Nanite Negation | 23 | completed | 2381.5 | 2514.2 | 132.8 |
| 5398 | The Ascendant Champion | 23 | accepted | 2515.0 |  |  |
| 5394 | Uncovering the Truth | 23 | completed | 2564.5 | 2707.1 | 142.7 |
| 5397 | Purging the Truth(bound) | 23 | accepted | 2713.4 |  |  |
| 6820 | Leave No Trace | 21 | completed | 3068.7 | 3306.7 | 238.0 |
| 6736 | Break of Dawn | 21 | completed | 3307.3 | 3330.6 | 23.3 |
| 6738 | Osun Oversight | 21 | completed | 3331.2 | 3447.6 | 116.4 |
| 6749 | Overrun and Overgrown | 21 | completed | 3448.3 | 3770.9 | 322.6 |
| 6750 | Flip the Switch | 21 | completed | 3771.5 | 3882.7 | 111.2 |
| 6752 | Smoke Signals | 21 | completed | 3912.8 | 4162.9 | 250.1 |
| 9446 | [Dungeon] Into the Flames | 20 | completed | 4174.4 | 4175.5 | 1.2 |
| 6733 | Exanite Examination | 20 | completed | 4176.8 | 5251.7 | 1075.0 |
| 6726 | Osun Hurdles | 20 | completed | 5256.8 | 5373.2 | 116.4 |
| 10127 | Expedition: Infestation | 20 | completed | 5392.4 | 5397.7 | 5.3 |
| 10113 | Expedition: Evil from the Ether! | 23 | completed | 5399.3 | 5419.6 | 20.3 |
| 10114 | Expedition: Evil from the Ether! | 23 | accepted | 5420.2 |  |  |
| 6710 | Extinguishing the Embers | 21 | accepted | 5423.2 |  |  |
| 6706 | Fall of the Bladevault Keeper | 21 | completed | 5589.4 | 5603.1 | 13.7 |
| 6703 | Into the Warhound's Maw | 21 | completed | 5604.4 | 5675.9 | 71.5 |
| 6708 | The Hammer of Sundering | 21 | completed | 5676.6 | 5862.7 | 186.1 |
| 6727 | Like the Voreth | 21 | completed | 5863.5 | 5953.6 | 90.2 |
| 6822 | Chain Sunderer | 21 | completed | 5954.3 | 6189.6 | 235.3 |
| 6714 | Fire in the Sky | 21 | completed | 6190.3 | 6376.5 | 186.2 |
| 6713 | The Chainforgers | 21 | completed | 6377.2 | 6677.6 | 300.4 |
| 6711 | Smite the Smiths | 21 | completed | 6678.2 | 7073.6 | 395.3 |
| 6751 | Long Shelf Life | 21 | completed | 7126.6 | 7316.9 | 190.3 |
| 6753 | While You're Here... | 21 | completed | 7333.2 | 7333.7 | 0.6 |
| 6754 | Can You Keep a Secret? | 21 | completed | 7334.4 | 7441.5 | 107.1 |
| 6755 | XAS Should Be KOS | 21 | completed | 7442.2 | 7766.9 | 324.8 |
| 6788 | No Granok Unturned | 21 | completed | 7767.8 | 7807.7 | 40.0 |
| 6783 | Mistakes Do Happen | 21 | completed | 7820.8 | 8180.0 | 359.2 |
| 6771 | Within a Stone's Throw | 21 | completed | 8218.7 | 8291.3 | 72.6 |
| 6772 | Rock Crusher | 21 | completed | 8291.9 | 8908.5 | 616.5 |
| 6776 | Dropped and Gone | 21 | completed | 8909.1 | 8994.0 | 84.9 |
| 6810 | Data Loss | 21 | completed | 8994.7 | 9135.1 | 140.4 |
| 6707 | Bladebane | 21 | completed | 9159.8 | 9269.9 | 110.1 |
| 8126 | Report to Palerock Post | 23 | completed | 9328.7 | 9367.3 | 38.6 |
| 5355 | Strong Defenses | 23 | completed | 9368.0 | 9440.3 | 72.4 |
| 5357 | Miner Cutoff | 23 | completed | 9441.0 | 9719.4 | 278.5 |
| 5669 | Convoy to Wigwalli | 25 | completed | 9763.6 | 9764.8 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 9765.4 | 9776.9 | 11.5 |
| 5572 | Charting the Course | 25 | completed | 9777.5 | 9786.6 | 9.0 |
| 5574 | In the Bosun's Brig | 25 | completed | 9787.2 | 9838.6 | 51.4 |
| 5578 | Portside of Starboard | 25 | completed | 9839.4 | 10037.3 | 197.9 |
| 5576 | Redmoon's Reekage | 25 | accepted | 10038.2 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 10063.0 | 10449.7 | 386.7 |
| 5716 | Priorities | 25 | completed | 10460.1 | 10500.0 | 39.9 |
| 5717 | No Man Left For Dead | 25 | completed | 10500.6 | 10615.9 | 115.2 |
| 5723 | Walking on Eggshells | 25 | completed | 10616.5 | 10696.5 | 80.0 |
| 7332 | A Real Fixer-Upper | 25 | completed | 10666.7 | 11758.9 | 1092.2 |
| 5721 | Four Deadly Sins | 25 | completed | 11759.5 | 11962.7 | 203.2 |
| 5720 | The Dead Walking | 25 | completed | 11966.2 | 12324.3 | 358.1 |
| 5718 | Extra Crispy | 25 | completed | 12325.3 | 12561.5 | 236.2 |
| 5719 | If You Can't Beat Them, Blow Them Up | 25 | completed | 12562.1 | 12724.1 | 162.0 |
| 5700 | Mutagenocide | 25 | completed | 12727.5 | 12983.5 | 255.9 |
| 5726 | For Science | 25 | completed | 12989.1 | 13056.0 | 66.9 |
| 5702 | Datachrons of the Departed | 25 | completed | 13056.6 | 13541.9 | 485.3 |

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
| objective_stuck | 1 | 6710 Extinguishing the Embers | the objective didn't advance in three tries | {:mixed, [], [30303]}; objective text: "Collect Cores"; progress 1/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5576 Redmoon's Reekage | the objective didn't advance in three tries | {:spell, 30832, []}; objective text: "Use Migisi's stinkbombs on Redmoon Marauders"; progress 0/10 after 3 attempts (10 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 5723 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |

## Counters

- action_set_updates: 6
- activations: 223
- amps_taken: 22
- attackers_cleared: 171
- bags_equipped: 0
- bags_full: 33
- cast_refused_0x35: 944
- cast_refused_0xB6: 462
- cast_refused_0xD: 188
- cast_refused_0xF: 2
- casts: 7901
- client_packets_received: 476835
- combat_log_entries: 43067
- creatures_avoided: 2
- csi_answered: 46
- deaths: 6
- equipped_upgrades: 12
- fight_notes: 23
- fight_seconds: 5409
- fight_secs_died: 114
- fight_secs_futile: 90
- fight_secs_killed: 4725
- fight_secs_timeout: 480
- fights_died: 6
- fights_futile: 9
- fights_killed: 362
- fights_timeout: 8
- fights_unfinished: 23
- gm_commands: 12
- group_quests_skipped: 16
- holocrypt_wakes: 6
- items_discarded: 137
- items_sold: 116
- junk_deleted: 130
- kills: 362
- loot_granted: 779
- loot_offered: 782
- metres_straight: 56211.34263066317
- metres_walked: 56211.34264443922
- move_corrections: 1
- objective_attempts: 149
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 1
- quest_abilities_granted: 7
- quest_ability_casts: 5
- quests_completed: 72
- repairs: 5
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Challenge': 17, 'ZoneChange': 6, 'untagged': 1}
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 48524
- taxi_gate_other_world: 4
- taxi_no_no_node_near_target: 64
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 276
- taxi_notes: 80
- teleports: 35
- time_combat_s: 5613
- time_dialog_s: 48
- time_housekeeping_s: 49
- time_loot_s: 309
- time_overhead_s: 458
- time_pump_s: 13252
- time_recover_s: 404
- time_stuck_s: 458
- time_travel_s: 5914
- time_using_s: 748
- travel_calls: 346
- turn_in_room_made: 0
- units_credited: 214
- units_missed: 3
- vacuums: 356
- xp_gm: 339240
- xp_kill: 317717
- xp_kill_events: 390
- xp_other: 3465
- xp_quest: 279264
- xp_rest_bonus: 0
- zone_changes: 196
