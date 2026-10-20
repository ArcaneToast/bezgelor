# Day one: esper (Dominion), strict mode, 2026-10-20

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `9aae214e` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 11529.2 s (budget 14400 s) |
| Quests | 181 completed of 190 attempted |
| Deaths | 22 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.5 |
| 4 | 250.5 |
| 5 | 1291.9 |
| 6 | 2031.7 |
| 7 | 2417.4 |
| 8 | 3081.5 |
| 9 | 3701.3 |
| 10 | 4619.0 |
| 11 | 5626.7 |
| 12 | 7061.9 |
| 13 | 8527.5 |
| 14 | 9952.4 |
| 15 | 11528.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.0 | 87.1 | 79.1 |
| 5856 | Find Artemis Zin | 3 | completed | 87.7 | 209.3 | 121.6 |
| 5857 | Eldan Insecurity | 3 | completed | 209.8 | 221.9 | 12.0 |
| 5867 | Rerouting Power | 3 | completed | 222.4 | 226.9 | 4.5 |
| 5868 | Enter the Station | 3 | completed | 227.5 | 233.1 | 5.7 |
| 6789 | Introduction to the Caretaker | 3 | completed | 233.7 | 234.2 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 235.4 | 236.1 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 236.8 | 237.4 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 238.1 | 238.7 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 239.7 | 240.2 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 241.1 | 250.3 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 251.8 | 252.4 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 253.5 | 343.5 | 90.0 |
| 5860 | Automated Repairs | 4 | completed | 344.1 | 368.9 | 24.8 |
| 5959 | The Key to Power | 4 | completed | 369.5 | 621.1 | 251.6 |
| 5861 | Unlocking Knowledge | 4 | completed | 621.6 | 622.2 | 0.6 |
| 5960 | Skeech Incursion  | 4 | accepted | 622.8 |  |  |
| 8826 | The Elder Cube | 4 | completed | 949.5 | 951.0 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 951.5 | 986.5 | 35.0 |
| 5864 | Unwelcome Guests | 5 | completed | 988.2 | 1291.9 | 303.7 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1292.7 | 1293.2 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1295.0 | 1323.4 | 28.4 |
| 6602 | First Impressions | 6 | completed | 1323.9 | 1612.7 | 288.8 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1613.3 | 1624.6 | 11.2 |
| 6603 | Lightreach Mission | 6 | completed | 1625.2 | 2032.3 | 407.0 |
| 6607 | Heightened Security | 6 | completed | 1625.9 | 1738.0 | 112.1 |
| 6608 | Building Up the Mission | 6 | completed | 1738.8 | 2028.1 | 289.3 |
| 6609 | Mysteries from the Lake | 6 | completed | 2029.0 | 2031.7 | 2.7 |
| 6604 | Vigilance | 6 | completed | 2032.9 | 2040.0 | 7.1 |
| 6605 | Against All Odds | 6 | completed | 2040.6 | 2044.5 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 2045.1 | 2048.4 | 3.3 |
| 6610 | Glitterfur Assistance | 6 | completed | 2049.4 | 2221.9 | 172.5 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2222.5 | 2230.5 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 2231.5 | 2234.0 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 2235.2 | 2236.4 | 1.2 |
| 3165 | Bloodrush | 6 | completed | 2237.0 | 2376.3 | 139.3 |
| 3167 | Scent of Blood | 6 | completed | 2376.9 | 2410.7 | 33.9 |
| 3170 | Blood for Blood | 6 | completed | 2411.3 | 2417.4 | 6.1 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2418.1 | 2424.8 | 6.6 |
| 3395 | A Skull Without a Home | 6 | completed | 2425.4 | 2426.0 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2426.6 | 2428.4 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2429.0 | 2430.8 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2431.7 | 2433.8 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2434.4 | 2435.9 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 2436.8 | 2438.9 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 2439.6 | 2441.4 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2442.1 | 2877.0 | 434.9 |
| 3297 | Eaten! | 7 | completed | 2877.6 | 2880.4 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 2881.0 | 2882.0 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2882.6 | 3066.5 | 183.9 |
| 3304 | Tamolo's Necromojo | 7 | completed | 3067.1 | 3081.5 | 14.4 |
| 5799 | The Staff and the Shaman | 7 | completed | 3082.1 | 3083.1 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 3084.1 | 3094.8 | 10.7 |
| 3179 | Totem Raider | 7 | completed | 3095.6 | 3103.8 | 8.2 |
| 6334 | Surface-to-Air | 7 | completed | 3104.9 | 3108.5 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 3109.6 | 3115.0 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 3117.6 | 3124.4 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 3125.0 | 3331.7 | 206.8 |
| 6594 | Hearts To Grow | 7 | completed | 3332.4 | 3339.2 | 6.8 |
| 6779 | No Refunds | 7 | completed | 3340.3 | 3342.9 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 3343.5 | 3348.9 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 3349.9 | 3350.5 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 3351.1 | 3357.5 | 6.4 |
| 6588 | Fair Trade | 7 | completed | 3358.1 | 3360.8 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 3361.8 | 3363.3 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 3363.9 | 3371.4 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 3372.0 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 3385.7 | 3386.3 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 3387.0 | 3404.1 | 17.1 |
| 6582 | Dangerous Highlands | 8 | completed | 3404.7 | 3671.6 | 266.9 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 3672.2 | 3690.3 | 18.1 |
| 6581 | Better Than This | 8 | completed | 3690.9 | 3701.3 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 3702.4 | 3703.0 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 3704.2 | 3706.3 | 2.1 |
| 3369 | Clanlord Makaza | 8 | completed | 3706.9 | 3707.5 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 3708.1 | 3709.2 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 3709.8 | 3815.8 | 106.0 |
| 5607 | Capture the Mercenary | 8 | completed | 3816.4 | 3820.7 | 4.3 |
| 5608 | What's Mine is Mine | 8 | completed | 3821.3 | 3901.2 | 79.9 |
| 3163 | A Captive Audience | 8 | completed | 3901.8 | 3904.5 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3905.1 | 3905.9 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3906.8 | 3910.0 | 3.3 |
| 3160 | Cornered Prey | 8 | completed | 3910.7 | 3922.8 | 12.2 |
| 3507 | Chua Troubles | 9 | completed | 3923.5 | 3924.7 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 3925.3 | 3926.2 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 3926.8 | 4154.8 | 228.0 |
| 5758 | Mitey Infestation | 9 | completed | 4155.5 | 4411.8 | 256.4 |
| 5752 | Breaking Eggs | 9 | completed | 4412.4 | 4420.4 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 4421.0 | 4631.8 | 210.8 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 4632.4 | 4649.2 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 4649.9 | 4653.2 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 4653.8 | 4870.8 | 217.0 |
| 5694 | Fragments of the Past | 9 | accepted | 4872.3 |  |  |
| 5625 | Small Modifications | 9 | completed | 4876.2 | 5009.0 | 132.9 |
| 5626 | The Carnivorizor | 9 | completed | 5009.7 | 5070.6 | 60.9 |
| 5627 | Rogue Razortails | 9 | completed | 5090.2 | 5132.6 | 42.4 |
| 5628 | Huge Success! | 9 | completed | 5152.2 | 5248.1 | 96.0 |
| 7016 |  | 9 | completed | 5249.3 | 5250.4 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 5251.7 | 5256.5 | 4.8 |
| 6887 | Out For Lunch | 9 | completed | 5257.1 | 5265.8 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 5266.5 | 5626.7 | 360.3 |
| 6891 | Bug Zapper | 9 | completed | 5627.5 | 5631.1 | 3.6 |
| 6892 | Pincer Business | 9 | completed | 5631.8 | 5634.7 | 2.9 |
| 6889 | Better, Faster, Stronger | 9 | completed | 5635.5 | 5640.3 | 4.8 |
| 6597 | Raving Ravenok | 9 | completed | 5641.2 | 5651.1 | 9.9 |
| 6598 | A Bad Snog | 9 | completed | 5652.1 | 6040.1 | 387.9 |
| 6893 | Egg-Septional Coordination | 9 | completed | 6041.2 | 6051.5 | 10.3 |
| 6908 | Exciting Discoveries | 10 | completed | 6052.6 | 6053.8 | 1.2 |
| 6910 | The Datacube Tells All | 10 | completed | 6054.6 | 6179.9 | 125.3 |
| 6911 | Creepy Origins | 10 | completed | 6180.7 | 6188.7 | 8.1 |
| 6912 | Lost in Translation | 10 | accepted | 6189.5 |  |  |
| 6916 | Ultrasonic Barriers | 10 | completed | 6269.2 | 6300.8 | 31.6 |
| 6914 | Security Protocol | 10 | completed | 6320.6 | 6561.2 | 240.6 |
| 6915 | Antiquities Below the Soil | 10 | completed | 6562.2 | 6574.9 | 12.7 |
| 6917 | Power It Up | 10 | completed | 6575.7 | 6585.7 | 10.0 |
| 6918 | Unnatural Selection | 10 | completed | 6587.5 | 6915.7 | 328.2 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 6917.0 | 6917.8 | 0.7 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 6919.1 | 6920.8 | 1.6 |
| 5510 | Diplomatic Preparations | 10 | completed | 6921.5 | 7061.9 | 140.4 |
| 5511 | Hostile Negotiations | 10 | completed | 7062.7 | 7066.9 | 4.2 |
| 5512 | Rescue the Emissaries | 10 | completed | 7067.7 | 7068.7 | 1.0 |
| 5517 | Autarka's Response | 10 | completed | 7069.4 | 7369.8 | 300.4 |
| 5519 | Picking up the Pieces  | 10 | completed | 7370.6 | 7376.8 | 6.2 |
| 5513 | Challenge the Strongest | 10 | completed | 7377.8 | 7566.0 | 188.1 |
| 5514 | Innovative Methods | 10 | completed | 7566.7 | 7597.5 | 30.8 |
| 5515 | Secrets of the Falkrin | 10 | completed | 7598.3 | 7631.9 | 33.6 |
| 5632 | Cause and Defect | 10 | completed | 7633.0 | 7642.5 | 9.5 |
| 5688 | Zamm in a Jam | 10 | completed | 7643.6 | 7935.6 | 292.0 |
| 3509 | An Aurin Infestation | 11 | completed | 7936.4 | 8002.3 | 65.9 |
| 5633 | Into the Wild | 11 | completed | 8003.1 | 8010.5 | 7.4 |
| 5634 | Wildwood Terraformer | 11 | accepted | 8011.3 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 8083.6 | 8164.3 | 80.7 |
| 5521 | Primal Air Energies | 11 | completed | 8165.5 | 8172.5 | 7.0 |
| 5520 | Demoralize Them | 11 | completed | 8173.3 | 8212.2 | 38.9 |
| 3645 |  | 11 | accepted | 8232.6 |  |  |
| 7047 | Mine Control | 11 | completed | 8272.1 | 8324.5 | 52.4 |
| 7031 | Augmentations for Analysis | 11 | completed | 8344.8 | 8372.3 | 27.4 |
| 6885 | Language of the Gods | 11 | completed | 8373.3 | 8386.3 | 13.0 |
| 6878 | Deciphering the Unknown | 11 | completed | 8387.4 | 8429.4 | 42.0 |
| 6879 | Blackout | 11 | completed | 8430.2 | 8527.5 | 97.3 |
| 6884 | Keep Them Separated | 11 | completed | 8548.6 | 8863.9 | 315.2 |
| 6880 | Fade from Black | 11 | completed | 8864.9 | 8911.8 | 46.9 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 8912.6 | 8966.6 | 54.0 |
| 6882 | Blinding Light | 11 | accepted | 8967.4 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 9008.4 | 9034.5 | 26.1 |
| 6648 | A Vigilant Defense | 12 | completed | 9035.6 | 9039.8 | 4.1 |
| 6649 | Into the Woods | 12 | completed | 9040.6 | 9047.5 | 6.9 |
| 6650 | Scientific Method | 12 | completed | 9048.3 | 9240.2 | 191.9 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 9241.3 | 9264.9 | 23.6 |
| 6814 | Delayed Delivery | 12 | completed | 9284.8 | 9305.1 | 20.4 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 9324.9 | 9413.8 | 88.9 |
| 6652 | Planned Fallout | 12 | completed | 9414.6 | 9427.6 | 13.0 |
| 6806 | Quarantine Enforcement | 12 | completed | 9428.4 | 9581.2 | 152.9 |
| 6653 | The Antidote | 12 | completed | 9582.0 | 9602.0 | 20.0 |
| 6737 | An Act of Aggression | 12 | completed | 9603.2 | 9701.6 | 98.3 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 9702.4 | 9703.1 | 0.8 |
| 6612 | Sobering Up | 12 | completed | 9703.9 | 9713.8 | 9.8 |
| 6615 | Ravenok Menace | 12 | completed | 9714.6 | 9860.5 | 145.9 |
| 6613 | Locating the Crash Site | 12 | completed | 9861.3 | 9876.6 | 15.3 |
| 6617 | Identifying the Deceased | 12 | completed | 9877.4 | 9905.4 | 27.9 |
| 6644 | Copperworth Village | 12 | completed | 9906.2 | 9919.0 | 12.8 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 9919.8 | 9952.4 | 32.5 |
| 6734 | Knock Knock | 12 | completed | 9953.2 | 9974.2 | 20.9 |
| 6632 | Tall Tales | 12 | completed | 9975.0 | 9976.2 | 1.2 |
| 6636 | Ikthian Insights | 12 | completed | 9977.0 | 10011.7 | 34.7 |
| 6634 | Unidentified Flying Object | 12 | completed | 10012.5 | 10017.0 | 4.5 |
| 6635 | Dead End | 12 | completed | 10017.8 | 10288.2 | 270.4 |
| 6616 | Scaring the Scavengers | 12 | completed | 10289.5 | 10302.0 | 12.5 |
| 6037 | Firewalker SOS | 12 | completed | 10303.4 | 10326.6 | 23.2 |
| 6045 | Hunting the Mercenary | 12 | completed | 10327.4 | 10338.8 | 11.4 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 10339.6 | 10423.4 | 83.8 |
| 6047 | The Root of Treachery | 12 | completed | 10424.3 | 10428.4 | 4.0 |
| 6052 | Up in Flames | 12 | completed | 10429.6 | 10437.3 | 7.7 |
| 5924 | A Shocking Solution | 12 | completed | 10438.1 | 10559.8 | 121.6 |
| 5881 | Conservation Efforts | 12 | completed | 10560.6 | 10573.0 | 12.4 |
| 5911 | Lost Mammodin | 12 | completed | 10573.8 | 10579.5 | 5.7 |
| 5914 | Delivering the Bad News | 12 | completed | 10580.3 | 10595.3 | 15.0 |
| 5915 | Poacher Hunt | 12 | completed | 10596.1 | 10599.3 | 3.2 |
| 5921 | Hunters Become Hunted | 12 | completed | 10600.1 | 10745.4 | 145.3 |
| 5922 | What Must Be Done | 12 | completed | 10746.3 | 10768.8 | 22.6 |
| 3622 | A Grave Threat | 13 | completed | 10770.0 | 10771.0 | 1.0 |
| 5883 | Honor the Dead | 13 | completed | 10771.8 | 10777.4 | 5.6 |
| 5925 | A Meeting in Darkness | 13 | completed | 10778.2 | 10785.9 | 7.7 |
| 5926 | Righteous Fury | 13 | completed | 10786.7 | 11116.4 | 329.7 |
| 5927 | A Violent End | 13 | completed | 11117.2 | 11151.7 | 34.5 |
| 3655 | Collecting Bones | 13 | completed | 11152.8 | 11165.6 | 12.8 |
| 3651 | Stick It to Them! | 13 | accepted | 11166.6 |  |  |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 11324.6 | 11326.8 | 2.3 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 11327.8 | 11331.6 | 3.9 |
| 5988 | Swallowed Supplies | 13 | accepted | 11332.9 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5960 Skeech Incursion  | the objective didn't advance in three tries | activate [26640]; objective text: "Collapse $m(creature=26640)"; progress 3/5 after 3 attempts (0 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6912 Lost in Translation | the objective didn't advance in three tries | activate [33000]; objective text: "Find the fourth Bio-Mech Infosphere Data"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [24540]; objective text: "Recover Eldan Power Crystals from $m(Creature=24540)"; progress 0/3 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 3/9 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |

