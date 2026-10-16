# Day one: warrior (Dominion, mechari), strict mode, 2026-10-15 (4h)

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

This is the 4-hour rerun after the day-one bot's planner wedge was fixed (bez-cb5: a quest left with only quiet objectives was re-picked forever; both 4h warriors idled from ~2400 s on the code before the fix, stopping at levels 5 and 6 with over 11,000 s of idle time). With the fix, the run played the whole budget: its last quest event was at 14,400.4 s of the 14,400.8 s runtime.

| | |
|---|---|
| Commit | `0246e730` |
| Race | mechari |
| Start | novice |
| Result | stopped, level 14 of 15 |
| Runtime | 14400.8 s (budget 14400 s) |
| Quests | 166 completed of 181 attempted |
| Deaths | 126 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=dominion DAY_ONE_RACE=mechari DAY_ONE_START=novice ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

- Result: **stopped**; reached level **14** (target 15)
- Runtime: 14400.8 s (240.0 min)
- Character: %{id: 1, level: 14, class: 1, deaths: 126, faction: 166, world: 22}
- Quests completed: 166; accepted but not completed: 15
- Blockers: 18 distinct (24 occurrences)
- Counters: action_set_in_combat 52, action_set_updates 8, activations 364, amps_taken 10, bags_full 315, cast_refused_0x33 203, cast_refused_0xF 290, casts 10568, client_packets_received 326468, combat_log_entries 12895, creatures_avoided 18, csi_answered 68, deaths 126, doors 64, equipped_upgrades 6, events_finished 1, events_joined 1, fight_notes 40, fight_seconds 5989, fight_secs_died 863, fight_secs_futile 117, fight_secs_killed 4949, fight_secs_timeout 60, fights_died 37, fights_futile 5, fights_killed 346, fights_timeout 1, fights_unfinished 43, holdouts_ended 3, junk_deleted 17, kills 346, loot_granted 756, loot_offered 778, objective_attempts 409, path_missions_completed 3, path_missions_tried 3, purchases 3, quest_abilities_granted 8, quest_abilities_removed 8, quest_ability_casts 26, quests_completed 166, repairs 12, repairs_refused 1, retreats 52, server_warnings_by_tag %{"Ability" => 58, "Repair" => 1}, spells_started 21935, teleports 131, time_combat_s 6179, time_dialog_s 107, time_housekeeping_s 20, time_loot_s 297, time_overhead_s 176, time_pump_s 14251, time_recover_s 5964, time_side_s 132, time_stuck_s 899, time_travel_s 653, time_using_s 874, vacuums 345, xp_kill 26266, xp_kill_events 383, xp_other 456, xp_quest 61845, xp_rest_bonus 0, zone_changes 415

## Levels

| Level | At (s) |
|---|---|
| 1 | 3.2 |
| 2 | 303.6 |
| 3 | 374.6 |
| 4 | 662.5 |
| 5 | 1485.1 |
| 6 | 2005.9 |
| 7 | 2252.7 |
| 8 | 2625.3 |
| 9 | 3523.3 |
| 10 | 4745.2 |
| 11 | 5627.2 |
| 12 | 7689.6 |
| 13 | 9555.7 |
| 14 | 11231.8 |

## Worlds

- world 3460 at 3.2 s (level 1)
- world 3460 at 7.3 s (level 1)
- world 3460 at 17.3 s (level 1)
- world 3460 at 308.0 s (level 2)
- world 3460 at 318.6 s (level 2)
- world 3460 at 374.0 s (level 2)
- world 1387 at 378.8 s (level 3)
- world 22 at 1767.2 s (level 5)

## Quests completed

