# Day one: spellslinger (Exile), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `7d4bfe74` |
| Race | human |
| Start | veteran |
| Segment | levels 12 to 15: A segment of a lane: the character was created at level 12 by a test command and placed at the start point, and was levelled to level 15. The levels before it were not played in this run. |
| Result | reached_target, level 15 of 15 |
| Runtime | 8510.4 s (budget 10800 s) |
| Quests | 56 completed of 58 attempted |
| Deaths | 3 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/spellslinger/human/strict/3-6/51:3831.782,-1018.094,-4640.777:3|exile/spellslinger/human/strict/6-9/51:4107.234,-1057.083,-4062.268:6|exile/spellslinger/human/strict/9-12/51:4587.529,-1109.604,-4053.051:9|exile/spellslinger/human/strict/12-15/51:5211.1,-884.204,-2338.369:12' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=15 DAY_ONE_TIME_BUDGET=10800 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.8 |
| 13 | 1907.3 |
| 14 | 4205.9 |
| 15 | 8510.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 4756 | Sabotage | 15 | completed | 29.7 | 396.9 | 367.2 |
| 4961 | Double Trouble | 15 | completed | 397.5 | 523.3 | 125.8 |
| 5259 | Onward! | 15 | completed | 546.5 | 609.5 | 63.0 |
| 5205 | Secret Plans: Project Groundswell | 15 | completed | 642.4 | 643.0 | 0.6 |
| 5207 | Evacuate Tempest Refuge | 15 | completed | 654.8 | 709.4 | 54.6 |
| 5124 | Beyond the Barricades | 15 | completed | 710.0 | 798.3 | 88.3 |
| 4753 | Defense Breach | 15 | completed | 799.0 | 1040.7 | 241.7 |
| 5136 | Check on Windward Notch | 15 | completed | 1041.3 | 1159.3 | 118.0 |
| 4926 | Calling the Arkship | 15 | completed | 1159.9 | 1220.6 | 60.6 |
| 4744 | Trouble at Nibben's Ranch | 15 | completed | 1221.6 | 1255.5 | 33.9 |
| 4745 | Chemical Warfare | 15 | completed | 1256.2 | 1310.6 | 54.4 |
| 5159 | Ravenous Ravenok | 15 | completed | 1314.5 | 1718.3 | 403.8 |
| 4748 | Roan, Roan on the Range | 15 | completed | 1719.0 | 1919.2 | 200.2 |
| 4747 | Honey Haulin' | 15 | completed | 1925.9 | 2089.7 | 163.8 |
| 4749 | Deliver the Supplies | 15 | completed | 2096.7 | 2166.5 | 69.8 |
| 4755 | Aggressive Reconnaissance | 15 | completed | 2193.7 | 2351.1 | 157.5 |
| 4757 | Fire Brigade | 15 | completed | 2356.1 | 2395.5 | 39.3 |
| 4758 | Target This | 15 | completed | 2409.0 | 2470.8 | 61.7 |
| 4980 | In Memoriam | 15 | completed | 2502.9 | 2619.2 | 116.3 |
| 4746 | Buzzbing Beatdown | 15 | completed | 2663.7 | 3056.8 | 393.2 |
| 4816 | Last Moments | 15 | completed | 3095.8 | 3151.8 | 56.0 |
| 5204 | Secret Plans: Taking Command | 14 | completed | 3209.9 | 3210.4 | 0.6 |
| 4814 | Keeping the Lights On | 14 | completed | 3230.0 | 3433.0 | 203.0 |
| 4876 | Migrant Mootation | 14 | completed | 3433.8 | 3684.5 | 250.7 |
| 4760 | The Medical Station | 14 | completed | 3695.4 | 3710.2 | 14.7 |
| 5182 | Dominion Crash Data | 14 | completed | 3732.2 | 4034.8 | 302.6 |
| 5101 | A Sticky Situation | 14 | completed | 4054.1 | 4205.9 | 151.8 |
| 5187 | Ammunition Reloaded! | 14 | completed | 4209.8 | 4764.5 | 554.7 |
| 5206 | Secret Plans: Potent Pesticide | 15 | completed | 4773.9 | 4774.4 | 0.6 |
| 5014 | The Focus of Air | 14 | completed | 4775.6 | 4799.6 | 24.0 |
| 5183 | Out on a Whim | 14 | completed | 4800.2 | 5189.7 | 389.5 |
| 4944 | Unlikely Heroes | 14 | completed | 5205.6 | 5318.8 | 113.2 |
| 4947 | Crash Site Chaos | 14 | completed | 5329.1 | 5562.0 | 232.9 |
| 4967 | Battlefield Promotion | 14 | completed | 5562.6 | 5607.7 | 45.1 |
| 4759 | Last-Second Support | 14 | accepted | 5630.5 |  |  |
| 4954 | Defend the Gate | 14 | completed | 5787.9 | 5796.0 | 8.0 |
| 4955 | Power Restoration | 14 | completed | 5808.4 | 5846.5 | 38.0 |
| 9083 | Chromatic Magnificence | 14 | completed | 5895.3 | 5937.0 | 41.7 |
| 5181 | Exile Express | 14 | completed | 5969.4 | 6073.9 | 104.5 |
| 9898 | Thayd Tour: Spaceships and Science | 14 | completed | 6078.8 | 6306.4 | 227.6 |
| 9899 | Thayd Tour: Justice and Jungles | 14 | completed | 6307.0 | 6495.3 | 188.4 |
| 9900 | Thayd Tour: Gate to Galeras | 14 | completed | 6496.0 | 6691.9 | 195.9 |
| 9137 | Eldan Prismatic Lens | 13 | completed | 6741.7 | 6752.7 | 11.0 |
| 9160 | Housing of the Future | 14 | completed | 6782.4 | 6814.1 | 31.7 |
| 7118 | Helping Hamhorn | 13 | completed | 6844.4 | 6880.2 | 35.8 |
| 7064 | Desperate Times | 13 | completed | 6913.6 | 6965.3 | 51.7 |
| 6897 | Decontamination | 13 | completed | 6965.9 | 7006.4 | 40.5 |
| 6898 | On Chernobog's Trail | 13 | completed | 7028.3 | 7123.7 | 95.3 |
| 6899 | Ring of Fire | 13 | completed | 7124.3 | 7279.0 | 154.8 |
| 6900 | Ravenous Dusk | 13 | completed | 7279.7 | 7284.3 | 4.6 |
| 6901 | The Reaper's Harvest | 13 | completed | 7284.9 | 7306.2 | 21.2 |
| 8750 | To the City of Thayd | 13 | completed | 7327.8 | 7462.7 | 134.9 |
| 6903 | Sparks | 13 | completed | 7536.4 | 7643.2 | 106.8 |
| 6904 | Tinder | 13 | completed | 7643.8 | 7784.6 | 140.8 |
| 6905 | Vital Recovery | 13 | completed | 7798.1 | 8027.0 | 228.9 |
| 6902 | Ravenous Reaping | 13 | completed | 8034.1 | 8429.0 | 394.8 |
| 8991 | Expedition: The Steady Traveler | 13 | accepted | 8461.1 |  |  |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 8481.3 | 8487.2 | 5.9 |
| 4762 | This Little Land of Mines | 14 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 4762 This Little Land of Mines | a creature the quest needs has no spawn in the world data | quest giver 18936 (Crate of Antitank Mines{p:Crates of Antitank Mines}) not found live near {4810, -843, -2630} | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 4759 Last-Second Support | the objective didn't advance in three tries | talk [19654]; objective text: "Help $(creature=19654)"; progress 0/1 after 3 attempts (43 s last) |  |
| no_spawn | 4 | 8991  | a creature the quest needs has no spawn in the world data | no spawn of [36642, 51805] ("Transport to Steady Traveler", "Transport to Steady Traveler") in world 1319 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 8991 Expedition: The Steady Traveler | the objective didn't advance in three tries | activate [36642, 51805]; objective text: "Use the Transport Ship"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_in_combat: 1
- action_set_updates: 3
- activations: 206
- amps_taken: 11
- attackers_cleared: 40
- bags_equipped: 0
- bags_full: 13
- cast_refused_0xF: 42
- casts: 2104
- client_packets_received: 254761
- combat_log_entries: 19040
- creatures_avoided: 1
- csi_answered: 6
- deaths: 3
- equipped_upgrades: 9
- fight_notes: 10
- fight_seconds: 2666
- fight_secs_died: 3
- fight_secs_killed: 2183
- fight_secs_timeout: 480
- fights_died: 2
- fights_killed: 107
- fights_timeout: 8
- fights_unfinished: 10
- gm_commands: 12
- group_quests_skipped: 10
- heals_cast: 17
- holocrypt_wakes: 2
- item_uses: 9
- items_discarded: 48
- items_sold: 36
- junk_deleted: 43
- kills: 107
- loot_granted: 218
- loot_offered: 225
- metres_straight: 35642.43195788078
- metres_walked: 35642.43195788227
- objective_attempts: 102
- position_resyncs: 2
- quest_abilities_granted: 2
- quest_abilities_removed: 2
- quest_ability_casts: 18
- quests_completed: 56
- repairs: 1
- rest_heals: 8
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 12, 'Inventory': 1, 'ZoneChange': 4, 'ZoneMap': 1}
- spell_cast_notes: 12
- spells_started: 22478
- taxi_flights: 2
- taxi_gate_other_world: 1
- taxi_no_margin: 29
- taxi_no_no_node_near_target: 103
- taxi_no_no_unlocked_nodes: 5
- taxi_no_no_vendor_in_reach: 69
- taxi_notes: 80
- taxi_s: 109
- teleports: 10
- time_combat_s: 2724
- time_dialog_s: 37
- time_housekeeping_s: 21
- time_loot_s: 90
- time_overhead_s: 1077
- time_pump_s: 8340
- time_recover_s: 233
- time_stuck_s: 335
- time_travel_s: 3600
- time_using_s: 729
- travel_calls: 209
- turn_in_room_made: 0
- units_credited: 143
- units_missed: 2
- vacuums: 106
- xp_gm: 42120
- xp_kill: 22742
- xp_kill_events: 125
- xp_quest: 36575
- xp_rest_bonus: 0
- zone_changes: 117
