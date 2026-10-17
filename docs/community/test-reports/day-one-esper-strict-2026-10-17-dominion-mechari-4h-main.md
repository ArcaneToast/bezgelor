# Day one: esper (Dominion), strict mode - 4h

An automated headless client created a fresh Dominion Mechari Esper (veteran start) and levelled
against the strict ruleset. The Dominion esper reached 15/15 in under 2.5 hours with only 12
deaths - the cleanest Dominion run of the wave so far.

| | |
|---|---|
| Commit | ef304ed4 |
| Class / Race | Esper / Mechari (Dominion, veteran start) |
| Start | world 426 (Northern Wilds) at level 3 |
| Result | reached_target - level 15/15 in 8935.7 s (2h29m) |
| Quests | 162 completed, 21 accepted but not completed |
| Deaths | 12 |
| Reproduce | `DAY_ONE_CLASSES=esper DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one` |


- Result: **reached_target**; reached level **15** (target 15)
- Runtime: 8935.7 s (148.9 min)
- Character: %{id: 1, level: 15, class: 3, deaths: 12, faction: 166, world: 22}
- Quests completed: 162; accepted but not completed: 21
- Blockers: 31 distinct (33 occurrences)
- Counters: action_set_in_combat 4, action_set_updates 10, activations 468, amps_taken 12, bags_full 328, cast_refused_0x33 385, cast_refused_0xB6 555, cast_refused_0xF 20, casts 5985, client_packets_received 255867, combat_log_entries 7904, creatures_avoided 1, csi_answered 71, deaths 12, doors 89, equipped_upgrades 5, events_finished 1, events_joined 1, fight_notes 11, fight_seconds 6118, fight_secs_died 75, fight_secs_futile 26, fight_secs_killed 5597, fight_secs_timeout 420, fights_died 2, fights_futile 2, fights_killed 375, fights_timeout 7, fights_unfinished 11, heals_cast 138, holdouts_ended 3, junk_deleted 8, kills 375, loot_granted 825, loot_offered 826, objective_attempts 380, path_missions_tried 3, purchases 3, quest_abilities_granted 5, quest_abilities_removed 4, quest_ability_casts 18, quests_completed 162, repairs 2, rest_heals 97, retreats 6, server_warnings_by_tag %{"Ability" => 4}, shields_cast 52, spells_started 12944, teleports 60, time_combat_s 6275, time_dialog_s 107, time_housekeeping_s 6, time_loot_s 324, time_overhead_s 202, time_pump_s 8809, time_recover_s 515, time_side_s 14, time_stuck_s 940, time_travel_s 404, time_using_s 1089, vacuums 363, xp_kill 33324, xp_kill_events 400, xp_other 2572, xp_quest 64522, xp_rest_bonus 0, zone_changes 329

## Levels

| Level | At (s) |
|---|---|
| 3 | 5.2 |
| 4 | 819.9 |
| 5 | 1208.0 |
| 6 | 1518.0 |
| 7 | 1799.5 |
| 8 | 2080.5 |
| 9 | 2680.4 |
| 10 | 3584.6 |
| 11 | 4472.9 |
| 12 | 5412.0 |
| 13 | 6791.7 |
| 14 | 7824.9 |
| 15 | 8935.2 |

## Worlds

- world 1387 at 5.2 s (level 3)
- world 1387 at 7.0 s (level 3)
- world 22 at 1022.1 s (level 4)

## Quests completed

