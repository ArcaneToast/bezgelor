# Day one: esper (Dominion), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7e041ebf` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 17421.2 s (budget 28800 s) |
| Quests | 76 completed of 79 attempted |
| Deaths | 26 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 9.0 |
| 16 | 4105.7 |
| 17 | 6703.3 |
| 18 | 11739.3 |
| 19 | 14468.2 |
| 20 | 17420.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6313 | Citizens Under Siege | 18 | completed | 21.8 | 51.8 | 30.1 |
| 6324 | Defenses Offline | 18 | completed | 52.5 | 107.4 | 54.9 |
| 6403 | Blackheart Slayer | 18 | completed | 108.0 | 852.8 | 744.8 |
| 6332 | Disable the Detonators | 18 | completed | 867.9 | 1027.3 | 159.4 |
| 6440 | Dominion Reserves | 18 | completed | 1028.4 | 1118.4 | 90.0 |
| 6346 | Detonator Duplicates | 18 | completed | 1119.1 | 1202.8 | 83.8 |
| 6355 | Close The Portals | 18 | accepted | 1203.5 |  |  |
| 6571 | Scrap for Enhancements | 18 | completed | 2659.1 | 2698.4 | 39.3 |
| 6565 | Scrap for Damage Booster | 18 | completed | 2699.0 | 2699.6 | 0.6 |
| 6569 | Scrap for Heal Booster | 18 | completed | 2700.2 | 2700.8 | 0.6 |
| 6570 | Scrap for Defense Booster | 18 | completed | 2701.4 | 2702.0 | 0.6 |
| 5651 | Redsnout the Ravenous | 15 | completed | 2745.3 | 2797.8 | 52.5 |
| 5652 | Strangling Strangleweed | 15 | completed | 2801.0 | 2841.6 | 40.6 |
| 5880 | Resuming Production | 16 | completed | 2886.3 | 3076.9 | 190.6 |
| 5931 | Robo Recycling | 16 | completed | 3087.3 | 3766.1 | 678.8 |
| 3896 | Robo Resurrection | 16 | completed | 3788.1 | 3802.3 | 14.2 |
| 3904 | Hostile Geomorphs | 16 | accepted | 3803.0 |  |  |
| 3947 | Another Successful Procedure | 17 | completed | 4074.7 | 4103.0 | 28.3 |
| 7367 | Puddles of Trouble | 17 | completed | 4105.1 | 4105.7 | 0.6 |
| 6029 | Distress Call | 17 | completed | 4106.5 | 4139.1 | 32.7 |
| 5910 | Station A-22 Relief | 17 | completed | 4140.0 | 4157.8 | 17.7 |
| 5980 | Buzzbing Onslaught | 17 | completed | 4158.4 | 4179.5 | 21.1 |
| 5928 | Honeyhive Defenders | 17 | completed | 4181.8 | 4788.4 | 606.7 |
| 5973 | Top Tier Taste | 15 | completed | 4808.4 | 4955.1 | 146.7 |
| 6006 | Death to the Queen | 17 | completed | 4978.2 | 5071.5 | 93.3 |
| 5977 | Station B-34 Relief | 17 | completed | 5072.2 | 5093.2 | 21.0 |
| 6021 | Station B-34 SOS | 17 | completed | 5093.8 | 5094.4 | 0.6 |
| 5991 | Artillery for Breakfast | 17 | completed | 5109.9 | 5223.0 | 113.1 |
| 6032 | Order of Battle | 17 | completed | 5223.6 | 5507.0 | 283.4 |
| 6010 | Extreme Prejudice | 17 | completed | 5507.6 | 5599.8 | 92.2 |
| 6051 | Invasion Averted | 17 | completed | 5600.6 | 5601.8 | 1.2 |
| 7698 | Miner Yeti Report | 16 | completed | 5628.6 | 5706.0 | 77.4 |
| 5976 | A Dishonest Mistake | 16 | completed | 5727.8 | 5757.2 | 29.4 |
| 6011 | Pink Slips For Everyone | 16 | completed | 5757.8 | 5847.8 | 90.0 |
| 6012 | Freebot Negotiations | 16 | completed | 5848.4 | 5894.9 | 46.4 |
| 3905 | Getting Out the Code | 16 | completed | 5895.5 | 6012.8 | 117.3 |
| 6327 | Crystalline Immunity  | 19 | completed | 6081.7 | 7252.7 | 1171.0 |
| 6330 | We'll Need Something Sticky... | 19 | completed | 7253.3 | 7917.9 | 664.5 |
| 6329 | Terminite Termination | 19 | accepted | 7918.5 |  |  |
| 7583 | Expedition: Salvage Rights | 20 | completed | 8313.2 | 8334.2 | 21.0 |
| 10127 | Expedition: Infestation | 20 | completed | 8334.9 | 8341.5 | 6.6 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 8342.9 | 8924.4 | 581.5 |
| 10613 | The Greatest Race | 15 | completed | 8925.6 | 9040.9 | 115.2 |
| 10097 | Alpha Sanctum Expedition | 15 | completed | 9095.1 | 9099.7 | 4.5 |
| 8833 | Sim Core: Marvelous Mimicry | 15 | completed | 9100.7 | 9323.5 | 222.7 |
| 5674 | The Evil Within | 15 | completed | 9351.8 | 9549.8 | 198.0 |
| 5551 | Re-Salvage Operation | 15 | completed | 9571.7 | 9855.7 | 284.0 |
| 5550 | The Hermit's Rotgut | 15 | completed | 9893.0 | 9930.0 | 37.0 |
| 5666 | Keeping an Eye Out | 15 | completed | 9984.3 | 10055.1 | 70.8 |
| 5665 | From the Shadows | 15 | completed | 10055.8 | 10242.8 | 187.0 |
| 5671 | The Mother of All Spiders | 15 | completed | 10243.4 | 10334.3 | 90.9 |
| 2581 | Bringing in the Harvest | 15 | completed | 10346.8 | 11101.2 | 754.5 |
| 5613 | Radio Silence | 15 | completed | 11119.6 | 11174.9 | 55.2 |
| 5614 | Self-Reliance | 15 | completed | 11178.9 | 11376.7 | 197.8 |
| 5615 | Search Party | 15 | completed | 11380.5 | 11493.9 | 113.4 |
| 6442 | More Scrap for the Pile | 19 | completed | 11537.3 | 12509.1 | 971.8 |
| 6421 | Medical Defense | 19 | completed | 12511.6 | 12521.7 | 10.1 |
| 6439 | Disrupting Power | 19 | completed | 12522.4 | 12758.7 | 236.3 |
| 6427 | Priceless Cargo | 19 | completed | 12759.4 | 13005.9 | 246.6 |
| 6540 | Abandoned Tech | 19 | completed | 13014.4 | 13118.5 | 104.1 |
| 6466 | Administrative Error | 19 | completed | 13120.9 | 13261.2 | 140.3 |
| 6420 | Collegium Under Attack | 19 | completed | 13264.5 | 13265.1 | 0.6 |
| 6425 | Imprint Identification | 19 | completed | 13265.8 | 13581.8 | 316.0 |
| 6188 | Breaker of Bonds | 19 | completed | 13604.7 | 13993.7 | 389.0 |
| 6207 | Bingberry Bootlegging | 19 | completed | 13994.3 | 14468.2 | 473.9 |
| 6245 | Loading Zone: No Landing | 19 | completed | 14469.0 | 14634.2 | 165.2 |
| 6265 | Stomping Out the Embers | 19 | completed | 14662.1 | 14895.8 | 233.7 |
| 6544 | Contraband Cleanup | 19 | completed | 14896.4 | 15532.3 | 635.8 |
| 6295 | Fallow Fields | 19 | completed | 15533.0 | 15764.7 | 231.8 |
| 6315 | Put Him Down | 19 | completed | 15793.4 | 15911.6 | 118.3 |
| 6326 | One Last Breath | 19 | completed | 15941.3 | 16145.8 | 204.5 |
| 6215 | Vital Harvest | 19 | completed | 16146.5 | 16356.4 | 209.9 |
| 6198 | A Farmer's Secret... | 19 | completed | 16386.8 | 16500.4 | 113.6 |
| 6707 | Bladebane | 21 | completed | 16512.5 | 16674.9 | 162.4 |
| 6706 | Fall of the Bladevault Keeper | 21 | completed | 16675.5 | 16689.7 | 14.2 |
| 6703 | Into the Warhound's Maw | 21 | completed | 16691.2 | 16762.8 | 71.6 |
| 6708 | The Hammer of Sundering | 21 | completed | 16763.4 | 17020.4 | 256.9 |
| 6727 | Like the Voreth | 21 | completed | 17021.2 | 17113.3 | 92.1 |
| 6822 | Chain Sunderer | 21 | completed | 17114.0 | 17420.9 | 306.9 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6355 Close The Portals | the objective didn't advance in three tries | kill [29540, 27465, 37630, 37627]; objective text: "Kill $m(creature=27465) and $m(creature=29540)"; progress 1/12 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3904 Hostile Geomorphs | the objective didn't advance in three tries | kill [26189]; objective text: "Destroy $m(creature=26189)"; progress 0/10 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6329 Terminite Termination | the objective didn't advance in three tries | kill [27411, 28405, 62054, 62058]; objective text: "Kill Putrid Terminites"; progress 100/1000 after 3 attempts (0 s last) |  |
| no_spawn | 1 | 7583  | a creature the quest needs has no spawn in the world data | no spawn of [36831] ("Transport to Blue Sparrow") in world 1232 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_in_combat: 5
- action_set_updates: 6
- activations: 254
- amps_taken: 17
- attackers_cleared: 165
- bags_equipped: 0
- bags_full: 47
- cast_refused_0x11: 1
- cast_refused_0x33: 467
- cast_refused_0xA6: 3
- cast_refused_0xB6: 758
- cast_refused_0xD: 17
- cast_refused_0xF: 3
- casts: 7550
- client_packets_received: 250692
- combat_log_entries: 14704
- creatures_avoided: 1
- csi_answered: 38
- deaths: 26
- equipped_upgrades: 13
- fight_notes: 40
- fight_seconds: 7893
- fight_secs_died: 31
- fight_secs_futile: 1153
- fight_secs_killed: 5149
- fight_secs_timeout: 1560
- fights_died: 5
- fights_futile: 71
- fights_killed: 276
- fights_timeout: 26
- fights_unfinished: 102
- gm_commands: 12
- group_quests_skipped: 12
- heals_cast: 942
- holocrypt_wakes: 16
- items_discarded: 164
- items_sold: 65
- junk_deleted: 138
- kills: 276
- loot_granted: 588
- loot_offered: 588
- metres_straight: 57389.55719040267
- metres_walked: 57046.87532657935
- objective_attempts: 179
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 8
- quest_abilities_granted: 5
- quest_abilities_removed: 5
- quest_ability_casts: 13
- quests_completed: 76
- repair_not_reached: 1
- repairs: 4
- rest_heals: 109
- retreats: 3
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 5, 'Instance': 1, 'MoveCheck': 5, 'Quest': 1, 'Terrain': 1, 'ZoneChange': 18, 'untagged': 1}
- shields_cast: 159
- side_content_checks: 1
- side_content_foreign_world: 1
- spell_cast_notes: 6
- spells_started: 20916
- taxi_flights: 2
- taxi_gate_other_world: 3
- taxi_no_margin: 4
- taxi_no_no_node_near_target: 109
- taxi_no_no_unlocked_nodes: 3
- taxi_no_no_vendor_in_reach: 206
- taxi_notes: 80
- taxi_s: 547
- teleports: 11
- time_combat_s: 8075
- time_dialog_s: 49
- time_housekeeping_s: 45
- time_loot_s: 225
- time_overhead_s: 490
- time_pump_s: 17167
- time_recover_s: 1307
- time_stuck_s: 934
- time_travel_s: 6473
- time_using_s: 757
- travel_calls: 327
- turn_in_room_made: 0
- units_credited: 259
- units_missed: 2
- vacuums: 280
- xp_gm: 99820
- xp_kill: 121650
- xp_kill_events: 303
- xp_quest: 118641
- xp_rest_bonus: 0
- zone_changes: 172
