# Day one: medic (Dominion), strict mode - 4h

An automated headless client created a fresh Dominion Mechari Medic (veteran start) and levelled
against the strict ruleset. The Dominion medic reached 15/15 in 92 minutes - the fastest
Dominion run of the wave. (The Exile medic pair-mate also reached 15/15, in 91 minutes with
196 quests and 16 blockers; its report file was overwritten by this run before collection,
so only this Dominion report carries the full detail.)

| | |
|---|---|
| Commit | 514d61e1 |
| Class / Race | Medic / Mechari (Dominion, veteran start) |
| Start | world 426 (Northern Wilds) at level 3 |
| Result | reached_target - level 15/15 in 5541.9 s (92.4 min) |
| Quests | 179 completed, 14 accepted but not completed |
| Deaths | 24 |
| Reproduce | `DAY_ONE_CLASSES=medic DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one` |


- Result: **reached_target**; reached level **15** (target 15)
- Runtime: 5541.9 s (92.4 min)
- Character: %{id: 1, level: 15, class: 4, deaths: 24, faction: 166, world: 22}
- Quests completed: 179; accepted but not completed: 14
- Blockers: 22 distinct (24 occurrences)
- Counters: action_set_in_combat 1, action_set_updates 9, activations 449, amps_taken 11, bags_full 322, cast_refused_0x33 387, cast_refused_0xF 11, casts 3465, client_packets_received 274834, combat_log_entries 11974, csi_answered 80, deaths 24, doors 52, equipped_upgrades 2, events_not_started 1, fight_seconds 2610, fight_secs_killed 2610, fights_killed 364, heals_cast 48, holdouts_ended 3, junk_deleted 16, kills 364, loot_granted 826, loot_offered 827, objective_attempts 390, path_missions_tried 3, purchases 1, quest_abilities_granted 5, quest_abilities_removed 4, quest_ability_casts 18, quests_completed 179, repairs 3, rest_heals 178, retreats 6, server_warnings_by_tag %{"Ability" => 1}, spells_started 18863, teleports 70, time_combat_s 2791, time_dialog_s 119, time_housekeeping_s 9, time_loot_s 320, time_overhead_s 203, time_pump_s 5332, time_recover_s 892, time_side_s 27, time_stuck_s 184, time_travel_s 405, time_using_s 775, vacuums 361, xp_kill 31729, xp_kill_events 396, xp_other 456, xp_quest 67778, xp_rest_bonus 0, zone_changes 384

## Levels

| Level | At (s) |
|---|---|
| 3 | 4.2 |
| 4 | 159.9 |
| 5 | 698.6 |
| 6 | 1035.4 |
| 7 | 1202.0 |
| 8 | 1410.8 |
| 9 | 1779.5 |
| 10 | 2335.4 |
| 11 | 2790.6 |
| 12 | 3409.9 |
| 13 | 4026.7 |
| 14 | 4882.3 |
| 15 | 5541.4 |

## Worlds

- world 1387 at 4.2 s (level 3)
- world 1387 at 6.0 s (level 3)
- world 22 at 840.6 s (level 5)

## Quests completed