| # | Quest | Title | Level | Time (s) |
|---|---|---|---|---|
| 1 | 6780 | Lighting the Way | 3 | 81.9 |
| 2 | 5856 | Find Artemis Zin | 3 | 133.0 |
| 3 | 5867 | Rerouting Power | 3 | 4.2 |
| 4 | 6142 | What Is Dead May Never Spy | 3 | 0.7 |
| 5 | 6171 | Stand and Deliver | 3 | 0.7 |
| 6 | 8963 | Eldan Transmitter  | 3 | 0.6 |
| 7 | 10140 | The Cube of Knowledge | 3 | 0.6 |
| 8 | 5858 | Eldan Excavation | 3 | 23.3 |
| 9 | 8967 | The Wealthy Bones | 3 | 0.6 |
| 10 | 8964 | Girrok Ate My Status Report | 5 | 0.6 |
| 11 | 9165 | The Amenities of Lightreach | 5 | 11.1 |
| 12 | 3395 | A Skull Without a Home | 6 | 0.6 |
| 13 | 3320 | The Bloodfeast | 6 | 1.8 |
| 14 | 5796 | Enhanced Interrogation | 6 | 2.8 |
| 15 | 9875 | Bloodfire Village Amenities | 6 | 6.3 |
| 16 | 3165 | Bloodrush | 6 | 155.1 |
| 17 | 6489 | Sanguine Sanctity | 6 | 0.6 |
| 18 | 5420 | Fights of Passage | 6 | 1.8 |
| 19 | 3295 | Survival of the Fittest | 6 | 2.2 |
| 20 | 3167 | Scent of Blood | 6 | 40.2 |
| 21 | 3170 | Blood for Blood | 6 | 8.6 |
| 22 | 5600 | The Watchers of Deradune | 6 | 2.1 |
| 23 | 3177 | Garr Wrestler | 6 | 180.6 |
| 24 | 6785 | Boon of Hydris | 6 | 4.5 |
| 25 | 6602 | First Impressions | 6 | 0.7 |
| 26 | 6607 | Heightened Security | 6 | 63.4 |
| 27 | 6608 | Building Up the Mission | 6 | 128.8 |
| 28 | 6609 | Mysteries from the Lake | 6 | 2.7 |
| 29 | 6603 | Lightreach Mission | 6 | 197.7 |
| 30 | 6604 | Vigilance | 6 | 9.0 |
| 31 | 6605 | Against All Odds | 6 | 3.9 |
| 32 | 6606 | Recognition of Faith | 6 | 3.2 |
| 33 | 6610 | Glitterfur Assistance | 6 | 114.5 |
| 34 | 6611 | Hunter and Shiny Gatherer | 6 | 13.9 |
| 35 | 10126 | Expedition: They Came from Fragment Zero! | 6 | 1.4 |
| 36 | 3297 | Eaten! | 7 | 2.8 |
| 37 | 3316 | Blasphemous Moodies | 7 | 1.0 |
| 38 | 3302 | Mojo Moodies | 7 | 128.2 |
| 39 | 3304 | Tamolo's Necromojo | 7 | 16.2 |
| 40 | 5799 | The Staff and the Shaman | 7 | 1.0 |
| 41 | 5444 | Explosive Mammodin | 7 | 10.5 |
| 42 | 3179 | Totem Raider | 7 | 7.8 |
| 43 | 6334 | Surface-to-Air | 7 | 3.6 |
| 44 | 6485 | Unstable Accelerite | 7 | 5.3 |
| 45 | 6593 | Spirits To Tend | 7 | 16.7 |
| 46 | 6592 | Mouths To Feed  | 7 | 74.9 |
| 47 | 6594 | Hearts To Grow | 7 | 8.7 |
| 48 | 6779 | No Refunds | 7 | 2.5 |
| 49 | 6601 | Veggie Launcher | 7 | 5.4 |
| 50 | 6807 | Before the Storm | 7 | 0.6 |
| 51 | 6600 | The Weight of Victory | 7 | 0.6 |
| 52 | 6584 | Tracking Mistclaw | 8 | 21.8 |
| 53 | 6582 | Dangerous Highlands | 8 | 178.5 |
| 54 | 6583 | The Tooth that Bites Last  | 8 | 19.8 |
| 55 | 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | 99.4 |
| 56 | 6599 | Shrine of the Masters | 8 | 0.6 |
| 57 | 6581 | Better Than This | 8 | 26.4 |
| 58 | 5501 | Dark Moodie Magic | 8 | 2.0 |
| 59 | 3369 | Clanlord Makaza | 8 | 0.6 |
| 60 | 5943 | Scout Jagged Rock | 8 | 1.0 |
| 61 | 5606 | Soften Them Up | 8 | 123.9 |
| 62 | 5607 | Capture the Mercenary | 8 | 6.3 |
| 63 | 5608 | What's Mine is Mine | 8 | 62.9 |
| 64 | 3163 | A Captive Audience | 8 | 2.7 |
| 65 | 3347 | Arrival of the Luminai | 8 | 0.8 |
| 66 | 3162 | Communications Blackout | 8 | 3.3 |
| 67 | 3507 | Chua Troubles | 9 | 1.2 |
| 68 | 5692 | Terminite Containment | 9 | 0.9 |
| 69 | 5714 | Turn Up the Heat | 9 | 229.4 |
| 70 | 5758 | Mitey Infestation | 9 | 167.0 |
| 71 | 5752 | Breaking Eggs | 9 | 19.9 |
| 72 | 5751 | Venom Sacs | 9 | 178.3 |
| 73 | 5697 | When the Gooing Gets Tough | 9 | 16.7 |
| 74 | 5693 | Into the Lab Below | 9 | 3.2 |
| 75 | 5698 | Terminite Tissue Trial | 9 | 182.0 |
| 76 | 5625 | Small Modifications | 9 | 114.8 |
| 77 | 5626 | The Carnivorizor | 9 | 30.6 |
| 78 | 5627 | Rogue Razortails | 9 | 7.3 |
| 79 | 5628 | Huge Success! | 9 | 29.2 |
| 80 | 7016 |  | 9 | 1.2 |
| 81 | 6598 | A Bad Snog | 9 | 310.4 |
| 82 | 6887 | Out For Lunch | 9 | 8.6 |
| 83 | 6888 | Kill Them All... for Science | 9 | 286.3 |
| 84 | 6891 | Bug Zapper | 9 | 5.0 |
| 85 | 6892 | Pincer Business | 9 | 2.5 |
| 86 | 6889 | Better, Faster, Stronger | 9 | 6.1 |
| 87 | 6894 | All Hail the Queen [GROUP 2+] | 9 | 71.9 |
| 88 | 6597 | Raving Ravenok | 9 | 9.2 |
| 89 | 6890 | Lost In The Woods | 9 | 8.8 |
| 90 | 6908 | Exciting Discoveries | 10 | 1.0 |
| 91 | 6910 | The Datacube Tells All | 10 | 126.4 |
| 92 | 6911 | Creepy Origins | 10 | 4.7 |
| 93 | 6912 | Lost in Translation | 10 | 23.4 |
| 94 | 6913 | Seeing is Believing | 10 | 45.9 |
| 95 | 6916 | Ultrasonic Barriers | 10 | 12.8 |
| 96 | 6914 | Security Protocol | 10 | 114.8 |
| 97 | 6917 | Power It Up | 10 | 21.6 |
| 98 | 9764 | [Dungeon] Protogames Preparations | 10 | 0.6 |
| 99 | 5509 | Hearts and Minds and Wings | 10 | 1.3 |
| 100 | 5510 | Diplomatic Preparations | 10 | 128.5 |
| 101 | 5511 | Hostile Negotiations | 10 | 5.8 |
| 102 | 5512 | Rescue the Emissaries | 10 | 0.9 |
| 103 | 5517 | Autarka's Response | 10 | 216.9 |
| 104 | 5519 | Picking up the Pieces  | 10 | 11.4 |
| 105 | 5513 | Challenge the Strongest | 10 | 129.7 |
| 106 | 5765 | WANTED: The Hillscourge Horror [GROUP 2+] | 10 | 114.9 |
| 107 | 5688 | Zamm in a Jam | 10 | 209.5 |
| 108 | 3509 | An Aurin Infestation | 11 | 58.8 |
| 109 | 5633 | Into the Wild | 11 | 6.9 |
| 110 | 5634 | Wildwood Terraformer | 11 | 65.7 |
| 111 | 5650 | The Guardian of the Grove | 11 | 82.3 |
| 112 | 5521 | Primal Air Energies | 11 | 14.7 |
| 113 | 7047 | Mine Control | 11 | 12.8 |
| 114 | 7031 | Augmentations for Analysis | 11 | 8.0 |
| 115 | 6885 | Language of the Gods | 11 | 10.9 |
| 116 | 6878 | Deciphering the Unknown | 11 | 3.3 |
| 117 | 6879 | Blackout | 11 | 22.4 |
| 118 | 6884 | Keep Them Separated | 11 | 208.5 |
| 119 | 6880 | Fade from Black | 11 | 32.1 |
| 120 | 6881 | An Eerie Eldan Glow | 11 | 45.7 |
| 121 | 8832 | WANTED: Larallen Sentinel [GROUP 2+] | 11 | 105.9 |
| 122 | 6656 | Baiting the Giant | 12 | 35.9 |
| 123 | 6648 | A Vigilant Defense | 12 | 6.4 |
| 124 | 6649 | Into the Woods | 12 | 10.1 |
| 125 | 6650 | Scientific Method | 12 | 157.1 |
| 126 | 6654 | Blown Up with Darkfangs | 12 | 10.3 |
| 127 | 6814 | Delayed Delivery | 12 | 1.2 |
| 128 | 6778 | Prisoner to the Mordesh | 12 | 30.4 |
| 129 | 6652 | Planned Fallout | 12 | 36.0 |
| 130 | 6806 | Quarantine Enforcement | 12 | 96.1 |
| 131 | 6653 | The Antidote | 12 | 19.2 |
| 132 | 6737 | An Act of Aggression | 12 | 122.5 |
| 133 | 6664 | The Infamous Corrigan Doon | 12 | 0.6 |
| 134 | 9067 | Conservation in the Basin | 12 | 0.6 |
| 135 | 5924 | A Shocking Solution | 12 | 88.4 |
| 136 | 5881 | Conservation Efforts | 12 | 15.6 |
| 137 | 5911 | Lost Mammodin | 12 | 5.2 |
| 138 | 5914 | Delivering the Bad News | 12 | 13.8 |
| 139 | 5915 | Poacher Hunt | 12 | 2.9 |
| 140 | 5921 | Hunters Become Hunted | 12 | 119.4 |
| 141 | 5922 | What Must Be Done | 12 | 22.4 |
| 142 | 5937 | WANTED: Razorhorn [GROUP 2+]  | 12 | 149.2 |
| 143 | 6052 | Up in Flames | 12 | 17.3 |
| 144 | 3622 | A Grave Threat | 13 | 0.9 |
| 145 | 5883 | Honor the Dead | 13 | 11.1 |
| 146 | 3655 | Collecting Bones | 13 | 20.1 |
| 147 | 5988 | Swallowed Supplies | 13 | 245.8 |
| 148 | 5916 | Emergency Support | 13 | 1.6 |
| 149 | 5917 | Getting the Band Back Together | 13 | 5.5 |
| 150 | 5972 | Find Lady Zin | 13 | 0.6 |
| 151 | 5918 | Eldan Decryption | 13 | 7.0 |
| 152 | 5919 | Hostile Acquisitions | 13 | 25.4 |
| 153 | 5920 | Unlocking the Gate | 13 | 4.2 |
| 154 | 6033 | Meet Me Inside | 13 | 2.5 |
| 155 | 5958 | Ticket to Ride | 13 | 3.4 |
| 156 | 5993 | Fragmented Memory | 13 | 122.1 |
| 157 | 5992 | Security Sync | 13 | 14.8 |
| 158 | 5905 | Organic Dismemberment | 13 | 4.8 |
| 159 | 5908 | Cleaning Up the Lab | 13 | 28.9 |
| 160 | 5952 | Lost to the Tar Pits | 13 | 0.6 |
| 161 | 5941 | No Good Deed... | 13 | 0.6 |
| 162 | 10125 | Expedition: Outpost M-13 | 13 | 3.5 |

