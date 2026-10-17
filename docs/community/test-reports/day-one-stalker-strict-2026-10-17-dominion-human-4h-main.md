# Day one: stalker (Dominion), strict mode - 4h

An automated headless client created a fresh Dominion Human Stalker (veteran start) and levelled
against the strict ruleset. The Dominion stalker reached 15/15 in 174 minutes - the slowest
successful run of the wave so far, with 154 deaths: the strict ruleset's no-rest rule hurts a
stealth class that cannot reset fights, and 618 fight-seconds died plus 1520 s stuck time
accrued before level 15. Two Dominion path missions (1261, 1356) stayed incomplete at level 5
(known, bez-450), and the same three-teleport failure near world 22 appeared as in the other
Dominion runs.

| | |
|---|---|
| Commit | 4e15f7c8 |
| Class / Race | Stalker / Human (Dominion, veteran start) |
| Start | world 1387 (Deradune) at level 3 |
| Result | reached_target - level 15/15 in 10458.3 s (174.3 min) |
| Quests | 185 completed, 16 accepted but not completed |
| Deaths | 154 |
| Reproduce | `DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one` |


- Result: **reached_target**; reached level **15** (target 15)
- Runtime: 10458.3 s (174.3 min)
- Character: %{id: 1, level: 15, class: 5, deaths: 154, faction: 166, world: 22}
- Quests completed: 185; accepted but not completed: 16
- Blockers: 21 distinct (path_mission_stuck 2, teleport_failed 3, objective_stuck 14, unsupported_objective 2)
- Counters: fight_secs_died 618, time_stuck_s 1520, time_travel_s 1083, doors 48, loot_granted 794, equipped_upgrades 2, client_packets_received 337083, quest_abilities_granted 8, quest_ability_casts 21, cast_refused_0xB6 436, creatures_avoided 20

## Levels

| Level | At (s) |
|---|---|
| Level | At (s) |
|---|---|
| 3 | 5.5 |
| 4 | 161.7 |
| 5 | 852.2 |
| 6 | 1409.6 |
| 7 | 1665.3 |
| 8 | 1976.3 |
| 9 | 2900.6 |
| 10 | 3813.0 |
| 11 | 4771.0 |
| 12 | 5642.2 |
| 13 | 8143.7 |
| 14 | 9227.0 |
| 15 | 10457.8 |
## Worlds

| World | At (s) | Level |
|---|---|---|
| 1387 | 5.5 | 3 |
| 1387 | 7.4 | 3 |
| 22 | 1148.1 | 5 |
## Quests completed

