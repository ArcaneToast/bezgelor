# Day one: spellslinger (Dominion), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `cfbf50ec` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 12672.0 s (budget 14400 s) |
| Quests | 183 completed of 194 attempted |
| Deaths | 26 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.7 |
| 4 | 242.9 |
| 5 | 1346.0 |
| 6 | 2312.9 |
| 7 | 2764.1 |
| 8 | 3293.6 |
| 9 | 3931.4 |
| 10 | 5178.0 |
| 11 | 6349.4 |
| 12 | 7319.9 |
| 13 | 9615.7 |
| 14 | 11041.1 |
| 15 | 12671.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 10.4 | 79.7 | 69.4 |
| 5856 | Find Artemis Zin | 3 | completed | 80.3 | 201.7 | 121.4 |
| 5857 | Eldan Insecurity | 3 | completed | 202.2 | 214.3 | 12.0 |
| 5867 | Rerouting Power | 3 | completed | 214.8 | 219.3 | 4.5 |
| 5868 | Enter the Station | 3 | completed | 219.8 | 225.5 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 226.0 | 226.6 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 227.8 | 228.4 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 229.1 | 229.8 | 0.6 |
| 8963 | Eldan Transmitter  | 3 | completed | 230.5 | 231.0 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 232.0 | 232.6 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 233.4 | 242.7 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 244.2 | 244.7 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 246.1 | 348.6 | 102.5 |
| 5860 | Automated Repairs | 4 | completed | 349.1 | 374.0 | 24.8 |
| 5959 | The Key to Power | 4 | completed | 374.6 | 611.6 | 237.0 |
| 5861 | Unlocking Knowledge | 4 | completed | 612.1 | 612.7 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 613.3 | 1119.2 | 505.9 |
| 8826 | The Elder Cube | 4 | completed | 1119.7 | 1121.1 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 1121.7 | 1136.6 | 14.9 |
| 5864 | Unwelcome Guests | 5 | completed | 1138.3 | 1471.7 | 333.4 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1472.3 | 1472.9 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1474.6 | 1526.7 | 52.1 |
| 6602 | First Impressions | 6 | completed | 1527.3 | 1831.0 | 303.8 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1831.6 | 1842.8 | 11.2 |
| 6603 | Lightreach Mission | 6 | completed | 1843.4 | 2317.1 | 473.6 |
| 6607 | Heightened Security | 6 | completed | 1844.1 | 1979.9 | 135.8 |
| 6608 | Building Up the Mission | 6 | completed | 1980.7 | 2312.9 | 332.2 |
| 6609 | Mysteries from the Lake | 6 | completed | 2313.7 | 2316.5 | 2.8 |
| 6604 | Vigilance | 6 | completed | 2317.7 | 2324.7 | 7.0 |
| 6605 | Against All Odds | 6 | completed | 2325.3 | 2329.1 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 2329.8 | 2333.0 | 3.2 |
| 6610 | Glitterfur Assistance | 6 | completed | 2334.0 | 2536.4 | 202.4 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2536.9 | 2544.9 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 2545.9 | 2548.5 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 2549.7 | 2551.1 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 2551.7 | 2730.2 | 178.6 |
| 3167 | Scent of Blood | 6 | completed | 2730.8 | 2764.1 | 33.3 |
| 3170 | Blood for Blood | 6 | completed | 2764.9 | 2770.9 | 6.0 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2771.5 | 2777.8 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 2778.4 | 2779.0 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2779.6 | 2781.4 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2782.0 | 2783.8 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2784.7 | 2786.8 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2787.4 | 2788.9 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 2789.8 | 2791.9 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 2792.6 | 2794.4 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2795.1 | 3095.9 | 300.8 |
| 3297 | Eaten! | 7 | completed | 3096.5 | 3099.3 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 3099.9 | 3100.8 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 3101.4 | 3271.9 | 170.5 |
| 3304 | Tamolo's Necromojo | 7 | completed | 3272.5 | 3293.6 | 21.1 |
| 5799 | The Staff and the Shaman | 7 | completed | 3294.2 | 3295.2 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 3296.2 | 3306.8 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 3307.6 | 3316.0 | 8.5 |
| 6334 | Surface-to-Air | 7 | completed | 3317.1 | 3320.7 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 3321.8 | 3327.2 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 3329.8 | 3336.5 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 3337.1 | 3470.3 | 133.2 |
| 6594 | Hearts To Grow | 7 | completed | 3471.0 | 3477.8 | 6.8 |
| 6779 | No Refunds | 7 | completed | 3478.7 | 3481.3 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 3481.9 | 3487.3 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 3488.2 | 3488.8 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 3489.4 | 3495.8 | 6.4 |
| 6588 | Fair Trade | 7 | completed | 3496.4 | 3499.1 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 3500.2 | 3501.6 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 3502.2 | 3509.7 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 3510.3 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 3524.0 | 3524.6 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 3525.3 | 3555.3 | 30.0 |
| 6582 | Dangerous Highlands | 8 | completed | 3555.9 | 3904.6 | 348.8 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 3905.3 | 3931.4 | 26.2 |
| 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | completed | 3932.2 | 4205.3 | 273.1 |
| 6599 | Shrine of the Masters | 8 | completed | 4206.5 | 4207.1 | 0.6 |
| 6581 | Better Than This | 8 | completed | 4208.0 | 4218.4 | 10.4 |
| 5501 | Dark Moodie Magic | 8 | completed | 4219.6 | 4221.6 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 4222.2 | 4222.9 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 4223.5 | 4224.5 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 4225.1 | 4392.4 | 167.3 |
| 5607 | Capture the Mercenary | 8 | completed | 4393.0 | 4397.3 | 4.3 |
| 5608 | What's Mine is Mine | 8 | completed | 4397.9 | 4463.8 | 65.9 |
| 3163 | A Captive Audience | 8 | completed | 4464.4 | 4467.1 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 4467.7 | 4468.5 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 4469.3 | 4472.7 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 4473.4 | 4485.5 | 12.1 |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | accepted | 4486.5 |  |  |
| 3507 | Chua Troubles | 9 | completed | 4691.9 | 4693.1 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 4693.7 | 4694.6 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 4695.2 | 4953.5 | 258.2 |
| 5758 | Mitey Infestation | 9 | completed | 4954.1 | 5169.4 | 215.3 |
| 5752 | Breaking Eggs | 9 | completed | 5170.0 | 5178.0 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 5178.7 | 5410.7 | 231.9 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 5411.3 | 5428.0 | 16.7 |
| 5693 | Into the Lab Below | 9 | completed | 5428.8 | 5432.0 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 5432.6 | 5644.3 | 211.7 |
| 5694 | Fragments of the Past | 9 | accepted | 5645.8 |  |  |
| 5625 | Small Modifications | 9 | completed | 5655.7 | 5828.4 | 172.8 |
| 5626 | The Carnivorizor | 9 | completed | 5829.0 | 5859.7 | 30.7 |
| 5627 | Rogue Razortails | 9 | completed | 5860.3 | 5864.6 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 5865.2 | 5893.6 | 28.4 |
| 7016 |  | 9 | completed | 5894.7 | 5895.8 | 1.2 |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | accepted | 5897.1 |  |  |
| 6598 | A Bad Snog | 9 | completed | 5957.3 | 6349.4 | 392.0 |
| 6887 | Out For Lunch | 9 | completed | 6350.1 | 6358.8 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 6359.4 | 6737.4 | 378.0 |
| 6891 | Bug Zapper | 9 | completed | 6738.0 | 6741.1 | 3.1 |
| 6892 | Pincer Business | 9 | completed | 6741.7 | 6744.2 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 6744.8 | 6749.1 | 4.3 |
| 6894 | All Hail the Queen [GROUP 2+] | 9 | completed | 6749.7 | 6835.4 | 85.6 |
| 6597 | Raving Ravenok | 9 | completed | 6836.2 | 6845.5 | 9.3 |
| 6890 | Lost In The Woods | 9 | completed | 6846.3 | 6851.1 | 4.8 |
| 6893 | Egg-Septional Coordination | 9 | completed | 6852.1 | 6862.0 | 10.0 |
| 6908 | Exciting Discoveries | 10 | completed | 6863.0 | 6864.0 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 6864.6 | 7008.6 | 144.0 |
| 6911 | Creepy Origins | 10 | completed | 7009.2 | 7016.6 | 7.4 |
| 6912 | Lost in Translation | 10 | completed | 7017.2 | 7046.8 | 29.6 |
| 6913 | Seeing is Believing | 10 | completed | 7047.4 | 7083.5 | 36.1 |
| 6916 | Ultrasonic Barriers | 10 | completed | 7084.1 | 7096.5 | 12.3 |
| 6914 | Security Protocol | 10 | completed | 7097.1 | 7319.9 | 222.8 |
| 6915 | Antiquities Below the Soil | 10 | completed | 7320.9 | 7333.2 | 12.3 |
| 6917 | Power It Up | 10 | completed | 7333.8 | 7343.6 | 9.8 |
| 6918 | Unnatural Selection | 10 | accepted | 7345.2 |  |  |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 7612.9 | 7613.5 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 7614.7 | 7616.0 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 7616.6 | 7752.5 | 135.9 |
| 5511 | Hostile Negotiations | 10 | completed | 7753.2 | 7756.8 | 3.6 |
| 5512 | Rescue the Emissaries | 10 | completed | 7757.4 | 7758.3 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 7758.9 | 8145.6 | 386.7 |
| 5519 | Picking up the Pieces  | 10 | completed | 8146.2 | 8151.6 | 5.5 |
| 5513 | Challenge the Strongest | 10 | completed | 8152.6 | 8289.3 | 136.7 |
| 5514 | Innovative Methods | 10 | completed | 8289.9 | 8301.2 | 11.3 |
| 5515 | Secrets of the Falkrin | 10 | completed | 8301.9 | 8365.7 | 63.9 |
| 5632 | Cause and Defect | 10 | accepted | 8366.7 |  |  |
| 5765 | WANTED: The Hillscourge Horror [GROUP 2+] | 10 | accepted | 8400.3 |  |  |
| 5688 | Zamm in a Jam | 10 | completed | 8733.2 | 9152.6 | 419.4 |
| 3509 | An Aurin Infestation | 11 | completed | 9153.2 | 9219.7 | 66.5 |
| 5633 | Into the Wild | 11 | completed | 9239.4 | 9246.2 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | completed | 9246.9 | 9335.9 | 89.0 |
| 5650 | The Guardian of the Grove | 11 | completed | 9336.9 | 9476.3 | 139.5 |
| 5521 | Primal Air Energies | 11 | completed | 9477.4 | 9484.2 | 6.7 |
| 5520 | Demoralize Them | 11 | accepted | 9484.8 |  |  |
| 3645 |  | 11 | accepted | 9531.9 |  |  |
| 7047 | Mine Control | 11 | completed | 9533.2 | 9566.4 | 33.3 |
| 7031 | Augmentations for Analysis | 11 | completed | 9586.5 | 9615.7 | 29.2 |
| 6885 | Language of the Gods | 11 | completed | 9635.8 | 9647.8 | 12.0 |
| 6878 | Deciphering the Unknown | 11 | completed | 9648.7 | 9652.1 | 3.3 |
| 6879 | Blackout | 11 | completed | 9652.7 | 9673.2 | 20.5 |
| 6884 | Keep Them Separated | 11 | completed | 9673.9 | 9959.0 | 285.1 |
| 6880 | Fade from Black | 11 | completed | 9959.8 | 10003.7 | 43.8 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 10004.3 | 10061.2 | 56.9 |
| 6882 | Blinding Light | 11 | accepted | 10061.9 |  |  |
| 8832 | WANTED: Larallen Sentinel [GROUP 2+] | 11 | completed | 10096.9 | 10207.8 | 110.9 |
| 6656 | Baiting the Giant | 12 | completed | 10209.1 | 10246.7 | 37.7 |
| 6648 | A Vigilant Defense | 12 | completed | 10247.8 | 10251.2 | 3.4 |
| 6649 | Into the Woods | 12 | completed | 10251.8 | 10257.9 | 6.1 |
| 6650 | Scientific Method | 12 | completed | 10258.6 | 10473.2 | 214.6 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 10474.1 | 10497.4 | 23.3 |
| 6814 | Delayed Delivery | 12 | completed | 10517.0 | 10518.2 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 10518.9 | 10548.7 | 29.8 |
| 6652 | Planned Fallout | 12 | completed | 10549.3 | 10561.5 | 12.2 |
| 6806 | Quarantine Enforcement | 12 | completed | 10562.1 | 10704.1 | 142.0 |
| 6653 | The Antidote | 12 | completed | 10704.8 | 10729.6 | 24.8 |
| 6737 | An Act of Aggression | 12 | completed | 10730.7 | 10879.7 | 149.0 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 10880.3 | 10880.9 | 0.6 |
| 6612 | Sobering Up | 12 | completed | 10881.6 | 10890.4 | 8.9 |
| 6615 | Ravenok Menace | 12 | completed | 10891.1 | 11042.2 | 151.1 |
| 6613 | Locating the Crash Site | 12 | completed | 11042.8 | 11056.8 | 14.0 |
| 6617 | Identifying the Deceased | 12 | completed | 11057.4 | 11085.0 | 27.6 |
| 6644 | Copperworth Village | 12 | completed | 11085.6 | 11097.3 | 11.6 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 11097.9 | 11130.0 | 32.1 |
| 6734 | Knock Knock | 12 | completed | 11130.7 | 11151.6 | 20.9 |
| 6632 | Tall Tales | 12 | completed | 11152.2 | 11153.3 | 1.0 |
| 6636 | Ikthian Insights | 12 | completed | 11153.9 | 11183.2 | 29.3 |
| 6634 | Unidentified Flying Object | 12 | completed | 11183.9 | 11187.8 | 4.0 |
| 6635 | Dead End | 12 | completed | 11188.5 | 11363.0 | 174.5 |
| 6616 | Scaring the Scavengers | 12 | completed | 11364.1 | 11376.2 | 12.1 |
| 6037 | Firewalker SOS | 12 | completed | 11377.4 | 11400.1 | 22.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 11400.7 | 11411.3 | 10.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 11411.9 | 11503.3 | 91.4 |
| 6047 | The Root of Treachery | 12 | completed | 11504.1 | 11507.6 | 3.5 |
| 6052 | Up in Flames | 12 | completed | 11508.6 | 11516.0 | 7.3 |
| 5924 | A Shocking Solution | 12 | completed | 11516.6 | 11631.7 | 115.0 |
| 5881 | Conservation Efforts | 12 | completed | 11632.3 | 11644.0 | 11.7 |
| 5911 | Lost Mammodin | 12 | completed | 11644.6 | 11649.8 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 11650.5 | 11664.4 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 11665.0 | 11667.9 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 11668.6 | 11816.0 | 147.5 |
| 5922 | What Must Be Done | 12 | completed | 11816.7 | 11834.7 | 18.1 |
| 5937 | WANTED: Razorhorn [GROUP 2+]  | 12 | accepted | 11835.4 |  |  |
| 3622 | A Grave Threat | 13 | completed | 12251.9 | 12252.8 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 12253.5 | 12258.6 | 5.1 |
| 5925 | A Meeting in Darkness | 13 | completed | 12259.2 | 12266.3 | 7.0 |
| 5926 | Righteous Fury | 13 | completed | 12266.9 | 12624.6 | 357.6 |
| 5927 | A Violent End | 13 | completed | 12625.2 | 12658.5 | 33.2 |
| 3655 | Collecting Bones | 13 | completed | 12659.3 | 12671.5 | 12.2 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5474 WANTED: Chompy the Devourer [GROUP 2+] | the objective didn't advance in three tries | activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (31 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 6794 The Sunken Temple [GROUP 2+] | the objective didn't advance in three tries | activate []; objective text: nil; progress 0/9 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6794 The Sunken Temple [GROUP 2+] | the objective didn't advance in three tries | location [{22, {-2649.158936, -858.141602, -3147.411133}}]; objective text: "Return to the main room"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6918 Unnatural Selection | the objective didn't advance in three tries | {:mixed, [34235], []}; objective text: "Collect Spotted Splorg"; progress 7/10 after 3 attempts (11 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| spell_not_known | 3 | 6918  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 38224 (base 22814): not on the quest tracker, not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6918 Unnatural Selection | the objective didn't advance in three tries | {:spell, 38224, []}; objective text: "Feed Chick Veggie Mash"; progress 0/1 after 3 attempts (0 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 5632 Cause and Defect | the objective didn't advance in three tries | activate [25080, 33098, 33099, 33100, 33101]; objective text: "Collect test data from $m(creature=25080)"; progress 4/5 after 3 attempts (6 s last) |  |
| objective_stuck | 1 | 5765 WANTED: The Hillscourge Horror [GROUP 2+] | the objective didn't advance in three tries | kill [25302]; objective text: "Kill the $(creature=25302)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5520 Demoralize Them | the objective didn't advance in three tries | activate [24006]; objective text: "Destroy $m(creature=24006)"; progress 3/5 after 3 attempts (11 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 5937 WANTED: Razorhorn [GROUP 2+]  | the objective didn't advance in three tries | kill [26099]; objective text: "Kill $(creature=26099)"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 3
- action_set_updates: 9
- activations: 492
- amps_taken: 11
- bags_full: 385
- cast_refused_0xA7: 191
- cast_refused_0xD: 1
- cast_refused_0xF: 32
- casts: 7550
- client_packets_received: 376981
- combat_log_entries: 23318
- creatures_avoided: 5
- csi_answered: 79
- deaths: 26
- doors: 36
- equipped_upgrades: 4
- events_not_started: 1
- fight_notes: 40
- fight_seconds: 8089
- fight_secs_died: 362
- fight_secs_futile: 585
- fight_secs_killed: 6482
- fight_secs_timeout: 660
- fights_died: 14
- fights_futile: 24
- fights_killed: 390
- fights_timeout: 11
- fights_unfinished: 49
- heals_cast: 574
- holdouts_ended: 3
- holocrypt_wakes: 17
- junk_deleted: 5
- kills: 390
- loot_granted: 817
- loot_offered: 824
- objective_attempts: 406
- path_missions_completed: 1
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 4
- quest_abilities_removed: 4
- quest_ability_casts: 14
- quests_completed: 183
- repairs: 7
- repairs_refused: 1
- rest_heals: 305
- retreats: 23
- server_warnings_by_tag: {'Ability': 3, 'Repair': 1, 'Terrain': 1}
- shields_cast: 321
- spells_started: 31860
- teleports: 83
- time_combat_s: 8310
- time_dialog_s: 118
- time_housekeeping_s: 7
- time_loot_s: 335
- time_overhead_s: 151
- time_pump_s: 12496
- time_recover_s: 2259
- time_side_s: 124
- time_stuck_s: 1167
- time_travel_s: 508
- time_using_s: 859
- vacuums: 377
- xp_kill: 30499
- xp_kill_events: 415
- xp_other: 456
- xp_quest: 69002
- xp_rest_bonus: 0
- zone_changes: 408