## Quests not completed

| Quest | Title | Level | Last state |
|---|---|---|---|
| 5857 | Eldan Insecurity | 3 | accepted |
| 5868 | Enter the Station | 3 | accepted |
| 6587 | All In Good Faith | 7 | accepted |
| 3160 | Cornered Prey | 8 | accepted |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | accepted |
| 5694 | Fragments of the Past | 9 | accepted |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | accepted |
| 6893 | Egg-Septional Coordination | 9 | accepted |
| 6915 | Antiquities Below the Soil | 10 | accepted |
| 6918 | Unnatural Selection | 10 | accepted |
| 5514 | Innovative Methods | 10 | accepted |
| 5632 | Cause and Defect | 10 | accepted |
| 5520 | Demoralize Them | 11 | accepted |
| 3645 |  | 11 | accepted |
| 6882 | Blinding Light | 11 | accepted |
| 6612 | Sobering Up | 12 | accepted |
| 6037 | Firewalker SOS | 12 | accepted |
| 5925 | A Meeting in Darkness | 13 | accepted |
| 3651 | Stick It to Them! | 13 | accepted |
| 5907 | The Icing on the Cake | 13 | accepted |
| 5940 | Trespassers Will Be Violated | 13 | achieved |

## Blockers

- **objective_stuck** ×1 (quest 5857 (Eldan Insecurity), objective 9045): activate [26135]; objective text: "Use the $(creature=26135)"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 5857 (Eldan Insecurity), objective 8784): activate [26132, 26021, 28313, 48954]; objective text: "Collect $m(vitem=20)"; progress 0/6 after 3 attempts (202 s last)