| # | Quest | Title | Level | Time (s) |
|---|---|---|---|---|
| 1 | 6780 | Lighting the Way | 3 | 50.6 |
| 2 | 5856 | Find Artemis Zin | 3 | 54.8 |
| 3 | 5857 | Eldan Insecurity | 3 | 28.9 |
| 4 | 5867 | Rerouting Power | 3 | 4.2 |
| 5 | 5868 | Enter the Station | 3 | 5.4 |
| 6 | 6789 | Introduction to the Caretaker | 3 | 0.8 |
| 7 | 6142 | What Is Dead May Never Spy | 3 | 0.7 |
| 8 | 6171 | Stand and Deliver | 3 | 0.7 |
| 9 | 8963 | Eldan Transmitter  | 3 | 0.6 |
| 10 | 10140 | The Cube of Knowledge | 3 | 0.6 |
| 11 | 5858 | Eldan Excavation | 3 | 9.3 |
| 12 | 8967 | The Wealthy Bones | 3 | 0.6 |
| 13 | 5859 | Seizing Control | 4 | 33.6 |
| 14 | 5860 | Automated Repairs | 4 | 24.5 |
| 15 | 5959 | The Key to Power | 4 | 71.3 |
| 16 | 5861 | Unlocking Knowledge | 4 | 0.6 |
| 17 | 8826 | The Elder Cube | 4 | 1.4 |
| 18 | 5960 | Skeech Incursion  | 4 | 208.5 |
| 19 | 5865 | Lost in the Fog | 5 | 34.6 |
| 20 | 5864 | Unwelcome Guests | 5 | 127.0 |
| 21 | 8964 | Girrok Ate My Status Report | 5 | 0.6 |
| 22 | 5866 | A Daring Escape | 5 | 15.5 |
| 23 | 6602 | First Impressions | 6 | 123.0 |
| 24 | 9165 | The Amenities of Lightreach | 5 | 11.1 |
| 25 | 6607 | Heightened Security | 6 | 65.9 |
| 26 | 6608 | Building Up the Mission | 6 | 114.2 |
| 27 | 6609 | Mysteries from the Lake | 6 | 2.8 |
| 28 | 6603 | Lightreach Mission | 6 | 186.1 |
| 29 | 6604 | Vigilance | 6 | 7.6 |
| 30 | 6605 | Against All Odds | 6 | 4.3 |
| 31 | 6606 | Recognition of Faith | 6 | 3.5 |
| 32 | 6610 | Glitterfur Assistance | 6 | 68.1 |
| 33 | 6611 | Hunter and Shiny Gatherer | 6 | 8.0 |
| 34 | 6785 | Boon of Hydris | 6 | 2.5 |
| 35 | 9453 | Venture into Deradune! | 6 | 1.2 |
| 36 | 3165 | Bloodrush | 6 | 45.1 |
| 37 | 3167 | Scent of Blood | 6 | 14.5 |
| 38 | 3170 | Blood for Blood | 6 | 5.6 |
| 39 | 9875 | Bloodfire Village Amenities | 6 | 6.3 |
| 40 | 3395 | A Skull Without a Home | 6 | 0.6 |
| 41 | 3320 | The Bloodfeast | 6 | 1.8 |
| 42 | 5796 | Enhanced Interrogation | 6 | 1.8 |
| 43 | 5600 | The Watchers of Deradune | 6 | 2.1 |
| 44 | 10126 | Expedition: They Came from Fragment Zero! | 6 | 1.4 |
| 45 | 3295 | Survival of the Fittest | 6 | 2.1 |
| 46 | 5420 | Fights of Passage | 6 | 1.8 |
| 47 | 3177 | Garr Wrestler | 6 | 80.4 |
| 48 | 3297 | Eaten! | 7 | 2.8 |
| 49 | 3316 | Blasphemous Moodies | 7 | 1.0 |
| 50 | 3302 | Mojo Moodies | 7 | 78.7 |
| 51 | 3304 | Tamolo's Necromojo | 7 | 12.4 |
| 52 | 5799 | The Staff and the Shaman | 7 | 1.1 |
| 53 | 5444 | Explosive Mammodin | 7 | 12.0 |
| 54 | 3179 | Totem Raider | 7 | 9.1 |
| 55 | 6334 | Surface-to-Air | 7 | 4.0 |
| 56 | 6485 | Unstable Accelerite | 7 | 5.6 |
| 57 | 6593 | Spirits To Tend | 7 | 7.3 |
| 58 | 6592 | Mouths To Feed  | 7 | 48.3 |
| 59 | 6594 | Hearts To Grow | 7 | 7.1 |
| 60 | 6779 | No Refunds | 7 | 2.9 |
| 61 | 6601 | Veggie Launcher | 7 | 5.8 |
| 62 | 6807 | Before the Storm | 7 | 0.7 |
| 63 | 6600 | The Weight of Victory | 7 | 0.6 |
| 64 | 6584 | Tracking Mistclaw | 8 | 9.6 |
| 65 | 6582 | Dangerous Highlands | 8 | 143.1 |
| 66 | 6583 | The Tooth that Bites Last  | 8 | 12.3 |
| 67 | 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | 54.0 |
| 68 | 6599 | Shrine of the Masters | 8 | 0.6 |
| 69 | 6581 | Better Than This | 8 | 10.4 |
| 70 | 5501 | Dark Moodie Magic | 8 | 2.0 |
| 71 | 3369 | Clanlord Makaza | 8 | 0.6 |
| 72 | 5943 | Scout Jagged Rock | 8 | 1.0 |
| 73 | 5606 | Soften Them Up | 8 | 69.4 |
| 74 | 5607 | Capture the Mercenary | 8 | 4.3 |
| 75 | 5608 | What's Mine is Mine | 8 | 32.4 |
| 76 | 3163 | A Captive Audience | 8 | 2.7 |
| 77 | 3347 | Arrival of the Luminai | 8 | 0.8 |
| 78 | 3162 | Communications Blackout | 8 | 3.3 |
| 79 | 3507 | Chua Troubles | 9 | 1.2 |
| 80 | 5692 | Terminite Containment | 9 | 0.9 |
| 81 | 5714 | Turn Up the Heat | 9 | 152.3 |
| 82 | 5758 | Mitey Infestation | 9 | 128.5 |
| 83 | 5752 | Breaking Eggs | 9 | 7.9 |
| 84 | 5751 | Venom Sacs | 9 | 95.3 |
| 85 | 5697 | When the Gooing Gets Tough | 9 | 16.7 |
| 86 | 5693 | Into the Lab Below | 9 | 3.2 |
| 87 | 5698 | Terminite Tissue Trial | 9 | 112.6 |
| 88 | 5625 | Small Modifications | 9 | 70.6 |
| 89 | 5626 | The Carnivorizor | 9 | 30.9 |
| 90 | 5627 | Rogue Razortails | 9 | 4.3 |
| 91 | 5628 | Huge Success! | 9 | 9.8 |
| 92 | 7016 |  | 9 | 1.2 |
| 93 | 6598 | A Bad Snog | 9 | 153.9 |
| 94 | 6887 | Out For Lunch | 9 | 9.0 |
| 95 | 6888 | Kill Them All... for Science | 9 | 158.9 |
| 96 | 6891 | Bug Zapper | 9 | 3.1 |
| 97 | 6892 | Pincer Business | 9 | 2.5 |
| 98 | 6889 | Better, Faster, Stronger | 9 | 4.2 |
| 99 | 6894 | All Hail the Queen [GROUP 2+] | 9 | 20.6 |
| 100 | 6597 | Raving Ravenok | 9 | 9.3 |
| 101 | 6890 | Lost In The Woods | 9 | 4.8 |
| 102 | 6908 | Exciting Discoveries | 10 | 1.0 |
| 103 | 6910 | The Datacube Tells All | 10 | 84.1 |
| 104 | 6911 | Creepy Origins | 10 | 7.4 |
| 105 | 6912 | Lost in Translation | 10 | 29.2 |
| 106 | 6913 | Seeing is Believing | 10 | 20.7 |
| 107 | 6916 | Ultrasonic Barriers | 10 | 12.2 |
| 108 | 6914 | Security Protocol | 10 | 74.7 |
| 109 | 6917 | Power It Up | 10 | 9.6 |
| 110 | 9764 | [Dungeon] Protogames Preparations | 10 | 0.6 |
| 111 | 5509 | Hearts and Minds and Wings | 10 | 1.3 |
| 112 | 5510 | Diplomatic Preparations | 10 | 81.8 |
| 113 | 5511 | Hostile Negotiations | 10 | 3.6 |
| 114 | 5512 | Rescue the Emissaries | 10 | 0.8 |
| 115 | 5517 | Autarka's Response | 10 | 125.4 |
| 116 | 5519 | Picking up the Pieces  | 10 | 5.4 |
| 117 | 5513 | Challenge the Strongest | 10 | 37.1 |
| 118 | 5514 | Innovative Methods | 10 | 11.3 |
| 119 | 5515 | Secrets of the Falkrin | 10 | 7.9 |
| 120 | 5765 | WANTED: The Hillscourge Horror [GROUP 2+] | 10 | 48.2 |
| 121 | 5688 | Zamm in a Jam | 10 | 94.3 |
| 122 | 3509 | An Aurin Infestation | 11 | 26.5 |
| 123 | 5633 | Into the Wild | 11 | 6.8 |
| 124 | 5634 | Wildwood Terraformer | 11 | 68.8 |
| 125 | 5650 | The Guardian of the Grove | 11 | 19.2 |
| 126 | 5521 | Primal Air Energies | 11 | 6.7 |
| 127 | 7047 | Mine Control | 11 | 15.1 |
| 128 | 7031 | Augmentations for Analysis | 11 | 27.4 |
| 129 | 6885 | Language of the Gods | 11 | 11.8 |
| 130 | 6878 | Deciphering the Unknown | 11 | 3.3 |
| 131 | 6879 | Blackout | 11 | 20.6 |
| 132 | 6884 | Keep Them Separated | 11 | 109.8 |
| 133 | 6880 | Fade from Black | 11 | 36.3 |
| 134 | 6881 | An Eerie Eldan Glow | 11 | 26.6 |
| 135 | 8832 | WANTED: Larallen Sentinel [GROUP 2+] | 11 | 60.3 |
| 136 | 6656 | Baiting the Giant | 12 | 10.0 |
| 137 | 6648 | A Vigilant Defense | 12 | 3.4 |
| 138 | 6649 | Into the Woods | 12 | 6.0 |
| 139 | 6650 | Scientific Method | 12 | 108.5 |
| 140 | 6654 | Blown Up with Darkfangs | 12 | 23.3 |
| 141 | 6814 | Delayed Delivery | 12 | 20.2 |
| 142 | 6778 | Prisoner to the Mordesh | 12 | 12.1 |
| 143 | 6652 | Planned Fallout | 12 | 12.3 |
| 144 | 6806 | Quarantine Enforcement | 12 | 79.6 |
| 145 | 6653 | The Antidote | 12 | 11.2 |
| 146 | 6737 | An Act of Aggression | 12 | 45.8 |
| 147 | 6664 | The Infamous Corrigan Doon | 12 | 0.6 |
| 148 | 6612 | Sobering Up | 12 | 8.7 |
| 149 | 6615 | Ravenok Menace | 12 | 63.6 |
| 150 | 6613 | Locating the Crash Site | 12 | 13.9 |
| 151 | 6617 | Identifying the Deceased | 12 | 27.5 |
| 152 | 6644 | Copperworth Village | 12 | 11.6 |
| 153 | 6681 | Rescue at Tideborn Station | 12 | 32.7 |
| 154 | 6734 | Knock Knock | 12 | 8.6 |
| 155 | 6632 | Tall Tales | 12 | 1.0 |
| 156 | 6636 | Ikthian Insights | 12 | 12.7 |
| 157 | 6634 | Unidentified Flying Object | 12 | 3.9 |
| 158 | 6635 | Dead End | 12 | 67.7 |
| 159 | 6616 | Scaring the Scavengers | 12 | 12.0 |
| 160 | 9067 | Conservation in the Basin | 12 | 0.6 |
| 161 | 5924 | A Shocking Solution | 12 | 53.2 |
| 162 | 5881 | Conservation Efforts | 12 | 11.7 |
| 163 | 5911 | Lost Mammodin | 12 | 5.2 |
| 164 | 5914 | Delivering the Bad News | 12 | 13.9 |
| 165 | 5915 | Poacher Hunt | 12 | 2.9 |
| 166 | 5921 | Hunters Become Hunted | 12 | 59.0 |
| 167 | 5922 | What Must Be Done | 12 | 5.9 |
| 168 | 5937 | WANTED: Razorhorn [GROUP 2+]  | 12 | 62.3 |
| 169 | 6052 | Up in Flames | 12 | 7.3 |
| 170 | 3622 | A Grave Threat | 13 | 0.9 |
| 171 | 5883 | Honor the Dead | 13 | 5.1 |
| 172 | 5925 | A Meeting in Darkness | 13 | 7.0 |
| 173 | 5926 | Righteous Fury | 13 | 141.9 |
| 174 | 5927 | A Violent End | 13 | 13.7 |
| 175 | 3655 | Collecting Bones | 13 | 12.1 |
| 176 | 5917 | Getting the Band Back Together | 13 | 5.5 |
| 177 | 5916 | Emergency Support | 13 | 1.6 |
| 178 | 5972 | Find Lady Zin | 13 | 0.8 |
| 179 | 5918 | Eldan Decryption | 13 | 6.2 |

