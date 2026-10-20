# Day one: stalker (Dominion), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `eb46f339` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 7683.6 s (budget 14400 s) |
| Quests | 182 completed of 189 attempted |
| Deaths | 8 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.6 |
| 4 | 161.0 |
| 5 | 746.9 |
| 6 | 1391.4 |
| 7 | 1600.1 |
| 8 | 2013.9 |
| 9 | 2479.4 |
| 10 | 3197.3 |
| 11 | 3859.6 |
| 12 | 4740.2 |
| 13 | 5642.0 |
| 14 | 6617.3 |
| 15 | 7683.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.2 | 52.3 | 44.0 |
| 5856 | Find Artemis Zin | 3 | completed | 52.8 | 119.6 | 66.8 |
| 5857 | Eldan Insecurity | 3 | completed | 120.2 | 132.2 | 12.0 |
| 5867 | Rerouting Power | 3 | completed | 132.7 | 137.4 | 4.6 |
| 5868 | Enter the Station | 3 | completed | 137.9 | 143.7 | 5.7 |
| 6789 | Introduction to the Caretaker | 3 | completed | 144.2 | 144.8 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 145.9 | 146.6 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 147.3 | 148.0 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 148.7 | 149.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 150.2 | 150.8 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 151.6 | 160.9 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 162.4 | 162.9 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 164.1 | 213.5 | 49.5 |
| 5860 | Automated Repairs | 4 | completed | 214.1 | 239.0 | 24.9 |
| 5959 | The Key to Power | 4 | completed | 239.5 | 380.0 | 140.5 |
| 5861 | Unlocking Knowledge | 4 | completed | 380.6 | 381.1 | 0.6 |
| 5960 | Skeech Incursion  | 4 | accepted | 381.7 |  |  |
| 8826 | The Elder Cube | 4 | completed | 560.2 | 561.6 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 562.1 | 596.1 | 33.9 |
| 5864 | Unwelcome Guests | 5 | completed | 616.7 | 746.9 | 130.2 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 747.7 | 748.4 | 0.7 |
| 5866 | A Daring Escape | 5 | completed | 750.3 | 793.5 | 43.2 |
| 6602 | First Impressions | 6 | completed | 794.1 | 1162.2 | 368.1 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1162.8 | 1173.9 | 11.1 |
| 6603 | Lightreach Mission | 6 | completed | 1174.5 | 1395.5 | 221.0 |
| 6607 | Heightened Security | 6 | completed | 1175.2 | 1236.8 | 61.6 |
| 6608 | Building Up the Mission | 6 | completed | 1237.6 | 1391.4 | 153.8 |
| 6609 | Mysteries from the Lake | 6 | completed | 1392.2 | 1394.9 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1396.1 | 1403.2 | 7.1 |
| 6605 | Against All Odds | 6 | completed | 1403.8 | 1407.7 | 4.0 |
| 6606 | Recognition of Faith | 6 | completed | 1408.4 | 1411.6 | 3.2 |
| 6610 | Glitterfur Assistance | 6 | completed | 1412.6 | 1496.9 | 84.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1497.5 | 1505.4 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 1506.5 | 1509.0 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 1510.1 | 1511.5 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 1512.1 | 1580.4 | 68.2 |
| 3167 | Scent of Blood | 6 | completed | 1581.0 | 1600.1 | 19.2 |
| 3170 | Blood for Blood | 6 | completed | 1600.9 | 1606.4 | 5.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1607.0 | 1613.4 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 1614.0 | 1614.6 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1615.2 | 1617.0 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1617.6 | 1619.4 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1620.3 | 1622.4 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1623.1 | 1624.5 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1625.4 | 1627.5 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1628.3 | 1630.1 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1630.7 | 1886.0 | 255.3 |
| 3297 | Eaten! | 7 | completed | 1886.7 | 1889.5 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 1890.1 | 1891.2 | 1.1 |
| 3302 | Mojo Moodies | 7 | completed | 1891.8 | 2003.8 | 112.0 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2004.4 | 2013.9 | 9.4 |
| 5799 | The Staff and the Shaman | 7 | completed | 2014.5 | 2015.5 | 1.1 |
| 5444 | Explosive Mammodin | 7 | completed | 2016.5 | 2027.2 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 2028.0 | 2036.4 | 8.3 |
| 6334 | Surface-to-Air | 7 | completed | 2037.4 | 2041.1 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 2042.2 | 2047.6 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 2050.2 | 2057.0 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2057.6 | 2159.9 | 102.3 |
| 6594 | Hearts To Grow | 7 | completed | 2160.6 | 2167.4 | 6.8 |
| 6779 | No Refunds | 7 | completed | 2168.4 | 2171.0 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2171.6 | 2177.0 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2178.0 | 2178.6 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2179.2 | 2185.6 | 6.4 |
| 6588 | Fair Trade | 7 | completed | 2186.2 | 2188.9 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 2190.0 | 2191.5 | 1.5 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2192.1 | 2199.6 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 2200.3 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2214.2 | 2214.8 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2215.5 | 2234.8 | 19.3 |
| 6582 | Dangerous Highlands | 8 | completed | 2235.4 | 2456.4 | 221.0 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2457.1 | 2468.3 | 11.2 |
| 6581 | Better Than This | 8 | completed | 2468.9 | 2479.4 | 10.5 |
| 6599 | Shrine of the Masters | 8 | completed | 2480.5 | 2481.1 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2482.4 | 2484.4 | 2.1 |
| 3369 | Clanlord Makaza | 8 | completed | 2485.1 | 2485.7 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2486.3 | 2487.4 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2488.1 | 2574.9 | 86.9 |
| 5607 | Capture the Mercenary | 8 | completed | 2575.6 | 2580.0 | 4.5 |
| 5608 | What's Mine is Mine | 8 | completed | 2580.6 | 2637.3 | 56.7 |
| 3163 | A Captive Audience | 8 | completed | 2638.0 | 2640.7 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 2641.3 | 2642.1 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 2643.0 | 2646.3 | 3.3 |
| 3160 | Cornered Prey | 8 | completed | 2647.0 | 2659.2 | 12.3 |
| 3507 | Chua Troubles | 9 | completed | 2659.9 | 2661.1 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 2661.7 | 2662.6 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 2663.3 | 2839.6 | 176.3 |
| 5758 | Mitey Infestation | 9 | completed | 2840.2 | 3032.4 | 192.2 |
| 5752 | Breaking Eggs | 9 | completed | 3033.1 | 3041.1 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 3041.7 | 3198.1 | 156.4 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3198.7 | 3215.5 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 3216.3 | 3219.5 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3220.1 | 3365.9 | 145.8 |
| 5694 | Fragments of the Past | 9 | accepted | 3367.4 |  |  |
| 5625 | Small Modifications | 9 | completed | 3371.2 | 3477.3 | 106.1 |
| 5626 | The Carnivorizor | 9 | completed | 3477.9 | 3519.8 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 3520.4 | 3524.7 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 3525.3 | 3540.1 | 14.8 |
| 7016 |  | 9 | completed | 3541.2 | 3542.4 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 3543.6 | 3548.5 | 4.9 |
| 6887 | Out For Lunch | 9 | completed | 3549.1 | 3557.8 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 3558.4 | 3860.6 | 302.2 |
| 6891 | Bug Zapper | 9 | completed | 3861.3 | 3864.3 | 3.1 |
| 6892 | Pincer Business | 9 | completed | 3864.9 | 3867.5 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 3868.1 | 3872.4 | 4.3 |
| 6597 | Raving Ravenok | 9 | completed | 3873.2 | 3882.6 | 9.4 |
| 6598 | A Bad Snog | 9 | completed | 3883.4 | 4123.3 | 239.9 |
| 6893 | Egg-Septional Coordination | 9 | completed | 4124.5 | 4134.5 | 10.1 |
| 6908 | Exciting Discoveries | 10 | completed | 4135.5 | 4136.5 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 4137.2 | 4289.5 | 152.3 |
| 6911 | Creepy Origins | 10 | completed | 4290.1 | 4297.5 | 7.5 |
| 6912 | Lost in Translation | 10 | accepted | 4298.2 |  |  |
| 6918 | Unnatural Selection | 10 | completed | 4310.6 | 4569.7 | 259.1 |
| 6917 | Power It Up | 10 | completed | 4570.4 | 4580.2 | 9.7 |
| 6915 | Antiquities Below the Soil | 10 | completed | 4580.8 | 4593.2 | 12.4 |
| 6916 | Ultrasonic Barriers | 10 | completed | 4594.0 | 4606.4 | 12.4 |
| 6914 | Security Protocol | 10 | completed | 4607.0 | 4738.3 | 131.4 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 4739.6 | 4740.2 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 4741.6 | 4742.9 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 4743.5 | 4820.2 | 76.7 |
| 5511 | Hostile Negotiations | 10 | completed | 4820.8 | 4824.5 | 3.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 4825.1 | 4826.0 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 4826.6 | 5041.4 | 214.8 |
| 5519 | Picking up the Pieces  | 10 | completed | 5042.0 | 5047.5 | 5.5 |
| 5513 | Challenge the Strongest | 10 | completed | 5048.5 | 5172.8 | 124.3 |
| 5514 | Innovative Methods | 10 | completed | 5173.4 | 5184.9 | 11.4 |
| 5515 | Secrets of the Falkrin | 10 | completed | 5185.5 | 5223.8 | 38.3 |
| 5632 | Cause and Defect | 10 | completed | 5224.8 | 5234.0 | 9.2 |
| 5688 | Zamm in a Jam | 10 | completed | 5234.9 | 5425.0 | 190.1 |
| 3509 | An Aurin Infestation | 11 | completed | 5425.6 | 5490.3 | 64.6 |
| 5633 | Into the Wild | 11 | completed | 5490.9 | 5497.8 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | completed | 5498.4 | 5529.1 | 30.7 |
| 5650 | The Guardian of the Grove | 11 | completed | 5530.1 | 5569.5 | 39.4 |
| 5521 | Primal Air Energies | 11 | completed | 5570.5 | 5577.3 | 6.7 |
| 5520 | Demoralize Them | 11 | completed | 5577.9 | 5597.6 | 19.7 |
| 3645 |  | 11 | accepted | 5598.8 |  |  |
| 7047 | Mine Control | 11 | completed | 5600.0 | 5613.9 | 13.9 |
| 7031 | Augmentations for Analysis | 11 | completed | 5614.9 | 5642.0 | 27.1 |
| 6885 | Language of the Gods | 11 | completed | 5643.0 | 5654.9 | 11.9 |
| 6878 | Deciphering the Unknown | 11 | completed | 5655.8 | 5659.2 | 3.4 |
| 6879 | Blackout | 11 | completed | 5659.8 | 5680.3 | 20.5 |
| 6884 | Keep Them Separated | 11 | completed | 5681.0 | 5900.7 | 219.8 |
| 6880 | Fade from Black | 11 | completed | 5901.6 | 5936.5 | 34.9 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 5937.2 | 5967.4 | 30.2 |
| 6882 | Blinding Light | 11 | accepted | 5968.1 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 5998.3 | 6014.4 | 16.1 |
| 6648 | A Vigilant Defense | 12 | completed | 6015.4 | 6018.9 | 3.5 |
| 6649 | Into the Woods | 12 | completed | 6019.6 | 6025.8 | 6.2 |
| 6650 | Scientific Method | 12 | completed | 6026.5 | 6174.2 | 147.8 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 6194.2 | 6217.6 | 23.4 |
| 6814 | Delayed Delivery | 12 | completed | 6237.3 | 6255.5 | 18.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 6256.1 | 6269.3 | 13.2 |
| 6652 | Planned Fallout | 12 | completed | 6270.0 | 6282.4 | 12.4 |
| 6806 | Quarantine Enforcement | 12 | completed | 6283.1 | 6385.6 | 102.5 |
| 6653 | The Antidote | 12 | completed | 6386.2 | 6420.6 | 34.4 |
| 6737 | An Act of Aggression | 12 | completed | 6421.7 | 6492.3 | 70.6 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 6493.0 | 6493.6 | 0.7 |
| 6612 | Sobering Up | 12 | completed | 6494.3 | 6503.2 | 8.9 |
| 6615 | Ravenok Menace | 12 | completed | 6503.9 | 6602.6 | 98.8 |
| 6613 | Locating the Crash Site | 12 | completed | 6603.3 | 6617.3 | 14.0 |
| 6617 | Identifying the Deceased | 12 | completed | 6618.1 | 6645.7 | 27.6 |
| 6644 | Copperworth Village | 12 | completed | 6646.3 | 6658.0 | 11.6 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 6658.6 | 6690.8 | 32.1 |
| 6734 | Knock Knock | 12 | completed | 6691.4 | 6703.6 | 12.2 |
| 6632 | Tall Tales | 12 | completed | 6704.3 | 6705.3 | 1.1 |
| 6636 | Ikthian Insights | 12 | completed | 6706.0 | 6721.5 | 15.5 |
| 6634 | Unidentified Flying Object | 12 | completed | 6722.2 | 6726.1 | 4.0 |
| 6635 | Dead End | 12 | completed | 6726.8 | 6817.0 | 90.2 |
| 6616 | Scaring the Scavengers | 12 | completed | 6818.1 | 6828.9 | 10.8 |
| 6037 | Firewalker SOS | 12 | completed | 6830.1 | 6852.8 | 22.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 6853.4 | 6864.0 | 10.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 6864.6 | 6924.0 | 59.4 |
| 6047 | The Root of Treachery | 12 | completed | 6924.8 | 6928.3 | 3.5 |
| 6052 | Up in Flames | 12 | completed | 6929.4 | 6936.7 | 7.3 |
| 5924 | A Shocking Solution | 12 | completed | 6937.3 | 7004.8 | 67.5 |
| 5881 | Conservation Efforts | 12 | completed | 7005.5 | 7017.2 | 11.7 |
| 5911 | Lost Mammodin | 12 | completed | 7017.9 | 7023.1 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 7023.8 | 7037.7 | 14.0 |
| 5915 | Poacher Hunt | 12 | completed | 7038.4 | 7041.3 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 7042.0 | 7124.3 | 82.3 |
| 5922 | What Must Be Done | 12 | completed | 7124.9 | 7135.2 | 10.3 |
| 3622 | A Grave Threat | 13 | completed | 7136.3 | 7137.1 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 7137.8 | 7143.0 | 5.2 |
| 5925 | A Meeting in Darkness | 13 | completed | 7143.6 | 7150.7 | 7.1 |
| 5926 | Righteous Fury | 13 | completed | 7151.4 | 7450.3 | 298.9 |
| 5927 | A Violent End | 13 | completed | 7451.0 | 7471.6 | 20.6 |
| 3655 | Collecting Bones | 13 | completed | 7472.5 | 7484.7 | 12.2 |
| 3651 | Stick It to Them! | 13 | accepted | 7485.6 |  |  |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 7676.8 | 7678.7 | 1.9 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 7679.4 | 7683.0 | 3.6 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5960 Skeech Incursion  | the objective didn't advance in three tries | activate [26640]; objective text: "Collapse $m(creature=26640)"; progress 3/5 after 3 attempts (0 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6912 Lost in Translation | the objective didn't advance in three tries | activate [32998]; objective text: "Find the second Bio-Mech Infosphere Data"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 5/9 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |

