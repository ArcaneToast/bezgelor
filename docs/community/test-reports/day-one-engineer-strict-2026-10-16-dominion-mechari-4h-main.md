# Day one: engineer (Dominion), strict mode - 4h

An automated headless client created a fresh Dominion Mechari Engineer (veteran start, Northern Wilds
for the Exile-flavored tutorial chain into Crimson Isle) and levelled for up to 4 hours against the
strict-mode ruleset. The run used its full budget and stopped at level 11, walled by group-content
blockers in the later zones - the Exile side of the same class reached 15 (see the sibling report).

| | |
|---|---|
| Commit | 001bed21 |
| Class / Race | Engineer / Mechari (Dominion, veteran start) |
| Start | world 426 (Northern Wilds) at level 3 |
| Result | stopped - level 11/15 at the 4h budget (14460 s) |
| Quests | 111 completed, 10 accepted but not completed |
| Deaths | 56 |
| Reproduce | `DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one` |


- Result: **stopped**; reached level **11** (target 15)
- Runtime: 14460.4 s (241.0 min)
- Character: %{id: 1, level: 11, class: 2, deaths: 56, faction: 166, world: 22}
- Quests completed: 111; accepted but not completed: 10
- Blockers: 10 distinct (11 occurrences)
- Counters: action_set_in_combat 147, action_set_updates 4, activations 219, amps_taken 0, bags_full 206, cast_refused_0x33 42, casts 2691, client_packets_received 216724, combat_log_entries 9337, creatures_avoided 6, csi_answered 33, deaths 56, doors 53, equipped_upgrades 5, events_finished 1, events_joined 1, fight_notes 23, fight_seconds 3247, fight_secs_died 296, fight_secs_futile 24, fight_secs_killed 2807, fight_secs_timeout 120, fights_died 19, fights_futile 2, fights_killed 247, fights_timeout 2, fights_unfinished 23, holdouts_ended 3, junk_deleted 12, kills 247, loot_granted 500, loot_offered 501, objective_attempts 263, path_missions_completed 1, path_missions_tried 3, quest_abilities_granted 3, quest_abilities_removed 3, quest_ability_casts 8, quests_completed 111, repairs 5, repairs_refused 1, retreats 34, server_warnings_by_tag %{"Ability" => 150, "Repair" => 1}, spells_started 10693, teleports 56, time_combat_s 3356, time_dialog_s 71, time_housekeeping_s 29, time_loot_s 212, time_overhead_s 94, time_pump_s 14321, time_recover_s 9765, time_side_s 108, time_stuck_s 470, time_travel_s 317, time_using_s 508, vacuums 242, xp_kill 10053, xp_kill_events 246, xp_other 456, xp_quest 30122, xp_rest_bonus 0, zone_changes 237

## Levels

| Level | At (s) |
|---|---|
| 1 | 3.4 |
| 2 | 144.6 |
| 3 | 202.0 |
| 4 | 384.6 |
| 5 | 855.0 |
| 6 | 1346.7 |
| 7 | 1624.0 |
| 8 | 1972.3 |
| 9 | 2854.9 |
| 10 | 4852.2 |
| 11 | 10686.8 |

## Worlds

- world 3460 at 3.4 s (level 1)
- world 3460 at 7.6 s (level 1)
- world 3460 at 17.7 s (level 1)
- world 3460 at 149.0 s (level 2)
- world 3460 at 159.5 s (level 2)
- world 3460 at 201.4 s (level 2)
- world 1387 at 206.1 s (level 3)
- world 22 at 1102.5 s (level 5)

## Quests completed