| # | Quest | Title | Level | Time (s) |
|---|---|---|---|---|
| 1 | 10526 | A Claim to Stake | 2 | 10.0 |
| 2 | 10541 | Lots in Store! | 2 | 4.4 |
| 3 | 10522 | Servicing Circuitry | 2 | 10.2 |
| 4 | 10523 | Deconstruct the Construct | 2 | 44.2 |
| 5 | 10530 | Bon Voyage | 3 | 4.4 |
| 6 | 9126 | Welcome to Levian Bay | 3 | 0.6 |
| 7 | 6780 | Lighting the Way | 3 | 84.7 |
| 8 | 5856 | Find Artemis Zin | 3 | 129.0 |
| 9 | 5857 | Eldan Insecurity | 3 | 51.3 |
| 10 | 5867 | Rerouting Power | 3 | 4.3 |
| 11 | 5868 | Enter the Station | 3 | 3.6 |
| 12 | 6789 | Introduction to the Caretaker | 3 | 0.8 |
| 13 | 6142 | What Is Dead May Never Spy | 3 | 0.7 |
| 14 | 6171 | Stand and Deliver | 3 | 0.7 |
| 15 | 8963 | Eldan Transmitter  | 3 | 0.6 |
| 16 | 10140 | The Cube of Knowledge | 3 | 0.6 |
| 17 | 5858 | Eldan Excavation | 3 | 23.3 |
| 18 | 8967 | The Wealthy Bones | 3 | 0.6 |
| 19 | 5859 | Seizing Control | 4 | 108.0 |
| 20 | 5860 | Automated Repairs | 4 | 8.5 |
| 21 | 5959 | The Key to Power | 4 | 240.9 |
| 22 | 5861 | Unlocking Knowledge | 4 | 0.6 |
| 23 | 8826 | The Elder Cube | 4 | 1.4 |
| 24 | 5864 | Unwelcome Guests | 5 | 293.8 |
| 25 | 8964 | Girrok Ate My Status Report | 5 | 19.6 |
| 26 | 6602 | First Impressions | 6 | 281.1 |
| 27 | 9165 | The Amenities of Lightreach | 5 | 11.0 |
| 28 | 6607 | Heightened Security | 6 | 66.2 |
| 29 | 6608 | Building Up the Mission | 6 | 152.9 |
| 30 | 6609 | Mysteries from the Lake | 6 | 2.7 |
| 31 | 6603 | Lightreach Mission | 6 | 224.6 |
| 32 | 6604 | Vigilance | 6 | 9.0 |
| 33 | 6605 | Against All Odds | 6 | 3.8 |
| 34 | 6606 | Recognition of Faith | 6 | 3.2 |
| 35 | 6610 | Glitterfur Assistance | 6 | 94.3 |
| 36 | 6611 | Hunter and Shiny Gatherer | 6 | 13.9 |
| 37 | 6785 | Boon of Hydris | 6 | 4.4 |
| 38 | 9453 | Venture into Deradune! | 6 | 1.2 |
| 39 | 3165 | Bloodrush | 6 | 64.5 |
| 40 | 3167 | Scent of Blood | 6 | 28.3 |
| 41 | 3170 | Blood for Blood | 6 | 8.5 |
| 42 | 9875 | Bloodfire Village Amenities | 6 | 6.3 |
| 43 | 3395 | A Skull Without a Home | 6 | 0.6 |
| 44 | 3320 | The Bloodfeast | 6 | 1.8 |
| 45 | 5796 | Enhanced Interrogation | 6 | 2.8 |
| 46 | 5600 | The Watchers of Deradune | 6 | 2.1 |
| 47 | 10126 | Expedition: They Came from Fragment Zero! | 6 | 1.4 |
| 48 | 3295 | Survival of the Fittest | 6 | 2.1 |
| 49 | 5420 | Fights of Passage | 6 | 1.8 |
| 50 | 3177 | Garr Wrestler | 6 | 189.8 |
| 51 | 3316 | Blasphemous Moodies | 7 | 1.0 |
| 52 | 3302 | Mojo Moodies | 7 | 122.8 |
| 53 | 3304 | Tamolo's Necromojo | 7 | 13.6 |
| 54 | 5799 | The Staff and the Shaman | 7 | 1.0 |
| 55 | 5444 | Explosive Mammodin | 7 | 10.6 |
| 56 | 3179 | Totem Raider | 7 | 7.8 |
| 57 | 6334 | Surface-to-Air | 7 | 3.6 |
| 58 | 6593 | Spirits To Tend | 7 | 16.7 |
| 59 | 6592 | Mouths To Feed  | 7 | 75.5 |
| 60 | 6594 | Hearts To Grow | 7 | 8.8 |
| 61 | 6779 | No Refunds | 7 | 2.6 |
| 62 | 6601 | Veggie Launcher | 7 | 5.4 |
| 63 | 6807 | Before the Storm | 7 | 0.6 |
| 64 | 6600 | The Weight of Victory | 7 | 0.6 |
| 65 | 6584 | Tracking Mistclaw | 8 | 16.1 |
| 66 | 6582 | Dangerous Highlands | 8 | 224.0 |
| 67 | 6583 | The Tooth that Bites Last  | 8 | 10.1 |
| 68 | 6581 | Better Than This | 8 | 26.4 |
| 69 | 6599 | Shrine of the Masters | 8 | 0.6 |
| 70 | 5501 | Dark Moodie Magic | 8 | 2.0 |
| 71 | 3369 | Clanlord Makaza | 8 | 0.6 |
| 72 | 5943 | Scout Jagged Rock | 8 | 1.0 |
| 73 | 5606 | Soften Them Up | 8 | 169.5 |
| 74 | 5607 | Capture the Mercenary | 8 | 25.3 |
| 75 | 5608 | What's Mine is Mine | 8 | 90.8 |
| 76 | 3163 | A Captive Audience | 8 | 2.7 |
| 77 | 3347 | Arrival of the Luminai | 8 | 0.8 |
| 78 | 3162 | Communications Blackout | 8 | 3.3 |
| 79 | 3160 | Cornered Prey | 8 | 26.1 |
| 80 | 3507 | Chua Troubles | 9 | 20.2 |
| 81 | 5692 | Terminite Containment | 9 | 0.9 |
| 82 | 5714 | Turn Up the Heat | 9 | 228.7 |
| 83 | 5758 | Mitey Infestation | 9 | 272.5 |
| 84 | 5752 | Breaking Eggs | 9 | 19.9 |
| 85 | 5751 | Venom Sacs | 9 | 240.9 |
| 86 | 5697 | When the Gooing Gets Tough | 9 | 16.7 |
| 87 | 5693 | Into the Lab Below | 9 | 3.2 |
| 88 | 5698 | Terminite Tissue Trial | 9 | 273.3 |
| 89 | 5694 | Fragments of the Past | 9 | 31.3 |
| 90 | 5695 | Powering the Fail-Safe | 9 | 6.4 |
| 91 | 5696 | Terminated! | 9 | 9.1 |
| 92 | 5625 | Small Modifications | 9 | 169.8 |
| 93 | 5626 | The Carnivorizor | 9 | 30.5 |
| 94 | 5627 | Rogue Razortails | 9 | 7.3 |
| 95 | 5628 | Huge Success! | 9 | 33.8 |
| 96 | 6887 | Out For Lunch | 9 | 8.6 |
| 97 | 6888 | Kill Them All... for Science | 9 | 398.8 |
| 98 | 6891 | Bug Zapper | 9 | 5.1 |
| 99 | 6892 | Pincer Business | 9 | 2.5 |
| 100 | 6889 | Better, Faster, Stronger | 9 | 6.1 |
| 101 | 6890 | Lost In The Woods | 9 | 8.8 |
| 102 | 6597 | Raving Ravenok | 9 | 9.3 |
| 103 | 6908 | Exciting Discoveries | 10 | 1.0 |
| 104 | 6910 | The Datacube Tells All | 10 | 258.2 |
| 105 | 6911 | Creepy Origins | 10 | 4.4 |
| 106 | 6912 | Lost in Translation | 10 | 23.3 |
| 107 | 6913 | Seeing is Believing | 10 | 167.2 |
| 108 | 6916 | Ultrasonic Barriers | 10 | 12.2 |
| 109 | 6914 | Security Protocol | 10 | 264.9 |
| 110 | 6915 | Antiquities Below the Soil | 10 | 44.7 |
| 111 | 6917 | Power It Up | 10 | 21.6 |
| 112 | 6918 | Unnatural Selection | 10 | 400.4 |
| 113 | 9764 | [Dungeon] Protogames Preparations | 10 | 0.6 |
| 114 | 5632 | Cause and Defect | 10 | 40.1 |
| 115 | 5688 | Zamm in a Jam | 10 | 579.0 |
| 116 | 3509 | An Aurin Infestation | 11 | 77.8 |
| 117 | 5633 | Into the Wild | 11 | 7.7 |
| 118 | 5634 | Wildwood Terraformer | 11 | 86.1 |
| 119 | 7047 | Mine Control | 11 | 12.8 |
| 120 | 6885 | Language of the Gods | 11 | 10.9 |
| 121 | 6878 | Deciphering the Unknown | 11 | 3.3 |
| 122 | 6879 | Blackout | 11 | 22.3 |
| 123 | 6884 | Keep Them Separated | 11 | 530.6 |
| 124 | 6880 | Fade from Black | 11 | 36.5 |
| 125 | 6881 | An Eerie Eldan Glow | 11 | 68.2 |
| 126 | 6656 | Baiting the Giant | 12 | 95.4 |
| 127 | 6648 | A Vigilant Defense | 12 | 6.4 |
| 128 | 6649 | Into the Woods | 12 | 10.0 |
| 129 | 6650 | Scientific Method | 12 | 488.9 |
| 130 | 6654 | Blown Up with Darkfangs | 12 | 29.3 |
| 131 | 6814 | Delayed Delivery | 12 | 1.2 |
| 132 | 6778 | Prisoner to the Mordesh | 12 | 35.3 |
| 133 | 6652 | Planned Fallout | 12 | 36.0 |
| 134 | 6806 | Quarantine Enforcement | 12 | 168.9 |
| 135 | 6653 | The Antidote | 12 | 53.2 |
| 136 | 6737 | An Act of Aggression | 12 | 136.0 |
| 137 | 6664 | The Infamous Corrigan Doon | 12 | 0.6 |
| 138 | 9067 | Conservation in the Basin | 12 | 0.6 |
| 139 | 5924 | A Shocking Solution | 12 | 152.9 |
| 140 | 5881 | Conservation Efforts | 12 | 12.4 |
| 141 | 5911 | Lost Mammodin | 12 | 5.2 |
| 142 | 5914 | Delivering the Bad News | 12 | 13.8 |
| 143 | 5915 | Poacher Hunt | 12 | 2.8 |
| 144 | 5921 | Hunters Become Hunted | 12 | 130.0 |
| 145 | 5922 | What Must Be Done | 12 | 13.0 |
| 146 | 6052 | Up in Flames | 12 | 36.3 |
| 147 | 3622 | A Grave Threat | 13 | 0.9 |
| 148 | 5883 | Honor the Dead | 13 | 11.1 |
| 149 | 5925 | A Meeting in Darkness | 13 | 5.0 |
| 150 | 5926 | Righteous Fury | 13 | 326.1 |
| 151 | 5927 | A Violent End | 13 | 45.5 |
| 152 | 3655 | Collecting Bones | 13 | 77.2 |
| 153 | 3651 | Stick It to Them! | 13 | 218.4 |
| 154 | 5917 | Getting the Band Back Together | 13 | 44.0 |
| 155 | 5972 | Find Lady Zin | 13 | 20.0 |
| 156 | 5918 | Eldan Decryption | 13 | 64.6 |
| 157 | 5919 | Hostile Acquisitions | 13 | 147.6 |
| 158 | 5941 | No Good Deed... | 13 | 19.7 |
| 159 | 10125 | Expedition: Outpost M-13 | 13 | 41.8 |
| 160 | 5952 | Lost to the Tar Pits | 13 | 19.7 |
| 161 | 9129 | The Leg Bone of Shala-Boog | 13 | 42.8 |
| 162 | 9092 | Stormseeker Tech-Tome | 13 | 42.2 |
| 163 | 8785 | Undermining Operation | 14 | 560.0 |
| 164 | 5988 | Swallowed Supplies | 13 | 2672.0 |
| 165 | 3751 | Citizen Concerns | 14 | 380.7 |
| 166 | 5630 | Gruesome Secrets | 14 | 39.8 |

