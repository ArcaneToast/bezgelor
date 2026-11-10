# Day one: engineer (Dominion), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 25: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `829bc8d5` |
| Race | human |
| Start | veteran |
| Segment | levels 20 to 25: A segment of a lane: the character was created at level 20 by a test command and placed at the start point, and was levelled to level 25. The levels before it were not played in this run. |
| Result | reached_target, level 25 of 25 |
| Runtime | 15784.3 s (budget 28800 s) |
| Quests | 81 completed of 86 attempted |
| Deaths | 8 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.8 |
| 21 | 2145.1 |
| 22 | 5145.3 |
| 23 | 9497.8 |
| 24 | 12861.1 |
| 25 | 15783.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5364 | Toxic Test Bed | 23 | completed | 15.2 | 15.8 | 0.6 |
| 5343 | Hazmat Training Course | 23 | completed | 16.4 | 39.6 | 23.3 |
| 5344 | Research Reclamation | 23 | completed | 40.3 | 156.8 | 116.6 |
| 5347 | Toxin Feeders | 23 | completed | 157.4 | 452.1 | 294.7 |
| 5353 | Data Recovery | 23 | completed | 463.9 | 690.0 | 226.1 |
| 5348 | Neurotoxin Samples | 23 | completed | 692.7 | 922.5 | 229.8 |
| 5349 | Reclaiming the Lower Levels | 23 | completed | 923.3 | 1012.2 | 88.9 |
| 5350 | Subterranean Grave | 23 | completed | 1012.8 | 1290.5 | 277.7 |
| 5352 | Elemental Origins | 23 | completed | 1308.4 | 1443.2 | 134.7 |
| 5358 | Power of a Frozen Heart | 23 | completed | 1473.0 | 1706.6 | 233.6 |
| 5369 | Digging for Clues | 23 | completed | 1712.8 | 1876.7 | 163.8 |
| 5370 | Scrapping the Scramblers | 23 | completed | 1877.3 | 2007.8 | 130.5 |
| 5367 | Finding Frozen Fuzzies | 23 | completed | 2010.6 | 2155.3 | 144.6 |
| 5368 | Evolving Eldan Tech | 23 | completed | 2156.2 | 2211.5 | 55.3 |
| 5450 | Demolitions Disposal | 23 | completed | 2217.4 | 2250.4 | 33.1 |
| 5354 | To Camp Virtue | 23 | completed | 2290.0 | 2290.6 | 0.6 |
| 5479 | Escaped | 23 | completed | 2291.2 | 2297.2 | 6.0 |
| 5478 | A Slight Discomfort | 23 | completed | 2297.8 | 2321.3 | 23.5 |
| 5393 | Bot's Eye View | 23 | completed | 2321.9 | 2423.4 | 101.5 |
| 5396 | The Source of Their Power | 23 | completed | 2424.0 | 2632.0 | 208.0 |
| 5395 | Nanite Negation | 23 | completed | 2632.8 | 2760.2 | 127.4 |
| 5398 | The Ascendant Champion | 23 | accepted | 2760.8 |  |  |
| 5394 | Uncovering the Truth | 23 | completed | 2810.3 | 2965.7 | 155.4 |
| 5397 | Purging the Truth(bound) | 23 | accepted | 2972.0 |  |  |
| 6820 | Leave No Trace | 21 | completed | 3329.0 | 3701.2 | 372.2 |
| 6736 | Break of Dawn | 21 | completed | 3701.8 | 3725.1 | 23.3 |
| 6738 | Osun Oversight | 21 | completed | 3725.7 | 3842.0 | 116.3 |
| 6749 | Overrun and Overgrown | 21 | completed | 3842.7 | 4533.1 | 690.5 |
| 6750 | Flip the Switch | 21 | completed | 4533.8 | 4673.9 | 140.1 |
| 6752 | Smoke Signals | 21 | completed | 4687.3 | 4918.2 | 231.0 |
| 9446 | [Dungeon] Into the Flames | 20 | completed | 4931.7 | 4932.9 | 1.2 |
| 6733 | Exanite Examination | 20 | completed | 4934.2 | 6751.1 | 1816.9 |
| 6726 | Osun Hurdles | 20 | completed | 6756.1 | 6862.3 | 106.2 |
| 10127 | Expedition: Infestation | 20 | completed | 6881.5 | 6886.9 | 5.3 |
| 10113 | Expedition: Evil from the Ether! | 23 | completed | 6888.6 | 6909.0 | 20.4 |
| 10114 | Expedition: Evil from the Ether! | 23 | accepted | 6909.5 |  |  |
| 6710 | Extinguishing the Embers | 21 | completed | 6912.8 | 7113.1 | 200.3 |
| 6716 | Give me the SitRep | 20 | completed | 7145.0 | 7222.7 | 77.8 |
| 6720 | Running Dry | 20 | completed | 7228.6 | 7318.0 | 89.4 |
| 6730 | Reply In Kind | 20 | completed | 7318.7 | 7635.2 | 316.6 |
| 6718 | Refit and Refuel | 20 | completed | 7643.2 | 7691.2 | 47.9 |
| 6725 | Clean Dressings and Dirty Jokes | 20 | completed | 7703.4 | 7751.4 | 48.0 |
| 6719 | Alloy Allies | 20 | completed | 7772.0 | 7820.5 | 48.5 |
| 7660 | What is going on here? | 50 | completed | 7841.9 | 7842.5 | 0.6 |
| 7657 | Debugging the System | 20 | completed | 7846.3 | 7860.9 | 14.6 |
| 7658 | Outing the Mole | 20 | completed | 7861.6 | 7908.8 | 47.2 |
| 6721 | Find Your Quarry | 20 | completed | 7954.6 | 8493.9 | 539.3 |
| 6723 | Severing the Rotten | 20 | completed | 8494.6 | 8714.0 | 219.4 |
| 6724 | Blind Hunt | 20 | completed | 8714.7 | 8843.1 | 128.4 |
| 6732 | Into the Fires | 21 | completed | 8843.9 | 8901.7 | 57.8 |
| 6703 | Into the Warhound's Maw | 21 | completed | 8902.3 | 8974.3 | 71.9 |
| 6708 | The Hammer of Sundering | 21 | completed | 8974.9 | 9147.5 | 172.6 |
| 6727 | Like the Voreth | 21 | completed | 9148.2 | 9227.3 | 79.1 |
| 6822 | Chain Sunderer | 21 | completed | 9228.0 | 9497.8 | 269.9 |
| 6714 | Fire in the Sky | 21 | completed | 9498.7 | 9592.4 | 93.8 |
| 6713 | The Chainforgers | 21 | completed | 9593.4 | 9894.5 | 301.1 |
| 6711 | Smite the Smiths | 21 | completed | 9895.2 | 10171.1 | 275.9 |
| 6706 | Fall of the Bladevault Keeper | 21 | completed | 10171.8 | 10185.5 | 13.7 |
| 6751 | Long Shelf Life | 21 | completed | 10238.7 | 10418.4 | 179.6 |
| 6753 | While You're Here... | 21 | completed | 10434.6 | 10435.2 | 0.6 |
| 6754 | Can You Keep a Secret? | 21 | completed | 10435.9 | 10530.2 | 94.3 |
| 6755 | XAS Should Be KOS | 21 | completed | 10530.8 | 10804.4 | 273.5 |
| 6788 | No Granok Unturned | 21 | completed | 10805.2 | 10845.2 | 40.0 |
| 6783 | Mistakes Do Happen | 21 | completed | 10858.1 | 11221.3 | 363.1 |
| 6771 | Within a Stone's Throw | 21 | completed | 11259.9 | 11332.5 | 72.6 |
| 6772 | Rock Crusher | 21 | completed | 11333.2 | 11989.9 | 656.7 |
| 6776 | Dropped and Gone | 21 | completed | 11990.7 | 12075.6 | 84.9 |
| 6810 | Data Loss | 21 | completed | 12076.2 | 12223.9 | 147.6 |
| 6707 | Bladebane | 21 | completed | 12248.7 | 12368.4 | 119.7 |
| 8126 | Report to Palerock Post | 23 | completed | 12427.1 | 12465.8 | 38.7 |
| 5355 | Strong Defenses | 23 | completed | 12466.4 | 12538.8 | 72.4 |
| 5357 | Miner Cutoff | 23 | completed | 12539.4 | 12861.1 | 321.7 |
| 5669 | Convoy to Wigwalli | 25 | completed | 12905.1 | 12906.3 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 12906.9 | 12918.3 | 11.4 |
| 5572 | Charting the Course | 25 | completed | 12918.9 | 12928.0 | 9.0 |
| 5574 | In the Bosun's Brig | 25 | completed | 12928.6 | 12984.5 | 55.9 |
| 5578 | Portside of Starboard | 25 | completed | 12985.4 | 13193.2 | 207.8 |
| 5576 | Redmoon's Reekage | 25 | accepted | 13194.0 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 13218.8 | 13596.1 | 377.3 |
| 5725 | Critical Condition | 25 | completed | 13617.3 | 14603.0 | 985.7 |
| 5726 | For Science | 25 | completed | 14614.0 | 14672.5 | 58.4 |
| 5721 | Four Deadly Sins | 25 | completed | 14677.5 | 14928.0 | 250.5 |
| 5720 | The Dead Walking | 25 | completed | 14931.5 | 15353.7 | 422.2 |
| 5717 | No Man Left For Dead | 25 | completed | 15354.7 | 15479.4 | 124.7 |
| 5723 | Walking on Eggshells | 25 | completed | 15480.0 | 15509.7 | 29.7 |
| 5888 | Into the Undertow | 27 | accepted | 15508.4 |  |  |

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

