# Day one: warrior (Dominion, mechari), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `c6c33b79` |
| Race | mechari |
| Start | novice |
| Result | stopped, level 11 of 15 |
| Runtime | 7200.5 s (budget 7200 s) |
| Quests | 101 completed of 116 attempted |
| Deaths | 24 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=dominion DAY_ONE_RACE=mechari DAY_ONE_START=novice DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 1 | 3.2 |
| 2 | 567.9 |
| 3 | 995.5 |
| 4 | 1588.8 |
| 5 | 1810.5 |
| 6 | 2268.1 |
| 7 | 2551.0 |
| 8 | 3038.4 |
| 9 | 3633.2 |
| 10 | 4373.9 |
| 11 | 5375.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6142 | What Is Dead May Never Spy | 3 | completed | 187.4 | 188.1 | 0.7 |
| 5868 | Enter the Station | 3 | completed | 188.7 | 192.4 | 3.8 |
| 6789 | Introduction to the Caretaker | 3 | completed | 193.0 | 193.5 | 0.6 |
| 6171 | Stand and Deliver | 3 | completed | 194.8 | 195.5 | 0.6 |
| 8963 | Eldan Transmitter  | 3 | completed | 196.2 | 196.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 197.7 | 198.3 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 199.1 | 222.4 | 23.3 |
| 6780 | Lighting the Way | 3 | completed | 223.9 | 352.7 | 128.8 |
| 5856 | Find Artemis Zin | 3 | completed | 353.3 | 575.6 | 222.3 |
| 5857 | Eldan Insecurity | 3 | completed | 576.3 | 667.9 | 91.6 |
| 5867 | Rerouting Power | 3 | completed | 668.5 | 672.7 | 4.2 |
| 8967 | The Wealthy Bones | 3 | completed | 674.0 | 674.5 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 675.8 | 810.2 | 134.4 |
| 5860 | Automated Repairs | 4 | completed | 810.8 | 818.3 | 7.5 |
| 5959 | The Key to Power | 4 | completed | 818.9 | 995.5 | 176.6 |
| 5861 | Unlocking Knowledge | 4 | completed | 996.1 | 996.6 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 997.2 | 999.0 | 1.8 |
| 5864 | Unwelcome Guests | 5 | completed | 1000.3 | 1313.7 | 313.4 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1314.5 | 1315.0 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1575.6 | 1586.9 | 11.3 |
| 3395 | A Skull Without a Home | 6 | completed | 1588.2 | 1588.8 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1589.6 | 1591.4 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1592.0 | 1594.8 | 2.8 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1595.4 | 1601.6 | 6.3 |
| 3165 | Bloodrush | 6 | completed | 1602.2 | 1730.7 | 128.5 |
| 3167 | Scent of Blood | 6 | completed | 1731.2 | 1794.4 | 63.2 |
| 6489 | Sanguine Sanctity | 6 | completed | 1795.0 | 1795.6 | 0.6 |
| 5420 | Fights of Passage | 6 | completed | 1796.2 | 1798.0 | 1.8 |
| 3295 | Survival of the Fittest | 6 | completed | 1798.8 | 1801.0 | 2.2 |
| 3170 | Blood for Blood | 6 | completed | 1801.6 | 1810.5 | 8.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1811.5 | 1813.6 | 2.1 |
| 3177 | Garr Wrestler | 6 | completed | 1814.4 | 2027.6 | 213.1 |
| 6785 | Boon of Hydris | 6 | completed | 2028.9 | 2033.3 | 4.4 |
| 6602 | First Impressions | 6 | completed | 2034.7 | 2035.3 | 0.7 |
| 6603 | Lightreach Mission | 6 | completed | 2035.9 | 2268.1 | 232.2 |
| 6607 | Heightened Security | 6 | completed | 2036.5 | 2104.4 | 67.9 |
| 6608 | Building Up the Mission | 6 | completed | 2105.2 | 2264.1 | 158.8 |
| 6609 | Mysteries from the Lake | 6 | completed | 2264.9 | 2267.5 | 2.6 |
| 6604 | Vigilance | 6 | completed | 2268.7 | 2277.7 | 9.0 |
| 6605 | Against All Odds | 6 | completed | 2278.7 | 2282.5 | 3.8 |
| 6606 | Recognition of Faith | 6 | accepted | 2283.2 |  |  |
| 6610 | Glitterfur Assistance | 6 | completed | 2286.7 | 2385.0 | 98.4 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2385.6 | 2399.5 | 13.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2400.9 | 2402.4 | 1.4 |
| 3316 | Blasphemous Moodies | 7 | completed | 2403.0 | 2404.0 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2404.5 | 2537.3 | 132.8 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2537.9 | 2551.0 | 13.1 |
| 5799 | The Staff and the Shaman | 7 | completed | 2551.7 | 2552.8 | 1.1 |
| 5444 | Explosive Mammodin | 7 | completed | 2553.9 | 2564.6 | 10.7 |
| 3179 | Totem Raider | 7 | completed | 2565.4 | 2573.4 | 8.0 |
| 6334 | Surface-to-Air | 7 | completed | 2574.4 | 2578.0 | 3.6 |
| 6593 | Spirits To Tend | 7 | completed | 2579.4 | 2596.1 | 16.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2596.6 | 2658.7 | 62.0 |
| 6594 | Hearts To Grow | 7 | completed | 2659.3 | 2668.0 | 8.7 |
| 6779 | No Refunds | 7 | accepted | 2669.0 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2674.3 | 2674.9 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | accepted | 2675.5 |  |  |
| 6581 | Better Than This | 8 | completed | 2713.3 | 2739.7 | 26.4 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2740.3 | 2751.8 | 11.5 |
| 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | completed | 2752.4 | 2838.6 | 86.2 |
| 6599 | Shrine of the Masters | 8 | completed | 2839.9 | 2840.5 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 2841.4 | 3038.4 | 197.0 |
| 5501 | Dark Moodie Magic | 8 | accepted | 3039.7 |  |  |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | accepted | 3040.9 |  |  |
| 3369 | Clanlord Makaza | 8 | completed | 3103.3 | 3103.9 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 3104.5 | 3105.5 | 1.0 |
| 5606 | Soften Them Up | 8 | completed | 3106.1 | 3244.5 | 138.4 |
| 5607 | Capture the Mercenary | 8 | completed | 3245.1 | 3251.5 | 6.4 |
| 5608 | What's Mine is Mine | 8 | completed | 3252.1 | 3329.1 | 77.0 |
| 3163 | A Captive Audience | 8 | completed | 3330.5 | 3333.2 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3333.8 | 3334.6 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3335.4 | 3339.1 | 3.7 |
| 3160 | Cornered Prey | 8 | completed | 3340.5 | 3367.0 | 26.5 |
| 3507 | Chua Troubles | 9 | completed | 3368.5 | 3369.9 | 1.4 |
| 5692 | Terminite Containment | 9 | completed | 3371.3 | 3372.2 | 0.9 |
| 5714 | Turn Up the Heat | 9 | accepted | 3372.8 |  |  |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3374.4 | 3391.2 | 16.8 |
| 5752 | Breaking Eggs | 9 | completed | 3391.8 | 3411.7 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 3412.4 | 3633.2 | 220.8 |
| 5758 | Mitey Infestation | 9 | accepted | 3633.9 |  |  |
| 5693 | Into the Lab Below | 9 | accepted | 3636.1 |  |  |
| 5698 | Terminite Tissue Trial | 9 | completed | 3636.7 | 3869.0 | 232.3 |
| 5694 | Fragments of the Past | 9 | completed | 3869.7 | 3900.2 | 30.5 |
| 5695 | Powering the Fail-Safe | 9 | completed | 3900.7 | 3905.5 | 4.8 |
| 5625 | Small Modifications | 9 | completed | 3907.0 | 4090.1 | 183.1 |
| 5626 | The Carnivorizor | 9 | completed | 4090.7 | 4121.1 | 30.4 |
| 5627 | Rogue Razortails | 9 | completed | 4121.6 | 4128.9 | 7.2 |
| 5628 | Huge Success! | 9 | completed | 4129.5 | 4154.0 | 24.6 |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | accepted | 4155.4 |  |  |
| 6887 | Out For Lunch | 9 | completed | 4180.9 | 4189.5 | 8.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 4190.0 | 4514.0 | 323.9 |
| 6891 | Bug Zapper | 9 | completed | 4514.6 | 4519.6 | 5.0 |
| 6892 | Pincer Business | 9 | completed | 4520.2 | 4522.7 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4523.3 | 4529.4 | 6.1 |
| 6894 | All Hail the Queen [GROUP 2+] | 9 | accepted | 4530.0 |  |  |
| 6890 | Lost In The Woods | 9 | accepted | 4547.0 |  |  |
| 6908 | Exciting Discoveries | 10 | completed | 4554.6 | 4555.6 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 4556.2 | 4867.3 | 311.2 |
| 6911 | Creepy Origins | 10 | completed | 4867.9 | 4871.6 | 3.6 |
| 6912 | Lost in Translation | 10 | completed | 4872.1 | 4893.6 | 21.5 |
| 6913 | Seeing is Believing | 10 | completed | 4894.2 | 4958.5 | 64.3 |
| 6916 | Ultrasonic Barriers | 10 | completed | 4959.1 | 4968.2 | 9.1 |
| 6914 | Security Protocol | 10 | completed | 4968.8 | 5323.4 | 354.6 |
| 6915 | Antiquities Below the Soil | 10 | completed | 5324.2 | 5354.6 | 30.3 |
| 6917 | Power It Up | 10 | completed | 5355.1 | 5375.8 | 20.7 |
| 6918 | Unnatural Selection | 10 | completed | 5376.7 | 5770.9 | 394.2 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 5772.2 | 5772.8 | 0.6 |
| 5765 | WANTED: The Hillscourge Horror [GROUP 2+] | 10 | accepted | 5774.1 |  |  |
| 5632 | Cause and Defect | 10 | completed | 5984.5 | 6005.6 | 21.1 |
| 5688 | Zamm in a Jam | 10 | completed | 6006.5 | 6573.0 | 566.5 |
| 3509 | An Aurin Infestation | 11 | completed | 6573.6 | 6750.6 | 177.0 |
| 5633 | Into the Wild | 11 | accepted | 6751.2 |  |  |
| 7047 | Mine Control | 11 | completed | 7052.5 | 7065.2 | 12.7 |
| 6885 | Language of the Gods | 11 | completed | 7066.9 | 7077.8 | 10.9 |
| 6878 | Deciphering the Unknown | 11 | accepted | 7078.6 |  |  |
| 8832 | WANTED: Larallen Sentinel [GROUP 2+] | 11 | accepted | 7080.5 |  |  |
| 10533 |  |  | achieved |  |  |  |
| 10521 |  |  | achieved |  |  |  |
| 10532 |  |  | achieved |  |  |  |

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
| event_objective | 3 | 5501  | a public event objective (CompleteEvent) | CompleteEvent 148: public event objective | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 5501 Dark Moodie Magic | the objective didn't advance in three tries | {:event, 148}; objective text: "Eliminate the Ancient Skeletons"; progress 0/1 after 3 attempts (0 s last) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| quest_not_achieved | 1 | 5501 Dark Moodie Magic | only blocked or optional objectives were left | objectives left: #0 8159 (type 12), #1 16341 (type 25) | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| objective_stuck | 1 | 5474 WANTED: Chompy the Devourer [GROUP 2+] | the objective didn't advance in three tries | activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (0 s last) |  |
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
| objective_stuck | 1 | 5633 Into the Wild | the objective didn't advance in three tries | activate [26194, 26195, 26325]; objective text: nil; progress 0/3 after 3 attempts (69 s last) | [#345](https://github.com/jrimmer/bezgelor/issues/345) |
| unsupported_objective | 1 | 5633 Into the Wild | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: nil; progress 0/2 after 1 attempts (0 s last) | [#345](https://github.com/jrimmer/bezgelor/issues/345) |
| quest_not_achieved | 1 | 5633 Into the Wild | only blocked or optional objectives were left | objectives left: #1 8565 (type 5), #2 8566 (type 5) | [#345](https://github.com/jrimmer/bezgelor/issues/345) |
| no_place | 3 | 6878  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 406 of world 22 | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (0 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 8832 WANTED: Larallen Sentinel [GROUP 2+] | the objective didn't advance in three tries | kill [47027]; objective text: "Kill the $(creature=47027)"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 5
- action_set_updates: 6
- activations: 241
- amps_taken: 8
- bags_full: 185
- cast_refused_0x33: 151
- cast_refused_0xF: 233
- casts: 8229
- client_packets_received: 178090
- combat_log_entries: 8697
- creatures_avoided: 8
- csi_answered: 47
- deaths: 24
- equipped_upgrades: 7
- events_finished: 1
- events_joined: 1
- fight_notes: 21
- fight_seconds: 4240
- fight_secs_died: 427
- fight_secs_futile: 93
- fight_secs_killed: 3600
- fight_secs_timeout: 120
- fights_died: 15
- fights_futile: 4
- fights_killed: 246
- fights_timeout: 2
- fights_unfinished: 21
- holdouts_ended: 3
- junk_deleted: 14
- kills: 246
- loot_granted: 482
- loot_offered: 511
- objective_attempts: 277
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 16
- quests_completed: 101
- repairs: 5
- retreats: 18
- server_warnings_by_tag: {'Ability': 5}
- spells_started: 16450
- teleports: 71
- time_combat_s: 4370
- time_dialog_s: 67
- time_housekeeping_s: 8
- time_loot_s: 211
- time_overhead_s: 142
- time_pump_s: 7130
- time_recover_s: 1579
- time_side_s: 39
- time_stuck_s: 580
- time_travel_s: 238
- time_using_s: 547
- vacuums: 243
- xp_kill: 11581
- xp_kill_events: 256
- xp_other: 456
- xp_quest: 27569
- xp_rest_bonus: 0
- zone_changes: 230
