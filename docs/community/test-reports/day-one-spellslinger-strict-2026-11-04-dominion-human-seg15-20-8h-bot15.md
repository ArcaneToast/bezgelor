# Day one: spellslinger (Dominion), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7e041ebf` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 20104.8 s (budget 28800 s) |
| Quests | 63 completed of 67 attempted |
| Deaths | 67 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.4 |
| 16 | 4295.5 |
| 17 | 8293.0 |
| 18 | 11817.1 |
| 19 | 16004.4 |
| 20 | 20104.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6313 | Citizens Under Siege | 18 | completed | 15.9 | 45.1 | 29.2 |
| 6324 | Defenses Offline | 18 | completed | 45.8 | 101.3 | 55.5 |
| 6403 | Blackheart Slayer | 18 | completed | 102.0 | 596.0 | 493.9 |
| 6332 | Disable the Detonators | 18 | completed | 610.3 | 777.6 | 167.3 |
| 6440 | Dominion Reserves | 18 | completed | 778.8 | 868.8 | 90.0 |
| 6346 | Detonator Duplicates | 18 | completed | 869.4 | 953.3 | 83.9 |
| 6355 | Close The Portals | 18 | accepted | 953.9 |  |  |
| 6571 | Scrap for Enhancements | 18 | completed | 2613.1 | 3002.1 | 389.0 |
| 6565 | Scrap for Damage Booster | 18 | completed | 3004.1 | 3004.7 | 0.6 |
| 6569 | Scrap for Heal Booster | 18 | completed | 3005.3 | 3005.9 | 0.6 |
| 6570 | Scrap for Defense Booster | 18 | completed | 3006.5 | 3007.1 | 0.6 |
| 5651 | Redsnout the Ravenous | 15 | completed | 3050.7 | 3281.0 | 230.4 |
| 5652 | Strangling Strangleweed | 15 | completed | 3284.2 | 3324.8 | 40.7 |
| 5880 | Resuming Production | 16 | achieved | 3369.5 |  |  |
| 3947 | Another Successful Procedure | 17 | completed | 3709.8 | 3728.9 | 19.2 |
| 7367 | Puddles of Trouble | 17 | completed | 3731.1 | 3731.6 | 0.6 |
| 6029 | Distress Call | 17 | completed | 3732.3 | 3764.9 | 32.7 |
| 5910 | Station A-22 Relief | 17 | completed | 3765.5 | 3783.3 | 17.7 |
| 5980 | Buzzbing Onslaught | 17 | completed | 3783.9 | 3805.0 | 21.1 |
| 5928 | Honeyhive Defenders | 17 | completed | 3807.3 | 4213.0 | 405.8 |
| 6006 | Death to the Queen | 17 | completed | 4218.2 | 4294.5 | 76.3 |
| 5977 | Station B-34 Relief | 17 | completed | 4296.3 | 4317.3 | 21.0 |
| 6021 | Station B-34 SOS | 17 | completed | 4317.9 | 4318.5 | 0.6 |
| 5991 | Artillery for Breakfast | 17 | completed | 4334.0 | 4403.6 | 69.6 |
| 6032 | Order of Battle | 17 | completed | 4404.2 | 4689.0 | 284.8 |
| 6010 | Extreme Prejudice | 17 | completed | 4689.7 | 4857.6 | 167.9 |
| 6051 | Invasion Averted | 17 | completed | 4858.4 | 4859.6 | 1.2 |
| 5931 | Robo Recycling | 16 | completed | 4877.7 | 5827.1 | 949.4 |
| 3896 | Robo Resurrection | 16 | completed | 5871.6 | 5904.7 | 33.1 |
| 3904 | Hostile Geomorphs | 16 | accepted | 5924.3 |  |  |
| 7698 | Miner Yeti Report | 16 | completed | 6688.2 | 6799.4 | 111.2 |
| 5976 | A Dishonest Mistake | 16 | completed | 6821.2 | 6850.7 | 29.5 |
| 6011 | Pink Slips For Everyone | 16 | completed | 6851.3 | 6941.3 | 90.0 |
| 6012 | Freebot Negotiations | 16 | completed | 6941.9 | 6988.4 | 46.5 |
| 3905 | Getting Out the Code | 16 | completed | 6989.1 | 7055.1 | 66.0 |
| 6327 | Crystalline Immunity  | 19 | completed | 7123.9 | 8511.4 | 1387.4 |
| 6330 | We'll Need Something Sticky... | 19 | completed | 8512.0 | 10114.6 | 1602.6 |
| 6329 | Terminite Termination | 19 | completed | 10115.2 | 11020.6 | 905.4 |
| 6331 | The Ground Beneath Your Feet | 19 | completed | 11040.5 | 11093.3 | 52.8 |
| 6614 | On To Glory! | 20 | completed | 11094.1 | 11126.1 | 32.1 |
| 6716 | Give me the SitRep | 20 | completed | 11126.8 | 11204.5 | 77.7 |
| 6726 | Osun Hurdles | 20 | completed | 11210.1 | 11307.6 | 97.5 |
| 6720 | Running Dry | 20 | completed | 11311.6 | 11399.5 | 88.0 |
| 6730 | Reply In Kind | 20 | completed | 11400.1 | 12010.1 | 610.0 |
| 6718 | Refit and Refuel | 20 | completed | 12018.2 | 12066.1 | 47.9 |
| 10127 | Expedition: Infestation | 20 | completed | 12074.7 | 12081.1 | 6.4 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 12082.6 | 12664.0 | 581.5 |
| 6820 | Leave No Trace | 21 | completed | 12665.4 | 13361.5 | 696.1 |
| 6736 | Break of Dawn | 21 | completed | 13362.1 | 13385.5 | 23.4 |
| 6738 | Osun Oversight | 21 | completed | 13386.1 | 13502.5 | 116.3 |
| 6749 | Overrun and Overgrown | 21 | completed | 13503.1 | 14306.6 | 803.5 |
| 6750 | Flip the Switch | 21 | completed | 14326.4 | 14788.9 | 462.5 |
| 6404 | Dust to Dust | 18 | completed | 14795.8 | 15260.2 | 464.3 |
| 6198 | A Farmer's Secret... | 19 | completed | 15276.4 | 15425.8 | 149.4 |
| 6188 | Breaker of Bonds | 19 | completed | 15429.3 | 16113.6 | 684.3 |
| 6207 | Bingberry Bootlegging | 19 | completed | 16114.7 | 16611.9 | 497.2 |
| 6245 | Loading Zone: No Landing | 19 | completed | 16612.5 | 16792.7 | 180.1 |
| 6265 | Stomping Out the Embers | 19 | completed | 16821.0 | 17300.5 | 479.5 |
| 6544 | Contraband Cleanup | 19 | completed | 17301.1 | 17816.0 | 514.8 |
| 6295 | Fallow Fields | 19 | completed | 17835.6 | 18220.6 | 384.9 |
| 6315 | Put Him Down | 19 | completed | 18249.0 | 18392.0 | 143.1 |
| 6521 | A Digging Interest | 19 | completed | 18420.7 | 18441.3 | 20.6 |
| 6421 | Medical Defense | 19 | completed | 18442.0 | 18452.6 | 10.6 |
| 6439 | Disrupting Power | 19 | completed | 18453.3 | 18689.8 | 236.5 |
| 6427 | Priceless Cargo | 19 | completed | 18709.5 | 18902.6 | 193.2 |
| 6540 | Abandoned Tech | 19 | completed | 18930.3 | 19011.8 | 81.5 |
| 6442 | More Scrap for the Pile | 19 | accepted | 19012.5 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6355 Close The Portals | the objective didn't advance in three tries | kill [29540, 27465, 37630, 37627]; objective text: "Kill $m(creature=27465) and $m(creature=29540)"; progress 5/12 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 5880 Resuming Production | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3904 Hostile Geomorphs | the objective didn't advance in three tries | kill [26189]; objective text: "Destroy $m(creature=26189)"; progress 0/10 after 3 attempts (0 s last) |  |
| spell_not_known | 1 | 6330  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 33294 (tracked 33294, base 19290): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 2
- action_set_updates: 5
- activations: 219
- amps_taken: 16
- attackers_cleared: 137
- bags_equipped: 0
- bags_full: 29
- cast_refused_0x11: 1
- cast_refused_0xA7: 2
- cast_refused_0xD: 1
- cast_refused_0xF: 256
- casts: 7173
- client_packets_received: 562666
- combat_log_entries: 54903
- creatures_avoided: 20
- csi_answered: 43
- deaths: 67
- equipped_upgrades: 14
- fight_notes: 40
- fight_seconds: 8763
- fight_secs_died: 899
- fight_secs_killed: 5584
- fight_secs_timeout: 2280
- fights_died: 49
- fights_killed: 240
- fights_timeout: 38
- fights_unfinished: 87
- gm_commands: 12
- group_quests_skipped: 12
- heals_cast: 488
- holocrypt_wakes: 46
- items_discarded: 107
- items_sold: 96
- junk_deleted: 95
- kills: 240
- loot_granted: 540
- loot_offered: 555
- metres_straight: 58755.95215626804
- metres_walked: 58289.46033108448
- objective_attempts: 171
- path_missions_completed: 0
- path_missions_offered: 0
- path_missions_stuck: 0
- path_missions_tried: 0
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 10
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 13
- quests_completed: 63
- repair_not_reached: 3
- repairs: 9
- repairs_refused: 11
- rest_heals: 69
- retreats: 9
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 3, 'Challenge': 5, 'MoveCheck': 7, 'Repair': 11, 'Terrain': 1, 'ZoneChange': 14, 'untagged': 1}
- side_content_checks: 0
- side_content_foreign_world: 0
- spell_cast_notes: 6
- spells_started: 56846
- taxi_flights: 2
- taxi_gate_other_world: 2
- taxi_no_margin: 5
- taxi_no_no_node_near_target: 131
- taxi_no_no_unlocked_nodes: 3
- taxi_no_no_vendor_in_reach: 212
- taxi_notes: 80
- taxi_s: 547
- teleports: 11
- time_combat_s: 8958
- time_dialog_s: 57
- time_housekeeping_s: 49
- time_loot_s: 221
- time_overhead_s: 322
- time_pump_s: 19710
- time_recover_s: 3058
- time_stuck_s: 1618
- time_travel_s: 6714
- time_using_s: 725
- travel_calls: 355
- turn_in_room_made: 0
- units_credited: 207
- units_missed: 1
- vacuums: 253
- xp_gm: 99820
- xp_kill: 130037
- xp_kill_events: 279
- xp_other: 1308
- xp_quest: 110640
- xp_rest_bonus: 0
- zone_changes: 233
