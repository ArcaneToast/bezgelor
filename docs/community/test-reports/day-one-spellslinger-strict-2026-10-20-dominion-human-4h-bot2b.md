# Day one: spellslinger (Dominion), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `9aae214e` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 14460.4 s (budget 14400 s) |
| Quests | 180 completed of 189 attempted |
| Deaths | 31 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.7 |
| 4 | 244.5 |
| 5 | 1466.8 |
| 6 | 2251.1 |
| 7 | 2735.9 |
| 8 | 3241.9 |
| 9 | 3848.7 |
| 10 | 5003.9 |
| 11 | 6348.9 |
| 12 | 8429.9 |
| 13 | 11070.1 |
| 14 | 12532.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.2 | 78.8 | 70.6 |
| 5856 | Find Artemis Zin | 3 | completed | 79.4 | 203.5 | 124.1 |
| 5857 | Eldan Insecurity | 3 | completed | 204.1 | 216.0 | 12.0 |
| 5867 | Rerouting Power | 3 | completed | 216.6 | 221.0 | 4.4 |
| 5868 | Enter the Station | 3 | completed | 221.5 | 227.2 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 227.7 | 228.3 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 229.4 | 230.1 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 230.8 | 231.5 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 232.2 | 232.7 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 233.7 | 234.3 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 235.1 | 244.4 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 245.9 | 246.4 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 247.6 | 352.0 | 104.4 |
| 5860 | Automated Repairs | 4 | completed | 352.5 | 377.4 | 24.9 |
| 5959 | The Key to Power | 4 | completed | 378.0 | 652.2 | 274.2 |
| 5861 | Unlocking Knowledge | 4 | completed | 652.8 | 653.3 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 653.9 | 1063.1 | 409.2 |
| 8826 | The Elder Cube | 4 | completed | 1063.7 | 1065.1 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 1065.6 | 1082.3 | 16.6 |
| 5864 | Unwelcome Guests | 5 | completed | 1083.9 | 1466.8 | 382.8 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1467.6 | 1468.1 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1469.8 | 1537.2 | 67.4 |
| 6602 | First Impressions | 6 | completed | 1537.8 | 1874.2 | 336.4 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1874.8 | 1885.9 | 11.1 |
| 6603 | Lightreach Mission | 6 | completed | 1886.5 | 2251.7 | 365.2 |
| 6607 | Heightened Security | 6 | completed | 1887.2 | 2034.6 | 147.4 |
| 6608 | Building Up the Mission | 6 | completed | 2035.4 | 2247.7 | 212.2 |
| 6609 | Mysteries from the Lake | 6 | completed | 2248.5 | 2251.1 | 2.7 |
| 6604 | Vigilance | 6 | completed | 2252.3 | 2259.4 | 7.1 |
| 6605 | Against All Odds | 6 | completed | 2260.0 | 2263.8 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 2264.5 | 2267.8 | 3.3 |
| 6610 | Glitterfur Assistance | 6 | completed | 2268.7 | 2496.8 | 228.1 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2497.4 | 2505.3 | 8.0 |
| 6785 | Boon of Hydris | 6 | completed | 2506.4 | 2508.9 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 2510.1 | 2511.5 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 2512.1 | 2677.0 | 164.9 |
| 3167 | Scent of Blood | 6 | completed | 2677.6 | 2729.7 | 52.1 |
| 3170 | Blood for Blood | 6 | completed | 2730.3 | 2735.9 | 5.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2736.7 | 2743.3 | 6.7 |
| 3395 | A Skull Without a Home | 6 | completed | 2743.9 | 2744.6 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2745.2 | 2747.0 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2747.6 | 2749.4 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2750.3 | 2752.4 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2753.1 | 2754.5 | 1.5 |
| 3295 | Survival of the Fittest | 6 | completed | 2755.5 | 2757.7 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 2758.4 | 2760.2 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2760.9 | 3015.7 | 254.8 |
| 3297 | Eaten! | 7 | completed | 3016.3 | 3019.1 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 3019.8 | 3020.8 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 3021.4 | 3217.0 | 195.7 |
| 3304 | Tamolo's Necromojo | 7 | completed | 3217.7 | 3240.2 | 22.6 |
| 5799 | The Staff and the Shaman | 7 | completed | 3240.9 | 3241.8 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 3242.9 | 3253.6 | 10.7 |
| 3179 | Totem Raider | 7 | completed | 3254.4 | 3262.8 | 8.4 |
| 6334 | Surface-to-Air | 7 | completed | 3264.0 | 3267.6 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 3268.8 | 3274.2 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 3276.9 | 3283.6 | 6.8 |
| 6592 | Mouths To Feed  | 7 | completed | 3284.3 | 3417.5 | 133.2 |
| 6594 | Hearts To Grow | 7 | completed | 3418.2 | 3425.0 | 6.8 |
| 6779 | No Refunds | 7 | completed | 3426.0 | 3428.6 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 3429.2 | 3434.6 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 3435.6 | 3436.2 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 3436.9 | 3443.2 | 6.4 |
| 6588 | Fair Trade | 7 | completed | 3443.8 | 3446.6 | 2.8 |
| 6589 | Treacherous Territory | 7 | completed | 3447.7 | 3449.1 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 3449.8 | 3457.3 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 3457.9 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 3471.7 | 3472.3 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 3473.0 | 3500.9 | 28.0 |
| 6582 | Dangerous Highlands | 8 | completed | 3501.6 | 3820.5 | 318.9 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 3821.1 | 3832.9 | 11.8 |
| 6581 | Better Than This | 8 | completed | 3833.5 | 3843.9 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 3844.8 | 3845.4 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 3846.7 | 3848.7 | 2.1 |
| 3369 | Clanlord Makaza | 8 | completed | 3849.5 | 3850.1 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 3850.7 | 3851.8 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 3852.4 | 4009.4 | 157.0 |
| 5607 | Capture the Mercenary | 8 | completed | 4010.0 | 4014.4 | 4.4 |
| 5608 | What's Mine is Mine | 8 | completed | 4015.0 | 4144.5 | 129.4 |
| 3163 | A Captive Audience | 8 | completed | 4145.1 | 4147.8 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 4148.4 | 4149.2 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 4150.0 | 4153.5 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 4154.1 | 4166.3 | 12.2 |
| 3507 | Chua Troubles | 9 | completed | 4166.9 | 4168.1 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 4168.7 | 4169.6 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 4170.3 | 4430.8 | 260.5 |
| 5758 | Mitey Infestation | 9 | completed | 4431.4 | 4705.1 | 273.7 |
| 5752 | Breaking Eggs | 9 | completed | 4724.8 | 4770.7 | 46.0 |
| 5751 | Venom Sacs | 9 | completed | 4790.4 | 5147.7 | 357.3 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 5148.5 | 5165.5 | 17.1 |
| 5693 | Into the Lab Below | 9 | completed | 5166.4 | 5170.0 | 3.5 |
| 5698 | Terminite Tissue Trial | 9 | completed | 5170.7 | 5500.5 | 329.8 |
| 5694 | Fragments of the Past | 9 | accepted | 5502.2 |  |  |
| 5625 | Small Modifications | 9 | completed | 5507.2 | 5764.3 | 257.1 |
| 5626 | The Carnivorizor | 9 | completed | 5765.1 | 5826.3 | 61.2 |
| 5627 | Rogue Razortails | 9 | completed | 5827.1 | 5831.7 | 4.6 |
| 5628 | Huge Success! | 9 | completed | 5832.4 | 5881.4 | 49.0 |
| 7016 |  | 9 | completed | 5883.5 | 5884.8 | 1.3 |
| 6890 | Lost In The Woods | 9 | completed | 5886.1 | 5891.6 | 5.4 |
| 6887 | Out For Lunch | 9 | completed | 5892.4 | 5901.3 | 9.0 |
| 6888 | Kill Them All... for Science | 9 | completed | 5902.1 | 6348.9 | 446.8 |
| 6891 | Bug Zapper | 9 | completed | 6349.6 | 6353.2 | 3.5 |
| 6892 | Pincer Business | 9 | completed | 6353.9 | 6356.8 | 2.8 |
| 6889 | Better, Faster, Stronger | 9 | completed | 6357.5 | 6362.3 | 4.8 |
| 6597 | Raving Ravenok | 9 | completed | 6363.2 | 6373.0 | 9.8 |
| 6598 | A Bad Snog | 9 | completed | 6374.0 | 6837.6 | 463.6 |
| 6893 | Egg-Septional Coordination | 9 | completed | 6838.7 | 6849.0 | 10.3 |
| 6908 | Exciting Discoveries | 10 | completed | 6850.1 | 6851.3 | 1.1 |
| 6910 | The Datacube Tells All | 10 | completed | 6852.0 | 7213.9 | 361.8 |
| 6911 | Creepy Origins | 10 | completed | 7214.6 | 7222.6 | 8.0 |
| 6912 | Lost in Translation | 10 | accepted | 7223.4 |  |  |
| 6916 | Ultrasonic Barriers | 10 | completed | 7287.5 | 7319.1 | 31.6 |
| 6914 | Security Protocol | 10 | completed | 7338.9 | 7591.4 | 252.5 |
| 6915 | Antiquities Below the Soil | 10 | completed | 7592.3 | 7624.0 | 31.7 |
| 6917 | Power It Up | 10 | completed | 7643.8 | 7691.9 | 48.1 |
| 6918 | Unnatural Selection | 10 | completed | 7712.7 | 8133.5 | 420.8 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 8134.9 | 8135.6 | 0.7 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 8137.0 | 8138.6 | 1.6 |
| 5510 | Diplomatic Preparations | 10 | completed | 8139.3 | 8348.8 | 209.5 |
| 5511 | Hostile Negotiations | 10 | completed | 8368.7 | 8429.9 | 61.2 |
| 5512 | Rescue the Emissaries | 10 | completed | 8449.7 | 8469.7 | 20.0 |
| 5517 | Autarka's Response | 10 | completed | 8489.4 | 8996.1 | 506.7 |
| 5519 | Picking up the Pieces  | 10 | completed | 8996.9 | 9002.9 | 6.1 |
| 5513 | Challenge the Strongest | 10 | completed | 9004.0 | 9177.8 | 173.8 |
| 5514 | Innovative Methods | 10 | completed | 9178.6 | 9209.3 | 30.7 |
| 5515 | Secrets of the Falkrin | 10 | completed | 9210.1 | 9254.7 | 44.6 |
| 5632 | Cause and Defect | 10 | completed | 9255.8 | 9265.3 | 9.5 |
| 5688 | Zamm in a Jam | 10 | completed | 9266.3 | 10089.4 | 823.0 |
| 3509 | An Aurin Infestation | 11 | completed | 10090.1 | 10136.7 | 46.6 |
| 5633 | Into the Wild | 11 | completed | 10137.5 | 10163.9 | 26.4 |
| 5634 | Wildwood Terraformer | 11 | accepted | 10183.6 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 10269.8 | 10312.3 | 42.4 |
| 5521 | Primal Air Energies | 11 | completed | 10313.5 | 10320.6 | 7.1 |
| 5520 | Demoralize Them | 11 | completed | 10321.4 | 10360.1 | 38.7 |
| 3645 |  | 11 | accepted | 10380.5 |  |  |
| 7047 | Mine Control | 11 | completed | 10420.0 | 10472.7 | 52.7 |
| 7031 | Augmentations for Analysis | 11 | completed | 10493.0 | 10520.4 | 27.4 |
| 6885 | Language of the Gods | 11 | completed | 10521.4 | 10534.4 | 13.0 |
| 6878 | Deciphering the Unknown | 11 | completed | 10535.4 | 10577.2 | 41.9 |
| 6879 | Blackout | 11 | completed | 10598.2 | 10695.5 | 97.2 |
| 6884 | Keep Them Separated | 11 | completed | 10715.4 | 11122.8 | 407.4 |
| 6880 | Fade from Black | 11 | completed | 11142.8 | 11229.1 | 86.3 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 11229.8 | 11307.0 | 77.2 |
| 6882 | Blinding Light | 11 | accepted | 11307.8 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 11370.6 | 11400.4 | 29.8 |
| 6648 | A Vigilant Defense | 12 | completed | 11401.5 | 11405.5 | 4.1 |
| 6649 | Into the Woods | 12 | completed | 11406.3 | 11487.7 | 81.4 |
| 6650 | Scientific Method | 12 | completed | 11488.5 | 11723.7 | 235.3 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 11724.8 | 11748.5 | 23.7 |
| 6814 | Delayed Delivery | 12 | completed | 11768.4 | 11788.7 | 20.4 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 11808.5 | 11899.2 | 90.7 |
| 6652 | Planned Fallout | 12 | completed | 11900.0 | 11912.8 | 12.8 |
| 6806 | Quarantine Enforcement | 12 | completed | 11913.6 | 12071.5 | 157.9 |
| 6653 | The Antidote | 12 | completed | 12072.3 | 12094.7 | 22.4 |
| 6737 | An Act of Aggression | 12 | completed | 12096.0 | 12234.0 | 138.1 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 12234.8 | 12235.6 | 0.8 |
| 6612 | Sobering Up | 12 | completed | 12236.4 | 12246.2 | 9.8 |
| 6615 | Ravenok Menace | 12 | completed | 12247.0 | 12415.6 | 168.6 |
| 6613 | Locating the Crash Site | 12 | completed | 12416.4 | 12431.5 | 15.1 |
| 6617 | Identifying the Deceased | 12 | completed | 12432.2 | 12460.2 | 27.9 |
| 6644 | Copperworth Village | 12 | completed | 12461.0 | 12473.7 | 12.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 12474.5 | 12506.9 | 32.4 |
| 6734 | Knock Knock | 12 | completed | 12507.7 | 12532.6 | 24.9 |
| 6632 | Tall Tales | 12 | completed | 12533.4 | 12534.5 | 1.2 |
| 6636 | Ikthian Insights | 12 | completed | 12535.3 | 12567.6 | 32.3 |
| 6634 | Unidentified Flying Object | 12 | accepted | 12587.4 |  |  |
| 6616 | Scaring the Scavengers | 12 | completed | 12637.9 | 12648.9 | 11.1 |
| 6037 | Firewalker SOS | 12 | completed | 12650.4 | 12673.4 | 23.1 |
| 6045 | Hunting the Mercenary | 12 | completed | 12674.2 | 12685.6 | 11.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 12686.4 | 12788.3 | 101.9 |
| 6047 | The Root of Treachery | 12 | completed | 12789.2 | 12793.2 | 4.0 |
| 6052 | Up in Flames | 12 | completed | 12794.4 | 12802.0 | 7.6 |
| 5924 | A Shocking Solution | 12 | completed | 12802.8 | 12955.8 | 153.0 |
| 5881 | Conservation Efforts | 12 | completed | 12956.6 | 12988.7 | 32.1 |
| 5911 | Lost Mammodin | 12 | completed | 13008.5 | 13071.3 | 62.8 |
| 5914 | Delivering the Bad News | 12 | completed | 13091.1 | 13220.1 | 129.0 |
| 5915 | Poacher Hunt | 12 | completed | 13239.9 | 13281.1 | 41.2 |
| 5921 | Hunters Become Hunted | 12 | completed | 13300.9 | 13507.7 | 206.8 |
| 5922 | What Must Be Done | 12 | completed | 13508.5 | 13531.9 | 23.4 |
| 3622 | A Grave Threat | 13 | completed | 13533.0 | 13534.0 | 1.0 |
| 5883 | Honor the Dead | 13 | completed | 13534.8 | 13540.4 | 5.6 |
| 5925 | A Meeting in Darkness | 13 | completed | 13541.2 | 13548.9 | 7.6 |
| 5926 | Righteous Fury | 13 | completed | 13549.7 | 14075.5 | 525.9 |
| 5927 | A Violent End | 13 | completed | 14076.3 | 14149.0 | 72.6 |
| 3655 | Collecting Bones | 13 | completed | 14150.0 | 14162.7 | 12.7 |
| 3651 | Stick It to Them! | 13 | accepted | 14163.7 |  |  |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 14320.9 | 14323.2 | 2.3 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 14324.1 | 14327.9 | 3.9 |
| 5988 | Swallowed Supplies | 13 | accepted | 14329.1 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6912 Lost in Translation | the objective didn't advance in three tries | activate [33000]; objective text: "Find the fourth Bio-Mech Infosphere Data"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [24540]; objective text: "Recover Eldan Power Crystals from $m(Creature=24540)"; progress 0/3 after 3 attempts (2 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6634 Unidentified Flying Object | the objective didn't advance in three tries | activate [34934]; objective text: "Hijack a Transport Disc"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6634 Unidentified Flying Object | the objective didn't advance in three tries | location [{22, {-1115.18396, -747.55603, -3785.843506}}]; objective text: "Infiltrate the Ikthian Base"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 3/9 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |

## Counters

- action_set_dead_retry: 11
- action_set_in_combat: 412
- action_set_updates: 4
- activations: 414
- amps_taken: 0
- bags_full: 347
- cast_refused_0xA7: 351
- cast_refused_0xF: 27
- casts: 7675
- client_packets_received: 350743
- combat_log_entries: 23043
- creatures_avoided: 2
- csi_answered: 70
- deaths: 31
- doors: 33
- equipped_upgrades: 2
- events_not_started: 1
- fight_notes: 31
- fight_seconds: 7589
- fight_secs_died: 194
- fight_secs_futile: 569
- fight_secs_killed: 6706
- fight_secs_timeout: 120
- fights_died: 9
- fights_futile: 20
- fights_killed: 385
- fights_timeout: 2
- fights_unfinished: 31
- group_quests_skipped: 9
- heals_cast: 382
- holdouts_ended: 3
- holocrypt_wakes: 16
- junk_deleted: 15
- kills: 385
- loot_granted: 794
- loot_offered: 798
- objective_attempts: 375
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 7
- quest_ability_casts: 49
- quests_completed: 180
- repairs: 7
- repairs_refused: 1
- rest_heals: 810
- retreats: 10
- server_warnings_by_tag: {'Ability': 423, 'Repair': 1, 'Terrain': 1}
- shields_cast: 375
- spells_started: 30729
- teleports: 71
- time_combat_s: 7813
- time_dialog_s: 115
- time_housekeeping_s: 72
- time_loot_s: 329
- time_overhead_s: 285
- time_pump_s: 14284
- time_recover_s: 4621
- time_side_s: 55
- time_stuck_s: 106
- time_travel_s: 454
- time_using_s: 715
- vacuums: 371
- xp_kill: 29018
- xp_kill_events: 415
- xp_other: 456
- xp_quest: 67215
- xp_rest_bonus: 0
- zone_changes: 347