## Counters

- action_set_dead_retry: 7
- action_set_in_combat: 358
- action_set_updates: 5
- activations: 414
- amps_taken: 7
- bags_full: 346
- cast_refused_0x33: 436
- cast_refused_0xB6: 542
- cast_refused_0xD: 15
- cast_refused_0xF: 9
- casts: 6644
- client_packets_received: 245620
- combat_log_entries: 8606
- creatures_avoided: 1
- csi_answered: 70
- deaths: 22
- doors: 33
- equipped_upgrades: 1
- events_not_started: 1
- fight_notes: 23
- fight_seconds: 6305
- fight_secs_died: 42
- fight_secs_futile: 185
- fight_secs_killed: 5778
- fight_secs_timeout: 300
- fights_died: 3
- fights_futile: 15
- fights_killed: 392
- fights_timeout: 5
- fights_unfinished: 23
- group_quests_skipped: 9
- heals_cast: 372
- holdouts_ended: 3
- holocrypt_wakes: 8
- junk_deleted: 11
- kills: 392
- loot_granted: 778
- loot_offered: 781
- objective_attempts: 365
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 7
- quest_ability_casts: 49
- quests_completed: 181
- repairs: 4
- rest_heals: 489
- retreats: 6
- server_warnings_by_tag: {'Ability': 365, 'Terrain': 1}
- shields_cast: 106
- spells_started: 14329
- teleports: 66
- time_combat_s: 6499
- time_dialog_s: 116
- time_housekeeping_s: 62
- time_loot_s: 344
- time_overhead_s: 385
- time_pump_s: 11358
- time_recover_s: 2999
- time_side_s: 45
- time_stuck_s: 93
- time_travel_s: 374
- time_using_s: 706
- vacuums: 376
- xp_kill: 31783
- xp_kill_events: 408
- xp_other: 456
- xp_quest: 68515
- xp_rest_bonus: 0
- zone_changes: 339