- action_set_updates: 6
- activations: 244
- amps_taken: 22
- attackers_cleared: 150
- bags_equipped: 0
- bags_full: 37
- cast_refused_0x33: 132
- cast_refused_0xA6: 6
- cast_refused_0xD: 561
- cast_refused_0xF: 2
- casts: 6534
- client_packets_received: 720443
- combat_log_entries: 54469
- creatures_avoided: 1
- csi_answered: 57
- deaths: 8
- equipped_upgrades: 16
- fight_notes: 18
- fight_seconds: 6612
- fight_secs_died: 42
- fight_secs_futile: 60
- fight_secs_goal: 0
- fight_secs_killed: 6090
- fight_secs_timeout: 420
- fights_died: 5
- fights_futile: 6
- fights_goal: 1
- fights_killed: 403
- fights_timeout: 7
- fights_unfinished: 19
- gm_commands: 12
- group_quests_skipped: 16
- holocrypt_wakes: 7
- items_discarded: 158
- items_sold: 113
- junk_deleted: 151
- kills: 403
- loot_granted: 833
- loot_offered: 833
- metres_straight: 64103.261492309575
- metres_walked: 64057.94856199385
- objective_attempts: 172
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 1
- quest_ability_casts: 6
- quests_completed: 81
- repair_not_reached: 1
- repairs: 5
- retreats: 3
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Challenge': 15, 'MoveCheck': 1, 'ZoneChange': 6, 'untagged': 2}
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 69481
- taxi_gate_other_world: 4
- taxi_no_no_node_near_target: 100
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 264
- taxi_notes: 80
- teleports: 42
- time_combat_s: 6833
- time_dialog_s: 54
- time_housekeeping_s: 53
- time_loot_s: 346
- time_overhead_s: 490
- time_pump_s: 15323
- time_recover_s: 486
- time_stuck_s: 1060
- time_travel_s: 6739
- time_using_s: 784
- travel_calls: 370
- turn_in_room_made: 0
- units_credited: 238
- units_missed: 2
- vacuums: 400
- xp_gm: 339240
- xp_kill: 325932
- xp_kill_events: 422
- xp_other: 4718
- xp_quest: 278032
- xp_rest_bonus: 0
- zone_changes: 198
