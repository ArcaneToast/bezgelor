# Day one: warrior (Dominion), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `c6d8bd51` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 11643.1 s (budget 14400 s) |
| Quests | 185 completed of 191 attempted |
| Deaths | 19 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.5 |
| 4 | 245.2 |
| 5 | 1204.2 |
| 6 | 1849.2 |
| 7 | 2060.2 |
| 8 | 2448.3 |
| 9 | 2875.4 |
| 10 | 3688.9 |
| 11 | 4859.0 |
| 12 | 6535.9 |
| 13 | 8846.1 |
| 14 | 10280.9 |
| 15 | 11642.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.1 | 83.5 | 75.4 |
| 5856 | Find Artemis Zin | 3 | completed | 84.1 | 203.8 | 119.7 |
| 5857 | Eldan Insecurity | 3 | completed | 204.5 | 216.6 | 12.0 |
| 5867 | Rerouting Power | 3 | completed | 217.1 | 221.6 | 4.5 |
| 5868 | Enter the Station | 3 | completed | 222.2 | 227.8 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 228.4 | 228.9 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 230.1 | 230.8 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 231.4 | 232.1 | 0.6 |
| 8963 | Eldan Transmitter  | 3 | completed | 232.8 | 233.4 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 234.4 | 235.0 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 235.8 | 245.1 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 246.5 | 247.1 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 248.3 | 332.5 | 84.2 |
| 5860 | Automated Repairs | 4 | completed | 333.0 | 357.9 | 24.9 |
| 5959 | The Key to Power | 4 | completed | 358.5 | 610.3 | 251.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 627.9 | 628.5 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 629.0 | 999.3 | 370.3 |
| 8826 | The Elder Cube | 4 | completed | 1000.0 | 1001.5 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 1002.0 | 1017.0 | 14.9 |
| 5864 | Unwelcome Guests | 5 | completed | 1018.7 | 1314.6 | 295.9 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1315.4 | 1315.9 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1317.7 | 1337.2 | 19.5 |
| 6602 | First Impressions | 6 | completed | 1337.8 | 1617.9 | 280.1 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1619.3 | 1630.6 | 11.3 |
| 6603 | Lightreach Mission | 6 | completed | 1631.2 | 1853.5 | 222.3 |
| 6607 | Heightened Security | 6 | completed | 1631.9 | 1699.2 | 67.3 |
| 6608 | Building Up the Mission | 6 | completed | 1700.0 | 1849.2 | 149.3 |
| 6609 | Mysteries from the Lake | 6 | completed | 1850.1 | 1852.8 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1854.1 | 1861.3 | 7.2 |
| 6605 | Against All Odds | 6 | completed | 1861.9 | 1865.8 | 4.0 |
| 6606 | Recognition of Faith | 6 | completed | 1866.5 | 1869.9 | 3.4 |
| 6610 | Glitterfur Assistance | 6 | completed | 1870.9 | 1960.2 | 89.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1960.8 | 1968.8 | 8.0 |
| 6785 | Boon of Hydris | 6 | completed | 1970.0 | 1972.4 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 1973.6 | 1975.1 | 1.5 |
| 3165 | Bloodrush | 6 | completed | 1975.7 | 2041.4 | 65.7 |
| 3167 | Scent of Blood | 6 | completed | 2042.0 | 2061.5 | 19.5 |
| 3170 | Blood for Blood | 6 | completed | 2062.1 | 2067.8 | 5.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2068.4 | 2074.8 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 2075.4 | 2076.0 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2076.6 | 2078.5 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2079.1 | 2080.9 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2081.8 | 2083.9 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2084.6 | 2086.0 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 2086.9 | 2089.1 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 2089.8 | 2091.6 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2092.3 | 2318.3 | 226.1 |
| 3297 | Eaten! | 7 | completed | 2318.9 | 2321.8 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 2322.4 | 2323.4 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2324.0 | 2436.7 | 112.7 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2437.3 | 2448.3 | 11.0 |
| 5799 | The Staff and the Shaman | 7 | completed | 2448.9 | 2449.9 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2450.9 | 2461.5 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 2462.4 | 2470.7 | 8.3 |
| 6334 | Surface-to-Air | 7 | completed | 2471.8 | 2475.4 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 2476.5 | 2482.0 | 5.5 |
| 6593 | Spirits To Tend | 7 | completed | 2484.7 | 2491.4 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2492.0 | 2566.9 | 74.9 |
| 6594 | Hearts To Grow | 7 | completed | 2567.5 | 2574.3 | 6.8 |
| 6779 | No Refunds | 7 | completed | 2575.3 | 2577.9 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2578.5 | 2583.9 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2585.0 | 2585.7 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2586.3 | 2592.6 | 6.3 |
| 6588 | Fair Trade | 7 | completed | 2593.2 | 2595.9 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 2596.9 | 2598.4 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2599.0 | 2606.5 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 2607.1 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2620.9 | 2621.5 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2622.2 | 2636.1 | 13.9 |
| 6582 | Dangerous Highlands | 8 | completed | 2636.7 | 2875.4 | 238.7 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2876.1 | 2887.6 | 11.5 |
| 6581 | Better Than This | 8 | completed | 2888.2 | 2898.6 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 2899.6 | 2900.2 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2901.4 | 2903.4 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 2904.0 | 2904.7 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2905.3 | 2906.3 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2906.9 | 3034.8 | 127.9 |
| 5607 | Capture the Mercenary | 8 | completed | 3035.4 | 3039.7 | 4.3 |
| 5608 | What's Mine is Mine | 8 | completed | 3040.3 | 3120.5 | 80.2 |
| 3163 | A Captive Audience | 8 | completed | 3121.1 | 3123.8 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3124.4 | 3125.2 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3126.1 | 3129.3 | 3.3 |
| 3160 | Cornered Prey | 8 | completed | 3129.9 | 3142.0 | 12.1 |
| 3507 | Chua Troubles | 9 | completed | 3142.7 | 3143.9 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 3144.5 | 3145.5 | 1.0 |
| 5714 | Turn Up the Heat | 9 | completed | 3146.1 | 3382.1 | 236.0 |
| 5758 | Mitey Infestation | 9 | completed | 3382.7 | 3680.4 | 297.6 |
| 5752 | Breaking Eggs | 9 | completed | 3681.0 | 3688.9 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 3689.7 | 3908.9 | 219.2 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3909.6 | 3926.3 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 3927.1 | 3930.3 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3930.9 | 4167.6 | 236.7 |
| 5694 | Fragments of the Past | 9 | accepted | 4169.1 |  |  |
| 5625 | Small Modifications | 9 | completed | 4172.9 | 4377.4 | 204.5 |
| 5626 | The Carnivorizor | 9 | completed | 4378.0 | 4419.8 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 4420.5 | 4424.7 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 4425.3 | 4470.5 | 45.1 |
| 7016 |  | 9 | completed | 4471.5 | 4472.7 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 4473.9 | 4478.7 | 4.8 |
| 6887 | Out For Lunch | 9 | completed | 4479.4 | 4488.0 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 4488.6 | 4946.5 | 457.9 |
| 6891 | Bug Zapper | 9 | completed | 4947.3 | 4950.8 | 3.5 |
| 6892 | Pincer Business | 9 | completed | 4951.4 | 4954.0 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4954.6 | 4958.9 | 4.3 |
| 6597 | Raving Ravenok | 9 | completed | 4959.7 | 4969.1 | 9.3 |
| 6598 | A Bad Snog | 9 | completed | 4969.9 | 5414.5 | 444.6 |
| 6893 | Egg-Septional Coordination | 9 | completed | 5415.5 | 5425.5 | 10.0 |
| 6908 | Exciting Discoveries | 10 | completed | 5426.5 | 5427.5 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 5428.1 | 5676.8 | 248.6 |
| 6911 | Creepy Origins | 10 | completed | 5677.4 | 5685.0 | 7.6 |
| 6912 | Lost in Translation | 10 | accepted | 5685.6 |  |  |
| 6918 | Unnatural Selection | 10 | completed | 5698.2 | 6126.1 | 427.9 |
| 6917 | Power It Up | 10 | completed | 6126.8 | 6136.5 | 9.7 |
| 6915 | Antiquities Below the Soil | 10 | completed | 6137.2 | 6149.6 | 12.4 |
| 6916 | Ultrasonic Barriers | 10 | completed | 6150.4 | 6162.9 | 12.4 |
| 6914 | Security Protocol | 10 | completed | 6163.5 | 6400.0 | 236.5 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 6401.2 | 6401.8 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 6403.0 | 6404.3 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 6404.9 | 6537.0 | 132.1 |
| 5511 | Hostile Negotiations | 10 | completed | 6537.6 | 6541.3 | 3.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 6541.9 | 6542.8 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 6543.4 | 7248.9 | 705.5 |
| 5519 | Picking up the Pieces  | 10 | completed | 7249.5 | 7255.0 | 5.5 |
| 5513 | Challenge the Strongest | 10 | completed | 7256.0 | 7439.8 | 183.9 |
| 5514 | Innovative Methods | 10 | completed | 7440.4 | 7470.9 | 30.5 |
| 5515 | Secrets of the Falkrin | 10 | completed | 7471.5 | 7584.7 | 113.2 |
| 5632 | Cause and Defect | 10 | completed | 7585.7 | 7594.9 | 9.2 |
| 5688 | Zamm in a Jam | 10 | completed | 7595.8 | 8398.6 | 802.8 |
| 3509 | An Aurin Infestation | 11 | completed | 8399.2 | 8614.4 | 215.2 |
| 5633 | Into the Wild | 11 | completed | 8615.1 | 8641.0 | 25.9 |
| 5634 | Wildwood Terraformer | 11 | accepted | 8641.6 |  |  |
| 3645 |  | 11 | accepted | 8704.9 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 8706.0 | 8736.6 | 30.6 |
| 5521 | Primal Air Energies | 11 | completed | 8737.7 | 8744.5 | 6.8 |
| 5520 | Demoralize Them | 11 | completed | 8745.1 | 8764.8 | 19.7 |
| 7047 | Mine Control | 11 | completed | 8766.1 | 8779.8 | 13.7 |
| 7031 | Augmentations for Analysis | 11 | completed | 8780.7 | 8807.8 | 27.1 |
| 6885 | Language of the Gods | 11 | completed | 8808.7 | 8820.6 | 11.9 |
| 6878 | Deciphering the Unknown | 11 | completed | 8821.5 | 8824.9 | 3.4 |
| 6879 | Blackout | 11 | completed | 8825.5 | 8846.1 | 20.6 |
| 6884 | Keep Them Separated | 11 | completed | 8846.9 | 9260.3 | 413.4 |
| 6880 | Fade from Black | 11 | completed | 9261.1 | 9305.4 | 44.3 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 9306.0 | 9347.8 | 41.8 |
| 6882 | Blinding Light | 11 | accepted | 9348.4 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 9403.1 | 9424.2 | 21.1 |
| 6648 | A Vigilant Defense | 12 | completed | 9425.2 | 9428.6 | 3.4 |
| 6649 | Into the Woods | 12 | completed | 9429.2 | 9435.3 | 6.1 |
| 6650 | Scientific Method | 12 | completed | 9435.9 | 9634.8 | 198.8 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 9635.8 | 9640.1 | 4.3 |
| 6814 | Delayed Delivery | 12 | completed | 9640.8 | 9642.0 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 9642.6 | 9695.8 | 53.1 |
| 6652 | Planned Fallout | 12 | completed | 9696.4 | 9708.9 | 12.5 |
| 6806 | Quarantine Enforcement | 12 | completed | 9709.5 | 9923.6 | 214.1 |
| 6653 | The Antidote | 12 | completed | 9924.2 | 9965.2 | 41.0 |
| 6737 | An Act of Aggression | 12 | completed | 9966.2 | 10099.4 | 133.2 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 10100.1 | 10100.7 | 0.7 |
| 6612 | Sobering Up | 12 | completed | 10101.4 | 10110.3 | 8.9 |
| 6615 | Ravenok Menace | 12 | completed | 10111.0 | 10225.6 | 114.6 |
| 6613 | Locating the Crash Site | 12 | completed | 10226.2 | 10240.3 | 14.1 |
| 6617 | Identifying the Deceased | 12 | completed | 10241.0 | 10268.6 | 27.6 |
| 6644 | Copperworth Village | 12 | completed | 10269.2 | 10280.9 | 11.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 10281.7 | 10313.8 | 32.1 |
| 6734 | Knock Knock | 12 | completed | 10314.5 | 10338.1 | 23.6 |
| 6632 | Tall Tales | 12 | completed | 10338.8 | 10339.9 | 1.1 |
| 6636 | Ikthian Insights | 12 | completed | 10340.6 | 10359.6 | 19.0 |
| 6634 | Unidentified Flying Object | 12 | completed | 10360.3 | 10364.3 | 4.0 |
| 6635 | Dead End | 12 | completed | 10365.0 | 10469.0 | 104.0 |
| 6616 | Scaring the Scavengers | 12 | completed | 10470.1 | 10481.0 | 10.9 |
| 6037 | Firewalker SOS | 12 | completed | 10482.3 | 10504.9 | 22.7 |
| 6045 | Hunting the Mercenary | 12 | completed | 10505.6 | 10516.4 | 10.8 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 10517.0 | 10602.0 | 84.9 |
| 6047 | The Root of Treachery | 12 | completed | 10602.7 | 10606.3 | 3.6 |
| 6052 | Up in Flames | 12 | completed | 10607.3 | 10614.7 | 7.4 |
| 5924 | A Shocking Solution | 12 | completed | 10615.4 | 10736.2 | 120.8 |
| 5881 | Conservation Efforts | 12 | completed | 10736.9 | 10748.7 | 11.8 |
| 5911 | Lost Mammodin | 12 | completed | 10749.3 | 10754.6 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 10755.2 | 10769.2 | 14.0 |
| 5915 | Poacher Hunt | 12 | completed | 10769.9 | 10772.8 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 10773.4 | 10879.1 | 105.7 |
| 5922 | What Must Be Done | 12 | completed | 10879.8 | 10892.3 | 12.5 |
| 3622 | A Grave Threat | 13 | completed | 10894.2 | 10895.1 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 10895.7 | 10900.9 | 5.2 |
| 5925 | A Meeting in Darkness | 13 | completed | 10901.6 | 10908.7 | 7.1 |
| 5926 | Righteous Fury | 13 | completed | 10909.4 | 11308.2 | 398.8 |
| 5927 | A Violent End | 13 | completed | 11308.8 | 11362.0 | 53.1 |
| 3655 | Collecting Bones | 13 | completed | 11381.9 | 11394.1 | 12.2 |
| 3651 | Stick It to Them! | 13 | completed | 11395.0 | 11625.9 | 230.9 |
| 5916 | Emergency Support | 13 | completed | 11626.7 | 11628.5 | 1.8 |
| 5917 | Getting the Band Back Together | 13 | completed | 11629.2 | 11634.5 | 5.3 |
| 5972 | Find Lady Zin | 13 | completed | 11635.2 | 11635.8 | 0.6 |
| 5918 | Eldan Decryption | 13 | completed | 11636.4 | 11642.5 | 6.1 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6912 Lost in Translation | the objective didn't advance in three tries | activate [32998]; objective text: "Find the second Bio-Mech Infosphere Data"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [11492]; objective text: "Deactivate the $(creature=11492)"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 10
- action_set_updates: 9
- activations: 418
- amps_taken: 11
- bags_full: 342
- cast_refused_0x33: 197
- cast_refused_0xD: 65
- cast_refused_0xF: 311
- casts: 10499
- client_packets_received: 294479
- combat_log_entries: 12392
- creatures_avoided: 2
- csi_answered: 69
- deaths: 19
- doors: 33
- equipped_upgrades: 5
- events_not_started: 1
- fight_notes: 18
- fight_seconds: 6094
- fight_secs_died: 196
- fight_secs_futile: 201
- fight_secs_killed: 5697
- fights_died: 10
- fights_futile: 8
- fights_killed: 383
- fights_unfinished: 18
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 14
- junk_deleted: 13
- kills: 383
- loot_granted: 846
- loot_offered: 852
- objective_attempts: 367
- path_missions_completed: 3
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 8
- quest_ability_casts: 56
- quests_completed: 185
- repairs: 4
- retreats: 11
- server_warnings_by_tag: {'Ability': 10, 'Terrain': 1}
- spells_started: 21437
- teleports: 63
- time_combat_s: 6298
- time_dialog_s: 118
- time_housekeeping_s: 8
- time_loot_s: 329
- time_overhead_s: 354
- time_pump_s: 11458
- time_recover_s: 3269
- time_side_s: 160
- time_stuck_s: 21
- time_travel_s: 393
- time_using_s: 713
- vacuums: 370
- xp_kill: 30540
- xp_kill_events: 430
- xp_other: 456
- xp_quest: 68909
- xp_rest_bonus: 0
- zone_changes: 348
