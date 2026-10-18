# Day one: spellslinger (Dominion), strict mode - 4h

An automated headless client created a fresh Dominion Human Spellslinger (veteran start) and
levelled against the strict ruleset. The Dominion spellslinger stopped at level 14/15 when the
4h budget ran out, with 284 deaths - the highest death count of the wave - and its final hour
lost to a repair-vendor retry loop at a missing vendor in world 22 (the same pattern the
stalker pair hit). 171 quests completed, 30 blockers; the Dominion path-mission failures
(1261/1356/1361 family) again cost the mid-levels.

| | |
|---|---|
| Commit | 0b5c426d |
| Class / Race | Spellslinger / Human (Dominion, veteran start) |
| Start | world 1387 (Deradune) at level 3 |
| Result | stopped - level 14/15 at budget (14460.9 s) |
| Quests | 171 completed, 17 accepted but not completed |
| Deaths | 284 |
| Reproduce | `DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one` |


- Result: **stopped** at the 14400 s budget; reached level **14** (target 15)
- Runtime: 14460.9 s (241 min)
- Character: %{id: 1, level: 14, class: 8, deaths: 284, faction: 166, world: 22}
- Quests completed: 171; accepted but not completed: 17
- Blockers: 30 distinct (objective_stuck 20, teleport_failed 4, path_mission_stuck 3, spell_not_known 1, unsupported_objective 2)

## Levels

| Level | At (s) |
|---|---|
| Level | At (s) |
|---|---|
| 3 | 5.3 |
| 4 | 227.9 |
| 5 | 1485.9 |
| 6 | 2015.6 |
| 7 | 2490.1 |
| 8 | 3088.8 |
| 9 | 3983.9 |
| 10 | 5378.1 |
| 11 | 6586.9 |
| 12 | 7967.1 |
| 13 | 11462.5 |
| 14 | 12847.4 |
## Worlds

| World | At (s) | Level |
|---|---|---|
| 1387 | 5.3 | 3 |
| 1387 | 7.2 | 3 |
| 22 | 1624.8 | 5 |
## Quests completed