| Quest | Level | Title | Duration (s) |
|---|---|---|---|
| 6780 | 3 | Lighting the Way | 43.1 |
| 5856 | 3 | Find Artemis Zin | 69.2 |
| 5857 | 3 | Eldan Insecurity | 12.0 |
| 5867 | 3 | Rerouting Power | 4.2 |
| 5868 | 3 | Enter the Station | 5.6 |
| 6789 | 3 | Introduction to the Caretaker | 0.6 |
| 6142 | 3 | What Is Dead May Never Spy | 0.7 |
| 6171 | 3 | Stand and Deliver | 0.6 |
| 8963 | 3 | Eldan Transmitter  | 0.6 |
| 10140 | 3 | The Cube of Knowledge | 0.6 |
| 5858 | 3 | Eldan Excavation | 9.3 |
| 8967 | 3 | The Wealthy Bones | 0.6 |
| 5859 | 4 | Seizing Control | 59.8 |
| 5860 | 4 | Automated Repairs | 25.1 |
| 5959 | 4 | The Key to Power | 108.9 |
| 5861 | 4 | Unlocking Knowledge | 0.6 |
| 5960 | 4 | Skeech Incursion  | 263.6 |
| 8826 | 4 | The Elder Cube | 1.4 |
| 5865 | 5 | Lost in the Fog | 33.9 |
| 5864 | 5 | Unwelcome Guests | 151.8 |
| 8964 | 5 | Girrok Ate My Status Report | 0.6 |
| 5866 | 5 | A Daring Escape | 39.7 |
| 9165 | 5 | The Amenities of Lightreach | 11.0 |
| 6602 | 6 | First Impressions | 252.9 |
| 6603 | 6 | Lightreach Mission | 252.5 |
| 6607 | 6 | Heightened Security | 81.4 |
| 6608 | 6 | Building Up the Mission | 165.6 |
| 6609 | 6 | Mysteries from the Lake | 2.6 |
| 6604 | 6 | Vigilance | 7.1 |
| 6605 | 6 | Against All Odds | 3.8 |
| 6606 | 6 | Recognition of Faith | 3.2 |
| 6610 | 6 | Glitterfur Assistance | 102.7 |
| 6611 | 6 | Hunter and Shiny Gatherer | 7.9 |
| 6785 | 6 | Boon of Hydris | 2.4 |
| 9453 | 6 | Venture into Deradune! | 1.2 |
| 3165 | 6 | Bloodrush | 91.9 |
| 3167 | 6 | Scent of Blood | 24.5 |
| 3170 | 6 | Blood for Blood | 5.8 |
| 9875 | 6 | Bloodfire Village Amenities | 6.7 |
| 3395 | 6 | A Skull Without a Home | 0.6 |
| 3320 | 6 | The Bloodfeast | 1.9 |
| 5796 | 6 | Enhanced Interrogation | 1.9 |
| 5600 | 6 | The Watchers of Deradune | 2.3 |
| 10126 | 6 | Expedition: They Came from Fragment Zero! | 1.5 |
| 3295 | 6 | Survival of the Fittest | 2.2 |
| 5420 | 6 | Fights of Passage | 1.9 |
| 3177 | 6 | Garr Wrestler | 168.7 |
| 3297 | 7 | Eaten! | 2.8 |
| 3316 | 7 | Blasphemous Moodies | 1.0 |
| 3302 | 7 | Mojo Moodies | 90.7 |
| 3304 | 7 | Tamolo's Necromojo | 12.7 |
| 5799 | 7 | The Staff and the Shaman | 1.0 |
| 5444 | 7 | Explosive Mammodin | 10.5 |
| 3179 | 7 | Totem Raider | 8.2 |
| 6334 | 7 | Surface-to-Air | 3.6 |
| 6485 | 7 | Unstable Accelerite | 5.4 |
| 6593 | 7 | Spirits To Tend | 6.7 |
| 6592 | 7 | Mouths To Feed  | 79.2 |
| 6594 | 7 | Hearts To Grow | 6.8 |
| 6779 | 7 | No Refunds | 2.5 |
| 6601 | 7 | Veggie Launcher | 5.4 |
| 6807 | 7 | Before the Storm | 0.6 |
| 6600 | 7 | The Weight of Victory | 0.6 |
| 6584 | 8 | Tracking Mistclaw | 15.6 |
| 6582 | 8 | Dangerous Highlands | 273.2 |
| 6583 | 8 | The Tooth that Bites Last  | 11.5 |
| 6581 | 8 | Better Than This | 31.5 |
| 6599 | 8 | Shrine of the Masters | 0.6 |
| 5501 | 8 | Dark Moodie Magic | 2.0 |
| 3369 | 8 | Clanlord Makaza | 0.6 |
| 5943 | 8 | Scout Jagged Rock | 1.0 |
| 5606 | 8 | Soften Them Up | 166.6 |
| 5607 | 8 | Capture the Mercenary | 4.3 |
| 5608 | 8 | What's Mine is Mine | 66.0 |
| 3163 | 8 | A Captive Audience | 2.8 |
| 3347 | 8 | Arrival of the Luminai | 0.8 |
| 3162 | 8 | Communications Blackout | 3.4 |
| 3160 | 8 | Cornered Prey | 12.2 |
| 3507 | 9 | Chua Troubles | 20.2 |
| 5692 | 9 | Terminite Containment | 0.9 |
| 5714 | 9 | Turn Up the Heat | 216.1 |
| 5758 | 9 | Mitey Infestation | 208.9 |
| 5752 | 9 | Breaking Eggs | 7.9 |
| 5751 | 9 | Venom Sacs | 184.5 |
| 5697 | 9 | When the Gooing Gets Tough | 16.8 |
| 5693 | 9 | Into the Lab Below | 3.2 |
| 5698 | 9 | Terminite Tissue Trial | 160.7 |
| 5625 | 9 | Small Modifications | 128.7 |
| 5626 | 9 | The Carnivorizor | 30.7 |
| 5627 | 9 | Rogue Razortails | 4.3 |
| 5628 | 9 | Huge Success! | 18.8 |
| 7016 | 9 | None | 1.2 |
| 6598 | 9 | A Bad Snog | 344.2 |
| 6887 | 9 | Out For Lunch | 8.6 |
| 6888 | 9 | Kill Them All... for Science | 229.1 |
| 6891 | 9 | Bug Zapper | 3.0 |
| 6892 | 9 | Pincer Business | 2.5 |
| 6889 | 9 | Better, Faster, Stronger | 4.3 |
| 6893 | 9 | Egg-Septional Coordination | 10.1 |
| 6890 | 9 | Lost In The Woods | 4.9 |
| 6597 | 9 | Raving Ravenok | 9.2 |
| 6908 | 10 | Exciting Discoveries | 1.0 |
| 6910 | 10 | The Datacube Tells All | 159.9 |
| 6911 | 10 | Creepy Origins | 7.6 |
| 6912 | 10 | Lost in Translation | 29.7 |
| 6913 | 10 | Seeing is Believing | 23.2 |
| 6916 | 10 | Ultrasonic Barriers | 12.2 |
| 6914 | 10 | Security Protocol | 170.0 |
| 6915 | 10 | Antiquities Below the Soil | 12.3 |
| 6917 | 10 | Power It Up | 9.6 |
| 6918 | 10 | Unnatural Selection | 269.0 |
| 9764 | 10 | [Dungeon] Protogames Preparations | 0.6 |
| 5509 | 10 | Hearts and Minds and Wings | 1.3 |
| 5510 | 10 | Diplomatic Preparations | 82.2 |
| 5511 | 10 | Hostile Negotiations | 3.6 |
| 5512 | 10 | Rescue the Emissaries | 0.8 |
| 5517 | 10 | Autarka's Response | 266.7 |
| 5519 | 10 | Picking up the Pieces  | 5.4 |
| 5513 | 10 | Challenge the Strongest | 97.2 |
| 5514 | 10 | Innovative Methods | 11.4 |
| 5515 | 10 | Secrets of the Falkrin | 32.9 |
| 7015 | 11 | Your Service is Required | 19.9 |
| 3509 | 11 | An Aurin Infestation | 130.5 |
| 5633 | 11 | Into the Wild | 6.9 |
| 5634 | 11 | Wildwood Terraformer | 135.6 |
| 5650 | 11 | The Guardian of the Grove | 101.5 |
| 5521 | 11 | Primal Air Energies | 6.7 |
| 7047 | 11 | Mine Control | 14.0 |
| 7031 | 11 | Augmentations for Analysis | 27.0 |
| 6885 | 11 | Language of the Gods | 11.8 |
| 6878 | 11 | Deciphering the Unknown | 3.3 |
| 6879 | 11 | Blackout | 20.6 |
| 6884 | 11 | Keep Them Separated | 259.8 |
| 6880 | 11 | Fade from Black | 34.4 |
| 6881 | 11 | An Eerie Eldan Glow | 31.0 |
| 6656 | 12 | Baiting the Giant | 93.7 |
| 6648 | 12 | A Vigilant Defense | 3.4 |
| 6649 | 12 | Into the Woods | 6.0 |
| 6650 | 12 | Scientific Method | 125.5 |
| 6654 | 12 | Blown Up with Darkfangs | 4.3 |
| 6814 | 12 | Delayed Delivery | 1.2 |
| 6778 | 12 | Prisoner to the Mordesh | 35.3 |
| 6652 | 12 | Planned Fallout | 12.3 |
| 6806 | 12 | Quarantine Enforcement | 107.9 |
| 6653 | 12 | The Antidote | 61.9 |
| 6737 | 12 | An Act of Aggression | 89.8 |
| 6664 | 12 | The Infamous Corrigan Doon | 0.6 |
| 6612 | 12 | Sobering Up | 8.8 |
| 6615 | 12 | Ravenok Menace | 94.1 |
| 6613 | 12 | Locating the Crash Site | 13.9 |
| 6617 | 12 | Identifying the Deceased | 27.5 |
| 6644 | 12 | Copperworth Village | 11.6 |
| 6681 | 12 | Rescue at Tideborn Station | 32.4 |
| 6734 | 12 | Knock Knock | 19.9 |
| 6632 | 12 | Tall Tales | 1.0 |
| 6636 | 12 | Ikthian Insights | 16.4 |
| 6634 | 12 | Unidentified Flying Object | 3.9 |
| 6635 | 12 | Dead End | 113.2 |
| 6616 | 12 | Scaring the Scavengers | 12.0 |
| 6037 | 12 | Firewalker SOS | 22.6 |
| 6045 | 12 | Hunting the Mercenary | 10.5 |
| 6072 | 12 | Leave No Leaf Unturned | 70.0 |
| 6047 | 12 | The Root of Treachery | 3.5 |
| 6052 | 12 | Up in Flames | 7.3 |
| 5924 | 12 | A Shocking Solution | 93.3 |
| 5881 | 12 | Conservation Efforts | 13.0 |
| 5911 | 12 | Lost Mammodin | 5.5 |
| 5914 | 12 | Delivering the Bad News | 14.6 |
| 5915 | 12 | Poacher Hunt | 3.1 |
| 5921 | 12 | Hunters Become Hunted | 80.7 |
| 5922 | 12 | What Must Be Done | 17.1 |
| 3622 | 13 | A Grave Threat | 20.0 |
| 5883 | 13 | Honor the Dead | 5.6 |
| 5925 | 13 | A Meeting in Darkness | 7.5 |
| 5926 | 13 | Righteous Fury | 267.4 |
| 5927 | 13 | A Violent End | 19.2 |
| 3655 | 13 | Collecting Bones | 12.1 |
| 5916 | 13 | Emergency Support | 1.8 |
| 5917 | 13 | Getting the Band Back Together | 5.3 |
| 5972 | 13 | Find Lady Zin | 0.6 |
| 5918 | 13 | Eldan Decryption | 6.2 |
| 5919 | 13 | Hostile Acquisitions | 4.3 |
| 5920 | 13 | Unlocking the Gate | 4.2 |
| 6033 | 13 | Meet Me Inside | 2.5 |
| 5958 | 13 | Ticket to Ride | 3.3 |
## Quests not completed