- **objective_stuck** ×1 (quest 5868 (Enter the Station), objective 9205): activate [26135]; objective text: "Activate the $(creature=26135)"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 5868 (Enter the Station), objective 9206): location [{1387, {-2682.487305, -1027.083008, -5874.458008}}]; objective text: "Use the Teleporter"; progress 0/1 after 3 attempts (0 s last)

- **path_mission_stuck** ×1: path mission 1261 (type 0, object 183) not completed

- **path_mission_stuck** ×1: path mission 1356 (type 0, object 207) not completed

- **path_mission_stuck** ×1: path mission 1361 (type 0, object 208) not completed

- **objective_stuck** ×1 (quest 6587 (All In Good Faith), objective 11564): activate [30307]; objective text: "Pick up $(creature=30307)"; progress 1/3 after 3 attempts (3 s last)

- **objective_stuck** ×1 (quest 6587 (All In Good Faith), objective 10271): talk [30224]; objective text: "Deliver $(creature=30307) to the $(creature=30224)"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 3160 (Cornered Prey), objective 4114): activate [9768]; objective text: "Plant Explosive Charges on the Engines"; progress 1/2 after 3 attempts (3 s last)

- **objective_stuck** ×1 (quest 5474 (WANTED: Chompy the Devourer [GROUP 2+]), objective 8080): activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 5694 (Fragments of the Past), objective 8491): activate [25248]; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (4 s last)

