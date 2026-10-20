# Day one: esper (Dominion), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `eb46f339` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 11222.1 s (budget 14400 s) |
| Quests | 186 completed of 194 attempted |
| Deaths | 25 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.8 |
| 4 | 250.3 |
| 5 | 1204.9 |
| 6 | 1973.4 |
| 7 | 2337.0 |
| 8 | 2737.9 |
| 9 | 3213.0 |
| 10 | 3948.0 |
| 11 | 5041.9 |
| 12 | 6366.8 |
| 13 | 7940.9 |
| 14 | 9414.8 |
| 15 | 11221.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 10.4 | 92.7 | 82.3 |
| 5856 | Find Artemis Zin | 3 | completed | 93.2 | 208.9 | 115.6 |
| 5857 | Eldan Insecurity | 3 | completed | 209.4 | 221.7 | 12.2 |
| 5867 | Rerouting Power | 3 | completed | 222.2 | 226.7 | 4.5 |
| 5868 | Enter the Station | 3 | completed | 227.3 | 232.9 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 233.5 | 234.0 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 235.2 | 235.9 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 236.5 | 237.2 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 237.9 | 238.5 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 239.4 | 240.0 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 240.8 | 250.1 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 251.6 | 252.2 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 253.3 | 339.7 | 86.4 |
| 5860 | Automated Repairs | 4 | completed | 340.3 | 365.1 | 24.9 |
| 5959 | The Key to Power | 4 | completed | 365.7 | 567.6 | 201.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 568.2 | 568.7 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 569.3 | 985.4 | 416.1 |
| 8826 | The Elder Cube | 4 | completed | 986.0 | 987.4 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 988.0 | 1002.9 | 14.9 |
| 5864 | Unwelcome Guests | 5 | completed | 1004.5 | 1216.4 | 211.9 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1217.0 | 1217.6 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1219.3 | 1264.3 | 45.0 |
| 6602 | First Impressions | 6 | completed | 1264.9 | 1598.3 | 333.4 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1598.9 | 1610.0 | 11.1 |
| 6603 | Lightreach Mission | 6 | completed | 1610.6 | 1977.5 | 366.9 |
| 6607 | Heightened Security | 6 | completed | 1611.3 | 1722.6 | 111.3 |
| 6608 | Building Up the Mission | 6 | completed | 1723.4 | 1973.4 | 250.0 |
| 6609 | Mysteries from the Lake | 6 | completed | 1974.2 | 1976.9 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1978.1 | 1985.2 | 7.1 |
| 6605 | Against All Odds | 6 | completed | 1985.7 | 1989.7 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1990.3 | 1993.5 | 3.2 |
| 6610 | Glitterfur Assistance | 6 | completed | 1994.5 | 2177.4 | 182.9 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2178.0 | 2185.9 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 2187.0 | 2189.4 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 2190.6 | 2191.9 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 2192.5 | 2288.6 | 96.1 |
| 3167 | Scent of Blood | 6 | completed | 2289.2 | 2337.0 | 47.9 |
| 3170 | Blood for Blood | 6 | completed | 2337.8 | 2343.4 | 5.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2343.9 | 2350.3 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 2350.9 | 2351.5 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2352.1 | 2353.9 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2354.5 | 2356.3 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2357.2 | 2359.3 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2360.0 | 2361.4 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 2362.3 | 2364.5 | 2.2 |
| 5420 | Fights of Passage | 6 | completed | 2365.3 | 2367.1 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2367.7 | 2581.2 | 213.5 |
| 3297 | Eaten! | 7 | completed | 2581.8 | 2584.7 | 2.9 |
| 3316 | Blasphemous Moodies | 7 | completed | 2585.3 | 2586.3 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2586.9 | 2722.1 | 135.2 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2722.7 | 2737.9 | 15.2 |
| 5799 | The Staff and the Shaman | 7 | completed | 2738.5 | 2739.4 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2740.4 | 2751.0 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 2751.9 | 2760.2 | 8.3 |
| 6334 | Surface-to-Air | 7 | completed | 2761.2 | 2764.9 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 2766.0 | 2771.4 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 2774.0 | 2780.8 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2781.4 | 2886.2 | 104.8 |
| 6594 | Hearts To Grow | 7 | completed | 2886.9 | 2893.7 | 6.8 |
| 6779 | No Refunds | 7 | completed | 2894.6 | 2897.2 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2897.8 | 2903.3 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2904.3 | 2904.9 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2905.6 | 2911.9 | 6.4 |
| 6588 | Fair Trade | 7 | completed | 2912.5 | 2915.2 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 2916.3 | 2917.8 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2918.4 | 2925.8 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 2926.5 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2940.3 | 2940.8 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2941.5 | 2959.8 | 18.3 |
| 6582 | Dangerous Highlands | 8 | completed | 2960.4 | 3192.7 | 232.4 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 3193.4 | 3213.0 | 19.6 |
| 6581 | Better Than This | 8 | completed | 3213.8 | 3224.2 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 3225.1 | 3225.7 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 3226.9 | 3228.9 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 3229.6 | 3230.2 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 3230.8 | 3231.9 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 3232.5 | 3368.1 | 135.6 |
| 5607 | Capture the Mercenary | 8 | completed | 3368.7 | 3373.0 | 4.3 |
| 5608 | What's Mine is Mine | 8 | completed | 3373.6 | 3441.6 | 68.0 |
| 3163 | A Captive Audience | 8 | completed | 3442.2 | 3444.9 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3445.5 | 3446.3 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3447.2 | 3450.5 | 3.3 |
| 3160 | Cornered Prey | 8 | completed | 3451.1 | 3463.2 | 12.1 |
| 3507 | Chua Troubles | 9 | completed | 3463.8 | 3465.0 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 3465.6 | 3466.5 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 3467.1 | 3690.4 | 223.3 |
| 5758 | Mitey Infestation | 9 | completed | 3691.0 | 3939.4 | 248.4 |
| 5752 | Breaking Eggs | 9 | completed | 3940.0 | 3948.0 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 3948.8 | 4157.0 | 208.3 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 4157.7 | 4174.4 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 4175.2 | 4178.4 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 4179.0 | 4384.2 | 205.2 |
| 5694 | Fragments of the Past | 9 | accepted | 4385.7 |  |  |
| 5625 | Small Modifications | 9 | completed | 4389.7 | 4558.4 | 168.8 |
| 5626 | The Carnivorizor | 9 | completed | 4559.1 | 4620.0 | 60.9 |
| 5627 | Rogue Razortails | 9 | completed | 4620.6 | 4624.9 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 4625.5 | 4664.0 | 38.5 |
| 7016 |  | 9 | completed | 4665.1 | 4666.3 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 4667.5 | 4672.3 | 4.8 |
| 6887 | Out For Lunch | 9 | completed | 4672.9 | 4681.6 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 4682.2 | 5042.9 | 360.7 |
| 6891 | Bug Zapper | 9 | completed | 5043.7 | 5047.2 | 3.5 |
| 6892 | Pincer Business | 9 | completed | 5048.0 | 5050.8 | 2.8 |
| 6889 | Better, Faster, Stronger | 9 | completed | 5051.6 | 5056.4 | 4.8 |
| 6597 | Raving Ravenok | 9 | completed | 5057.3 | 5067.1 | 9.8 |
| 6598 | A Bad Snog | 9 | completed | 5068.1 | 5406.6 | 338.5 |
| 6893 | Egg-Septional Coordination | 9 | completed | 5407.8 | 5418.1 | 10.4 |
| 6908 | Exciting Discoveries | 10 | completed | 5419.2 | 5420.4 | 1.2 |
| 6910 | The Datacube Tells All | 10 | completed | 5421.2 | 5590.1 | 168.9 |
| 6911 | Creepy Origins | 10 | completed | 5590.9 | 5599.0 | 8.1 |
| 6912 | Lost in Translation | 10 | accepted | 5599.8 |  |  |
| 6916 | Ultrasonic Barriers | 10 | completed | 5664.1 | 5714.9 | 50.8 |
| 6914 | Security Protocol | 10 | completed | 5734.7 | 5871.0 | 136.4 |
| 6915 | Antiquities Below the Soil | 10 | completed | 5872.1 | 5884.9 | 12.9 |
| 6917 | Power It Up | 10 | completed | 5885.7 | 5895.8 | 10.1 |
| 6918 | Unnatural Selection | 10 | completed | 5897.7 | 6220.3 | 322.6 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 6221.7 | 6222.4 | 0.7 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 6223.8 | 6225.4 | 1.6 |
| 5510 | Diplomatic Preparations | 10 | completed | 6226.2 | 6361.9 | 135.7 |
| 5511 | Hostile Negotiations | 10 | completed | 6362.6 | 6366.8 | 4.2 |
| 5512 | Rescue the Emissaries | 10 | completed | 6367.6 | 6368.6 | 1.0 |
| 5517 | Autarka's Response | 10 | completed | 6369.4 | 6652.6 | 283.2 |
| 5519 | Picking up the Pieces  | 10 | completed | 6653.4 | 6659.5 | 6.1 |
| 5513 | Challenge the Strongest | 10 | completed | 6660.6 | 6803.0 | 142.4 |
| 5514 | Innovative Methods | 10 | completed | 6803.8 | 6834.5 | 30.7 |
| 5515 | Secrets of the Falkrin | 10 | accepted | 6835.3 |  |  |
| 5632 | Cause and Defect | 10 | completed | 6850.4 | 6859.9 | 9.5 |
| 5688 | Zamm in a Jam | 10 | completed | 6861.0 | 7103.8 | 242.8 |
| 3509 | An Aurin Infestation | 11 | completed | 7104.6 | 7177.5 | 72.9 |
| 5633 | Into the Wild | 11 | completed | 7178.3 | 7185.8 | 7.5 |
| 5634 | Wildwood Terraformer | 11 | accepted | 7186.6 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 7258.8 | 7296.8 | 38.0 |
| 5521 | Primal Air Energies | 11 | completed | 7298.0 | 7305.1 | 7.1 |
| 5520 | Demoralize Them | 11 | completed | 7305.9 | 7344.9 | 38.9 |
| 3645 |  | 11 | accepted | 7365.3 |  |  |
| 7047 | Mine Control | 11 | completed | 7404.9 | 7457.6 | 52.7 |
| 7031 | Augmentations for Analysis | 11 | completed | 7477.9 | 7507.4 | 29.5 |
| 6885 | Language of the Gods | 11 | completed | 7508.5 | 7521.5 | 13.0 |
| 6878 | Deciphering the Unknown | 11 | completed | 7522.5 | 7564.6 | 42.1 |
| 6879 | Blackout | 11 | completed | 7584.4 | 7624.9 | 40.5 |
| 6884 | Keep Them Separated | 11 | completed | 7644.7 | 7941.9 | 297.2 |
| 6880 | Fade from Black | 11 | completed | 7942.9 | 7988.4 | 45.5 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 7989.2 | 8041.6 | 52.4 |
| 6882 | Blinding Light | 11 | accepted | 8042.4 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 8088.6 | 8117.3 | 28.8 |
| 6648 | A Vigilant Defense | 12 | completed | 8118.5 | 8122.6 | 4.1 |
| 6649 | Into the Woods | 12 | completed | 8123.4 | 8168.5 | 45.0 |
| 6650 | Scientific Method | 12 | achieved | 8188.4 |  |  |
| 6654 | Blown Up with Darkfangs | 12 | completed | 8453.2 | 8476.8 | 23.6 |
| 6814 | Delayed Delivery | 12 | completed | 8496.6 | 8517.0 | 20.4 |
| 6806 | Quarantine Enforcement | 12 | completed | 8536.8 | 8792.5 | 255.7 |
| 6737 | An Act of Aggression | 12 | completed | 8793.7 | 8925.2 | 131.6 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 8926.0 | 8926.8 | 0.8 |
| 6612 | Sobering Up | 12 | completed | 8927.6 | 8937.5 | 9.8 |
| 6615 | Ravenok Menace | 12 | completed | 8938.3 | 9077.8 | 139.6 |
| 6613 | Locating the Crash Site | 12 | completed | 9078.7 | 9093.8 | 15.2 |
| 6617 | Identifying the Deceased | 12 | completed | 9094.6 | 9122.7 | 28.0 |
| 6644 | Copperworth Village | 12 | completed | 9123.5 | 9136.2 | 12.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 9137.0 | 9169.5 | 32.5 |
| 6734 | Knock Knock | 12 | completed | 9170.3 | 9194.4 | 24.1 |
| 6632 | Tall Tales | 12 | completed | 9195.2 | 9196.4 | 1.2 |
| 6636 | Ikthian Insights | 12 | completed | 9197.2 | 9227.0 | 29.8 |
| 6634 | Unidentified Flying Object | 12 | completed | 9227.9 | 9232.3 | 4.5 |
| 6635 | Dead End | 12 | completed | 9233.1 | 9442.0 | 208.9 |
| 6616 | Scaring the Scavengers | 12 | completed | 9443.3 | 9454.4 | 11.1 |
| 6037 | Firewalker SOS | 12 | completed | 9455.8 | 9479.0 | 23.2 |
| 6045 | Hunting the Mercenary | 12 | completed | 9479.8 | 9491.2 | 11.4 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 9492.1 | 9569.8 | 77.8 |
| 6047 | The Root of Treachery | 12 | completed | 9570.7 | 9574.7 | 4.0 |
| 6052 | Up in Flames | 12 | completed | 9576.0 | 9583.6 | 7.6 |
| 5924 | A Shocking Solution | 12 | completed | 9584.4 | 9699.5 | 115.1 |
| 5881 | Conservation Efforts | 12 | completed | 9700.3 | 9732.5 | 32.1 |
| 5911 | Lost Mammodin | 12 | completed | 9733.2 | 9738.9 | 5.7 |
| 5914 | Delivering the Bad News | 12 | completed | 9739.7 | 9792.6 | 52.9 |
| 5915 | Poacher Hunt | 12 | completed | 9812.4 | 9853.6 | 41.2 |
| 5921 | Hunters Become Hunted | 12 | completed | 9873.4 | 10037.4 | 164.0 |
| 5922 | What Must Be Done | 12 | completed | 10038.2 | 10054.8 | 16.5 |
| 3622 | A Grave Threat | 13 | completed | 10055.9 | 10056.9 | 1.0 |
| 5883 | Honor the Dead | 13 | completed | 10057.7 | 10063.3 | 5.6 |
| 5925 | A Meeting in Darkness | 13 | completed | 10064.1 | 10071.8 | 7.7 |
| 5926 | Righteous Fury | 13 | completed | 10072.6 | 10455.6 | 383.0 |
| 5927 | A Violent End | 13 | completed | 10456.4 | 10488.3 | 31.8 |
| 3655 | Collecting Bones | 13 | completed | 10489.3 | 10502.0 | 12.7 |
| 3651 | Stick It to Them! | 13 | completed | 10503.0 | 10753.4 | 250.4 |
| 5916 | Emergency Support | 13 | completed | 10773.5 | 10813.7 | 40.2 |
| 5917 | Getting the Band Back Together | 13 | completed | 10833.5 | 10877.2 | 43.7 |
| 5972 | Find Lady Zin | 13 | completed | 10878.0 | 10878.8 | 0.8 |
| 5918 | Eldan Decryption | 13 | completed | 10879.6 | 10905.3 | 25.7 |
| 5919 | Hostile Acquisitions | 13 | completed | 10925.1 | 10973.2 | 48.1 |
| 5920 | Unlocking the Gate | 13 | completed | 10974.0 | 11036.3 | 62.3 |
| 6033 | Meet Me Inside | 13 | completed | 11037.1 | 11039.8 | 2.7 |
| 5958 | Ticket to Ride | 13 | completed | 11043.3 | 11046.6 | 3.4 |
| 5993 | Fragmented Memory | 13 | completed | 11050.1 | 11204.4 | 154.3 |
| 5992 | Security Sync | 13 | completed | 11207.8 | 11221.6 | 13.8 |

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
| objective_stuck | 1 | 5515 Secrets of the Falkrin | the objective didn't advance in three tries | kill [24007]; objective text: "Kill $(creature=24007)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [24439]; objective text: "Return the Eldan Power Crystals to the $m(creature=24439)"; progress 1/3 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 6650 Scientific Method | the server didn't complete the quest | no ServerQuestStateChange Completed |  |

