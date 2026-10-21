# Day one: esper (Dominion), strict mode, 2026-10-21

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `91079ec0` |
| Race | human |
| Start | veteran |
| Result | stopped, level 13 of 15 |
| Runtime | 14462.2 s (budget 14400 s) |
| Quests | 94 completed of 134 attempted |
| Deaths | 38 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.6 |
| 4 | 224.3 |
| 5 | 1757.2 |
| 6 | 2891.4 |
| 7 | 3791.9 |
| 8 | 5570.1 |
| 9 | 6887.9 |
| 10 | 7923.6 |
| 11 | 9421.8 |
| 12 | 10217.2 |
| 13 | 14000.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 10.2 | 82.6 | 72.3 |
| 5856 | Find Artemis Zin | 3 | completed | 83.1 | 193.4 | 110.2 |
| 5857 | Eldan Insecurity | 3 | completed | 193.9 | 205.9 | 12.0 |
| 5867 | Rerouting Power | 3 | completed | 206.5 | 210.9 | 4.4 |
| 5868 | Enter the Station | 3 | completed | 211.5 | 217.0 | 5.5 |
| 6789 | Introduction to the Caretaker | 3 | completed | 217.6 | 218.3 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 219.5 | 220.2 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 220.9 | 221.5 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 222.2 | 222.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 223.8 | 224.3 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 225.3 | 234.6 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 235.9 | 236.5 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 237.7 | 492.5 | 254.8 |
| 5860 | Automated Repairs | 4 | completed | 493.0 | 533.7 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 534.2 | 827.8 | 293.6 |
| 5861 | Unlocking Knowledge | 4 | completed | 828.3 | 828.9 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 829.5 | 1383.1 | 553.7 |
| 8826 | The Elder Cube | 4 | completed | 1383.7 | 1385.1 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 1385.7 | 1419.6 | 33.9 |
| 5864 | Unwelcome Guests | 5 | completed | 1440.3 | 1758.0 | 317.7 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1758.6 | 1759.2 | 0.6 |
| 5866 | A Daring Escape | 5 | achieved | 1779.9 |  |  |
| 6602 | First Impressions | 6 | completed | 1930.7 | 2272.8 | 342.1 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2273.4 | 2284.5 | 11.1 |
| 6603 | Lightreach Mission | 6 | accepted | 2285.2 |  |  |
| 6607 | Heightened Security | 6 | achieved | 2285.8 |  |  |
| 6608 | Building Up the Mission | 6 | completed | 2425.7 | 2712.7 | 287.0 |
| 6609 | Mysteries from the Lake | 6 | completed | 2713.5 | 2716.2 | 2.7 |
| 6610 | Glitterfur Assistance | 6 | achieved | 2717.1 |  |  |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2908.0 | 2915.9 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 2917.0 | 2919.4 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 2920.7 | 2922.0 | 1.3 |
| 3165 | Bloodrush | 6 | achieved | 2922.6 |  |  |
| 9875 | Bloodfire Village Amenities | 6 | completed | 3031.8 | 3038.2 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 3038.8 | 3039.4 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 3040.0 | 3041.8 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 3042.4 | 3044.2 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | achieved | 3045.2 |  |  |
| 3177 | Garr Wrestler | 6 | completed | 3047.3 | 3287.7 | 240.4 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | achieved | 3288.3 |  |  |
| 3295 | Survival of the Fittest | 6 | completed | 3305.6 | 3307.8 | 2.1 |
| 5420 | Fights of Passage | 6 | achieved | 3308.5 |  |  |
| 3297 | Eaten! | 7 | achieved | 3326.0 |  |  |
| 3302 | Mojo Moodies | 7 | completed | 3344.7 | 3509.8 | 165.1 |
| 3304 | Tamolo's Necromojo | 7 | achieved | 3526.7 |  |  |
| 5444 | Explosive Mammodin | 7 | achieved | 3561.9 |  |  |
| 3179 | Totem Raider | 7 | completed | 3588.3 | 3596.9 | 8.6 |
| 6334 | Surface-to-Air | 7 | achieved | 3598.0 |  |  |
| 6593 | Spirits To Tend | 7 | completed | 3619.2 | 3625.9 | 6.7 |
| 6592 | Mouths To Feed  | 7 | achieved | 3626.5 |  |  |
| 6594 | Hearts To Grow | 7 | achieved | 3828.0 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 3850.8 | 3851.4 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | achieved | 3852.0 |  |  |
| 6582 | Dangerous Highlands | 8 | achieved | 3892.7 |  |  |
| 6583 | The Tooth that Bites Last  | 8 | completed | 4228.3 | 4246.0 | 17.6 |
| 6581 | Better Than This | 8 | achieved | 4246.6 |  |  |
| 6599 | Shrine of the Masters | 8 | completed | 4272.9 | 4273.4 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | achieved | 4274.6 |  |  |
| 5625 | Small Modifications | 9 | accepted | 4292.9 |  |  |
| 7016 |  | 9 | completed | 4926.7 | 4927.9 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 4929.1 | 4930.0 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 4930.6 | 5232.8 | 302.2 |
| 5758 | Mitey Infestation | 9 | completed | 5233.4 | 5570.1 | 336.7 |
| 5752 | Breaking Eggs | 9 | completed | 5570.7 | 5578.6 | 8.0 |
| 5751 | Venom Sacs | 9 | achieved | 5579.2 |  |  |
| 5697 | When the Gooing Gets Tough | 9 | completed | 5850.8 | 5867.5 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 5868.3 | 5871.5 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 5872.1 | 6140.8 | 268.7 |
| 5694 | Fragments of the Past | 9 | completed | 6142.3 | 6456.2 | 313.8 |
| 5695 | Powering the Fail-Safe | 9 | completed | 6456.8 | 6463.6 | 6.9 |
| 5696 | Terminated! | 9 | achieved | 6464.2 |  |  |
| 6887 | Out For Lunch | 9 | achieved | 6485.5 |  |  |
| 6888 | Kill Them All... for Science | 9 | completed | 6509.8 | 6888.9 | 379.1 |
| 6892 | Pincer Business | 9 | completed | 6889.5 | 6892.1 | 2.5 |
| 6598 | A Bad Snog | 9 | achieved | 6892.7 |  |  |
| 6890 | Lost In The Woods | 9 | completed | 7360.6 | 7365.4 | 4.8 |
| 6918 | Unnatural Selection | 10 | completed | 7366.4 | 7677.0 | 310.5 |
| 6910 | The Datacube Tells All | 10 | completed | 7677.7 | 7823.7 | 146.0 |
| 6911 | Creepy Origins | 10 | completed | 7824.3 | 7831.9 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 7832.5 | 7856.3 | 23.8 |
| 6913 | Seeing is Believing | 10 | achieved | 7856.9 |  |  |
| 6916 | Ultrasonic Barriers | 10 | completed | 7911.3 | 7923.6 | 12.3 |
| 6914 | Security Protocol | 10 | completed | 7924.4 | 8063.1 | 138.7 |
| 6915 | Antiquities Below the Soil | 10 | completed | 8063.9 | 8076.3 | 12.4 |
| 6917 | Power It Up | 10 | completed | 8076.9 | 8086.7 | 9.7 |
| 9764 | [Dungeon] Protogames Preparations | 10 | accepted | 8087.9 |  |  |
| 5509 | Hearts and Minds and Wings | 10 | completed | 8104.6 | 8105.9 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 8106.6 | 8233.3 | 126.7 |
| 5511 | Hostile Negotiations | 10 | achieved | 8233.9 |  |  |
| 5632 | Cause and Defect | 10 | completed | 8253.5 | 8262.7 | 9.2 |
| 5688 | Zamm in a Jam | 10 | completed | 8263.6 | 8768.1 | 504.5 |
| 3509 | An Aurin Infestation | 11 | completed | 8768.7 | 8827.7 | 58.9 |
| 5633 | Into the Wild | 11 | completed | 8828.3 | 8835.3 | 7.0 |
| 5634 | Wildwood Terraformer | 11 | accepted | 8835.9 |  |  |
| 3645 |  | 11 | accepted | 8907.2 |  |  |
| 5650 | The Guardian of the Grove | 11 | achieved | 8908.4 |  |  |
| 7047 | Mine Control | 11 | completed | 8974.0 | 8988.3 | 14.4 |
| 7031 | Augmentations for Analysis | 11 | achieved | 8989.3 |  |  |
| 6885 | Language of the Gods | 11 | achieved | 9032.3 |  |  |
| 6878 | Deciphering the Unknown | 11 | completed | 9060.0 | 9063.4 | 3.4 |
| 6879 | Blackout | 11 | completed | 9064.1 | 9092.7 | 28.6 |
| 6884 | Keep Them Separated | 11 | completed | 9093.3 | 9422.6 | 329.3 |
| 6880 | Fade from Black | 11 | completed | 9423.5 | 9478.2 | 54.7 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 9478.9 | 9551.3 | 72.4 |
| 6882 | Blinding Light | 11 | accepted | 9551.9 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 9587.1 | 9612.8 | 25.7 |
| 6648 | A Vigilant Defense | 12 | completed | 9613.8 | 9617.3 | 3.5 |
| 6649 | Into the Woods | 12 | completed | 9617.9 | 9624.1 | 6.1 |
| 6650 | Scientific Method | 12 | achieved | 9624.7 |  |  |
| 6654 | Blown Up with Darkfangs | 12 | completed | 9835.2 | 9839.5 | 4.3 |
| 6814 | Delayed Delivery | 12 | completed | 9840.2 | 9841.4 | 1.2 |
| 6806 | Quarantine Enforcement | 12 | completed | 9842.0 | 10006.0 | 164.0 |
| 6737 | An Act of Aggression | 12 | completed | 10026.3 | 10171.8 | 145.5 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 10172.4 | 10173.1 | 0.6 |
| 6612 | Sobering Up | 12 | accepted | 10173.7 |  |  |
| 6037 | Firewalker SOS | 12 | completed | 10183.3 | 10205.9 | 22.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 10206.6 | 10217.2 | 10.7 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 10218.0 | 10314.9 | 96.8 |
| 6047 | The Root of Treachery | 12 | achieved | 10315.6 |  |  |
| 6052 | Up in Flames | 12 | achieved | 10335.1 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 10358.0 | 10485.5 | 127.5 |
| 5881 | Conservation Efforts | 12 | completed | 10486.2 | 10536.3 | 50.1 |
| 5911 | Lost Mammodin | 12 | completed | 10537.0 | 10542.2 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 10542.8 | 10556.8 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 10557.4 | 10560.3 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 10560.9 | 10697.0 | 136.0 |
| 5922 | What Must Be Done | 12 | achieved | 10697.6 |  |  |
| 3622 | A Grave Threat | 13 | completed | 10736.1 | 10737.0 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 10737.6 | 10742.8 | 5.1 |
| 5925 | A Meeting in Darkness | 13 | achieved | 10743.4 |  |  |
| 3655 | Collecting Bones | 13 | completed | 10766.3 | 10778.5 | 12.2 |
| 3651 | Stick It to Them! | 13 | accepted | 10779.4 |  |  |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 10956.6 | 10958.6 | 2.0 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 10959.3 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 5866 A Daring Escape | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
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
| no_live_target | 3 | 5625  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [24795, 38565, 38567, 25451, 41216] near their spawns in world 22 |  |
| objective_stuck | 1 | 5625 Small Modifications | the objective didn't advance in three tries | kill [24795, 38565, 38567, 24266, 25451, 41216, 50855, 61555]; objective text: "Use the Aggression Enhancer and then kill Enhanced Pumera"; progress 375/1000 after 3 attempts (6 s last) |  |
| turn_in_refused | 1 | 5751 Venom Sacs | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5696 Terminated! | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6887 Out For Lunch | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6598 A Bad Snog | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6913 Seeing is Believing | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 9764 [Dungeon] Protogames Preparations | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5511 Hostile Negotiations | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [24439]; objective text: "Return the Eldan Power Crystals to the $m(creature=24439)"; progress 0/3 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 5650 The Guardian of the Grove | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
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
| event_not_finished | 1 |  | a joined public event didn't finish | public event 100 (Bloodfire Arena (Deradune, Bloodfire Beach)) joined but not finished in 4 minutes (units [11791, 11790]) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 96 (Bloodfire Blood Ritual (Deradune, Bloodfire Village)) joined but not finished in 4 minutes (units []) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 537 (The Lost Hive (Auroria)) joined but not finished in 4 minutes (units [56425]) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 484 (Kill the Vitara Elemental (Wilderrun)) joined but not finished in 4 minutes (units [49949]) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 201 (Battle For Sterling Lake (Ellevar)) joined but not finished in 4 minutes (units []) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1696 (type 0, object 283) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1697 (type 5, object 97) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1698 (type 4, object 63) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1699 (type 6, object 98) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1704 (type 5, object 99) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1720 (type 7, object 66) not completed |  |
| holdout_not_started | 1 |  | a holdout didn't start from its beacon | holdout 1727: activating beacon 31189 sent no ServerPathSoldierHoldoutStatus |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1727 (type 0, object 303) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1731 (type 6, object 101) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1732 (type 4, object 67) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1790 (type 4, object 68) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1792 (type 7, object 69) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1805 (type 0, object 315) not completed |  |

