# Day one: engineer (Dominion), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `3bcf46c0` |
| Race | human |
| Start | veteran |
| Result | stopped, level 13 of 15 |
| Runtime | 14450.6 s (budget 14400 s) |
| Quests | 99 completed of 139 attempted |
| Deaths | 41 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.5 |
| 4 | 200.9 |
| 5 | 1554.9 |
| 6 | 2483.5 |
| 7 | 3521.3 |
| 8 | 4520.5 |
| 9 | 5155.3 |
| 10 | 7128.9 |
| 11 | 8493.1 |
| 12 | 9727.1 |
| 13 | 10713.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 10.2 | 66.2 | 56.0 |
| 5856 | Find Artemis Zin | 3 | completed | 66.8 | 133.7 | 66.9 |
| 5857 | Eldan Insecurity | 3 | completed | 134.4 | 158.5 | 24.0 |
| 5867 | Rerouting Power | 3 | completed | 159.0 | 163.3 | 4.2 |
| 5868 | Enter the Station | 3 | completed | 163.8 | 169.2 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 169.8 | 170.6 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 171.7 | 172.5 | 0.8 |
| 6171 | Stand and Deliver | 3 | completed | 173.2 | 173.8 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 174.5 | 175.1 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 176.1 | 176.6 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 177.5 | 200.8 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 202.2 | 202.8 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 204.0 | 301.4 | 97.4 |
| 5860 | Automated Repairs | 4 | completed | 302.0 | 342.6 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 343.2 | 569.1 | 225.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 569.8 | 570.4 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 570.9 | 572.3 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 572.9 | 1365.3 | 792.4 |
| 5865 | Lost in the Fog | 5 | completed | 1366.0 | 1401.4 | 35.4 |
| 5864 | Unwelcome Guests | 5 | completed | 1422.1 | 1554.9 | 132.8 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1555.7 | 1556.4 | 0.7 |
| 5866 | A Daring Escape | 5 | achieved | 1558.3 |  |  |
| 9165 | The Amenities of Lightreach | 5 | completed | 2032.2 | 2043.5 | 11.2 |
| 6602 | First Impressions | 6 | completed | 2044.1 | 2044.7 | 0.6 |
| 6603 | Lightreach Mission | 6 | accepted | 2045.3 |  |  |
| 6607 | Heightened Security | 6 | achieved | 2046.0 |  |  |
| 6608 | Building Up the Mission | 6 | completed | 2136.7 | 2310.7 | 174.0 |
| 6609 | Mysteries from the Lake | 6 | completed | 2311.5 | 2314.2 | 2.7 |
| 6610 | Glitterfur Assistance | 6 | achieved | 2315.1 |  |  |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2469.6 | 2483.5 | 14.0 |
| 6785 | Boon of Hydris | 6 | completed | 2484.6 | 2489.1 | 4.5 |
| 9453 | Venture into Deradune! | 6 | completed | 2490.3 | 2491.6 | 1.4 |
| 3165 | Bloodrush | 6 | achieved | 2492.2 |  |  |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2593.9 | 2600.4 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 2600.9 | 2601.5 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2602.1 | 2603.9 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2604.6 | 2607.4 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | achieved | 2608.2 |  |  |
| 3177 | Garr Wrestler | 6 | completed | 2610.3 | 2839.8 | 229.5 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | achieved | 2840.5 |  |  |
| 3295 | Survival of the Fittest | 6 | completed | 2857.8 | 2859.9 | 2.1 |
| 5420 | Fights of Passage | 6 | achieved | 2860.7 |  |  |
| 3297 | Eaten! | 7 | achieved | 2878.1 |  |  |
| 3302 | Mojo Moodies | 7 | completed | 2896.9 | 3019.1 | 122.2 |
| 3304 | Tamolo's Necromojo | 7 | achieved | 3036.0 |  |  |
| 5444 | Explosive Mammodin | 7 | achieved | 3072.3 |  |  |
| 3179 | Totem Raider | 7 | completed | 3098.7 | 3107.3 | 8.6 |
| 6334 | Surface-to-Air | 7 | achieved | 3108.4 |  |  |
| 6593 | Spirits To Tend | 7 | completed | 3129.6 | 3146.3 | 16.7 |
| 6592 | Mouths To Feed  | 7 | achieved | 3146.9 |  |  |
| 6594 | Hearts To Grow | 7 | achieved | 3280.8 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 3305.6 | 3306.2 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | achieved | 3307.4 |  |  |
| 5625 | Small Modifications | 9 | completed | 3325.6 | 3556.0 | 230.4 |
| 6599 | Shrine of the Masters | 8 | completed | 3558.5 | 3559.1 | 0.6 |
| 6582 | Dangerous Highlands | 8 | achieved | 3560.0 |  |  |
| 6583 | The Tooth that Bites Last  | 8 | completed | 3839.4 | 3857.8 | 18.4 |
| 6581 | Better Than This | 8 | achieved | 3858.4 |  |  |
| 6584 | Tracking Mistclaw | 8 | achieved | 3900.6 |  |  |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3934.8 | 3951.5 | 16.7 |
| 5752 | Breaking Eggs | 9 | completed | 3952.1 | 3972.1 | 20.0 |
| 5751 | Venom Sacs | 9 | achieved | 3972.7 |  |  |
| 5714 | Turn Up the Heat | 9 | completed | 4243.6 | 4521.2 | 277.7 |
| 5758 | Mitey Infestation | 9 | completed | 4521.8 | 4783.7 | 261.9 |
| 5693 | Into the Lab Below | 9 | completed | 4784.4 | 4787.7 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 4788.3 | 5043.8 | 255.5 |
| 5694 | Fragments of the Past | 9 | completed | 5045.3 | 5114.7 | 69.4 |
| 5695 | Powering the Fail-Safe | 9 | completed | 5115.3 | 5122.2 | 6.9 |
| 5696 | Terminated! | 9 | achieved | 5122.8 |  |  |
| 5627 | Rogue Razortails | 9 | completed | 5148.0 | 5155.3 | 7.3 |
| 5626 | The Carnivorizor | 9 | achieved | 5156.1 |  |  |
| 7016 |  | 9 | completed | 5214.0 | 5215.2 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 5216.4 | 5225.3 | 8.9 |
| 6887 | Out For Lunch | 9 | achieved | 5225.9 |  |  |
| 6888 | Kill Them All... for Science | 9 | completed | 5250.1 | 5666.4 | 416.3 |
| 6892 | Pincer Business | 9 | completed | 5667.0 | 5669.5 | 2.5 |
| 6598 | A Bad Snog | 9 | achieved | 5670.1 |  |  |
| 6918 | Unnatural Selection | 10 | completed | 6285.5 | 6817.6 | 532.0 |
| 6910 | The Datacube Tells All | 10 | completed | 6818.3 | 7120.7 | 302.4 |
| 6911 | Creepy Origins | 10 | completed | 7121.3 | 7128.9 | 7.7 |
| 6912 | Lost in Translation | 10 | completed | 7129.7 | 7149.3 | 19.6 |
| 6913 | Seeing is Believing | 10 | achieved | 7149.9 |  |  |
| 6916 | Ultrasonic Barriers | 10 | completed | 7228.0 | 7240.3 | 12.2 |
| 6914 | Security Protocol | 10 | completed | 7240.9 | 7391.2 | 150.3 |
| 6915 | Antiquities Below the Soil | 10 | completed | 7392.0 | 7418.3 | 26.3 |
| 6917 | Power It Up | 10 | completed | 7418.9 | 7440.6 | 21.7 |
| 9764 | [Dungeon] Protogames Preparations | 10 | accepted | 7441.8 |  |  |
| 5509 | Hearts and Minds and Wings | 10 | completed | 7458.5 | 7459.8 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 7460.4 | 7588.2 | 127.8 |
| 5511 | Hostile Negotiations | 10 | achieved | 7588.8 |  |  |
| 5632 | Cause and Defect | 10 | completed | 7610.4 | 7632.0 | 21.7 |
| 5688 | Zamm in a Jam | 10 | completed | 7633.0 | 8157.1 | 524.2 |
| 3509 | An Aurin Infestation | 11 | completed | 8157.8 | 8244.1 | 86.3 |
| 5633 | Into the Wild | 11 | completed | 8244.7 | 8251.6 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | accepted | 8252.2 |  |  |
| 5650 | The Guardian of the Grove | 11 | achieved | 8330.3 |  |  |
| 3645 |  | 11 | accepted | 8400.7 |  |  |
| 7047 | Mine Control | 11 | completed | 8401.9 | 8416.2 | 14.3 |
| 7031 | Augmentations for Analysis | 11 | achieved | 8417.2 |  |  |
| 6885 | Language of the Gods | 11 | achieved | 8462.0 |  |  |
| 6878 | Deciphering the Unknown | 11 | completed | 8489.8 | 8493.1 | 3.3 |
| 6879 | Blackout | 11 | completed | 8493.9 | 8532.7 | 38.8 |
| 6884 | Keep Them Separated | 11 | completed | 8533.3 | 8886.5 | 353.2 |
| 6880 | Fade from Black | 11 | completed | 8887.4 | 8923.9 | 36.5 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 8924.5 | 8993.2 | 68.7 |
| 6882 | Blinding Light | 11 | accepted | 8993.8 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 9027.4 | 9051.6 | 24.3 |
| 6648 | A Vigilant Defense | 12 | completed | 9052.6 | 9059.0 | 6.4 |
| 6649 | Into the Woods | 12 | completed | 9059.7 | 9127.0 | 67.3 |
| 6650 | Scientific Method | 12 | achieved | 9127.6 |  |  |
| 6654 | Blown Up with Darkfangs | 12 | completed | 9354.0 | 9364.3 | 10.4 |
| 6814 | Delayed Delivery | 12 | completed | 9365.0 | 9366.1 | 1.2 |
| 6806 | Quarantine Enforcement | 12 | completed | 9366.8 | 9595.5 | 228.7 |
| 6737 | An Act of Aggression | 12 | completed | 9596.5 | 9727.1 | 130.6 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 9727.9 | 9728.5 | 0.6 |
| 6612 | Sobering Up | 12 | accepted | 9729.1 |  |  |
| 6037 | Firewalker SOS | 12 | completed | 9740.7 | 9765.3 | 24.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 9765.9 | 9776.6 | 10.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 9777.2 | 9853.5 | 76.4 |
| 6047 | The Root of Treachery | 12 | achieved | 9854.3 |  |  |
| 6052 | Up in Flames | 12 | achieved | 9873.7 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 9906.6 | 10036.0 | 129.4 |
| 5881 | Conservation Efforts | 12 | completed | 10036.7 | 10048.3 | 11.7 |
| 5911 | Lost Mammodin | 12 | completed | 10049.0 | 10054.2 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 10054.8 | 10068.7 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 10069.3 | 10072.2 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 10072.8 | 10209.9 | 137.0 |
| 5922 | What Must Be Done | 12 | achieved | 10210.5 |  |  |
| 3622 | A Grave Threat | 13 | completed | 10262.8 | 10263.6 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 10264.3 | 10275.4 | 11.1 |
| 5925 | A Meeting in Darkness | 13 | achieved | 10276.0 |  |  |
| 3655 | Collecting Bones | 13 | completed | 10298.9 | 10319.1 | 20.2 |
| 3651 | Stick It to Them! | 13 | achieved | 10320.0 |  |  |
| 5916 | Emergency Support | 13 | completed | 10583.9 | 10585.8 | 1.8 |
| 5917 | Getting the Band Back Together | 13 | completed | 10586.4 | 10591.7 | 5.3 |
| 5972 | Find Lady Zin | 13 | completed | 10592.4 | 10593.0 | 0.6 |
| 5918 | Eldan Decryption | 13 | completed | 10593.6 | 10600.8 | 7.2 |
| 5919 | Hostile Acquisitions | 13 | completed | 10601.4 | 10611.7 | 10.3 |
| 5920 | Unlocking the Gate | 13 | achieved | 10612.4 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| turn_in_refused | 1 | 5866 A Daring Escape | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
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
| turn_in_refused | 1 | 5501 Dark Moodie Magic | the server didn't complete the quest | no ServerQuestStateChange Completed | [#343](https://github.com/jrimmer/bezgelor/issues/343) |
| turn_in_refused | 1 | 6582 Dangerous Highlands | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6581 Better Than This | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6584 Tracking Mistclaw | the server didn't complete the quest | no ServerQuestStateChange Completed | [#344](https://github.com/jrimmer/bezgelor/issues/344) |
| turn_in_refused | 1 | 5751 Venom Sacs | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5696 Terminated! | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5626 The Carnivorizor | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6887 Out For Lunch | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6598 A Bad Snog | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 6913 Seeing is Believing | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 9764 [Dungeon] Protogames Preparations | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5511 Hostile Negotiations | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [24439]; objective text: "Return the Eldan Power Crystals to the $m(creature=24439)"; progress 0/3 after 3 attempts (0 s last) |  |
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
| turn_in_refused | 1 | 3651 Stick It to Them! | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| turn_in_refused | 1 | 5920 Unlocking the Gate | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 96 (Bloodfire Blood Ritual (Deradune, Bloodfire Village)) joined but not finished in 4 minutes (units []) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 100 (Bloodfire Arena (Deradune, Bloodfire Beach)) joined but not finished in 4 minutes (units [11791, 11790]) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 537 (The Lost Hive (Auroria)) joined but not finished in 4 minutes (units [56425]) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 484 (Kill the Vitara Elemental (Wilderrun)) joined but not finished in 4 minutes (units [49949]) |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 201 (Battle For Sterling Lake (Ellevar)) joined but not finished in 4 minutes (units []) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1696 (type 0, object 283) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1697 (type 5, object 97) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1698 (type 4, object 63) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1699 (type 6, object 98) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1704 (type 5, object 99) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1720 (type 7, object 66) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1727 (type 0, object 303) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1731 (type 6, object 101) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1732 (type 4, object 67) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1790 (type 4, object 68) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1792 (type 7, object 69) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1805 (type 0, object 315) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1832 (type 5, object 106) not completed |  |