| # | Quest | Title | Level | Time (s) |
|---|---|---|---|---|
| 1 | 10526 | A Claim to Stake | 2 | 10.0 |
| 2 | 10541 | Lots in Store! | 2 | 4.4 |
| 3 | 10522 | Servicing Circuitry | 2 | 10.2 |
| 4 | 10523 | Deconstruct the Construct | 2 | 30.6 |
| 5 | 10530 | Bon Voyage | 3 | 4.3 |
| 6 | 9126 | Welcome to Levian Bay | 3 | 0.6 |
| 7 | 6780 | Lighting the Way | 3 | 58.5 |
| 8 | 5856 | Find Artemis Zin | 3 | 65.0 |
| 9 | 5857 | Eldan Insecurity | 3 | 36.5 |
| 10 | 5867 | Rerouting Power | 3 | 4.2 |
| 11 | 5868 | Enter the Station | 3 | 3.4 |
| 12 | 6789 | Introduction to the Caretaker | 3 | 0.8 |
| 13 | 6142 | What Is Dead May Never Spy | 3 | 0.7 |
| 14 | 6171 | Stand and Deliver | 3 | 0.7 |
| 15 | 8963 | Eldan Transmitter  | 3 | 0.6 |
| 16 | 10140 | The Cube of Knowledge | 3 | 0.6 |
| 17 | 5858 | Eldan Excavation | 3 | 23.3 |
| 18 | 8967 | The Wealthy Bones | 3 | 0.6 |
| 19 | 5859 | Seizing Control | 4 | 56.7 |
| 20 | 5860 | Automated Repairs | 4 | 8.5 |
| 21 | 5959 | The Key to Power | 4 | 205.0 |
| 22 | 5861 | Unlocking Knowledge | 4 | 0.6 |
| 23 | 8826 | The Elder Cube | 4 | 1.4 |
| 24 | 5864 | Unwelcome Guests | 5 | 123.8 |
| 25 | 8964 | Girrok Ate My Status Report | 5 | 0.6 |
| 26 | 6602 | First Impressions | 6 | 246.4 |
| 27 | 9165 | The Amenities of Lightreach | 5 | 11.1 |
| 28 | 6607 | Heightened Security | 6 | 65.8 |
| 29 | 6608 | Building Up the Mission | 6 | 150.0 |
| 30 | 6609 | Mysteries from the Lake | 6 | 2.7 |
| 31 | 6603 | Lightreach Mission | 6 | 221.3 |
| 32 | 6604 | Vigilance | 6 | 9.0 |
| 33 | 6605 | Against All Odds | 6 | 3.8 |
| 34 | 6606 | Recognition of Faith | 6 | 3.2 |
| 35 | 6610 | Glitterfur Assistance | 6 | 117.1 |
| 36 | 6611 | Hunter and Shiny Gatherer | 6 | 13.9 |
| 37 | 6785 | Boon of Hydris | 6 | 4.4 |
| 38 | 9453 | Venture into Deradune! | 6 | 1.2 |
| 39 | 3165 | Bloodrush | 6 | 64.2 |
| 40 | 3167 | Scent of Blood | 6 | 36.5 |
| 41 | 3170 | Blood for Blood | 6 | 9.0 |
| 42 | 9875 | Bloodfire Village Amenities | 6 | 6.3 |
| 43 | 3395 | A Skull Without a Home | 6 | 0.6 |
| 44 | 3320 | The Bloodfeast | 6 | 1.8 |
| 45 | 5796 | Enhanced Interrogation | 6 | 2.8 |
| 46 | 5600 | The Watchers of Deradune | 6 | 2.1 |
| 47 | 10126 | Expedition: They Came from Fragment Zero! | 6 | 1.4 |
| 48 | 3295 | Survival of the Fittest | 6 | 2.1 |
| 49 | 5420 | Fights of Passage | 6 | 1.8 |
| 50 | 3177 | Garr Wrestler | 6 | 147.0 |
| 51 | 3316 | Blasphemous Moodies | 7 | 1.0 |
| 52 | 3302 | Mojo Moodies | 7 | 129.8 |
| 53 | 3304 | Tamolo's Necromojo | 7 | 14.6 |
| 54 | 5799 | The Staff and the Shaman | 7 | 1.0 |
| 55 | 5444 | Explosive Mammodin | 7 | 10.6 |
| 56 | 3179 | Totem Raider | 7 | 7.8 |
| 57 | 6334 | Surface-to-Air | 7 | 3.6 |
| 58 | 6593 | Spirits To Tend | 7 | 16.7 |
| 59 | 6592 | Mouths To Feed  | 7 | 65.8 |
| 60 | 6594 | Hearts To Grow | 7 | 8.7 |
| 61 | 6779 | No Refunds | 7 | 2.6 |
| 62 | 6601 | Veggie Launcher | 7 | 5.4 |
| 63 | 6807 | Before the Storm | 7 | 0.6 |
| 64 | 6600 | The Weight of Victory | 7 | 0.6 |
| 65 | 6584 | Tracking Mistclaw | 8 | 18.1 |
| 66 | 6582 | Dangerous Highlands | 8 | 205.3 |
| 67 | 6583 | The Tooth that Bites Last  | 8 | 18.3 |
| 68 | 6581 | Better Than This | 8 | 47.5 |
| 69 | 6599 | Shrine of the Masters | 8 | 0.6 |
| 70 | 5501 | Dark Moodie Magic | 8 | 2.0 |
| 71 | 3369 | Clanlord Makaza | 8 | 0.6 |
| 72 | 5943 | Scout Jagged Rock | 8 | 1.0 |
| 73 | 5606 | Soften Them Up | 8 | 150.1 |
| 74 | 5607 | Capture the Mercenary | 8 | 6.3 |
| 75 | 5608 | What's Mine is Mine | 8 | 73.4 |
| 76 | 3163 | A Captive Audience | 8 | 2.7 |
| 77 | 3347 | Arrival of the Luminai | 8 | 0.8 |
| 78 | 3162 | Communications Blackout | 8 | 3.3 |
| 79 | 3160 | Cornered Prey | 8 | 26.9 |
| 80 | 3507 | Chua Troubles | 9 | 1.2 |
| 81 | 5692 | Terminite Containment | 9 | 0.9 |
| 82 | 5714 | Turn Up the Heat | 9 | 201.7 |
| 83 | 5758 | Mitey Infestation | 9 | 206.8 |
| 84 | 5752 | Breaking Eggs | 9 | 19.9 |
| 85 | 5751 | Venom Sacs | 9 | 1309.7 |
| 86 | 5697 | When the Gooing Gets Tough | 9 | 54.7 |
| 87 | 5693 | Into the Lab Below | 9 | 41.2 |
| 88 | 5698 | Terminite Tissue Trial | 9 | 1218.9 |
| 89 | 5694 | Fragments of the Past | 9 | 203.8 |
| 90 | 5695 | Powering the Fail-Safe | 9 | 83.1 |
| 91 | 5696 | Terminated! | 9 | 66.6 |
| 92 | 5625 | Small Modifications | 9 | 1003.7 |
| 93 | 5626 | The Carnivorizor | 9 | 151.1 |
| 94 | 5627 | Rogue Razortails | 9 | 45.6 |
| 95 | 5628 | Huge Success! | 9 | 174.9 |
| 96 | 6887 | Out For Lunch | 9 | 47.0 |
| 97 | 6888 | Kill Them All... for Science | 9 | 2202.1 |
| 98 | 6891 | Bug Zapper | 9 | 62.5 |
| 99 | 6892 | Pincer Business | 9 | 40.8 |
| 100 | 6889 | Better, Faster, Stronger | 9 | 63.6 |
| 101 | 6890 | Lost In The Woods | 9 | 9.4 |
| 102 | 6597 | Raving Ravenok | 9 | 28.7 |
| 103 | 6908 | Exciting Discoveries | 10 | 20.1 |
| 104 | 6910 | The Datacube Tells All | 10 | 963.3 |
| 105 | 6911 | Creepy Origins | 10 | 61.9 |
| 106 | 6912 | Lost in Translation | 10 | 116.0 |
| 107 | 6913 | Seeing is Believing | 10 | 194.3 |
| 108 | 6916 | Ultrasonic Barriers | 10 | 50.5 |
| 109 | 6914 | Security Protocol | 10 | 740.4 |
| 110 | 6915 | Antiquities Below the Soil | 10 | 121.5 |
| 111 | 6917 | Power It Up | 10 | 60.0 |