## Quests not completed

| Quest | Title | Level | Last state |
|---|---|---|---|
| 6587 | All In Good Faith | 7 | accepted |
| 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | accepted |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | accepted |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | accepted |
| 6894 | All Hail the Queen [GROUP 2+] | 9 | accepted |
| 5765 | WANTED: The Hillscourge Horror [GROUP 2+] | 10 | accepted |
| 6882 | Blinding Light | 11 | accepted |
| 8832 | WANTED: Larallen Sentinel [GROUP 2+] | 11 | accepted |
| 6612 | Sobering Up | 12 | accepted |
| 5937 | WANTED: Razorhorn [GROUP 2+]  | 12 | accepted |
| 8858 | The Leviathan [GROUP 2+] | 13 | accepted |
| 10533 |  |  | achieved |
| 10524 |  |  | achieved |
| 10521 |  |  | achieved |
| 10532 |  |  | achieved |

## Blockers

- **teleport_failed** ×1: no ServerChangeWorld or ServerLoadingScreen for world 22 {-2551.178, -800.9694, -3751.019}; server said [""]

- **objective_stuck** ×1 (quest 8830 (WANTED: Unbound Hydroguard [GROUP 2+]), objective 15859): kill [47026]; objective text: "Kill the $(creature=47026)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 5474 (WANTED: Chompy the Devourer [GROUP 2+]), objective 8080): activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6794 (The Sunken Temple [GROUP 2+]), objective 11509): activate []; objective text: nil; progress 0/9 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6794 (The Sunken Temple [GROUP 2+]), objective 18471): location [{22, {-2649.158936, -858.141602, -3147.411133}}]; objective text: "Return to the main room"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6894 (All Hail the Queen [GROUP 2+]), objective 12590): kill [32491]; objective text: "Kill the $(creature=32491)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 5765 (WANTED: The Hillscourge Horror [GROUP 2+]), objective 8619): kill [25302]; objective text: "Kill the $(creature=25302)"; progress 0/1 after 3 attempts (0 s last)

