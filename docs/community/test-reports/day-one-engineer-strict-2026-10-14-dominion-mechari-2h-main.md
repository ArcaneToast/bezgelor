# Day one: engineer (Dominion, mechari), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `ace437ff` |
| Race | mechari |
| Start | novice |
| Result | stopped, level 12 of 15 |
| Runtime | 7213.6 s (budget 7200 s) |
| Quests | 117 completed of 136 attempted |
| Deaths | 61 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=dominion DAY_ONE_RACE=mechari DAY_ONE_START=novice ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 1 | 3.4 |
| 2 | 135.3 |
| 3 | 180.6 |
| 4 | 358.0 |
| 5 | 711.7 |
| 6 | 1410.0 |
| 7 | 1701.6 |
| 8 | 2157.2 |
| 9 | 3188.7 |
| 10 | 4139.3 |
| 11 | 5052.8 |
| 12 | 6746.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10526 | A Claim to Stake | 2 | completed | 135.8 | 145.8 | 10.0 |
| 10541 | Lots in Store! | 2 | completed | 146.4 | 150.8 | 4.4 |
| 10522 | Servicing Circuitry | 2 | completed | 151.3 | 161.5 | 10.2 |
| 10523 | Deconstruct the Construct | 2 | completed | 162.1 | 180.6 | 18.5 |
| 10530 | Bon Voyage | 3 | completed | 181.1 | 185.5 | 4.4 |
| 9126 | Welcome to Levian Bay | 3 | completed | 186.1 | 186.6 | 0.6 |
| 6780 | Lighting the Way | 3 | completed | 187.2 | 241.0 | 53.8 |
| 5856 | Find Artemis Zin | 3 | completed | 241.6 | 306.6 | 65.1 |
| 5857 | Eldan Insecurity | 3 | completed | 307.4 | 343.3 | 36.0 |
| 5867 | Rerouting Power | 3 | completed | 343.9 | 348.1 | 4.2 |
| 5868 | Enter the Station | 3 | completed | 348.6 | 352.2 | 3.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 352.8 | 353.3 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 354.7 | 355.4 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 356.0 | 356.7 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 357.4 | 358.0 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 359.1 | 359.6 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 360.5 | 383.7 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 385.2 | 385.8 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 387.1 | 443.5 | 56.4 |
| 5860 | Automated Repairs | 4 | completed | 444.1 | 451.6 | 7.6 |
| 5959 | The Key to Power | 4 | completed | 452.2 | 567.8 | 115.7 |
| 5861 | Unlocking Knowledge | 4 | completed | 568.5 | 569.1 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 569.7 | 571.5 | 1.8 |
| 5864 | Unwelcome Guests | 5 | completed | 572.8 | 688.8 | 116.0 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 689.4 | 690.0 | 0.6 |
| 6602 | First Impressions | 6 | completed | 713.2 | 1102.1 | 388.9 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1102.7 | 1114.0 | 11.4 |
| 6603 | Lightreach Mission | 6 | completed | 1114.6 | 1400.4 | 285.7 |
| 6607 | Heightened Security | 6 | completed | 1115.3 | 1205.2 | 89.8 |
| 6608 | Building Up the Mission | 6 | completed | 1206.0 | 1396.3 | 190.4 |
| 6609 | Mysteries from the Lake | 6 | completed | 1397.1 | 1399.8 | 2.6 |
| 6604 | Vigilance | 6 | completed | 1401.0 | 1410.0 | 9.0 |
| 6605 | Against All Odds | 6 | completed | 1410.5 | 1414.3 | 3.8 |
| 6606 | Recognition of Faith | 6 | accepted | 1415.0 |  |  |
| 6610 | Glitterfur Assistance | 6 | completed | 1418.5 | 1541.5 | 123.0 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1542.1 | 1556.0 | 13.9 |
| 6785 | Boon of Hydris | 6 | completed | 1557.1 | 1561.5 | 4.4 |
| 9453 | Venture into Deradune! | 6 | completed | 1562.9 | 1564.3 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 1564.8 | 1637.5 | 72.7 |
| 3167 | Scent of Blood | 6 | completed | 1638.1 | 1672.8 | 34.7 |
| 3170 | Blood for Blood | 6 | completed | 1673.4 | 1682.7 | 9.3 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1683.3 | 1689.5 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 1690.1 | 1690.7 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1691.3 | 1693.1 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1693.7 | 1696.5 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1697.4 | 1699.4 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1700.1 | 1701.6 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1702.6 | 1704.7 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1705.5 | 1707.3 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1707.9 | 1845.9 | 138.0 |
| 3316 | Blasphemous Moodies | 7 | completed | 1846.5 | 1847.5 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 1848.1 | 1985.1 | 137.0 |
| 3304 | Tamolo's Necromojo | 7 | completed | 1985.7 | 2000.2 | 14.6 |
| 5799 | The Staff and the Shaman | 7 | completed | 2000.8 | 2001.8 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2002.7 | 2013.3 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 2014.1 | 2022.1 | 8.0 |
| 6334 | Surface-to-Air | 7 | completed | 2023.2 | 2026.8 | 3.6 |
| 6593 | Spirits To Tend | 7 | completed | 2028.1 | 2044.8 | 16.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2045.4 | 2157.2 | 111.8 |
| 6594 | Hearts To Grow | 7 | completed | 2157.8 | 2166.6 | 8.7 |
| 6779 | No Refunds | 7 | accepted | 2167.5 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2172.9 | 2173.5 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | accepted | 2174.1 |  |  |
| 6581 | Better Than This | 8 | completed | 2210.2 | 2236.7 | 26.4 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2237.2 | 2253.8 | 16.6 |
| 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | accepted | 2254.4 |  |  |
| 6582 | Dangerous Highlands | 8 | completed | 2428.5 | 2687.0 | 258.5 |
| 6599 | Shrine of the Masters | 8 | completed | 2687.9 | 2688.4 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | accepted | 2689.8 |  |  |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | accepted | 2690.9 |  |  |
| 3369 | Clanlord Makaza | 8 | completed | 2842.8 | 2862.5 | 19.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2882.1 | 2883.1 | 1.0 |
| 5606 | Soften Them Up | 8 | completed | 2883.7 | 3047.2 | 163.5 |
| 5607 | Capture the Mercenary | 8 | completed | 3047.8 | 3054.2 | 6.4 |
| 5608 | What's Mine is Mine | 8 | completed | 3054.8 | 3109.4 | 54.6 |
| 3163 | A Captive Audience | 8 | completed | 3110.0 | 3112.7 | 2.6 |
| 3347 | Arrival of the Luminai | 8 | completed | 3113.3 | 3114.1 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3114.9 | 3118.6 | 3.6 |
| 3160 | Cornered Prey | 8 | completed | 3119.2 | 3145.7 | 26.5 |
| 3507 | Chua Troubles | 9 | completed | 3146.3 | 3147.7 | 1.4 |
| 5692 | Terminite Containment | 9 | completed | 3148.3 | 3149.2 | 0.9 |
| 5714 | Turn Up the Heat | 9 | accepted | 3149.8 |  |  |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3151.4 | 3168.1 | 16.7 |
| 5752 | Breaking Eggs | 9 | completed | 3168.7 | 3188.7 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 3189.5 | 3484.0 | 294.5 |
| 5758 | Mitey Infestation | 9 | accepted | 3484.6 |  |  |
| 5693 | Into the Lab Below | 9 | accepted | 3486.8 |  |  |
| 5698 | Terminite Tissue Trial | 9 | completed | 3487.4 | 3789.1 | 301.8 |
| 5694 | Fragments of the Past | 9 | completed | 3789.8 | 3820.3 | 30.5 |
| 5695 | Powering the Fail-Safe | 9 | completed | 3820.9 | 3825.7 | 4.8 |
| 5625 | Small Modifications | 9 | completed | 3827.1 | 4052.5 | 225.4 |
| 5626 | The Carnivorizor | 9 | completed | 4072.1 | 4102.5 | 30.4 |
| 5627 | Rogue Razortails | 9 | completed | 4103.1 | 4110.4 | 7.2 |
| 5628 | Huge Success! | 9 | completed | 4110.9 | 4159.4 | 48.4 |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | accepted | 4180.0 |  |  |
| 6887 | Out For Lunch | 9 | completed | 4205.6 | 4214.2 | 8.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 4214.8 | 4526.1 | 311.3 |
| 6891 | Bug Zapper | 9 | completed | 4526.7 | 4531.8 | 5.0 |
| 6892 | Pincer Business | 9 | completed | 4532.3 | 4534.8 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4535.4 | 4541.5 | 6.1 |
| 6894 | All Hail the Queen [GROUP 2+] | 9 | accepted | 4542.1 |  |  |
| 6890 | Lost In The Woods | 9 | accepted | 4559.2 |  |  |
| 6908 | Exciting Discoveries | 10 | completed | 4566.8 | 4567.8 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 4568.4 | 4776.9 | 208.5 |
| 6911 | Creepy Origins | 10 | completed | 4777.4 | 4781.1 | 3.6 |
| 6912 | Lost in Translation | 10 | completed | 4781.7 | 4803.1 | 21.5 |
| 6913 | Seeing is Believing | 10 | completed | 4803.7 | 4883.9 | 80.2 |
| 6916 | Ultrasonic Barriers | 10 | completed | 4884.5 | 4893.7 | 9.2 |
| 6914 | Security Protocol | 10 | completed | 4894.3 | 5053.8 | 159.6 |
| 6915 | Antiquities Below the Soil | 10 | completed | 5054.6 | 5085.0 | 30.4 |
| 6917 | Power It Up | 10 | completed | 5085.6 | 5106.3 | 20.7 |
| 6918 | Unnatural Selection | 10 | completed | 5107.0 | 5464.9 | 357.9 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 5466.2 | 5466.8 | 0.6 |
| 5765 | WANTED: The Hillscourge Horror [GROUP 2+] | 10 | accepted | 5468.1 |  |  |
| 5632 | Cause and Defect | 10 | completed | 5636.3 | 5657.4 | 21.1 |
| 5688 | Zamm in a Jam | 10 | completed | 5658.3 | 5964.7 | 306.4 |
| 3509 | An Aurin Infestation | 11 | completed | 5965.4 | 6021.7 | 56.4 |
| 5633 | Into the Wild | 11 | accepted | 6022.3 |  |  |
| 7047 | Mine Control | 11 | completed | 6446.1 | 6458.9 | 12.8 |
| 6885 | Language of the Gods | 11 | completed | 6459.8 | 6470.8 | 10.9 |
| 6878 | Deciphering the Unknown | 11 | accepted | 6471.6 |  |  |
| 8832 | WANTED: Larallen Sentinel [GROUP 2+] | 11 | accepted | 6473.6 |  |  |
| 6648 | A Vigilant Defense | 12 | accepted | 6623.0 |  |  |
| 6737 | An Act of Aggression | 12 | completed | 6629.4 | 6746.9 | 117.5 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 6747.7 | 6748.4 | 0.6 |
| 6612 | Sobering Up | 12 | accepted | 6749.0 |  |  |
| 6654 | Blown Up with Darkfangs | 12 | completed | 6770.0 | 6780.3 | 10.3 |
| 6814 | Delayed Delivery | 12 | completed | 6780.9 | 6782.2 | 1.3 |
| 9067 | Conservation in the Basin | 12 | completed | 6783.6 | 6784.1 | 0.6 |
| 5924 | A Shocking Solution | 12 | completed | 6784.8 | 6927.4 | 142.6 |
| 5881 | Conservation Efforts | 12 | completed | 6928.0 | 6940.4 | 12.4 |
| 5911 | Lost Mammodin | 12 | completed | 6941.0 | 6946.2 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 6946.8 | 6960.6 | 13.8 |
| 5915 | Poacher Hunt | 12 | completed | 6961.2 | 6964.3 | 3.1 |
| 5921 | Hunters Become Hunted | 12 | completed | 6964.9 | 7090.8 | 125.9 |
| 5922 | What Must Be Done | 12 | accepted | 7091.4 |  |  |
| 10533 |  |  | achieved |  |  |  |
| 10524 |  |  | achieved |  |  |  |
| 10521 |  |  | achieved |  |  |  |
| 10532 |  |  | achieved |  |  |  |
| 6656 | Baiting the Giant | 12 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| holdout_not_finished | 1 |  | a holdout didn't end | holdout at {-1711, -1053, -6055} didn't end |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6603 Lightreach Mission | the objective didn't advance in three tries | {:quest, 6607}; objective text: "Help $(creature=30343)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6603 Lightreach Mission | the objective didn't advance in three tries | {:quest, 6608}; objective text: "Help $(creature=30457)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6603 Lightreach Mission | the objective didn't advance in three tries | {:quest, 6609}; objective text: "Help $(creature=30240)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 6603 Lightreach Mission | only blocked or optional objectives were left | objectives left: #0 10269 (type 24), #1 10267 (type 24), #2 10268 (type 24) |  |
| event_objective | 3 | 6606  | a public event objective (CompleteEvent) | CompleteEvent 289: public event objective | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 6606 Recognition of Faith | the objective didn't advance in three tries | {:event, 289}; objective text: "Protect the $(creature=30662) from enraged wildlife"; progress 0/1 after 3 attempts (0 s last) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 6606 Recognition of Faith | the objective didn't advance in three tries | location [{22, {-2412.221191, -780.231506, -3532.022705}}]; objective text: "Meet $(creature=30238)"; progress 0/1 after 3 attempts (0 s last) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 6779 No Refunds | the objective didn't advance in three tries | location [{22, {-2620.413086, -798.955078, -3722.522705}}]; objective text: "Use Prototype Veggie Cannon 3.0 on the Target"; progress 0/1 after 3 attempts (0 s last) | [#345](https://github.com/jrimmer/bezgelor/issues/345) |
| objective_stuck | 1 | 6584 Tracking Mistclaw | the objective didn't advance in three tries | activate [32369]; objective text: "Follow the mist trail"; progress 0/1 after 3 attempts (0 s last) | [#344](https://github.com/jrimmer/bezgelor/issues/344) |
| no_live_target | 3 | 6584  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [30928] near their spawns in world 22 | [#344](https://github.com/jrimmer/bezgelor/issues/344) |
| objective_stuck | 1 | 6584 Tracking Mistclaw | the objective didn't advance in three tries | kill [30928]; objective text: "Kill $(creature=30928)"; progress 0/1 after 3 attempts (5 s last) | [#344](https://github.com/jrimmer/bezgelor/issues/344) |
| objective_stuck | 1 | 8830 WANTED: Unbound Hydroguard [GROUP 2+] | the objective didn't advance in three tries | kill [47026]; objective text: "Kill the $(creature=47026)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8830 WANTED: Unbound Hydroguard [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 15859 (type 2) |  |
| event_objective | 3 | 5501  | a public event objective (CompleteEvent) | CompleteEvent 148: public event objective | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 5501 Dark Moodie Magic | the objective didn't advance in three tries | {:event, 148}; objective text: "Eliminate the Ancient Skeletons"; progress 0/1 after 3 attempts (0 s last) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| quest_not_achieved | 1 | 5501 Dark Moodie Magic | only blocked or optional objectives were left | objectives left: #0 8159 (type 12), #1 16341 (type 25) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 5474 WANTED: Chompy the Devourer [GROUP 2+] | the objective didn't advance in three tries | activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (32 s last) |  |
| quest_not_achieved | 1 | 5474 WANTED: Chompy the Devourer [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 8080 (type 4) |  |
| no_place | 3 | 5714  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 1263 of world 22 | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 5714 Turn Up the Heat | the objective didn't advance in three tries | {:zone, 1263}; objective text: "Enter Exo-Lab 79"; progress 0/1 after 3 attempts (0 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| unsupported_objective | 1 | 5758 Mitey Infestation | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Enter Exo-Lab 78"; progress 0/1 after 1 attempts (0 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| unsupported_objective | 1 | 5693 Into the Lab Below | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look for $(creature=24797)"; progress 0/1 after 1 attempts (0 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| quest_not_achieved | 1 | 5693 Into the Lab Below | only blocked or optional objectives were left | objectives left: #0 8489 (type 22) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| no_live_target | 3 | 6794  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [31654] near their spawns in world 22 |  |
| objective_stuck | 1 | 6794 The Sunken Temple [GROUP 2+] | the objective didn't advance in three tries | kill [31654]; objective text: "Kill the $(creature=31654)"; progress 0/1 after 3 attempts (5 s last) |  |
| no_live_target | 3 | 6894  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [32491] near their spawns in world 22 |  |
| objective_stuck | 1 | 6894 All Hail the Queen [GROUP 2+] | the objective didn't advance in three tries | kill [32491]; objective text: "Kill the $(creature=32491)"; progress 0/1 after 3 attempts (5 s last) |  |
| quest_not_achieved | 1 | 6894 All Hail the Queen [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 12590 (type 2) |  |
| event_objective | 3 | 6890  | a public event objective (CompleteEvent) | CompleteEvent 313: public event objective | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 6890 Lost In The Woods | the objective didn't advance in three tries | {:event, 313}; objective text: "Find \"The Highborn: Sovereignty Unveiled\""; progress 0/1 after 3 attempts (0 s last) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 5765 WANTED: The Hillscourge Horror [GROUP 2+] | the objective didn't advance in three tries | kill [25302]; objective text: "Kill the $(creature=25302)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 5765 WANTED: The Hillscourge Horror [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 8619 (type 2) |  |
| objective_stuck | 1 | 5633 Into the Wild | the objective didn't advance in three tries | activate [26194, 26195, 26325]; objective text: nil; progress 0/3 after 3 attempts (79 s last) | [#345](https://github.com/jrimmer/bezgelor/issues/345) |
| unsupported_objective | 1 | 5633 Into the Wild | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: nil; progress 0/2 after 1 attempts (0 s last) | [#345](https://github.com/jrimmer/bezgelor/issues/345) |
| quest_not_achieved | 1 | 5633 Into the Wild | only blocked or optional objectives were left | objectives left: #1 8565 (type 5), #2 8566 (type 5) | [#345](https://github.com/jrimmer/bezgelor/issues/345) |
| no_place | 3 | 6878  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 406 of world 22 | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (0 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 8832 WANTED: Larallen Sentinel [GROUP 2+] | the objective didn't advance in three tries | kill [47027]; objective text: "Kill the $(creature=47027)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8832 WANTED: Larallen Sentinel [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 15861 (type 2) |  |
| no_spawn | 1 | 6656 Baiting the Giant | a creature the quest needs has no spawn in the world data | quest giver 30319 (Farmer Horato) not found live near {-2290, -741, -2985} | [#354](https://github.com/jrimmer/bezgelor/issues/354) |
| event_objective | 3 | 6648  | a public event objective (CompleteEvent) | CompleteEvent 293: public event objective | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 6648 A Vigilant Defense | the objective didn't advance in three tries | {:event, 293}; objective text: "Defend the Vigilant Heart Outpost"; progress 0/1 after 3 attempts (0 s last) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 6612 Sobering Up | the objective didn't advance in three tries | kill [31335]; objective text: "Buy a bottle of Oxian Oil"; progress 0/1 after 3 attempts (0 s last) | [#353](https://github.com/jrimmer/bezgelor/issues/353) |
| objective_stuck | 1 | 6612 Sobering Up | the objective didn't advance in three tries | activate [30265]; objective text: "Mix the ingredients in the Mix-O-Matic"; progress 0/1 after 3 attempts (1 s last) | [#353](https://github.com/jrimmer/bezgelor/issues/353) |
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld for world 22 {-4951.924, -935.558, -176.284}; server said [""] |  |
| objective_stuck | 1 | 5922 What Must Be Done | the objective didn't advance in three tries | kill [32739]; objective text: "Bring $(creature=26124) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 5922 What Must Be Done | only blocked or optional objectives were left | objectives left: #0 8908 (type 15) |  |

## Counters

- action_set_in_combat: 2
- action_set_updates: 7
- activations: 283
- amps_taken: 9
- bags_full: 212
- cast_refused_0x33: 72
- cast_refused_0xF: 7
- casts: 2889
- client_packets_received: 207837
- combat_log_entries: 10696
- creatures_avoided: 6
- csi_answered: 53
- deaths: 61
- equipped_upgrades: 4
- events_finished: 1
- events_joined: 1
- fight_notes: 20
- fight_seconds: 3533
- fight_secs_died: 405
- fight_secs_futile: 34
- fight_secs_killed: 3094
- fights_died: 17
- fights_futile: 3
- fights_killed: 266
- fights_unfinished: 20
- holdouts_ended: 2
- junk_deleted: 14
- kills: 266
- loot_granted: 521
- loot_offered: 535
- objective_attempts: 323
- path_missions_tried: 3
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 16
- quests_completed: 117
- repairs: 6
- repairs_refused: 1
- retreats: 23
- server_warnings_by_tag: {'Ability': 2, 'Quest': 1, 'Repair': 1}
- spells_started: 12386
- teleports: 88
- time_combat_s: 3654
- time_dialog_s: 78
- time_housekeeping_s: 7
- time_loot_s: 231
- time_overhead_s: 157
- time_pump_s: 7127
- time_recover_s: 1886
- time_side_s: 245
- time_stuck_s: 905
- time_travel_s: 319
- time_using_s: 636
- vacuums: 256
- xp_kill: 15358
- xp_kill_events: 272
- xp_other: 456
- xp_quest: 34236
- xp_rest_bonus: 0
- zone_changes: 262