## Quests not completed

| Quest | Title | Level | Last state |
|---|---|---|---|
| 6587 | All In Good Faith | 7 | accepted |
| 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | accepted |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | accepted |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | accepted |
| 6894 | All Hail the Queen [GROUP 2+] | 9 | accepted |
| 6918 | Unnatural Selection | 10 | accepted |
| 10533 |  |  | achieved |
| 10524 |  |  | achieved |
| 10521 |  |  | achieved |
| 10532 |  |  | achieved |

## Blockers

- **path_mission_stuck** ×1: path mission 1261 (type 0, object 183) not completed

- **path_mission_stuck** ×1: path mission 1356 (type 0, object 207) not completed

- **teleport_failed** ×1: no ServerChangeWorld or ServerLoadingScreen for world 22 {-2551.178, -800.9694, -3751.019}; server said [""]

- **objective_stuck** ×1 (quest 8830 (WANTED: Unbound Hydroguard [GROUP 2+]), objective 15859): kill [47026]; objective text: "Kill the $(creature=47026)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 5474 (WANTED: Chompy the Devourer [GROUP 2+]), objective 8080): activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (0 s last)

- **action_set_refused** ×1: ClientRequestActionSetChanges refused (result 0x1B): las [26468, 25473, 25635, 27002, 25951, 20628, 25472, 25623] tiers %{26468 => 2} amps [208, 209, 210, 211, 212, 233, 234]
    > [Ability] Day116: changes refused: :player_is_dead