| Quest | Level | Title |
|---|---|---|
| 6587 | 7 | All In Good Faith |
| 8830 | 8 | WANTED: Unbound Hydroguard [GROUP 2+] |
| 5474 | 8 | WANTED: Chompy the Devourer [GROUP 2+] |
| 5694 | 9 | Fragments of the Past |
| 6794 | 9 | The Sunken Temple [GROUP 2+] |
| 6894 | 9 | All Hail the Queen [GROUP 2+] |
| 5632 | 10 | Cause and Defect |
| 5765 | 10 | WANTED: The Hillscourge Horror [GROUP 2+] |
| 5688 | 10 | Zamm in a Jam |
| 5520 | 11 | Demoralize Them |
| 3645 | 11 | None |
| 6882 | 11 | Blinding Light |
| 8832 | 11 | WANTED: Larallen Sentinel [GROUP 2+] |
| 5937 | 12 | WANTED: Razorhorn [GROUP 2+]  |
| 3651 | 13 | Stick It to Them! |
| 5993 | 13 | Fragmented Memory |
## Blockers

| At (s) | Level | World | Kind | Detail |
|---|---|---|---|---|
| 978.6 | 5 | 1387 | path_mission_stuck | path mission 1261 (type 0, object 183) not completed |
| 994.1 | 5 | 1387 | path_mission_stuck | path mission 1356 (type 0, object 207) not completed |
| 2511.1 | 8 | 22 | teleport_failed | no ServerChangeWorld or ServerLoadingScreen for world 22 {-2551.178, -800.9694, -3751.019}; server said [""] |
| 2675.3 | 8 | 22 | objective_stuck | kill [47026]; objective text: "Kill the $(creature=47026)"; progress 0/1 after 3 attempts (0 s last) |
| 3132.2 | 9 | 22 | objective_stuck | activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (0 s last) |
| 4002.4 | 10 | 22 | objective_stuck | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (1 s last) |
| 4006.1 | 10 | 22 | objective_stuck | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (1 s last) |
| 4224.2 | 10 | 22 | objective_stuck | activate []; objective text: nil; progress 0/9 after 3 attempts (0 s last) |
| 4227.1 | 10 | 22 | objective_stuck | location [{22, {-2649.158936, -858.141602, -3147.411133}}]; objective text: "Return to the main room"; progress 0/1 after 3 attempts (0 s last) |
| 4913.2 | 11 | 22 | objective_stuck | kill [32491]; objective text: "Kill the $(creature=32491)"; progress 0/1 after 3 attempts (0 s last) |
| 6185.9 | 12 | 22 | objective_stuck | activate [25080, 33098, 33099, 33100, 33101]; objective text: "Collect test data from $m(creature=25080)"; progress 4/5 after 3 attempts (6 s last) |
| 6378.2 | 12 | 22 | objective_stuck | kill [25302]; objective text: "Kill the $(creature=25302)"; progress 0/1 after 3 attempts (0 s last) |
| 6681.2 | 12 | 22 | teleport_failed | no ServerChangeWorld or ServerLoadingScreen for world 22 {-4427.724121, -934.017639, -926.722351}; server said [""] |
| 6729.8 | 12 | 22 | teleport_failed | no ServerChangeWorld or ServerLoadingScreen for world 22 {-5016.375, -945.2163, -1531.977}; server said [""] |
| 7328.7 | 12 | 22 | objective_stuck | kill [24143, 24144, 24145, 24146, 50860, 61560]; objective text: "Kill Wildwood Aurin"; progress 166/1000 after 3 attempts (209 s last) |
| 7842.8 | 12 | 22 | objective_stuck | activate [24006]; objective text: "Destroy $m(creature=24006)"; progress 3/5 after 3 attempts (11 s last) |
| 7844.0 | 12 | 22 | unsupported_objective | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |
| 8299.5 | 13 | 22 | unsupported_objective | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |
| 8445.2 | 13 | 22 | objective_stuck | kill [47027]; objective text: "Kill the $(creature=47027)"; progress 0/1 after 3 attempts (0 s last) |
| 9906.8 | 14 | 22 | objective_stuck | kill [26099]; objective text: "Kill $(creature=26099)"; progress 0/1 after 3 attempts (0 s last) |
| 10296.3 | 14 | 22 | objective_stuck | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 1/9 after 3 attempts (3 s last) |
## Notes

[623 s, level 4] repair at "Supplier Tento": :server_repair_completed 
[979 s, level 5] holdout at {-3614, -981, -6242} ended: PlayerPathSoldierResult 6 after 4 waves, 1 participant deaths
[994 s, level 5] holdout at {-1711, -1053, -6055} ended: PlayerPathSoldierResult 5 after 1 waves, 0 participant deaths
[1146 s, level 5] holdout at {-2504, -997, -5054} ended: PlayerPathSoldierResult 9 after 4 waves, 0 participant deaths
[2511 s, level 8] repair at "Radiant Quartermaster": :server_generic_error 11
[2637 s, level 8] repair at "Radiant Quartermaster": :server_generic_error 11
[2716 s, level 8] repair at "Weaponsmith Tirexa": :server_repair_completed 
[3644 s, level 9] repair at "Hillscourge Vendor Station": :server_repair_completed 
[5716 s, level 12] repair at "Merchant Mizz": :server_repair_completed 
[6462 s, level 12] repair at "Merchant Tillius": :server_repair_completed 
[6730 s, level 12] repair at "Merchant Mizz": :server_generic_error 11
[6890 s, level 12] repair at "Merchant Mizz": :server_generic_error 11
