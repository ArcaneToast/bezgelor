# Day one: engineer (Dominion), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `9aae214e` |
| Race | human |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 14460.7 s (budget 14400 s) |
| Quests | 118 completed of 124 attempted |
| Deaths | 32 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.6 |
| 4 | 159.4 |
| 5 | 833.6 |
| 6 | 1529.1 |
| 7 | 1786.3 |
| 8 | 2228.0 |
| 9 | 2658.2 |
| 10 | 3823.5 |
| 11 | 7687.8 |
| 12 | 13466.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.2 | 56.4 | 48.2 |
| 5856 | Find Artemis Zin | 3 | completed | 57.0 | 118.1 | 61.1 |
| 5857 | Eldan Insecurity | 3 | completed | 118.8 | 130.8 | 11.9 |
| 5867 | Rerouting Power | 3 | completed | 131.3 | 135.8 | 4.5 |
| 5868 | Enter the Station | 3 | completed | 136.4 | 142.0 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 142.6 | 143.1 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 144.3 | 145.0 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 145.7 | 146.3 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 147.0 | 147.6 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 148.6 | 149.1 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 150.0 | 159.2 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 160.7 | 161.3 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 162.4 | 211.7 | 49.3 |
| 5860 | Automated Repairs | 4 | completed | 212.3 | 237.0 | 24.7 |
| 5959 | The Key to Power | 4 | completed | 237.6 | 362.3 | 124.7 |
| 5861 | Unlocking Knowledge | 4 | completed | 363.0 | 363.6 | 0.6 |
| 5960 | Skeech Incursion  | 4 | accepted | 364.1 |  |  |
| 8826 | The Elder Cube | 4 | completed | 612.5 | 613.9 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 614.4 | 648.3 | 33.9 |
| 5864 | Unwelcome Guests | 5 | completed | 669.0 | 833.6 | 164.6 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 834.4 | 834.9 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 836.8 | 862.1 | 25.3 |
| 6602 | First Impressions | 6 | completed | 862.7 | 1259.6 | 396.9 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1260.2 | 1271.4 | 11.2 |
| 6603 | Lightreach Mission | 6 | completed | 1272.0 | 1533.3 | 261.3 |
| 6607 | Heightened Security | 6 | completed | 1272.7 | 1351.2 | 78.5 |
| 6608 | Building Up the Mission | 6 | completed | 1351.9 | 1529.1 | 177.1 |
| 6609 | Mysteries from the Lake | 6 | completed | 1529.9 | 1532.6 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1533.9 | 1541.1 | 7.2 |
| 6605 | Against All Odds | 6 | completed | 1541.6 | 1545.5 | 3.8 |
| 6606 | Recognition of Faith | 6 | completed | 1546.1 | 1549.4 | 3.2 |
| 6610 | Glitterfur Assistance | 6 | completed | 1550.3 | 1658.7 | 108.4 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1659.3 | 1667.2 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 1668.3 | 1670.7 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 1671.9 | 1673.2 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 1673.8 | 1755.9 | 82.1 |
| 3167 | Scent of Blood | 6 | completed | 1756.5 | 1786.3 | 29.8 |
| 3170 | Blood for Blood | 6 | completed | 1787.0 | 1793.1 | 6.0 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1793.7 | 1800.0 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 1800.6 | 1801.2 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1801.8 | 1803.6 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1804.3 | 1806.1 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1806.9 | 1809.0 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1809.7 | 1811.1 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1812.0 | 1814.1 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1814.9 | 1816.7 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1817.3 | 2062.1 | 244.8 |
| 3297 | Eaten! | 7 | completed | 2062.7 | 2065.5 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 2066.2 | 2067.1 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2067.7 | 2209.7 | 142.0 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2210.3 | 2228.0 | 17.6 |
| 5799 | The Staff and the Shaman | 7 | completed | 2228.6 | 2229.5 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2230.7 | 2241.3 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 2242.2 | 2250.5 | 8.3 |
| 6334 | Surface-to-Air | 7 | completed | 2251.6 | 2255.2 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 2256.3 | 2261.7 | 5.5 |
| 6593 | Spirits To Tend | 7 | completed | 2264.3 | 2271.1 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2271.7 | 2343.4 | 71.7 |
| 6594 | Hearts To Grow | 7 | completed | 2344.1 | 2350.8 | 6.8 |
| 6779 | No Refunds | 7 | completed | 2351.8 | 2354.4 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2355.0 | 2360.4 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2361.3 | 2361.9 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2362.5 | 2368.8 | 6.3 |
| 6588 | Fair Trade | 7 | completed | 2369.4 | 2372.1 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 2373.2 | 2374.6 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2375.2 | 2382.7 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 2383.3 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2397.0 | 2397.6 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2398.3 | 2416.3 | 18.1 |
| 6582 | Dangerous Highlands | 8 | completed | 2416.9 | 2629.6 | 212.7 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2630.2 | 2647.2 | 17.0 |
| 6581 | Better Than This | 8 | completed | 2647.8 | 2658.2 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 2659.3 | 2659.8 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2661.1 | 2663.1 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 2663.7 | 2664.3 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2664.9 | 2666.0 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2666.6 | 2785.4 | 118.7 |
| 5607 | Capture the Mercenary | 8 | completed | 2786.0 | 2790.2 | 4.3 |
| 5608 | What's Mine is Mine | 8 | completed | 2790.8 | 2876.5 | 85.7 |
| 3163 | A Captive Audience | 8 | completed | 2877.1 | 2879.8 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 2880.4 | 2881.2 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 2882.0 | 2885.4 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 2886.1 | 2898.2 | 12.1 |
| 3507 | Chua Troubles | 9 | completed | 2898.8 | 2900.0 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 2900.6 | 2901.5 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 2902.1 | 3108.2 | 206.1 |
| 5758 | Mitey Infestation | 9 | completed | 3108.8 | 3338.5 | 229.7 |
| 5752 | Breaking Eggs | 9 | completed | 3339.2 | 3347.1 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 3347.7 | 4147.9 | 800.1 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 4167.7 | 4222.8 | 55.1 |
| 5693 | Into the Lab Below | 9 | completed | 4242.7 | 4284.4 | 41.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 4304.1 | 5310.9 | 1006.8 |
| 5694 | Fragments of the Past | 9 | accepted | 5331.6 |  |  |
| 5625 | Small Modifications | 9 | completed | 5414.8 | 5978.0 | 563.2 |
| 5626 | The Carnivorizor | 9 | completed | 5997.8 | 6078.0 | 80.2 |
| 5627 | Rogue Razortails | 9 | completed | 6097.8 | 6140.5 | 42.7 |
| 5628 | Huge Success! | 9 | completed | 6160.3 | 6370.3 | 210.0 |
| 7016 |  | 9 | completed | 6371.5 | 6372.9 | 1.3 |
| 6890 | Lost In The Woods | 9 | completed | 6374.2 | 6379.7 | 5.4 |
| 6887 | Out For Lunch | 9 | completed | 6380.4 | 6389.4 | 9.0 |
| 6888 | Kill Them All... for Science | 9 | accepted | 6390.2 |  |  |
| 6892 | Pincer Business | 9 | completed | 7559.1 | 7600.0 | 40.9 |
| 6597 | Raving Ravenok | 9 | completed | 7620.0 | 7686.9 | 66.9 |
| 6598 | A Bad Snog | 9 | completed | 7688.7 | 8970.0 | 1281.3 |
| 6918 | Unnatural Selection | 10 | completed | 8971.2 | 9609.3 | 638.1 |
| 6910 | The Datacube Tells All | 10 | completed | 9610.2 | 10315.8 | 705.6 |
| 6911 | Creepy Origins | 10 | completed | 10335.6 | 10400.6 | 65.0 |
| 6912 | Lost in Translation | 10 | accepted | 10420.3 |  |  |
| 6916 | Ultrasonic Barriers | 10 | completed | 10552.2 | 10603.1 | 50.9 |
| 6914 | Security Protocol | 10 | completed | 10603.9 | 11221.4 | 617.6 |
| 6915 | Antiquities Below the Soil | 10 | completed | 11241.4 | 11292.2 | 50.7 |
| 6917 | Power It Up | 10 | completed | 11312.0 | 11360.2 | 48.2 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 11361.6 | 11362.4 | 0.7 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 11363.8 | 11365.4 | 1.6 |
| 5510 | Diplomatic Preparations | 10 | completed | 11366.2 | 12109.6 | 743.5 |
| 5511 | Hostile Negotiations | 10 | completed | 12129.4 | 12190.7 | 61.2 |
| 5512 | Rescue the Emissaries | 10 | completed | 12210.4 | 12230.5 | 20.0 |
| 5517 | Autarka's Response | 10 | completed | 12250.3 | 13235.4 | 985.1 |
| 5519 | Picking up the Pieces  | 10 | completed | 13255.2 | 13339.5 | 84.3 |
| 5513 | Challenge the Strongest | 10 | completed | 13340.6 | 13500.0 | 159.4 |
| 5514 | Innovative Methods | 10 | completed | 13500.8 | 13512.6 | 11.7 |
| 5515 | Secrets of the Falkrin | 10 | completed | 13513.3 | 13560.6 | 47.3 |
| 5632 | Cause and Defect | 10 | completed | 13580.7 | 13628.3 | 47.6 |
| 5688 | Zamm in a Jam | 10 | accepted | 13648.4 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5960 Skeech Incursion  | the objective didn't advance in three tries | activate [26640]; objective text: "Collapse $m(creature=26640)"; progress 4/5 after 3 attempts (0 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6888 Kill Them All... for Science | the objective didn't advance in three tries | {:mixed, [], [32492, 32493, 32494, 34385, 34386, 34387, 61622, 61626]}; objective text: "Collect $m(vitem=189)"; progress 8/25 after 3 attempts (190 s last) |  |
| objective_stuck | 1 | 6912 Lost in Translation | the objective didn't advance in three tries | activate [32999]; objective text: "Find the third Bio-Mech Infosphere Data"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 7
- action_set_in_combat: 153
- action_set_updates: 4
- activations: 233
- amps_taken: 0
- bags_full: 248
- cast_refused_0x33: 49
- cast_refused_0xD: 74
- cast_refused_0xF: 5
- casts: 3312
- client_packets_received: 232887
- combat_log_entries: 10898
- creatures_avoided: 7
- csi_answered: 26
- deaths: 32
- doors: 34
- equipped_upgrades: 6
- events_not_started: 1
- fight_notes: 26
- fight_seconds: 3819
- fight_secs_died: 275
- fight_secs_futile: 30
- fight_secs_killed: 3454
- fight_secs_timeout: 60
- fights_died: 22
- fights_futile: 3
- fights_killed: 304
- fights_timeout: 1
- fights_unfinished: 26
- group_quests_skipped: 8
- holdouts_ended: 3
- holocrypt_wakes: 21
- junk_deleted: 12
- kills: 304
- loot_granted: 605
- loot_offered: 607
- objective_attempts: 242
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 16
- quests_completed: 118
- repairs: 6
- retreats: 20
- server_warnings_by_tag: {'Ability': 160, 'Terrain': 1}
- spells_started: 12771
- teleports: 43
- time_combat_s: 3949
- time_dialog_s: 75
- time_housekeeping_s: 31
- time_loot_s: 265
- time_overhead_s: 122
- time_pump_s: 14256
- time_recover_s: 9254
- time_side_s: 94
- time_stuck_s: 679
- time_travel_s: 307
- time_using_s: 364
- vacuums: 297
- xp_kill: 14917
- xp_kill_events: 304
- xp_other: 456
- xp_quest: 30886
- xp_rest_bonus: 0
- zone_changes: 239