- **objective_stuck** ×1 (quest 6794 (The Sunken Temple [GROUP 2+]), objective 11509): activate []; objective text: nil; progress 0/9 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6794 (The Sunken Temple [GROUP 2+]), objective 18471): location [{22, {-2649.158936, -858.141602, -3147.411133}}]; objective text: "Return to the main room"; progress 0/1 after 3 attempts (0 s last)

- **action_set_refused** ×2: ClientRequestActionSetChanges refused (result 0x1B): las [26468, 25473, 25635, 27002, 25951, 20628, 25472, 25623] tiers %{26468 => 2} amps [208, 209, 210, 211, 212, 233, 234, 235]
    > [Ability] Day116: changes refused: :player_is_dead

- **objective_stuck** ×1 (quest 6894 (All Hail the Queen [GROUP 2+]), objective 12590): kill [32491]; objective text: "Kill the $(creature=32491)"; progress 0/1 after 3 attempts (0 s last)

## Notes

- created Day116 (character 1) from CharacterCreation 479; ServerCharacterCreate world 3460
- [6 s, level 1] the New Player Experience: the awakening cinematic answered
- [385 s, level 4] action set: [26468, 25473, 25635, 27002], tiers %{}, AMPs []
- [468 s, level 4] door: The Elder Vault: in (wl19336-wl20473:in) from {-1767, -1047, -6025} towards {-2700, -1326, -5990}
- [477 s, level 4] door: The Elder Vault: in (wl19336-wl20473:in) from {-1932, -1061, -5892} towards {-2700, -1326, -5989}
- [559 s, level 4] fight died: creature 26640 "Skeech Burrow" L6 hp 1549/1763 -> 1763/1763 after 15 s, 12 casts; we 0/1505; distance 3; ai :idle, faction 219, flags nil, shield nil
- [707 s, level 4] door: The Elder Vault: out (wl19336-wl20473:out) from {-2707, -1326, -5986} towards {-2325, -976, -5115}
- [855 s, level 4] public event 163 (The Iron Sentry (Levian Bay, Greyshore)): finished after 20 s
- [855 s, level 5] action set: [26468, 25473, 25635, 27002, 25951], tiers %{}, AMPs []
- [855 s, level 5] door: The Elder Vault: in (wl19336-wl20473:in) from {-2432, -972, -4911} towards {-2710, -1326, -5983}
- [857 s, level 5] 6602 "First Impressions" is turned in in world 22
- [924 s, level 5] holdout at {-3614, -981, -6242} ended: PlayerPathSoldierResult 6 after 3 waves, 1 participant deaths
- [948 s, level 5] holdout at {-1711, -1053, -6055} ended: PlayerPathSoldierResult 5 after 1 waves, 0 participant deaths
- [999 s, level 5] fight futile: creature 27156 "Exile Trooper" L3 hp 180/180 -> 131/180 after 14 s, 13 casts; we 1683/1855; distance 2; ai :combat, faction 171, flags nil, shield nil
- [1100 s, level 5] holdout at {-2504, -997, -5054} ended: PlayerPathSoldierResult 9 after 4 waves, 0 participant deaths
- [1100 s, level 5] moving on to world 22 at level 5
- [1624 s, level 7] action set: [26468, 25473, 25635, 27002, 25951, 20628], tiers %{}, AMPs []
- [1714 s, level 7] fight timeout: creature 10108 "Yihwa" L7 hp 6629/6629 -> 163/6629 after 60 s, 40 casts; we 144/2525; distance 2; ai :combat, faction 619, flags nil, shield nil
- [1953 s, level 7] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-5605, -979, -635} towards {-2997, -816, -3469}
- [2372 s, level 8] fight died: creature 47026 "Unbound Hydroguard" L8 hp 8330/8330 -> 1791/8330 after 53 s, 36 casts; we 0/2725; distance 1; ai :combat, faction 218, flags nil, shield nil
- [2456 s, level 8] fight died: creature 47026 "Unbound Hydroguard" L8 hp 8330/8330 -> 2001/8330 after 55 s, 38 casts; we 0/2725; distance 2; ai :combat, faction 218, flags nil, shield nil
- [2456 s, level 8] avoiding creature 47026 "Unbound Hydroguard" (L8, 8330 health): it has killed us twice
- [2501 s, level 8] repair at "Radiant Quartermaster": :server_generic_error 11
- [2580 s, level 8] repair at "Weaponsmith Tirexa": :server_repair_completed 
- [2639 s, level 8] fight futile: creature 23923 "Jagged Rock Enforcer" L8 hp 1829/1895 -> 1829/1895 after 10 s, 7 casts; we 2260/2725; distance 2; ai :combat, faction 613, flags nil, shield nil
- [2877 s, level 9] action set: [26468, 25473, 25635, 27002, 25951, 20628, 25472], tiers %{}, AMPs []
- [2978 s, level 9] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5059, -966, -1930} towards {-5025, -1209, -1791}
- [3180 s, level 9] door: Exo-Lab 78: in (wl18762-wl20521:in) from {-5328, -967, -1701} towards {-5379, -1084, -1874}
- [3984 s, level 9] fight died: creature 61510 "Hillscourge Glutton" L8 hp 2357/2357 -> 2357/2357 after 0 s, 0 casts; we 0/2925; distance 2; ai :idle, faction 1409, flags nil, shield nil
- [4453 s, level 9] fight died: creature 61557 "Hillscourge Demolisher" L8 hp 2191/2225 -> 182/2225 after 15 s, 14 casts; we 0/2925; distance 2; ai :combat, faction 1409, flags nil, shield nil
- [4830 s, level 9] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5036, -1005, -2009} towards {-5025, -1209, -1791}
- [4851 s, level 9] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-5025, -1209, -1791} towards {-5034, -1005, -2009}
- [4891 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5032, -1006, -2010} towards {-5012, -1200, -1963}
- [5058 s, level 10] fight died: creature 61558 "Energized Hillscourge Demolisher" L9 hp 2845/2845 -> 2845/2845 after 0 s, 0 casts; we 0/3125; distance 2; ai :idle, faction 1409, flags nil, shield nil
- [5150 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5179, -934, -1818} towards {-5029, -1200, -1933}
- [5280 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5179, -934, -1818} towards {-5034, -1200, -1905}
- [5410 s, level 10] fight died: creature 61558 "Energized Hillscourge Demolisher" L9 hp 2845/2845 -> 76/2845 after 18 s, 16 casts; we 0/3125; distance 3; ai :combat, faction 1409, flags nil, shield nil
- [5410 s, level 10] avoiding creature 61558 "Energized Hillscourge Demolisher" (L9, 2845 health): it has killed us twice
- [5411 s, level 10] repair at "Hillscourge Vendor Station": :server_repair_completed 
- [5411 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5177, -936, -1797} towards {-5028, -1200, -1932}
- [5503 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5179, -934, -1818} towards {-5014, -1200, -1962}
- [5834 s, level 10] fight died: creature 33083 "Energized Hillscourge Rumbler" L9 hp 2241/2281 -> 10/2281 after 13 s, 12 casts; we 0/3125; distance 3; ai :combat, faction 887, flags nil, shield nil
- [5945 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5179, -934, -1818} towards {-5014, -1200, -1962}
- [6053 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5179, -934, -1818} towards {-5027, -1209, -1842}
- [6089 s, level 10] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-5027, -1209, -1842} towards {-5030, -1006, -2008}
- [6110 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5030, -1006, -2008} towards {-5026, -1209, -1794}
- [6314 s, level 10] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-5019, -1209, -1789} towards {-5034, -1005, -2009}
- [6354 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5034, -1005, -2009} towards {-4966, -1209, -1754}
- [6417 s, level 10] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-4831, -1201, -1770} towards {-5032, -1005, -2010}
- [6457 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5032, -1005, -2010} towards {-4853, -1201, -1854}
- [6503 s, level 10] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-4828, -1200, -1828} towards {-5032, -1005, -2010}
- [6909 s, level 10] fight died: creature 24266 "Enhanced Pumera{p:Enhanced Pumera}" L9 hp 1833/1873 -> 137/1873 after 10 s, 10 casts; we 0/3125; distance 3; ai :combat, faction 193, flags nil, shield nil
- [7399 s, level 10] fight died: creature 24266 "Enhanced Pumera{p:Enhanced Pumera}" L9 hp 1832/1873 -> 992/1873 after 8 s, 8 casts; we 0/3125; distance 2; ai :combat, faction 193, flags nil, shield nil
- [7399 s, level 10] avoiding creature 24266 "Enhanced Pumera{p:Enhanced Pumera}" (L9, 1873 health): it has killed us twice
- [8586 s, level 10] fight died: creature 32492 "Webwood Spitter" L10 hp 1830/1868 -> 691/1868 after 8 s, 8 casts; we 0/3125; distance 3; ai :combat, faction 1041, flags nil, shield nil
- [8587 s, level 10] repair at "Merchant Trillas": :server_repair_completed 
- [9693 s, level 10] fight died: creature 32493 "Webwood Pincher" L9 hp 1498/1537 -> 931/1537 after 4 s, 5 casts; we 0/3125; distance 2; ai :combat, faction 1041, flags nil, shield nil
- [10054 s, level 10] fight timeout: creature 32493 "Webwood Pincher" L9 hp 1496/1537 -> 365/1537 after 60 s, 54 casts; we 98/3125; distance 2; ai :combat, faction 1041, flags nil, shield nil
- [10976 s, level 11] fight died: creature 32491 "Webwood Queen" L10 hp 10085/10085 -> 8210/10085 after 14 s, 13 casts; we 0/3325; distance 3; ai :combat, faction 1041, flags nil, shield nil
- [11096 s, level 11] fight died: creature 32491 "Webwood Queen" L10 hp 10085/10085 -> 5178/10085 after 27 s, 24 casts; we 0/3325; distance 3; ai :combat, faction 1041, flags nil, shield nil
- [11096 s, level 11] avoiding creature 32491 "Webwood Queen" (L10, 10085 health): it has killed us twice
- [11469 s, level 11] fight died: creature 32858 "Bio-Mech Guardian" L10 hp 2854/2854 -> 2245/2854 after 8 s, 8 casts; we 0/3325; distance 2; ai :combat, faction 1066, flags nil, shield nil
- [11470 s, level 11] repair at "Excavation General Goods Vendor": :server_repair_completed 
- [11799 s, level 11] fight died: creature 32858 "Bio-Mech Guardian" L10 hp 2822/2854 -> 1590/2854 after 10 s, 10 casts; we 0/3325; distance 2; ai :combat, faction 1066, flags nil, shield nil
- [11799 s, level 11] avoiding creature 32858 "Bio-Mech Guardian" (L10, 2854 health): it has killed us twice
- [12177 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3096, -797, -3004} towards {-2946, -766, -2838}
- [12259 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3099, -887, -3151} towards {-2946, -766, -2838}
- [12323 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3094, -890, -3170} towards {-3140, -787, -3001}
- [12394 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3270, -762, -2982} towards {-2947, -766, -2837}
- [12435 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2947, -766, -2837} towards {-3315, -760, -2997}
- [12609 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3364, -753, -2964} towards {-2947, -766, -2836}
- [12649 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2950, -766, -2828} towards {-3224, -755, -2849}
- [12656 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3230, -763, -2956} towards {-3331, -745, -2906}
- [12679 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3392, -740, -2872} towards {-2954, -766, -2825}
- [12811 s, level 11] fight died: creature 32688 "Bio-Mech Sentry" L10 hp 1850/1850 -> 1850/1850 after 0 s, 0 casts; we 0/3325; distance 3; ai :combat, faction 1067, flags nil, shield nil
- [13436 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3096, -797, -3004} towards {-2932, -767, -2827}
- [13437 s, level 11] repair at "Excavation General Goods Vendor": :server_repair_completed 
- [13437 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2932, -767, -2827} towards {-3096, -797, -3004}
- [13439 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3096, -797, -3004} towards {-2953, -766, -2827}
- [13446 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [13450 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [13452 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [13453 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [13454 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [13478 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [13482 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [13484 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [13485 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [13486 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [13510 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [13515 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [13516 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [13517 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [13519 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [13561 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-2939, -766, -2830}
- [13612 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2993, -771, -2915} towards {-3062, -801, -3013}
- [13662 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2936, -767, -2837} towards {-2913, -815, -3047}
- [13912 s, level 11] fight died: creature 33772 "Mistymurk Snoglug" L10 hp 2888/2888 -> 98/2888 after 20 s, 19 casts; we 0/3325; distance 3; ai :combat, faction 320, flags nil, shield nil
- [14226 s, level 11] fight died: creature 33772 "Mistymurk Snoglug" L10 hp 2855/2888 -> 417/2888 after 18 s, 16 casts; we 0/3325; distance 3; ai :combat, faction 320, flags nil, shield nil
- [14226 s, level 11] avoiding creature 33772 "Mistymurk Snoglug" (L10, 2888 health): it has killed us twice
- [14460 s, level 11] time budget (14400 s) spent during a step at level 11: stopped

## Content readiness (static: tables and spawn lists)

294 of 301 quests have no static issue. With issues:

| Quest | Level | Title | Issues |
|---|---|---|---|
| 10510 | 3 | Learning to Shop | objective 21267: location objective without a map marker |
| 10530 | 3 | Bon Voyage | objective 21351 (type 14): [74759, 74760, 74761, 74762] have no spawn the server makes |
| 6577 | 8 | Unfortunate Force | objective 10262 (type 8): no creatures named |
| 6794 | 9 | The Sunken Temple [GROUP 2+] | objective 11509 (type 10): no creatures named |
| 6882 | 11 | Blinding Light | objective 12845: objective type 5, data 3989, TargetGroup 0 |
| 5917 | 13 | Getting the Band Back Together | objective 8967 (type 10): no creatures named |
| 5618 | 15 | The New Plague | objective 13062: location objective without a map marker; objective 13060 (type 10): no creatures named |