## Quests not completed

| Quest | Title | Level | Last state |
|---|---|---|---|
| 6587 | All In Good Faith | 7 | accepted |
| 3160 | Cornered Prey | 8 | accepted |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | accepted |
| 5694 | Fragments of the Past | 9 | accepted |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | accepted |
| 6893 | Egg-Septional Coordination | 9 | accepted |
| 6915 | Antiquities Below the Soil | 10 | accepted |
| 6918 | Unnatural Selection | 10 | accepted |
| 5632 | Cause and Defect | 10 | accepted |
| 5520 | Demoralize Them | 11 | accepted |
| 3645 |  | 11 | accepted |
| 6882 | Blinding Light | 11 | accepted |
| 6037 | Firewalker SOS | 12 | accepted |
| 3651 | Stick It to Them! | 13 | accepted |

## Blockers

- **path_mission_stuck** ×1: path mission 1261 (type 0, object 183) not completed

- **path_mission_stuck** ×1: path mission 1356 (type 0, object 207) not completed

- **path_mission_stuck** ×1: path mission 1361 (type 0, object 208) not completed

- **objective_stuck** ×1 (quest 6587 (All In Good Faith), objective 11564): activate [30307]; objective text: "Pick up $(creature=30307)"; progress 1/3 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 6587 (All In Good Faith), objective 10271): talk [30224]; objective text: "Deliver $(creature=30307) to the $(creature=30224)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 3160 (Cornered Prey), objective 4114): activate [9768]; objective text: "Plant Explosive Charges on the Engines"; progress 1/2 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 5474 (WANTED: Chompy the Devourer [GROUP 2+]), objective 8080): activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 5694 (Fragments of the Past), objective 8491): activate [25248]; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 5694 (Fragments of the Past), objective 8501): activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 6794 (The Sunken Temple [GROUP 2+]), objective 11509): activate []; objective text: nil; progress 0/9 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6794 (The Sunken Temple [GROUP 2+]), objective 18471): location [{22, {-2649.158936, -858.141602, -3147.411133}}]; objective text: "Return to the main room"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6893 (Egg-Septional Coordination), objective 12589): activate [32560]; objective text: "Retrieve Webwood Larvae"; progress 1/7 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6915 (Antiquities Below the Soil), objective 12741): activate [33043]; objective text: "Collect $m(vitem=214)"; progress 2/7 after 3 attempts (9 s last)

