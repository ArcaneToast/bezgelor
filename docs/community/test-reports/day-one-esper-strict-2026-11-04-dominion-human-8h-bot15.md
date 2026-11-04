# Day one: esper (Dominion), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2380b183` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 25328.7 s (budget 28800 s) |
| Quests | 182 completed of 185 attempted |
| Deaths | 34 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.3 |
| 4 | 697.7 |
| 5 | 3822.3 |
| 6 | 5728.2 |
| 7 | 6609.7 |
| 8 | 8415.4 |
| 9 | 10359.4 |
| 10 | 12839.6 |
| 11 | 14429.5 |
| 12 | 16642.1 |
| 13 | 19391.5 |
| 14 | 22485.4 |
| 15 | 25328.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10089 | The Exploration Society | 3 | completed | 8.7 | 9.2 | 0.6 |
| 10087 | The Dominion Legions | 3 | completed | 10.0 | 10.6 | 0.6 |
| 10090 | The Settlement Authority | 3 | completed | 11.3 | 11.8 | 0.6 |
| 10088 | The Royal Collegium | 3 | completed | 12.5 | 13.1 | 0.6 |
| 6780 | Lighting the Way | 3 | completed | 14.8 | 187.3 | 172.5 |
| 5856 | Find Artemis Zin | 3 | completed | 187.9 | 393.9 | 206.0 |
| 5857 | Eldan Insecurity | 3 | completed | 394.6 | 498.8 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 499.4 | 639.9 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 640.5 | 697.7 | 57.2 |
| 6789 | Introduction to the Caretaker | 3 | completed | 698.4 | 699.8 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 700.9 | 731.7 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 757.9 | 782.9 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 819.0 | 819.5 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 867.0 | 867.6 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 885.1 | 987.9 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 989.2 | 989.8 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 990.9 | 1736.8 | 745.8 |
| 5860 | Automated Repairs | 4 | completed | 1737.5 | 1888.2 | 150.7 |
| 5959 | The Key to Power | 4 | completed | 1888.8 | 2159.3 | 270.5 |
| 5861 | Unlocking Knowledge | 4 | completed | 2159.9 | 2160.7 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 2161.3 | 2162.9 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 2164.0 | 2698.8 | 534.8 |
| 5865 | Lost in the Fog | 5 | accepted | 2699.8 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 3497.6 | 3822.3 | 324.7 |
| 9165 | The Amenities of Lightreach | 5 | completed | 4937.6 | 5089.9 | 152.3 |
| 6602 | First Impressions | 6 | completed | 5098.1 | 5117.3 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 5117.9 | 5723.8 | 605.9 |
| 6607 | Heightened Security | 6 | completed | 5132.5 | 5309.2 | 176.7 |
| 6608 | Building Up the Mission | 6 | completed | 5320.8 | 5654.7 | 333.9 |
| 6609 | Mysteries from the Lake | 6 | completed | 5667.2 | 5713.5 | 46.3 |
| 6604 | Vigilance | 6 | completed | 5728.9 | 5817.3 | 88.4 |
| 6605 | Against All Odds | 6 | completed | 5818.1 | 5928.2 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 5943.0 | 6053.3 | 110.3 |
| 9874 | Expedition: Lost in the Ring | 6 | completed | 6096.7 | 6118.1 | 21.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6118.7 | 6121.4 | 2.7 |
| 10073 | Support Training: Healing | 6 | completed | 6125.0 | 6239.6 | 114.6 |
| 3395 | A Skull Without a Home | 6 | completed | 6243.6 | 6262.7 | 19.0 |
| 3320 | The Bloodfeast | 6 | completed | 6263.4 | 6268.5 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 6275.7 | 6283.6 | 7.9 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 6290.7 | 6348.7 | 58.0 |
| 3165 | Bloodrush | 6 | completed | 6354.2 | 6568.0 | 213.7 |
| 6489 | Sanguine Sanctity | 6 | completed | 6590.1 | 6605.7 | 15.6 |
| 5420 | Fights of Passage | 6 | completed | 6606.4 | 6609.4 | 3.0 |
| 3295 | Survival of the Fittest | 6 | completed | 6624.3 | 6669.5 | 45.2 |
| 3167 | Scent of Blood | 6 | completed | 6686.5 | 6806.5 | 120.0 |
| 3170 | Blood for Blood | 6 | completed | 6807.1 | 6838.2 | 31.1 |
| 5600 | The Watchers of Deradune | 6 | completed | 6865.1 | 6890.3 | 25.2 |
| 3177 | Garr Wrestler | 6 | completed | 6918.8 | 7211.8 | 293.0 |
| 6785 | Boon of Hydris | 6 | completed | 7502.9 | 7524.9 | 22.0 |
| 6610 | Glitterfur Assistance | 6 | completed | 7526.3 | 7778.9 | 252.6 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 7798.6 | 7859.6 | 61.0 |
| 6779 | No Refunds | 7 | completed | 7862.9 | 7877.3 | 14.4 |
| 6601 | Veggie Launcher | 7 | completed | 7877.9 | 7923.4 | 45.4 |
| 6807 | Before the Storm | 7 | completed | 7974.1 | 7986.5 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 7987.2 | 8415.1 | 427.9 |
| 6592 | Mouths To Feed  | 7 | completed | 8086.8 | 8296.5 | 209.8 |
| 6593 | Spirits To Tend | 7 | completed | 8302.8 | 8356.0 | 53.2 |
| 6594 | Hearts To Grow | 7 | completed | 8374.4 | 8406.9 | 32.5 |
| 6588 | Fair Trade | 7 | completed | 8416.1 | 8589.7 | 173.7 |
| 6589 | Treacherous Territory | 7 | completed | 8645.6 | 8647.6 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 8648.4 | 8747.5 | 99.2 |
| 6591 | The Face of Justice | 7 | completed | 8748.3 | 8769.1 | 20.8 |
| 6600 | The Weight of Victory | 7 | completed | 8793.3 | 8793.8 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 8795.1 | 8929.0 | 133.9 |
| 3297 | Eaten! | 7 | completed | 8935.2 | 9009.5 | 74.3 |
| 3316 | Blasphemous Moodies | 7 | completed | 9035.2 | 9077.5 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 9078.2 | 9405.3 | 327.1 |
| 3304 | Tamolo's Necromojo | 7 | completed | 9406.0 | 9547.8 | 141.8 |
| 5799 | The Staff and the Shaman | 7 | completed | 9548.6 | 9591.4 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 9635.9 | 9724.2 | 88.3 |
| 6485 | Unstable Accelerite | 7 | completed | 9787.8 | 9858.3 | 70.5 |
| 6334 | Surface-to-Air | 7 | completed | 9917.9 | 9970.6 | 52.6 |
| 3369 | Clanlord Makaza | 8 | completed | 9992.0 | 10010.1 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 10010.8 | 10074.1 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 10074.8 | 10359.4 | 284.6 |
| 5607 | Capture the Mercenary | 8 | completed | 10360.2 | 10634.8 | 274.6 |
| 5608 | What's Mine is Mine | 8 | completed | 10660.9 | 10756.4 | 95.5 |
| 3163 | A Captive Audience | 8 | completed | 10782.8 | 10788.0 | 5.3 |
| 3347 | Arrival of the Luminai | 8 | completed | 10788.7 | 10800.0 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 10811.1 | 10832.5 | 21.4 |
| 3160 | Cornered Prey | 8 | completed | 10833.2 | 10962.1 | 128.9 |
| 5501 | Dark Moodie Magic | 8 | completed | 10989.2 | 10996.7 | 7.5 |
| 6599 | Shrine of the Masters | 8 | completed | 11035.2 | 11035.8 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 11065.7 | 11313.3 | 247.5 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 11314.9 | 11394.1 | 79.2 |
| 6581 | Better Than This | 8 | completed | 11396.1 | 11473.6 | 77.4 |
| 6584 | Tracking Mistclaw | 8 | completed | 11490.6 | 11558.0 | 67.4 |
| 6575 | A Healing Hand | 8 | completed | 11559.4 | 11681.5 | 122.1 |
| 6577 | Unfortunate Force | 8 | accepted | 11682.1 |  |  |
| 6576 | The Storm's Power | 8 | completed | 11682.9 | 11871.7 | 188.8 |
| 6580 | More than Clay Jars | 8 | completed | 11873.9 | 11988.5 | 114.6 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 11990.8 | 12154.5 | 163.8 |
| 6598 | A Bad Snog | 9 | completed | 12155.8 | 12767.5 | 611.7 |
| 6887 | Out For Lunch | 9 | completed | 12778.9 | 12830.1 | 51.2 |
| 6888 | Kill Them All... for Science | 9 | completed | 12840.6 | 13272.3 | 431.7 |
| 6891 | Bug Zapper | 9 | completed | 13273.0 | 13293.4 | 20.4 |
| 6892 | Pincer Business | 9 | completed | 13294.3 | 13317.6 | 23.4 |
| 6889 | Better, Faster, Stronger | 9 | completed | 13318.3 | 13419.7 | 101.4 |
| 6597 | Raving Ravenok | 9 | completed | 13433.2 | 13560.2 | 127.1 |
| 6890 | Lost In The Woods | 9 | completed | 13587.9 | 13666.3 | 78.4 |
| 6893 | Egg-Septional Coordination | 9 | completed | 13696.9 | 13766.8 | 69.8 |
| 7016 |  | 9 | completed | 13768.0 | 13804.8 | 36.7 |
| 5625 | Small Modifications | 9 | completed | 13806.0 | 13965.1 | 159.1 |
| 5626 | The Carnivorizor | 9 | completed | 13965.7 | 14029.6 | 63.9 |
| 5627 | Rogue Razortails | 9 | completed | 14030.5 | 14065.3 | 34.8 |
| 5628 | Huge Success! | 9 | completed | 14066.0 | 14154.3 | 88.3 |
| 5692 | Terminite Containment | 9 | completed | 14200.7 | 14229.0 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 14229.7 | 14491.4 | 261.7 |
| 5758 | Mitey Infestation | 9 | completed | 14492.8 | 14725.4 | 232.6 |
| 5752 | Breaking Eggs | 9 | completed | 14728.0 | 14805.0 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 14805.7 | 15071.8 | 266.1 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 15086.7 | 15142.7 | 56.0 |
| 5693 | Into the Lab Below | 9 | completed | 15168.6 | 15222.2 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 15223.0 | 15445.1 | 222.1 |
| 5694 | Fragments of the Past | 9 | completed | 15471.6 | 15544.5 | 72.8 |
| 5695 | Powering the Fail-Safe | 9 | completed | 15545.1 | 15642.9 | 97.8 |
| 5696 | Terminated! | 9 | completed | 15643.6 | 15714.7 | 71.1 |
| 3507 | Chua Troubles | 9 | completed | 15716.2 | 15779.5 | 63.3 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 15790.7 | 15791.3 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 15833.6 | 15835.7 | 2.1 |
| 5510 | Diplomatic Preparations | 10 | completed | 15836.4 | 16190.1 | 353.6 |
| 5511 | Hostile Negotiations | 10 | completed | 16190.7 | 16265.4 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 16266.3 | 16285.7 | 19.5 |
| 5517 | Autarka's Response | 10 | completed | 16286.4 | 16655.6 | 369.2 |
| 5519 | Picking up the Pieces  | 10 | completed | 16656.2 | 16798.7 | 142.5 |
| 5513 | Challenge the Strongest | 10 | completed | 16817.8 | 17022.4 | 204.6 |
| 5514 | Innovative Methods | 10 | completed | 17023.8 | 17239.2 | 215.4 |
| 5515 | Secrets of the Falkrin | 10 | completed | 17240.5 | 17390.5 | 149.9 |
| 5632 | Cause and Defect | 10 | completed | 17420.2 | 17586.1 | 165.8 |
| 5688 | Zamm in a Jam | 10 | completed | 17610.4 | 17891.4 | 281.0 |
| 6914 | Security Protocol | 10 | completed | 17933.9 | 18097.1 | 163.2 |
| 6910 | The Datacube Tells All | 10 | completed | 18098.5 | 18213.5 | 115.0 |
| 6911 | Creepy Origins | 10 | completed | 18214.1 | 18298.5 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 18299.2 | 18443.7 | 144.5 |
| 6913 | Seeing is Believing | 10 | completed | 18444.4 | 18673.2 | 228.8 |
| 6916 | Ultrasonic Barriers | 10 | completed | 18679.0 | 18824.8 | 145.8 |
| 6915 | Antiquities Below the Soil | 10 | completed | 18827.0 | 19019.4 | 192.4 |
| 6917 | Power It Up | 10 | completed | 19020.3 | 19116.2 | 95.9 |
| 6918 | Unnatural Selection | 10 | completed | 19174.4 | 19569.5 | 395.0 |
| 6885 | Language of the Gods | 11 | completed | 19616.2 | 19799.9 | 183.7 |
| 6878 | Deciphering the Unknown | 11 | completed | 19813.1 | 19926.5 | 113.4 |
| 6879 | Blackout | 11 | completed | 19927.2 | 20025.8 | 98.7 |
| 6884 | Keep Them Separated | 11 | completed | 20026.5 | 20274.9 | 248.4 |
| 6880 | Fade from Black | 11 | completed | 20287.8 | 20363.5 | 75.7 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 20364.2 | 20481.0 | 116.8 |
| 6882 | Blinding Light | 11 | completed | 20481.7 | 20580.1 | 98.4 |
| 6883 | Shimmer of Hope | 11 | completed | 20580.7 | 20581.3 | 0.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 20605.7 | 20690.9 | 85.2 |
| 7047 | Mine Control | 11 | completed | 20710.0 | 20757.5 | 47.5 |
| 5521 | Primal Air Energies | 11 | completed | 20758.8 | 20875.9 | 117.1 |
| 5520 | Demoralize Them | 11 | completed | 20877.3 | 21082.5 | 205.3 |
| 3509 | An Aurin Infestation | 11 | completed | 21135.6 | 21178.1 | 42.5 |
| 5633 | Into the Wild | 11 | completed | 21178.8 | 21273.3 | 94.5 |
| 5634 | Wildwood Terraformer | 11 | completed | 21273.9 | 21675.0 | 401.1 |
| 5650 | The Guardian of the Grove | 11 | completed | 21736.2 | 21927.5 | 191.3 |
| 3645 |  | 11 | accepted | 21983.2 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 21995.4 | 22112.4 | 117.0 |
| 5881 | Conservation Efforts | 12 | completed | 22114.5 | 22271.7 | 157.2 |
| 5911 | Lost Mammodin | 12 | completed | 22272.3 | 22354.5 | 82.2 |
| 5914 | Delivering the Bad News | 12 | completed | 22355.2 | 22481.8 | 126.6 |
| 5915 | Poacher Hunt | 12 | completed | 22482.5 | 22485.4 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 22486.3 | 22713.3 | 227.1 |
| 5922 | What Must Be Done | 12 | completed | 22714.0 | 22726.3 | 12.3 |
| 6037 | Firewalker SOS | 12 | completed | 22764.6 | 22798.0 | 33.4 |
| 6045 | Hunting the Mercenary | 12 | completed | 22798.7 | 22907.1 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 22907.7 | 23002.4 | 94.6 |
| 6047 | The Root of Treachery | 12 | completed | 23025.5 | 23138.0 | 112.4 |
| 6052 | Up in Flames | 12 | completed | 23179.0 | 23249.7 | 70.7 |
| 6656 | Baiting the Giant | 12 | completed | 23259.8 | 23341.8 | 82.0 |
| 6648 | A Vigilant Defense | 12 | completed | 23375.1 | 23394.8 | 19.7 |
| 6649 | Into the Woods | 12 | completed | 23395.4 | 23488.8 | 93.3 |
| 6650 | Scientific Method | 12 | completed | 23489.5 | 23797.3 | 307.8 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 23821.6 | 23917.0 | 95.4 |
| 6814 | Delayed Delivery | 12 | completed | 23917.7 | 23918.9 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 23920.1 | 24005.3 | 85.3 |
| 6652 | Planned Fallout | 12 | completed | 24006.0 | 24156.4 | 150.4 |
| 6806 | Quarantine Enforcement | 12 | completed | 24157.1 | 24384.6 | 227.5 |
| 6653 | The Antidote | 12 | completed | 24385.3 | 24540.2 | 154.9 |
| 6737 | An Act of Aggression | 12 | completed | 24581.7 | 24673.1 | 91.4 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 24673.8 | 24689.0 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 24689.7 | 24770.2 | 80.4 |
| 6615 | Ravenok Menace | 12 | completed | 24770.8 | 24977.0 | 206.2 |
| 6613 | Locating the Crash Site | 12 | completed | 24977.8 | 25093.4 | 115.5 |
| 6617 | Identifying the Deceased | 12 | completed | 25094.1 | 25252.8 | 158.8 |
| 6644 | Copperworth Village | 12 | completed | 25253.5 | 25328.3 | 74.8 |
| 8964 | Girrok Ate My Status Report | 5 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 1/3 after 3 attempts (47 s last) |  |
| accept_refused | 1 | 8964 Girrok Ate My Status Report | the server didn't accept the quest | no ServerQuestStateChange Accepted from Girrok Vomit (51018) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| no_spawn | 1 | 9874  | a creature the quest needs has no spawn in the world data | no spawn of [68961, 69012, 69029, 69030] ("Transport to Fragment Zero", "Transport to Fragment Zero", "Transport to Fragment Zero") in world 3180 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 1
- action_set_updates: 11
- activations: 434
- amps_taken: 12
- attackers_cleared: 112
- bags_equipped: 2
- bags_full: 63
- cast_refused_0x33: 288
- cast_refused_0xB6: 577
- cast_refused_0xD: 1
- casts: 5823
- client_packets_received: 298902
- combat_log_entries: 10156
- creatures_avoided: 6
- csi_answered: 68
- deaths: 34
- doors: 61
- equipped_upgrades: 26
- events_finished: 1
- events_joined: 1
- fight_notes: 36
- fight_seconds: 6230
- fight_secs_died: 157
- fight_secs_futile: 313
- fight_secs_goal: 0
- fight_secs_killed: 5580
- fight_secs_timeout: 180
- fights_died: 16
- fights_futile: 17
- fights_goal: 1
- fights_killed: 503
- fights_timeout: 3
- fights_unfinished: 37
- group_quests_skipped: 9
- heals_cast: 179
- holdouts_ended: 9
- holocrypt_wakes: 28
- items_discarded: 322
- items_sold: 83
- junk_deleted: 244
- kills: 503
- loot_granted: 1030
- loot_offered: 1042
- metres_straight: 137605.80188025115
- metres_walked: 136780.67983250372
- objective_attempts: 351
- path_missions_completed: 0
- path_missions_offered: 3
- path_missions_stuck: 3
- path_missions_tried: 3
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 13
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 12
- quests_completed: 182
- repair_not_reached: 6
- repairs: 3
- rest_heals: 42
- retreats: 7
- server_warnings_by_tag: {'Ability': 1, 'MoveCheck': 5, 'Terrain': 1, 'ZoneChange': 32, 'ZoneMap': 1, 'untagged': 1}
- shields_cast: 34
- side_content_checks: 7
- side_content_foreign_world: 2
- spell_cast_notes: 8
- spells_started: 15402
- taxi_flights: 2
- taxi_gate_other_world: 3
- taxi_no_margin: 6
- taxi_no_no_node_near_target: 308
- taxi_no_no_unlocked_nodes: 144
- taxi_no_no_vendor_in_reach: 335
- taxi_notes: 80
- taxi_s: 294
- teleports: 95
- time_combat_s: 6634
- time_dialog_s: 262
- time_housekeeping_s: 80
- time_loot_s: 418
- time_overhead_s: 491
- time_pump_s: 24981
- time_recover_s: 1481
- time_side_s: 141
- time_stuck_s: 446
- time_travel_s: 14610
- time_using_s: 1211
- training_room_entries: 1
- travel_calls: 798
- turn_in_room_made: 0
- units_credited: 436
- units_missed: 3
- vacuums: 497
- xp_kill: 34053
- xp_kill_events: 518
- xp_other: 456
- xp_quest: 65333
- xp_rest_bonus: 0
- zone_changes: 460
