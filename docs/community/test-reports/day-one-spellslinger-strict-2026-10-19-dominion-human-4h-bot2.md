# Day one: spellslinger (Dominion), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `eb46f339` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 13099.5 s (budget 14400 s) |
| Quests | 187 completed of 193 attempted |
| Deaths | 20 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.6 |
| 4 | 273.1 |
| 5 | 1411.8 |
| 6 | 2264.5 |
| 7 | 2714.0 |
| 8 | 3269.7 |
| 9 | 3868.5 |
| 10 | 4970.7 |
| 11 | 6230.0 |
| 12 | 7965.5 |
| 13 | 9686.1 |
| 14 | 11432.2 |
| 15 | 13098.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.1 | 88.9 | 80.8 |
| 5856 | Find Artemis Zin | 3 | completed | 89.5 | 231.9 | 142.4 |
| 5857 | Eldan Insecurity | 3 | completed | 232.5 | 244.6 | 12.0 |
| 5867 | Rerouting Power | 3 | completed | 245.1 | 249.4 | 4.3 |
| 5868 | Enter the Station | 3 | completed | 250.0 | 255.6 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 256.2 | 256.7 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 257.9 | 258.6 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 259.3 | 259.9 | 0.6 |
| 8963 | Eldan Transmitter  | 3 | completed | 260.6 | 261.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 262.2 | 262.8 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 263.6 | 272.9 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 274.4 | 274.9 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 276.1 | 421.2 | 145.2 |
| 5860 | Automated Repairs | 4 | completed | 421.8 | 446.7 | 24.9 |
| 5959 | The Key to Power | 4 | completed | 447.2 | 645.1 | 197.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 645.6 | 646.2 | 0.6 |
| 5960 | Skeech Incursion  | 4 | accepted | 646.8 |  |  |
| 8826 | The Elder Cube | 4 | completed | 1010.3 | 1011.7 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 1012.3 | 1047.2 | 34.9 |
| 5864 | Unwelcome Guests | 5 | completed | 1048.8 | 1410.6 | 361.8 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1411.2 | 1411.8 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1413.6 | 1468.7 | 55.1 |
| 6602 | First Impressions | 6 | completed | 1469.3 | 1822.3 | 353.1 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1823.0 | 1834.1 | 11.2 |
| 6603 | Lightreach Mission | 6 | completed | 1834.8 | 2265.2 | 430.4 |
| 6607 | Heightened Security | 6 | completed | 1835.4 | 1970.6 | 135.2 |
| 6608 | Building Up the Mission | 6 | completed | 1971.4 | 2261.0 | 289.6 |
| 6609 | Mysteries from the Lake | 6 | completed | 2261.8 | 2264.5 | 2.7 |
| 6604 | Vigilance | 6 | completed | 2265.8 | 2273.0 | 7.2 |
| 6605 | Against All Odds | 6 | completed | 2273.6 | 2277.5 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 2278.2 | 2281.4 | 3.3 |
| 6610 | Glitterfur Assistance | 6 | completed | 2282.4 | 2498.0 | 215.6 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2498.6 | 2506.6 | 8.0 |
| 6785 | Boon of Hydris | 6 | completed | 2507.8 | 2510.2 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 2511.4 | 2512.9 | 1.5 |
| 3165 | Bloodrush | 6 | completed | 2513.5 | 2653.5 | 140.0 |
| 3167 | Scent of Blood | 6 | completed | 2654.1 | 2707.7 | 53.6 |
| 3170 | Blood for Blood | 6 | completed | 2708.3 | 2714.0 | 5.7 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2714.7 | 2721.5 | 6.7 |
| 3395 | A Skull Without a Home | 6 | completed | 2722.2 | 2722.9 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2723.5 | 2725.3 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2726.0 | 2727.8 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2728.7 | 2730.9 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2731.6 | 2733.0 | 1.5 |
| 3295 | Survival of the Fittest | 6 | completed | 2733.9 | 2736.1 | 2.2 |
| 5420 | Fights of Passage | 6 | completed | 2736.9 | 2738.7 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2739.4 | 3039.7 | 300.4 |
| 3297 | Eaten! | 7 | completed | 3040.3 | 3043.3 | 3.0 |
| 3316 | Blasphemous Moodies | 7 | completed | 3044.0 | 3044.9 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 3045.6 | 3217.9 | 172.3 |
| 3304 | Tamolo's Necromojo | 7 | completed | 3218.5 | 3256.4 | 37.9 |
| 5799 | The Staff and the Shaman | 7 | completed | 3257.0 | 3258.0 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 3259.0 | 3269.7 | 10.7 |
| 3179 | Totem Raider | 7 | completed | 3270.5 | 3278.9 | 8.4 |
| 6334 | Surface-to-Air | 7 | completed | 3279.9 | 3283.6 | 3.7 |
| 6485 | Unstable Accelerite | 7 | completed | 3284.7 | 3290.1 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 3292.7 | 3299.5 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 3300.1 | 3448.7 | 148.6 |
| 6594 | Hearts To Grow | 7 | completed | 3449.4 | 3456.2 | 6.8 |
| 6779 | No Refunds | 7 | completed | 3457.2 | 3459.8 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 3460.4 | 3465.8 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 3466.8 | 3467.4 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 3468.0 | 3474.5 | 6.4 |
| 6588 | Fair Trade | 7 | completed | 3475.1 | 3477.8 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 3478.9 | 3480.3 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 3480.9 | 3488.5 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 3489.1 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 3502.9 | 3503.4 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 3504.1 | 3527.2 | 23.1 |
| 6582 | Dangerous Highlands | 8 | completed | 3527.8 | 3823.3 | 295.4 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 3823.9 | 3856.0 | 32.1 |
| 6581 | Better Than This | 8 | completed | 3856.6 | 3867.0 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 3868.0 | 3868.5 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 3869.9 | 3871.9 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 3872.5 | 3873.2 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 3873.8 | 3874.9 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 3875.6 | 4001.1 | 125.6 |
| 5607 | Capture the Mercenary | 8 | completed | 4001.8 | 4006.1 | 4.3 |
| 5608 | What's Mine is Mine | 8 | completed | 4006.7 | 4085.6 | 79.0 |
| 3163 | A Captive Audience | 8 | completed | 4086.2 | 4088.9 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 4089.5 | 4090.3 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 4091.1 | 4094.4 | 3.3 |
| 3160 | Cornered Prey | 8 | completed | 4095.0 | 4107.2 | 12.1 |
| 3507 | Chua Troubles | 9 | completed | 4107.8 | 4109.0 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 4109.6 | 4110.5 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 4111.1 | 4364.1 | 253.0 |
| 5758 | Mitey Infestation | 9 | completed | 4364.7 | 4640.9 | 276.2 |
| 5752 | Breaking Eggs | 9 | completed | 4641.5 | 4649.5 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 4650.1 | 4971.5 | 321.4 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 4972.3 | 4989.4 | 17.1 |
| 5693 | Into the Lab Below | 9 | completed | 4990.3 | 4993.9 | 3.5 |
| 5698 | Terminite Tissue Trial | 9 | completed | 4994.6 | 5265.7 | 271.0 |
| 5694 | Fragments of the Past | 9 | accepted | 5267.4 |  |  |
| 5625 | Small Modifications | 9 | completed | 5272.5 | 5449.6 | 177.0 |
| 5626 | The Carnivorizor | 9 | completed | 5450.4 | 5511.6 | 61.2 |
| 5627 | Rogue Razortails | 9 | completed | 5531.5 | 5574.1 | 42.7 |
| 5628 | Huge Success! | 9 | completed | 5594.0 | 5695.8 | 101.9 |
| 7016 |  | 9 | completed | 5697.1 | 5698.4 | 1.3 |
| 6890 | Lost In The Woods | 9 | completed | 5699.8 | 5705.4 | 5.6 |
| 6887 | Out For Lunch | 9 | completed | 5706.1 | 5715.1 | 9.0 |
| 6888 | Kill Them All... for Science | 9 | completed | 5715.9 | 6225.7 | 509.7 |
| 6891 | Bug Zapper | 9 | completed | 6226.5 | 6230.0 | 3.6 |
| 6892 | Pincer Business | 9 | completed | 6230.8 | 6233.8 | 2.9 |
| 6889 | Better, Faster, Stronger | 9 | completed | 6234.6 | 6239.4 | 4.8 |
| 6597 | Raving Ravenok | 9 | completed | 6240.4 | 6250.5 | 10.0 |
| 6598 | A Bad Snog | 9 | completed | 6251.5 | 6704.5 | 453.1 |
| 6893 | Egg-Septional Coordination | 9 | completed | 6705.7 | 6716.1 | 10.4 |
| 6908 | Exciting Discoveries | 10 | completed | 6717.2 | 6718.4 | 1.3 |
| 6910 | The Datacube Tells All | 10 | completed | 6719.2 | 6911.3 | 192.1 |
| 6911 | Creepy Origins | 10 | completed | 6912.1 | 6920.0 | 7.9 |
| 6912 | Lost in Translation | 10 | accepted | 6920.8 |  |  |
| 6916 | Ultrasonic Barriers | 10 | completed | 7000.6 | 7032.3 | 31.7 |
| 6914 | Security Protocol | 10 | completed | 7052.1 | 7370.1 | 318.0 |
| 6915 | Antiquities Below the Soil | 10 | completed | 7371.1 | 7383.9 | 12.8 |
| 6917 | Power It Up | 10 | completed | 7384.7 | 7394.7 | 10.1 |
| 6918 | Unnatural Selection | 10 | completed | 7396.6 | 7763.7 | 367.1 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 7765.1 | 7765.9 | 0.7 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 7767.3 | 7768.9 | 1.6 |
| 5510 | Diplomatic Preparations | 10 | completed | 7769.7 | 7958.8 | 189.2 |
| 5511 | Hostile Negotiations | 10 | completed | 7959.6 | 7963.7 | 4.1 |
| 5512 | Rescue the Emissaries | 10 | completed | 7964.5 | 7965.5 | 1.0 |
| 5517 | Autarka's Response | 10 | completed | 7966.3 | 8440.1 | 473.8 |
| 5519 | Picking up the Pieces  | 10 | completed | 8440.9 | 8447.0 | 6.1 |
| 5513 | Challenge the Strongest | 10 | completed | 8448.1 | 8562.5 | 114.3 |
| 5514 | Innovative Methods | 10 | completed | 8563.2 | 8593.9 | 30.7 |
| 5515 | Secrets of the Falkrin | 10 | completed | 8613.7 | 8694.4 | 80.7 |
| 5632 | Cause and Defect | 10 | completed | 8695.5 | 8724.2 | 28.7 |
| 5688 | Zamm in a Jam | 10 | completed | 8744.3 | 9198.4 | 454.1 |
| 3509 | An Aurin Infestation | 11 | completed | 9199.2 | 9297.8 | 98.6 |
| 5633 | Into the Wild | 11 | completed | 9298.6 | 9305.9 | 7.3 |
| 5634 | Wildwood Terraformer | 11 | completed | 9306.7 | 9319.1 | 12.5 |
| 5650 | The Guardian of the Grove | 11 | completed | 9320.2 | 9454.0 | 133.7 |
| 5521 | Primal Air Energies | 11 | completed | 9455.2 | 9462.2 | 7.0 |
| 5520 | Demoralize Them | 11 | completed | 9463.0 | 9482.9 | 19.9 |
| 3645 |  | 11 | accepted | 9484.3 |  |  |
| 7047 | Mine Control | 11 | completed | 9485.9 | 9519.3 | 33.5 |
| 7031 | Augmentations for Analysis | 11 | completed | 9539.6 | 9569.1 | 29.5 |
| 6885 | Language of the Gods | 11 | completed | 9570.1 | 9583.1 | 13.0 |
| 6878 | Deciphering the Unknown | 11 | completed | 9584.1 | 9626.1 | 42.0 |
| 6879 | Blackout | 11 | completed | 9645.9 | 9686.1 | 40.3 |
| 6884 | Keep Them Separated | 11 | completed | 9686.9 | 10049.0 | 362.1 |
| 6880 | Fade from Black | 11 | completed | 10050.0 | 10119.1 | 69.2 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 10119.9 | 10176.6 | 56.7 |
| 6882 | Blinding Light | 11 | accepted | 10177.5 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 10238.8 | 10272.9 | 34.1 |
| 6648 | A Vigilant Defense | 12 | completed | 10274.1 | 10278.2 | 4.1 |
| 6649 | Into the Woods | 12 | completed | 10279.0 | 10285.9 | 6.9 |
| 6650 | Scientific Method | 12 | completed | 10286.7 | 10552.6 | 265.9 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 10553.8 | 10577.5 | 23.7 |
| 6814 | Delayed Delivery | 12 | completed | 10597.4 | 10617.7 | 20.4 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 10637.6 | 10751.8 | 114.3 |
| 6652 | Planned Fallout | 12 | completed | 10752.7 | 10765.6 | 13.0 |
| 6806 | Quarantine Enforcement | 12 | completed | 10766.5 | 10948.5 | 182.0 |
| 6653 | The Antidote | 12 | completed | 10949.3 | 10993.5 | 44.2 |
| 6737 | An Act of Aggression | 12 | completed | 11013.9 | 11157.3 | 143.3 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 11158.1 | 11158.9 | 0.8 |
| 6612 | Sobering Up | 12 | completed | 11159.7 | 11169.6 | 9.9 |
| 6615 | Ravenok Menace | 12 | completed | 11170.4 | 11340.7 | 170.3 |
| 6613 | Locating the Crash Site | 12 | completed | 11341.5 | 11356.7 | 15.1 |
| 6617 | Identifying the Deceased | 12 | completed | 11357.5 | 11385.4 | 27.9 |
| 6644 | Copperworth Village | 12 | completed | 11386.2 | 11399.0 | 12.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 11399.7 | 11432.2 | 32.5 |
| 6734 | Knock Knock | 12 | completed | 11433.0 | 11457.9 | 24.9 |
| 6632 | Tall Tales | 12 | completed | 11458.7 | 11459.9 | 1.2 |
| 6636 | Ikthian Insights | 12 | completed | 11460.7 | 11489.5 | 28.7 |
| 6634 | Unidentified Flying Object | 12 | completed | 11490.3 | 11494.8 | 4.5 |
| 6635 | Dead End | 12 | completed | 11495.6 | 11663.6 | 168.0 |
| 6616 | Scaring the Scavengers | 12 | completed | 11664.9 | 11676.0 | 11.1 |
| 6037 | Firewalker SOS | 12 | completed | 11677.4 | 11700.5 | 23.1 |
| 6045 | Hunting the Mercenary | 12 | completed | 11701.3 | 11712.6 | 11.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 11713.4 | 11821.4 | 108.0 |
| 6047 | The Root of Treachery | 12 | completed | 11822.3 | 11826.3 | 4.0 |
| 6052 | Up in Flames | 12 | completed | 11827.4 | 11835.1 | 7.6 |
| 5924 | A Shocking Solution | 12 | completed | 11835.9 | 11964.3 | 128.4 |
| 5881 | Conservation Efforts | 12 | completed | 11965.1 | 11977.4 | 12.3 |
| 5911 | Lost Mammodin | 12 | completed | 11978.2 | 11983.8 | 5.7 |
| 5914 | Delivering the Bad News | 12 | completed | 11984.6 | 11999.5 | 14.9 |
| 5915 | Poacher Hunt | 12 | completed | 12000.3 | 12003.5 | 3.2 |
| 5921 | Hunters Become Hunted | 12 | completed | 12004.3 | 12176.8 | 172.5 |
| 5922 | What Must Be Done | 12 | completed | 12177.6 | 12200.7 | 23.1 |
| 3622 | A Grave Threat | 13 | completed | 12201.9 | 12202.9 | 1.0 |
| 5883 | Honor the Dead | 13 | completed | 12203.7 | 12209.4 | 5.6 |
| 5925 | A Meeting in Darkness | 13 | completed | 12210.2 | 12217.8 | 7.7 |
| 5926 | Righteous Fury | 13 | completed | 12218.7 | 12650.4 | 431.7 |
| 5927 | A Violent End | 13 | completed | 12651.2 | 12700.8 | 49.6 |
| 3655 | Collecting Bones | 13 | completed | 12720.9 | 12790.8 | 69.9 |
| 3651 | Stick It to Them! | 13 | completed | 12810.9 | 13069.1 | 258.2 |
| 5916 | Emergency Support | 13 | completed | 13070.1 | 13072.3 | 2.2 |
| 5917 | Getting the Band Back Together | 13 | completed | 13073.1 | 13078.8 | 5.7 |
| 5972 | Find Lady Zin | 13 | completed | 13079.6 | 13080.3 | 0.8 |
| 5918 | Eldan Decryption | 13 | completed | 13081.2 | 13087.7 | 6.5 |
| 5919 | Hostile Acquisitions | 13 | completed | 13088.5 | 13093.1 | 4.6 |
| 5920 | Unlocking the Gate | 13 | completed | 13094.0 | 13098.9 | 5.0 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5960 Skeech Incursion  | the objective didn't advance in three tries | activate [26640]; objective text: "Collapse $m(creature=26640)"; progress 4/5 after 3 attempts (0 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6912 Lost in Translation | the objective didn't advance in three tries | activate [33000]; objective text: "Find the fourth Bio-Mech Infosphere Data"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 5
- action_set_in_combat: 431
- action_set_updates: 4
- activations: 422
- amps_taken: 0
- bags_full: 340
- cast_refused_0xA7: 38
- cast_refused_0xF: 47
- casts: 7227
- client_packets_received: 341278
- combat_log_entries: 21502
- creatures_avoided: 2
- csi_answered: 72
- deaths: 20
- doors: 33
- equipped_upgrades: 3
- events_not_started: 1
- fight_notes: 35
- fight_seconds: 7424
- fight_secs_died: 136
- fight_secs_futile: 737
- fight_secs_killed: 6491
- fight_secs_timeout: 60
- fights_died: 6
- fights_futile: 28
- fights_killed: 386
- fights_timeout: 1
- fights_unfinished: 35
- group_quests_skipped: 9
- heals_cast: 111
- holdouts_ended: 3
- holocrypt_wakes: 10
- junk_deleted: 12
- kills: 386
- loot_granted: 769
- loot_offered: 771
- objective_attempts: 377
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 8
- quest_ability_casts: 58
- quests_completed: 187
- repairs: 6
- rest_heals: 707
- retreats: 8
- server_warnings_by_tag: {'Ability': 436, 'Terrain': 1}
- shields_cast: 253
- spells_started: 30194
- teleports: 62
- time_combat_s: 7646
- time_dialog_s: 119
- time_housekeeping_s: 74
- time_loot_s: 338
- time_overhead_s: 361
- time_pump_s: 12910
- time_recover_s: 3401
- time_side_s: 58
- time_stuck_s: 17
- time_travel_s: 382
- time_using_s: 719
- vacuums: 370
- xp_kill: 29166
- xp_kill_events: 418
- xp_other: 456
- xp_quest: 70530
- xp_rest_bonus: 0
- zone_changes: 350