| Quest | Level | Title | Duration (s) |
|---|---|---|---|
| 6780 | 3 | Lighting the Way | 69.0 |
| 5856 | 3 | Find Artemis Zin | 109.4 |
| 5857 | 3 | Eldan Insecurity | 12.0 |
| 5867 | 3 | Rerouting Power | 4.4 |
| 5868 | 3 | Enter the Station | 5.6 |
| 6789 | 3 | Introduction to the Caretaker | 0.6 |
| 6142 | 3 | What Is Dead May Never Spy | 0.7 |
| 6171 | 3 | Stand and Deliver | 0.6 |
| 8963 | 3 | Eldan Transmitter  | 0.6 |
| 10140 | 3 | The Cube of Knowledge | 0.6 |
| 5858 | 3 | Eldan Excavation | 9.3 |
| 8967 | 3 | The Wealthy Bones | 0.6 |
| 5859 | 4 | Seizing Control | 109.9 |
| 5860 | 4 | Automated Repairs | 24.9 |
| 5959 | 4 | The Key to Power | 223.8 |
| 5861 | 4 | Unlocking Knowledge | 0.6 |
| 5960 | 4 | Skeech Incursion  | 412.1 |
| 8826 | 4 | The Elder Cube | 1.4 |
| 5865 | 5 | Lost in the Fog | 34.9 |
| 5864 | 5 | Unwelcome Guests | 424.2 |
| 8964 | 5 | Girrok Ate My Status Report | 0.6 |
| 5866 | 5 | A Daring Escape | 52.6 |
| 9165 | 5 | The Amenities of Lightreach | 11.1 |
| 6602 | 6 | First Impressions | 83.0 |
| 6603 | 6 | Lightreach Mission | 378.2 |
| 6607 | 6 | Heightened Security | 149.2 |
| 6608 | 6 | Building Up the Mission | 223.5 |
| 6609 | 6 | Mysteries from the Lake | 2.6 |
| 6604 | 6 | Vigilance | 7.0 |
| 6605 | 6 | Against All Odds | 3.8 |
| 6606 | 6 | Recognition of Faith | 3.2 |
| 6610 | 6 | Glitterfur Assistance | 226.5 |
| 6611 | 6 | Hunter and Shiny Gatherer | 7.9 |
| 6785 | 6 | Boon of Hydris | 2.4 |
| 9453 | 6 | Venture into Deradune! | 1.2 |
| 3165 | 6 | Bloodrush | 155.5 |
| 3167 | 6 | Scent of Blood | 53.5 |
| 3170 | 6 | Blood for Blood | 5.5 |
| 9875 | 6 | Bloodfire Village Amenities | 6.6 |
| 3395 | 6 | A Skull Without a Home | 0.6 |
| 3320 | 6 | The Bloodfeast | 1.8 |
| 5796 | 6 | Enhanced Interrogation | 1.8 |
| 5600 | 6 | The Watchers of Deradune | 2.1 |
| 10126 | 6 | Expedition: They Came from Fragment Zero! | 1.4 |
| 3295 | 6 | Survival of the Fittest | 2.1 |
| 5420 | 6 | Fights of Passage | 1.8 |
| 3177 | 6 | Garr Wrestler | 359.9 |
| 3297 | 7 | Eaten! | 2.8 |
| 3316 | 7 | Blasphemous Moodies | 1.0 |
| 3302 | 7 | Mojo Moodies | 173.5 |
| 3304 | 7 | Tamolo's Necromojo | 21.6 |
| 5799 | 7 | The Staff and the Shaman | 1.0 |
| 5444 | 7 | Explosive Mammodin | 10.6 |
| 3179 | 7 | Totem Raider | 8.1 |
| 6334 | 7 | Surface-to-Air | 3.6 |
| 6485 | 7 | Unstable Accelerite | 5.3 |
| 6593 | 7 | Spirits To Tend | 6.7 |
| 6592 | 7 | Mouths To Feed  | 134.4 |
| 6594 | 7 | Hearts To Grow | 6.7 |
| 6779 | 7 | No Refunds | 2.5 |
| 6601 | 7 | Veggie Launcher | 5.4 |
| 6807 | 7 | Before the Storm | 0.6 |
| 6587 | 7 | All In Good Faith | 6.2 |
| 6588 | 7 | Fair Trade | 2.6 |
| 6589 | 7 | Treacherous Territory | 1.4 |
| 6590 | 7 | The Cruel and the Credulous | 7.4 |
| 6600 | 7 | The Weight of Victory | 0.6 |
| 6584 | 8 | Tracking Mistclaw | 28.4 |
| 6582 | 8 | Dangerous Highlands | 295.2 |
| 6583 | 8 | The Tooth that Bites Last  | 12.3 |
| 6581 | 8 | Better Than This | 31.4 |
| 6599 | 8 | Shrine of the Masters | 0.6 |
| 5501 | 8 | Dark Moodie Magic | 2.0 |
| 3369 | 8 | Clanlord Makaza | 0.6 |
| 5943 | 8 | Scout Jagged Rock | 1.0 |
| 5606 | 8 | Soften Them Up | 182.7 |
| 5607 | 8 | Capture the Mercenary | 4.3 |
| 5608 | 8 | What's Mine is Mine | 99.6 |
| 3163 | 8 | A Captive Audience | 2.7 |
| 3347 | 8 | Arrival of the Luminai | 0.8 |
| 3162 | 8 | Communications Blackout | 3.3 |
| 3160 | 8 | Cornered Prey | 12.1 |
| 3507 | 9 | Chua Troubles | 20.2 |
| 5692 | 9 | Terminite Containment | 0.9 |
| 5714 | 9 | Turn Up the Heat | 246.8 |
| 5758 | 9 | Mitey Infestation | 323.9 |
| 5752 | 9 | Breaking Eggs | 7.9 |
| 5751 | 9 | Venom Sacs | 257.3 |
| 5697 | 9 | When the Gooing Gets Tough | 16.7 |
| 5693 | 9 | Into the Lab Below | 3.2 |
| 5698 | 9 | Terminite Tissue Trial | 222.9 |
| 5625 | 9 | Small Modifications | 132.3 |
| 5626 | 9 | The Carnivorizor | 30.5 |
| 5627 | 9 | Rogue Razortails | 4.3 |
| 5628 | 9 | Huge Success! | 26.3 |
| 7016 | 9 | None | 1.2 |
| 6598 | 9 | A Bad Snog | 441.1 |
| 6887 | 9 | Out For Lunch | 8.7 |
| 6888 | 9 | Kill Them All... for Science | 417.3 |
| 6891 | 9 | Bug Zapper | 3.2 |
| 6892 | 9 | Pincer Business | 2.6 |
| 6889 | 9 | Better, Faster, Stronger | 4.3 |
| 6893 | 9 | Egg-Septional Coordination | 9.9 |
| 6890 | 9 | Lost In The Woods | 4.8 |
| 6597 | 9 | Raving Ravenok | 9.2 |
| 6908 | 10 | Exciting Discoveries | 1.0 |
| 6910 | 10 | The Datacube Tells All | 220.5 |
| 6911 | 10 | Creepy Origins | 7.7 |
| 6912 | 10 | Lost in Translation | 26.3 |
| 6913 | 10 | Seeing is Believing | 63.2 |
| 6916 | 10 | Ultrasonic Barriers | 31.2 |
| 6914 | 10 | Security Protocol | 152.0 |
| 6915 | 10 | Antiquities Below the Soil | 12.3 |
| 6917 | 10 | Power It Up | 9.6 |
| 9764 | 10 | [Dungeon] Protogames Preparations | 0.6 |
| 5509 | 10 | Hearts and Minds and Wings | 1.3 |
| 5510 | 10 | Diplomatic Preparations | 143.2 |
| 5511 | 10 | Hostile Negotiations | 3.7 |
| 5512 | 10 | Rescue the Emissaries | 0.8 |
| 5517 | 10 | Autarka's Response | 308.6 |
| 5519 | 10 | Picking up the Pieces  | 5.8 |
| 5513 | 10 | Challenge the Strongest | 106.8 |
| 5514 | 10 | Innovative Methods | 11.5 |
| 5688 | 10 | Zamm in a Jam | 2339.8 |
| 3509 | 11 | An Aurin Infestation | 83.1 |
| 5633 | 11 | Into the Wild | 25.9 |
| 5634 | 11 | Wildwood Terraformer | 51.3 |
| 5521 | 11 | Primal Air Energies | 6.7 |
| 7047 | 11 | Mine Control | 13.8 |
| 7031 | 11 | Augmentations for Analysis | 8.0 |
| 6885 | 11 | Language of the Gods | 11.8 |
| 6878 | 11 | Deciphering the Unknown | 60.5 |
| 6879 | 11 | Blackout | 20.5 |
| 6884 | 11 | Keep Them Separated | 249.3 |
| 6880 | 11 | Fade from Black | 83.2 |
| 6881 | 11 | An Eerie Eldan Glow | 58.1 |
| 6656 | 12 | Baiting the Giant | 60.7 |
| 6648 | 12 | A Vigilant Defense | 3.4 |
| 6649 | 12 | Into the Woods | 6.0 |
| 6650 | 12 | Scientific Method | 175.2 |
| 6654 | 12 | Blown Up with Darkfangs | 23.4 |
| 6814 | 12 | Delayed Delivery | 20.2 |
| 6778 | 12 | Prisoner to the Mordesh | 46.3 |
| 6652 | 12 | Planned Fallout | 12.3 |
| 6806 | 12 | Quarantine Enforcement | 146.6 |
| 6653 | 12 | The Antidote | 23.2 |
| 6737 | 12 | An Act of Aggression | 101.4 |
| 6664 | 12 | The Infamous Corrigan Doon | 0.6 |
| 6612 | 12 | Sobering Up | 8.8 |
| 6615 | 12 | Ravenok Menace | 156.4 |
| 6613 | 12 | Locating the Crash Site | 13.9 |
| 6617 | 12 | Identifying the Deceased | 27.5 |
| 6644 | 12 | Copperworth Village | 11.6 |
| 6681 | 12 | Rescue at Tideborn Station | 32.1 |
| 6734 | 12 | Knock Knock | 21.9 |
| 6632 | 12 | Tall Tales | 1.0 |
| 6636 | 12 | Ikthian Insights | 26.5 |
| 6634 | 12 | Unidentified Flying Object | 3.9 |
| 6616 | 12 | Scaring the Scavengers | 10.7 |
| 6037 | 12 | Firewalker SOS | 22.6 |
| 6045 | 12 | Hunting the Mercenary | 10.5 |
| 6072 | 12 | Leave No Leaf Unturned | 148.1 |
| 6047 | 12 | The Root of Treachery | 3.5 |
| 6052 | 12 | Up in Flames | 7.3 |
| 5924 | 12 | A Shocking Solution | 139.8 |
| 5881 | 12 | Conservation Efforts | 31.4 |
| 5911 | 12 | Lost Mammodin | 5.2 |
| 5914 | 12 | Delivering the Bad News | 51.9 |
| 5915 | 12 | Poacher Hunt | 40.9 |
| 5921 | 12 | Hunters Become Hunted | 191.9 |
| 5922 | 12 | What Must Be Done | 21.7 |
## Quests not completed

