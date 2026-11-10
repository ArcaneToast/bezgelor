# Day one: stalker (Dominion), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7e041ebf` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 12695.6 s (budget 28800 s) |
| Quests | 66 completed of 68 attempted |
| Deaths | 28 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.3 |
| 16 | 2047.0 |
| 17 | 4590.6 |
| 18 | 7616.3 |
| 19 | 10146.4 |
| 20 | 12695.2 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6313 | Citizens Under Siege | 18 | completed | 16.4 | 45.6 | 29.3 |
| 6324 | Defenses Offline | 18 | completed | 46.3 | 101.4 | 55.1 |
| 6403 | Blackheart Slayer | 18 | completed | 102.0 | 301.7 | 199.7 |
| 6332 | Disable the Detonators | 18 | completed | 302.5 | 409.1 | 106.6 |
| 6440 | Dominion Reserves | 18 | completed | 411.0 | 500.9 | 89.9 |
| 6346 | Detonator Duplicates | 18 | completed | 501.5 | 564.0 | 62.5 |
| 6355 | Close The Portals | 18 | completed | 597.0 | 1326.1 | 729.1 |
| 6388 | Blackheart Prisoners | 18 | completed | 1326.7 | 1646.6 | 319.8 |
| 6397 | Ritual Intervention | 18 | completed | 1647.2 | 1671.6 | 24.5 |
| 6571 | Scrap for Enhancements | 18 | completed | 1695.3 | 1721.2 | 26.0 |
| 6565 | Scrap for Damage Booster | 18 | completed | 1721.9 | 1722.4 | 0.6 |
| 6569 | Scrap for Heal Booster | 18 | completed | 1723.1 | 1723.7 | 0.6 |
| 6570 | Scrap for Defense Booster | 18 | completed | 1724.3 | 1724.9 | 0.6 |
| 5651 | Redsnout the Ravenous | 15 | completed | 1768.4 | 1813.2 | 44.9 |
| 5652 | Strangling Strangleweed | 15 | completed | 1816.4 | 1857.1 | 40.7 |
| 5880 | Resuming Production | 16 | completed | 1901.7 | 2047.0 | 145.3 |
| 5931 | Robo Recycling | 16 | completed | 2057.6 | 2608.1 | 550.6 |
| 3896 | Robo Resurrection | 16 | completed | 2608.9 | 2703.0 | 94.1 |
| 3904 | Hostile Geomorphs | 16 | accepted | 2703.7 |  |  |
| 3947 | Another Successful Procedure | 17 | completed | 3426.2 | 3445.7 | 19.6 |
| 7367 | Puddles of Trouble | 17 | completed | 3447.8 | 3448.3 | 0.6 |
| 6029 | Distress Call | 17 | completed | 3449.0 | 3481.7 | 32.7 |
| 5910 | Station A-22 Relief | 17 | completed | 3482.3 | 3500.0 | 17.7 |
| 5980 | Buzzbing Onslaught | 17 | completed | 3500.6 | 3521.7 | 21.1 |
| 5928 | Honeyhive Defenders | 17 | completed | 3524.0 | 3870.1 | 346.1 |
| 5973 | Top Tier Taste | 15 | completed | 3871.1 | 3993.7 | 122.6 |
| 6006 | Death to the Queen | 17 | completed | 4017.0 | 4163.1 | 146.1 |
| 5977 | Station B-34 Relief | 17 | completed | 4163.8 | 4184.8 | 21.0 |
| 6021 | Station B-34 SOS | 17 | completed | 4185.4 | 4186.0 | 0.6 |
| 5991 | Artillery for Breakfast | 17 | completed | 4201.4 | 4298.2 | 96.8 |
| 6032 | Order of Battle | 17 | completed | 4298.8 | 4498.2 | 199.4 |
| 6010 | Extreme Prejudice | 17 | completed | 4498.9 | 4590.4 | 91.6 |
| 6051 | Invasion Averted | 17 | completed | 4591.4 | 4592.6 | 1.2 |
| 7698 | Miner Yeti Report | 16 | completed | 4619.4 | 4675.6 | 56.1 |
| 5976 | A Dishonest Mistake | 16 | completed | 4697.4 | 4726.8 | 29.4 |
| 6011 | Pink Slips For Everyone | 16 | completed | 4727.4 | 4817.4 | 90.0 |
| 6012 | Freebot Negotiations | 16 | completed | 4818.1 | 4864.5 | 46.4 |
| 3905 | Getting Out the Code | 16 | completed | 4865.1 | 4964.3 | 99.2 |
| 6327 | Crystalline Immunity  | 19 | completed | 5013.5 | 5791.5 | 778.0 |
| 6330 | We'll Need Something Sticky... | 19 | completed | 5792.2 | 6991.8 | 1199.6 |
| 6329 | Terminite Termination | 19 | completed | 6992.4 | 7562.3 | 569.9 |
| 6331 | The Ground Beneath Your Feet | 19 | completed | 7563.1 | 7615.9 | 52.8 |
| 6614 | On To Glory! | 20 | completed | 7617.1 | 7649.1 | 32.1 |
| 6716 | Give me the SitRep | 20 | completed | 7649.8 | 7727.5 | 77.7 |
| 6726 | Osun Hurdles | 20 | completed | 7733.1 | 7814.3 | 81.2 |
| 6720 | Running Dry | 20 | completed | 7818.2 | 7905.3 | 87.1 |
| 6730 | Reply In Kind | 20 | completed | 7905.9 | 8294.4 | 388.5 |
| 6718 | Refit and Refuel | 20 | completed | 8302.5 | 8350.4 | 47.9 |
| 10127 | Expedition: Infestation | 20 | completed | 8359.0 | 8365.3 | 6.3 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 8366.7 | 8948.0 | 581.3 |
| 6820 | Leave No Trace | 21 | completed | 8972.3 | 9235.6 | 263.3 |
| 6736 | Break of Dawn | 21 | completed | 9255.3 | 9297.6 | 42.3 |
| 6738 | Osun Oversight | 21 | completed | 9317.3 | 9433.7 | 116.4 |
| 6749 | Overrun and Overgrown | 21 | completed | 9434.4 | 9965.8 | 531.4 |
| 6750 | Flip the Switch | 21 | completed | 9966.4 | 10166.4 | 200.0 |
| 6404 | Dust to Dust | 18 | completed | 10192.3 | 10447.7 | 255.3 |
| 6520 | Bought the Farm | 19 | completed | 10448.3 | 10466.4 | 18.1 |
| 6188 | Breaker of Bonds | 19 | completed | 10467.0 | 10648.6 | 181.6 |
| 6207 | Bingberry Bootlegging | 19 | completed | 10649.3 | 10976.8 | 327.5 |
| 6245 | Loading Zone: No Landing | 19 | completed | 10977.5 | 11074.3 | 96.8 |
| 6265 | Stomping Out the Embers | 19 | completed | 11102.5 | 11339.5 | 237.1 |
| 6544 | Contraband Cleanup | 19 | completed | 11340.2 | 12029.3 | 689.1 |
| 6295 | Fallow Fields | 19 | completed | 12029.9 | 12222.9 | 192.9 |
| 6315 | Put Him Down | 19 | completed | 12251.9 | 12332.3 | 80.5 |
| 6521 | A Digging Interest | 19 | completed | 12361.0 | 12381.7 | 20.7 |
| 6421 | Medical Defense | 19 | completed | 12382.4 | 12393.0 | 10.6 |
| 6439 | Disrupting Power | 19 | completed | 12393.7 | 12571.1 | 177.5 |
| 6427 | Priceless Cargo | 19 | achieved | 12571.8 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3904 Hostile Geomorphs | the objective didn't advance in three tries | kill [26189]; objective text: "Destroy $m(creature=26189)"; progress 5/10 after 3 attempts (0 s last) |  |
| spell_not_known | 1 | 6330  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 33294 (tracked 33294, base 19290): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |

## Counters

- action_set_in_combat: 2
- action_set_updates: 5
- activations: 201
- amps_taken: 16
- attackers_cleared: 143
- bags_equipped: 0
- bags_full: 18
- cast_refused_0x11: 1
- cast_refused_0x35: 813
- cast_refused_0xB6: 431
- cast_refused_0xD: 147
- cast_refused_0xF: 3
- casts: 6649
- client_packets_received: 442825
- combat_log_entries: 42450
- creatures_avoided: 7
- csi_answered: 43
- deaths: 28
- equipped_upgrades: 11
- fight_notes: 34
- fight_seconds: 4509
- fight_secs_died: 290
- fight_secs_killed: 3199
- fight_secs_timeout: 1020
- fights_died: 17
- fights_killed: 269
- fights_timeout: 17
- fights_unfinished: 34
- gm_commands: 12
- group_quests_skipped: 12
- holocrypt_wakes: 18
- items_discarded: 74
- items_sold: 101
- junk_deleted: 71
- kills: 269
- loot_granted: 600
- loot_offered: 610
- metres_straight: 46369.862058395294
- metres_walked: 46179.249360627626
- objective_attempts: 133
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 4
- quest_abilities_granted: 7
- quest_abilities_removed: 6
- quest_ability_casts: 13
- quests_completed: 66
- repair_not_reached: 1
- repairs: 6
- retreats: 5
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 2, 'MoveCheck': 1, 'Terrain': 1, 'ZoneChange': 13, 'untagged': 1}
- side_content_checks: 0
- side_content_foreign_world: 0
- spell_cast_notes: 6
- spells_started: 44124
- taxi_flights: 2
- taxi_gate_other_world: 2
- taxi_no_margin: 5
- taxi_no_no_node_near_target: 102
- taxi_no_no_unlocked_nodes: 3
- taxi_no_no_vendor_in_reach: 158
- taxi_notes: 80
- taxi_s: 547
- teleports: 10
- time_combat_s: 4677
- time_dialog_s: 43
- time_housekeeping_s: 36
- time_loot_s: 229
- time_overhead_s: 197
- time_pump_s: 12451
- time_recover_s: 1482
- time_stuck_s: 73
- time_travel_s: 5403
- time_using_s: 629
- travel_calls: 272
- turn_in_room_made: 0
- units_credited: 202
- units_missed: 1
- vacuums: 269
- xp_gm: 99820
- xp_kill: 124867
- xp_kill_events: 298
- xp_other: 1308
- xp_quest: 115875
- xp_rest_bonus: 0
- zone_changes: 151