- **unsupported_objective** ×1 (quest 6882 (Blinding Light), objective 12845): {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last)

- **objective_stuck** ×1 (quest 8832 (WANTED: Larallen Sentinel [GROUP 2+]), objective 15861): kill [47027]; objective text: "Kill the $(creature=47027)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6612 (Sobering Up), objective 10245): buy [{31335, 13, 17861}]; objective text: "Buy a bottle of Oxian Oil"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 6612 (Sobering Up), objective 10247): activate [30265]; objective text: "Mix the ingredients in the Mix-O-Matic"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 5937 (WANTED: Razorhorn [GROUP 2+] ), objective 8969): kill [26099]; objective text: "Kill $(creature=26099)"; progress 0/1 after 3 attempts (0 s last)

- **action_set_refused** ×6: ClientRequestActionSetChanges refused (result 0x1B): las [18309, 37968, 38017, 18359, 19778, 37245, 39339, 18578] tiers %{18309 => 2} amps ~c"$"
    > [Ability] Day1395: changes refused: :player_is_dead

- **objective_stuck** ×1 (quest 5988 (Swallowed Supplies), objective 9084): kill [12347, 61591, 61542]; objective text: "Collect $(vitem=51) from $m(creature=12347)"; progress 5/8 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 8858 (The Leviathan [GROUP 2+]), objective 15910): kill [30999]; objective text: "Kill the $(creature=30999)"; progress 0/1 after 3 attempts (0 s last)

- **teleport_failed** ×1: no ServerChangeWorld or ServerLoadingScreen for world 22 {-2824.5244925547086, -1175.211, -2717.535308295955}; server said [""]

- **teleport_failed** ×1: no ServerChangeWorld or ServerLoadingScreen for world 22 {-2056.66333, -658.265137, -2824.751709}; server said [""]

- **teleport_failed** ×2: no ServerChangeWorld or ServerLoadingScreen for world 22 {-2377.02002, -910.340332, -1751.70874}; server said [""]

## Notes

