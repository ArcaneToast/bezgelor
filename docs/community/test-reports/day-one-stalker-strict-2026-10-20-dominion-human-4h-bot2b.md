# Day one: stalker (Dominion), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `9aae214e` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 7966.5 s (budget 14400 s) |
| Quests | 182 completed of 190 attempted |
| Deaths | 8 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.1 |
| 4 | 169.1 |
| 5 | 733.8 |
| 6 | 1384.3 |
| 7 | 1618.9 |
| 8 | 2039.7 |
| 9 | 2536.4 |
| 10 | 3189.5 |
| 11 | 4033.1 |
| 12 | 4949.9 |
| 13 | 5891.3 |
| 14 | 6863.9 |
| 15 | 7966.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.7 | 52.0 | 43.3 |
| 5856 | Find Artemis Zin | 3 | completed | 52.6 | 127.9 | 75.3 |
| 5857 | Eldan Insecurity | 3 | completed | 128.4 | 140.5 | 12.0 |
| 5867 | Rerouting Power | 3 | completed | 141.0 | 145.4 | 4.4 |
| 5868 | Enter the Station | 3 | completed | 146.0 | 151.6 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 152.2 | 152.8 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 153.9 | 154.6 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 155.3 | 155.9 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 156.7 | 157.3 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 158.3 | 158.8 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 159.6 | 168.9 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 170.4 | 170.9 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 172.1 | 220.8 | 48.7 |
| 5860 | Automated Repairs | 4 | completed | 221.3 | 246.2 | 24.8 |
| 5959 | The Key to Power | 4 | completed | 246.8 | 317.2 | 70.4 |
| 5861 | Unlocking Knowledge | 4 | completed | 317.7 | 318.3 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 318.9 | 574.8 | 255.9 |
| 8826 | The Elder Cube | 4 | completed | 575.4 | 576.8 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 577.3 | 592.2 | 14.9 |
| 5864 | Unwelcome Guests | 5 | completed | 593.9 | 734.6 | 140.6 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 735.2 | 735.8 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 737.5 | 753.6 | 16.1 |
| 6602 | First Impressions | 6 | completed | 754.2 | 1129.2 | 375.0 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1129.8 | 1140.9 | 11.1 |
| 6603 | Lightreach Mission | 6 | completed | 1141.5 | 1389.4 | 247.9 |
| 6607 | Heightened Security | 6 | completed | 1142.2 | 1216.6 | 74.5 |
| 6608 | Building Up the Mission | 6 | completed | 1217.4 | 1385.2 | 167.7 |
| 6609 | Mysteries from the Lake | 6 | completed | 1386.1 | 1388.7 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1390.0 | 1397.1 | 7.1 |
| 6605 | Against All Odds | 6 | completed | 1397.7 | 1401.6 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1402.3 | 1405.7 | 3.4 |
| 6610 | Glitterfur Assistance | 6 | completed | 1406.6 | 1506.9 | 100.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1507.5 | 1515.5 | 8.0 |
| 6785 | Boon of Hydris | 6 | completed | 1516.6 | 1519.1 | 2.6 |
| 9453 | Venture into Deradune! | 6 | completed | 1520.4 | 1521.8 | 1.5 |
| 3165 | Bloodrush | 6 | completed | 1522.4 | 1597.1 | 74.6 |
| 3167 | Scent of Blood | 6 | completed | 1597.7 | 1620.3 | 22.6 |
| 3170 | Blood for Blood | 6 | completed | 1620.9 | 1626.4 | 5.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1627.1 | 1633.5 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 1634.1 | 1634.7 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1635.3 | 1637.1 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1637.7 | 1639.6 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1640.4 | 1642.6 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1643.3 | 1644.7 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1645.6 | 1647.8 | 2.2 |
| 5420 | Fights of Passage | 6 | completed | 1648.5 | 1650.3 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1651.0 | 1881.1 | 230.1 |
| 3297 | Eaten! | 7 | completed | 1881.7 | 1884.5 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 1885.2 | 1886.2 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 1886.8 | 2025.3 | 138.5 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2025.9 | 2039.7 | 13.7 |
| 5799 | The Staff and the Shaman | 7 | completed | 2040.3 | 2041.3 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2042.4 | 2053.1 | 10.7 |
| 3179 | Totem Raider | 7 | completed | 2053.9 | 2062.4 | 8.5 |
| 6334 | Surface-to-Air | 7 | completed | 2063.5 | 2067.1 | 3.7 |
| 6485 | Unstable Accelerite | 7 | completed | 2068.3 | 2073.7 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 2076.4 | 2083.1 | 6.8 |
| 6592 | Mouths To Feed  | 7 | completed | 2083.7 | 2192.5 | 108.8 |
| 6594 | Hearts To Grow | 7 | completed | 2193.2 | 2200.1 | 6.8 |
| 6779 | No Refunds | 7 | completed | 2201.1 | 2203.7 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2204.4 | 2209.8 | 5.5 |
| 6807 | Before the Storm | 7 | completed | 2210.8 | 2211.5 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2212.1 | 2218.6 | 6.5 |
| 6588 | Fair Trade | 7 | completed | 2219.2 | 2221.9 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 2223.1 | 2224.6 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2225.2 | 2232.7 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 2233.4 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2247.2 | 2247.8 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2248.4 | 2270.3 | 21.8 |
| 6582 | Dangerous Highlands | 8 | completed | 2270.9 | 2524.8 | 254.0 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2525.5 | 2536.4 | 10.9 |
| 6581 | Better Than This | 8 | completed | 2537.2 | 2547.6 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 2548.6 | 2549.1 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2550.4 | 2552.5 | 2.1 |
| 3369 | Clanlord Makaza | 8 | completed | 2553.1 | 2553.8 | 0.7 |
| 5943 | Scout Jagged Rock | 8 | completed | 2554.4 | 2555.5 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2556.1 | 2660.1 | 104.0 |
| 5607 | Capture the Mercenary | 8 | completed | 2660.7 | 2665.2 | 4.4 |
| 5608 | What's Mine is Mine | 8 | completed | 2665.8 | 2714.2 | 48.4 |
| 3163 | A Captive Audience | 8 | completed | 2714.8 | 2717.5 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 2718.1 | 2718.9 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 2719.8 | 2723.1 | 3.3 |
| 3160 | Cornered Prey | 8 | completed | 2723.7 | 2735.8 | 12.1 |
| 3507 | Chua Troubles | 9 | completed | 2736.5 | 2737.6 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 2738.2 | 2739.1 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 2739.7 | 2970.6 | 230.9 |
| 5758 | Mitey Infestation | 9 | completed | 2971.2 | 3181.0 | 209.8 |
| 5752 | Breaking Eggs | 9 | completed | 3181.6 | 3189.5 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 3190.3 | 3347.3 | 156.9 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3347.9 | 3364.6 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 3365.4 | 3368.6 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3369.2 | 3546.2 | 177.0 |
| 5694 | Fragments of the Past | 9 | accepted | 3547.7 |  |  |
| 5625 | Small Modifications | 9 | completed | 3551.5 | 3669.1 | 117.6 |
| 5626 | The Carnivorizor | 9 | completed | 3669.7 | 3711.6 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 3712.2 | 3716.5 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 3717.1 | 3735.4 | 18.4 |
| 7016 |  | 9 | completed | 3736.5 | 3737.7 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 3738.9 | 3743.7 | 4.8 |
| 6887 | Out For Lunch | 9 | completed | 3744.3 | 3753.0 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 3753.6 | 4034.2 | 280.6 |
| 6891 | Bug Zapper | 9 | completed | 4034.8 | 4037.9 | 3.1 |
| 6892 | Pincer Business | 9 | completed | 4038.5 | 4041.0 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4041.6 | 4045.9 | 4.3 |
| 6597 | Raving Ravenok | 9 | completed | 4046.7 | 4056.1 | 9.4 |
| 6598 | A Bad Snog | 9 | completed | 4056.9 | 4318.7 | 261.8 |
| 6893 | Egg-Septional Coordination | 9 | completed | 4319.7 | 4329.6 | 10.0 |
| 6908 | Exciting Discoveries | 10 | completed | 4330.6 | 4331.6 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 4332.2 | 4495.0 | 162.8 |
| 6911 | Creepy Origins | 10 | completed | 4495.6 | 4503.2 | 7.5 |
| 6912 | Lost in Translation | 10 | accepted | 4503.8 |  |  |
| 6918 | Unnatural Selection | 10 | completed | 4516.2 | 4777.4 | 261.2 |
| 6917 | Power It Up | 10 | completed | 4778.1 | 4787.8 | 9.7 |
| 6915 | Antiquities Below the Soil | 10 | completed | 4788.4 | 4800.8 | 12.4 |
| 6916 | Ultrasonic Barriers | 10 | completed | 4801.6 | 4813.8 | 12.2 |
| 6914 | Security Protocol | 10 | completed | 4814.5 | 4949.9 | 135.4 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 4951.3 | 4951.8 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 4953.1 | 4954.4 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 4955.0 | 5033.5 | 78.6 |
| 5511 | Hostile Negotiations | 10 | completed | 5034.2 | 5037.8 | 3.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 5038.4 | 5039.3 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 5039.9 | 5264.0 | 224.1 |
| 5519 | Picking up the Pieces  | 10 | completed | 5264.6 | 5270.0 | 5.5 |
| 5513 | Challenge the Strongest | 10 | completed | 5270.9 | 5356.9 | 86.0 |
| 5514 | Innovative Methods | 10 | completed | 5357.5 | 5368.9 | 11.4 |
| 5515 | Secrets of the Falkrin | 10 | completed | 5369.5 | 5404.7 | 35.2 |
| 5632 | Cause and Defect | 10 | completed | 5405.7 | 5414.9 | 9.2 |
| 5688 | Zamm in a Jam | 10 | completed | 5415.8 | 5637.8 | 222.0 |
| 3509 | An Aurin Infestation | 11 | completed | 5638.4 | 5683.1 | 44.7 |
| 5633 | Into the Wild | 11 | completed | 5683.8 | 5690.6 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | accepted | 5691.3 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 5762.0 | 5783.0 | 20.9 |
| 5521 | Primal Air Energies | 11 | completed | 5784.0 | 5790.8 | 6.7 |
| 5520 | Demoralize Them | 11 | completed | 5791.4 | 5811.0 | 19.7 |
| 3645 |  | 11 | accepted | 5812.3 |  |  |
| 7047 | Mine Control | 11 | completed | 5813.5 | 5827.4 | 13.9 |
| 7031 | Augmentations for Analysis | 11 | completed | 5828.3 | 5836.3 | 8.0 |
| 6885 | Language of the Gods | 11 | completed | 5837.2 | 5849.0 | 11.9 |
| 6878 | Deciphering the Unknown | 11 | completed | 5849.9 | 5891.3 | 41.4 |
| 6879 | Blackout | 11 | completed | 5911.0 | 5951.0 | 39.9 |
| 6884 | Keep Them Separated | 11 | completed | 5951.6 | 6110.0 | 158.4 |
| 6880 | Fade from Black | 11 | completed | 6110.9 | 6146.0 | 35.1 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 6146.6 | 6178.2 | 31.6 |
| 6882 | Blinding Light | 11 | accepted | 6178.8 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 6199.1 | 6239.7 | 40.7 |
| 6648 | A Vigilant Defense | 12 | completed | 6240.7 | 6244.1 | 3.4 |
| 6649 | Into the Woods | 12 | completed | 6244.8 | 6250.9 | 6.1 |
| 6650 | Scientific Method | 12 | completed | 6251.5 | 6369.6 | 118.1 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 6370.5 | 6393.9 | 23.4 |
| 6814 | Delayed Delivery | 12 | completed | 6413.5 | 6433.7 | 20.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 6434.3 | 6447.2 | 12.9 |
| 6652 | Planned Fallout | 12 | completed | 6447.8 | 6460.2 | 12.4 |
| 6806 | Quarantine Enforcement | 12 | completed | 6460.8 | 6562.1 | 101.3 |
| 6653 | The Antidote | 12 | completed | 6562.7 | 6596.7 | 34.0 |
| 6737 | An Act of Aggression | 12 | completed | 6597.7 | 6667.9 | 70.1 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 6668.5 | 6669.2 | 0.6 |
| 6612 | Sobering Up | 12 | completed | 6669.8 | 6678.7 | 8.9 |
| 6615 | Ravenok Menace | 12 | completed | 6679.3 | 6776.0 | 96.7 |
| 6613 | Locating the Crash Site | 12 | completed | 6776.6 | 6790.6 | 14.0 |
| 6617 | Identifying the Deceased | 12 | completed | 6791.2 | 6818.9 | 27.6 |
| 6644 | Copperworth Village | 12 | completed | 6819.5 | 6831.1 | 11.6 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 6831.8 | 6863.9 | 32.1 |
| 6734 | Knock Knock | 12 | completed | 6864.7 | 6876.3 | 11.6 |
| 6632 | Tall Tales | 12 | completed | 6876.9 | 6878.0 | 1.0 |
| 6636 | Ikthian Insights | 12 | completed | 6878.6 | 6893.1 | 14.5 |
| 6634 | Unidentified Flying Object | 12 | completed | 6893.7 | 6897.7 | 4.0 |
| 6635 | Dead End | 12 | completed | 6898.3 | 7001.9 | 103.6 |
| 6616 | Scaring the Scavengers | 12 | completed | 7003.0 | 7015.0 | 12.1 |
| 6037 | Firewalker SOS | 12 | completed | 7016.3 | 7038.9 | 22.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 7039.5 | 7050.2 | 10.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 7050.8 | 7102.4 | 51.6 |
| 6047 | The Root of Treachery | 12 | completed | 7103.1 | 7106.6 | 3.5 |
| 6052 | Up in Flames | 12 | completed | 7107.6 | 7115.0 | 7.3 |
| 5924 | A Shocking Solution | 12 | completed | 7115.6 | 7200.0 | 84.3 |
| 5881 | Conservation Efforts | 12 | completed | 7200.6 | 7213.0 | 12.4 |
| 5911 | Lost Mammodin | 12 | completed | 7213.6 | 7218.8 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 7219.5 | 7233.4 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 7234.0 | 7236.9 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 7237.5 | 7317.3 | 79.8 |
| 5922 | What Must Be Done | 12 | completed | 7318.0 | 7330.7 | 12.7 |
| 3622 | A Grave Threat | 13 | completed | 7331.8 | 7332.7 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 7333.3 | 7338.5 | 5.1 |
| 5925 | A Meeting in Darkness | 13 | completed | 7339.1 | 7346.1 | 7.0 |
| 5926 | Righteous Fury | 13 | completed | 7346.8 | 7550.7 | 203.9 |
| 5927 | A Violent End | 13 | completed | 7551.4 | 7569.4 | 18.0 |
| 3655 | Collecting Bones | 13 | completed | 7570.3 | 7582.5 | 12.2 |
| 3651 | Stick It to Them! | 13 | accepted | 7583.4 |  |  |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 7774.2 | 7776.1 | 1.9 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 7776.7 | 7780.2 | 3.5 |
| 5988 | Swallowed Supplies | 13 | accepted | 7781.2 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6912 Lost in Translation | the objective didn't advance in three tries | activate [32998]; objective text: "Find the second Bio-Mech Infosphere Data"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [24439]; objective text: "Return the Eldan Power Crystals to the $m(creature=24439)"; progress 1/3 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 5/9 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |

## Counters

- action_set_in_combat: 2
- action_set_updates: 10
- activations: 417
- amps_taken: 12
- bags_full: 352
- cast_refused_0x35: 515
- cast_refused_0xB6: 252
- cast_refused_0xD: 70
- cast_refused_0xF: 11
- casts: 5986
- client_packets_received: 271757
- combat_log_entries: 14992
- creatures_avoided: 2
- csi_answered: 68
- deaths: 8
- doors: 32
- equipped_upgrades: 2
- events_not_started: 1
- fight_notes: 6
- fight_seconds: 3641
- fight_secs_died: 87
- fight_secs_futile: 42
- fight_secs_killed: 3512
- fights_died: 3
- fights_futile: 3
- fights_killed: 415
- fights_unfinished: 6
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 5
- junk_deleted: 20
- kills: 415
- loot_granted: 842
- loot_offered: 842
- objective_attempts: 355
- path_missions_completed: 2
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 7
- quest_ability_casts: 53
- quests_completed: 182
- repairs: 3
- retreats: 2
- server_warnings_by_tag: {'Ability': 2, 'Terrain': 1}
- spells_started: 15284
- teleports: 62
- time_combat_s: 3853
- time_dialog_s: 117
- time_housekeeping_s: 8
- time_loot_s: 346
- time_overhead_s: 333
- time_pump_s: 7828
- time_recover_s: 2105
- time_side_s: 126
- time_stuck_s: 83
- time_travel_s: 372
- time_using_s: 707
- vacuums: 401
- xp_kill: 31698
- xp_kill_events: 423
- xp_other: 456
- xp_quest: 68667
- xp_rest_bonus: 0
- zone_changes: 347
