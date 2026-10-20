# Day one: warrior (Dominion), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `eb46f339` |
| Race | human |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 14461.2 s (budget 14400 s) |
| Quests | 120 completed of 123 attempted |
| Deaths | 29 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.4 |
| 4 | 226.0 |
| 5 | 1357.8 |
| 6 | 2121.9 |
| 7 | 2440.0 |
| 8 | 2872.2 |
| 9 | 3419.0 |
| 10 | 4621.6 |
| 11 | 8214.6 |
| 12 | 13652.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.0 | 82.7 | 74.7 |
| 5856 | Find Artemis Zin | 3 | completed | 83.3 | 184.4 | 101.1 |
| 5857 | Eldan Insecurity | 3 | completed | 185.1 | 197.5 | 12.4 |
| 5867 | Rerouting Power | 3 | completed | 198.0 | 202.4 | 4.4 |
| 5868 | Enter the Station | 3 | completed | 203.0 | 208.6 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 209.2 | 209.7 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 210.9 | 211.6 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 212.3 | 212.9 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 213.6 | 214.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 215.2 | 215.7 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 216.5 | 225.8 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 227.3 | 227.9 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 229.0 | 331.8 | 102.7 |
| 5860 | Automated Repairs | 4 | completed | 332.3 | 357.2 | 24.8 |
| 5959 | The Key to Power | 4 | completed | 357.7 | 588.9 | 231.1 |
| 5861 | Unlocking Knowledge | 4 | completed | 606.6 | 607.2 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 607.7 | 1009.7 | 402.0 |
| 8826 | The Elder Cube | 4 | completed | 1010.3 | 1011.7 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 1012.3 | 1027.2 | 14.9 |
| 5864 | Unwelcome Guests | 5 | completed | 1028.8 | 1357.8 | 329.0 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1377.6 | 1397.3 | 19.7 |
| 5866 | A Daring Escape | 5 | completed | 1418.3 | 1462.8 | 44.4 |
| 6602 | First Impressions | 6 | completed | 1463.3 | 1795.0 | 331.7 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1796.4 | 1807.5 | 11.1 |
| 6603 | Lightreach Mission | 6 | completed | 1808.1 | 2126.0 | 317.9 |
| 6607 | Heightened Security | 6 | completed | 1808.8 | 1908.9 | 100.1 |
| 6608 | Building Up the Mission | 6 | completed | 1909.7 | 2121.9 | 212.2 |
| 6609 | Mysteries from the Lake | 6 | completed | 2122.7 | 2125.4 | 2.7 |
| 6604 | Vigilance | 6 | completed | 2126.6 | 2133.7 | 7.1 |
| 6605 | Against All Odds | 6 | completed | 2134.3 | 2138.2 | 4.0 |
| 6606 | Recognition of Faith | 6 | completed | 2138.9 | 2142.1 | 3.2 |
| 6610 | Glitterfur Assistance | 6 | completed | 2143.1 | 2303.6 | 160.5 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2304.2 | 2312.2 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 2313.2 | 2315.7 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 2316.9 | 2318.3 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 2318.9 | 2416.9 | 98.0 |
| 3167 | Scent of Blood | 6 | completed | 2417.5 | 2440.0 | 22.4 |
| 3170 | Blood for Blood | 6 | completed | 2440.7 | 2446.3 | 5.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2446.9 | 2453.3 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 2453.9 | 2454.5 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2455.1 | 2456.9 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2457.5 | 2459.3 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2460.2 | 2462.3 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2462.9 | 2464.4 | 1.5 |
| 3295 | Survival of the Fittest | 6 | completed | 2465.3 | 2467.5 | 2.2 |
| 5420 | Fights of Passage | 6 | completed | 2468.2 | 2470.0 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2470.7 | 2698.9 | 228.2 |
| 3297 | Eaten! | 7 | completed | 2699.5 | 2702.3 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 2702.9 | 2703.9 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2704.5 | 2857.4 | 152.9 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2858.0 | 2872.2 | 14.2 |
| 5799 | The Staff and the Shaman | 7 | completed | 2872.8 | 2873.8 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2874.8 | 2885.5 | 10.7 |
| 3179 | Totem Raider | 7 | completed | 2886.3 | 2894.8 | 8.4 |
| 6334 | Surface-to-Air | 7 | completed | 2895.9 | 2899.6 | 3.7 |
| 6485 | Unstable Accelerite | 7 | completed | 2900.7 | 2906.2 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 2909.0 | 2915.8 | 6.8 |
| 6592 | Mouths To Feed  | 7 | completed | 2916.4 | 3035.1 | 118.7 |
| 6594 | Hearts To Grow | 7 | completed | 3035.8 | 3042.7 | 6.9 |
| 6779 | No Refunds | 7 | completed | 3043.8 | 3046.5 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 3047.1 | 3052.6 | 5.5 |
| 6807 | Before the Storm | 7 | completed | 3053.6 | 3054.3 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 3054.9 | 3061.3 | 6.4 |
| 6588 | Fair Trade | 7 | completed | 3061.9 | 3064.7 | 2.8 |
| 6589 | Treacherous Territory | 7 | completed | 3065.8 | 3067.3 | 1.5 |
| 6590 | The Cruel and the Credulous | 7 | completed | 3067.9 | 3075.4 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 3076.0 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 3090.0 | 3090.6 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 3091.2 | 3111.2 | 20.0 |
| 6582 | Dangerous Highlands | 8 | completed | 3111.8 | 3405.6 | 293.8 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 3406.3 | 3419.0 | 12.7 |
| 6581 | Better Than This | 8 | completed | 3419.7 | 3430.3 | 10.6 |
| 6599 | Shrine of the Masters | 8 | completed | 3431.3 | 3431.9 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 3433.1 | 3435.1 | 2.1 |
| 3369 | Clanlord Makaza | 8 | completed | 3435.8 | 3436.4 | 0.7 |
| 5943 | Scout Jagged Rock | 8 | completed | 3437.0 | 3438.1 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 3438.8 | 3606.1 | 167.4 |
| 5607 | Capture the Mercenary | 8 | completed | 3606.7 | 3611.1 | 4.3 |
| 5608 | What's Mine is Mine | 8 | completed | 3611.7 | 3702.5 | 90.8 |
| 3163 | A Captive Audience | 8 | completed | 3703.2 | 3705.8 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3706.5 | 3707.3 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3708.1 | 3711.6 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 3712.2 | 3724.3 | 12.2 |
| 3507 | Chua Troubles | 9 | completed | 3725.0 | 3726.2 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 3726.8 | 3727.7 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 3728.3 | 4038.1 | 309.8 |
| 5758 | Mitey Infestation | 9 | completed | 4038.8 | 4413.1 | 374.3 |
| 5752 | Breaking Eggs | 9 | completed | 4413.7 | 4421.7 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 4422.3 | 4696.7 | 274.4 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 4697.4 | 4714.2 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 4714.9 | 4718.2 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 4718.8 | 5103.3 | 384.5 |
| 5694 | Fragments of the Past | 9 | accepted | 5104.8 |  |  |
| 5625 | Small Modifications | 9 | completed | 5108.6 | 5367.3 | 258.6 |
| 5626 | The Carnivorizor | 9 | completed | 5367.9 | 5428.9 | 60.9 |
| 5627 | Rogue Razortails | 9 | completed | 5429.5 | 5433.8 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 5434.4 | 5566.1 | 131.7 |
| 7016 |  | 9 | completed | 5586.4 | 5637.1 | 50.7 |
| 6890 | Lost In The Woods | 9 | completed | 5638.3 | 5643.2 | 4.9 |
| 6887 | Out For Lunch | 9 | completed | 5643.8 | 5652.6 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 5653.2 | 8214.6 | 2561.4 |
| 6891 | Bug Zapper | 9 | completed | 8234.4 | 8295.0 | 60.6 |
| 6892 | Pincer Business | 9 | completed | 8314.7 | 8355.6 | 40.9 |
| 6889 | Better, Faster, Stronger | 9 | completed | 8375.4 | 8437.3 | 61.9 |
| 6597 | Raving Ravenok | 9 | completed | 8457.3 | 8525.8 | 68.5 |
| 6598 | A Bad Snog | 9 | completed | 8545.8 | 9829.2 | 1283.4 |
| 6893 | Egg-Septional Coordination | 9 | completed | 9849.4 | 9897.8 | 48.5 |
| 6908 | Exciting Discoveries | 10 | completed | 9918.0 | 9938.1 | 20.2 |
| 6910 | The Datacube Tells All | 10 | completed | 9957.9 | 10969.1 | 1011.2 |
| 6911 | Creepy Origins | 10 | completed | 10989.0 | 11054.2 | 65.2 |
| 6912 | Lost in Translation | 10 | completed | 11073.9 | 11191.3 | 117.4 |
| 6913 | Seeing is Believing | 10 | completed | 11192.1 | 11354.6 | 162.6 |
| 6916 | Ultrasonic Barriers | 10 | completed | 11374.5 | 11425.5 | 51.1 |
| 6914 | Security Protocol | 10 | completed | 11426.4 | 11965.1 | 538.8 |
| 6915 | Antiquities Below the Soil | 10 | completed | 11985.1 | 12035.8 | 50.7 |
| 6917 | Power It Up | 10 | completed | 12055.5 | 12103.6 | 48.0 |
| 6918 | Unnatural Selection | 10 | completed | 12124.5 | 12863.3 | 738.8 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 12883.7 | 12903.5 | 19.7 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 12923.8 | 12963.5 | 39.6 |
| 5510 | Diplomatic Preparations | 10 | completed | 12983.3 | 13571.3 | 588.0 |
| 5511 | Hostile Negotiations | 10 | completed | 13591.1 | 13652.3 | 61.3 |
| 5512 | Rescue the Emissaries | 10 | completed | 13672.1 | 13692.1 | 20.0 |
| 5517 | Autarka's Response | 10 | accepted | 13712.0 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 3
- action_set_in_combat: 96
- action_set_updates: 5
- activations: 239
- amps_taken: 7
- bags_full: 246
- cast_refused_0x33: 133
- cast_refused_0xD: 25
- cast_refused_0xF: 183
- casts: 6837
- client_packets_received: 212629
- combat_log_entries: 8762
- creatures_avoided: 7
- csi_answered: 29
- deaths: 29
- doors: 41
- equipped_upgrades: 4
- events_not_started: 1
- fight_notes: 25
- fight_seconds: 3706
- fight_secs_died: 240
- fight_secs_futile: 69
- fight_secs_killed: 3397
- fights_died: 21
- fights_futile: 4
- fights_killed: 275
- fights_unfinished: 25
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 19
- junk_deleted: 6
- kills: 275
- loot_granted: 568
- loot_offered: 576
- objective_attempts: 232
- path_missions_completed: 3
- path_missions_tried: 3
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 16
- quests_completed: 120
- repairs: 6
- retreats: 20
- server_warnings_by_tag: {'Ability': 99, 'Terrain': 1}
- spells_started: 15004
- teleports: 46
- time_combat_s: 3854
- time_dialog_s: 76
- time_housekeeping_s: 20
- time_loot_s: 231
- time_overhead_s: 126
- time_pump_s: 14241
- time_recover_s: 9304
- time_side_s: 145
- time_stuck_s: 11
- time_travel_s: 336
- time_using_s: 367
- vacuums: 270
- xp_kill: 11741
- xp_kill_events: 305
- xp_other: 456
- xp_quest: 31172
- xp_rest_bonus: 0
- zone_changes: 234
