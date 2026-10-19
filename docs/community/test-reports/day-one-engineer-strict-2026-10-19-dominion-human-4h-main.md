# Day one: engineer (Dominion), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `cfbf50ec` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 9207.1 s (budget 14400 s) |
| Quests | 183 completed of 196 attempted |
| Deaths | 14 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.9 |
| 4 | 157.0 |
| 5 | 835.0 |
| 6 | 1476.7 |
| 7 | 1674.0 |
| 8 | 1999.1 |
| 9 | 2410.6 |
| 10 | 3407.9 |
| 11 | 4330.7 |
| 12 | 5209.3 |
| 13 | 6639.7 |
| 14 | 8020.9 |
| 15 | 9206.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.7 | 55.5 | 46.9 |
| 5856 | Find Artemis Zin | 3 | completed | 56.1 | 115.7 | 59.6 |
| 5857 | Eldan Insecurity | 3 | completed | 116.5 | 128.4 | 11.9 |
| 5867 | Rerouting Power | 3 | completed | 129.0 | 133.4 | 4.4 |
| 5868 | Enter the Station | 3 | completed | 134.0 | 139.6 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 140.2 | 140.7 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 141.9 | 142.6 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 143.2 | 143.9 | 0.6 |
| 8963 | Eldan Transmitter  | 3 | completed | 144.6 | 145.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 146.1 | 146.7 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 147.5 | 156.9 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 158.3 | 158.9 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 160.1 | 209.3 | 49.3 |
| 5860 | Automated Repairs | 4 | completed | 209.9 | 234.6 | 24.7 |
| 5959 | The Key to Power | 4 | completed | 235.2 | 379.6 | 144.4 |
| 5861 | Unlocking Knowledge | 4 | completed | 380.3 | 380.8 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 381.4 | 658.8 | 277.4 |
| 8826 | The Elder Cube | 4 | completed | 659.6 | 661.0 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 661.5 | 695.5 | 33.9 |
| 5864 | Unwelcome Guests | 5 | completed | 716.1 | 835.7 | 119.6 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 836.5 | 837.1 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 838.8 | 862.7 | 23.9 |
| 6602 | First Impressions | 6 | completed | 863.4 | 1256.2 | 392.8 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1256.8 | 1268.0 | 11.2 |
| 6603 | Lightreach Mission | 6 | completed | 1268.6 | 1481.7 | 213.1 |
| 6607 | Heightened Security | 6 | completed | 1269.3 | 1331.5 | 62.3 |
| 6608 | Building Up the Mission | 6 | completed | 1332.3 | 1477.6 | 145.3 |
| 6609 | Mysteries from the Lake | 6 | completed | 1478.5 | 1481.1 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1482.3 | 1489.4 | 7.0 |
| 6605 | Against All Odds | 6 | completed | 1489.9 | 1493.9 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1494.5 | 1497.8 | 3.2 |
| 6610 | Glitterfur Assistance | 6 | completed | 1498.8 | 1594.5 | 95.7 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1595.1 | 1603.1 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 1604.1 | 1606.5 | 2.4 |
| 9453 | Venture into Deradune! | 6 | completed | 1607.7 | 1609.0 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 1609.6 | 1674.0 | 64.3 |
| 3167 | Scent of Blood | 6 | completed | 1674.7 | 1699.1 | 24.4 |
| 3170 | Blood for Blood | 6 | completed | 1699.7 | 1705.3 | 5.5 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1705.9 | 1712.2 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 1712.8 | 1713.4 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1714.0 | 1715.8 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1716.4 | 1718.2 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1719.0 | 1721.1 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1721.8 | 1723.2 | 1.5 |
| 3295 | Survival of the Fittest | 6 | completed | 1724.1 | 1726.3 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1727.0 | 1728.8 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1729.4 | 1865.5 | 136.1 |
| 3297 | Eaten! | 7 | completed | 1866.1 | 1868.9 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 1869.5 | 1870.5 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 1871.1 | 1984.9 | 113.8 |
| 3304 | Tamolo's Necromojo | 7 | completed | 1985.5 | 2000.2 | 14.7 |
| 5799 | The Staff and the Shaman | 7 | completed | 2000.8 | 2001.8 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2002.8 | 2013.3 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 2014.2 | 2022.6 | 8.5 |
| 6334 | Surface-to-Air | 7 | completed | 2023.7 | 2027.3 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 2028.4 | 2033.8 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 2036.4 | 2043.2 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2043.8 | 2114.6 | 70.9 |
| 6594 | Hearts To Grow | 7 | completed | 2115.3 | 2122.0 | 6.8 |
| 6779 | No Refunds | 7 | completed | 2123.0 | 2125.6 | 2.5 |
| 6601 | Veggie Launcher | 7 | completed | 2126.2 | 2131.5 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2132.5 | 2133.1 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2133.7 | 2140.0 | 6.3 |
| 6588 | Fair Trade | 7 | completed | 2140.6 | 2143.3 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 2144.4 | 2145.8 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2146.4 | 2154.0 | 7.6 |
| 6591 | The Face of Justice | 7 | accepted | 2154.6 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2168.3 | 2168.8 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2169.5 | 2189.1 | 19.6 |
| 6582 | Dangerous Highlands | 8 | completed | 2189.7 | 2410.6 | 220.9 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2411.4 | 2442.2 | 30.9 |
| 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | accepted | 2442.8 |  |  |
| 6581 | Better Than This | 8 | completed | 2635.0 | 2645.4 | 10.4 |
| 6599 | Shrine of the Masters | 8 | completed | 2647.2 | 2647.8 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2649.0 | 2651.0 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 2651.6 | 2652.2 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2652.8 | 2653.9 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2654.5 | 2765.0 | 110.5 |
| 5607 | Capture the Mercenary | 8 | completed | 2765.6 | 2769.9 | 4.3 |
| 5608 | What's Mine is Mine | 8 | completed | 2770.5 | 2842.0 | 71.5 |
| 3163 | A Captive Audience | 8 | completed | 2842.6 | 2845.3 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 2845.9 | 2846.7 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 2847.5 | 2850.9 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 2851.5 | 2863.6 | 12.1 |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | accepted | 2864.7 |  |  |
| 3507 | Chua Troubles | 9 | completed | 2963.5 | 2964.6 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 2965.3 | 2966.2 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 2966.8 | 3155.6 | 188.9 |
| 5758 | Mitey Infestation | 9 | completed | 3156.3 | 3399.4 | 243.1 |
| 5752 | Breaking Eggs | 9 | completed | 3400.0 | 3407.9 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 3408.7 | 3573.0 | 164.3 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3573.7 | 3590.4 | 16.7 |
| 5693 | Into the Lab Below | 9 | completed | 3591.1 | 3594.4 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3595.0 | 3776.0 | 181.0 |
| 5694 | Fragments of the Past | 9 | accepted | 3777.5 |  |  |
| 5625 | Small Modifications | 9 | completed | 3787.4 | 3899.4 | 112.1 |
| 5626 | The Carnivorizor | 9 | completed | 3900.1 | 3930.7 | 30.7 |
| 5627 | Rogue Razortails | 9 | completed | 3931.4 | 3935.6 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 3936.2 | 3957.0 | 20.8 |
| 7016 |  | 9 | completed | 3958.2 | 3959.4 | 1.2 |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | accepted | 3960.6 |  |  |
| 6598 | A Bad Snog | 9 | completed | 4001.8 | 4330.7 | 328.9 |
| 6887 | Out For Lunch | 9 | completed | 4331.5 | 4340.1 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 4340.7 | 4618.2 | 277.5 |
| 6891 | Bug Zapper | 9 | completed | 4618.8 | 4621.9 | 3.1 |
| 6892 | Pincer Business | 9 | completed | 4622.5 | 4625.0 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4625.6 | 4629.9 | 4.2 |
| 6894 | All Hail the Queen [GROUP 2+] | 9 | completed | 4630.5 | 4794.0 | 163.5 |
| 6597 | Raving Ravenok | 9 | completed | 4811.9 | 4821.1 | 9.3 |
| 6890 | Lost In The Woods | 9 | completed | 4822.0 | 4826.9 | 4.9 |
| 6893 | Egg-Septional Coordination | 9 | completed | 4827.8 | 4837.8 | 10.0 |
| 6908 | Exciting Discoveries | 10 | completed | 4838.8 | 4839.8 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 4840.4 | 5017.4 | 177.0 |
| 6911 | Creepy Origins | 10 | completed | 5018.0 | 5025.5 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 5026.2 | 5056.0 | 29.8 |
| 6913 | Seeing is Believing | 10 | completed | 5056.6 | 5086.4 | 29.8 |
| 6916 | Ultrasonic Barriers | 10 | completed | 5087.0 | 5099.3 | 12.3 |
| 6914 | Security Protocol | 10 | completed | 5100.0 | 5209.3 | 109.3 |
| 6915 | Antiquities Below the Soil | 10 | completed | 5210.3 | 5222.6 | 12.3 |
| 6917 | Power It Up | 10 | completed | 5223.2 | 5232.9 | 9.7 |
| 6918 | Unnatural Selection | 10 | completed | 5234.6 | 5496.7 | 262.2 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 5497.9 | 5498.5 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 5499.8 | 5501.1 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 5501.7 | 5597.4 | 95.7 |
| 5511 | Hostile Negotiations | 10 | completed | 5598.0 | 5601.6 | 3.6 |
| 5512 | Rescue the Emissaries | 10 | completed | 5602.3 | 5603.1 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 5603.7 | 5821.0 | 217.3 |
| 5519 | Picking up the Pieces  | 10 | completed | 5821.6 | 5827.1 | 5.4 |
| 5513 | Challenge the Strongest | 10 | completed | 5828.0 | 5907.1 | 79.1 |
| 5514 | Innovative Methods | 10 | completed | 5907.8 | 5938.1 | 30.3 |
| 5515 | Secrets of the Falkrin | 10 | completed | 5938.7 | 5962.0 | 23.3 |
| 5632 | Cause and Defect | 10 | accepted | 5962.9 |  |  |
| 5765 | WANTED: The Hillscourge Horror [GROUP 2+] | 10 | accepted | 5996.6 |  |  |
| 5688 | Zamm in a Jam | 10 | completed | 6193.0 | 6440.7 | 247.7 |
| 3509 | An Aurin Infestation | 11 | completed | 6441.3 | 6514.5 | 73.2 |
| 5633 | Into the Wild | 11 | completed | 6515.1 | 6522.0 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | completed | 6522.6 | 6534.3 | 11.7 |
| 5650 | The Guardian of the Grove | 11 | completed | 6535.2 | 6631.9 | 96.7 |
| 5521 | Primal Air Energies | 11 | completed | 6633.0 | 6639.7 | 6.7 |
| 5520 | Demoralize Them | 11 | accepted | 6640.5 |  |  |
| 3645 |  | 11 | accepted | 6687.4 |  |  |
| 7047 | Mine Control | 11 | completed | 6688.6 | 6702.9 | 14.3 |
| 7031 | Augmentations for Analysis | 11 | completed | 6703.9 | 6711.8 | 8.0 |
| 6885 | Language of the Gods | 11 | completed | 6712.8 | 6724.7 | 11.8 |
| 6878 | Deciphering the Unknown | 11 | completed | 6725.5 | 6728.9 | 3.3 |
| 6879 | Blackout | 11 | completed | 6729.5 | 6750.0 | 20.5 |
| 6884 | Keep Them Separated | 11 | completed | 6750.6 | 6996.5 | 245.9 |
| 6880 | Fade from Black | 11 | completed | 6997.4 | 7037.2 | 39.8 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 7037.8 | 7082.8 | 45.0 |
| 6882 | Blinding Light | 11 | accepted | 7083.4 |  |  |
| 8832 | WANTED: Larallen Sentinel [GROUP 2+] | 11 | accepted | 7109.9 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 7311.7 | 7407.7 | 96.0 |
| 6648 | A Vigilant Defense | 12 | completed | 7427.8 | 7431.2 | 3.4 |
| 6649 | Into the Woods | 12 | completed | 7431.8 | 7437.9 | 6.1 |
| 6650 | Scientific Method | 12 | completed | 7438.5 | 7580.7 | 142.1 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 7581.6 | 7585.9 | 4.3 |
| 6814 | Delayed Delivery | 12 | completed | 7586.5 | 7587.7 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 7588.3 | 7629.0 | 40.6 |
| 6652 | Planned Fallout | 12 | completed | 7629.6 | 7641.9 | 12.4 |
| 6806 | Quarantine Enforcement | 12 | completed | 7642.6 | 7767.5 | 124.9 |
| 6653 | The Antidote | 12 | completed | 7768.1 | 7784.2 | 16.1 |
| 6737 | An Act of Aggression | 12 | completed | 7785.3 | 7897.4 | 112.1 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 7898.0 | 7898.6 | 0.6 |
| 6612 | Sobering Up | 12 | completed | 7899.3 | 7908.1 | 8.9 |
| 6615 | Ravenok Menace | 12 | completed | 7908.7 | 8022.0 | 113.3 |
| 6613 | Locating the Crash Site | 12 | completed | 8022.6 | 8036.7 | 14.1 |
| 6617 | Identifying the Deceased | 12 | completed | 8037.3 | 8064.9 | 27.5 |
| 6644 | Copperworth Village | 12 | completed | 8065.5 | 8077.1 | 11.6 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 8077.8 | 8109.9 | 32.1 |
| 6734 | Knock Knock | 12 | completed | 8110.5 | 8127.9 | 17.4 |
| 6632 | Tall Tales | 12 | completed | 8128.5 | 8129.6 | 1.0 |
| 6636 | Ikthian Insights | 12 | completed | 8130.2 | 8151.3 | 21.1 |
| 6634 | Unidentified Flying Object | 12 | completed | 8152.0 | 8155.9 | 4.0 |
| 6635 | Dead End | 12 | completed | 8156.6 | 8306.7 | 150.1 |
| 6616 | Scaring the Scavengers | 12 | completed | 8307.8 | 8319.9 | 12.1 |
| 6037 | Firewalker SOS | 12 | completed | 8321.1 | 8343.7 | 22.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 8344.4 | 8355.0 | 10.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 8355.6 | 8429.8 | 74.2 |
| 6047 | The Root of Treachery | 12 | completed | 8430.5 | 8434.0 | 3.5 |
| 6052 | Up in Flames | 12 | completed | 8435.0 | 8442.4 | 7.3 |
| 5924 | A Shocking Solution | 12 | completed | 8443.2 | 8541.0 | 97.9 |
| 5881 | Conservation Efforts | 12 | completed | 8541.7 | 8553.3 | 11.7 |
| 5911 | Lost Mammodin | 12 | completed | 8554.0 | 8559.2 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 8559.8 | 8573.7 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 8574.4 | 8577.2 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 8577.9 | 8702.7 | 124.8 |
| 5922 | What Must Be Done | 12 | completed | 8703.3 | 8716.9 | 13.6 |
| 5937 | WANTED: Razorhorn [GROUP 2+]  | 12 | accepted | 8717.5 |  |  |
| 3622 | A Grave Threat | 13 | completed | 8901.1 | 8902.0 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 8902.7 | 8907.9 | 5.2 |
| 5925 | A Meeting in Darkness | 13 | completed | 8908.6 | 8915.7 | 7.1 |
| 5926 | Righteous Fury | 13 | completed | 8916.4 | 9150.0 | 233.6 |
| 5927 | A Violent End | 13 | completed | 9150.7 | 9177.1 | 26.4 |
| 3655 | Collecting Bones | 13 | completed | 9178.0 | 9190.2 | 12.2 |
| 3651 | Stick It to Them! | 13 | accepted | 9191.1 |  |  |
| 5916 | Emergency Support | 13 | completed | 9204.8 | 9206.6 | 1.8 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 8830 WANTED: Unbound Hydroguard [GROUP 2+] | the objective didn't advance in three tries | kill [47026]; objective text: "Kill the $(creature=47026)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5474 WANTED: Chompy the Devourer [GROUP 2+] | the objective didn't advance in three tries | activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 6794 The Sunken Temple [GROUP 2+] | the objective didn't advance in three tries | activate []; objective text: nil; progress 0/9 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6794 The Sunken Temple [GROUP 2+] | the objective didn't advance in three tries | location [{22, {-2649.158936, -858.141602, -3147.411133}}]; objective text: "Return to the main room"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5632 Cause and Defect | the objective didn't advance in three tries | activate [25080, 33098, 33099, 33100, 33101]; objective text: "Collect test data from $m(creature=25080)"; progress 4/5 after 3 attempts (6 s last) |  |
| objective_stuck | 1 | 5765 WANTED: The Hillscourge Horror [GROUP 2+] | the objective didn't advance in three tries | kill [25302]; objective text: "Kill the $(creature=25302)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5520 Demoralize Them | the objective didn't advance in three tries | activate [24006]; objective text: "Destroy $m(creature=24006)"; progress 3/5 after 3 attempts (11 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 8832 WANTED: Larallen Sentinel [GROUP 2+] | the objective didn't advance in three tries | kill [47027]; objective text: "Kill the $(creature=47027)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5937 WANTED: Razorhorn [GROUP 2+]  | the objective didn't advance in three tries | kill [26099]; objective text: "Kill $(creature=26099)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 1/9 after 3 attempts (3 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |

## Counters

- action_set_in_combat: 5
- action_set_updates: 9
- activations: 463
- amps_taken: 11
- bags_full: 339
- cast_refused_0x33: 41
- cast_refused_0xD: 224
- cast_refused_0xF: 10
- casts: 4633
- client_packets_received: 342227
- combat_log_entries: 16080
- creatures_avoided: 4
- csi_answered: 79
- deaths: 14
- doors: 35
- equipped_upgrades: 6
- events_not_started: 1
- fight_notes: 13
- fight_seconds: 5303
- fight_secs_died: 486
- fight_secs_futile: 10
- fight_secs_killed: 4747
- fight_secs_timeout: 60
- fights_died: 11
- fights_futile: 1
- fights_killed: 415
- fights_timeout: 1
- fights_unfinished: 13
- holdouts_ended: 3
- holocrypt_wakes: 12
- junk_deleted: 13
- kills: 415
- loot_granted: 798
- loot_offered: 814
- objective_attempts: 399
- path_missions_completed: 1
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 8
- quest_abilities_removed: 7
- quest_ability_casts: 21
- quests_completed: 183
- repairs: 4
- retreats: 14
- server_warnings_by_tag: {'Ability': 5, 'Terrain': 1}
- spells_started: 19130
- teleports: 77
- time_combat_s: 5490
- time_dialog_s: 119
- time_housekeeping_s: 8
- time_loot_s: 368
- time_overhead_s: 166
- time_pump_s: 9039
- time_recover_s: 1762
- time_side_s: 50
- time_stuck_s: 800
- time_travel_s: 429
- time_using_s: 816
- vacuums: 400
- xp_kill: 30867
- xp_kill_events: 429
- xp_other: 456
- xp_quest: 68851
- xp_rest_bonus: 0
- zone_changes: 388