## Counters

- action_set_dead_retry: 8
- action_set_in_combat: 377
- action_set_updates: 5
- activations: 416
- amps_taken: 7
- bags_full: 348
- cast_refused_0x33: 378
- cast_refused_0xB6: 505
- cast_refused_0xD: 14
- cast_refused_0xF: 14
- casts: 6066
- client_packets_received: 247237
- combat_log_entries: 8240
- csi_answered: 68
- deaths: 25
- doors: 62
- equipped_upgrades: 1
- events_not_started: 1
- fight_notes: 18
- fight_seconds: 5761
- fight_secs_died: 17
- fight_secs_futile: 185
- fight_secs_killed: 5439
- fight_secs_timeout: 120
- fights_died: 2
- fights_futile: 14
- fights_killed: 394
- fights_timeout: 2
- fights_unfinished: 18
- group_quests_skipped: 9
- heals_cast: 246
- holdouts_ended: 3
- holocrypt_wakes: 5
- junk_deleted: 5
- kills: 394
- loot_granted: 775
- loot_offered: 775
- objective_attempts: 375
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 8
- quest_ability_casts: 60
- quests_completed: 186
- repairs: 5
- rest_heals: 454
- retreats: 1
- server_warnings_by_tag: {'Ability': 385, 'Terrain': 1}
- shields_cast: 95
- spells_started: 13375
- teleports: 60
- time_combat_s: 5946
- time_dialog_s: 134
- time_housekeeping_s: 64
- time_loot_s: 349
- time_overhead_s: 422
- time_pump_s: 11058
- time_recover_s: 3114
- time_side_s: 64
- time_stuck_s: 96
- time_travel_s: 406
- time_using_s: 723
- vacuums: 374
- xp_kill: 31107
- xp_kill_events: 420
- xp_other: 456
- xp_quest: 68588
- xp_rest_bonus: 0
- zone_changes: 348
