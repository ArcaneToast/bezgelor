# Day one: engineer (Dominion), strict mode, 2026-10-23

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `33a035f8` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 8309.2 s (budget 14400 s) |
| Quests | 185 completed of 189 attempted |
| Deaths | 12 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.8 |
| 4 | 198.6 |
| 5 | 1298.4 |
| 6 | 1897.1 |
| 7 | 2167.0 |
| 8 | 2466.9 |
| 9 | 2981.9 |
| 10 | 3706.2 |
| 11 | 4301.8 |
| 12 | 5215.2 |
| 13 | 6291.8 |
| 14 | 7250.3 |
| 15 | 8308.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 9.4 | 65.8 | 56.4 |
| 5856 | Find Artemis Zin | 3 | completed | 66.4 | 131.5 | 65.1 |
| 5857 | Eldan Insecurity | 3 | completed | 132.2 | 156.1 | 23.9 |
| 5867 | Rerouting Power | 3 | completed | 156.7 | 161.0 | 4.3 |
| 5868 | Enter the Station | 3 | completed | 161.6 | 167.0 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 167.5 | 168.3 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 169.5 | 170.1 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 170.8 | 171.5 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 172.2 | 172.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 173.7 | 174.3 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 175.1 | 198.4 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 199.9 | 200.4 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 201.6 | 305.2 | 103.6 |
| 5860 | Automated Repairs | 4 | completed | 305.9 | 346.5 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 347.1 | 599.8 | 252.7 |
| 5861 | Unlocking Knowledge | 4 | completed | 600.5 | 601.0 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 601.6 | 603.0 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 603.6 | 1134.0 | 530.4 |
| 5865 | Lost in the Fog | 5 | completed | 1134.7 | 1151.1 | 16.4 |
| 5864 | Unwelcome Guests | 5 | completed | 1152.8 | 1298.4 | 145.6 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1299.2 | 1299.7 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1301.4 | 1661.3 | 359.8 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1662.0 | 1673.1 | 11.1 |
| 6602 | First Impressions | 6 | completed | 1673.8 | 1674.4 | 0.6 |
| 6603 | Lightreach Mission | 6 | completed | 1675.0 | 1901.4 | 226.4 |
| 6607 | Heightened Security | 6 | completed | 1675.6 | 1749.7 | 74.1 |
| 6608 | Building Up the Mission | 6 | completed | 1751.6 | 1897.1 | 145.5 |
| 6609 | Mysteries from the Lake | 6 | completed | 1898.0 | 1900.6 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1902.8 | 1911.9 | 9.1 |
| 6605 | Against All Odds | 6 | completed | 1912.4 | 1916.4 | 4.0 |
| 6606 | Recognition of Faith | 6 | completed | 1917.1 | 1920.3 | 3.2 |
| 10069 | Support Training: Tanking | 6 | completed | 1922.4 | 1944.0 | 21.5 |
| 6785 | Boon of Hydris | 6 | completed | 1944.9 | 1949.0 | 4.1 |
| 6610 | Glitterfur Assistance | 6 | completed | 1950.2 | 2050.3 | 100.1 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2052.2 | 2066.1 | 13.9 |
| 9453 | Venture into Deradune! | 6 | completed | 2067.3 | 2068.6 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 2069.2 | 2134.1 | 64.9 |
| 3167 | Scent of Blood | 6 | completed | 2135.6 | 2168.4 | 32.8 |
| 3170 | Blood for Blood | 6 | completed | 2169.0 | 2178.1 | 9.1 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2179.6 | 2185.9 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 2186.5 | 2187.1 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2187.7 | 2189.5 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2190.1 | 2193.0 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2193.8 | 2195.9 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2197.5 | 2199.0 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 2200.2 | 2202.3 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 2203.0 | 2204.8 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2205.6 | 2316.8 | 111.1 |
| 3297 | Eaten! | 7 | completed | 2317.4 | 2320.2 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 2321.7 | 2322.6 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2323.2 | 2451.4 | 128.2 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2452.0 | 2466.8 | 14.8 |
| 5799 | The Staff and the Shaman | 7 | completed | 2467.5 | 2468.5 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2469.7 | 2480.2 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 2481.2 | 2489.8 | 8.6 |
| 6334 | Surface-to-Air | 7 | completed | 2490.9 | 2494.6 | 3.7 |
| 6485 | Unstable Accelerite | 7 | completed | 2496.6 | 2502.0 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 2504.6 | 2521.4 | 16.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2522.0 | 2585.7 | 63.7 |
| 6594 | Hearts To Grow | 7 | completed | 2586.5 | 2595.3 | 8.8 |
| 6779 | No Refunds | 7 | completed | 2596.4 | 2599.0 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2599.6 | 2605.0 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2607.5 | 2608.1 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2608.7 | 2621.0 | 12.3 |
| 6588 | Fair Trade | 7 | completed | 2621.8 | 2743.3 | 121.5 |
| 6589 | Treacherous Territory | 7 | completed | 2744.3 | 2745.8 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2746.4 | 2763.9 | 17.6 |
| 6591 | The Face of Justice | 7 | accepted | 2764.5 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2778.3 | 2778.8 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2779.5 | 2796.1 | 16.6 |
| 6582 | Dangerous Highlands | 8 | completed | 2796.8 | 2981.7 | 184.9 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2982.6 | 3001.5 | 18.9 |
| 6581 | Better Than This | 8 | completed | 3002.1 | 3028.6 | 26.4 |
| 6599 | Shrine of the Masters | 8 | completed | 3029.8 | 3030.4 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 3031.6 | 3033.6 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 3035.0 | 3035.7 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 3036.3 | 3037.3 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 3038.0 | 3144.3 | 106.4 |
| 5607 | Capture the Mercenary | 8 | completed | 3144.9 | 3151.2 | 6.3 |
| 5608 | What's Mine is Mine | 8 | completed | 3152.7 | 3196.6 | 43.9 |
| 3163 | A Captive Audience | 8 | completed | 3198.1 | 3200.8 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3201.4 | 3202.2 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3203.1 | 3206.5 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 3207.1 | 3233.2 | 26.1 |
| 3507 | Chua Troubles | 9 | completed | 3234.8 | 3236.0 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 3236.6 | 3237.5 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 3238.1 | 3462.4 | 224.3 |
| 5758 | Mitey Infestation | 9 | completed | 3463.0 | 3685.6 | 222.7 |
| 5752 | Breaking Eggs | 9 | completed | 3686.3 | 3706.2 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 3707.0 | 3863.2 | 156.2 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3864.7 | 3881.5 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 3882.2 | 3885.4 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3886.1 | 4062.9 | 176.8 |
| 5694 | Fragments of the Past | 9 | completed | 4064.4 | 4095.7 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 4096.3 | 4103.1 | 6.9 |
| 5696 | Terminated! | 9 | completed | 4103.7 | 4112.9 | 9.1 |
| 5625 | Small Modifications | 9 | completed | 4114.4 | 4229.7 | 115.3 |
| 5626 | The Carnivorizor | 9 | completed | 4230.3 | 4272.2 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 4272.9 | 4280.2 | 7.3 |
| 5628 | Huge Success! | 9 | completed | 4280.8 | 4301.6 | 20.8 |
| 7016 |  | 9 | completed | 4303.1 | 4304.0 | 0.9 |
| 6890 | Lost In The Woods | 9 | completed | 4305.3 | 4314.1 | 8.8 |
| 6887 | Out For Lunch | 9 | completed | 4314.7 | 4323.4 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 4325.2 | 4541.8 | 216.6 |
| 6891 | Bug Zapper | 9 | completed | 4542.4 | 4547.5 | 5.1 |
| 6892 | Pincer Business | 9 | completed | 4548.1 | 4550.6 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4551.2 | 4557.6 | 6.3 |
| 6597 | Raving Ravenok | 9 | completed | 4559.6 | 4568.9 | 9.3 |
| 6598 | A Bad Snog | 9 | completed | 4571.0 | 4841.3 | 270.3 |
| 6893 | Egg-Septional Coordination | 9 | completed | 4843.6 | 4867.5 | 24.0 |
| 6908 | Exciting Discoveries | 10 | completed | 4868.5 | 4869.5 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 4870.1 | 4993.1 | 123.0 |
| 6911 | Creepy Origins | 10 | completed | 4993.7 | 5001.2 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 5001.9 | 5021.5 | 19.6 |
| 6913 | Seeing is Believing | 10 | completed | 5022.1 | 5064.1 | 42.1 |
| 6916 | Ultrasonic Barriers | 10 | completed | 5066.0 | 5078.3 | 12.3 |
| 6914 | Security Protocol | 10 | completed | 5078.9 | 5216.2 | 137.3 |
| 6915 | Antiquities Below the Soil | 10 | completed | 5217.0 | 5243.4 | 26.3 |
| 6917 | Power It Up | 10 | completed | 5244.0 | 5265.7 | 21.7 |
| 6918 | Unnatural Selection | 10 | completed | 5267.4 | 5520.8 | 253.4 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 5522.0 | 5522.6 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 5525.1 | 5526.4 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 5527.0 | 5626.0 | 99.0 |
| 5511 | Hostile Negotiations | 10 | completed | 5626.6 | 5632.2 | 5.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 5633.0 | 5633.8 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 5634.5 | 5816.1 | 181.7 |
| 5519 | Picking up the Pieces  | 10 | completed | 5816.8 | 5828.2 | 11.4 |
| 5513 | Challenge the Strongest | 10 | completed | 5829.1 | 5962.5 | 133.4 |
| 5514 | Innovative Methods | 10 | completed | 5963.1 | 5977.0 | 13.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 5977.6 | 6001.1 | 23.5 |
| 5632 | Cause and Defect | 10 | completed | 6002.2 | 6023.9 | 21.7 |
| 5688 | Zamm in a Jam | 10 | completed | 6024.8 | 6198.8 | 174.0 |
| 3509 | An Aurin Infestation | 11 | completed | 6199.4 | 6255.9 | 56.5 |
| 5633 | Into the Wild | 11 | completed | 6256.5 | 6263.4 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | completed | 6264.1 | 6291.8 | 27.7 |
| 5650 | The Guardian of the Grove | 11 | completed | 6292.9 | 6340.3 | 47.5 |
| 5521 | Primal Air Energies | 11 | completed | 6341.6 | 6356.4 | 14.8 |
| 5520 | Demoralize Them | 11 | completed | 6357.0 | 6377.0 | 20.0 |
| 3645 |  | 11 | accepted | 6378.2 |  |  |
| 6878 | Deciphering the Unknown | 11 | completed | 6379.4 | 6468.5 | 89.1 |
| 6879 | Blackout | 11 | completed | 6469.2 | 6507.7 | 38.5 |
| 6884 | Keep Them Separated | 11 | completed | 6508.3 | 6682.6 | 174.3 |
| 6885 | Language of the Gods | 11 | completed | 6683.2 | 6695.1 | 11.9 |
| 6880 | Fade from Black | 11 | completed | 6696.1 | 6732.7 | 36.6 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 6733.3 | 6776.4 | 43.2 |
| 6882 | Blinding Light | 11 | accepted | 6777.1 |  |  |
| 7047 | Mine Control | 11 | completed | 6801.8 | 6816.2 | 14.3 |
| 7031 | Augmentations for Analysis | 11 | completed | 6817.1 | 6825.1 | 8.0 |
| 6656 | Baiting the Giant | 12 | completed | 6826.5 | 6847.1 | 20.5 |
| 6648 | A Vigilant Defense | 12 | completed | 6848.0 | 6854.5 | 6.4 |
| 6649 | Into the Woods | 12 | completed | 6855.1 | 6865.2 | 10.1 |
| 6650 | Scientific Method | 12 | completed | 6865.8 | 6975.8 | 110.0 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 6977.0 | 6987.3 | 10.3 |
| 6814 | Delayed Delivery | 12 | completed | 6987.9 | 6989.1 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 6989.7 | 7021.4 | 31.6 |
| 6652 | Planned Fallout | 12 | completed | 7022.0 | 7058.5 | 36.5 |
| 6806 | Quarantine Enforcement | 12 | completed | 7059.2 | 7150.6 | 91.4 |
| 6653 | The Antidote | 12 | completed | 7151.2 | 7166.8 | 15.6 |
| 6737 | An Act of Aggression | 12 | completed | 7168.0 | 7250.3 | 82.3 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 7251.1 | 7251.7 | 0.6 |
| 6612 | Sobering Up | 12 | completed | 7252.4 | 7263.3 | 10.9 |
| 6615 | Ravenok Menace | 12 | completed | 7263.9 | 7377.3 | 113.4 |
| 6613 | Locating the Crash Site | 12 | completed | 7377.9 | 7392.0 | 14.1 |
| 6617 | Identifying the Deceased | 12 | completed | 7392.7 | 7420.2 | 27.6 |
| 6644 | Copperworth Village | 12 | completed | 7420.9 | 7432.5 | 11.6 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 7433.2 | 7489.6 | 56.4 |
| 6734 | Knock Knock | 12 | completed | 7490.3 | 7506.3 | 16.1 |
| 6632 | Tall Tales | 12 | completed | 7507.1 | 7508.2 | 1.1 |
| 6636 | Ikthian Insights | 12 | completed | 7508.9 | 7533.7 | 24.8 |
| 6634 | Unidentified Flying Object | 12 | completed | 7534.3 | 7541.3 | 7.0 |
| 6635 | Dead End | 12 | completed | 7542.8 | 7638.0 | 95.3 |
| 6616 | Scaring the Scavengers | 12 | completed | 7639.1 | 7651.6 | 12.5 |
| 6037 | Firewalker SOS | 12 | completed | 7652.8 | 7676.9 | 24.1 |
| 6045 | Hunting the Mercenary | 12 | completed | 7677.5 | 7687.9 | 10.4 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 7688.6 | 7756.9 | 68.3 |
| 6047 | The Root of Treachery | 12 | completed | 7757.7 | 7761.2 | 3.5 |
| 6052 | Up in Flames | 12 | completed | 7762.2 | 7779.6 | 17.3 |
| 5924 | A Shocking Solution | 12 | completed | 7781.0 | 7857.7 | 76.7 |
| 5881 | Conservation Efforts | 12 | completed | 7858.4 | 7870.8 | 12.4 |
| 5911 | Lost Mammodin | 12 | completed | 7871.4 | 7876.7 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 7877.3 | 7891.3 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 7891.9 | 7894.8 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 7895.4 | 8004.8 | 109.4 |
| 5922 | What Must Be Done | 12 | completed | 8005.5 | 8018.3 | 12.9 |
| 3622 | A Grave Threat | 13 | completed | 8020.2 | 8021.0 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 8021.7 | 8032.8 | 11.2 |
| 5925 | A Meeting in Darkness | 13 | completed | 8033.5 | 8040.6 | 7.1 |
| 5926 | Righteous Fury | 13 | completed | 8041.2 | 8285.3 | 244.1 |
| 5927 | A Violent End | 13 | achieved | 8286.0 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |

## Counters

- action_set_updates: 10
- activations: 455
- amps_taken: 12
- bags_equipped: 1
- bags_full: 197
- cast_refused_0x33: 49
- cast_refused_0xD: 151
- cast_refused_0xF: 5
- casts: 3782
- client_packets_received: 364574
- combat_log_entries: 12877
- csi_answered: 74
- deaths: 12
- doors: 49
- equipped_upgrades: 20
- events_not_started: 1
- fight_notes: 1
- fight_seconds: 4352
- fight_secs_futile: 10
- fight_secs_goal: 13
- fight_secs_killed: 4329
- fights_futile: 1
- fights_goal: 2
- fights_killed: 393
- fights_unfinished: 3
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 4
- items_discarded: 283
- items_sold: 69
- junk_deleted: 204
- kills: 393
- loot_granted: 809
- loot_offered: 810
- objective_attempts: 348
- path_missions_completed: 1
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 17
- quests_completed: 185
- repairs: 4
- retreats: 1
- server_warnings_by_tag: {'Terrain': 2}
- spells_started: 15862
- teleports: 56
- time_combat_s: 4529
- time_dialog_s: 117
- time_housekeeping_s: 69
- time_loot_s: 337
- time_overhead_s: 706
- time_pump_s: 8174
- time_recover_s: 737
- time_side_s: 55
- time_stuck_s: 10
- time_travel_s: 397
- time_using_s: 1362
- training_room_entries: 1
- turn_in_room_made: 3
- vacuums: 383
- xp_kill: 29969
- xp_kill_events: 401
- xp_other: 456
- xp_quest: 69792
- xp_rest_bonus: 0
- zone_changes: 385