| Quest | Level | Title |
|---|---|---|
| 6591 | 7 | The Face of Justice |
| 8830 | 8 | WANTED: Unbound Hydroguard [GROUP 2+] |
| 5474 | 8 | WANTED: Chompy the Devourer [GROUP 2+] |
| 5694 | 9 | Fragments of the Past |
| 6794 | 9 | The Sunken Temple [GROUP 2+] |
| 6894 | 9 | All Hail the Queen [GROUP 2+] |
| 6918 | 10 | Unnatural Selection |
| 5515 | 10 | Secrets of the Falkrin |
| 5632 | 10 | Cause and Defect |
| 5765 | 10 | WANTED: The Hillscourge Horror [GROUP 2+] |
| 5650 | 11 | The Guardian of the Grove |
| 3645 | 11 | None |
| 5520 | 11 | Demoralize Them |
| 6882 | 11 | Blinding Light |
| 8832 | 11 | WANTED: Larallen Sentinel [GROUP 2+] |
| 6635 | 12 | Dead End |
| 5937 | 12 | WANTED: Razorhorn [GROUP 2+]  |
## Blockers

| At (s) | Level | World | Kind | Detail |
|---|---|---|---|---|
| 977.2 | 4 | 1387 | teleport_failed | no ServerChangeWorld or ServerLoadingScreen for world 1387 {-3014.208, -959.941, -6096.574}; server said [""] |
| 1582.1 | 5 | 1387 | path_mission_stuck | path mission 1261 (type 0, object 183) not completed |
| 1596.7 | 5 | 1387 | path_mission_stuck | path mission 1356 (type 0, object 207) not completed |
| 1622.4 | 5 | 1387 | path_mission_stuck | path mission 1361 (type 0, object 208) not completed |
| 3305.5 | 8 | 22 | objective_stuck | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |
| 3744.3 | 8 | 22 | teleport_failed | no ServerChangeWorld or ServerLoadingScreen for world 22 {-2551.178, -800.9694, -3751.019}; server said [""] |
| 3927.7 | 8 | 22 | objective_stuck | kill [47026]; objective text: "Kill the $(creature=47026)"; progress 0/1 after 3 attempts (0 s last) |
| 4543.5 | 9 | 22 | objective_stuck | activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (80 s last) |
| 5694.1 | 10 | 22 | objective_stuck | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (1 s last) |
| 5697.8 | 10 | 22 | objective_stuck | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (1 s last) |
| 5950.3 | 10 | 22 | objective_stuck | activate []; objective text: nil; progress 0/9 after 3 attempts (0 s last) |
| 5953.3 | 10 | 22 | objective_stuck | location [{22, {-2649.158936, -858.141602, -3147.411133}}]; objective text: "Return to the main room"; progress 0/1 after 3 attempts (0 s last) |
| 7111.6 | 11 | 22 | objective_stuck | kill [32491]; objective text: "Kill the $(creature=32491)"; progress 0/1 after 3 attempts (0 s last) |
| 8011.9 | 12 | 22 | objective_stuck | {:mixed, [34235], []}; objective text: "Collect Spotted Splorg"; progress 7/10 after 3 attempts (11 s last) |
| 8013.2 | 12 | 22 | spell_not_known | SpellSuccess needs Spell4 38224 (base 22814): not on the quest tracker, not in the ability list |
| 8013.3 | 12 | 22 | objective_stuck | {:spell, 38224, []}; objective text: "Feed Chick Veggie Mash"; progress 0/1 after 3 attempts (0 s last) |
| 8616.4 | 12 | 22 | objective_stuck | kill [24007]; objective text: "Kill $(creature=24007)"; progress 0/1 after 3 attempts (0 s last) |
| 8650.1 | 12 | 22 | objective_stuck | activate [25080, 33098, 33099, 33100, 33101]; objective text: "Collect test data from $m(creature=25080)"; progress 4/5 after 3 attempts (6 s last) |
| 8852.6 | 12 | 22 | teleport_failed | no ServerChangeWorld or ServerLoadingScreen for world 22 {-5254.45459, -921.090759, -2002.727905}; server said [""] |
| 8916.1 | 12 | 22 | objective_stuck | kill [25302]; objective text: "Kill the $(creature=25302)"; progress 0/1 after 3 attempts (0 s last) |
| 9053.2 | 12 | 22 | teleport_failed | no ServerChangeWorld or ServerLoadingScreen for world 22 {-4427.724121, -934.017639, -926.722351}; server said [""] |
| 10524.9 | 12 | 22 | objective_stuck | kill [24143, 24144, 24145, 24146, 50860, 61560]; objective text: "Kill Wildwood Aurin"; progress 500/1000 after 3 attempts (186 s last) |
| 10910.9 | 12 | 22 | objective_stuck | kill [24521]; objective text: "Kill $(creature=24521), the Grove Guardian"; progress 0/1 after 3 attempts (0 s last) |
| 10952.8 | 12 | 22 | objective_stuck | activate [25414]; objective text: "Destroy the $(creature=25414)"; progress 0/1 after 3 attempts (1 s last) |
| 10953.9 | 12 | 22 | unsupported_objective | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |
| 11009.5 | 12 | 22 | objective_stuck | activate [24006]; objective text: "Destroy $m(creature=24006)"; progress 3/5 after 3 attempts (11 s last) |
| 11562.5 | 13 | 22 | unsupported_objective | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |
| 11875.1 | 13 | 22 | objective_stuck | kill [47027]; objective text: "Kill the $(creature=47027)"; progress 0/1 after 3 attempts (0 s last) |
| 13648.1 | 14 | 22 | objective_stuck | kill [30490, 30538, 30553, 31000, 31173, 34952, 30541, 61499]; objective text: "Kill Ikthian forces"; progress 571/1000 after 3 attempts (181 s last) |
| 13652.6 | 14 | 22 | objective_stuck | activate [30844]; objective text: "Access the Transport Disc Controls"; progress 0/1 after 3 attempts (1 s last) |
## Notes

created Day197 (character 1) from CharacterCreation 358; ServerCharacterCreate world 1387
[978 s, level 4] repair at "Supplier Tento": :server_generic_error 11
[1059 s, level 4] repair at "Merchant Razzu": :server_repair_completed 
[1543 s, level 5] 6602 "First Impressions" is turned in in world 22
[1582 s, level 5] holdout at {-3614, -981, -6242} ended: PlayerPathSoldierResult 6 after 1 waves, 1 participant deaths
[1597 s, level 5] holdout at {-1711, -1053, -6055} ended: PlayerPathSoldierResult 5 after 1 waves, 0 participant deaths
[1622 s, level 5] holdout at {-2504, -997, -5054} ended: PlayerPathSoldierResult 6 after 1 waves, 1 participant deaths
[1622 s, level 5] moving on to world 22 at level 5
[2581 s, level 7] repair at "Merchant Drokari": :server_repair_completed 
[2745 s, level 7] repair at "Merchant Drokari": :server_repair_completed 
[3745 s, level 8] repair at "Radiant Quartermaster": :server_generic_error 11
[3889 s, level 8] repair at "Radiant Quartermaster": :server_generic_error 11