- **objective_stuck** ×1 (quest 5694 (Fragments of the Past), objective 8501): activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (3 s last)

- **objective_stuck** ×1 (quest 6794 (The Sunken Temple [GROUP 2+]), objective 11509): activate []; objective text: nil; progress 0/9 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6794 (The Sunken Temple [GROUP 2+]), objective 18471): location [{22, {-2649.158936, -858.141602, -3147.411133}}]; objective text: "Return to the main room"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6893 (Egg-Septional Coordination), objective 12589): activate [32560]; objective text: "Retrieve Webwood Larvae"; progress 1/7 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 6915 (Antiquities Below the Soil), objective 12741): activate [33043]; objective text: "Collect $m(vitem=214)"; progress 2/7 after 3 attempts (13 s last)

- **objective_stuck** ×1 (quest 6918 (Unnatural Selection), objective 13074): activate [34235]; objective text: "Collect Spotted Splorg"; progress 3/10 after 3 attempts (9 s last)

- **spell_not_known** ×3 (quest 6918, objective 13076): SpellSuccess needs Spell4 38224 (base 22814): not on the quest tracker, not in the ability list

- **objective_stuck** ×1 (quest 6918 (Unnatural Selection), objective 13076): {:spell, 38224, []}; objective text: "Feed Chick Veggie Mash"; progress 0/1 after 3 attempts (0 s last)

- **objective_stuck** ×1 (quest 5514 (Innovative Methods), objective 8183): activate [24005]; objective text: "Call Orbital Strikes on the $m(creature=24005)"; progress 4/5 after 3 attempts (7 s last)

- **objective_stuck** ×1 (quest 5632 (Cause and Defect), objective 8577): activate [25080, 33098, 33099, 33100, 33101]; objective text: "Collect test data from $m(creature=25080)"; progress 4/5 after 3 attempts (16 s last)

- **objective_stuck** ×1 (quest 5520 (Demoralize Them), objective 8186): activate [24006]; objective text: "Destroy $m(creature=24006)"; progress 3/5 after 3 attempts (11 s last)

- **unsupported_objective** ×1 (quest 3645, objective 4694): {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last)

- **unsupported_objective** ×1 (quest 6882 (Blinding Light), objective 12845): {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last)