- **objective_stuck** ×1 (quest 6918 (Unnatural Selection), objective 13074): activate [34235]; objective text: "Collect Spotted Splorg"; progress 3/10 after 3 attempts (5 s last)

- **spell_not_known** ×3 (quest 6918, objective 13076): SpellSuccess needs Spell4 38224 (base 22814): not on the quest tracker, not in the ability list

- **objective_stuck** ×1 (quest 6918 (Unnatural Selection), objective 13076): {:spell, 38224, []}; objective text: "Feed Chick Veggie Mash"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 5632 (Cause and Defect), objective 8577): activate [25080, 33098, 33099, 33100, 33101]; objective text: "Collect test data from $m(creature=25080)"; progress 4/5 after 3 attempts (6 s last)

- **objective_stuck** ×1 (quest 5520 (Demoralize Them), objective 8186): activate [24006]; objective text: "Destroy $m(creature=24006)"; progress 3/5 after 3 attempts (11 s last)

- **unsupported_objective** ×1 (quest 3645, objective 4694): {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last)

- **unsupported_objective** ×1 (quest 6882 (Blinding Light), objective 12845): {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last)

- **objective_stuck** ×1 (quest 6037 (Firewalker SOS), objective 9195): activate [26910, 26932, 26953, 26917, 26919, 26911, 26912]; objective text: "Investigate the crime scene"; progress 1/7 after 3 attempts (3 s last)

