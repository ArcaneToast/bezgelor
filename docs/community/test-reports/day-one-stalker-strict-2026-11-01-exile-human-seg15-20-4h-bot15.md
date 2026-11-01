# Day one: stalker (Exile), strict mode, 2026-11-01

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `022d92f2` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 7936.8 s (budget 14400 s) |
| Quests | 46 completed of 46 attempted |
| Deaths | 4 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/warrior/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/spellslinger/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/esper/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/medic/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/stalker/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/engineer/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|dominion/warrior/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/spellslinger/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/esper/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/medic/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/stalker/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/engineer/human/strict/15-20/22:-2180.897,-904.715,-805.933:15' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=20 DAY_ONE_TIME_BUDGET=14400 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 12.3 |
| 16 | 1759.0 |
| 17 | 2701.0 |
| 18 | 4683.8 |
| 19 | 6201.9 |
| 20 | 7936.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4532 | Blow Them Away | 18 | completed | 755.9 | 1664.0 | 908.0 |
| 4928 | High Cliff Research | 18 | completed | 1683.0 | 1726.9 | 43.9 |
| 4929 | Delicious Datachron | 18 | completed | 1727.6 | 1759.0 | 31.4 |
| 4514 | Darkspur Payback | 18 | completed | 1761.0 | 2070.5 | 309.5 |
| 4516 | Boss Xagg's Due | 18 | completed | 2071.2 | 2252.0 | 180.8 |
| 4717 | Moving Forward | 18 | completed | 2252.9 | 2337.7 | 84.8 |
| 4506 | Missing Scientists | 19 | completed | 2338.6 | 2430.1 | 91.5 |
| 4507 | Establish a Perimeter | 19 | completed | 2431.0 | 2486.1 | 55.0 |
| 4508 | Taken Away | 19 | completed | 2486.7 | 2582.5 | 95.8 |
| 4510 | Rescuing the Taken | 19 | completed | 2583.3 | 2698.9 | 115.6 |
| 5500 | Pell Interrogation | 19 | completed | 2699.9 | 2701.0 | 1.1 |
| 4509 | Urgent Rescue | 19 | completed | 2702.4 | 3041.1 | 338.7 |
| 4512 | Power Unleashed | 19 | completed | 3042.4 | 3244.3 | 201.9 |
| 4963 | Signal after the Storm | 20 | completed | 3246.0 | 3270.1 | 24.1 |
| 4665 | The Dominion Is Coming! | 20 | completed | 3270.8 | 3327.0 | 56.1 |
| 4663 | Emergency Rescue | 20 | completed | 3327.9 | 3576.7 | 248.8 |
| 4664 | Under Attack | 20 | completed | 3577.7 | 3670.1 | 92.4 |
| 4993 | Hostile Harvest | 20 | completed | 3677.4 | 3928.7 | 251.2 |
| 4621 | Training the XAS | 19 | completed | 3947.3 | 3961.9 | 14.6 |
| 4617 | All's Well that Ends Pell | 19 | completed | 3966.9 | 4448.0 | 481.1 |
| 4534 | Equipment Recovery | 19 | completed | 4466.3 | 4611.0 | 144.8 |
| 4606 | To Pell and Back | 19 | completed | 4644.8 | 4683.7 | 38.9 |
| 5346 | Expedition: Salvage Rights | 20 | completed | 4717.4 | 4739.2 | 21.8 |
| 10127 | Expedition: Infestation | 20 | completed | 4740.2 | 4746.6 | 6.4 |
| 5491 | Peril at Crosswind Post | 21 | completed | 4754.7 | 4755.2 | 0.6 |
| 5324 | Set Them Free | 21 | completed | 4755.9 | 4815.0 | 59.0 |
| 5325 | Suffering of the Soulrotted | 21 | completed | 4815.7 | 5033.5 | 217.8 |
| 4937 | The Interloper | 21 | completed | 5052.3 | 5052.9 | 0.6 |
| 4938 | One Last Haircut | 21 | completed | 5053.5 | 5318.8 | 265.3 |
| 4683 | Exotic Game | 21 | completed | 5319.7 | 5417.3 | 97.6 |
| 4731 | Summoning the Ravager | 20 | completed | 5434.2 | 6029.7 | 595.5 |
| 4732 | Defeating the Ravager | 20 | completed | 6030.4 | 6115.4 | 85.0 |
| 5323 | Strange Idol | 20 | completed | 6155.7 | 6201.9 | 46.2 |
| 4615 | Mysterious Mixture | 19 | completed | 6243.0 | 6276.2 | 33.2 |
| 4511 | Storm's Breath | 19 | completed | 6277.3 | 6448.2 | 170.9 |
| 5497 | [Dungeon] The Eye of the Storm | 19 | completed | 6492.4 | 6493.6 | 1.2 |
| 5328 | Marching Orders | 21 | completed | 6529.6 | 6530.2 | 0.6 |
| 7346 | Sic 'Em! | 20 | completed | 6580.1 | 7028.8 | 448.7 |
| 7347 | Sniffing Out Poul | 20 | completed | 7030.1 | 7065.1 | 35.1 |
| 7348 | Freeing Feathers | 20 | completed | 7066.1 | 7387.8 | 321.7 |
| 7350 | Dog Eat Dog | 20 | completed | 7388.7 | 7421.6 | 32.9 |
| 5333 | Playing With Fire | 21 | completed | 7423.5 | 7575.4 | 152.0 |
| 5332 | Broodlord of the Stormwing | 21 | completed | 7576.1 | 7679.9 | 103.8 |
| 5334 | Reading the Bones | 21 | completed | 7733.8 | 7851.2 | 117.4 |
| 4666 | Take the Fight to Them | 20 | completed | 7912.2 | 7936.2 | 23.9 |
| 4531 | Clearing the Canyon | 18 | completed |  | 755.1 |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| action_set_refused | 4 |  | an action set change was refused | no ServerActionSet after ClientRequestActionSetChanges |  |
| no_dialog | 1 | 4531  | no ServerDialogStart after talking to the giver | no ServerDialogStart from 16677 |  |
| accept_refused | 1 | 4531 Clearing the Canyon | the server didn't accept the quest | no ServerQuestStateChange Accepted from Vera Thinbranch (16677) |  |
| no_spawn | 1 | 4516  | a creature the quest needs has no spawn in the world data | no spawn of [16670] ("Dust Stalker's Access Panel") in world 1138 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 5346  | a creature the quest needs has no spawn in the world data | no spawn of [22988] ("Transport to Blue Sparrow") in world 1232 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_in_combat: 3
- action_set_updates: 5
- activations: 97
- amps_taken: 16
- attackers_cleared: 30
- bags_equipped: 0
- bags_full: 25
- cast_refused_0x35: 452
- cast_refused_0xB6: 209
- cast_refused_0xD: 80
- cast_refused_0xF: 2
- casts: 3783
- client_packets_received: 674472
- combat_log_entries: 64525
- csi_answered: 1
- deaths: 4
- equipped_upgrades: 8
- fight_notes: 14
- fight_seconds: 2877
- fight_secs_died: 1
- fight_secs_futile: 45
- fight_secs_killed: 2171
- fight_secs_timeout: 660
- fights_died: 1
- fights_futile: 2
- fights_killed: 148
- fights_timeout: 11
- fights_unfinished: 14
- gm_commands: 12
- group_quests_skipped: 13
- holocrypt_wakes: 2
- items_discarded: 121
- items_sold: 12
- junk_deleted: 96
- kills: 148
- loot_granted: 317
- loot_offered: 322
- metres_straight: 32178.88331434136
- metres_walked: 32178.88331434267
- objective_attempts: 80
- quests_completed: 46
- repairs: 2
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 4, 'Challenge': 50, 'Terrain': 1, 'ZoneChange': 2, 'untagged': 8}
- spells_started: 77767
- taxi_gate_other_world: 1
- taxi_no_margin: 27
- taxi_no_no_node_near_target: 66
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 63
- taxi_notes: 80
- teleports: 4
- time_combat_s: 2979
- time_dialog_s: 70
- time_housekeeping_s: 82
- time_loot_s: 136
- time_overhead_s: 318
- time_pump_s: 6877
- time_recover_s: 446
- time_stuck_s: 191
- time_travel_s: 3621
- time_using_s: 284
- travel_calls: 159
- turn_in_room_made: 0
- units_credited: 94
- units_missed: 3
- vacuums: 144
- xp_gm: 99820
- xp_kill: 91518
- xp_kill_events: 157
- xp_other: 7785
- xp_quest: 141409
- xp_rest_bonus: 0
- zone_changes: 79
