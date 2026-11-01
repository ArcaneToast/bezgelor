# Day one: warrior (Dominion), strict mode, 2026-11-01

A headless client created a new character through the real protocol and played it from its starting zone towards level 20: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `022d92f2` |
| Race | human |
| Start | veteran |
| Segment | levels 15 to 20: A segment of a lane: the character was created at level 15 by a test command and placed at the start point, and was levelled to level 20. The levels before it were not played in this run. |
| Result | reached_target, level 20 of 20 |
| Runtime | 14015.9 s (budget 14400 s) |
| Quests | 74 completed of 76 attempted |
| Deaths | 13 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_PARALLEL=1 DAY_ONE_LANES='exile/warrior/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/spellslinger/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/esper/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/medic/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/stalker/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|exile/engineer/human/strict/15-20/51:5494.074,-1009.593,-2632.906:15|dominion/warrior/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/spellslinger/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/esper/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/medic/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/stalker/human/strict/15-20/22:-2180.897,-904.715,-805.933:15|dominion/engineer/human/strict/15-20/22:-2180.897,-904.715,-805.933:15' DAY_ONE_MODES=strict DAY_ONE_STAGGER=20 DAY_ONE_START=veteran DAY_ONE_TARGET_LEVEL=20 DAY_ONE_TIME_BUDGET=14400 DAY_ONE_GEAR=levelling LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 31.3 |
| 16 | 2907.6 |
| 17 | 5073.2 |
| 18 | 7994.9 |
| 19 | 11051.0 |
| 20 | 14015.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6313 | Citizens Under Siege | 18 | completed | 66.1 | 284.8 | 218.7 |
| 6324 | Defenses Offline | 18 | completed | 286.4 | 392.9 | 106.6 |
| 6403 | Blackheart Slayer | 18 | completed | 393.5 | 628.7 | 235.1 |
| 6332 | Disable the Detonators | 18 | completed | 644.6 | 778.6 | 134.0 |
| 6440 | Dominion Reserves | 18 | accepted | 799.5 |  |  |
| 6571 | Scrap for Enhancements | 18 | completed | 868.8 | 909.3 | 40.5 |
| 6565 | Scrap for Damage Booster | 18 | completed | 910.1 | 910.7 | 0.6 |
| 6569 | Scrap for Heal Booster | 18 | completed | 911.5 | 912.2 | 0.7 |
| 6570 | Scrap for Defense Booster | 18 | completed | 912.9 | 913.8 | 0.9 |
| 5651 | Redsnout the Ravenous | 15 | completed | 958.0 | 1014.3 | 56.4 |
| 5652 | Strangling Strangleweed | 15 | completed | 1017.9 | 1061.9 | 44.1 |
| 5880 | Resuming Production | 16 | completed | 1108.3 | 1377.3 | 269.0 |
| 5931 | Robo Recycling | 16 | completed | 1387.9 | 2211.9 | 824.0 |
| 3896 | Robo Resurrection | 16 | completed | 2231.9 | 2297.6 | 65.7 |
| 3904 | Hostile Geomorphs | 16 | completed | 2298.4 | 2767.2 | 468.7 |
| 5843 | Positive Probability | 16 | completed | 2767.9 | 2894.1 | 126.2 |
| 3970 | Freebots Don't Work For Free | 16 | completed | 2908.9 | 2970.9 | 62.0 |
| 6011 | Pink Slips For Everyone | 16 | completed | 2972.1 | 3064.3 | 92.2 |
| 6012 | Freebot Negotiations | 16 | completed | 3065.1 | 3112.2 | 47.2 |
| 3905 | Getting Out the Code | 16 | completed | 3113.0 | 3471.6 | 358.6 |
| 3947 | Another Successful Procedure | 17 | completed | 3536.2 | 3565.8 | 29.5 |
| 3900 | Honey Troubles | 17 | completed | 3568.4 | 3571.6 | 3.2 |
| 6029 | Distress Call | 17 | completed | 3572.6 | 3605.9 | 33.3 |
| 5910 | Station A-22 Relief | 17 | completed | 3606.6 | 3625.1 | 18.5 |
| 5980 | Buzzbing Onslaught | 17 | completed | 3625.9 | 3647.4 | 21.5 |
| 5928 | Honeyhive Defenders | 17 | completed | 3649.8 | 4017.3 | 367.4 |
| 5973 | Top Tier Taste | 15 | completed | 4018.4 | 4144.4 | 126.0 |
| 6006 | Death to the Queen | 17 | completed | 4168.2 | 4264.1 | 95.9 |
| 5977 | Station B-34 Relief | 17 | completed | 4265.1 | 4286.4 | 21.3 |
| 6021 | Station B-34 SOS | 17 | completed | 4287.1 | 4287.9 | 0.7 |
| 5991 | Artillery for Breakfast | 17 | completed | 4304.0 | 4401.4 | 97.4 |
| 6032 | Order of Battle | 17 | completed | 4403.0 | 4598.8 | 195.8 |
| 6010 | Extreme Prejudice | 17 | completed | 4599.5 | 4690.1 | 90.7 |
| 6051 | Invasion Averted | 17 | completed | 4691.0 | 4692.3 | 1.3 |
| 7698 | Miner Yeti Report | 16 | completed | 4719.2 | 4801.1 | 81.9 |
| 5976 | A Dishonest Mistake | 16 | completed | 4823.1 | 4852.5 | 29.4 |
| 5955 | The Red Tape of Courage | 16 | completed | 4853.2 | 4883.1 | 30.0 |
| 3890 | Security Upgrades | 16 | completed | 4897.0 | 4962.6 | 65.7 |
| 3891 | The Great Cubig Heist | 16 | completed | 4963.3 | 5034.6 | 71.3 |
| 3901 | Not Fit For Consumption | 16 | completed | 5042.9 | 5077.9 | 35.1 |
| 5944 | Here a Minute Ago | 16 | completed | 5078.7 | 5108.0 | 29.3 |
| 3902 | The Prime Cubig | 16 | completed | 5108.7 | 5405.3 | 296.6 |
| 3932 | Cuboar Whitewash | 16 | completed | 5410.2 | 5777.0 | 366.8 |
| 6008 | Unscheduled Maintenance | 16 | completed | 5794.6 | 6312.9 | 518.3 |
| 5970 | Survey Says | 17 | completed | 6348.0 | 6415.4 | 67.4 |
| 5969 | Marked Territory | 17 | completed | 6416.1 | 6670.8 | 254.7 |
| 5971 | Leader of the Pack | 17 | completed | 6671.5 | 6916.9 | 245.4 |
| 6046 | Life Found a Way | 16 | completed | 6937.9 | 6992.9 | 55.0 |
| 5613 | Radio Silence | 15 | completed | 7040.3 | 7096.7 | 56.4 |
| 5614 | Self-Reliance | 15 | completed | 7101.1 | 7308.8 | 207.7 |
| 5615 | Search Party | 15 | completed | 7312.8 | 7425.7 | 112.9 |
| 6442 | More Scrap for the Pile | 19 | completed | 7469.8 | 7994.9 | 525.0 |
| 6421 | Medical Defense | 19 | completed | 7997.5 | 8007.8 | 10.2 |
| 6439 | Disrupting Power | 19 | completed | 8008.6 | 8167.6 | 159.0 |
| 6427 | Priceless Cargo | 19 | completed | 8168.4 | 8310.9 | 142.5 |
| 6540 | Abandoned Tech | 19 | completed | 8319.7 | 8411.1 | 91.4 |
| 6466 | Administrative Error | 19 | completed | 8413.5 | 8533.0 | 119.5 |
| 6522 | Clouds on the Horizon | 19 | completed | 8533.7 | 8557.8 | 24.1 |
| 6327 | Crystalline Immunity  | 19 | completed | 8558.5 | 9505.0 | 946.5 |
| 6330 | We'll Need Something Sticky... | 19 | completed | 9505.7 | 10720.6 | 1214.9 |
| 6329 | Terminite Termination | 19 | completed | 10721.4 | 11050.9 | 329.4 |
| 6331 | The Ground Beneath Your Feet | 19 | completed | 11051.9 | 11104.8 | 52.9 |
| 6614 | On To Glory! | 20 | completed | 11105.8 | 11138.0 | 32.2 |
| 6716 | Give me the SitRep | 20 | completed | 11138.7 | 11216.7 | 78.0 |
| 6726 | Osun Hurdles | 20 | completed | 11222.3 | 11319.0 | 96.7 |
| 6720 | Running Dry | 20 | completed | 11323.0 | 11414.4 | 91.4 |
| 6730 | Reply In Kind | 20 | completed | 11415.0 | 11762.9 | 347.8 |
| 6718 | Refit and Refuel | 20 | completed | 11771.0 | 11819.1 | 48.0 |
| 10127 | Expedition: Infestation | 20 | completed | 11827.7 | 11834.4 | 6.7 |
| 9139 | Megadroid Positronic Chip | 22 | accepted | 11836.1 |  |  |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 11837.7 | 12419.2 | 581.5 |
| 6820 | Leave No Trace | 21 | completed | 12443.5 | 12886.6 | 443.1 |
| 6736 | Break of Dawn | 21 | completed | 12887.3 | 12910.6 | 23.3 |
| 6738 | Osun Oversight | 21 | completed | 12911.3 | 13027.8 | 116.5 |
| 6749 | Overrun and Overgrown | 21 | completed | 13028.5 | 13663.8 | 635.3 |
| 6750 | Flip the Switch | 21 | completed | 13664.5 | 13997.3 | 332.8 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6440 Dominion Reserves | the objective didn't advance in three tries | {:spell, 33665, [29056]}; objective text: "Create a projection of the $(creature=29056)"; progress 0/1 after 3 attempts (0 s last) |  |
| no_spawn | 3 | 9139  | a creature the quest needs has no spawn in the world data | no spawn of [53813] ("Megadroid Positronic Chip Display") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 9139 Megadroid Positronic Chip | the objective didn't advance in three tries | activate [53813]; objective text: "Take the Megadroid Positronic Chip to the New Imperial Museum of Illium"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |

## Counters

- action_set_dead_retry: 1
- action_set_updates: 5
- activations: 167
- amps_taken: 16
- attackers_cleared: 107
- bags_equipped: 0
- bags_full: 27
- cast_refused_0x11: 1
- cast_refused_0x33: 93
- cast_refused_0xD: 100
- cast_refused_0xF: 227
- casts: 8531
- client_packets_received: 1092392
- combat_log_entries: 103490
- creatures_avoided: 2
- csi_answered: 44
- deaths: 13
- equipped_upgrades: 16
- fight_notes: 40
- fight_seconds: 5815
- fight_secs_died: 31
- fight_secs_futile: 814
- fight_secs_goal: 0
- fight_secs_killed: 3830
- fight_secs_timeout: 1140
- fights_died: 7
- fights_futile: 35
- fights_goal: 1
- fights_killed: 234
- fights_timeout: 19
- fights_unfinished: 62
- gm_commands: 12
- group_quests_skipped: 12
- holocrypt_wakes: 8
- items_discarded: 88
- items_sold: 101
- junk_deleted: 83
- kills: 234
- loot_granted: 596
- loot_offered: 618
- metres_straight: 49183.0254916685
- metres_walked: 49183.0254916737
- objective_attempts: 146
- position_resyncs: 354
- quest_abilities_granted: 13
- quest_abilities_removed: 2
- quest_ability_casts: 3
- quests_completed: 74
- repairs: 2
- retreats: 2
- scenario_kit_equipped: 11
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 8, 'MoveCheck': 2, 'Terrain': 1, 'ZoneChange': 10, 'untagged': 6}
- spell_cast_notes: 1
- spells_started: 123323
- taxi_flights: 2
- taxi_gate_other_world: 2
- taxi_no_margin: 17
- taxi_no_no_node_near_target: 99
- taxi_no_no_unlocked_nodes: 4
- taxi_no_no_vendor_in_reach: 167
- taxi_notes: 80
- taxi_s: 547
- teleports: 9
- time_combat_s: 5990
- time_dialog_s: 57
- time_housekeeping_s: 50
- time_loot_s: 230
- time_overhead_s: 347
- time_pump_s: 12826
- time_recover_s: 785
- time_stuck_s: 62
- time_travel_s: 6041
- time_using_s: 516
- travel_calls: 291
- turn_in_room_made: 0
- units_credited: 173
- units_missed: 2
- vacuums: 236
- xp_gm: 99820
- xp_kill: 122680
- xp_kill_events: 298
- xp_other: 2755
- xp_quest: 114595
- xp_rest_bonus: 0
- zone_changes: 142
