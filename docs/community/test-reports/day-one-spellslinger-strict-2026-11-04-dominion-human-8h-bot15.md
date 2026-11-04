# Day one: spellslinger (Dominion), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2380b183` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 27581.5 s (budget 28800 s) |
| Quests | 182 completed of 185 attempted |
| Deaths | 50 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.1 |
| 4 | 643.3 |
| 5 | 4969.5 |
| 6 | 7270.9 |
| 7 | 8263.0 |
| 8 | 10309.2 |
| 9 | 12078.3 |
| 10 | 14554.4 |
| 11 | 16255.5 |
| 12 | 18530.2 |
| 13 | 21510.2 |
| 14 | 24577.2 |
| 15 | 27581.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10089 | The Exploration Society | 3 | completed | 9.5 | 10.0 | 0.6 |
| 10087 | The Dominion Legions | 3 | completed | 10.9 | 11.4 | 0.6 |
| 10090 | The Settlement Authority | 3 | completed | 12.1 | 12.7 | 0.6 |
| 10088 | The Royal Collegium | 3 | completed | 13.9 | 14.5 | 0.6 |
| 6780 | Lighting the Way | 3 | completed | 16.3 | 170.2 | 153.9 |
| 5856 | Find Artemis Zin | 3 | completed | 170.7 | 339.6 | 168.9 |
| 5857 | Eldan Insecurity | 3 | completed | 340.3 | 444.5 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 445.1 | 585.6 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 586.2 | 643.3 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 644.0 | 645.4 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 646.6 | 677.4 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 703.5 | 728.5 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 764.6 | 765.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 812.7 | 813.2 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 830.8 | 933.5 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 934.9 | 935.5 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 936.6 | 1377.5 | 440.9 |
| 5860 | Automated Repairs | 4 | completed | 1378.2 | 1529.0 | 150.8 |
| 5959 | The Key to Power | 4 | completed | 1529.5 | 1834.8 | 305.3 |
| 5861 | Unlocking Knowledge | 4 | completed | 1835.4 | 1836.2 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1836.7 | 1838.4 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1839.5 | 2472.9 | 633.4 |
| 5865 | Lost in the Fog | 5 | accepted | 2473.9 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 3563.0 | 6273.6 | 2710.6 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 4968.2 | 4968.7 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 6308.4 | 6464.7 | 156.3 |
| 6602 | First Impressions | 6 | completed | 6472.8 | 6492.1 | 19.3 |
| 6603 | Lightreach Mission | 6 | completed | 6492.7 | 7177.3 | 684.6 |
| 6607 | Heightened Security | 6 | completed | 6507.4 | 6697.9 | 190.5 |
| 6608 | Building Up the Mission | 6 | completed | 6709.7 | 7108.1 | 398.4 |
| 6609 | Mysteries from the Lake | 6 | completed | 7120.6 | 7167.0 | 46.4 |
| 6604 | Vigilance | 6 | completed | 7182.5 | 7270.9 | 88.4 |
| 6605 | Against All Odds | 6 | completed | 7271.7 | 7381.8 | 110.1 |
| 6606 | Recognition of Faith | 6 | completed | 7396.5 | 7506.9 | 110.3 |
| 9874 | Expedition: Lost in the Ring | 6 | completed | 7550.3 | 7571.4 | 21.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 7572.1 | 7574.9 | 2.8 |
| 10073 | Support Training: Healing | 6 | completed | 7578.7 | 7640.5 | 61.9 |
| 3395 | A Skull Without a Home | 6 | completed | 7644.7 | 7663.8 | 19.1 |
| 3320 | The Bloodfeast | 6 | completed | 7664.4 | 7669.6 | 5.2 |
| 5796 | Enhanced Interrogation | 6 | completed | 7676.8 | 7684.8 | 7.9 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 7691.9 | 7750.1 | 58.2 |
| 3165 | Bloodrush | 6 | completed | 7755.7 | 8020.5 | 264.8 |
| 6489 | Sanguine Sanctity | 6 | completed | 8042.7 | 8058.4 | 15.6 |
| 5420 | Fights of Passage | 6 | completed | 8059.1 | 8062.1 | 3.0 |
| 3295 | Survival of the Fittest | 6 | completed | 8077.2 | 8122.3 | 45.1 |
| 3167 | Scent of Blood | 6 | completed | 8139.3 | 8263.0 | 123.7 |
| 3170 | Blood for Blood | 6 | completed | 8263.8 | 8300.3 | 36.5 |
| 5600 | The Watchers of Deradune | 6 | completed | 8327.2 | 8352.3 | 25.2 |
| 3177 | Garr Wrestler | 6 | completed | 8380.8 | 8796.6 | 415.8 |
| 6785 | Boon of Hydris | 6 | completed | 9088.0 | 9109.9 | 22.0 |
| 6610 | Glitterfur Assistance | 6 | completed | 9111.2 | 9363.7 | 252.5 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 9383.2 | 9444.4 | 61.2 |
| 6779 | No Refunds | 7 | completed | 9447.8 | 9462.2 | 14.4 |
| 6601 | Veggie Launcher | 7 | completed | 9462.8 | 9508.3 | 45.5 |
| 6807 | Before the Storm | 7 | completed | 9559.2 | 9571.5 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 9572.1 | 10078.0 | 505.9 |
| 6592 | Mouths To Feed  | 7 | completed | 9671.7 | 9959.3 | 287.7 |
| 6593 | Spirits To Tend | 7 | completed | 9965.4 | 10018.7 | 53.2 |
| 6594 | Hearts To Grow | 7 | completed | 10037.1 | 10069.8 | 32.7 |
| 6588 | Fair Trade | 7 | completed | 10079.0 | 10251.4 | 172.4 |
| 6589 | Treacherous Territory | 7 | completed | 10307.2 | 10309.2 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 10309.9 | 10408.9 | 99.0 |
| 6591 | The Face of Justice | 7 | completed | 10409.6 | 10429.2 | 19.6 |
| 6600 | The Weight of Victory | 7 | completed | 10453.7 | 10454.3 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 10455.5 | 10616.6 | 161.1 |
| 3297 | Eaten! | 7 | completed | 10641.9 | 10716.3 | 74.3 |
| 3316 | Blasphemous Moodies | 7 | completed | 10742.1 | 10784.6 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 10785.2 | 11117.6 | 332.4 |
| 3304 | Tamolo's Necromojo | 7 | completed | 11118.2 | 11253.9 | 135.7 |
| 5799 | The Staff and the Shaman | 7 | completed | 11255.5 | 11298.3 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 11342.8 | 11451.5 | 108.7 |
| 6485 | Unstable Accelerite | 7 | completed | 11452.9 | 11523.4 | 70.5 |
| 6334 | Surface-to-Air | 7 | completed | 11583.1 | 11635.7 | 52.6 |
| 3369 | Clanlord Makaza | 8 | completed | 11657.1 | 11675.2 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 11675.9 | 11739.2 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 11739.9 | 12078.3 | 338.4 |
| 5607 | Capture the Mercenary | 8 | completed | 12079.1 | 12175.7 | 96.6 |
| 5608 | What's Mine is Mine | 8 | completed | 12201.8 | 12336.9 | 135.1 |
| 3163 | A Captive Audience | 8 | completed | 12363.3 | 12368.6 | 5.4 |
| 3347 | Arrival of the Luminai | 8 | completed | 12369.3 | 12380.7 | 11.4 |
| 3162 | Communications Blackout | 8 | completed | 12391.9 | 12412.5 | 20.6 |
| 3160 | Cornered Prey | 8 | completed | 12413.2 | 12530.7 | 117.5 |
| 5501 | Dark Moodie Magic | 8 | completed | 12557.8 | 12565.4 | 7.6 |
| 6599 | Shrine of the Masters | 8 | completed | 12603.9 | 12604.5 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 12634.6 | 12937.6 | 303.0 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 12939.3 | 13021.2 | 81.9 |
| 6581 | Better Than This | 8 | completed | 13023.3 | 13100.9 | 77.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 13118.0 | 13190.7 | 72.7 |
| 6575 | A Healing Hand | 8 | completed | 13192.2 | 13314.6 | 122.4 |
| 6577 | Unfortunate Force | 8 | accepted | 13315.4 |  |  |
| 6576 | The Storm's Power | 8 | completed | 13316.2 | 13505.6 | 189.4 |
| 6580 | More than Clay Jars | 8 | completed | 13507.8 | 13622.5 | 114.7 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 13624.8 | 13802.1 | 177.3 |
| 6598 | A Bad Snog | 9 | completed | 13803.4 | 14481.7 | 678.3 |
| 6887 | Out For Lunch | 9 | completed | 14493.9 | 14544.9 | 51.0 |
| 6888 | Kill Them All... for Science | 9 | completed | 14555.3 | 14986.5 | 431.2 |
| 6891 | Bug Zapper | 9 | completed | 14987.2 | 15007.3 | 20.1 |
| 6892 | Pincer Business | 9 | completed | 15008.1 | 15031.4 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 15032.1 | 15133.4 | 101.4 |
| 6597 | Raving Ravenok | 9 | completed | 15147.0 | 15295.3 | 148.3 |
| 6890 | Lost In The Woods | 9 | completed | 15323.0 | 15401.4 | 78.5 |
| 6893 | Egg-Septional Coordination | 9 | completed | 15431.9 | 15501.7 | 69.8 |
| 7016 |  | 9 | completed | 15503.1 | 15539.8 | 36.7 |
| 5625 | Small Modifications | 9 | completed | 15541.0 | 15766.7 | 225.7 |
| 5626 | The Carnivorizor | 9 | completed | 15767.4 | 15833.0 | 65.6 |
| 5627 | Rogue Razortails | 9 | completed | 15833.9 | 15868.8 | 34.9 |
| 5628 | Huge Success! | 9 | completed | 15869.5 | 15955.4 | 85.9 |
| 5692 | Terminite Containment | 9 | completed | 16001.8 | 16030.1 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 16030.7 | 16410.5 | 379.7 |
| 5758 | Mitey Infestation | 9 | completed | 16411.9 | 16645.0 | 233.1 |
| 5752 | Breaking Eggs | 9 | completed | 16647.5 | 16724.6 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 16725.3 | 17026.3 | 301.0 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 17041.1 | 17097.0 | 55.9 |
| 5693 | Into the Lab Below | 9 | completed | 17122.7 | 17176.3 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 17177.1 | 17387.6 | 210.5 |
| 5694 | Fragments of the Past | 9 | completed | 17414.2 | 17487.0 | 72.9 |
| 5695 | Powering the Fail-Safe | 9 | completed | 17487.7 | 17590.2 | 102.5 |
| 5696 | Terminated! | 9 | completed | 17591.0 | 17662.0 | 71.0 |
| 3507 | Chua Troubles | 9 | completed | 17663.4 | 17726.7 | 63.3 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 17737.9 | 17738.5 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 17780.8 | 17782.9 | 2.1 |
| 5510 | Diplomatic Preparations | 10 | completed | 17783.6 | 18141.4 | 357.9 |
| 5511 | Hostile Negotiations | 10 | completed | 18142.1 | 18217.0 | 74.9 |
| 5512 | Rescue the Emissaries | 10 | completed | 18217.8 | 18237.2 | 19.5 |
| 5517 | Autarka's Response | 10 | completed | 18237.9 | 18530.2 | 292.3 |
| 5519 | Picking up the Pieces  | 10 | completed | 18531.0 | 18679.8 | 148.8 |
| 5513 | Challenge the Strongest | 10 | completed | 18698.7 | 18919.0 | 220.3 |
| 5514 | Innovative Methods | 10 | completed | 18920.5 | 19140.1 | 219.7 |
| 5515 | Secrets of the Falkrin | 10 | completed | 19141.5 | 19239.5 | 98.1 |
| 5632 | Cause and Defect | 10 | completed | 19269.3 | 19464.2 | 194.9 |
| 5688 | Zamm in a Jam | 10 | completed | 19488.5 | 19818.4 | 329.9 |
| 6914 | Security Protocol | 10 | completed | 19860.9 | 19997.1 | 136.2 |
| 6910 | The Datacube Tells All | 10 | completed | 19999.5 | 20162.0 | 162.6 |
| 6911 | Creepy Origins | 10 | completed | 20162.7 | 20247.1 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 20247.7 | 20407.0 | 159.3 |
| 6913 | Seeing is Believing | 10 | completed | 20407.7 | 20649.6 | 241.9 |
| 6916 | Ultrasonic Barriers | 10 | completed | 20655.4 | 20819.1 | 163.7 |
| 6915 | Antiquities Below the Soil | 10 | completed | 20821.4 | 21022.3 | 201.0 |
| 6917 | Power It Up | 10 | completed | 21023.3 | 21119.2 | 95.9 |
| 6918 | Unnatural Selection | 10 | completed | 21177.4 | 21670.5 | 493.1 |
| 6885 | Language of the Gods | 11 | completed | 21717.2 | 21906.1 | 188.8 |
| 6878 | Deciphering the Unknown | 11 | completed | 21919.2 | 22032.6 | 113.4 |
| 6879 | Blackout | 11 | completed | 22033.3 | 22137.5 | 104.2 |
| 6884 | Keep Them Separated | 11 | completed | 22138.2 | 22417.6 | 279.5 |
| 6880 | Fade from Black | 11 | completed | 22430.6 | 22512.4 | 81.7 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 22513.0 | 22636.7 | 123.6 |
| 6882 | Blinding Light | 11 | completed | 22637.3 | 22738.1 | 100.8 |
| 6883 | Shimmer of Hope | 11 | completed | 22738.8 | 22739.4 | 0.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 22763.7 | 22856.2 | 92.5 |
| 7047 | Mine Control | 11 | completed | 22875.3 | 22927.7 | 52.4 |
| 5521 | Primal Air Energies | 11 | completed | 22929.1 | 23046.9 | 117.8 |
| 5520 | Demoralize Them | 11 | completed | 23048.3 | 23258.9 | 210.7 |
| 3509 | An Aurin Infestation | 11 | completed | 23312.1 | 23375.9 | 63.8 |
| 5633 | Into the Wild | 11 | completed | 23376.6 | 23453.2 | 76.7 |
| 5634 | Wildwood Terraformer | 11 | completed | 23453.9 | 23931.5 | 477.6 |
| 5650 | The Guardian of the Grove | 11 | completed | 23960.4 | 24019.8 | 59.3 |
| 3645 |  | 11 | accepted | 24075.5 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 24087.8 | 24231.3 | 143.5 |
| 5881 | Conservation Efforts | 12 | completed | 24233.4 | 24386.6 | 153.3 |
| 5911 | Lost Mammodin | 12 | completed | 24387.4 | 24443.4 | 56.0 |
| 5914 | Delivering the Bad News | 12 | completed | 24444.1 | 24577.2 | 133.1 |
| 5915 | Poacher Hunt | 12 | completed | 24578.0 | 24580.9 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 24581.6 | 24808.6 | 227.0 |
| 5922 | What Must Be Done | 12 | completed | 24809.3 | 24826.8 | 17.5 |
| 6037 | Firewalker SOS | 12 | completed | 24865.1 | 24898.5 | 33.4 |
| 6045 | Hunting the Mercenary | 12 | completed | 24899.2 | 25007.5 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 25008.2 | 25133.2 | 125.0 |
| 6047 | The Root of Treachery | 12 | completed | 25156.9 | 25268.9 | 112.0 |
| 6052 | Up in Flames | 12 | completed | 25310.0 | 25382.1 | 72.1 |
| 6656 | Baiting the Giant | 12 | completed | 25404.0 | 25470.9 | 66.8 |
| 6648 | A Vigilant Defense | 12 | completed | 25498.4 | 25532.8 | 34.4 |
| 6649 | Into the Woods | 12 | completed | 25533.6 | 25637.2 | 103.6 |
| 6650 | Scientific Method | 12 | completed | 25637.9 | 26006.7 | 368.8 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 26031.2 | 26134.5 | 103.4 |
| 6814 | Delayed Delivery | 12 | completed | 26135.3 | 26136.5 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 26137.7 | 26226.2 | 88.5 |
| 6652 | Planned Fallout | 12 | completed | 26226.9 | 26366.4 | 139.5 |
| 6806 | Quarantine Enforcement | 12 | completed | 26367.1 | 26648.5 | 281.5 |
| 6653 | The Antidote | 12 | completed | 26649.3 | 26827.0 | 177.7 |
| 6737 | An Act of Aggression | 12 | completed | 26868.8 | 26972.7 | 103.9 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 26973.5 | 26988.7 | 15.3 |
| 6612 | Sobering Up | 12 | completed | 26989.4 | 27069.9 | 80.5 |
| 6615 | Ravenok Menace | 12 | completed | 27070.6 | 27304.7 | 234.2 |
| 6613 | Locating the Crash Site | 12 | completed | 27305.6 | 27421.3 | 115.7 |
| 6617 | Identifying the Deceased | 12 | completed | 27422.0 | 27581.0 | 159.0 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 1/3 after 3 attempts (45 s last) |  |
| no_live_target | 6 | 5864  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [48119, 48120, 30463, 46522, 27156, 48122] near their spawns in world 1387 |  |
| objective_stuck | 1 | 5864 Unwelcome Guests | the objective didn't advance in three tries | kill [25990, 25991, 25992, 25993, 26716, 51059, 48119, 48120]; objective text: "Kill Exile forces in Greyshore"; progress 375/1000 after 3 attempts (66 s last) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 163 (The Iron Sentry (Levian Bay, Greyshore)) joined but not finished in 4 minutes (units [25992]) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| no_spawn | 1 | 9874  | a creature the quest needs has no spawn in the world data | no spawn of [68961, 69012, 69029, 69030] ("Transport to Fragment Zero", "Transport to Fragment Zero", "Transport to Fragment Zero") in world 3180 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 11
- activations: 431
- amps_taken: 12
- attackers_cleared: 112
- bags_equipped: 2
- bags_full: 66
- cast_refused_0xF: 166
- casts: 5737
- client_packets_received: 629051
- combat_log_entries: 37626
- creatures_avoided: 12
- csi_answered: 68
- deaths: 50
- doors: 66
- equipped_upgrades: 25
- events_joined: 1
- events_timeout: 1
- fight_notes: 27
- fight_seconds: 6915
- fight_secs_died: 259
- fight_secs_goal: 0
- fight_secs_killed: 6536
- fight_secs_timeout: 120
- fights_died: 25
- fights_goal: 1
- fights_killed: 499
- fights_timeout: 2
- fights_unfinished: 28
- group_quests_skipped: 9
- heals_cast: 18
- holdouts_ended: 9
- holocrypt_wakes: 38
- items_discarded: 316
- items_sold: 76
- junk_deleted: 241
- kills: 499
- loot_granted: 1041
- loot_offered: 1056
- metres_straight: 146451.23914903315
- metres_walked: 145830.04385401745
- objective_attempts: 358
- path_missions_completed: 0
- path_missions_offered: 3
- path_missions_stuck: 3
- path_missions_tried: 3
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 23
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 12
- quests_completed: 182
- repair_not_reached: 4
- repairs: 7
- rest_heals: 7
- retreats: 8
- server_warnings_by_tag: {'Ability': 1, 'MoveCheck': 11, 'Terrain': 1, 'ZoneChange': 22, 'untagged': 1}
- side_content_checks: 7
- side_content_foreign_world: 2
- spell_cast_notes: 8
- spells_started: 46447
- taxi_flights: 2
- taxi_gate_other_world: 3
- taxi_no_margin: 6
- taxi_no_no_node_near_target: 318
- taxi_no_no_unlocked_nodes: 176
- taxi_no_no_vendor_in_reach: 338
- taxi_notes: 80
- taxi_s: 294
- teleports: 99
- time_combat_s: 7276
- time_dialog_s: 137
- time_housekeeping_s: 81
- time_loot_s: 425
- time_overhead_s: 535
- time_pump_s: 27158
- time_recover_s: 2040
- time_side_s: 192
- time_stuck_s: 1582
- time_travel_s: 15675
- time_using_s: 1221
- training_room_entries: 1
- travel_calls: 843
- turn_in_room_made: 0
- units_credited: 431
- units_missed: 4
- vacuums: 491
- xp_kill: 34831
- xp_kill_events: 538
- xp_other: 76
- xp_quest: 64925
- xp_rest_bonus: 0
- zone_changes: 484
