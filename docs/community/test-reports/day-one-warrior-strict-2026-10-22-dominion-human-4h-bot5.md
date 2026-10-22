# Day one: warrior (Dominion), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `827d6e66` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 11608.8 s (budget 14400 s) |
| Quests | 177 completed of 205 attempted |
| Deaths | 13 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.9 |
| 4 | 284.3 |
| 5 | 1453.2 |
| 6 | 1950.4 |
| 7 | 2146.9 |
| 8 | 2416.2 |
| 9 | 2805.9 |
| 10 | 3471.2 |
| 11 | 4061.1 |
| 12 | 5138.0 |
| 13 | 6613.5 |
| 14 | 8195.3 |
| 15 | 11608.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 11.7 | 92.8 | 81.0 |
| 5856 | Find Artemis Zin | 3 | completed | 93.3 | 217.1 | 123.8 |
| 5857 | Eldan Insecurity | 3 | completed | 217.9 | 241.8 | 24.0 |
| 5867 | Rerouting Power | 3 | completed | 242.4 | 246.6 | 4.3 |
| 5868 | Enter the Station | 3 | completed | 247.2 | 252.6 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 253.2 | 254.0 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 255.1 | 255.8 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 256.5 | 257.1 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 257.9 | 258.4 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 259.5 | 260.0 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 260.9 | 284.2 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 285.6 | 286.2 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 287.4 | 552.0 | 264.6 |
| 5860 | Automated Repairs | 4 | completed | 552.7 | 593.3 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 593.9 | 889.8 | 295.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 890.7 | 891.3 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 891.8 | 893.2 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 893.8 | 1094.4 | 200.6 |
| 5865 | Lost in the Fog | 5 | completed | 1095.3 | 1130.7 | 35.4 |
| 5864 | Unwelcome Guests | 5 | completed | 1151.4 | 1451.7 | 300.4 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1453.9 | 1454.5 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1456.2 | 1752.8 | 296.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1755.3 | 1766.6 | 11.3 |
| 6602 | First Impressions | 6 | completed | 1767.2 | 1767.8 | 0.6 |
| 6603 | Lightreach Mission | 6 | completed | 1768.4 | 1954.5 | 186.1 |
| 6607 | Heightened Security | 6 | completed | 1769.1 | 1814.6 | 45.4 |
| 6608 | Building Up the Mission | 6 | completed | 1816.3 | 1950.4 | 134.1 |
| 6609 | Mysteries from the Lake | 6 | completed | 1951.2 | 1953.9 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1955.9 | 1965.2 | 9.2 |
| 6605 | Against All Odds | 6 | completed | 1965.8 | 1969.7 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1970.3 | 1973.6 | 3.3 |
| 10069 | Support Training: Tanking | 6 | completed | 1975.8 | 1997.1 | 21.3 |
| 6785 | Boon of Hydris | 6 | completed | 1998.1 | 2002.6 | 4.5 |
| 6610 | Glitterfur Assistance | 6 | completed | 2003.8 | 2078.9 | 75.1 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2080.8 | 2094.7 | 14.0 |
| 9453 | Venture into Deradune! | 6 | completed | 2095.9 | 2097.3 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 2097.9 | 2146.0 | 48.0 |
| 3167 | Scent of Blood | 6 | completed | 2147.6 | 2173.6 | 26.0 |
| 3170 | Blood for Blood | 6 | completed | 2174.2 | 2182.9 | 8.7 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2184.4 | 2190.8 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 2191.4 | 2192.0 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2192.7 | 2194.5 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2195.1 | 2197.9 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2198.8 | 2200.9 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2202.6 | 2204.0 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 2205.3 | 2207.4 | 2.2 |
| 5420 | Fights of Passage | 6 | completed | 2208.2 | 2210.0 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2210.8 | 2294.0 | 83.1 |
| 3297 | Eaten! | 7 | completed | 2294.6 | 2297.5 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 2299.0 | 2300.0 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2300.6 | 2415.4 | 114.8 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2416.9 | 2429.4 | 12.6 |
| 5799 | The Staff and the Shaman | 7 | completed | 2430.2 | 2431.2 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2432.2 | 2442.9 | 10.7 |
| 3179 | Totem Raider | 7 | completed | 2443.9 | 2452.6 | 8.7 |
| 6334 | Surface-to-Air | 7 | completed | 2453.6 | 2457.3 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 2459.3 | 2464.8 | 5.5 |
| 6593 | Spirits To Tend | 7 | completed | 2467.5 | 2484.2 | 16.8 |
| 6592 | Mouths To Feed  | 7 | completed | 2484.8 | 2544.8 | 60.0 |
| 6594 | Hearts To Grow | 7 | completed | 2545.6 | 2554.4 | 8.8 |
| 6779 | No Refunds | 7 | completed | 2555.6 | 2558.1 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2558.8 | 2564.2 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2566.7 | 2567.3 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2568.0 | 2580.3 | 12.3 |
| 6588 | Fair Trade | 7 | completed | 2581.0 | 2583.7 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 2584.8 | 2586.3 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2586.9 | 2604.4 | 17.5 |
| 6591 | The Face of Justice | 7 | accepted | 2605.0 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2618.9 | 2619.5 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2620.1 | 2634.5 | 14.4 |
| 6582 | Dangerous Highlands | 8 | completed | 2635.3 | 2807.0 | 171.7 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2808.0 | 2820.7 | 12.8 |
| 6581 | Better Than This | 8 | completed | 2821.4 | 2847.8 | 26.4 |
| 6599 | Shrine of the Masters | 8 | completed | 2849.1 | 2849.7 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2850.9 | 2852.9 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 2854.4 | 2855.0 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2855.7 | 2856.7 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2857.3 | 2968.0 | 110.6 |
| 5607 | Capture the Mercenary | 8 | completed | 2968.6 | 2974.9 | 6.4 |
| 5608 | What's Mine is Mine | 8 | completed | 2976.5 | 3044.5 | 68.0 |
| 3163 | A Captive Audience | 8 | completed | 3046.1 | 3048.7 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3049.4 | 3050.2 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3051.0 | 3054.5 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 3055.1 | 3081.3 | 26.2 |
| 3507 | Chua Troubles | 9 | completed | 3082.9 | 3084.0 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 3084.7 | 3085.7 | 1.0 |
| 5714 | Turn Up the Heat | 9 | completed | 3086.3 | 3243.1 | 156.8 |
| 5758 | Mitey Infestation | 9 | completed | 3243.7 | 3450.5 | 206.8 |
| 5752 | Breaking Eggs | 9 | completed | 3451.2 | 3471.2 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 3472.0 | 3631.1 | 159.1 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3632.5 | 3649.3 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 3650.0 | 3653.3 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3653.9 | 3808.2 | 154.3 |
| 5694 | Fragments of the Past | 9 | completed | 3809.7 | 3841.1 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 3841.7 | 3848.6 | 6.9 |
| 5696 | Terminated! | 9 | completed | 3849.3 | 3858.4 | 9.2 |
| 5625 | Small Modifications | 9 | completed | 3860.0 | 3983.8 | 123.8 |
| 5626 | The Carnivorizor | 9 | completed | 3984.4 | 4026.3 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 4026.9 | 4034.2 | 7.3 |
| 5628 | Huge Success! | 9 | completed | 4034.9 | 4060.9 | 26.1 |
| 7016 |  | 9 | completed | 4062.4 | 4063.8 | 1.3 |
| 6890 | Lost In The Woods | 9 | completed | 4065.1 | 4074.5 | 9.3 |
| 6887 | Out For Lunch | 9 | completed | 4075.1 | 4083.8 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 4085.7 | 4328.1 | 242.4 |
| 6892 | Pincer Business | 9 | completed | 4329.5 | 4332.1 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4332.7 | 4339.0 | 6.3 |
| 6891 | Bug Zapper | 9 | completed | 4341.7 | 4346.8 | 5.1 |
| 6597 | Raving Ravenok | 9 | completed | 4347.7 | 4357.0 | 9.3 |
| 6598 | A Bad Snog | 9 | completed | 4359.1 | 4620.1 | 261.0 |
| 6893 | Egg-Septional Coordination | 9 | completed | 4622.3 | 4646.3 | 24.0 |
| 6908 | Exciting Discoveries | 10 | completed | 4647.3 | 4648.3 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 4648.9 | 4835.9 | 187.0 |
| 6911 | Creepy Origins | 10 | completed | 4836.5 | 4844.2 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 4844.8 | 4864.4 | 19.7 |
| 6913 | Seeing is Believing | 10 | completed | 4865.1 | 4931.7 | 66.6 |
| 6916 | Ultrasonic Barriers | 10 | completed | 4933.6 | 4946.0 | 12.4 |
| 6914 | Security Protocol | 10 | completed | 4946.6 | 5140.0 | 193.4 |
| 6915 | Antiquities Below the Soil | 10 | completed | 5140.8 | 5167.3 | 26.4 |
| 6917 | Power It Up | 10 | completed | 5167.9 | 5189.6 | 21.7 |
| 6918 | Unnatural Selection | 10 | completed | 5191.2 | 5515.9 | 324.7 |
| 9764 | [Dungeon] Protogames Preparations | 10 | accepted | 5517.1 |  |  |
| 5509 | Hearts and Minds and Wings | 10 | completed | 5518.9 | 5520.3 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 5520.9 | 5625.8 | 104.9 |
| 5511 | Hostile Negotiations | 10 | achieved | 5626.4 |  |  |
| 5632 | Cause and Defect | 10 | completed | 5633.0 | 5654.9 | 21.8 |
| 5688 | Zamm in a Jam | 10 | completed | 5655.8 | 5947.6 | 291.9 |
| 3509 | An Aurin Infestation | 11 | completed | 5948.3 | 6034.5 | 86.3 |
| 5633 | Into the Wild | 11 | completed | 6035.2 | 6042.1 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | accepted | 6042.7 |  |  |
| 3645 |  | 11 | accepted | 6126.1 |  |  |
| 5650 | The Guardian of the Grove | 11 | achieved | 6127.3 |  |  |
| 7047 | Mine Control | 11 | completed | 6159.2 | 6173.6 | 14.4 |
| 7031 | Augmentations for Analysis | 11 | achieved | 6174.5 |  |  |
| 6885 | Language of the Gods | 11 | achieved | 6183.4 |  |  |
| 6878 | Deciphering the Unknown | 11 | completed | 6196.3 | 6199.7 | 3.4 |
| 6879 | Blackout | 11 | completed | 6200.3 | 6238.9 | 38.6 |
| 6884 | Keep Them Separated | 11 | completed | 6239.6 | 6476.2 | 236.7 |
| 6880 | Fade from Black | 11 | completed | 6477.1 | 6517.7 | 40.6 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 6518.3 | 6562.0 | 43.7 |
| 6882 | Blinding Light | 11 | accepted | 6562.6 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 6589.3 | 6613.5 | 24.2 |
| 6648 | A Vigilant Defense | 12 | completed | 6614.7 | 6621.2 | 6.5 |
| 6649 | Into the Woods | 12 | completed | 6621.8 | 6632.1 | 10.3 |
| 6650 | Scientific Method | 12 | achieved | 6632.8 |  |  |
| 6654 | Blown Up with Darkfangs | 12 | completed | 6820.1 | 6849.4 | 29.3 |
| 6814 | Delayed Delivery | 12 | completed | 6869.1 | 6870.3 | 1.2 |
| 6806 | Quarantine Enforcement | 12 | completed | 6870.9 | 7237.6 | 366.6 |
| 6737 | An Act of Aggression | 12 | completed | 7238.7 | 7366.6 | 128.0 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 7367.3 | 7367.9 | 0.7 |
| 6612 | Sobering Up | 12 | accepted | 7368.6 |  |  |
| 6037 | Firewalker SOS | 12 | completed | 7380.3 | 7405.0 | 24.7 |
| 6045 | Hunting the Mercenary | 12 | completed | 7405.7 | 7416.3 | 10.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 7417.0 | 7511.1 | 94.2 |
| 6047 | The Root of Treachery | 12 | achieved | 7511.9 |  |  |
| 6052 | Up in Flames | 12 | achieved | 7516.7 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 7534.7 | 7665.1 | 130.4 |
| 5881 | Conservation Efforts | 12 | completed | 7665.8 | 7678.3 | 12.5 |
| 5911 | Lost Mammodin | 12 | completed | 7679.0 | 7684.4 | 5.4 |
| 5914 | Delivering the Bad News | 12 | completed | 7685.0 | 7699.1 | 14.0 |
| 5915 | Poacher Hunt | 12 | completed | 7699.8 | 7702.6 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 7703.3 | 7851.9 | 148.6 |
| 5922 | What Must Be Done | 12 | achieved | 7852.6 |  |  |
| 3622 | A Grave Threat | 13 | completed | 7874.1 | 7875.0 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 7875.7 | 7886.9 | 11.2 |
| 5925 | A Meeting in Darkness | 13 | achieved | 7887.6 |  |  |
| 3655 | Collecting Bones | 13 | completed | 7895.7 | 7916.0 | 20.3 |
| 3651 | Stick It to Them! | 13 | achieved | 7916.9 |  |  |
| 5916 | Emergency Support | 13 | completed | 8159.0 | 8160.8 | 1.9 |
| 5917 | Getting the Band Back Together | 13 | completed | 8161.7 | 8167.2 | 5.6 |
| 5972 | Find Lady Zin | 13 | completed | 8167.9 | 8168.5 | 0.6 |
| 5918 | Eldan Decryption | 13 | completed | 8169.2 | 8176.5 | 7.3 |
| 5919 | Hostile Acquisitions | 13 | completed | 8177.2 | 8187.5 | 10.4 |
| 5920 | Unlocking the Gate | 13 | achieved | 8188.2 |  |  |
| 5952 | Lost to the Tar Pits | 13 | completed | 8193.2 | 8193.9 | 0.6 |
| 5941 | No Good Deed... | 13 | completed | 8194.7 | 8195.3 | 0.6 |
| 5988 | Swallowed Supplies | 13 | achieved | 8196.4 |  |  |
| 5940 | Trespassers Will Be Violated | 13 | completed | 8534.4 | 9161.1 | 626.8 |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 9162.1 | 9164.1 | 1.9 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 9164.7 |  |  |
| 9129 | The Leg Bone of Shala-Boog | 13 | completed | 9169.6 | 9174.0 | 4.4 |
| 9092 | Stormseeker Tech-Tome | 13 | completed | 9174.7 | 9178.6 | 3.8 |
| 8785 | Undermining Operation | 14 | achieved | 9179.9 |  |  |
| 3751 | Citizen Concerns | 14 | completed | 9216.6 | 9299.8 | 83.2 |
| 5630 | Gruesome Secrets | 14 | completed | 9300.4 | 9301.9 | 1.5 |
| 3753 | The Truth Comes Out | 14 | achieved | 9302.6 |  |  |
| 5754 | Ashes to Ashes | 14 | completed | 9319.0 | 9338.6 | 19.6 |
| 9878 | Illium Awaits | 14 | completed | 9339.9 | 9342.8 | 3.0 |
| 9902 | Illium Tour: Travel and Trade | 14 | completed | 9343.5 | 9346.9 | 3.4 |
| 9903 | Illium Tour: Equipment and Education | 14 | completed | 9347.6 | 9351.1 | 3.5 |
| 9904 | Illium Tour: Seat of the Empire | 14 | achieved | 9351.8 |  |  |
| 9102 | Chromatic Magnificence | 14 | accepted | 9356.0 |  |  |
| 9455 | Venture into Auroria! | 14 | completed | 9358.1 | 9359.3 | 1.2 |
| 9159 | Housing of the Future | 14 | achieved | 9360.6 |  |  |
| 9143 | Warhammer of Ugreth Foe-Breaker | 14 | completed | 9373.7 | 9378.1 | 4.4 |
| 5973 | Top Tier Taste | 15 | completed | 9379.4 | 9499.1 | 119.7 |
| 5651 | Redsnout the Ravenous | 15 | completed | 9500.4 | 9542.6 | 42.2 |
| 5652 | Strangling Strangleweed | 15 | completed | 9543.2 | 9554.9 | 11.7 |
| 5551 | Re-Salvage Operation | 15 | completed | 9556.1 | 9614.8 | 58.7 |
| 5674 | The Evil Within | 15 | accepted | 9615.7 |  |  |
| 5666 | Keeping an Eye Out | 15 | completed | 10283.3 | 10324.4 | 41.2 |
| 5665 | From the Shadows | 15 | completed | 10344.9 | 10971.1 | 626.2 |
| 5671 | The Mother of All Spiders | 15 | achieved | 10990.8 |  |  |
| 2581 | Bringing in the Harvest | 15 | accepted | 11104.1 |  |  |
| 5613 | Radio Silence | 15 | completed | 11165.2 | 11166.3 | 1.1 |
| 5614 | Self-Reliance | 15 | achieved | 11167.0 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 9764 [Dungeon] Protogames Preparations | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5511 Hostile Negotiations | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [11492]; objective text: "Deactivate the $(creature=11492)"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 5650 The Guardian of the Grove | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 7031 Augmentations for Analysis | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6885 Language of the Gods | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 6650 Scientific Method | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 6612 Sobering Up | the objective didn't advance in three tries | buy [{31335, 13, 17861}]; objective text: "Buy a bottle of Oxian Oil"; progress 0/1 after 3 attempts (1 s last) | [#353](https://github.com/jrimmer/bezgelor/issues/353) |
| turn_in_refused | 1 | 6047 The Root of Treachery | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6052 Up in Flames | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5922 What Must Be Done | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5925 A Meeting in Darkness | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 3651 Stick It to Them! | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5920 Unlocking the Gate | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5988 Swallowed Supplies | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 2 slots, 0 free after making room |  |
| turn_in_refused | 1 | 8785 Undermining Operation | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 3753 The Truth Comes Out | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 9904 Illium Tour: Seat of the Empire | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 9102 Chromatic Magnificence | the objective didn't advance in three tries | activate [53449]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 9159 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 5674 The Evil Within | the objective didn't advance in three tries | activate [24683, 24684, 24685]; objective text: "Rescue Kidnapped Lowborn"; progress 2/3 after 3 attempts (1 s last) |  |
| turn_in_refused | 1 | 5671 The Mother of All Spiders | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 2581 Bringing in the Harvest | the objective didn't advance in three tries | {:mixed, [25167], [25214]}; objective text: nil; progress 7/15 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 7
- action_set_updates: 10
- activations: 468
- amps_taken: 12
- bags_equipped: 1
- bags_full: 771
- cast_refused_0x33: 162
- cast_refused_0xD: 52
- cast_refused_0xF: 295
- casts: 10223
- client_packets_received: 309924
- combat_log_entries: 13414
- creatures_avoided: 1
- csi_answered: 76
- deaths: 13
- doors: 49
- equipped_upgrades: 19
- events_not_started: 1
- fight_notes: 20
- fight_seconds: 6035
- fight_secs_died: 181
- fight_secs_futile: 298
- fight_secs_goal: 13
- fight_secs_killed: 5483
- fight_secs_timeout: 60
- fights_died: 7
- fights_futile: 12
- fights_goal: 2
- fights_killed: 394
- fights_timeout: 1
- fights_unfinished: 22
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 11
- items_discarded: 204
- items_sold: 50
- junk_deleted: 127
- kills: 394
- loot_granted: 886
- loot_offered: 908
- objective_attempts: 375
- path_missions_completed: 3
- path_missions_tried: 3
- purchases: 3
- quest_abilities_granted: 9
- quest_abilities_removed: 8
- quest_ability_casts: 59
- quests_completed: 177
- repairs: 2
- retreats: 8
- server_warnings_by_tag: {'Ability': 7, 'Terrain': 1}
- spells_started: 22282
- teleports: 74
- time_combat_s: 6248
- time_dialog_s: 126
- time_housekeeping_s: 57
- time_loot_s: 341
- time_overhead_s: 499
- time_pump_s: 11411
- time_recover_s: 2537
- time_side_s: 155
- time_stuck_s: 28
- time_travel_s: 417
- time_using_s: 1227
- training_room_entries: 1
- turn_in_room_made: 21
- vacuums: 399
- xp_kill: 39209
- xp_kill_events: 441
- xp_other: 456
- xp_quest: 60404
- xp_rest_bonus: 0
- zone_changes: 379