## Counters

- action_set_in_combat: 6
- action_set_updates: 8
- activations: 707
- amps_taken: 10
- bags_full: 276
- cast_refused_0x33: 93
- cast_refused_0xD: 176
- cast_refused_0xF: 12
- casts: 4845
- client_packets_received: 339884
- combat_log_entries: 16430
- creatures_avoided: 7
- csi_answered: 55
- deaths: 41
- doors: 55
- equipped_upgrades: 4
- events_finished: 2
- events_joined: 7
- events_not_started: 1
- events_timeout: 5
- fight_notes: 23
- fight_seconds: 5610
- fight_secs_died: 216
- fight_secs_killed: 4974
- fight_secs_timeout: 420
- fights_died: 16
- fights_killed: 412
- fights_timeout: 7
- fights_unfinished: 23
- group_quests_skipped: 8
- holdouts_ended: 7
- holocrypt_wakes: 26
- junk_deleted: 9
- kills: 412
- loot_granted: 820
- loot_offered: 823
- objective_attempts: 268
- path_missions_completed: 3
- path_missions_tried: 17
- purchases: 3
- quest_abilities_granted: 9
- quest_abilities_removed: 8
- quest_ability_casts: 58
- quests_completed: 99
- repairs: 8
- retreats: 17
- server_warnings_by_tag: {'Ability': 6, 'Terrain': 1}
- spells_started: 20426
- teleports: 84
- time_combat_s: 5797
- time_dialog_s: 609
- time_housekeeping_s: 8
- time_loot_s: 349
- time_overhead_s: 651
- time_pump_s: 14236
- time_recover_s: 3243
- time_side_s: 1457
- time_stuck_s: 218
- time_travel_s: 376
- time_using_s: 1962
- vacuums: 404
- xp_kill: 23284
- xp_kill_events: 394
- xp_other: 4328
- xp_quest: 34451
- xp_rest_bonus: 0
- zone_changes: 320
