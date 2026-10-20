# Day one: warrior (Dominion), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `9aae214e` |
| Race | human |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 14454.6 s (budget 14400 s) |
| Quests | 126 completed of 130 attempted |
| Deaths | 22 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.3 |
| 4 | 246.2 |
| 5 | 1308.7 |
| 6 | 1865.2 |
| 7 | 2083.8 |
| 8 | 2446.9 |
| 9 | 2861.8 |
| 10 | 3709.6 |
| 11 | 6836.3 |
| 12 | 12277.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.9 | 86.0 | 77.1 |
| 5856 | Find Artemis Zin | 3 | completed | 86.6 | 204.8 | 118.2 |
| 5857 | Eldan Insecurity | 3 | completed | 205.5 | 217.6 | 12.1 |
| 5867 | Rerouting Power | 3 | completed | 218.1 | 222.6 | 4.5 |
| 5868 | Enter the Station | 3 | completed | 223.2 | 228.8 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 229.4 | 229.9 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 231.1 | 231.8 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 232.5 | 233.1 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 233.8 | 234.4 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 235.4 | 235.9 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 236.8 | 246.1 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 247.5 | 248.1 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 249.3 | 354.3 | 105.1 |
| 5860 | Automated Repairs | 4 | completed | 354.9 | 379.7 | 24.9 |
| 5959 | The Key to Power | 4 | completed | 380.3 | 629.4 | 249.1 |
| 5861 | Unlocking Knowledge | 4 | completed | 630.1 | 630.7 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 631.3 | 919.5 | 288.2 |
| 8826 | The Elder Cube | 4 | completed | 920.2 | 921.6 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 922.1 | 956.1 | 33.9 |
| 5864 | Unwelcome Guests | 5 | completed | 976.7 | 1308.6 | 331.9 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1328.5 | 1329.2 | 0.7 |
| 5866 | A Daring Escape | 5 | completed | 1331.0 | 1350.0 | 19.0 |
| 6602 | First Impressions | 6 | completed | 1350.5 | 1631.6 | 281.1 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1632.2 | 1643.4 | 11.2 |
| 6603 | Lightreach Mission | 6 | completed | 1644.1 | 1869.4 | 225.3 |
| 6607 | Heightened Security | 6 | completed | 1644.7 | 1715.5 | 70.7 |
| 6608 | Building Up the Mission | 6 | completed | 1716.3 | 1865.2 | 148.9 |
| 6609 | Mysteries from the Lake | 6 | completed | 1866.0 | 1868.8 | 2.8 |
| 6604 | Vigilance | 6 | completed | 1870.0 | 1877.1 | 7.1 |
| 6605 | Against All Odds | 6 | completed | 1877.7 | 1881.6 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1882.3 | 1885.5 | 3.2 |
| 6610 | Glitterfur Assistance | 6 | completed | 1886.5 | 1980.8 | 94.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1981.4 | 1989.3 | 8.0 |
| 6785 | Boon of Hydris | 6 | completed | 1990.4 | 1992.9 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 1994.1 | 1995.5 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 1996.1 | 2064.1 | 68.0 |
| 3167 | Scent of Blood | 6 | completed | 2064.7 | 2083.8 | 19.1 |
| 3170 | Blood for Blood | 6 | completed | 2084.6 | 2090.1 | 5.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2090.7 | 2097.1 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 2097.7 | 2098.3 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2098.9 | 2100.7 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2101.3 | 2103.1 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2104.0 | 2106.1 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2106.8 | 2108.2 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 2109.1 | 2111.3 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 2112.0 | 2113.8 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2114.5 | 2330.2 | 215.8 |
| 3297 | Eaten! | 7 | completed | 2330.8 | 2333.6 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 2334.3 | 2335.2 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2335.8 | 2432.7 | 96.9 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2433.3 | 2446.9 | 13.6 |
| 5799 | The Staff and the Shaman | 7 | completed | 2447.5 | 2448.5 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2449.7 | 2460.3 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 2461.1 | 2469.4 | 8.3 |
| 6334 | Surface-to-Air | 7 | completed | 2470.5 | 2474.1 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 2475.2 | 2480.6 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 2483.2 | 2489.9 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2490.5 | 2572.5 | 82.0 |
| 6594 | Hearts To Grow | 7 | completed | 2573.3 | 2580.1 | 6.8 |
| 6779 | No Refunds | 7 | completed | 2581.0 | 2583.6 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2584.2 | 2589.6 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2590.6 | 2591.2 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2591.8 | 2598.2 | 6.4 |
| 6588 | Fair Trade | 7 | completed | 2598.8 | 2601.4 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 2602.5 | 2603.9 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2604.5 | 2612.0 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 2612.6 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2626.5 | 2627.1 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2627.7 | 2640.6 | 12.9 |
| 6582 | Dangerous Highlands | 8 | completed | 2641.2 | 2835.4 | 194.2 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2836.0 | 2861.8 | 25.9 |
| 6581 | Better Than This | 8 | completed | 2862.6 | 2873.0 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 2873.9 | 2874.5 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2875.7 | 2877.8 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 2878.4 | 2879.0 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2879.6 | 2880.7 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2881.3 | 2995.0 | 113.7 |
| 5607 | Capture the Mercenary | 8 | completed | 2995.6 | 2999.9 | 4.3 |
| 5608 | What's Mine is Mine | 8 | completed | 3000.5 | 3064.3 | 63.8 |
| 3163 | A Captive Audience | 8 | completed | 3064.9 | 3067.6 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3068.2 | 3069.0 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3069.8 | 3073.1 | 3.3 |
| 3160 | Cornered Prey | 8 | completed | 3073.7 | 3085.8 | 12.1 |
| 3507 | Chua Troubles | 9 | completed | 3086.4 | 3087.6 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 3088.2 | 3089.2 | 1.0 |
| 5714 | Turn Up the Heat | 9 | completed | 3089.8 | 3277.8 | 188.0 |
| 5758 | Mitey Infestation | 9 | completed | 3278.4 | 3507.7 | 229.2 |
| 5752 | Breaking Eggs | 9 | completed | 3508.3 | 3516.3 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 3516.9 | 3710.4 | 193.5 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3711.0 | 3727.8 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 3728.5 | 3731.8 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3732.4 | 3911.6 | 179.2 |
| 5694 | Fragments of the Past | 9 | accepted | 3913.2 |  |  |
| 5625 | Small Modifications | 9 | completed | 3917.1 | 4064.9 | 147.9 |
| 5626 | The Carnivorizor | 9 | completed | 4065.6 | 4126.6 | 61.0 |
| 5627 | Rogue Razortails | 9 | completed | 4146.2 | 4188.5 | 42.3 |
| 5628 | Huge Success! | 9 | completed | 4208.2 | 4375.8 | 167.7 |
| 7016 |  | 9 | completed | 4395.9 | 4416.1 | 20.2 |
| 6890 | Lost In The Woods | 9 | completed | 4436.4 | 4517.5 | 81.1 |
| 6887 | Out For Lunch | 9 | completed | 4537.1 | 4583.8 | 46.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 4603.5 | 6836.3 | 2232.8 |
| 6891 | Bug Zapper | 9 | completed | 6837.1 | 6840.6 | 3.5 |
| 6892 | Pincer Business | 9 | completed | 6841.4 | 6844.2 | 2.9 |
| 6889 | Better, Faster, Stronger | 9 | completed | 6845.0 | 6849.8 | 4.8 |
| 6597 | Raving Ravenok | 9 | completed | 6850.8 | 6860.6 | 9.8 |
| 6598 | A Bad Snog | 9 | completed | 6861.6 | 8327.8 | 1466.2 |
| 6893 | Egg-Septional Coordination | 9 | completed | 8347.9 | 8396.3 | 48.4 |
| 6908 | Exciting Discoveries | 10 | completed | 8416.4 | 8436.6 | 20.2 |
| 6910 | The Datacube Tells All | 10 | completed | 8456.4 | 9035.0 | 578.6 |
| 6911 | Creepy Origins | 10 | completed | 9054.8 | 9120.0 | 65.2 |
| 6912 | Lost in Translation | 10 | completed | 9139.8 | 9257.0 | 117.3 |
| 6913 | Seeing is Believing | 10 | completed | 9257.8 | 9393.3 | 135.5 |
| 6916 | Ultrasonic Barriers | 10 | completed | 9413.1 | 9463.7 | 50.6 |
| 6914 | Security Protocol | 10 | completed | 9483.5 | 10056.5 | 573.0 |
| 6915 | Antiquities Below the Soil | 10 | completed | 10076.5 | 10127.2 | 50.7 |
| 6917 | Power It Up | 10 | achieved | 10147.0 |  |  |
| 6918 | Unnatural Selection | 10 | completed | 10231.1 | 11549.7 | 1318.6 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 11570.1 | 11589.8 | 19.8 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 11610.2 | 11649.9 | 39.7 |
| 5510 | Diplomatic Preparations | 10 | completed | 11669.8 | 12318.4 | 648.6 |
| 5511 | Hostile Negotiations | 10 | completed | 12338.2 | 12399.5 | 61.3 |
| 5512 | Rescue the Emissaries | 10 | completed | 12419.2 | 12439.3 | 20.0 |
| 5517 | Autarka's Response | 10 | completed | 12459.1 | 13160.1 | 701.1 |
| 5519 | Picking up the Pieces  | 10 | completed | 13160.9 | 13167.1 | 6.1 |
| 5513 | Challenge the Strongest | 10 | completed | 13168.1 | 13271.2 | 103.1 |
| 5514 | Innovative Methods | 10 | completed | 13291.1 | 13340.8 | 49.8 |
| 5515 | Secrets of the Falkrin | 10 | completed | 13341.6 | 13381.8 | 40.2 |
| 5632 | Cause and Defect | 10 | completed | 13401.9 | 13449.5 | 47.6 |
| 5688 | Zamm in a Jam | 10 | completed | 13469.6 | 14290.5 | 820.9 |
| 3509 | An Aurin Infestation | 11 | achieved | 14291.3 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 6917 Power It Up | the server didn't complete the quest | no ServerQuestStateChange Completed |  |

