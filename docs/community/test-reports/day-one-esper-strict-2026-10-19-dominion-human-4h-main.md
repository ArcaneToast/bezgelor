# Day one: esper (Dominion), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `cfbf50ec` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 9465.3 s (budget 14400 s) |
| Quests | 181 completed of 192 attempted |
| Deaths | 7 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.1 |
| 4 | 242.0 |
| 5 | 1055.8 |
| 6 | 1583.2 |
| 7 | 1930.3 |
| 8 | 2296.7 |
| 9 | 2942.5 |
| 10 | 3958.3 |
| 11 | 4773.8 |
| 12 | 5566.6 |
| 13 | 7076.3 |
| 14 | 8242.8 |
| 15 | 9464.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.7 | 81.3 | 72.6 |
| 5856 | Find Artemis Zin | 3 | completed | 81.9 | 200.7 | 118.8 |
| 5857 | Eldan Insecurity | 3 | completed | 201.3 | 213.3 | 12.0 |
| 5867 | Rerouting Power | 3 | completed | 213.9 | 218.4 | 4.5 |
| 5868 | Enter the Station | 3 | completed | 219.0 | 224.6 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 225.2 | 225.7 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 226.9 | 227.6 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 228.2 | 228.9 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 229.6 | 230.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 231.1 | 231.7 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 232.5 | 241.8 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 243.3 | 243.8 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 245.1 | 329.1 | 84.0 |
| 5860 | Automated Repairs | 4 | completed | 329.7 | 354.6 | 24.8 |
| 5959 | The Key to Power | 4 | completed | 355.1 | 532.2 | 177.1 |
| 5861 | Unlocking Knowledge | 4 | completed | 532.8 | 533.3 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 533.9 | 754.4 | 220.5 |
| 8826 | The Elder Cube | 4 | completed | 754.9 | 756.4 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 756.9 | 790.8 | 33.9 |
| 5864 | Unwelcome Guests | 5 | completed | 811.5 | 1056.6 | 245.1 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1057.2 | 1057.8 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1059.5 | 1104.9 | 45.5 |
| 6602 | First Impressions | 6 | completed | 1105.5 | 1264.5 | 159.0 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1265.1 | 1276.3 | 11.2 |
| 6603 | Lightreach Mission | 6 | completed | 1276.9 | 1587.3 | 310.3 |
| 6607 | Heightened Security | 6 | completed | 1277.6 | 1397.0 | 119.4 |
| 6608 | Building Up the Mission | 6 | completed | 1397.8 | 1583.2 | 185.3 |
| 6609 | Mysteries from the Lake | 6 | completed | 1584.0 | 1586.7 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1587.9 | 1594.9 | 7.1 |
| 6605 | Against All Odds | 6 | completed | 1595.5 | 1599.4 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1600.1 | 1603.3 | 3.3 |
| 6610 | Glitterfur Assistance | 6 | completed | 1604.3 | 1761.2 | 156.9 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1761.8 | 1769.7 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 1770.8 | 1773.2 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 1774.4 | 1775.7 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 1776.3 | 1880.2 | 103.9 |
| 3167 | Scent of Blood | 6 | completed | 1880.8 | 1930.3 | 49.5 |
| 3170 | Blood for Blood | 6 | completed | 1931.0 | 1936.6 | 5.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1937.2 | 1943.5 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 1944.1 | 1944.7 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1945.3 | 1947.1 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1947.7 | 1949.5 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1950.4 | 1952.5 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1953.1 | 1954.5 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1955.4 | 1957.6 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1958.3 | 1960.1 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1960.8 | 2147.8 | 187.1 |
| 3297 | Eaten! | 7 | completed | 2148.4 | 2151.2 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 2151.8 | 2152.9 | 1.1 |
| 3302 | Mojo Moodies | 7 | completed | 2153.5 | 2278.4 | 124.9 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2279.0 | 2296.7 | 17.7 |
| 5799 | The Staff and the Shaman | 7 | completed | 2297.3 | 2298.2 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2299.2 | 2309.9 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 2310.7 | 2319.0 | 8.3 |
| 6334 | Surface-to-Air | 7 | completed | 2320.1 | 2323.7 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 2324.8 | 2330.1 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 2332.9 | 2339.6 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2340.2 | 2426.2 | 86.0 |
| 6594 | Hearts To Grow | 7 | completed | 2426.8 | 2433.6 | 6.8 |
| 6779 | No Refunds | 7 | completed | 2434.6 | 2437.1 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2437.7 | 2443.1 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2444.1 | 2444.7 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2445.3 | 2451.7 | 6.4 |
| 6588 | Fair Trade | 7 | completed | 2452.3 | 2455.0 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 2456.1 | 2457.5 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2458.1 | 2465.6 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 2466.2 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2479.9 | 2480.5 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2481.1 | 2499.3 | 18.1 |
| 6582 | Dangerous Highlands | 8 | completed | 2499.9 | 2776.9 | 277.0 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2796.5 | 2826.6 | 30.1 |
| 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | accepted | 2827.2 |  |  |
| 6581 | Better Than This | 8 | completed | 2932.1 | 2942.5 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 2943.6 | 2944.2 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2945.4 | 2947.4 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 2948.0 | 2948.7 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2949.3 | 2950.3 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2950.9 | 3083.4 | 132.4 |
| 5607 | Capture the Mercenary | 8 | completed | 3084.0 | 3088.3 | 4.3 |
| 5608 | What's Mine is Mine | 8 | completed | 3088.9 | 3193.0 | 104.1 |
| 3163 | A Captive Audience | 8 | completed | 3193.6 | 3196.3 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3196.9 | 3197.7 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3198.6 | 3201.8 | 3.3 |
| 3160 | Cornered Prey | 8 | completed | 3202.4 | 3214.6 | 12.1 |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | accepted | 3215.6 |  |  |
| 3507 | Chua Troubles | 9 | completed | 3370.8 | 3372.0 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 3372.6 | 3373.5 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 3374.1 | 3575.6 | 201.5 |
| 5758 | Mitey Infestation | 9 | completed | 3576.2 | 3778.7 | 202.5 |
| 5752 | Breaking Eggs | 9 | completed | 3779.3 | 3787.3 | 7.9 |
| 5751 | Venom Sacs | 9 | completed | 3787.9 | 3959.1 | 171.2 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3959.7 | 3976.5 | 16.7 |
| 5693 | Into the Lab Below | 9 | completed | 3977.2 | 3980.4 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3981.0 | 4177.2 | 196.2 |
| 5694 | Fragments of the Past | 9 | accepted | 4178.7 |  |  |
| 5625 | Small Modifications | 9 | completed | 4188.6 | 4329.8 | 141.2 |
| 5626 | The Carnivorizor | 9 | completed | 4330.4 | 4361.2 | 30.7 |
| 5627 | Rogue Razortails | 9 | completed | 4361.8 | 4366.0 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 4366.7 | 4395.0 | 28.4 |
| 7016 |  | 9 | completed | 4396.2 | 4397.4 | 1.2 |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | accepted | 4398.6 |  |  |
| 6598 | A Bad Snog | 9 | completed | 4441.1 | 4773.8 | 332.6 |
| 6887 | Out For Lunch | 9 | completed | 4774.5 | 4783.2 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 4783.8 | 5063.0 | 279.2 |
| 6891 | Bug Zapper | 9 | completed | 5063.7 | 5066.7 | 3.1 |
| 6892 | Pincer Business | 9 | completed | 5067.3 | 5069.9 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 5070.5 | 5074.8 | 4.3 |
| 6894 | All Hail the Queen [GROUP 2+] | 9 | completed | 5075.4 | 5143.9 | 68.5 |
| 6597 | Raving Ravenok | 9 | completed | 5144.7 | 5154.0 | 9.3 |
| 6890 | Lost In The Woods | 9 | completed | 5154.9 | 5159.7 | 4.8 |
| 6893 | Egg-Septional Coordination | 9 | completed | 5160.6 | 5170.6 | 10.0 |
| 6908 | Exciting Discoveries | 10 | completed | 5171.5 | 5172.5 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 5173.1 | 5276.8 | 103.7 |
| 6911 | Creepy Origins | 10 | completed | 5277.4 | 5285.0 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 5285.6 | 5315.3 | 29.7 |
| 6913 | Seeing is Believing | 10 | completed | 5316.0 | 5350.1 | 34.2 |
| 6916 | Ultrasonic Barriers | 10 | completed | 5350.8 | 5382.1 | 31.3 |
| 6914 | Security Protocol | 10 | completed | 5401.7 | 5553.3 | 151.6 |
| 6915 | Antiquities Below the Soil | 10 | completed | 5554.2 | 5566.6 | 12.4 |
| 6917 | Power It Up | 10 | completed | 5567.3 | 5577.0 | 9.7 |
| 6918 | Unnatural Selection | 10 | completed | 5578.7 | 5862.2 | 283.6 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 5863.5 | 5864.0 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 5865.3 | 5866.6 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 5867.2 | 5978.1 | 111.0 |
| 5511 | Hostile Negotiations | 10 | completed | 5978.8 | 5982.4 | 3.6 |
| 5512 | Rescue the Emissaries | 10 | completed | 5983.0 | 5983.9 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 5984.5 | 6246.2 | 261.7 |
| 5519 | Picking up the Pieces  | 10 | completed | 6246.8 | 6252.2 | 5.4 |
| 5513 | Challenge the Strongest | 10 | completed | 6253.1 | 6368.7 | 115.6 |
| 5514 | Innovative Methods | 10 | completed | 6369.3 | 6380.7 | 11.4 |
| 5515 | Secrets of the Falkrin | 10 | completed | 6381.3 | 6419.1 | 37.8 |
| 5632 | Cause and Defect | 10 | accepted | 6420.0 |  |  |
| 5765 | WANTED: The Hillscourge Horror [GROUP 2+] | 10 | completed | 6453.6 | 6601.7 | 148.1 |
| 5688 | Zamm in a Jam | 10 | completed | 6602.9 | 6836.9 | 234.0 |
| 3509 | An Aurin Infestation | 11 | completed | 6837.5 | 6915.5 | 77.9 |
| 5633 | Into the Wild | 11 | completed | 6916.1 | 6942.0 | 25.9 |
| 5634 | Wildwood Terraformer | 11 | accepted | 6942.6 |  |  |
| 3645 |  | 11 | accepted | 7009.6 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 7010.7 | 7068.6 | 57.8 |
| 5521 | Primal Air Energies | 11 | completed | 7069.6 | 7076.3 | 6.7 |
| 5520 | Demoralize Them | 11 | accepted | 7077.1 |  |  |
| 7047 | Mine Control | 11 | completed | 7124.6 | 7138.7 | 14.1 |
| 7031 | Augmentations for Analysis | 11 | completed | 7139.7 | 7147.7 | 8.0 |
| 6885 | Language of the Gods | 11 | completed | 7148.5 | 7160.4 | 11.9 |
| 6878 | Deciphering the Unknown | 11 | completed | 7161.3 | 7164.6 | 3.3 |
| 6879 | Blackout | 11 | completed | 7165.2 | 7185.7 | 20.5 |
| 6884 | Keep Them Separated | 11 | completed | 7186.4 | 7404.0 | 217.6 |
| 6880 | Fade from Black | 11 | completed | 7404.9 | 7448.2 | 43.3 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 7448.8 | 7502.7 | 53.9 |
| 6882 | Blinding Light | 11 | accepted | 7503.3 |  |  |
| 8832 | WANTED: Larallen Sentinel [GROUP 2+] | 11 | completed | 7538.2 | 7688.9 | 150.7 |
| 6656 | Baiting the Giant | 12 | completed | 7690.1 | 7723.4 | 33.3 |
| 6648 | A Vigilant Defense | 12 | completed | 7724.4 | 7727.8 | 3.4 |
| 6649 | Into the Woods | 12 | completed | 7728.5 | 7734.5 | 6.1 |
| 6650 | Scientific Method | 12 | completed | 7735.1 | 7877.3 | 142.1 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 7897.2 | 7920.5 | 23.3 |
| 6814 | Delayed Delivery | 12 | completed | 7921.1 | 7922.3 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 7922.9 | 7947.8 | 24.9 |
| 6652 | Planned Fallout | 12 | completed | 7948.4 | 7960.8 | 12.3 |
| 6806 | Quarantine Enforcement | 12 | completed | 7961.4 | 8097.3 | 135.8 |
| 6653 | The Antidote | 12 | completed | 8097.9 | 8115.1 | 17.2 |
| 6737 | An Act of Aggression | 12 | completed | 8116.2 | 8242.8 | 126.7 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 8243.6 | 8244.4 | 0.8 |
| 6612 | Sobering Up | 12 | completed | 8245.2 | 8254.5 | 9.3 |
| 6615 | Ravenok Menace | 12 | completed | 8255.1 | 8385.6 | 130.5 |
| 6613 | Locating the Crash Site | 12 | completed | 8386.2 | 8400.2 | 13.9 |
| 6617 | Identifying the Deceased | 12 | completed | 8400.8 | 8428.3 | 27.5 |
| 6644 | Copperworth Village | 12 | completed | 8429.0 | 8440.6 | 11.6 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 8441.2 | 8473.3 | 32.1 |
| 6734 | Knock Knock | 12 | completed | 8474.0 | 8496.6 | 22.7 |
| 6632 | Tall Tales | 12 | completed | 8497.3 | 8498.3 | 1.0 |
| 6636 | Ikthian Insights | 12 | completed | 8499.0 | 8524.9 | 25.9 |
| 6634 | Unidentified Flying Object | 12 | completed | 8525.5 | 8529.5 | 4.0 |
| 6635 | Dead End | 12 | completed | 8530.2 | 8710.8 | 180.6 |
| 6616 | Scaring the Scavengers | 12 | completed | 8711.9 | 8723.9 | 12.1 |
| 6037 | Firewalker SOS | 12 | completed | 8725.2 | 8747.8 | 22.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 8748.4 | 8759.0 | 10.5 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 8759.6 | 8832.4 | 72.8 |
| 6047 | The Root of Treachery | 12 | completed | 8833.2 | 8836.7 | 3.6 |
| 6052 | Up in Flames | 12 | completed | 8837.8 | 8845.1 | 7.3 |
| 5924 | A Shocking Solution | 12 | completed | 8845.7 | 8943.7 | 98.0 |
| 5881 | Conservation Efforts | 12 | completed | 8944.4 | 8956.7 | 12.4 |
| 5911 | Lost Mammodin | 12 | completed | 8957.4 | 8962.6 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 8963.2 | 8977.1 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 8977.8 | 8980.6 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 8981.3 | 9093.8 | 112.6 |
| 5922 | What Must Be Done | 12 | completed | 9094.5 | 9111.2 | 16.8 |
| 5937 | WANTED: Razorhorn [GROUP 2+]  | 12 | completed | 9111.9 | 9270.3 | 158.4 |
| 3622 | A Grave Threat | 13 | completed | 9271.3 | 9272.1 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 9272.8 | 9277.9 | 5.1 |
| 5925 | A Meeting in Darkness | 13 | completed | 9278.5 | 9285.5 | 7.0 |
| 5926 | Righteous Fury | 13 | accepted | 9286.2 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8830 WANTED: Unbound Hydroguard [GROUP 2+] | the objective didn't advance in three tries | kill [47026]; objective text: "Kill the $(creature=47026)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5474 WANTED: Chompy the Devourer [GROUP 2+] | the objective didn't advance in three tries | activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (21 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 6794 The Sunken Temple [GROUP 2+] | the objective didn't advance in three tries | activate []; objective text: nil; progress 0/9 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6794 The Sunken Temple [GROUP 2+] | the objective didn't advance in three tries | location [{22, {-2649.158936, -858.141602, -3147.411133}}]; objective text: "Return to the main room"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5632 Cause and Defect | the objective didn't advance in three tries | activate [25080, 33098, 33099, 33100, 33101]; objective text: "Collect test data from $m(creature=25080)"; progress 4/5 after 3 attempts (6 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [11492]; objective text: "Deactivate the $(creature=11492)"; progress 0/1 after 3 attempts (3 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 5520 Demoralize Them | the objective didn't advance in three tries | activate [24006]; objective text: "Destroy $m(creature=24006)"; progress 3/5 after 3 attempts (11 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 5
- action_set_updates: 10
- activations: 453
- amps_taken: 12
- bags_full: 345
- cast_refused_0x33: 393
- cast_refused_0xB6: 524
- cast_refused_0xD: 28
- cast_refused_0xF: 7
- casts: 6112
- client_packets_received: 243067
- combat_log_entries: 7746
- csi_answered: 78
- deaths: 7
- doors: 34
- equipped_upgrades: 2
- events_not_started: 1
- fight_notes: 19
- fight_seconds: 5996
- fight_secs_died: 9
- fight_secs_futile: 142
- fight_secs_killed: 5245
- fight_secs_timeout: 600
- fights_died: 1
- fights_futile: 8
- fights_killed: 367
- fights_timeout: 10
- fights_unfinished: 19
- heals_cast: 370
- holdouts_ended: 3
- holocrypt_wakes: 3
- junk_deleted: 12
- kills: 367
- loot_granted: 805
- loot_offered: 805
- objective_attempts: 382
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 17
- quests_completed: 181
- repairs: 2
- rest_heals: 229
- retreats: 6
- server_warnings_by_tag: {'Ability': 5, 'Terrain': 1}
- shields_cast: 94
- spells_started: 12931
- teleports: 65
- time_combat_s: 6171
- time_dialog_s: 117
- time_housekeeping_s: 6
- time_loot_s: 322
- time_overhead_s: 177
- time_pump_s: 9325
- time_recover_s: 1507
- time_side_s: 23
- time_stuck_s: 294
- time_travel_s: 362
- time_using_s: 780
- vacuums: 353
- xp_kill: 30894
- xp_kill_events: 385
- xp_other: 456
- xp_quest: 68688
- xp_rest_bonus: 0
- zone_changes: 345