- created Day1395 (character 1) from CharacterCreation 487; ServerCharacterCreate world 3460
- [6 s, level 1] the New Player Experience: the awakening cinematic answered
- [243 s, level 1] fight timeout: creature 73473 "Virtual Elite Exile" L9 hp 1632/1632 -> 612/1632 after 60 s, 150 casts; we 607/800; distance 2; ai :combat, faction 171, flags nil, shield nil
- [663 s, level 4] action set: [18309, 37968, 38017, 18359], tiers %{}, AMPs []
- [726 s, level 4] fight futile: creature 28883 "Eldan Defender" L5 hp 725/725 -> 627/725 after 12 s, 29 casts; we 994/1490; distance 3; ai :combat, faction 893, flags nil, shield nil
- [797 s, level 4] door: The Elder Vault: in (wl19336-wl20473:in) from {-1767, -1047, -6025} towards {-2700, -1326, -5990}
- [806 s, level 4] door: The Elder Vault: in (wl19336-wl20473:in) from {-1932, -1061, -5892} towards {-2700, -1326, -5989}
- [859 s, level 4] fight died: creature 26620 "Skeech Hag" L5 hp 1039/1039 -> 854/1039 after 4 s, 9 casts; we 0/1490; distance 2; ai :combat, faction 1399, flags nil, shield nil
- [899 s, level 4] fight died: creature 26049 "Skeech Shaman" L5 hp 844/844 -> 184/844 after 15 s, 33 casts; we 0/1490; distance 2; ai :combat, faction 1399, flags nil, shield nil
- [958 s, level 4] fight died: creature 26620 "Skeech Hag" L5 hp 1039/1039 -> 248/1039 after 17 s, 40 casts; we 0/1490; distance 2; ai :combat, faction 1399, flags nil, shield nil
- [958 s, level 4] avoiding creature 26620 "Skeech Hag" (L5, 1039 health): it has killed us twice
- [1028 s, level 4] repair at "Supplier Tento": :server_repair_completed 
- [1053 s, level 4] door: The Elder Vault: out (wl19336-wl20473:out) from {-2707, -1326, -5986} towards {-2325, -976, -5115}
- [1056 s, level 4] door: The Elder Vault: out (wl19336-wl20473:out) from {-3215, -955, -6101} towards {-2374, -974, -5153}
- [1184 s, level 4] fight futile: creature 25990 "Exile Trooper" L6 hp 884/884 -> 813/884 after 10 s, 24 casts; we 782/1490; distance 0; ai :combat, faction 171, flags nil, shield nil
- [1409 s, level 4] fight died: creature 25992 "Exile Warbot" L6 hp 1139/1139 -> 1139/1139 after 0 s, 1 casts; we 0/1490; distance 3; ai :idle, faction 171, flags nil, shield nil
- [1485 s, level 4] public event 163 (The Iron Sentry (Levian Bay, Greyshore)): finished after 77 s
- [1485 s, level 5] action set: [18309, 37968, 38017, 18359, 19778], tiers %{}, AMPs []
- [1485 s, level 5] door: The Elder Vault: in (wl19336-wl20473:in) from {-2434, -972, -4913} towards {-2710, -1326, -5983}
- [1487 s, level 5] 6602 "First Impressions" is turned in in world 22
- [1539 s, level 5] holdout at {-3614, -981, -6242} ended: PlayerPathSoldierResult 9 after 4 waves, 0 participant deaths
- [1613 s, level 5] holdout at {-1711, -1053, -6055} ended: PlayerPathSoldierResult 9 after 4 waves, 0 participant deaths
- [1765 s, level 5] holdout at {-2504, -997, -5054} ended: PlayerPathSoldierResult 9 after 4 waves, 0 participant deaths
- [1765 s, level 5] moving on to world 22 at level 5
- [2253 s, level 7] action set: [18309, 37968, 38017, 18359, 19778, 37245], tiers %{}, AMPs []
- [2330 s, level 7] fight died: creature 10108 "Yihwa" L7 hp 6629/6629 -> 1297/6629 after 40 s, 79 casts; we 0/2360; distance 3; ai :combat, faction 619, flags nil, shield nil
- [2400 s, level 7] fight died: creature 10108 "Yihwa" L7 hp 6629/6629 -> 1139/6629 after 46 s, 90 casts; we 0/2360; distance 0; ai :combat, faction 619, flags nil, shield nil
- [2400 s, level 7] avoiding creature 10108 "Yihwa" (L7, 6629 health): it has killed us twice
- [2625 s, level 8] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-5605, -979, -635} towards {-2997, -816, -3469}
- [3054 s, level 8] fight died: creature 47026 "Unbound Hydroguard" L8 hp 8330/8330 -> 1705/8330 after 45 s, 88 casts; we 0/2560; distance 0; ai :combat, faction 218, flags nil, shield nil
- [3131 s, level 8] fight died: creature 47026 "Unbound Hydroguard" L8 hp 8330/8330 -> 2210/8330 after 45 s, 88 casts; we 0/2560; distance 0; ai :combat, faction 218, flags nil, shield nil
- [3131 s, level 8] avoiding creature 47026 "Unbound Hydroguard" (L8, 8330 health): it has killed us twice
- [3177 s, level 8] repair at "Radiant Quartermaster": :server_generic_error 11
- [3283 s, level 8] repair at "Merchant Drokari": :server_repair_completed 
- [3523 s, level 9] action set: [18309, 37968, 38017, 18359, 19778, 37245, 39339], tiers %{}, AMPs []
- [3592 s, level 9] fight died: creature 23428 "Chompy the Devourer" L8 hp 8090/8090 -> 2344/8090 after 35 s, 45 casts; we 0/2760; distance 3; ai :combat, faction 574, flags nil, shield nil
- [3692 s, level 9] fight died: creature 23428 "Chompy the Devourer" L8 hp 8090/8090 -> 1556/8090 after 37 s, 56 casts; we 0/2760; distance 3; ai :combat, faction 574, flags nil, shield nil
- [3692 s, level 9] avoiding creature 23428 "Chompy the Devourer" (L8, 8090 health): it has killed us twice
- [3774 s, level 9] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5059, -966, -1930} towards {-5025, -1209, -1791}
- [3777 s, level 9] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-2979, -813, -3684} towards {-4990, -1209, -1775}
- [4004 s, level 9] door: Exo-Lab 78: in (wl18762-wl20521:in) from {-5328, -967, -1701} towards {-5379, -1084, -1874}
- [4555 s, level 9] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5036, -1005, -2009} towards {-5025, -1209, -1791}
- [4557 s, level 9] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-5025, -1209, -1791} towards {-5034, -1005, -2009}
- [4559 s, level 9] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5032, -1006, -2010} towards {-5012, -1200, -1963}
- [4745 s, level 10] action set: [18309, 37968, 38017, 18359, 19778, 37245, 39339, 18578], tiers %{18309 => 2}, AMPs [16, 17, 18, 23, 24, 25, 27]
- [4822 s, level 10] repair at "Merchant Mizz": :server_repair_completed 
- [4831 s, level 10] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-4990, -1209, -1771} towards {-5029, -1006, -2008}
- [4832 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5029, -1006, -2008} towards {-5026, -1209, -1794}
- [4864 s, level 10] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-5019, -1209, -1789} towards {-5034, -1005, -2009}
- [4866 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5034, -1005, -2009} towards {-4966, -1209, -1754}
- [4870 s, level 10] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-4831, -1201, -1770} towards {-5032, -1005, -2010}
- [4873 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5032, -1005, -2010} towards {-4853, -1201, -1854}
- [4880 s, level 10] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-4828, -1200, -1828} towards {-5032, -1005, -2010}
- [5627 s, level 11] action set: [18309, 37968, 38017, 18359, 19778, 37245, 39339, 18578], tiers %{18309 => 2}, AMPs [16, 17, 18, 23, 24, 25, 27, 28]
- [5667 s, level 11] fight died: creature 32491 "Webwood Queen" L10 hp 10085/10085 -> 3990/10085 after 28 s, 44 casts; we 0/3160; distance 3; ai :combat, faction 1041, flags nil, shield nil
- [5725 s, level 11] fight died: creature 32491 "Webwood Queen" L10 hp 10085/10085 -> 4868/10085 after 33 s, 48 casts; we 0/3160; distance 2; ai :combat, faction 1041, flags nil, shield nil
- [5725 s, level 11] avoiding creature 32491 "Webwood Queen" (L10, 10085 health): it has killed us twice
- [5848 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3008, -778, -2957} towards {-3103, -791, -2983}
- [6000 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3150, -777, -2996} towards {-3068, -804, -3073}
- [6027 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3099, -887, -3151} towards {-2946, -766, -2838}
- [6033 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3094, -890, -3170} towards {-3140, -787, -3001}
- [6051 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3270, -762, -2982} towards {-2947, -766, -2837}
- [6053 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2947, -766, -2837} towards {-3315, -760, -2997}
- [6127 s, level 11] fight died: creature 32957 "Shattercrag the Broken" L11 hp 2852/2852 -> 650/2852 after 51 s, 78 casts; we 0/3160; distance 3; ai :combat, faction 1067, flags nil, shield nil
- [6218 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3367, -753, -2964} towards {-2947, -766, -2836}
- [6221 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2950, -766, -2828} towards {-3224, -755, -2849}
- [6227 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3230, -763, -2956} towards {-3331, -745, -2906}
- [6231 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3392, -740, -2872} towards {-2954, -766, -2825}
- [6234 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2954, -766, -2825} towards {-3453, -743, -2951}
- [6263 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3453, -743, -2951} towards {-3031, -768, -2873}
- [6349 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3000, -778, -2952} towards {-3096, -797, -3003}
- [6497 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3099, -797, -3004} towards {-2953, -766, -2827}
- [6503 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [6508 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [6509 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [6510 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [6512 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [6516 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [6521 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [6522 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [6523 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [6525 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [6529 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [6534 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [6535 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [6536 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [6538 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [6542 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-2939, -766, -2830}
- [6555 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2993, -771, -2915} towards {-3062, -801, -3013}
- [6567 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2936, -767, -2837} towards {-2913, -815, -3047}
- [6967 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2951, -765, -2828} towards {-2913, -815, -3047}
- [7023 s, level 11] fight died: creature 25302 "Hillscourge Horror" L10 hp 13099/13099 -> 6153/13099 after 50 s, 72 casts; we 0/3160; distance 2; ai :combat, faction 887, flags nil, shield nil
- [7023 s, level 11] repair at "Vendor Kamo": :server_repair_completed 
- [7024 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-5256, -922, -1999} towards {-2822, -792, -3009}
- [7091 s, level 11] fight died: creature 25302 "Hillscourge Horror" L10 hp 13099/13099 -> 8397/13099 after 39 s, 58 casts; we 0/3160; distance 3; ai :combat, faction 887, flags nil, shield nil
- [7091 s, level 11] avoiding creature 25302 "Hillscourge Horror" (L10, 13099 health): it has killed us twice
- [7190 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-4629, -942, -1088} towards {-2822, -792, -3009}
- [7300 s, level 11] fight futile: creature 24146 "Wildwood Protector" L12 hp 2960/2960 -> 1465/2960 after 23 s, 36 casts; we 1594/3160; distance 0; ai :combat, faction 615, flags nil, shield nil
- [7366 s, level 11] fight died: creature 24146 "Wildwood Protector" L12 hp 2960/2960 -> 836/2960 after 39 s, 59 casts; we 0/3160; distance 0; ai :combat, faction 615, flags nil, shield nil
- [7367 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-4557, -932, -1040} towards {-2822, -792, -3009}
- [7443 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-4553, -931, -1012} towards {-2822, -792, -3009}
- [7690 s, level 11] fight futile: creature 24146 "Wildwood Protector" L11 hp 2586/2586 -> 767/2586 after 36 s, 55 casts; we 1623/3360; distance 0; ai :combat, faction 615, flags nil, shield nil
- [7768 s, level 12] action set: [18309, 37968, 38017, 18359, 19778, 37245, 39339, 18578], tiers %{18309 => 2}, AMPs [16, 17, 18, 23, 24, 25, 27, 28, 29]
- [7909 s, level 12] repair at "Merchant Tillius": :server_repair_completed 
- [8116 s, level 12] fight futile: creature 32521 "AH47 Augmentor" L11 hp 2688/2688 -> 1161/2688 after 36 s, 55 casts; we 79/3360; distance 0; ai :combat, faction 1066, flags nil, shield nil
- [8118 s, level 12] fight died: creature 32521 "AH47 Augmentor" L11 hp 1161/2688 -> 1069/2688 after 0 s, 1 casts; we 0/3360; distance 2; ai :combat, faction 1066, flags nil, shield nil
- [8733 s, level 12] fight died: creature 47027 "Larallen Sentinel" L11 hp 12191/12191 -> 6177/12191 after 43 s, 64 casts; we 0/3360; distance 2; ai :combat, faction 218, flags nil, shield nil
- [8734 s, level 12] repair at "Excavation General Goods Vendor": :server_repair_completed 
- [8807 s, level 12] fight died: creature 47027 "Larallen Sentinel" L11 hp 12191/12191 -> 4758/12191 after 45 s, 75 casts; we 0/3360; distance 3; ai :combat, faction 218, flags nil, shield nil
- [8807 s, level 12] avoiding creature 47027 "Larallen Sentinel" (L11, 12191 health): it has killed us twice
- [9556 s, level 13] action set: [18309, 37968, 38017, 18359, 19778, 37245, 39339, 18578], tiers %{18309 => 2}, AMPs [16, 17, 18, 23, 24, 25, 27, 28, 29, 35]
- [9959 s, level 13] bought item 17861 from "Vern Virius" for quest 6612
- [9961 s, level 13] bought item 17861 from "Vern Virius" for quest 6612
- [9962 s, level 13] bought item 17861 from "Vern Virius" for quest 6612
- [10338 s, level 13] fight died: creature 26099 "Razorhorn" L12 hp 17577/17577 -> 13457/17577 after 30 s, 45 casts; we 0/3560; distance 0; ai :combat, faction 348, flags nil, shield nil
- [10339 s, level 13] repair at "Merchant Sozobi": :server_repair_completed 
- [10410 s, level 13] fight died: creature 26099 "Razorhorn" L12 hp 17577/17577 -> 12340/17577 after 42 s, 63 casts; we 0/3560; distance 3; ai :combat, faction 348, flags nil, shield nil
- [10410 s, level 13] avoiding creature 26099 "Razorhorn" (L12, 17577 health): it has killed us twice
- [11555 s, level 14] door: Exo-Lab A37: out (wl19426-wl20523:out) from {-5285, -954, 205} towards {-5037, -979, 41}
- [11560 s, level 14] fight died: creature 26194 "A37 Augmentor" L13 hp 3637/3637 -> 2585/3637 after 3 s, 3 casts; we 0/3760; distance 3; ai :combat, faction 1066, flags nil, shield nil
- [11587 s, level 14] repair at "Merchant Vekar": :server_repair_completed 
- [11700 s, level 14] door: Exo-Lab A37: out (wl19426-wl20523:out) from {-5285, -954, 205} towards {-5042, -977, -31}
- [11807 s, level 14] fight died: creature 12347 "Oozing Sludgeon" L13 hp 4462/4462 -> 963/4462 after 14 s, 20 casts; we 0/3760; distance 0; ai :combat, faction 845, flags nil, shield nil
- [11918 s, level 14] door: Exo-Lab A37: out (wl19426-wl20523:out) from {-5285, -954, 205} towards {-5042, -977, -31}
- [11933 s, level 14] fight died: creature 12347 "Oozing Sludgeon" L13 hp 4462/4462 -> 1360/4462 after 14 s, 20 casts; we 0/3760; distance 2; ai :combat, faction 845, flags nil, shield nil
- [11933 s, level 14] avoiding creature 12347 "Oozing Sludgeon" (L13, 4462 health): it has killed us twice
- [12026 s, level 14] door: Exo-Lab A37: out (wl19426-wl20523:out) from {-5285, -954, 205} towards {-5043, -981, 85}
- [12160 s, level 14] door: Exo-Lab A37: out (wl19426-wl20523:out) from {-5285, -954, 205} towards {-5053, -981, 128}
- [12170 s, level 14] fight died: creature 61542 "Putrid Oozing Sludgeon" L13 hp 5567/5567 -> 3589/5567 after 9 s, 13 casts; we 0/3760; distance 2; ai :combat, faction 845, flags nil, shield nil
- [12263 s, level 14] door: Exo-Lab A37: out (wl19426-wl20523:out) from {-5285, -954, 205} towards {-5043, -981, 85}
- [12396 s, level 14] door: Exo-Lab A37: out (wl19426-wl20523:out) from {-5285, -954, 205} towards {-5053, -981, 128}
- [12404 s, level 14] fight died: creature 61542 "Putrid Oozing Sludgeon" L13 hp 5567/5567 -> 3910/5567 after 6 s, 9 casts; we 0/3760; distance 2; ai :combat, faction 845, flags nil, shield nil
- [12404 s, level 14] avoiding creature 61542 "Putrid Oozing Sludgeon" (L13, 5567 health): it has killed us twice
- [12405 s, level 14] repair at "Merchant Vekar": :server_repair_completed 
- [12497 s, level 14] door: Exo-Lab A37: out (wl19426-wl20523:out) from {-5285, -954, 205} towards {-5043, -981, 85}
- [12644 s, level 14] fight died: creature 61591 "Viscous Oozing Sludgeon" L12 hp 4687/4687 -> 1065/4687 after 14 s, 20 casts; we 0/3760; distance 0; ai :combat, faction 845, flags nil, shield nil
- [12780 s, level 14] fight died: creature 61591 "Viscous Oozing Sludgeon" L12 hp 4687/4687 -> 3628/4687 after 3 s, 3 casts; we 0/3760; distance 2; ai :combat, faction 845, flags nil, shield nil
- [12780 s, level 14] avoiding creature 61591 "Viscous Oozing Sludgeon" (L12, 4687 health): it has killed us twice
- [13155 s, level 14] fight died: creature 61591 "Viscous Oozing Sludgeon" L13 hp 5567/5567 -> 3565/5567 after 9 s, 13 casts; we 0/3760; distance 2; ai :combat, faction 845, flags nil, shield nil
- [13155 s, level 14] avoiding creature 61591 "Viscous Oozing Sludgeon" (L13, 5567 health): it has killed us twice
- [13156 s, level 14] repair at "Merchant Vekar": :server_repair_completed 
- [13183 s, level 14] fight died: creature 30999 "Scaleborn Leviathan" L13 hp 4448/4448 -> 3915/4448 after 7 s, 15 casts; we 0/3760; distance 2; ai :combat, faction 340, flags nil, shield nil
- [13296 s, level 14] fight died: creature 30999 "Scaleborn Leviathan" L13 hp 4448/4448 -> 127/4448 after 19 s, 30 casts; we 0/3760; distance 2; ai :combat, faction 340, flags nil, shield nil
- [13296 s, level 14] avoiding creature 30999 "Scaleborn Leviathan" (L13, 4448 health): it has killed us twice
- [13434 s, level 14] fight died: creature 61591 "Viscous Oozing Sludgeon" L13 hp 5567/5567 -> 2203/5567 after 14 s, 21 casts; we 0/3760; distance 2; ai :combat, faction 845, flags nil, shield nil
- [13434 s, level 14] avoiding creature 61591 "Viscous Oozing Sludgeon" (L13, 5567 health): it has killed us twice
- [13493 s, level 14] fight died: creature 61591 "Viscous Oozing Sludgeon" L13 hp 5567/5567 -> 2714/5567 after 11 s, 17 casts; we 0/3760; distance 3; ai :combat, faction 845, flags nil, shield nil
- [13493 s, level 14] avoiding creature 61591 "Viscous Oozing Sludgeon" (L13, 5567 health): it has killed us twice
- [13494 s, level 14] repair at "Merchant Vekar": :server_repair_completed 
- [13996 s, level 14] fight died: creature 61591 "Viscous Oozing Sludgeon" L13 hp 5567/5567 -> 359/5567 after 29 s, 46 casts; we 0/3760; distance 2; ai :combat, faction 845, flags nil, shield nil
- [13996 s, level 14] avoiding creature 61591 "Viscous Oozing Sludgeon" (L13, 5567 health): it has killed us twice
- [14054 s, level 14] avoiding creature 61591 "Viscous Oozing Sludgeon" (L13, 5567 health): it has killed us twice
- [14108 s, level 14] avoiding creature 61591 "Viscous Oozing Sludgeon" (L13, 5567 health): it has killed us twice
- [14109 s, level 14] repair at "Merchant Vekar": :server_repair_completed 
- [14401 s, level 14] time budget (14400 s) spent at level 14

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
