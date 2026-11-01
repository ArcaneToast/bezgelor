# Day one: medic (Exile), strict mode, 2026-11-01

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `022d92f2` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 7818.9 s (budget 14400 s) |
| Quests | 45 completed of 47 attempted |
| Deaths | 2 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/warrior/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/spellslinger/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/esper/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/medic/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/stalker/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/engineer/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|dominion/warrior/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/spellslinger/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/esper/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/medic/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/stalker/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/engineer/human/strict/15-20/22:-2180.897,-904.715,-805.933:15' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=20 DAY_ONE_TIME_BUDGET=14400 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.4 |
| 16 | 1220.9 |
| 17 | 2047.7 |
| 18 | 3336.1 |
| 19 | 4876.2 |
| 20 | 7818.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4532 | Blow Them Away | 18 | completed | 605.4 | 935.5 | 330.1 |
| 4928 | High Cliff Research | 18 | completed | 955.0 | 999.8 | 44.8 |
| 4929 | Delicious Datachron | 18 | completed | 1000.6 | 1043.9 | 43.3 |
| 4514 | Darkspur Payback | 18 | completed | 1046.1 | 1271.3 | 225.2 |
| 4516 | Boss Xagg's Due | 18 | completed | 1272.1 | 1427.3 | 155.2 |
| 4717 | Moving Forward | 18 | completed | 1428.4 | 1518.6 | 90.2 |
| 4506 | Missing Scientists | 19 | completed | 1519.6 | 1613.3 | 93.7 |
| 4507 | Establish a Perimeter | 19 | completed | 1614.4 | 1717.2 | 102.8 |
| 4508 | Taken Away | 19 | completed | 1737.0 | 1874.0 | 137.0 |
| 4510 | Rescuing the Taken | 19 | completed | 1874.9 | 1955.7 | 80.8 |
| 5500 | Pell Interrogation | 19 | completed | 1956.5 | 1957.1 | 0.6 |
| 4509 | Urgent Rescue | 19 | completed | 1957.9 | 2106.2 | 148.2 |
| 4512 | Power Unleashed | 19 | completed | 2107.1 | 2254.0 | 146.9 |
| 4963 | Signal after the Storm | 20 | completed | 2255.7 | 2279.6 | 23.9 |
| 4665 | The Dominion Is Coming! | 20 | completed | 2280.3 | 2335.3 | 55.0 |
| 4663 | Emergency Rescue | 20 | completed | 2336.0 | 2565.4 | 229.4 |
| 4664 | Under Attack | 20 | completed | 2566.0 | 2657.5 | 91.4 |
| 4993 | Hostile Harvest | 20 | completed | 2664.7 | 2901.8 | 237.1 |
| 4621 | Training the XAS | 19 | completed | 2920.8 | 2935.7 | 14.9 |
| 4617 | All's Well that Ends Pell | 19 | completed | 2940.7 | 3195.7 | 255.0 |
| 4534 | Equipment Recovery | 19 | completed | 3214.0 | 3335.6 | 121.6 |
| 4606 | To Pell and Back | 19 | completed | 3370.7 | 3410.3 | 39.6 |
| 5346 | Expedition: Salvage Rights | 20 | completed | 3444.1 | 3466.3 | 22.3 |
| 10127 | Expedition: Infestation | 20 | completed | 3467.2 | 3473.7 | 6.6 |
| 5491 | Peril at Crosswind Post | 21 | completed | 3482.6 | 3483.3 | 0.7 |
| 5324 | Set Them Free | 21 | completed | 3484.7 | 3570.8 | 86.1 |
| 5325 | Suffering of the Soulrotted | 21 | completed | 3571.8 | 3810.4 | 238.6 |
| 4937 | The Interloper | 21 | completed | 3830.3 | 3831.4 | 1.1 |
| 4938 | One Last Haircut | 21 | completed | 3832.3 | 4260.5 | 428.2 |
| 4683 | Exotic Game | 21 | completed | 4261.4 | 4369.4 | 108.0 |
| 4731 | Summoning the Ravager | 20 | completed | 4386.4 | 4787.1 | 400.6 |
| 4732 | Defeating the Ravager | 20 | completed | 4787.9 | 4876.1 | 88.2 |
| 5323 | Strange Idol | 20 | completed | 4916.5 | 4962.5 | 46.0 |
| 4615 | Mysterious Mixture | 19 | completed | 5003.2 | 5035.9 | 32.7 |
| 4511 | Storm's Breath | 19 | completed | 5036.6 | 5219.0 | 182.4 |
| 5497 | [Dungeon] The Eye of the Storm | 19 | completed | 5263.4 | 5264.6 | 1.2 |
| 5328 | Marching Orders | 21 | completed | 5300.6 | 5301.4 | 0.8 |
| 7346 | Sic 'Em! | 20 | completed | 5351.1 | 6144.0 | 792.8 |
| 7347 | Sniffing Out Poul | 20 | completed | 6144.6 | 6196.2 | 51.6 |
| 7348 | Freeing Feathers | 20 | completed | 6196.9 | 6488.6 | 291.6 |
| 7350 | Dog Eat Dog | 20 | completed | 6489.3 | 6573.9 | 84.6 |
| 5333 | Playing With Fire | 21 | completed | 6594.4 | 6946.3 | 351.9 |
| 5332 | Broodlord of the Stormwing | 21 | accepted | 6966.7 |  |  |
| 5492 | The Chompacabra Menace | 21 | completed | 7359.3 | 7631.4 | 272.1 |
| 4666 | Take the Fight to Them | 20 | completed | 7658.8 | 7683.7 | 24.9 |
| 4667 | Burn It Down | 20 | accepted | 7684.7 |  |  |
| 4531 | Clearing the Canyon | 18 | completed |  | 604.2 |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| action_set_refused | 1 |  | an action set change was refused | no ServerActionSet after ClientRequestActionSetChanges |  |
| no_dialog | 1 | 4531  | no ServerDialogStart after talking to the giver | no ServerDialogStart from 16677 |  |
| accept_refused | 1 | 4531 Clearing the Canyon | the server didn't accept the quest | no ServerQuestStateChange Accepted from Vera Thinbranch (16677) |  |
| no_spawn | 1 | 4516  | a creature the quest needs has no spawn in the world data | no spawn of [16670] ("Dust Stalker's Access Panel") in world 1138 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 1 | 5346  | a creature the quest needs has no spawn in the world data | no spawn of [22988] ("Transport to Blue Sparrow") in world 1232 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 5332 Broodlord of the Stormwing | the objective didn't advance in three tries | kill [17340]; objective text: "Kill $(creature=17340)"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 2
- action_set_updates: 6
- activations: 85
- amps_taken: 17
- attackers_cleared: 39
- bags_equipped: 0
- bags_full: 31
- cast_refused_0x33: 771
- cast_refused_0xD: 737
- cast_refused_0xF: 3
- casts: 3447
- client_packets_received: 639494
- combat_log_entries: 62598
- csi_answered: 1
- deaths: 2
- equipped_upgrades: 8
- fight_notes: 15
- fight_seconds: 3204
- fight_secs_futile: 20
- fight_secs_killed: 2404
- fight_secs_timeout: 780
- fights_futile: 2
- fights_killed: 159
- fights_timeout: 13
- fights_unfinished: 15
- gm_commands: 12
- group_quests_skipped: 13
- heals_cast: 234
- holocrypt_wakes: 2
- items_discarded: 140
- items_sold: 12
- junk_deleted: 113
- kills: 159
- loot_granted: 357
- loot_offered: 359
- metres_straight: 28638.77657809312
- metres_walked: 28638.776578093613
- objective_attempts: 82
- quests_completed: 45
- repairs: 1
- rest_heals: 43
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 42, 'Terrain': 1, 'ZoneChange': 3, 'ZoneMap': 2, 'untagged': 9}
- spells_started: 75925
- taxi_gate_other_world: 1
- taxi_no_margin: 27
- taxi_no_no_node_near_target: 66
- taxi_no_no_unlocked_nodes: 2
- taxi_no_no_vendor_in_reach: 59
- taxi_notes: 80
- teleports: 7
- time_combat_s: 3310
- time_dialog_s: 82
- time_housekeeping_s: 57
- time_loot_s: 163
- time_overhead_s: 297
- time_pump_s: 6706
- time_recover_s: 386
- time_stuck_s: 243
- time_travel_s: 3279
- time_using_s: 246
- travel_calls: 155
- turn_in_room_made: 0
- units_credited: 85
- units_missed: 2
- vacuums: 160
- xp_gm: 99820
- xp_kill: 98973
- xp_kill_events: 178
- xp_other: 6750
- xp_quest: 136485
- xp_rest_bonus: 0
- zone_changes: 76
