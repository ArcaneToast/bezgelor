# Day one: spellslinger (Dominion), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 25: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `829bc8d5` |
| Race | human |
| Start | veteran |
| Segment | levels 20 to 25: A segment of a lane: the character was created at level 20 by a test command and placed at the start point, and was levelled to level 25. The levels before it were not played in this run. |
| Result | reached_target, level 25 of 25 |
| Runtime | 21151.1 s (budget 28800 s) |
| Quests | 79 completed of 83 attempted |
| Deaths | 15 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.8 |
| 21 | 3331.1 |
| 22 | 7438.1 |
| 23 | 13085.8 |
| 24 | 18093.4 |
| 25 | 21150.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5364 | Toxic Test Bed | 23 | completed | 16.5 | 17.1 | 0.6 |
| 5343 | Hazmat Training Course | 23 | completed | 17.7 | 39.5 | 21.8 |
| 5344 | Research Reclamation | 23 | completed | 40.1 | 192.2 | 152.1 |
| 5347 | Toxin Feeders | 23 | completed | 192.8 | 561.7 | 369.0 |
| 5353 | Data Recovery | 23 | completed | 590.5 | 1032.0 | 441.5 |
| 5348 | Neurotoxin Samples | 23 | completed | 1034.7 | 1357.0 | 322.3 |
| 5349 | Reclaiming the Lower Levels | 23 | completed | 1357.7 | 1475.1 | 117.4 |
| 5350 | Subterranean Grave | 23 | completed | 1475.7 | 2041.2 | 565.5 |
| 5352 | Elemental Origins | 23 | completed | 2058.7 | 2369.6 | 310.9 |
| 5358 | Power of a Frozen Heart | 23 | completed | 2399.5 | 2930.0 | 530.6 |
| 5369 | Digging for Clues | 23 | completed | 2936.3 | 3162.4 | 226.1 |
| 5370 | Scrapping the Scramblers | 23 | completed | 3163.0 | 3331.1 | 168.1 |
| 5367 | Finding Frozen Fuzzies | 23 | completed | 3353.2 | 3508.7 | 155.5 |
| 5368 | Evolving Eldan Tech | 23 | completed | 3509.6 | 3579.9 | 70.3 |
| 5450 | Demolitions Disposal | 23 | completed | 3585.8 | 3653.0 | 67.2 |
| 5354 | To Camp Virtue | 23 | completed | 3692.5 | 3693.2 | 0.6 |
| 5479 | Escaped | 23 | completed | 3693.8 | 3699.8 | 6.0 |
| 5478 | A Slight Discomfort | 23 | completed | 3700.4 | 3723.8 | 23.4 |
| 5393 | Bot's Eye View | 23 | completed | 3724.4 | 3838.6 | 114.2 |
| 5396 | The Source of Their Power | 23 | completed | 3839.2 | 4167.1 | 327.9 |
| 5395 | Nanite Negation | 23 | completed | 4167.7 | 4333.8 | 166.1 |
| 5398 | The Ascendant Champion | 23 | accepted | 4334.4 |  |  |
| 5394 | Uncovering the Truth | 23 | completed | 4383.9 | 4583.0 | 199.1 |
| 5397 | Purging the Truth(bound) | 23 | accepted | 4589.2 |  |  |
| 6820 | Leave No Trace | 21 | completed | 4942.6 | 5287.9 | 345.3 |
| 6736 | Break of Dawn | 21 | completed | 5288.6 | 5311.9 | 23.3 |
| 6738 | Osun Oversight | 21 | completed | 5312.6 | 5429.1 | 116.5 |
| 6749 | Overrun and Overgrown | 21 | completed | 5429.7 | 6090.5 | 660.8 |
| 6750 | Flip the Switch | 21 | completed | 6091.2 | 6335.1 | 244.0 |
| 6752 | Smoke Signals | 21 | completed | 6346.3 | 6638.2 | 291.9 |
| 9446 | [Dungeon] Into the Flames | 20 | completed | 6651.6 | 6652.8 | 1.2 |
| 6733 | Exanite Examination | 20 | completed | 6654.0 | 9914.7 | 3260.7 |
| 6726 | Osun Hurdles | 20 | completed | 9919.8 | 10067.6 | 147.8 |
| 10127 | Expedition: Infestation | 20 | completed | 10086.8 | 10092.5 | 5.7 |
| 10113 | Expedition: Evil from the Ether! | 23 | completed | 10094.2 | 10114.6 | 20.4 |
| 10114 | Expedition: Evil from the Ether! | 23 | accepted | 10115.2 |  |  |
| 6710 | Extinguishing the Embers | 21 | completed | 10118.3 | 10308.6 | 190.2 |
| 6716 | Give me the SitRep | 20 | completed | 10340.5 | 10418.3 | 77.8 |
| 6720 | Running Dry | 20 | completed | 10424.1 | 10521.3 | 97.2 |
| 6730 | Reply In Kind | 20 | completed | 10522.0 | 11096.7 | 574.7 |
| 6718 | Refit and Refuel | 20 | completed | 11104.8 | 11152.8 | 47.9 |
| 6725 | Clean Dressings and Dirty Jokes | 20 | completed | 11165.0 | 11212.8 | 47.8 |
| 6719 | Alloy Allies | 20 | completed | 11233.4 | 11261.6 | 28.2 |
| 7660 | What is going on here? | 50 | completed | 11283.0 | 11283.6 | 0.6 |
| 7657 | Debugging the System | 20 | completed | 11287.4 | 11302.0 | 14.5 |
| 7658 | Outing the Mole | 20 | completed | 11302.6 | 11386.8 | 84.2 |
| 6721 | Find Your Quarry | 20 | completed | 11433.4 | 12359.3 | 925.8 |
| 6723 | Severing the Rotten | 20 | completed | 12359.9 | 12521.6 | 161.7 |
| 6724 | Blind Hunt | 20 | completed | 12522.2 | 12658.6 | 136.4 |
| 6732 | Into the Fires | 21 | completed | 12660.9 | 12718.7 | 57.7 |
| 6703 | Into the Warhound's Maw | 21 | completed | 12719.3 | 12791.3 | 71.9 |
| 6708 | The Hammer of Sundering | 21 | completed | 12791.9 | 12976.9 | 185.0 |
| 6727 | Like the Voreth | 21 | completed | 12977.6 | 13085.8 | 108.2 |
| 6822 | Chain Sunderer | 21 | completed | 13086.6 | 13382.9 | 296.3 |
| 6714 | Fire in the Sky | 21 | completed | 13383.9 | 13486.8 | 102.9 |
| 6713 | The Chainforgers | 21 | completed | 13487.6 | 13824.0 | 336.4 |
| 6711 | Smite the Smiths | 21 | completed | 13824.7 | 14298.1 | 473.4 |
| 6706 | Fall of the Bladevault Keeper | 21 | completed | 14298.9 | 14312.7 | 13.8 |
| 6751 | Long Shelf Life | 21 | completed | 14366.2 | 14600.6 | 234.4 |
| 6753 | While You're Here... | 21 | completed | 14616.9 | 14617.5 | 0.6 |
| 6754 | Can You Keep a Secret? | 21 | completed | 14618.2 | 14757.9 | 139.7 |
| 6755 | XAS Should Be KOS | 21 | completed | 14758.6 | 15306.3 | 547.7 |
| 6788 | No Granok Unturned | 21 | completed | 15307.2 | 15347.2 | 40.0 |
| 6783 | Mistakes Do Happen | 21 | completed | 15360.2 | 15775.7 | 415.6 |
| 6771 | Within a Stone's Throw | 21 | completed | 15814.5 | 15887.1 | 72.6 |
| 6772 | Rock Crusher | 21 | completed | 15887.9 | 17102.4 | 1214.4 |
| 6776 | Dropped and Gone | 21 | completed | 17122.1 | 17206.9 | 84.8 |
| 6810 | Data Loss | 21 | completed | 17207.6 | 17382.4 | 174.9 |
| 6707 | Bladebane | 21 | completed | 17407.1 | 17540.3 | 133.2 |
| 8126 | Report to Palerock Post | 23 | completed | 17599.0 | 17637.6 | 38.6 |
| 5355 | Strong Defenses | 23 | completed | 17638.2 | 17710.5 | 72.3 |
| 5357 | Miner Cutoff | 23 | completed | 17711.1 | 18119.2 | 408.1 |
| 5669 | Convoy to Wigwalli | 25 | completed | 18162.9 | 18164.2 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 18164.7 | 18176.1 | 11.4 |
| 5572 | Charting the Course | 25 | completed | 18176.7 | 18185.7 | 9.0 |
| 5574 | In the Bosun's Brig | 25 | completed | 18186.3 | 18254.8 | 68.4 |
| 5578 | Portside of Starboard | 25 | completed | 18255.5 | 18474.7 | 219.2 |
| 5576 | Redmoon's Reekage | 25 | accepted | 18475.5 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 18571.9 | 19109.7 | 537.8 |
| 5716 | Priorities | 25 | completed | 19120.1 | 19168.1 | 48.0 |
| 5717 | No Man Left For Dead | 25 | completed | 19168.7 | 19328.6 | 159.8 |
| 5723 | Walking on Eggshells | 25 | completed | 19329.2 | 19358.9 | 29.7 |
| 5888 | Into the Undertow | 27 | completed | 19357.7 | 21150.5 | 1792.8 |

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