- **objective_stuck** ×1 (quest 3651 (Stick It to Them!), objective 4718): {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 1/9 after 3 attempts (3 s last)

## Notes

- created Day69 (character 1) from CharacterCreation 356; ServerCharacterCreate world 1387
- [160 s, level 4] action set: [38201, 16322, 26543, 26038], tiers %{}, AMPs []
- [204 s, level 4] door: The Elder Vault: in (wl19336-wl20473:in) from {-1767, -1047, -6025} towards {-2700, -1326, -5990}
- [229 s, level 4] door: The Elder Vault: in (wl19336-wl20473:in) from {-1932, -1061, -5892} towards {-2700, -1326, -5989}
- [514 s, level 4] repair at "Supplier Tento": :server_repair_completed 
- [557 s, level 4] door: The Elder Vault: out (wl19336-wl20473:out) from {-2712, -1327, -6201} towards {-2529, -991, -5120}
- [569 s, level 4] door: The Elder Vault: in (wl19336-wl20473:in) from {-2455, -993, -5077} towards {-2710, -1326, -5983}
- [571 s, level 4] door: The Elder Vault: out (wl19336-wl20473:out) from {-2710, -1326, -5983} towards {-2325, -976, -5115}
- [579 s, level 4] door: The Elder Vault: out (wl19336-wl20473:out) from {-1949, -1005, -6192} towards {-2381, -983, -5097}
- [699 s, level 5] action set: [38201, 16322, 26543, 26038, 25692], tiers %{}, AMPs []
- [701 s, level 5] door: The Elder Vault: in (wl19336-wl20473:in) from {-2333, -952, -4954} towards {-2709, -1326, -5983}
- [702 s, level 5] door: The Elder Vault: out (wl19336-wl20473:out) from {-2709, -1326, -5983} towards {-2434, -972, -4912}
- [716 s, level 5] door: The Elder Vault: in (wl19336-wl20473:in) from {-2541, -951, -4962} towards {-2710, -1326, -5983}
- [719 s, level 5] 6602 "First Impressions" is turned in in world 22
- [719 s, level 5] door: The Elder Vault: out (wl19336-wl20473:out) from {-2710, -1326, -5983} towards {-2434, -972, -4911}
- [728 s, level 5] public event 163 (The Iron Sentry (Levian Bay, Greyshore)) didn't start on arrival: its units alive within the radius [] (of [25992]); events in the zone %{163 => %{id: 163, status: :success, phase: 0, finished_at: ~U[2026-10-17 08:40:17.698583Z], participants: 1, objectives: %{417 => 1}, members: 1, vote: nil, units: 0, contributions: %{1 => 112}, bonus: %{}, objective_states: [%{count: 1, id: 417, owner: nil, status: :succeeded, type: :kill_event_o
- [797 s, level 5] holdout at {-3614, -981, -6242} ended: PlayerPathSoldierResult 6 after 4 waves, 1 participant deaths
- [812 s, level 5] holdout at {-1711, -1053, -6055} ended: PlayerPathSoldierResult 5 after 1 waves, 0 participant deaths
- [838 s, level 5] holdout at {-2504, -997, -5054} ended: PlayerPathSoldierResult 6 after 1 waves, 1 participant deaths
- [838 s, level 5] moving on to world 22 at level 5
- [1202 s, level 7] action set: [38201, 16322, 26543, 26038, 25692, 25530], tiers %{}, AMPs []
- [1449 s, level 8] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-5631, -977, -728} towards {-2997, -816, -3470}
- [1780 s, level 9] action set: [38201, 16322, 26543, 26038, 25692, 25530, 25579], tiers %{}, AMPs []
- [1951 s, level 9] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5059, -966, -1930} towards {-5025, -1209, -1791}
- [2104 s, level 9] door: Exo-Lab 78: in (wl18762-wl20521:in) from {-5328, -967, -1701} towards {-5379, -1084, -1874}
- [2336 s, level 10] action set: [38201, 16322, 26543, 26038, 25692, 25530, 25579, 38210], tiers %{38201 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234]
- [2354 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5036, -1005, -2009} towards {-5025, -1209, -1791}
- [2356 s, level 10] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-5025, -1209, -1791} towards {-5034, -1005, -2009}
- [2358 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5032, -1006, -2010} towards {-5012, -1200, -1963}
- [2469 s, level 10] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-4990, -1209, -1771} towards {-5029, -1006, -2008}
- [2471 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5029, -1006, -2008} towards {-5026, -1209, -1794}
- [2639 s, level 10] repair at "Merchant Trillas": :server_repair_completed 
- [2791 s, level 11] action set: [38201, 16322, 26543, 26038, 25692, 25530, 25579, 38210], tiers %{38201 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235]
- [3032 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3001, -778, -2949} towards {-3096, -797, -3003}
- [3066 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3148, -777, -2995} towards {-3068, -804, -3073}
- [3095 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3099, -887, -3151} towards {-2946, -766, -2838}
- [3102 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3094, -890, -3170} towards {-3140, -787, -3001}
- [3124 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3270, -762, -2982} towards {-2947, -766, -2837}
- [3127 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2947, -766, -2837} towards {-3315, -760, -2997}
- [3146 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3369, -753, -2964} towards {-2947, -766, -2836}
- [3148 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2950, -766, -2828} towards {-3224, -755, -2849}
- [3155 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3230, -763, -2956} towards {-3331, -745, -2906}
- [3159 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3392, -740, -2872} towards {-2954, -766, -2825}
- [3198 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3009, -778, -2955} towards {-3103, -791, -2983}
- [3238 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [3241 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [3242 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [3244 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [3245 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [3247 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [3250 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [3251 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [3253 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [3254 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [3256 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [3259 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [3260 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [3262 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [3263 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [3265 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [3268 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [3269 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [3271 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [3272 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [3273 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-2937, -767, -2836}
- [3279 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2993, -771, -2915} towards {-3062, -801, -3013}
- [3285 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2936, -767, -2837} towards {-2913, -815, -3047}
- [3410 s, level 12] action set: [38201, 16322, 26543, 26038, 25692, 25530, 25579, 38210], tiers %{38201 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236]
- [4027 s, level 13] action set: [38201, 16322, 26543, 26038, 25692, 25530, 25579, 38210], tiers %{38201 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236, 237]
- [4351 s, level 13] repair at "Excavation General Goods Vendor": :server_repair_completed 
- [4814 s, level 13] bought item 17861 from "Vern Virius" for quest 6612
- [4882 s, level 14] action set: [38201, 16322, 26543, 26038, 25692, 25530, 25579, 38210], tiers %{38201 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236, 237, 238]
- [5542 s, level 15] reached level 15

## Content readiness (static: tables and spawn lists)

322 of 330 quests have no static issue. With issues:

| Quest | Level | Title | Issues |
|---|---|---|---|
| 10510 | 3 | Learning to Shop | objective 21267: location objective without a map marker |
| 6577 | 8 | Unfortunate Force | objective 10262 (type 8): no creatures named |
| 6794 | 9 | The Sunken Temple [GROUP 2+] | objective 11509 (type 10): no creatures named |
| 3645 | 11 |  | objective 4694: CollectItem 0 without a TargetGroup (gathering, salvage or crafting); objective 9393 (type 23): no creatures named |
| 6882 | 11 | Blinding Light | objective 12845: objective type 5, data 3989, TargetGroup 0 |
| 3626 | 12 |  | objective 4652: CollectItem 6875 without a TargetGroup (gathering, salvage or crafting); objective 4653: CollectItem 6752 without a TargetGroup (gathering, salvage or crafting); objective 4654: CollectItem 6753 without a TargetGroup (gathering, salvage or crafting) |
| 5917 | 13 | Getting the Band Back Together | objective 8967 (type 10): no creatures named |
| 5618 | 15 | The New Plague | objective 13062: location objective without a map marker; objective 13060 (type 10): no creatures named |
