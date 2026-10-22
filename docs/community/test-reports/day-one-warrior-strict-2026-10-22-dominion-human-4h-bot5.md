# Day one: warrior (Dominion), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `57a78aa2` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 8746.0 s (budget 14400 s) |
| Quests | 185 completed of 192 attempted |
| Deaths | 10 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.3 |
| 4 | 288.4 |
| 5 | 1553.9 |
| 6 | 2022.2 |
| 7 | 2290.2 |
| 8 | 2552.8 |
| 9 | 2981.8 |
| 10 | 3813.4 |
| 11 | 4272.1 |
| 12 | 5261.4 |
| 13 | 6641.3 |
| 14 | 7550.6 |
| 15 | 8745.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 9.9 | 94.0 | 84.1 |
| 5856 | Find Artemis Zin | 3 | completed | 94.6 | 221.0 | 126.5 |
| 5857 | Eldan Insecurity | 3 | completed | 221.8 | 245.9 | 24.1 |
| 5867 | Rerouting Power | 3 | completed | 246.4 | 250.8 | 4.3 |
| 5868 | Enter the Station | 3 | completed | 251.3 | 256.8 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 257.3 | 258.1 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 259.3 | 259.9 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 260.6 | 261.3 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 262.0 | 262.6 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 263.5 | 264.1 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 264.9 | 288.2 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 289.7 | 290.2 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 291.4 | 635.5 | 344.1 |
| 5860 | Automated Repairs | 4 | completed | 636.2 | 676.8 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 677.4 | 971.3 | 293.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 971.9 | 972.4 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 973.0 | 974.4 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 975.0 | 1179.9 | 205.0 |
| 5865 | Lost in the Fog | 5 | completed | 1180.7 | 1216.1 | 35.4 |
| 5864 | Unwelcome Guests | 5 | completed | 1236.8 | 1553.7 | 316.9 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1554.6 | 1555.2 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1556.9 | 1841.3 | 284.4 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1843.1 | 1854.3 | 11.2 |
| 6602 | First Impressions | 6 | completed | 1854.9 | 1855.6 | 0.7 |
| 6603 | Lightreach Mission | 6 | completed | 1856.2 | 2026.4 | 170.2 |
| 6607 | Heightened Security | 6 | completed | 1856.9 | 1902.4 | 45.4 |
| 6608 | Building Up the Mission | 6 | completed | 1904.1 | 2022.2 | 118.0 |
| 6609 | Mysteries from the Lake | 6 | completed | 2023.0 | 2025.6 | 2.7 |
| 6604 | Vigilance | 6 | completed | 2027.8 | 2036.9 | 9.1 |
| 6605 | Against All Odds | 6 | completed | 2037.5 | 2041.3 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 2042.0 | 2045.2 | 3.2 |
| 10069 | Support Training: Tanking | 6 | accepted | 2047.4 |  |  |
| 6785 | Boon of Hydris | 6 | completed | 2110.9 | 2115.4 | 4.4 |
| 6610 | Glitterfur Assistance | 6 | completed | 2116.6 | 2193.0 | 76.4 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2194.8 | 2208.8 | 13.9 |
| 9453 | Venture into Deradune! | 6 | completed | 2210.0 | 2211.4 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 2212.0 | 2263.7 | 51.7 |
| 3167 | Scent of Blood | 6 | completed | 2265.2 | 2290.2 | 25.0 |
| 3170 | Blood for Blood | 6 | completed | 2290.9 | 2299.5 | 8.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2301.0 | 2307.3 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 2307.9 | 2308.5 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2309.1 | 2310.9 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2311.6 | 2314.4 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2315.2 | 2317.3 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2319.0 | 2320.4 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 2321.6 | 2323.8 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 2324.5 | 2326.3 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2327.1 | 2431.5 | 104.4 |
| 3297 | Eaten! | 7 | completed | 2432.1 | 2434.8 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 2436.4 | 2437.3 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2437.9 | 2539.7 | 101.8 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2540.3 | 2552.6 | 12.3 |
| 5799 | The Staff and the Shaman | 7 | completed | 2553.4 | 2554.3 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2555.3 | 2565.9 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 2566.9 | 2575.6 | 8.6 |
| 6334 | Surface-to-Air | 7 | completed | 2576.6 | 2580.2 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 2582.3 | 2587.7 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 2590.3 | 2607.1 | 16.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2607.7 | 2670.5 | 62.8 |
| 6594 | Hearts To Grow | 7 | completed | 2671.3 | 2680.1 | 8.8 |
| 6779 | No Refunds | 7 | completed | 2681.3 | 2683.8 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2684.5 | 2689.9 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2692.3 | 2692.9 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2693.5 | 2705.8 | 12.3 |
| 6588 | Fair Trade | 7 | completed | 2706.6 | 2709.3 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 2710.3 | 2711.8 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2712.4 | 2730.0 | 17.6 |
| 6591 | The Face of Justice | 7 | accepted | 2730.6 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2744.4 | 2744.9 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2745.6 | 2759.7 | 14.1 |
| 6582 | Dangerous Highlands | 8 | completed | 2760.5 | 2927.7 | 167.2 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2928.6 | 2954.4 | 25.8 |
| 6581 | Better Than This | 8 | completed | 2955.0 | 2981.5 | 26.5 |
| 6599 | Shrine of the Masters | 8 | completed | 2982.9 | 2983.5 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2984.7 | 2986.7 | 2.1 |
| 3369 | Clanlord Makaza | 8 | completed | 2988.2 | 2988.8 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2989.4 | 2990.5 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2991.1 | 3104.0 | 112.9 |
| 5607 | Capture the Mercenary | 8 | completed | 3104.6 | 3111.1 | 6.4 |
| 5608 | What's Mine is Mine | 8 | completed | 3112.6 | 3184.2 | 71.6 |
| 3163 | A Captive Audience | 8 | completed | 3185.7 | 3188.3 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3189.0 | 3189.8 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3190.6 | 3194.1 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 3194.7 | 3220.9 | 26.2 |
| 3507 | Chua Troubles | 9 | completed | 3222.4 | 3223.6 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 3224.2 | 3225.1 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 3225.7 | 3438.0 | 212.3 |
| 5758 | Mitey Infestation | 9 | completed | 3438.6 | 3617.3 | 178.6 |
| 5752 | Breaking Eggs | 9 | completed | 3617.9 | 3637.9 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 3638.5 | 3814.1 | 175.6 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3815.6 | 3832.4 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 3833.1 | 3836.4 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3837.0 | 4018.0 | 181.0 |
| 5694 | Fragments of the Past | 9 | completed | 4019.5 | 4050.8 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 4051.4 | 4058.3 | 6.9 |
| 5696 | Terminated! | 9 | completed | 4058.9 | 4068.1 | 9.1 |
| 5625 | Small Modifications | 9 | completed | 4069.6 | 4179.3 | 109.6 |
| 5626 | The Carnivorizor | 9 | completed | 4179.9 | 4221.7 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 4222.5 | 4229.8 | 7.3 |
| 5628 | Huge Success! | 9 | completed | 4230.4 | 4259.6 | 29.2 |
| 7016 |  | 9 | completed | 4260.8 | 4262.0 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 4263.2 | 4272.1 | 8.9 |
| 6887 | Out For Lunch | 9 | completed | 4272.9 | 4281.6 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 4283.4 | 4516.8 | 233.4 |
| 6891 | Bug Zapper | 9 | completed | 4517.4 | 4522.5 | 5.1 |
| 6892 | Pincer Business | 9 | completed | 4523.2 | 4525.7 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4526.3 | 4532.6 | 6.3 |
| 6597 | Raving Ravenok | 9 | completed | 4534.7 | 4544.0 | 9.3 |
| 6598 | A Bad Snog | 9 | completed | 4546.1 | 4783.3 | 237.2 |
| 6893 | Egg-Septional Coordination | 9 | completed | 4785.5 | 4809.5 | 24.0 |
| 6908 | Exciting Discoveries | 10 | completed | 4810.5 | 4811.5 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 4812.1 | 4956.7 | 144.6 |
| 6911 | Creepy Origins | 10 | completed | 4957.3 | 4965.0 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 4965.6 | 4985.2 | 19.6 |
| 6913 | Seeing is Believing | 10 | completed | 4985.8 | 5089.4 | 103.5 |
| 6916 | Ultrasonic Barriers | 10 | completed | 5091.2 | 5103.5 | 12.3 |
| 6914 | Security Protocol | 10 | completed | 5104.1 | 5261.4 | 157.3 |
| 6915 | Antiquities Below the Soil | 10 | completed | 5262.4 | 5288.8 | 26.4 |
| 6917 | Power It Up | 10 | completed | 5289.4 | 5311.1 | 21.7 |
| 6918 | Unnatural Selection | 10 | completed | 5312.8 | 5599.0 | 286.2 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 5600.2 | 5600.8 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 5603.5 | 5604.8 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 5605.4 | 5705.8 | 100.4 |
| 5511 | Hostile Negotiations | 10 | completed | 5706.4 | 5712.1 | 5.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 5712.9 | 5713.9 | 0.9 |
| 5517 | Autarka's Response | 10 | completed | 5714.5 | 6046.8 | 332.3 |
| 5519 | Picking up the Pieces  | 10 | completed | 6047.4 | 6058.9 | 11.5 |
| 5513 | Challenge the Strongest | 10 | completed | 6059.8 | 6191.5 | 131.7 |
| 5514 | Innovative Methods | 10 | completed | 6192.1 | 6206.0 | 13.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 6206.6 | 6229.0 | 22.4 |
| 5632 | Cause and Defect | 10 | completed | 6230.1 | 6251.8 | 21.7 |
| 5688 | Zamm in a Jam | 10 | completed | 6252.7 | 6478.6 | 225.8 |
| 3509 | An Aurin Infestation | 11 | completed | 6479.2 | 6510.9 | 31.7 |
| 5633 | Into the Wild | 11 | completed | 6511.5 | 6518.5 | 7.0 |
| 5634 | Wildwood Terraformer | 11 | accepted | 6519.2 |  |  |
| 3645 |  | 11 | accepted | 6606.5 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 6607.7 | 6641.1 | 33.4 |
| 5521 | Primal Air Energies | 11 | completed | 6642.6 | 6657.4 | 14.8 |
| 5520 | Demoralize Them | 11 | completed | 6658.0 | 6678.1 | 20.1 |
| 7047 | Mine Control | 11 | completed | 6679.3 | 6693.7 | 14.4 |
| 7031 | Augmentations for Analysis | 11 | completed | 6694.7 | 6702.7 | 8.1 |
| 6885 | Language of the Gods | 11 | completed | 6703.7 | 6715.8 | 12.1 |
| 6878 | Deciphering the Unknown | 11 | completed | 6716.8 | 6720.2 | 3.4 |
| 6879 | Blackout | 11 | completed | 6720.9 | 6759.5 | 38.6 |
| 6884 | Keep Them Separated | 11 | completed | 6760.1 | 6884.4 | 124.3 |
| 6880 | Fade from Black | 11 | completed | 6885.3 | 6921.0 | 35.7 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 6921.6 | 6962.0 | 40.4 |
| 6882 | Blinding Light | 11 | accepted | 6962.6 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 6984.3 | 6999.8 | 15.4 |
| 6648 | A Vigilant Defense | 12 | completed | 7000.8 | 7007.3 | 6.5 |
| 6649 | Into the Woods | 12 | completed | 7008.0 | 7018.1 | 10.2 |
| 6650 | Scientific Method | 12 | completed | 7018.8 | 7169.6 | 150.8 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 7170.8 | 7181.2 | 10.3 |
| 6814 | Delayed Delivery | 12 | completed | 7181.8 | 7183.0 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 7183.6 | 7200.5 | 16.9 |
| 6652 | Planned Fallout | 12 | completed | 7201.2 | 7237.9 | 36.7 |
| 6806 | Quarantine Enforcement | 12 | completed | 7238.5 | 7319.6 | 81.1 |
| 6653 | The Antidote | 12 | completed | 7320.3 | 7335.5 | 15.2 |
| 6737 | An Act of Aggression | 12 | completed | 7336.8 | 7447.8 | 111.0 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 7448.4 | 7449.1 | 0.7 |
| 6612 | Sobering Up | 12 | completed | 7449.8 | 7460.8 | 11.0 |
| 6615 | Ravenok Menace | 12 | completed | 7461.4 | 7551.7 | 90.2 |
| 6613 | Locating the Crash Site | 12 | completed | 7552.3 | 7566.3 | 14.0 |
| 6617 | Identifying the Deceased | 12 | completed | 7567.0 | 7594.6 | 27.6 |
| 6644 | Copperworth Village | 12 | completed | 7595.2 | 7606.9 | 11.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 7607.6 | 7664.0 | 56.5 |
| 6734 | Knock Knock | 12 | completed | 7664.7 | 7684.7 | 20.0 |
| 6632 | Tall Tales | 12 | completed | 7685.5 | 7686.6 | 1.0 |
| 6636 | Ikthian Insights | 12 | completed | 7687.2 | 7708.8 | 21.6 |
| 6634 | Unidentified Flying Object | 12 | completed | 7709.5 | 7716.5 | 7.0 |
| 6635 | Dead End | 12 | completed | 7718.0 | 7849.9 | 132.0 |
| 6616 | Scaring the Scavengers | 12 | completed | 7851.8 | 7864.3 | 12.5 |
| 6037 | Firewalker SOS | 12 | completed | 7865.6 | 7890.2 | 24.7 |
| 6045 | Hunting the Mercenary | 12 | completed | 7890.9 | 7901.5 | 10.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 7902.1 | 7968.9 | 66.7 |
| 6047 | The Root of Treachery | 12 | completed | 7969.6 | 7973.2 | 3.5 |
| 6052 | Up in Flames | 12 | completed | 7974.2 | 7991.6 | 17.4 |
| 5924 | A Shocking Solution | 12 | completed | 7993.1 | 8061.4 | 68.2 |
| 5881 | Conservation Efforts | 12 | completed | 8062.0 | 8073.8 | 11.8 |
| 5911 | Lost Mammodin | 12 | completed | 8074.5 | 8079.8 | 5.3 |
| 5914 | Delivering the Bad News | 12 | completed | 8080.5 | 8094.6 | 14.1 |
| 5915 | Poacher Hunt | 12 | completed | 8095.3 | 8098.1 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 8098.8 | 8184.7 | 85.8 |
| 5922 | What Must Be Done | 12 | completed | 8185.4 | 8199.6 | 14.2 |
| 3622 | A Grave Threat | 13 | completed | 8201.5 | 8202.4 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 8203.1 | 8214.2 | 11.2 |
| 5925 | A Meeting in Darkness | 13 | completed | 8214.9 | 8222.0 | 7.1 |
| 5926 | Righteous Fury | 13 | completed | 8222.7 | 8454.8 | 232.1 |
| 5927 | A Violent End | 13 | achieved | 8455.5 |  |  |
| 3655 | Collecting Bones | 13 | completed | 8481.8 | 8502.1 | 20.3 |
| 3651 | Stick It to Them! | 13 | accepted | 8503.0 |  |  |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 8743.5 | 8745.4 | 1.9 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| teleport_failed | 3 | 10069  | a GM teleport was refused | stepping onto teleporter 71103 gave no ServerChangeWorld | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 10069 Support Training: Tanking | the objective didn't advance in three tries | {:training_room, 4820}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [11492]; objective text: "Deactivate the $(creature=11492)"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 5927 A Violent End | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 8/9 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |

## Counters

- action_set_updates: 10
- activations: 438
- amps_taken: 12
- bags_equipped: 1
- bags_full: 303
- cast_refused_0x33: 113
- cast_refused_0xD: 57
- cast_refused_0xF: 240
- casts: 8008
- client_packets_received: 262949
- combat_log_entries: 10244
- csi_answered: 73
- deaths: 10
- doors: 48
- equipped_upgrades: 23
- events_not_started: 1
- fight_notes: 13
- fight_seconds: 4535
- fight_secs_died: 45
- fight_secs_futile: 184
- fight_secs_killed: 4246
- fight_secs_timeout: 60
- fights_died: 4
- fights_futile: 8
- fights_killed: 374
- fights_timeout: 1
- fights_unfinished: 13
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 8
- items_discarded: 300
- items_sold: 67
- junk_deleted: 206
- kills: 374
- loot_granted: 824
- loot_offered: 825
- objective_attempts: 358
- path_missions_completed: 3
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 7
- quest_ability_casts: 59
- quests_completed: 185
- repairs: 1
- retreats: 6
- server_warnings_by_tag: {'Instance': 3, 'Terrain': 1}
- spells_started: 17850
- teleports: 58
- time_combat_s: 4721
- time_dialog_s: 119
- time_housekeeping_s: 72
- time_loot_s: 322
- time_overhead_s: 546
- time_pump_s: 8600
- time_recover_s: 1221
- time_side_s: 155
- time_stuck_s: 146
- time_travel_s: 398
- time_using_s: 1192
- turn_in_room_made: 4
- vacuums: 372
- xp_kill: 29973
- xp_kill_events: 413
- xp_other: 456
- xp_quest: 69468
- xp_rest_bonus: 0
- zone_changes: 381