- action_set_in_combat: 2
- action_set_updates: 6
- activations: 224
- amps_taken: 22
- attackers_cleared: 132
- bags_equipped: 0
- bags_full: 32
- cast_refused_0xA7: 35
- cast_refused_0xF: 587
- casts: 9776
- client_packets_received: 642907
- combat_log_entries: 60700
- creatures_avoided: 3
- csi_answered: 57
- deaths: 15
- equipped_upgrades: 8
- fight_notes: 40
- fight_seconds: 11879
- fight_secs_died: 182
- fight_secs_futile: 60
- fight_secs_killed: 9717
- fight_secs_timeout: 1920
- fights_died: 9
- fights_futile: 6
- fights_killed: 391
- fights_timeout: 32
- fights_unfinished: 47
- gm_commands: 12
- group_quests_skipped: 16
- heals_cast: 449
- holocrypt_wakes: 12
- items_discarded: 189
- items_sold: 76
- junk_deleted: 177
- kills: 391
- loot_granted: 799
- loot_offered: 800
- metres_straight: 57809.46308995053
- metres_walked: 57775.33042296182
- move_corrections: 1
- objective_attempts: 187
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
- quests_completed: 79
- repairs: 7
- rest_heals: 106
- retreats: 2
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 37, 'MoveCheck': 1, 'ZoneChange': 6, 'untagged': 1}
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 77797
- taxi_gate_other_world: 4
- taxi_no_no_node_near_target: 101
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 237
- taxi_notes: 80
- teleports: 40
- time_combat_s: 12111
- time_dialog_s: 52
- time_housekeeping_s: 51
- time_loot_s: 326
- time_overhead_s: 488
- time_pump_s: 20712
- time_recover_s: 1342
- time_stuck_s: 770
- time_travel_s: 6079
- time_using_s: 703
- travel_calls: 344
- turn_in_room_made: 0
- units_credited: 222
- units_missed: 2
- vacuums: 384
- xp_gm: 339240
- xp_kill: 325284
- xp_kill_events: 415
- xp_other: 7796
- xp_quest: 267247
- xp_rest_bonus: 0
- zone_changes: 196