## Counters

- action_set_in_combat: 4
- action_set_updates: 10
- activations: 415
- amps_taken: 12
- bags_full: 332
- cast_refused_0x35: 546
- cast_refused_0xB6: 260
- cast_refused_0xD: 80
- cast_refused_0xF: 11
- casts: 5966
- client_packets_received: 269740
- combat_log_entries: 15209
- creatures_avoided: 2
- csi_answered: 69
- deaths: 8
- doors: 32
- equipped_upgrades: 4
- events_not_started: 1
- fight_notes: 7
- fight_seconds: 3579
- fight_secs_died: 120
- fight_secs_futile: 30
- fight_secs_killed: 3429
- fights_died: 4
- fights_futile: 3
- fights_killed: 412
- fights_unfinished: 7
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 4
- junk_deleted: 14
- kills: 412
- loot_granted: 803
- loot_offered: 803
- objective_attempts: 352
- path_missions_completed: 2
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 7
- quest_ability_casts: 53
- quests_completed: 182
- repairs: 3
- retreats: 3
- server_warnings_by_tag: {'Ability': 4, 'Terrain': 1}
- spells_started: 14958
- teleports: 62
- time_combat_s: 3791
- time_dialog_s: 116
- time_housekeeping_s: 7
- time_loot_s: 348
- time_overhead_s: 377
- time_pump_s: 7535
- time_recover_s: 1876
- time_side_s: 124
- time_stuck_s: 84
- time_travel_s: 349
- time_using_s: 695
- vacuums: 392
- xp_kill: 30606
- xp_kill_events: 418
- xp_other: 456
- xp_quest: 69320
- xp_rest_bonus: 0
- zone_changes: 346
