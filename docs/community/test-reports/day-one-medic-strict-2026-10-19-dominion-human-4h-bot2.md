# Day one: medic (Dominion), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `eb46f339` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 5068.3 s (budget 14400 s) |
| Quests | 182 completed of 189 attempted |
| Deaths | 3 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.5 |
| 4 | 163.6 |
| 5 | 571.8 |
| 6 | 1108.5 |
| 7 | 1252.2 |
| 8 | 1433.9 |
| 9 | 1714.3 |
| 10 | 2067.2 |
| 11 | 2587.3 |
| 12 | 3087.3 |
| 13 | 3644.9 |
| 14 | 4215.7 |
| 15 | 5067.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.0 | 62.8 | 54.8 |
| 5856 | Find Artemis Zin | 3 | completed | 63.3 | 122.4 | 59.1 |
| 5857 | Eldan Insecurity | 3 | completed | 123.0 | 135.0 | 12.0 |
| 5867 | Rerouting Power | 3 | completed | 135.5 | 140.0 | 4.5 |
| 5868 | Enter the Station | 3 | completed | 140.6 | 146.2 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 146.8 | 147.3 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 148.5 | 149.2 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 149.9 | 150.5 | 0.6 |
| 8963 | Eldan Transmitter  | 3 | completed | 151.2 | 151.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 152.8 | 153.3 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 154.1 | 163.4 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 164.9 | 165.5 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 166.6 | 197.7 | 31.0 |
| 5860 | Automated Repairs | 4 | completed | 198.2 | 222.8 | 24.5 |
| 5959 | The Key to Power | 4 | completed | 223.3 | 285.1 | 61.8 |
| 5861 | Unlocking Knowledge | 4 | completed | 285.7 | 286.2 | 0.6 |
| 5960 | Skeech Incursion  | 4 | accepted | 286.8 |  |  |
| 8826 | The Elder Cube | 4 | completed | 460.2 | 461.6 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 462.1 | 477.1 | 15.0 |
| 5864 | Unwelcome Guests | 5 | completed | 478.8 | 571.8 | 93.0 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 572.5 | 573.1 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 575.0 | 586.4 | 11.5 |
| 6602 | First Impressions | 6 | completed | 587.0 | 967.9 | 380.9 |
| 9165 | The Amenities of Lightreach | 5 | completed | 968.5 | 979.6 | 11.2 |
| 6603 | Lightreach Mission | 6 | completed | 980.3 | 1112.6 | 132.4 |
| 6607 | Heightened Security | 6 | completed | 980.9 | 1018.6 | 37.7 |
| 6608 | Building Up the Mission | 6 | completed | 1019.4 | 1108.5 | 89.1 |
| 6609 | Mysteries from the Lake | 6 | completed | 1109.3 | 1112.0 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1113.2 | 1120.3 | 7.1 |
| 6605 | Against All Odds | 6 | completed | 1120.9 | 1124.8 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1125.4 | 1128.7 | 3.3 |
| 6610 | Glitterfur Assistance | 6 | completed | 1129.7 | 1182.4 | 52.7 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1183.0 | 1190.9 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 1192.1 | 1194.5 | 2.4 |
| 9453 | Venture into Deradune! | 6 | completed | 1195.7 | 1197.1 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 1197.7 | 1237.4 | 39.7 |
| 3167 | Scent of Blood | 6 | completed | 1238.0 | 1252.2 | 14.2 |
| 3170 | Blood for Blood | 6 | completed | 1253.0 | 1258.5 | 5.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1259.1 | 1265.5 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 1266.1 | 1266.7 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1267.3 | 1269.1 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1269.8 | 1271.6 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1272.4 | 1274.5 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1275.2 | 1276.7 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1277.6 | 1279.7 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1280.4 | 1282.2 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1282.9 | 1349.9 | 67.0 |
| 3297 | Eaten! | 7 | completed | 1350.5 | 1353.2 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 1353.9 | 1354.9 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 1355.5 | 1421.6 | 66.1 |
| 3304 | Tamolo's Necromojo | 7 | completed | 1422.2 | 1433.9 | 11.7 |
| 5799 | The Staff and the Shaman | 7 | completed | 1434.5 | 1435.4 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 1436.4 | 1447.1 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 1448.0 | 1456.0 | 8.0 |
| 6334 | Surface-to-Air | 7 | completed | 1457.1 | 1460.7 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 1461.8 | 1467.3 | 5.5 |
| 6593 | Spirits To Tend | 7 | completed | 1469.9 | 1476.6 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 1477.2 | 1520.5 | 43.3 |
| 6594 | Hearts To Grow | 7 | completed | 1521.2 | 1528.0 | 6.8 |
| 6779 | No Refunds | 7 | completed | 1529.0 | 1531.5 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 1532.1 | 1537.5 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 1538.5 | 1539.1 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 1539.7 | 1546.1 | 6.3 |
| 6588 | Fair Trade | 7 | completed | 1546.7 | 1549.4 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 1550.4 | 1551.9 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 1552.5 | 1560.0 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 1560.6 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 1574.4 | 1575.0 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 1575.6 | 1584.0 | 8.3 |
| 6582 | Dangerous Highlands | 8 | completed | 1584.6 | 1689.3 | 104.8 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 1689.9 | 1703.3 | 13.3 |
| 6581 | Better Than This | 8 | completed | 1703.9 | 1714.3 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 1715.4 | 1716.0 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 1717.2 | 1719.2 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 1719.8 | 1720.5 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 1721.1 | 1722.2 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 1722.8 | 1782.4 | 59.6 |
| 5607 | Capture the Mercenary | 8 | completed | 1783.0 | 1787.3 | 4.4 |
| 5608 | What's Mine is Mine | 8 | completed | 1788.0 | 1824.1 | 36.1 |
| 3163 | A Captive Audience | 8 | completed | 1824.7 | 1827.4 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 1828.0 | 1828.8 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 1829.7 | 1833.1 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 1833.7 | 1845.9 | 12.2 |
| 3507 | Chua Troubles | 9 | completed | 1846.6 | 1847.7 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 1848.4 | 1849.3 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 1849.9 | 1955.1 | 105.2 |
| 5758 | Mitey Infestation | 9 | completed | 1955.8 | 2058.6 | 102.8 |
| 5752 | Breaking Eggs | 9 | completed | 2059.2 | 2067.2 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 2068.0 | 2161.6 | 93.6 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 2162.3 | 2179.1 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 2179.8 | 2183.1 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 2183.7 | 2263.7 | 80.0 |
| 5694 | Fragments of the Past | 9 | accepted | 2265.2 |  |  |
| 5625 | Small Modifications | 9 | completed | 2269.1 | 2343.0 | 73.9 |
| 5626 | The Carnivorizor | 9 | completed | 2343.6 | 2385.4 | 41.8 |
| 5627 | Rogue Razortails | 9 | completed | 2386.1 | 2390.3 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 2391.0 | 2398.7 | 7.8 |
| 7016 |  | 9 | completed | 2399.8 | 2401.0 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 2402.2 | 2407.0 | 4.8 |
| 6887 | Out For Lunch | 9 | completed | 2407.6 | 2416.3 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 2416.9 | 2588.4 | 171.5 |
| 6891 | Bug Zapper | 9 | completed | 2589.0 | 2592.0 | 3.1 |
| 6892 | Pincer Business | 9 | completed | 2592.7 | 2595.2 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 2595.8 | 2600.1 | 4.3 |
| 6597 | Raving Ravenok | 9 | completed | 2600.9 | 2610.2 | 9.3 |
| 6598 | A Bad Snog | 9 | completed | 2611.0 | 2741.7 | 130.6 |
| 6893 | Egg-Septional Coordination | 9 | completed | 2742.7 | 2752.6 | 10.0 |
| 6908 | Exciting Discoveries | 10 | completed | 2753.6 | 2754.6 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 2755.2 | 2828.0 | 72.8 |
| 6911 | Creepy Origins | 10 | completed | 2828.6 | 2836.1 | 7.5 |
| 6912 | Lost in Translation | 10 | accepted | 2836.7 |  |  |
| 6918 | Unnatural Selection | 10 | completed | 2849.1 | 2978.0 | 129.0 |
| 6917 | Power It Up | 10 | completed | 2978.8 | 2988.5 | 9.7 |
| 6915 | Antiquities Below the Soil | 10 | completed | 2989.1 | 3001.5 | 12.4 |
| 6916 | Ultrasonic Barriers | 10 | completed | 3002.3 | 3014.7 | 12.4 |
| 6914 | Security Protocol | 10 | completed | 3015.3 | 3087.3 | 72.0 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 3088.7 | 3089.3 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 3090.5 | 3091.8 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 3092.4 | 3164.9 | 72.4 |
| 5511 | Hostile Negotiations | 10 | completed | 3165.5 | 3169.1 | 3.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 3169.8 | 3170.6 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 3171.2 | 3263.2 | 91.9 |
| 5519 | Picking up the Pieces  | 10 | completed | 3263.8 | 3269.3 | 5.5 |
| 5513 | Challenge the Strongest | 10 | completed | 3270.2 | 3387.0 | 116.8 |
| 5514 | Innovative Methods | 10 | completed | 3387.6 | 3399.0 | 11.3 |
| 5515 | Secrets of the Falkrin | 10 | completed | 3399.6 | 3408.6 | 8.9 |
| 5632 | Cause and Defect | 10 | completed | 3409.5 | 3418.8 | 9.2 |
| 5688 | Zamm in a Jam | 10 | completed | 3419.7 | 3521.6 | 101.9 |
| 3509 | An Aurin Infestation | 11 | completed | 3522.2 | 3554.5 | 32.3 |
| 5633 | Into the Wild | 11 | completed | 3555.1 | 3562.0 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | completed | 3562.6 | 3574.2 | 11.5 |
| 5650 | The Guardian of the Grove | 11 | completed | 3575.1 | 3591.8 | 16.7 |
| 5521 | Primal Air Energies | 11 | completed | 3592.8 | 3599.6 | 6.8 |
| 5520 | Demoralize Them | 11 | completed | 3600.2 | 3619.6 | 19.4 |
| 3645 |  | 11 | accepted | 3620.8 |  |  |
| 7047 | Mine Control | 11 | completed | 3622.1 | 3635.9 | 13.9 |
| 7031 | Augmentations for Analysis | 11 | completed | 3636.9 | 3644.9 | 8.1 |
| 6885 | Language of the Gods | 11 | completed | 3646.0 | 3659.0 | 13.0 |
| 6878 | Deciphering the Unknown | 11 | completed | 3660.0 | 3663.8 | 3.8 |
| 6879 | Blackout | 11 | completed | 3664.6 | 3723.6 | 58.9 |
| 6884 | Keep Them Separated | 11 | completed | 3724.2 | 3827.9 | 103.7 |
| 6880 | Fade from Black | 11 | completed | 3828.8 | 3862.8 | 34.0 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 3863.4 | 3883.4 | 20.0 |
| 6882 | Blinding Light | 11 | accepted | 3884.0 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 3900.9 | 3913.8 | 13.0 |
| 6648 | A Vigilant Defense | 12 | completed | 3914.8 | 3918.3 | 3.5 |
| 6649 | Into the Woods | 12 | completed | 3918.9 | 3924.9 | 6.1 |
| 6650 | Scientific Method | 12 | completed | 3925.6 | 4001.3 | 75.7 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 4002.2 | 4006.5 | 4.3 |
| 6814 | Delayed Delivery | 12 | completed | 4007.1 | 4008.3 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 4008.9 | 4021.6 | 12.6 |
| 6652 | Planned Fallout | 12 | completed | 4022.2 | 4034.7 | 12.5 |
| 6806 | Quarantine Enforcement | 12 | completed | 4035.3 | 4081.6 | 46.3 |
| 6653 | The Antidote | 12 | completed | 4082.2 | 4089.7 | 7.5 |
| 6737 | An Act of Aggression | 12 | completed | 4090.9 | 4128.0 | 37.2 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 4128.7 | 4129.4 | 0.7 |
| 6612 | Sobering Up | 12 | completed | 4130.0 | 4138.8 | 8.8 |
| 6615 | Ravenok Menace | 12 | completed | 4139.5 | 4200.8 | 61.4 |
| 6613 | Locating the Crash Site | 12 | completed | 4201.5 | 4215.7 | 14.2 |
| 6617 | Identifying the Deceased | 12 | completed | 4216.5 | 4244.1 | 27.7 |
| 6644 | Copperworth Village | 12 | completed | 4244.8 | 4256.5 | 11.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 4257.2 | 4289.5 | 32.3 |
| 6734 | Knock Knock | 12 | completed | 4290.1 | 4297.3 | 7.1 |
| 6632 | Tall Tales | 12 | completed | 4297.9 | 4299.1 | 1.2 |
| 6636 | Ikthian Insights | 12 | completed | 4299.7 | 4311.3 | 11.6 |
| 6634 | Unidentified Flying Object | 12 | completed | 4312.0 | 4316.1 | 4.1 |
| 6635 | Dead End | 12 | completed | 4316.7 | 4378.6 | 61.9 |
| 6616 | Scaring the Scavengers | 12 | completed | 4379.8 | 4391.9 | 12.1 |
| 6037 | Firewalker SOS | 12 | completed | 4393.1 | 4415.8 | 22.7 |
| 6045 | Hunting the Mercenary | 12 | completed | 4416.5 | 4427.2 | 10.7 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 4427.8 | 4459.7 | 31.9 |
| 6047 | The Root of Treachery | 12 | completed | 4460.5 | 4464.0 | 3.5 |
| 6052 | Up in Flames | 12 | completed | 4465.0 | 4472.4 | 7.4 |
| 5924 | A Shocking Solution | 12 | completed | 4473.1 | 4523.4 | 50.4 |
| 5881 | Conservation Efforts | 12 | completed | 4524.1 | 4535.9 | 11.8 |
| 5911 | Lost Mammodin | 12 | completed | 4536.6 | 4541.9 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 4542.5 | 4556.6 | 14.0 |
| 5915 | Poacher Hunt | 12 | completed | 4557.3 | 4560.2 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 4560.9 | 4625.3 | 64.4 |
| 5922 | What Must Be Done | 12 | completed | 4626.0 | 4635.3 | 9.4 |
| 3622 | A Grave Threat | 13 | completed | 4636.4 | 4637.4 | 1.0 |
| 5883 | Honor the Dead | 13 | completed | 4638.0 | 4643.2 | 5.2 |
| 5925 | A Meeting in Darkness | 13 | completed | 4643.9 | 4651.0 | 7.1 |
| 5926 | Righteous Fury | 13 | completed | 4651.7 | 4788.5 | 136.8 |
| 5927 | A Violent End | 13 | completed | 4789.2 | 4801.8 | 12.6 |
| 3655 | Collecting Bones | 13 | completed | 4802.7 | 4814.9 | 12.3 |
| 3651 | Stick It to Them! | 13 | accepted | 4815.8 |  |  |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 5061.5 | 5063.5 | 2.0 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 5064.2 | 5067.7 | 3.5 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5960 Skeech Incursion  | the objective didn't advance in three tries | activate [26640]; objective text: "Collapse $m(creature=26640)"; progress 1/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6912 Lost in Translation | the objective didn't advance in three tries | activate [32998]; objective text: "Find the second Bio-Mech Infosphere Data"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 7/9 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |

## Counters

- action_set_in_combat: 14
- action_set_updates: 10
- activations: 414
- amps_taken: 12
- bags_full: 320
- cast_refused_0x33: 423
- cast_refused_0xD: 525
- cast_refused_0xF: 13
- casts: 3009
- client_packets_received: 237336
- combat_log_entries: 10159
- csi_answered: 69
- deaths: 3
- doors: 31
- equipped_upgrades: 4
- events_not_started: 1
- fight_notes: 2
- fight_seconds: 2248
- fight_secs_died: 12
- fight_secs_futile: 10
- fight_secs_killed: 2226
- fights_died: 1
- fights_futile: 1
- fights_killed: 399
- fights_unfinished: 2
- group_quests_skipped: 9
- heals_cast: 14
- holdouts_ended: 3
- holocrypt_wakes: 2
- junk_deleted: 14
- kills: 399
- loot_granted: 792
- loot_offered: 792
- objective_attempts: 347
- path_missions_completed: 3
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 7
- quest_ability_casts: 58
- quests_completed: 182
- repairs: 2
- rest_heals: 89
- retreats: 1
- server_warnings_by_tag: {'Ability': 14, 'Terrain': 1}
- spells_started: 15524
- teleports: 63
- time_combat_s: 2447
- time_dialog_s: 116
- time_housekeeping_s: 8
- time_loot_s: 345
- time_overhead_s: 462
- time_pump_s: 4942
- time_recover_s: 510
- time_side_s: 136
- time_stuck_s: 84
- time_travel_s: 354
- time_using_s: 688
- vacuums: 385
- xp_kill: 30691
- xp_kill_events: 423
- xp_other: 456
- xp_quest: 69320
- xp_rest_bonus: 0
- zone_changes: 359
