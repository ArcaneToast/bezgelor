# Day one: engineer (Dominion, mechari), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `c6c33b79` |
| Race | mechari |
| Start | novice |
| Result | stopped, level 12 of 15 |
| Runtime | 7230.5 s (budget 7200 s) |
| Quests | 111 completed of 130 attempted |
| Deaths | 49 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=dominion DAY_ONE_RACE=mechari DAY_ONE_START=novice DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 1 | 3.0 |
| 2 | 315.6 |
| 3 | 615.4 |
| 4 | 1015.4 |
| 5 | 1292.1 |
| 6 | 1756.6 |
| 7 | 2045.8 |
| 8 | 3190.2 |
| 9 | 3840.9 |
| 10 | 4631.8 |
| 11 | 5511.3 |
| 12 | 7025.2 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6142 | What Is Dead May Never Spy | 3 | completed | 85.5 | 86.2 | 0.7 |
| 5868 | Enter the Station | 3 | completed | 86.8 | 90.5 | 3.7 |
| 6789 | Introduction to the Caretaker | 3 | completed | 91.1 | 91.6 | 0.6 |
| 6171 | Stand and Deliver | 3 | completed | 92.9 | 93.6 | 0.6 |
| 8963 | Eldan Transmitter  | 3 | completed | 94.3 | 94.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 95.8 | 96.4 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 97.2 | 120.5 | 23.3 |
| 6780 | Lighting the Way | 3 | completed | 121.9 | 204.1 | 82.2 |
| 5856 | Find Artemis Zin | 3 | completed | 204.7 | 323.3 | 118.6 |
| 5857 | Eldan Insecurity | 3 | completed | 324.0 | 377.2 | 53.2 |
| 5867 | Rerouting Power | 3 | completed | 377.7 | 381.9 | 4.2 |
| 8967 | The Wealthy Bones | 3 | completed | 383.2 | 383.8 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 385.1 | 470.8 | 85.7 |
| 5860 | Automated Repairs | 4 | completed | 471.4 | 478.9 | 7.6 |
| 5959 | The Key to Power | 4 | completed | 479.5 | 615.4 | 135.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 615.9 | 616.5 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 617.0 | 618.9 | 1.8 |
| 5864 | Unwelcome Guests | 5 | completed | 620.2 | 792.3 | 172.2 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 793.0 | 793.5 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1103.1 | 1114.5 | 11.3 |
| 3395 | A Skull Without a Home | 6 | completed | 1115.9 | 1116.6 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1117.1 | 1118.9 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1119.5 | 1122.3 | 2.8 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1122.9 | 1129.2 | 6.3 |
| 3165 | Bloodrush | 6 | completed | 1129.7 | 1220.2 | 90.4 |
| 3167 | Scent of Blood | 6 | completed | 1220.8 | 1276.2 | 55.4 |
| 6489 | Sanguine Sanctity | 6 | completed | 1276.7 | 1277.4 | 0.6 |
| 5420 | Fights of Passage | 6 | completed | 1277.9 | 1279.7 | 1.8 |
| 3295 | Survival of the Fittest | 6 | completed | 1280.5 | 1282.7 | 2.2 |
| 3170 | Blood for Blood | 6 | completed | 1283.3 | 1292.1 | 8.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1293.2 | 1295.3 | 2.1 |
| 3177 | Garr Wrestler | 6 | completed | 1296.0 | 1451.0 | 155.0 |
| 6785 | Boon of Hydris | 6 | completed | 1452.3 | 1456.8 | 4.5 |
| 6602 | First Impressions | 6 | completed | 1458.1 | 1458.7 | 0.7 |
| 6603 | Lightreach Mission | 6 | completed | 1459.3 | 1757.2 | 297.9 |
| 6607 | Heightened Security | 6 | completed | 1460.0 | 1542.2 | 82.2 |
| 6608 | Building Up the Mission | 6 | completed | 1543.0 | 1753.1 | 210.1 |
| 6609 | Mysteries from the Lake | 6 | completed | 1753.9 | 1756.6 | 2.6 |
| 6604 | Vigilance | 6 | completed | 1757.9 | 1766.9 | 9.0 |
| 6605 | Against All Odds | 6 | completed | 1767.5 | 1771.3 | 3.8 |
| 6606 | Recognition of Faith | 6 | accepted | 1771.9 |  |  |
| 6610 | Glitterfur Assistance | 6 | completed | 1775.4 | 1892.2 | 116.8 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1892.7 | 1906.7 | 13.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1908.0 | 1909.4 | 1.4 |
| 3316 | Blasphemous Moodies | 7 | completed | 1910.0 | 1911.0 | 0.9 |
| 3302 | Mojo Moodies | 7 | completed | 1911.6 | 2030.7 | 119.1 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2031.2 | 2045.8 | 14.6 |
| 5799 | The Staff and the Shaman | 7 | completed | 2046.6 | 2047.5 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2048.5 | 2059.0 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 2059.8 | 2067.8 | 8.0 |
| 6334 | Surface-to-Air | 7 | completed | 2068.8 | 2072.4 | 3.6 |
| 6593 | Spirits To Tend | 7 | completed | 2073.8 | 2090.4 | 16.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2091.0 | 2208.2 | 117.1 |
| 6594 | Hearts To Grow | 7 | completed | 2208.8 | 2217.5 | 8.7 |
| 6779 | No Refunds | 7 | accepted | 2218.5 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2223.8 | 2224.4 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | accepted | 2225.0 |  |  |
| 6581 | Better Than This | 8 | completed | 2260.9 | 2287.3 | 26.4 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2287.9 | 2303.8 | 15.9 |
| 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | accepted | 2304.4 |  |  |
| 6582 | Dangerous Highlands | 8 | completed | 2528.9 | 2860.6 | 331.7 |
| 6599 | Shrine of the Masters | 8 | completed | 2861.5 | 2862.1 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | accepted | 2863.4 |  |  |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | accepted | 2864.5 |  |  |
| 3369 | Clanlord Makaza | 8 | completed | 3002.9 | 3003.6 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 3004.2 | 3005.2 | 1.0 |
| 5606 | Soften Them Up | 8 | completed | 3005.8 | 3191.1 | 185.4 |
| 5607 | Capture the Mercenary | 8 | completed | 3191.7 | 3236.2 | 44.5 |
| 5608 | What's Mine is Mine | 8 | completed | 3236.8 | 3292.2 | 55.4 |
| 3163 | A Captive Audience | 8 | completed | 3292.8 | 3295.5 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3296.1 | 3296.9 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3297.7 | 3301.4 | 3.6 |
| 3160 | Cornered Prey | 8 | completed | 3302.0 | 3328.4 | 26.5 |
| 3507 | Chua Troubles | 9 | completed | 3329.1 | 3330.4 | 1.3 |
| 5692 | Terminite Containment | 9 | completed | 3331.0 | 3331.9 | 0.9 |
| 5714 | Turn Up the Heat | 9 | accepted | 3332.6 |  |  |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3334.1 | 3350.9 | 16.8 |
| 5752 | Breaking Eggs | 9 | completed | 3351.5 | 3371.4 | 19.9 |
| 5751 | Venom Sacs | 9 | completed | 3372.0 | 3613.7 | 241.7 |
| 5758 | Mitey Infestation | 9 | accepted | 3614.3 |  |  |
| 5693 | Into the Lab Below | 9 | accepted | 3616.4 |  |  |
| 5698 | Terminite Tissue Trial | 9 | completed | 3617.0 | 3926.1 | 309.1 |
| 5694 | Fragments of the Past | 9 | completed | 3926.8 | 3957.3 | 30.5 |
| 5695 | Powering the Fail-Safe | 9 | completed | 3957.9 | 3962.7 | 4.8 |
| 5625 | Small Modifications | 9 | completed | 3964.0 | 4161.7 | 197.6 |
| 5626 | The Carnivorizor | 9 | completed | 4162.3 | 4192.8 | 30.5 |
| 5627 | Rogue Razortails | 9 | completed | 4193.3 | 4200.6 | 7.2 |
| 5628 | Huge Success! | 9 | completed | 4201.2 | 4228.0 | 26.8 |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | accepted | 4229.4 |  |  |
| 6887 | Out For Lunch | 9 | completed | 4254.8 | 4263.4 | 8.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 4264.0 | 4631.8 | 367.8 |
| 6891 | Bug Zapper | 9 | completed | 4651.5 | 4675.7 | 24.2 |
| 6892 | Pincer Business | 9 | completed | 4676.3 | 4678.8 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4679.4 | 4685.5 | 6.1 |
| 6894 | All Hail the Queen [GROUP 2+] | 9 | accepted | 4686.1 |  |  |
| 6890 | Lost In The Woods | 9 | accepted | 4703.2 |  |  |
| 6908 | Exciting Discoveries | 10 | completed | 4710.8 | 4711.8 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 4712.4 | 4910.2 | 197.8 |
| 6911 | Creepy Origins | 10 | completed | 4910.7 | 4914.4 | 3.6 |
| 6912 | Lost in Translation | 10 | completed | 4914.9 | 4936.4 | 21.5 |
| 6913 | Seeing is Believing | 10 | completed | 4937.0 | 5000.2 | 63.2 |
| 6916 | Ultrasonic Barriers | 10 | completed | 5000.7 | 5028.9 | 28.2 |
| 6914 | Security Protocol | 10 | completed | 5048.5 | 5258.5 | 210.0 |
| 6915 | Antiquities Below the Soil | 10 | completed | 5259.3 | 5289.6 | 30.3 |
| 6917 | Power It Up | 10 | completed | 5290.2 | 5310.9 | 20.7 |
| 6918 | Unnatural Selection | 10 | completed | 5311.6 | 5645.6 | 334.0 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 5647.0 | 5647.5 | 0.6 |
| 5765 | WANTED: The Hillscourge Horror [GROUP 2+] | 10 | accepted | 5648.9 |  |  |
| 5632 | Cause and Defect | 10 | completed | 5809.1 | 5830.3 | 21.2 |
| 5688 | Zamm in a Jam | 10 | completed | 5831.2 | 6135.8 | 304.6 |
| 3509 | An Aurin Infestation | 11 | completed | 6136.4 | 6211.9 | 75.5 |
| 5633 | Into the Wild | 11 | accepted | 6212.5 |  |  |
| 7047 | Mine Control | 11 | completed | 6464.6 | 6477.4 | 12.8 |
| 6885 | Language of the Gods | 11 | completed | 6478.3 | 6489.2 | 10.9 |
| 6878 | Deciphering the Unknown | 11 | accepted | 6490.1 |  |  |
| 8832 | WANTED: Larallen Sentinel [GROUP 2+] | 11 | accepted | 6492.1 |  |  |
| 6648 | A Vigilant Defense | 12 | accepted | 6672.5 |  |  |
| 6737 | An Act of Aggression | 12 | completed | 6678.5 | 6772.5 | 94.0 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 6773.1 | 6773.8 | 0.6 |
| 6612 | Sobering Up | 12 | accepted | 6774.4 |  |  |
| 6654 | Blown Up with Darkfangs | 12 | completed | 6795.4 | 6805.7 | 10.2 |
| 6814 | Delayed Delivery | 12 | completed | 6806.3 | 6807.6 | 1.3 |
| 9067 | Conservation in the Basin | 12 | completed | 6808.9 | 6809.5 | 0.6 |
| 5924 | A Shocking Solution | 12 | completed | 6810.1 | 6954.0 | 143.8 |
| 5881 | Conservation Efforts | 12 | completed | 6954.6 | 6986.0 | 31.4 |
| 5911 | Lost Mammodin | 12 | completed | 7005.6 | 7010.8 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 7011.4 | 7025.2 | 13.8 |
| 5915 | Poacher Hunt | 12 | completed | 7025.9 | 7029.4 | 3.4 |
| 5921 | Hunters Become Hunted | 12 | completed | 7030.1 | 7164.3 | 134.2 |
| 5922 | What Must Be Done | 12 | accepted | 7164.9 |  |  |
| 10533 |  |  | achieved |  |  |  |
| 10521 |  |  | achieved |  |  |  |
| 10532 |  |  | achieved |  |  |  |
| 6656 | Baiting the Giant | 12 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 10524 The Face of the Enemy | the objective didn't advance in three tries | kill [74862]; objective text: "Interrupt the $(creature=74862), then destroy it"; progress 0/2 after 3 attempts (0 s last) |  |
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
| teleport_failed | 1 |  | a GM teleport was refused | no ServerChangeWorld for world 22 {-2598.391, -784.6733, -3516.732}; server said [""] |  |
| objective_stuck | 1 | 8830 WANTED: Unbound Hydroguard [GROUP 2+] | the objective didn't advance in three tries | kill [47026]; objective text: "Kill the $(creature=47026)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8830 WANTED: Unbound Hydroguard [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 15859 (type 2) |  |
| event_objective | 3 | 5501  | a public event objective (CompleteEvent) | CompleteEvent 148: public event objective | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 5501 Dark Moodie Magic | the objective didn't advance in three tries | {:event, 148}; objective text: "Eliminate the Ancient Skeletons"; progress 0/1 after 3 attempts (0 s last) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| quest_not_achieved | 1 | 5501 Dark Moodie Magic | only blocked or optional objectives were left | objectives left: #0 8159 (type 12), #1 16341 (type 25) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 5474 WANTED: Chompy the Devourer [GROUP 2+] | the objective didn't advance in three tries | activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (27 s last) |  |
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
| objective_stuck | 1 | 5633 Into the Wild | the objective didn't advance in three tries | activate [26194, 26195, 26325]; objective text: nil; progress 0/3 after 3 attempts (44 s last) | [#345](https://github.com/jrimmer/bezgelor/issues/345) |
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