## Counters

- action_set_in_combat: 5
- action_set_updates: 8
- activations: 758
- amps_taken: 10
- bags_full: 296
- cast_refused_0x33: 497
- cast_refused_0xB6: 607
- cast_refused_0xD: 16
- cast_refused_0xF: 4
- casts: 6963
- client_packets_received: 244820
- combat_log_entries: 9994
- creatures_avoided: 7
- csi_answered: 54
- deaths: 38
- doors: 57
- equipped_upgrades: 3
- events_finished: 2
- events_joined: 7
- events_not_started: 1
- events_timeout: 5
- fight_notes: 40
- fight_seconds: 6879
- fight_secs_died: 123
- fight_secs_futile: 583
- fight_secs_killed: 5933
- fight_secs_timeout: 240
- fights_died: 13
- fights_futile: 43
- fights_killed: 380
- fights_timeout: 4
- fights_unfinished: 60
- group_quests_skipped: 8
- heals_cast: 543
- holdouts_ended: 6
- holocrypt_wakes: 24
- junk_deleted: 17
- kills: 380
- loot_granted: 811
- loot_offered: 815
- objective_attempts: 258
- path_missions_completed: 1
- path_missions_tried: 17
- purchases: 3
- quest_abilities_granted: 14
- quest_abilities_removed: 6
- quest_ability_casts: 40
- quests_completed: 94
- repairs: 6
- rest_heals: 281
- retreats: 17
- server_warnings_by_tag: {'Ability': 5, 'Challenge': 1, 'Terrain': 1}
- shields_cast: 68
- spells_started: 15799
- teleports: 74
- time_combat_s: 7073
- time_dialog_s: 575
- time_housekeeping_s: 8
- time_loot_s: 335
- time_overhead_s: 985
- time_pump_s: 14247
- time_recover_s: 2354
- time_side_s: 1293
- time_stuck_s: 447
- time_travel_s: 364
- time_using_s: 1474
- vacuums: 375
- xp_kill: 21742
- xp_kill_events: 386
- xp_other: 4632
- xp_quest: 31817
- xp_rest_bonus: 0
- zone_changes: 319