- **objective_stuck** ×1 (quest 6612 (Sobering Up), objective 10245): buy [{31335, 13, 17861}]; objective text: "Buy a bottle of Oxian Oil"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 6612 (Sobering Up), objective 10247): activate [30265]; objective text: "Mix the ingredients in the Mix-O-Matic"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 6037 (Firewalker SOS), objective 9195): activate [26910, 26932, 26953, 26917, 26919, 26911, 26912]; objective text: "Investigate the crime scene"; progress 1/7 after 3 attempts (3 s last)

- **objective_stuck** ×1 (quest 5925 (A Meeting in Darkness), objective 8923): activate [33624]; objective text: "Activate the $(creature=33624)"; progress 0/1 after 3 attempts (1 s last)

- **objective_stuck** ×1 (quest 3651 (Stick It to Them!), objective 4718): {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 1/9 after 3 attempts (3 s last)

- **objective_stuck** ×1 (quest 5907 (The Icing on the Cake), objective 8884): activate [40187]; objective text: "Access the $(creature=26217)"; progress 0/1 after 3 attempts (0 s last)

## Notes

- created Day469 (character 1) from CharacterCreation 357; ServerCharacterCreate world 1387
- [820 s, level 4] action set: [19102, 19019, 19022, 28756], tiers %{}, AMPs []
- [849 s, level 4] door: The Elder Vault: out (wl19336-wl20473:out) from {-4102, -981, -6296} towards {-2336, -952, -4952}
- [885 s, level 4] public event 163 (The Iron Sentry (Levian Bay, Greyshore)): finished after 32 s
- [953 s, level 4] holdout at {-3614, -981, -6242} ended: PlayerPathSoldierResult 6 after 3 waves, 1 participant deaths
- [977 s, level 4] holdout at {-1711, -1053, -6055} ended: PlayerPathSoldierResult 5 after 1 waves, 0 participant deaths
- [999 s, level 4] fight futile: creature 27156 "Exile Trooper" L9 hp 939/939 -> 739/939 after 16 s, 19 casts; we 861/1445; distance 2; ai :combat, faction 171, flags nil, shield nil
- [1019 s, level 4] holdout at {-2504, -997, -5054} ended: PlayerPathSoldierResult 6 after 2 waves, 1 participant deaths
- [1020 s, level 4] moving on to world 22 at level 4
- [1208 s, level 5] action set: [19102, 19019, 19022, 28756, 19136], tiers %{}, AMPs []
- [1359 s, level 5] fight died: creature 10108 "Yihwa" L7 hp 6629/6629 -> 2888/6629 after 53 s, 55 casts; we 0/1645; distance 3; ai :combat, faction 619, flags nil, shield nil
- [1386 s, level 5] fight died: creature 10108 "Yihwa" L7 hp 6547/6629 -> 4820/6629 after 22 s, 22 casts; we 0/1645; distance 2; ai :combat, faction 619, flags nil, shield nil
- [1386 s, level 5] avoiding creature 10108 "Yihwa" (L7, 6629 health): it has killed us twice
- [1387 s, level 5] repair at "Merchant Drokari": :server_repair_completed 
- [1800 s, level 7] action set: [19102, 19019, 19022, 28756, 19136, 19030], tiers %{}, AMPs []
- [1986 s, level 7] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-5631, -977, -728} towards {-2997, -816, -3470}
- [2403 s, level 8] fight timeout: creature 47026 "Unbound Hydroguard" L8 hp 8330/8330 -> 3220/8330 after 60 s, 57 casts; we 1386/2785; distance 0; ai :combat, faction 218, flags nil, shield nil
- [2699 s, level 9] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033], tiers %{}, AMPs []
- [2772 s, level 9] fight timeout: creature 23428 "Chompy the Devourer" L8 hp 8090/8090 -> 246/8090 after 60 s, 62 casts; we 1641/2985; distance 3; ai :combat, faction 574, flags nil, shield nil
- [2787 s, level 9] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5059, -966, -1930} towards {-5025, -1209, -1791}
- [3017 s, level 9] door: Exo-Lab 78: in (wl18762-wl20521:in) from {-5328, -967, -1701} towards {-5379, -1084, -1874}
- [3400 s, level 9] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5036, -1005, -2009} towards {-5025, -1209, -1791}
- [3402 s, level 9] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-5025, -1209, -1791} towards {-5034, -1005, -2009}
- [3404 s, level 9] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5032, -1006, -2010} towards {-5012, -1200, -1963}
- [3585 s, level 10] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033, 19218], tiers %{19102 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234]
- [3585 s, level 10] door: Exo-Lab 79 - Entrance: out (wl18545-wl20522:out) from {-4990, -1209, -1771} towards {-5029, -1006, -2008}
- [3586 s, level 10] door: Exo-Lab 79 - Entrance: in (wl18545-wl20522:in) from {-5029, -1006, -2008} towards {-5026, -1209, -1794}
- [4473 s, level 11] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033, 19218], tiers %{19102 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235]
- [4545 s, level 11] fight timeout: creature 32491 "Webwood Queen" L10 hp 10085/10085 -> 988/10085 after 60 s, 57 casts; we 1617/3385; distance 3; ai :combat, faction 1041, flags nil, shield nil
- [4637 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3008, -778, -2955} towards {-3103, -791, -2983}
- [4707 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3148, -777, -2996} towards {-2947, -766, -2837}
- [4712 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3099, -887, -3151} towards {-2946, -766, -2838}
- [4719 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3094, -890, -3170} towards {-3140, -787, -3001}
- [4736 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3270, -762, -2982} towards {-2947, -766, -2837}
- [4739 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2947, -766, -2837} towards {-3315, -760, -2997}
- [4783 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3369, -753, -2964} towards {-2947, -766, -2836}
- [4786 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2950, -766, -2828} towards {-3224, -755, -2849}
- [4792 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3230, -763, -2956} towards {-3331, -745, -2906}
- [4796 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3392, -740, -2872} towards {-2954, -766, -2825}
- [4853 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3005, -778, -2952} towards {-3103, -791, -2983}
- [4912 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3099, -797, -3002} towards {-2953, -766, -2827}
- [4919 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [4923 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [4925 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [4926 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [4927 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [4932 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [4937 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [4938 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [4939 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [4941 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [4945 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [4950 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [4951 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [4952 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [4954 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [4958 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3372, -754, -2988} towards {-3049, -778, -2939}
- [4963 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3046, -778, -2939} towards {-3374, -754, -2988}
- [4964 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [4966 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-3374, -754, -2988}
- [4967 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3374, -754, -2988} towards {-3049, -778, -2939}
- [4968 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-3049, -778, -2939} towards {-2937, -767, -2836}
- [4980 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2993, -771, -2915} towards {-3062, -801, -3013}
- [4992 s, level 11] door: Teleporter -  - Q6911 - Ellevar T2E2 - KLW: inside to outside (cr33453-cr33454:out) from {-2936, -767, -2837} towards {-2913, -815, -3047}
- [5412 s, level 12] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033, 19218], tiers %{19102 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236]
- [5877 s, level 12] fight timeout: creature 25302 "Hillscourge Horror" L10 hp 13099/13099 -> 5600/13099 after 60 s, 56 casts; we 1881/3585; distance 2; ai :combat, faction 887, flags nil, shield nil
- [6407 s, level 12] fight futile: creature 24146 "Wildwood Protector" L12 hp 2960/2960 -> 2960/2960 after 10 s, 6 casts; we 1724/3585; distance 3; ai :combat, faction 615, flags nil, shield nil
- [6792 s, level 13] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033, 19218], tiers %{19102 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236, 237]
- [6965 s, level 13] fight timeout: creature 47027 "Larallen Sentinel" L11 hp 12191/12191 -> 4641/12191 after 60 s, 63 casts; we 1862/3785; distance 2; ai :combat, faction 218, flags nil, shield nil
- [7550 s, level 13] bought item 17861 from "Vern Virius" for quest 6612
- [7552 s, level 13] bought item 17861 from "Vern Virius" for quest 6612
- [7553 s, level 13] bought item 17861 from "Vern Virius" for quest 6612
- [7825 s, level 14] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033, 19218], tiers %{19102 => 2}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236, 237, 238]
- [7911 s, level 14] fight timeout: creature 26099 "Razorhorn" L12 hp 17577/17577 -> 10520/17577 after 60 s, 54 casts; we 2209/3985; distance 2; ai :combat, faction 348, flags nil, shield nil
- [7971 s, level 14] fight timeout: creature 26099 "Razorhorn" L12 hp 10343/17577 -> 2779/17577 after 60 s, 54 casts; we 2081/3985; distance 2; ai :combat, faction 348, flags nil, shield nil
- [8367 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4904, -992, 314} towards {-5149, -1150, 414}
- [8367 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5149, -1150, 414}
- [8369 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5149, -1150, 414} towards {-5149, -1150, 414}
- [8370 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4980, -1147, 410} towards {-5149, -1150, 414}
- [8371 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5149, -1150, 414}
- [8372 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5149, -1150, 414} towards {-5149, -1150, 413}
- [8373 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4980, -1147, 410} towards {-5149, -1150, 413}
- [8374 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5149, -1150, 413}
- [8376 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5149, -1150, 413} towards {-5149, -1150, 413}
- [8377 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4980, -1147, 410} towards {-5149, -1150, 413}
- [8378 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5149, -1150, 413}
- [8494 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5273, -1230, 390} towards {-5147, -1150, 410}
- [8495 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-5038, -1146, 544} towards {-5147, -1150, 410}
- [8496 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5314, -1148, 411} towards {-5147, -1150, 410}
- [8498 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5147, -1150, 410} towards {-5144, -1150, 410}
- [8499 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4980, -1147, 410} towards {-5144, -1150, 410}
- [8500 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5144, -1150, 410}
- [8501 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5144, -1150, 410} towards {-5144, -1150, 410}
- [8502 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4980, -1147, 410} towards {-5144, -1150, 410}
- [8503 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5144, -1150, 410}
- [8504 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5144, -1150, 410} towards {-5038, -1141, 297}
- [8505 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4980, -1147, 410} towards {-5038, -1141, 297}
- [8506 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5038, -1141, 297}
- [8508 s, level 14] door: Exo-Lab A37 - Information Station: in (wl24935-wl24936:in) from {-5038, -1141, 297} towards {-4932, -1230, 388}
- [8513 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4929, -1230, 388} towards {-5038, -1141, 297}
- [8514 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5038, -1141, 297}
- [8516 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5038, -1141, 297} towards {-5145, -1150, 408}
- [8517 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4980, -1147, 410} towards {-5145, -1150, 408}
- [8518 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5145, -1150, 408}
- [8519 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5145, -1150, 408} towards {-5145, -1150, 408}
- [8520 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4980, -1147, 410} towards {-5145, -1150, 408}
- [8521 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5145, -1150, 408}
- [8523 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5145, -1150, 408} towards {-4980, -1142, 410}
- [8524 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: in (wl24941-wl20223:in) from {-4980, -1142, 410} towards {-5102, -1220, 407}
- [8525 s, level 14] door: Exo-Lab A37 - Information Station: in (wl24935-wl24936:in) from {-4980, -1147, 410} towards {-5102, -1220, 407}
- [8527 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5102, -1220, 407} towards {-5149, -1150, 404}
- [8528 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4980, -1147, 410} towards {-5149, -1150, 404}
- [8529 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5149, -1150, 404}
- [8556 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5153, -1223, 423} towards {-5152, -1150, 407}
- [8557 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4980, -1147, 410} towards {-5152, -1150, 407}
- [8558 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5152, -1150, 407}
- [8560 s, level 14] door: Exo-Lab A37 - Main Augmentation Area: out (wl24941-wl20223:out) from {-5152, -1150, 407} towards {-5152, -1150, 412}
- [8560 s, level 14] door: Exo-Lab A37: in (wl19426-wl20523:in) from {-4980, -1147, 410} towards {-5152, -1150, 412}
- [8561 s, level 14] door: Exo-Lab A37 - Information Station: out (wl24935-wl24936:out) from {-5314, -1148, 411} towards {-5152, -1150, 412}
- [8569 s, level 14] door: Exo-Lab A37: out (wl19426-wl20523:out) from {-5100, -1208, 595} towards {-4950, -993, 312}
- [8935 s, level 14] repair at "Merchant Vekar": :server_repair_completed 
- [8935 s, level 15] action set: [19102, 19019, 19022, 28756, 19136, 19030, 19033, 19218], tiers %{19102 => 3}, AMPs [208, 209, 210, 211, 212, 233, 234, 235, 236, 237, 238, 240]
- [8935 s, level 15] reached level 15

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
