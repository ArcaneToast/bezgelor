# Day one: medic (Dominion), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `9aae214e` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 5302.6 s (budget 14400 s) |
| Quests | 186 completed of 193 attempted |
| Deaths | 6 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.6 |
| 4 | 174.8 |
| 5 | 623.3 |
| 6 | 1183.5 |
| 7 | 1359.0 |
| 8 | 1550.3 |
| 9 | 1838.0 |
| 10 | 2195.3 |
| 11 | 2706.3 |
| 12 | 3225.1 |
| 13 | 3887.0 |
| 14 | 4516.5 |
| 15 | 5302.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 9.2 | 56.6 | 47.4 |
| 5856 | Find Artemis Zin | 3 | completed | 57.2 | 133.7 | 76.5 |
| 5857 | Eldan Insecurity | 3 | completed | 134.2 | 146.2 | 12.0 |
| 5867 | Rerouting Power | 3 | completed | 146.8 | 151.2 | 4.4 |
| 5868 | Enter the Station | 3 | completed | 151.7 | 157.4 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 157.9 | 158.5 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 159.6 | 160.3 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 161.0 | 161.7 | 0.6 |
| 8963 | Eldan Transmitter  | 3 | completed | 162.4 | 162.9 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 163.9 | 164.5 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 165.3 | 174.6 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 176.1 | 176.6 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 177.8 | 205.3 | 27.5 |
| 5860 | Automated Repairs | 4 | completed | 205.9 | 230.4 | 24.5 |
| 5959 | The Key to Power | 4 | completed | 231.0 | 297.2 | 66.2 |
| 5861 | Unlocking Knowledge | 4 | completed | 297.7 | 298.3 | 0.6 |
| 5960 | Skeech Incursion  | 4 | accepted | 298.9 |  |  |
| 8826 | The Elder Cube | 4 | completed | 514.4 | 515.8 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 516.4 | 531.4 | 15.0 |
| 5864 | Unwelcome Guests | 5 | completed | 533.0 | 623.3 | 90.3 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 624.1 | 624.7 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 626.4 | 640.3 | 13.9 |
| 6602 | First Impressions | 6 | completed | 640.8 | 991.7 | 350.9 |
| 9165 | The Amenities of Lightreach | 5 | completed | 992.4 | 1003.5 | 11.2 |
| 6603 | Lightreach Mission | 6 | completed | 1004.1 | 1187.6 | 183.5 |
| 6607 | Heightened Security | 6 | completed | 1004.8 | 1060.4 | 55.6 |
| 6608 | Building Up the Mission | 6 | completed | 1061.2 | 1183.5 | 122.3 |
| 6609 | Mysteries from the Lake | 6 | completed | 1184.3 | 1187.0 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1188.2 | 1195.3 | 7.1 |
| 6605 | Against All Odds | 6 | completed | 1195.9 | 1199.8 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1200.4 | 1203.8 | 3.4 |
| 6610 | Glitterfur Assistance | 6 | completed | 1204.8 | 1271.5 | 66.8 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1272.1 | 1280.1 | 8.0 |
| 6785 | Boon of Hydris | 6 | completed | 1281.2 | 1283.7 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 1284.9 | 1286.3 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 1286.9 | 1344.2 | 57.2 |
| 3167 | Scent of Blood | 6 | completed | 1344.8 | 1359.0 | 14.2 |
| 3170 | Blood for Blood | 6 | completed | 1359.7 | 1365.3 | 5.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1365.9 | 1372.3 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 1372.9 | 1373.5 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1374.1 | 1375.9 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1376.6 | 1378.4 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1379.3 | 1381.4 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1382.0 | 1383.5 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1384.4 | 1386.5 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1387.2 | 1389.1 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1389.7 | 1465.9 | 76.2 |
| 3297 | Eaten! | 7 | completed | 1466.5 | 1469.3 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 1470.0 | 1470.9 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 1471.5 | 1538.2 | 66.7 |
| 3304 | Tamolo's Necromojo | 7 | completed | 1538.8 | 1550.3 | 11.5 |
| 5799 | The Staff and the Shaman | 7 | completed | 1550.9 | 1551.8 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 1552.8 | 1563.5 | 10.7 |
| 3179 | Totem Raider | 7 | completed | 1564.3 | 1572.7 | 8.3 |
| 6334 | Surface-to-Air | 7 | completed | 1573.8 | 1577.5 | 3.7 |
| 6485 | Unstable Accelerite | 7 | completed | 1578.6 | 1584.0 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 1586.7 | 1593.4 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 1594.0 | 1645.1 | 51.1 |
| 6594 | Hearts To Grow | 7 | completed | 1645.8 | 1652.6 | 6.8 |
| 6779 | No Refunds | 7 | completed | 1653.6 | 1656.2 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 1656.8 | 1662.2 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 1663.2 | 1663.8 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 1664.4 | 1670.7 | 6.3 |
| 6588 | Fair Trade | 7 | completed | 1671.4 | 1674.0 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 1675.1 | 1676.6 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 1677.2 | 1684.7 | 7.6 |
| 6591 | The Face of Justice | 7 | accepted | 1685.4 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 1699.2 | 1699.8 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 1700.5 | 1709.7 | 9.2 |
| 6582 | Dangerous Highlands | 8 | completed | 1710.3 | 1824.9 | 114.6 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 1825.5 | 1838.0 | 12.5 |
| 6581 | Better Than This | 8 | completed | 1838.7 | 1849.1 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 1850.1 | 1850.7 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 1851.9 | 1853.9 | 2.1 |
| 3369 | Clanlord Makaza | 8 | completed | 1854.5 | 1855.2 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 1855.8 | 1856.9 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 1857.5 | 1915.0 | 57.5 |
| 5607 | Capture the Mercenary | 8 | completed | 1915.6 | 1919.9 | 4.4 |
| 5608 | What's Mine is Mine | 8 | completed | 1920.6 | 1960.4 | 39.8 |
| 3163 | A Captive Audience | 8 | completed | 1961.0 | 1963.6 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 1964.3 | 1965.1 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 1965.9 | 1969.2 | 3.3 |
| 3160 | Cornered Prey | 8 | completed | 1969.8 | 1982.0 | 12.2 |
| 3507 | Chua Troubles | 9 | completed | 1982.6 | 1983.8 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 1984.4 | 1985.4 | 1.0 |
| 5714 | Turn Up the Heat | 9 | completed | 1986.0 | 2093.4 | 107.4 |
| 5758 | Mitey Infestation | 9 | completed | 2094.0 | 2186.8 | 92.7 |
| 5752 | Breaking Eggs | 9 | completed | 2187.4 | 2195.3 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 2196.1 | 2286.9 | 90.8 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 2287.6 | 2304.3 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 2305.1 | 2308.3 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 2308.9 | 2419.1 | 110.2 |
| 5694 | Fragments of the Past | 9 | accepted | 2420.6 |  |  |
| 5625 | Small Modifications | 9 | completed | 2424.5 | 2495.3 | 70.8 |
| 5626 | The Carnivorizor | 9 | completed | 2496.0 | 2537.8 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 2538.4 | 2542.7 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 2543.3 | 2551.1 | 7.7 |
| 7016 |  | 9 | completed | 2552.1 | 2553.3 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 2554.5 | 2559.3 | 4.8 |
| 6887 | Out For Lunch | 9 | completed | 2559.9 | 2568.6 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 2569.2 | 2707.3 | 138.1 |
| 6891 | Bug Zapper | 9 | completed | 2708.1 | 2711.6 | 3.5 |
| 6892 | Pincer Business | 9 | completed | 2712.3 | 2714.8 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 2715.4 | 2719.6 | 4.2 |
| 6597 | Raving Ravenok | 9 | completed | 2720.4 | 2729.7 | 9.3 |
| 6598 | A Bad Snog | 9 | completed | 2730.6 | 2858.9 | 128.4 |
| 6893 | Egg-Septional Coordination | 9 | completed | 2859.9 | 2870.0 | 10.1 |
| 6908 | Exciting Discoveries | 10 | completed | 2870.9 | 2871.9 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 2872.5 | 2954.9 | 82.4 |
| 6911 | Creepy Origins | 10 | completed | 2955.5 | 2963.0 | 7.4 |
| 6912 | Lost in Translation | 10 | accepted | 2963.6 |  |  |
| 6918 | Unnatural Selection | 10 | completed | 2975.9 | 3125.6 | 149.7 |
| 6917 | Power It Up | 10 | completed | 3126.3 | 3136.0 | 9.7 |
| 6915 | Antiquities Below the Soil | 10 | completed | 3136.6 | 3149.0 | 12.4 |
| 6916 | Ultrasonic Barriers | 10 | completed | 3149.8 | 3162.2 | 12.4 |
| 6914 | Security Protocol | 10 | completed | 3162.8 | 3220.8 | 57.9 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 3222.0 | 3222.6 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 3223.8 | 3225.1 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 3225.9 | 3298.6 | 72.7 |
| 5511 | Hostile Negotiations | 10 | completed | 3299.3 | 3302.9 | 3.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 3303.5 | 3304.4 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 3305.0 | 3399.5 | 94.5 |
| 5519 | Picking up the Pieces  | 10 | completed | 3400.1 | 3405.6 | 5.5 |
| 5513 | Challenge the Strongest | 10 | completed | 3406.6 | 3550.2 | 143.6 |
| 5514 | Innovative Methods | 10 | completed | 3550.9 | 3562.2 | 11.3 |
| 5515 | Secrets of the Falkrin | 10 | completed | 3562.8 | 3571.9 | 9.0 |
| 5632 | Cause and Defect | 10 | completed | 3572.9 | 3582.2 | 9.3 |
| 5688 | Zamm in a Jam | 10 | completed | 3583.2 | 3682.1 | 98.9 |
| 3509 | An Aurin Infestation | 11 | completed | 3682.8 | 3718.3 | 35.5 |
| 5633 | Into the Wild | 11 | completed | 3718.9 | 3725.9 | 7.0 |
| 5634 | Wildwood Terraformer | 11 | accepted | 3726.5 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 3787.4 | 3797.2 | 9.8 |
| 5521 | Primal Air Energies | 11 | completed | 3798.3 | 3805.0 | 6.8 |
| 5520 | Demoralize Them | 11 | completed | 3805.6 | 3825.3 | 19.7 |
| 3645 |  | 11 | accepted | 3826.6 |  |  |
| 7047 | Mine Control | 11 | completed | 3827.8 | 3841.9 | 14.1 |
| 7031 | Augmentations for Analysis | 11 | completed | 3842.8 | 3869.9 | 27.1 |
| 6885 | Language of the Gods | 11 | completed | 3870.8 | 3882.7 | 11.9 |
| 6878 | Deciphering the Unknown | 11 | completed | 3883.6 | 3887.0 | 3.4 |
| 6879 | Blackout | 11 | completed | 3887.8 | 3908.7 | 20.9 |
| 6884 | Keep Them Separated | 11 | completed | 3909.3 | 4015.6 | 106.2 |
| 6880 | Fade from Black | 11 | completed | 4016.4 | 4050.5 | 34.1 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 4051.1 | 4071.8 | 20.7 |
| 6882 | Blinding Light | 11 | accepted | 4072.4 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 4089.3 | 4102.3 | 13.0 |
| 6648 | A Vigilant Defense | 12 | completed | 4103.3 | 4106.8 | 3.5 |
| 6649 | Into the Woods | 12 | completed | 4107.4 | 4113.6 | 6.2 |
| 6650 | Scientific Method | 12 | completed | 4114.3 | 4190.8 | 76.5 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 4191.8 | 4196.1 | 4.3 |
| 6814 | Delayed Delivery | 12 | completed | 4196.7 | 4197.9 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 4198.6 | 4217.2 | 18.6 |
| 6652 | Planned Fallout | 12 | completed | 4217.8 | 4230.2 | 12.4 |
| 6806 | Quarantine Enforcement | 12 | completed | 4230.9 | 4278.5 | 47.6 |
| 6653 | The Antidote | 12 | completed | 4279.2 | 4294.2 | 15.0 |
| 6737 | An Act of Aggression | 12 | completed | 4295.2 | 4343.0 | 47.8 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 4343.6 | 4344.3 | 0.6 |
| 6612 | Sobering Up | 12 | completed | 4345.0 | 4353.9 | 8.9 |
| 6615 | Ravenok Menace | 12 | completed | 4354.6 | 4428.2 | 73.6 |
| 6613 | Locating the Crash Site | 12 | completed | 4428.8 | 4442.9 | 14.1 |
| 6617 | Identifying the Deceased | 12 | completed | 4443.5 | 4471.3 | 27.7 |
| 6644 | Copperworth Village | 12 | completed | 4471.9 | 4483.7 | 11.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 4484.3 | 4516.5 | 32.2 |
| 6734 | Knock Knock | 12 | completed | 4517.3 | 4524.4 | 7.1 |
| 6632 | Tall Tales | 12 | completed | 4525.0 | 4526.1 | 1.0 |
| 6636 | Ikthian Insights | 12 | completed | 4526.7 | 4538.7 | 12.0 |
| 6634 | Unidentified Flying Object | 12 | completed | 4539.3 | 4543.4 | 4.1 |
| 6635 | Dead End | 12 | completed | 4544.0 | 4604.8 | 60.7 |
| 6616 | Scaring the Scavengers | 12 | completed | 4605.9 | 4620.8 | 15.0 |
| 6037 | Firewalker SOS | 12 | completed | 4622.1 | 4644.7 | 22.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 4645.4 | 4656.0 | 10.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 4656.6 | 4688.3 | 31.7 |
| 6047 | The Root of Treachery | 12 | completed | 4689.1 | 4692.6 | 3.5 |
| 6052 | Up in Flames | 12 | completed | 4693.6 | 4700.9 | 7.3 |
| 5924 | A Shocking Solution | 12 | completed | 4701.5 | 4754.6 | 53.1 |
| 5881 | Conservation Efforts | 12 | completed | 4755.2 | 4766.9 | 11.7 |
| 5911 | Lost Mammodin | 12 | completed | 4767.6 | 4772.8 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 4773.4 | 4787.3 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 4787.9 | 4790.8 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 4791.4 | 4855.0 | 63.6 |
| 5922 | What Must Be Done | 12 | completed | 4855.6 | 4861.3 | 5.7 |
| 3622 | A Grave Threat | 13 | completed | 4862.3 | 4863.2 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 4863.8 | 4869.0 | 5.1 |
| 5925 | A Meeting in Darkness | 13 | completed | 4869.6 | 4876.6 | 7.0 |
| 5926 | Righteous Fury | 13 | completed | 4877.3 | 4993.8 | 116.5 |
| 5927 | A Violent End | 13 | completed | 4994.4 | 5006.4 | 12.0 |
| 3655 | Collecting Bones | 13 | completed | 5007.3 | 5019.5 | 12.2 |
| 3651 | Stick It to Them! | 13 | completed | 5020.3 | 5256.4 | 236.1 |
| 5916 | Emergency Support | 13 | completed | 5257.3 | 5259.1 | 1.9 |
| 5917 | Getting the Band Back Together | 13 | completed | 5259.8 | 5265.1 | 5.3 |
| 5972 | Find Lady Zin | 13 | completed | 5265.8 | 5266.4 | 0.6 |
| 5918 | Eldan Decryption | 13 | completed | 5267.1 | 5273.2 | 6.1 |
| 5919 | Hostile Acquisitions | 13 | completed | 5273.8 | 5297.2 | 23.4 |
| 5920 | Unlocking the Gate | 13 | completed | 5297.9 | 5302.1 | 4.2 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5960 Skeech Incursion  | the objective didn't advance in three tries | activate [26640]; objective text: "Collapse $m(creature=26640)"; progress 3/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6912 Lost in Translation | the objective didn't advance in three tries | activate [32998]; objective text: "Find the second Bio-Mech Infosphere Data"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [24540]; objective text: "Recover Eldan Power Crystals from $m(Creature=24540)"; progress 0/3 after 3 attempts (2 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 7
- action_set_updates: 9
- activations: 415
- amps_taken: 11
- bags_full: 323
- cast_refused_0x33: 422
- cast_refused_0xD: 531
- cast_refused_0xF: 14
- casts: 3045
- client_packets_received: 242359
- combat_log_entries: 10373
- csi_answered: 69
- deaths: 6
- doors: 31
- equipped_upgrades: 2
- events_not_started: 1
- fight_notes: 1
- fight_seconds: 2250
- fight_secs_futile: 10
- fight_secs_killed: 2240
- fights_futile: 1
- fights_killed: 387
- fights_unfinished: 1
- group_quests_skipped: 9
- heals_cast: 16
- holdouts_ended: 3
- holocrypt_wakes: 3
- junk_deleted: 18
- kills: 387
- loot_granted: 850
- loot_offered: 850
- objective_attempts: 354
- path_missions_completed: 3
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 8
- quest_ability_casts: 58
- quests_completed: 186
- repairs: 2
- rest_heals: 100
- server_warnings_by_tag: {'Ability': 7, 'Terrain': 1}
- spells_started: 15860
- teleports: 60
- time_combat_s: 2451
- time_dialog_s: 119
- time_housekeeping_s: 8
- time_loot_s: 335
- time_overhead_s: 500
- time_pump_s: 5172
- time_recover_s: 652
- time_side_s: 134
- time_stuck_s: 34
- time_travel_s: 394
- time_using_s: 710
- vacuums: 379
- xp_kill: 29990
- xp_kill_events: 427
- xp_other: 456
- xp_quest: 69725
- xp_rest_bonus: 0
- zone_changes: 362