## Counters

- action_set_in_combat: 4
- action_set_updates: 7
- activations: 272
- amps_taken: 9
- bags_full: 205
- cast_refused_0x33: 86
- cast_refused_0xF: 7
- casts: 2845
- client_packets_received: 207953
- combat_log_entries: 10407
- creatures_avoided: 6
- csi_answered: 52
- deaths: 49
- equipped_upgrades: 4
- events_finished: 1
- events_joined: 1
- fight_notes: 22
- fight_seconds: 3538
- fight_secs_died: 390
- fight_secs_futile: 50
- fight_secs_killed: 3098
- fights_died: 17
- fights_futile: 5
- fights_killed: 271
- fights_unfinished: 22
- holdouts_ended: 3
- junk_deleted: 15
- kills: 271
- loot_granted: 544
- loot_offered: 549
- objective_attempts: 307
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 16
- quests_completed: 111
- repairs: 6
- repairs_refused: 2
- retreats: 23
- server_warnings_by_tag: {'Ability': 4, 'Repair': 2}
- spells_started: 12134
- teleports: 90
- time_combat_s: 3649
- time_dialog_s: 74
- time_housekeeping_s: 8
- time_loot_s: 224
- time_overhead_s: 146
- time_pump_s: 7154
- time_recover_s: 2117
- time_side_s: 43
- time_stuck_s: 718
- time_travel_s: 361
- time_using_s: 608
- vacuums: 268
- xp_kill: 13556
- xp_kill_events: 278
- xp_other: 456
- xp_quest: 32526
- xp_rest_bonus: 0
- zone_changes: 257
