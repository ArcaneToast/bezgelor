# Day one: medic (Dominion), strict mode, 2026-10-21

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `25273619` |
| Race | human |
| Start | veteran |
| Result | stopped, level 13 of 15 |
| Runtime | 9435.6 s (budget 14400 s) |
| Quests | 97 completed of 137 attempted |
| Deaths | 11 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.9 |
| 4 | 163.7 |
| 5 | 612.6 |
| 6 | 1286.7 |
| 7 | 1829.8 |
| 8 | 2333.4 |
| 9 | 3050.6 |
| 10 | 3732.7 |
| 11 | 4230.3 |
| 12 | 4738.8 |
| 13 | 5518.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 10.5 | 60.5 | 50.0 |
| 5856 | Find Artemis Zin | 3 | completed | 61.0 | 122.5 | 61.4 |
| 5857 | Eldan Insecurity | 3 | completed | 123.0 | 135.1 | 12.1 |
| 5867 | Rerouting Power | 3 | completed | 135.7 | 140.1 | 4.4 |
| 5868 | Enter the Station | 3 | completed | 140.7 | 146.1 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 146.7 | 147.4 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 148.6 | 149.3 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 150.0 | 150.6 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 151.3 | 151.9 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 152.9 | 153.4 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 154.3 | 163.6 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 165.0 | 165.6 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 166.8 | 194.6 | 27.8 |
| 5860 | Automated Repairs | 4 | completed | 195.2 | 235.8 | 40.7 |
| 5959 | The Key to Power | 4 | completed | 236.4 | 424.0 | 187.6 |
| 5861 | Unlocking Knowledge | 4 | completed | 424.5 | 425.1 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 425.7 | 501.7 | 76.0 |
| 8826 | The Elder Cube | 4 | completed | 502.2 | 503.6 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 504.2 | 519.1 | 14.9 |
| 5864 | Unwelcome Guests | 5 | completed | 520.8 | 612.6 | 91.8 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 613.3 | 613.9 | 0.6 |
| 5866 | A Daring Escape | 5 | achieved | 615.6 |  |  |
| 6602 | First Impressions | 6 | completed | 640.0 | 987.0 | 347.0 |
| 9165 | The Amenities of Lightreach | 5 | completed | 987.6 | 1018.0 | 30.4 |
| 6603 | Lightreach Mission | 6 | accepted | 1018.6 |  |  |
| 6607 | Heightened Security | 6 | achieved | 1019.2 |  |  |
| 6608 | Building Up the Mission | 6 | completed | 1091.6 | 1206.4 | 114.8 |
| 6609 | Mysteries from the Lake | 6 | completed | 1207.2 | 1209.9 | 2.7 |
| 6610 | Glitterfur Assistance | 6 | achieved | 1210.8 |  |  |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1303.2 | 1311.2 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 1312.3 | 1314.8 | 2.6 |
| 9453 | Venture into Deradune! | 6 | completed | 1316.0 | 1317.4 | 1.4 |
| 3165 | Bloodrush | 6 | achieved | 1318.0 |  |  |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1390.5 | 1396.9 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 1397.5 | 1398.1 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1398.7 | 1400.5 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1401.1 | 1402.9 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | achieved | 1403.8 |  |  |
| 3177 | Garr Wrestler | 6 | completed | 1405.9 | 1511.1 | 105.2 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | achieved | 1511.8 |  |  |
| 3295 | Survival of the Fittest | 6 | completed | 1529.1 | 1531.2 | 2.1 |
| 5420 | Fights of Passage | 6 | achieved | 1531.9 |  |  |
| 3297 | Eaten! | 7 | achieved | 1549.4 |  |  |
| 3302 | Mojo Moodies | 7 | completed | 1568.1 | 1634.4 | 66.2 |
| 3304 | Tamolo's Necromojo | 7 | achieved | 1651.3 |  |  |
| 5444 | Explosive Mammodin | 7 | achieved | 1674.2 |  |  |
| 3179 | Totem Raider | 7 | completed | 1700.6 | 1709.2 | 8.6 |
| 6334 | Surface-to-Air | 7 | achieved | 1710.4 |  |  |
| 6593 | Spirits To Tend | 7 | completed | 1731.6 | 1738.3 | 6.7 |
| 6592 | Mouths To Feed  | 7 | achieved | 1738.9 |  |  |
| 6594 | Hearts To Grow | 7 | achieved | 1806.5 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 1829.2 | 1829.8 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | achieved | 1830.6 |  |  |
| 6582 | Dangerous Highlands | 8 | achieved | 1854.5 |  |  |
| 6583 | The Tooth that Bites Last  | 8 | completed | 1987.6 | 1999.3 | 11.7 |
| 6581 | Better Than This | 8 | achieved | 1999.9 |  |  |
| 6599 | Shrine of the Masters | 8 | completed | 2026.1 | 2026.7 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | achieved | 2027.9 |  |  |
| 5625 | Small Modifications | 9 | completed | 2046.1 | 2123.6 | 77.5 |
| 5626 | The Carnivorizor | 9 | achieved | 2124.2 |  |  |
| 5627 | Rogue Razortails | 9 | completed | 2181.6 | 2185.9 | 4.3 |
| 5692 | Terminite Containment | 9 | completed | 2186.9 | 2187.8 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 2188.4 | 2333.4 | 145.0 |
| 5758 | Mitey Infestation | 9 | completed | 2334.0 | 2440.6 | 106.6 |
| 5752 | Breaking Eggs | 9 | completed | 2441.2 | 2449.2 | 8.0 |
| 5751 | Venom Sacs | 9 | achieved | 2449.8 |  |  |
| 5697 | When the Gooing Gets Tough | 9 | completed | 2599.1 | 2615.9 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 2616.6 | 2619.9 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 2620.5 | 2735.3 | 114.8 |
| 5694 | Fragments of the Past | 9 | completed | 2736.8 | 3050.6 | 313.8 |
| 5695 | Powering the Fail-Safe | 9 | completed | 3051.4 | 3058.3 | 6.9 |
| 5696 | Terminated! | 9 | achieved | 3058.9 |  |  |
| 7016 |  | 9 | completed | 3080.2 | 3081.3 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 3082.6 | 3087.4 | 4.9 |
| 6887 | Out For Lunch | 9 | achieved | 3088.0 |  |  |
| 6888 | Kill Them All... for Science | 9 | completed | 3112.3 | 3279.4 | 167.1 |
| 6892 | Pincer Business | 9 | completed | 3280.0 | 3282.5 | 2.5 |
| 6598 | A Bad Snog | 9 | achieved | 3283.1 |  |  |
| 6918 | Unnatural Selection | 10 | completed | 3451.6 | 3642.1 | 190.5 |
| 6910 | The Datacube Tells All | 10 | completed | 3642.9 | 3733.8 | 90.9 |
| 6911 | Creepy Origins | 10 | completed | 3734.4 | 3742.0 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 3742.6 | 3766.3 | 23.7 |
| 6913 | Seeing is Believing | 10 | achieved | 3766.9 |  |  |
| 6916 | Ultrasonic Barriers | 10 | completed | 3800.8 | 3813.1 | 12.3 |
| 6914 | Security Protocol | 10 | completed | 3813.7 | 3877.8 | 64.1 |
| 6915 | Antiquities Below the Soil | 10 | completed | 3878.6 | 3891.0 | 12.4 |
| 6917 | Power It Up | 10 | completed | 3891.6 | 3901.3 | 9.7 |
| 9764 | [Dungeon] Protogames Preparations | 10 | accepted | 3902.5 |  |  |
| 5509 | Hearts and Minds and Wings | 10 | completed | 3919.3 | 3920.6 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 3921.2 | 3993.9 | 72.7 |
| 5511 | Hostile Negotiations | 10 | achieved | 3994.5 |  |  |
| 5632 | Cause and Defect | 10 | completed | 4014.0 | 4023.2 | 9.2 |
| 5688 | Zamm in a Jam | 10 | completed | 4024.2 | 4175.8 | 151.7 |
| 3509 | An Aurin Infestation | 11 | completed | 4176.5 | 4210.5 | 34.0 |
| 5633 | Into the Wild | 11 | completed | 4211.1 | 4218.0 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | completed | 4218.6 | 4230.3 | 11.7 |
| 5650 | The Guardian of the Grove | 11 | achieved | 4231.4 |  |  |
| 3645 |  | 11 | accepted | 4263.7 |  |  |
| 7047 | Mine Control | 11 | completed | 4264.9 | 4279.2 | 14.3 |
| 7031 | Augmentations for Analysis | 11 | achieved | 4280.1 |  |  |
| 6885 | Language of the Gods | 11 | achieved | 4303.9 |  |  |
| 6878 | Deciphering the Unknown | 11 | completed | 4331.7 | 4335.1 | 3.4 |
| 6879 | Blackout | 11 | completed | 4335.7 | 4364.2 | 28.5 |
| 6884 | Keep Them Separated | 11 | completed | 4364.8 | 4473.1 | 108.2 |
| 6880 | Fade from Black | 11 | completed | 4473.9 | 4519.0 | 45.0 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 4519.6 | 4545.5 | 25.9 |
| 6882 | Blinding Light | 11 | accepted | 4546.2 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 4563.0 | 4574.3 | 11.2 |
| 6648 | A Vigilant Defense | 12 | completed | 4575.3 | 4578.7 | 3.4 |
| 6649 | Into the Woods | 12 | completed | 4579.3 | 4585.4 | 6.1 |
| 6650 | Scientific Method | 12 | achieved | 4586.1 |  |  |
| 6654 | Blown Up with Darkfangs | 12 | completed | 4676.9 | 4681.2 | 4.3 |
| 6814 | Delayed Delivery | 12 | completed | 4681.8 | 4683.0 | 1.2 |
| 6806 | Quarantine Enforcement | 12 | completed | 4683.7 | 4738.8 | 55.1 |
| 6737 | An Act of Aggression | 12 | completed | 4740.1 | 4798.6 | 58.5 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 4799.3 | 4800.0 | 0.7 |
| 6612 | Sobering Up | 12 | accepted | 4800.6 |  |  |
| 6037 | Firewalker SOS | 12 | completed | 4810.2 | 4832.8 | 22.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 4833.5 | 4844.0 | 10.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 4844.7 | 4891.8 | 47.1 |
| 6047 | The Root of Treachery | 12 | achieved | 4892.6 |  |  |
| 6052 | Up in Flames | 12 | achieved | 4912.1 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 4935.0 | 4987.0 | 52.0 |
| 5881 | Conservation Efforts | 12 | completed | 4987.7 | 4999.3 | 11.7 |
| 5911 | Lost Mammodin | 12 | completed | 5000.0 | 5005.2 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 5005.8 | 5019.7 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 5020.3 | 5023.2 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 5023.8 | 5089.8 | 66.0 |
| 5922 | What Must Be Done | 12 | achieved | 5090.5 |  |  |
| 3622 | A Grave Threat | 13 | completed | 5111.4 | 5112.2 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 5112.9 | 5118.0 | 5.1 |
| 5925 | A Meeting in Darkness | 13 | achieved | 5118.7 |  |  |
| 3655 | Collecting Bones | 13 | completed | 5141.5 | 5153.7 | 12.2 |
| 3651 | Stick It to Them! | 13 | accepted | 5154.6 |  |  |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 5345.5 | 5347.5 | 2.0 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 5348.2 |  |  |
| 5988 | Swallowed Supplies | 13 | achieved | 5367.8 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 5866 A Daring Escape | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| turn_in_refused | 1 | 6607 Heightened Security | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6610 Glitterfur Assistance | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 3165 Bloodrush | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 10126 Expedition: They Came from Fragment Zero! | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5420 Fights of Passage | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 3297 Eaten! | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5600 The Watchers of Deradune | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 3304 Tamolo's Necromojo | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5444 Explosive Mammodin | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6334 Surface-to-Air | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6592 Mouths To Feed  | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6594 Hearts To Grow | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6584 Tracking Mistclaw | the server didn't complete the quest | no ServerQuestStateChange Completed | [#344](https://github.com/jrimmer/bezgelor/issues/344) |
| turn_in_refused | 1 | 6582 Dangerous Highlands | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6581 Better Than This | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5501 Dark Moodie Magic | the server didn't complete the quest | no ServerQuestStateChange Completed | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| turn_in_refused | 1 | 5626 The Carnivorizor | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5751 Venom Sacs | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5696 Terminated! | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6887 Out For Lunch | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6598 A Bad Snog | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6913 Seeing is Believing | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 9764 [Dungeon] Protogames Preparations | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5511 Hostile Negotiations | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5650 The Guardian of the Grove | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 7031 Augmentations for Analysis | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6885 Language of the Gods | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 6650 Scientific Method | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 6612 Sobering Up | the objective didn't advance in three tries | buy [{31335, 13, 17861}]; objective text: "Buy a bottle of Oxian Oil"; progress 0/1 after 3 attempts (1 s last) | [#353](https://github.com/jrimmer/bezgelor/issues/353) |
| turn_in_refused | 1 | 6047 The Root of Treachery | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6052 Up in Flames | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5922 What Must Be Done | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5925 A Meeting in Darkness | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 5/9 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5988 Swallowed Supplies | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 100 (Bloodfire Arena (Deradune, Bloodfire Beach)) joined but not finished in 4 minutes (units [11791, 11790]) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 96 (Bloodfire Blood Ritual (Deradune, Bloodfire Village)) joined but not finished in 4 minutes (units []) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 484 (Kill the Vitara Elemental (Wilderrun)) joined but not finished in 4 minutes (units [49949]) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 201 (Battle For Sterling Lake (Ellevar)) joined but not finished in 4 minutes (units []) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1697 (type 5, object 97) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1698 (type 4, object 63) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1699 (type 6, object 98) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1704 (type 5, object 99) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1720 (type 7, object 66) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1731 (type 6, object 101) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1732 (type 4, object 67) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1790 (type 4, object 68) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1792 (type 7, object 69) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1805 (type 0, object 315) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1832 (type 5, object 106) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1833 (type 4, object 70) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1994 (type 4, object 82) not completed |  |

## Counters

- action_set_in_combat: 9
- action_set_updates: 8
- activations: 755
- amps_taken: 10
- bags_full: 274
- cast_refused_0x33: 607
- cast_refused_0xA7: 17
- cast_refused_0xD: 681
- cast_refused_0xF: 12
- casts: 4111
- client_packets_received: 261399
- combat_log_entries: 14966
- creatures_avoided: 4
- csi_answered: 55
- deaths: 11
- doors: 47
- equipped_upgrades: 2
- events_finished: 3
- events_joined: 7
- events_not_started: 1
- events_timeout: 4
- fight_notes: 5
- fight_seconds: 3095
- fight_secs_died: 28
- fight_secs_killed: 3067
- fights_died: 5
- fights_killed: 470
- fights_unfinished: 5
- group_quests_skipped: 8
- heals_cast: 187
- holdouts_ended: 7
- holocrypt_wakes: 6
- junk_deleted: 19
- kills: 470
- loot_granted: 1034
- loot_offered: 1036
- objective_attempts: 241
- path_missions_completed: 5
- path_missions_tried: 19
- purchases: 3
- quest_abilities_granted: 13
- quest_abilities_removed: 7
- quest_ability_casts: 53
- quests_completed: 97
- repairs: 3
- rest_heals: 108
- retreats: 5
- server_warnings_by_tag: {'Ability': 9, 'Terrain': 1}
- spells_started: 22768
- teleports: 61
- time_combat_s: 3333
- time_dialog_s: 607
- time_housekeeping_s: 8
- time_loot_s: 401
- time_overhead_s: 743
- time_pump_s: 9238
- time_recover_s: 713
- time_side_s: 1950
- time_stuck_s: 71
- time_travel_s: 319
- time_using_s: 1361
- vacuums: 473
- xp_kill: 34062
- xp_kill_events: 483
- xp_other: 6264
- xp_quest: 33696
- xp_rest_bonus: 0
- zone_changes: 303
