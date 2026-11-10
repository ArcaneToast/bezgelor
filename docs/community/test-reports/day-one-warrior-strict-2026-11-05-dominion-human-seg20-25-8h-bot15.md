# Day one: warrior (Dominion), strict mode, 2026-11-05

A headless client created a new character through the real protocol and played it from its starting zone towards level 25: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `829bc8d5` |
| Race | human |
| Start | veteran |
| Segment | levels 20 to 25: A segment of a lane: the character was created at level 20 by a test command and placed at the start point, and was levelled to level 25. The levels before it were not played in this run. |
| Result | reached_target, level 25 of 25 |
| Runtime | 17406.2 s (budget 28800 s) |
| Quests | 78 completed of 84 attempted |
| Deaths | 10 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.9 |
| 21 | 2255.1 |
| 22 | 5070.7 |
| 23 | 10072.5 |
| 24 | 14015.9 |
| 25 | 17405.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5364 | Toxic Test Bed | 23 | completed | 15.0 | 15.6 | 0.6 |
| 5343 | Hazmat Training Course | 23 | completed | 16.2 | 39.5 | 23.3 |
| 5344 | Research Reclamation | 23 | completed | 40.1 | 162.2 | 122.1 |
| 5347 | Toxin Feeders | 23 | completed | 162.8 | 381.4 | 218.6 |
| 5353 | Data Recovery | 23 | completed | 393.2 | 647.9 | 254.7 |
| 5348 | Neurotoxin Samples | 23 | completed | 650.5 | 886.1 | 235.6 |
| 5349 | Reclaiming the Lower Levels | 23 | completed | 886.8 | 936.1 | 49.2 |
| 5350 | Subterranean Grave | 23 | completed | 936.7 | 1197.8 | 261.1 |
| 5352 | Elemental Origins | 23 | completed | 1198.6 | 1479.2 | 280.6 |
| 5358 | Power of a Frozen Heart | 23 | completed | 1509.0 | 2001.4 | 492.5 |
| 5369 | Digging for Clues | 23 | completed | 2007.7 | 2160.6 | 153.0 |
| 5370 | Scrapping the Scramblers | 23 | completed | 2161.2 | 2288.8 | 127.6 |
| 5367 | Finding Frozen Fuzzies | 23 | completed | 2291.8 | 2472.5 | 180.6 |
| 5368 | Evolving Eldan Tech | 23 | completed | 2473.1 | 2530.7 | 57.6 |
| 5450 | Demolitions Disposal | 23 | completed | 2536.6 | 2569.6 | 32.9 |
| 5354 | To Camp Virtue | 23 | completed | 2609.1 | 2609.7 | 0.6 |
| 5479 | Escaped | 23 | completed | 2610.3 | 2616.3 | 6.0 |
| 5478 | A Slight Discomfort | 23 | completed | 2616.9 | 2640.4 | 23.5 |
| 5393 | Bot's Eye View | 23 | completed | 2641.0 | 2751.3 | 110.3 |
| 5396 | The Source of Their Power | 23 | completed | 2751.9 | 2941.7 | 189.9 |
| 5395 | Nanite Negation | 23 | completed | 2942.4 | 3079.9 | 137.6 |
| 5398 | The Ascendant Champion | 23 | accepted | 3080.6 |  |  |
| 5394 | Uncovering the Truth | 23 | completed | 3130.0 | 3329.9 | 199.9 |
| 5397 | Purging the Truth(bound) | 23 | accepted | 3336.2 |  |  |
| 6820 | Leave No Trace | 21 | completed | 3691.0 | 3955.2 | 264.2 |
| 6736 | Break of Dawn | 21 | completed | 3956.0 | 3979.4 | 23.4 |
| 6738 | Osun Oversight | 21 | completed | 3980.0 | 4096.4 | 116.4 |
| 6749 | Overrun and Overgrown | 21 | completed | 4097.1 | 4424.6 | 327.5 |
| 6750 | Flip the Switch | 21 | completed | 4425.3 | 4640.2 | 215.0 |
| 6752 | Smoke Signals | 21 | completed | 4651.3 | 4862.0 | 210.7 |
| 9446 | [Dungeon] Into the Flames | 20 | completed | 4873.6 | 4874.8 | 1.2 |
| 6733 | Exanite Examination | 20 | completed | 4876.0 | 8291.0 | 3414.9 |
| 6726 | Osun Hurdles | 20 | completed | 8296.0 | 8410.2 | 114.2 |
| 10127 | Expedition: Infestation | 20 | completed | 8429.4 | 8434.9 | 5.5 |
| 10113 | Expedition: Evil from the Ether! | 23 | completed | 8436.5 | 8456.8 | 20.3 |
| 10114 | Expedition: Evil from the Ether! | 23 | accepted | 8457.4 |  |  |
| 6710 | Extinguishing the Embers | 21 | completed | 8460.5 | 8665.7 | 205.2 |
| 6716 | Give me the SitRep | 20 | completed | 8697.7 | 8775.4 | 77.8 |
| 6720 | Running Dry | 20 | completed | 8781.3 | 8874.5 | 93.2 |
| 6730 | Reply In Kind | 20 | completed | 8875.1 | 9191.3 | 316.2 |
| 6718 | Refit and Refuel | 20 | completed | 9199.4 | 9247.2 | 47.8 |
| 6725 | Clean Dressings and Dirty Jokes | 20 | completed | 9259.5 | 9307.2 | 47.8 |
| 6719 | Alloy Allies | 20 | completed | 9327.8 | 9356.0 | 28.2 |
| 7660 | What is going on here? | 50 | completed | 9377.5 | 9378.1 | 0.6 |
| 7657 | Debugging the System | 20 | completed | 9381.9 | 9396.4 | 14.5 |
| 7658 | Outing the Mole | 20 | completed | 9397.1 | 9421.2 | 24.1 |
| 6721 | Find Your Quarry | 20 | completed | 9467.9 | 9923.0 | 455.1 |
| 6723 | Severing the Rotten | 20 | completed | 9923.6 | 10072.5 | 148.9 |
| 6703 | Into the Warhound's Maw | 21 | completed | 10130.4 | 10202.4 | 71.9 |
| 6708 | The Hammer of Sundering | 21 | completed | 10203.2 | 10368.5 | 165.3 |
| 6727 | Like the Voreth | 21 | completed | 10369.5 | 10462.9 | 93.5 |
| 6822 | Chain Sunderer | 21 | completed | 10463.6 | 10731.0 | 267.4 |
| 6714 | Fire in the Sky | 21 | completed | 10731.7 | 10830.2 | 98.5 |
| 6713 | The Chainforgers | 21 | completed | 10831.0 | 11125.1 | 294.1 |
| 6711 | Smite the Smiths | 21 | completed | 11125.8 | 11494.7 | 368.9 |
| 6706 | Fall of the Bladevault Keeper | 21 | completed | 11495.4 | 11509.1 | 13.7 |
| 6751 | Long Shelf Life | 21 | completed | 11562.4 | 11802.8 | 240.3 |
| 6753 | While You're Here... | 21 | completed | 11819.0 | 11819.6 | 0.6 |
| 6754 | Can You Keep a Secret? | 21 | completed | 11820.3 | 11951.1 | 130.8 |
| 6755 | XAS Should Be KOS | 21 | completed | 11968.9 | 12331.2 | 362.2 |
| 6788 | No Granok Unturned | 21 | completed | 12332.0 | 12372.1 | 40.1 |
| 6783 | Mistakes Do Happen | 21 | completed | 12385.1 | 12736.4 | 351.3 |
| 6771 | Within a Stone's Throw | 21 | completed | 12775.1 | 12847.7 | 72.6 |
| 6772 | Rock Crusher | 21 | completed | 12848.4 | 13252.6 | 404.2 |
| 6776 | Dropped and Gone | 21 | completed | 13253.3 | 13338.1 | 84.8 |
| 6810 | Data Loss | 21 | completed | 13338.8 | 13504.0 | 165.3 |
| 6707 | Bladebane | 21 | completed | 13528.8 | 13651.8 | 123.0 |
| 8126 | Report to Palerock Post | 23 | completed | 13710.6 | 13749.2 | 38.7 |
| 5355 | Strong Defenses | 23 | completed | 13749.9 | 13822.3 | 72.4 |
| 5357 | Miner Cutoff | 23 | completed | 13822.9 | 14114.8 | 291.9 |
| 5669 | Convoy to Wigwalli | 25 | completed | 14158.6 | 14159.9 | 1.2 |
| 5570 | Missing Migisi | 25 | completed | 14160.5 | 14171.8 | 11.4 |
| 5572 | Charting the Course | 25 | completed | 14172.5 | 14181.5 | 9.0 |
| 5574 | In the Bosun's Brig | 25 | completed | 14182.2 | 14245.4 | 63.3 |
| 5578 | Portside of Starboard | 25 | completed | 14246.4 | 14465.3 | 218.9 |
| 5576 | Redmoon's Reekage | 25 | accepted | 14466.1 |  |  |
| 5577 | Redmoon's Ruin | 25 | completed | 14491.4 | 14975.3 | 483.9 |
| 5725 | Critical Condition | 25 | achieved | 14996.9 |  |  |
| 5726 | For Science | 25 | completed | 16122.3 | 16138.2 | 15.9 |
| 5721 | Four Deadly Sins | 25 | completed | 16143.2 | 16410.2 | 267.0 |
| 5720 | The Dead Walking | 25 | completed | 16411.0 | 16770.9 | 359.8 |
| 5717 | No Man Left For Dead | 25 | completed | 16771.9 | 16920.4 | 148.5 |
| 5723 | Walking on Eggshells | 25 | completed | 16921.0 | 16950.6 | 29.6 |
| 5888 | Into the Undertow | 27 | accepted | 16949.4 |  |  |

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
| turn_in_refused | 1 | 5725 Critical Condition | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 5723 Walking on Eggshells | the objective didn't advance in three tries | location [{51, {3823.769775, -1065.22583, 811.092529}}]; objective text: "Squash $m(creature=24352)"; progress 16/40 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 8
- action_set_updates: 6
- activations: 239
- amps_taken: 22
- attackers_cleared: 122
- bags_equipped: 0
- bags_full: 42
- cast_refused_0x33: 133
- cast_refused_0xA6: 3
- cast_refused_0xD: 270
- cast_refused_0xF: 322
- casts: 12438
- client_packets_received: 491284
- combat_log_entries: 42451
- creatures_avoided: 2
- csi_answered: 56
- deaths: 10
- equipped_upgrades: 16
- fight_notes: 40
- fight_seconds: 7967
- fight_secs_died: 44
- fight_secs_futile: 1680
- fight_secs_killed: 5043
- fight_secs_timeout: 1200
- fights_died: 5
- fights_futile: 107
- fights_killed: 354
- fights_timeout: 20
- fights_unfinished: 132
- gm_commands: 12
- group_quests_skipped: 16
- holocrypt_wakes: 8
- items_discarded: 183
- items_sold: 91
- junk_deleted: 172
- kills: 354
- loot_granted: 885
- loot_offered: 899
- metres_straight: 65808.49677510641
- metres_walked: 65422.99126600995
- objective_attempts: 179
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 467
- quest_abilities_granted: 10
- quest_abilities_removed: 1
- quest_ability_casts: 6
- quests_completed: 78
- repairs: 3
- retreats: 3
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 8, 'Challenge': 11, 'MoveCheck': 1, 'ZoneChange': 4, 'untagged': 2}
- side_content_checks: 1
- side_content_foreign_world: 1
- spells_started: 51086
- taxi_gate_other_world: 4
- taxi_no_no_node_near_target: 96
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 263
- taxi_notes: 80
- teleports: 40
- time_combat_s: 8225
- time_dialog_s: 108
- time_housekeeping_s: 53
- time_loot_s: 320
- time_overhead_s: 664
- time_pump_s: 17042
- time_recover_s: 470
- time_stuck_s: 944
- time_travel_s: 6782
- time_using_s: 784
- travel_calls: 365
- turn_in_room_made: 0
- units_credited: 231
- units_missed: 2
- vacuums: 367
- xp_gm: 339240
- xp_kill: 332909
- xp_kill_events: 459
- xp_other: 10873
- xp_quest: 263056
- xp_rest_bonus: 0
- zone_changes: 194