## Counters

- action_set_dead_retry: 4
- action_set_in_combat: 126
- action_set_updates: 5
- activations: 252
- amps_taken: 7
- bags_full: 258
- cast_refused_0x33: 94
- cast_refused_0xD: 33
- cast_refused_0xF: 162
- casts: 5959
- client_packets_received: 201305
- combat_log_entries: 7771
- creatures_avoided: 4
- csi_answered: 29
- deaths: 22
- doors: 36
- equipped_upgrades: 6
- events_not_started: 1
- fight_notes: 24
- fight_seconds: 3213
- fight_secs_died: 207
- fight_secs_futile: 77
- fight_secs_killed: 2929
- fights_died: 18
- fights_futile: 6
- fights_killed: 293
- fights_unfinished: 24
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 14
- junk_deleted: 7
- kills: 293
- loot_granted: 613
- loot_offered: 613
- objective_attempts: 246
- path_missions_completed: 3
- path_missions_tried: 3
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 16
- quests_completed: 126
- repairs: 4
- retreats: 15
- server_warnings_by_tag: {'Ability': 130, 'Terrain': 1}
- spells_started: 13325
- teleports: 45
- time_combat_s: 3367
- time_dialog_s: 95
- time_housekeeping_s: 25
- time_loot_s: 244
- time_overhead_s: 126
- time_pump_s: 14251
- time_recover_s: 9775
- time_side_s: 161
- time_stuck_s: 12
- time_travel_s: 275
- time_using_s: 387
- vacuums: 288
- xp_kill: 16074
- xp_kill_events: 329
- xp_other: 456
- xp_quest: 34662
- xp_rest_bonus: 0
- zone_changes: 241
