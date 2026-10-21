# Day one: spellslinger (Dominion), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `c6d8bd51` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 14254.5 s (budget 14400 s) |
| Quests | 186 completed of 190 attempted |
| Deaths | 31 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.9 |
| 4 | 282.5 |
| 5 | 1765.7 |
| 6 | 2640.0 |
| 7 | 3140.7 |
| 8 | 3639.8 |
| 9 | 4306.7 |
| 10 | 5292.4 |
| 11 | 6165.7 |
| 12 | 7696.9 |
| 13 | 10129.4 |
| 14 | 11923.7 |
| 15 | 14254.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.4 | 91.1 | 82.7 |
| 5856 | Find Artemis Zin | 3 | completed | 91.7 | 241.5 | 149.8 |
| 5857 | Eldan Insecurity | 3 | completed | 242.1 | 254.0 | 11.9 |
| 5867 | Rerouting Power | 3 | completed | 254.6 | 258.9 | 4.3 |
| 5868 | Enter the Station | 3 | completed | 259.5 | 265.1 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 265.6 | 266.2 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 267.4 | 268.1 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 268.7 | 269.4 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 270.2 | 270.7 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 271.7 | 272.3 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 273.1 | 282.4 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 283.8 | 284.4 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 285.6 | 390.2 | 104.7 |
| 5860 | Automated Repairs | 4 | completed | 390.8 | 431.7 | 40.9 |
| 5959 | The Key to Power | 4 | completed | 432.2 | 747.4 | 315.2 |
| 5861 | Unlocking Knowledge | 4 | completed | 748.0 | 748.5 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 749.1 | 1350.5 | 601.4 |
| 8826 | The Elder Cube | 4 | completed | 1351.0 | 1352.5 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 1353.0 | 1368.0 | 15.0 |
| 5864 | Unwelcome Guests | 5 | completed | 1369.7 | 1766.4 | 396.7 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1767.1 | 1767.6 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1769.3 | 1819.7 | 50.3 |
| 6602 | First Impressions | 6 | completed | 1820.2 | 2148.1 | 327.8 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2148.7 | 2159.9 | 11.2 |
| 6603 | Lightreach Mission | 6 | completed | 2160.5 | 2644.1 | 483.6 |
| 6607 | Heightened Security | 6 | completed | 2161.2 | 2319.6 | 158.4 |
| 6608 | Building Up the Mission | 6 | completed | 2320.4 | 2640.0 | 319.6 |
| 6609 | Mysteries from the Lake | 6 | completed | 2640.8 | 2643.5 | 2.7 |
| 6604 | Vigilance | 6 | completed | 2644.7 | 2651.7 | 7.1 |
| 6605 | Against All Odds | 6 | completed | 2652.3 | 2656.2 | 3.8 |
| 6606 | Recognition of Faith | 6 | completed | 2656.8 | 2660.1 | 3.3 |
| 6610 | Glitterfur Assistance | 6 | completed | 2661.1 | 2868.4 | 207.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2869.0 | 2896.0 | 27.0 |
| 6785 | Boon of Hydris | 6 | completed | 2897.1 | 2899.6 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 2900.8 | 2902.3 | 1.5 |
| 3165 | Bloodrush | 6 | completed | 2902.9 | 3067.3 | 164.5 |
| 3167 | Scent of Blood | 6 | completed | 3086.9 | 3140.7 | 53.8 |
| 3170 | Blood for Blood | 6 | completed | 3141.5 | 3147.6 | 6.2 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 3148.2 | 3154.6 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 3155.2 | 3155.8 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 3156.4 | 3158.2 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 3158.9 | 3160.7 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 3161.6 | 3163.7 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3164.3 | 3165.8 | 1.5 |
| 3295 | Survival of the Fittest | 6 | completed | 3166.7 | 3168.9 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 3169.6 | 3171.4 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 3172.1 | 3432.7 | 260.6 |
| 3297 | Eaten! | 7 | completed | 3433.3 | 3436.1 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 3436.7 | 3437.7 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 3438.3 | 3618.6 | 180.3 |
| 3304 | Tamolo's Necromojo | 7 | completed | 3619.2 | 3639.8 | 20.7 |
| 5799 | The Staff and the Shaman | 7 | completed | 3640.4 | 3641.4 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 3642.4 | 3653.1 | 10.7 |
| 3179 | Totem Raider | 7 | completed | 3654.0 | 3662.6 | 8.6 |
| 6334 | Surface-to-Air | 7 | completed | 3663.7 | 3667.3 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 3668.5 | 3673.9 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 3676.5 | 3683.3 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 3683.9 | 3845.2 | 161.3 |
| 6594 | Hearts To Grow | 7 | completed | 3865.0 | 3871.8 | 6.8 |
| 6779 | No Refunds | 7 | completed | 3872.7 | 3875.3 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 3875.9 | 3881.3 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 3882.3 | 3882.9 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 3883.5 | 3889.8 | 6.3 |
| 6588 | Fair Trade | 7 | completed | 3890.4 | 3893.1 | 2.8 |
| 6589 | Treacherous Territory | 7 | completed | 3894.2 | 3895.6 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 3896.2 | 3903.7 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 3904.3 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 3918.0 | 3918.6 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 3919.3 | 3947.0 | 27.7 |
| 6582 | Dangerous Highlands | 8 | completed | 3947.6 | 4283.3 | 335.8 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 4284.0 | 4295.7 | 11.7 |
| 6581 | Better Than This | 8 | completed | 4296.3 | 4306.7 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 4307.8 | 4308.4 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 4309.6 | 4311.6 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 4312.3 | 4312.9 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 4313.5 | 4314.6 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 4315.2 | 4479.2 | 164.1 |
| 5607 | Capture the Mercenary | 8 | completed | 4479.9 | 4484.2 | 4.3 |
| 5608 | What's Mine is Mine | 8 | completed | 4484.8 | 4549.8 | 65.0 |
| 3163 | A Captive Audience | 8 | completed | 4550.4 | 4553.1 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 4553.7 | 4554.6 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 4555.4 | 4558.9 | 3.5 |
| 3160 | Cornered Prey | 8 | completed | 4559.5 | 4571.7 | 12.2 |
| 3507 | Chua Troubles | 9 | completed | 4572.4 | 4573.5 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 4574.2 | 4575.1 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 4575.7 | 4820.8 | 245.1 |
| 5758 | Mitey Infestation | 9 | completed | 4821.5 | 5082.4 | 260.9 |
| 5752 | Breaking Eggs | 9 | completed | 5083.0 | 5091.0 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 5091.7 | 5358.6 | 267.0 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 5359.3 | 5376.1 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 5376.9 | 5380.1 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 5380.7 | 5596.3 | 215.6 |
| 5694 | Fragments of the Past | 9 | completed | 5597.9 | 5911.8 | 313.9 |
| 5695 | Powering the Fail-Safe | 9 | completed | 5912.4 | 5919.4 | 7.0 |
| 5696 | Terminated! | 9 | completed | 5920.0 | 5925.2 | 5.2 |
| 5625 | Small Modifications | 9 | completed | 5926.4 | 6080.9 | 154.4 |
| 5626 | The Carnivorizor | 9 | completed | 6081.5 | 6123.4 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 6124.0 | 6128.4 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 6129.0 | 6157.3 | 28.3 |
| 7016 |  | 9 | completed | 6158.4 | 6159.6 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 6160.8 | 6165.7 | 4.8 |
| 6887 | Out For Lunch | 9 | completed | 6166.5 | 6175.5 | 9.0 |
| 6888 | Kill Them All... for Science | 9 | completed | 6176.1 | 6548.0 | 371.9 |
| 6891 | Bug Zapper | 9 | completed | 6548.6 | 6551.7 | 3.1 |
| 6892 | Pincer Business | 9 | completed | 6552.3 | 6554.9 | 2.6 |
| 6889 | Better, Faster, Stronger | 9 | completed | 6555.5 | 6559.9 | 4.3 |
| 6597 | Raving Ravenok | 9 | completed | 6560.7 | 6570.0 | 9.4 |
| 6598 | A Bad Snog | 9 | completed | 6570.9 | 6935.0 | 364.2 |
| 6893 | Egg-Septional Coordination | 9 | completed | 6936.0 | 6946.1 | 10.0 |
| 6908 | Exciting Discoveries | 10 | completed | 6947.0 | 6948.0 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 6948.7 | 7253.5 | 304.9 |
| 6911 | Creepy Origins | 10 | completed | 7254.2 | 7261.8 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 7262.5 | 7308.9 | 46.4 |
| 6913 | Seeing is Believing | 10 | completed | 7309.5 | 7365.2 | 55.7 |
| 6916 | Ultrasonic Barriers | 10 | completed | 7365.8 | 7397.2 | 31.4 |
| 6914 | Security Protocol | 10 | completed | 7417.0 | 7673.2 | 256.3 |
| 6915 | Antiquities Below the Soil | 10 | completed | 7674.1 | 7686.5 | 12.4 |
| 6917 | Power It Up | 10 | completed | 7687.1 | 7696.9 | 9.7 |
| 6918 | Unnatural Selection | 10 | completed | 7698.8 | 8024.4 | 325.6 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 8025.8 | 8026.6 | 0.7 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 8028.0 | 8029.7 | 1.6 |
| 5510 | Diplomatic Preparations | 10 | completed | 8030.5 | 8207.1 | 176.6 |
| 5511 | Hostile Negotiations | 10 | completed | 8207.9 | 8212.1 | 4.2 |
| 5512 | Rescue the Emissaries | 10 | completed | 8212.9 | 8213.9 | 1.0 |
| 5517 | Autarka's Response | 10 | completed | 8214.7 | 8813.6 | 598.9 |
| 5519 | Picking up the Pieces  | 10 | completed | 8814.5 | 8820.7 | 6.2 |
| 5513 | Challenge the Strongest | 10 | completed | 8821.8 | 8974.3 | 152.5 |
| 5514 | Innovative Methods | 10 | completed | 8975.1 | 9046.6 | 71.5 |
| 5515 | Secrets of the Falkrin | 10 | completed | 9047.4 | 9102.2 | 54.8 |
| 5632 | Cause and Defect | 10 | completed | 9103.4 | 9133.8 | 30.4 |
| 5688 | Zamm in a Jam | 10 | completed | 9153.9 | 9602.7 | 448.8 |
| 3509 | An Aurin Infestation | 11 | completed | 9603.5 | 9889.4 | 285.9 |
| 5633 | Into the Wild | 11 | completed | 9890.3 | 9897.9 | 7.6 |
| 5634 | Wildwood Terraformer | 11 | accepted | 9898.8 |  |  |
| 3645 |  | 11 | accepted | 9967.6 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 9969.3 | 10006.5 | 37.2 |
| 5521 | Primal Air Energies | 11 | completed | 10007.8 | 10015.1 | 7.2 |
| 5520 | Demoralize Them | 11 | completed | 10015.9 | 10055.5 | 39.6 |
| 7047 | Mine Control | 11 | completed | 10076.0 | 10129.4 | 53.4 |
| 7031 | Augmentations for Analysis | 11 | completed | 10149.8 | 10179.5 | 29.7 |
| 6885 | Language of the Gods | 11 | completed | 10180.6 | 10193.8 | 13.2 |
| 6878 | Deciphering the Unknown | 11 | completed | 10194.8 | 10198.7 | 3.9 |
| 6879 | Blackout | 11 | completed | 10199.5 | 10304.9 | 105.4 |
| 6884 | Keep Them Separated | 11 | completed | 10324.9 | 10678.5 | 353.6 |
| 6880 | Fade from Black | 11 | completed | 10679.6 | 10818.0 | 138.4 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 10818.9 | 10888.1 | 69.3 |
| 6882 | Blinding Light | 11 | accepted | 10889.0 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 10923.8 | 10963.2 | 39.4 |
| 6648 | A Vigilant Defense | 12 | completed | 10964.4 | 10968.6 | 4.2 |
| 6649 | Into the Woods | 12 | completed | 10969.4 | 10976.3 | 6.9 |
| 6650 | Scientific Method | 12 | completed | 10977.1 | 11216.0 | 238.8 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 11217.1 | 11240.7 | 23.7 |
| 6814 | Delayed Delivery | 12 | completed | 11260.6 | 11280.9 | 20.4 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 11300.8 | 11393.4 | 92.6 |
| 6652 | Planned Fallout | 12 | completed | 11394.2 | 11407.3 | 13.1 |
| 6806 | Quarantine Enforcement | 12 | completed | 11408.1 | 11570.4 | 162.3 |
| 6653 | The Antidote | 12 | completed | 11571.2 | 11616.0 | 44.7 |
| 6737 | An Act of Aggression | 12 | completed | 11617.2 | 11736.2 | 119.0 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 11737.0 | 11737.8 | 0.8 |
| 6612 | Sobering Up | 12 | completed | 11738.5 | 11748.4 | 9.9 |
| 6615 | Ravenok Menace | 12 | completed | 11749.2 | 11907.8 | 158.6 |
| 6613 | Locating the Crash Site | 12 | completed | 11908.6 | 11923.7 | 15.1 |
| 6617 | Identifying the Deceased | 12 | completed | 11924.5 | 11952.4 | 27.9 |
| 6644 | Copperworth Village | 12 | completed | 11953.2 | 11966.0 | 12.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 11966.8 | 12023.5 | 56.8 |
| 6734 | Knock Knock | 12 | completed | 12024.3 | 12045.5 | 21.1 |
| 6632 | Tall Tales | 12 | completed | 12046.3 | 12047.5 | 1.2 |
| 6636 | Ikthian Insights | 12 | completed | 12048.3 | 12075.8 | 27.5 |
| 6634 | Unidentified Flying Object | 12 | completed | 12076.6 | 12081.0 | 4.5 |
| 6635 | Dead End | 12 | completed | 12081.8 | 12252.8 | 171.0 |
| 6616 | Scaring the Scavengers | 12 | completed | 12273.1 | 12323.6 | 50.4 |
| 6037 | Firewalker SOS | 12 | completed | 12344.0 | 12424.2 | 80.2 |
| 6045 | Hunting the Mercenary | 12 | completed | 12444.0 | 12550.4 | 106.5 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 12570.3 | 12711.9 | 141.6 |
| 6047 | The Root of Treachery | 12 | completed | 12712.8 | 12716.7 | 4.0 |
| 6052 | Up in Flames | 12 | completed | 12717.9 | 12725.6 | 7.6 |
| 5924 | A Shocking Solution | 12 | completed | 12726.4 | 12844.1 | 117.7 |
| 5881 | Conservation Efforts | 12 | completed | 12844.9 | 12877.6 | 32.7 |
| 5911 | Lost Mammodin | 12 | completed | 12878.4 | 12884.0 | 5.7 |
| 5914 | Delivering the Bad News | 12 | completed | 12884.8 | 12937.8 | 52.9 |
| 5915 | Poacher Hunt | 12 | completed | 12957.6 | 12998.8 | 41.2 |
| 5921 | Hunters Become Hunted | 12 | completed | 13018.6 | 13229.5 | 210.9 |
| 5922 | What Must Be Done | 12 | completed | 13230.3 | 13251.6 | 21.3 |
| 3622 | A Grave Threat | 13 | completed | 13252.8 | 13253.8 | 1.0 |
| 5883 | Honor the Dead | 13 | completed | 13254.6 | 13260.2 | 5.6 |
| 5925 | A Meeting in Darkness | 13 | completed | 13261.0 | 13268.7 | 7.7 |
| 5926 | Righteous Fury | 13 | completed | 13269.5 | 13806.8 | 537.3 |
| 5927 | A Violent End | 13 | completed | 13807.6 | 13885.6 | 78.0 |
| 3655 | Collecting Bones | 13 | completed | 13905.6 | 13975.4 | 69.8 |
| 3651 | Stick It to Them! | 13 | completed | 13995.5 | 14254.0 | 258.5 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [24439]; objective text: "Return the Eldan Power Crystals to the $m(creature=24439)"; progress 0/3 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 7
- action_set_in_combat: 303
- action_set_updates: 6
- activations: 448
- amps_taken: 8
- bags_full: 358
- cast_refused_0xA7: 152
- cast_refused_0xF: 44
- casts: 6998
- client_packets_received: 349024
- combat_log_entries: 20752
- creatures_avoided: 2
- csi_answered: 73
- deaths: 31
- doors: 43
- equipped_upgrades: 2
- events_not_started: 1
- fight_notes: 37
- fight_seconds: 7124
- fight_secs_died: 147
- fight_secs_futile: 731
- fight_secs_killed: 6246
- fights_died: 6
- fights_futile: 31
- fights_killed: 379
- fights_unfinished: 37
- group_quests_skipped: 9
- heals_cast: 266
- holdouts_ended: 3
- holocrypt_wakes: 18
- junk_deleted: 10
- kills: 379
- loot_granted: 785
- loot_offered: 785
- objective_attempts: 369
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 8
- quest_ability_casts: 58
- quests_completed: 186
- repairs: 7
- repairs_refused: 2
- rest_heals: 692
- retreats: 12
- server_warnings_by_tag: {'Ability': 310, 'Repair': 2, 'Terrain': 1}
- shields_cast: 274
- spells_started: 29194
- teleports: 71
- time_combat_s: 7344
- time_dialog_s: 119
- time_housekeeping_s: 55
- time_loot_s: 326
- time_overhead_s: 905
- time_pump_s: 14033
- time_recover_s: 4077
- time_side_s: 52
- time_stuck_s: 22
- time_travel_s: 482
- time_using_s: 895
- vacuums: 368
- xp_kill: 28991
- xp_kill_events: 409
- xp_other: 456
- xp_quest: 70678
- xp_rest_bonus: 0
- zone_changes: 356
