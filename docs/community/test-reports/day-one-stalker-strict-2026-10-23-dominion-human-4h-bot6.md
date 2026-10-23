# Day one: stalker (Dominion), strict mode, 2026-10-23

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `33a035f8` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 14413.0 s (budget 14400 s) |
| Quests | 172 completed of 179 attempted |
| Deaths | 15 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.1 |
| 4 | 198.6 |
| 5 | 845.9 |
| 6 | 1463.9 |
| 7 | 1695.5 |
| 8 | 2016.0 |
| 9 | 2529.4 |
| 10 | 3008.3 |
| 11 | 3438.5 |
| 12 | 4158.7 |
| 13 | 6481.4 |
| 14 | 11939.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 9.7 | 60.5 | 50.8 |
| 5856 | Find Artemis Zin | 3 | completed | 61.1 | 131.6 | 70.5 |
| 5857 | Eldan Insecurity | 3 | completed | 132.2 | 156.1 | 23.9 |
| 5867 | Rerouting Power | 3 | completed | 156.7 | 161.0 | 4.3 |
| 5868 | Enter the Station | 3 | completed | 161.5 | 167.0 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 167.5 | 168.3 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 169.4 | 170.1 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 170.8 | 171.5 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 172.2 | 172.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 173.8 | 174.3 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 175.2 | 198.4 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 199.9 | 200.5 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 201.6 | 281.0 | 79.4 |
| 5860 | Automated Repairs | 4 | completed | 281.7 | 322.4 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 322.9 | 533.8 | 210.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 534.4 | 534.9 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 535.5 | 536.9 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 537.5 | 671.8 | 134.3 |
| 5865 | Lost in the Fog | 5 | completed | 672.5 | 707.9 | 35.4 |
| 5864 | Unwelcome Guests | 5 | completed | 709.6 | 845.9 | 136.3 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 846.7 | 847.2 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 848.9 | 1211.2 | 362.3 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1213.1 | 1224.1 | 11.1 |
| 6602 | First Impressions | 6 | completed | 1224.8 | 1225.4 | 0.6 |
| 6603 | Lightreach Mission | 6 | completed | 1226.0 | 1468.1 | 242.1 |
| 6607 | Heightened Security | 6 | completed | 1226.6 | 1300.8 | 74.2 |
| 6608 | Building Up the Mission | 6 | completed | 1302.6 | 1463.9 | 161.3 |
| 6609 | Mysteries from the Lake | 6 | completed | 1464.7 | 1467.5 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1469.5 | 1478.5 | 9.1 |
| 6605 | Against All Odds | 6 | completed | 1479.1 | 1483.1 | 4.0 |
| 6606 | Recognition of Faith | 6 | completed | 1483.7 | 1487.0 | 3.2 |
| 10069 | Support Training: Tanking | 6 | completed | 1489.1 | 1507.6 | 18.4 |
| 6785 | Boon of Hydris | 6 | completed | 1508.5 | 1512.6 | 4.1 |
| 6610 | Glitterfur Assistance | 6 | completed | 1513.8 | 1604.1 | 90.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1606.0 | 1619.9 | 13.9 |
| 9453 | Venture into Deradune! | 6 | completed | 1621.1 | 1622.4 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 1623.0 | 1694.6 | 71.6 |
| 3167 | Scent of Blood | 6 | completed | 1696.2 | 1730.5 | 34.3 |
| 3170 | Blood for Blood | 6 | completed | 1731.1 | 1740.2 | 9.0 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1741.6 | 1748.0 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 1748.6 | 1749.2 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1749.8 | 1751.6 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1752.2 | 1755.0 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1755.9 | 1758.0 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1759.6 | 1761.0 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1762.2 | 1764.4 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1765.1 | 1766.9 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1767.7 | 1867.5 | 99.8 |
| 3297 | Eaten! | 7 | completed | 1868.1 | 1870.9 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 1872.5 | 1873.4 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 1874.0 | 1997.8 | 123.8 |
| 3304 | Tamolo's Necromojo | 7 | completed | 1998.4 | 2017.0 | 18.6 |
| 5799 | The Staff and the Shaman | 7 | completed | 2017.9 | 2018.9 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2019.9 | 2030.5 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 2031.5 | 2040.1 | 8.6 |
| 6334 | Surface-to-Air | 7 | completed | 2041.2 | 2044.8 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 2046.8 | 2052.1 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 2054.7 | 2071.5 | 16.7 |
| 6592 | Mouths To Feed  | 7 | completed | 2072.1 | 2126.1 | 54.0 |
| 6594 | Hearts To Grow | 7 | completed | 2126.9 | 2135.7 | 8.8 |
| 6779 | No Refunds | 7 | completed | 2136.8 | 2139.4 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2140.0 | 2145.4 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2147.8 | 2148.4 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2149.0 | 2161.3 | 12.3 |
| 6588 | Fair Trade | 7 | completed | 2162.2 | 2282.5 | 120.3 |
| 6589 | Treacherous Territory | 7 | completed | 2283.6 | 2285.0 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2285.6 | 2303.1 | 17.5 |
| 6591 | The Face of Justice | 7 | accepted | 2303.7 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2317.4 | 2318.0 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2318.7 | 2336.6 | 17.9 |
| 6582 | Dangerous Highlands | 8 | completed | 2337.4 | 2529.2 | 191.9 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2530.1 | 2540.7 | 10.6 |
| 6581 | Better Than This | 8 | completed | 2541.3 | 2567.8 | 26.4 |
| 6599 | Shrine of the Masters | 8 | completed | 2569.0 | 2569.6 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2570.8 | 2572.8 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 2574.2 | 2574.9 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2575.5 | 2576.5 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2577.1 | 2638.5 | 61.4 |
| 5607 | Capture the Mercenary | 8 | completed | 2639.1 | 2645.4 | 6.3 |
| 5608 | What's Mine is Mine | 8 | completed | 2646.9 | 2686.4 | 39.5 |
| 3163 | A Captive Audience | 8 | completed | 2687.9 | 2690.6 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 2691.2 | 2692.0 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 2692.8 | 2696.2 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 2696.8 | 2723.0 | 26.1 |
| 3507 | Chua Troubles | 9 | completed | 2724.5 | 2725.7 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 2726.3 | 2727.2 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 2727.8 | 2874.5 | 146.7 |
| 5758 | Mitey Infestation | 9 | completed | 2875.1 | 2987.7 | 112.6 |
| 5752 | Breaking Eggs | 9 | completed | 2988.3 | 3008.3 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 3009.1 | 3115.9 | 106.8 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3117.4 | 3134.1 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 3134.9 | 3138.1 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3138.8 | 3244.6 | 105.8 |
| 5694 | Fragments of the Past | 9 | completed | 3246.1 | 3277.4 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 3278.0 | 3284.9 | 6.9 |
| 5696 | Terminated! | 9 | completed | 3285.5 | 3294.6 | 9.1 |
| 5625 | Small Modifications | 9 | completed | 3296.0 | 3373.8 | 77.8 |
| 5626 | The Carnivorizor | 9 | completed | 3374.4 | 3416.3 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 3417.1 | 3424.4 | 7.3 |
| 5628 | Huge Success! | 9 | completed | 3425.0 | 3438.2 | 13.2 |
| 7016 |  | 9 | completed | 3439.8 | 3440.7 | 1.0 |
| 6890 | Lost In The Woods | 9 | completed | 3442.0 | 3451.0 | 9.0 |
| 6887 | Out For Lunch | 9 | completed | 3451.6 | 3460.3 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 3462.2 | 3626.1 | 163.9 |
| 6892 | Pincer Business | 9 | completed | 3626.8 | 3629.3 | 2.5 |
| 6891 | Bug Zapper | 9 | completed | 3629.9 | 3635.0 | 5.1 |
| 6889 | Better, Faster, Stronger | 9 | completed | 3635.7 | 3642.1 | 6.5 |
| 6597 | Raving Ravenok | 9 | completed | 3644.2 | 3653.6 | 9.4 |
| 6598 | A Bad Snog | 9 | completed | 3655.7 | 3843.7 | 188.0 |
| 6893 | Egg-Septional Coordination | 9 | completed | 3846.0 | 3870.0 | 24.1 |
| 6908 | Exciting Discoveries | 10 | completed | 3871.1 | 3872.2 | 1.2 |
| 6910 | The Datacube Tells All | 10 | completed | 3872.9 | 3983.5 | 110.6 |
| 6911 | Creepy Origins | 10 | completed | 3984.2 | 3991.9 | 7.7 |
| 6912 | Lost in Translation | 10 | completed | 3992.5 | 4012.2 | 19.7 |
| 6913 | Seeing is Believing | 10 | completed | 4012.8 | 4048.0 | 35.2 |
| 6916 | Ultrasonic Barriers | 10 | completed | 4049.9 | 4062.4 | 12.5 |
| 6914 | Security Protocol | 10 | completed | 4063.0 | 4159.7 | 96.7 |
| 6915 | Antiquities Below the Soil | 10 | completed | 4160.6 | 4187.2 | 26.6 |
| 6917 | Power It Up | 10 | completed | 4187.8 | 4209.6 | 21.7 |
| 6918 | Unnatural Selection | 10 | completed | 4211.3 | 4414.1 | 202.8 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 4415.3 | 4415.9 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 4418.4 | 4419.7 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 4420.4 | 4502.7 | 82.3 |
| 5511 | Hostile Negotiations | 10 | completed | 4503.3 | 4509.0 | 5.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 4509.8 | 4510.6 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 4511.2 | 5377.3 | 866.1 |
| 5519 | Picking up the Pieces  | 10 | completed | 5378.0 | 5389.4 | 11.5 |
| 5513 | Challenge the Strongest | 10 | completed | 5390.3 | 5466.7 | 76.3 |
| 5514 | Innovative Methods | 10 | completed | 5486.3 | 5538.3 | 52.0 |
| 5515 | Secrets of the Falkrin | 10 | completed | 5557.9 | 5632.0 | 74.1 |
| 5632 | Cause and Defect | 10 | completed | 5652.4 | 5712.2 | 59.8 |
| 5688 | Zamm in a Jam | 10 | completed | 5732.1 | 6283.1 | 551.0 |
| 3509 | An Aurin Infestation | 11 | completed | 6283.7 | 6361.3 | 77.6 |
| 5633 | Into the Wild | 11 | completed | 6361.9 | 6368.9 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | accepted | 6369.5 |  |  |
| 3645 |  | 11 | accepted | 6463.9 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 6465.1 | 6484.4 | 19.3 |
| 5521 | Primal Air Energies | 11 | completed | 6485.8 | 6500.9 | 15.1 |
| 5520 | Demoralize Them | 11 | completed | 6501.7 | 6522.1 | 20.4 |
| 6878 | Deciphering the Unknown | 11 | completed | 6523.5 | 6613.5 | 90.0 |
| 6879 | Blackout | 11 | completed | 6614.3 | 6653.6 | 39.3 |
| 6884 | Keep Them Separated | 11 | completed | 6654.4 | 7732.3 | 1077.9 |
| 6885 | Language of the Gods | 11 | completed | 7752.1 | 7898.2 | 146.1 |
| 6880 | Fade from Black | 11 | completed | 7918.4 | 8116.9 | 198.4 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 8136.7 | 8373.3 | 236.5 |
| 6882 | Blinding Light | 11 | accepted | 8393.1 |  |  |
| 7047 | Mine Control | 11 | completed | 8598.7 | 8651.6 | 52.9 |
| 7031 | Augmentations for Analysis | 11 | completed | 8671.9 | 8699.2 | 27.4 |
| 6656 | Baiting the Giant | 12 | completed | 8719.7 | 8861.9 | 142.2 |
| 6648 | A Vigilant Defense | 12 | completed | 8882.1 | 8965.3 | 83.2 |
| 6649 | Into the Woods | 12 | accepted | 8985.1 |  |  |
| 6806 | Quarantine Enforcement | 12 | completed | 9061.7 | 9216.6 | 154.9 |
| 6737 | An Act of Aggression | 12 | completed | 9236.8 | 10034.2 | 797.4 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 10054.0 | 10073.8 | 19.8 |
| 6612 | Sobering Up | 12 | completed | 10093.6 | 10219.5 | 125.9 |
| 6615 | Ravenok Menace | 12 | completed | 10239.3 | 11147.5 | 908.2 |
| 6613 | Locating the Crash Site | 12 | completed | 11167.3 | 11315.6 | 148.3 |
| 6617 | Identifying the Deceased | 12 | completed | 11335.4 | 11401.4 | 66.0 |
| 6644 | Copperworth Village | 12 | completed | 11421.3 | 11567.2 | 145.9 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 11587.1 | 11926.4 | 339.4 |
| 6734 | Knock Knock | 12 | completed | 11927.2 | 11939.4 | 12.2 |
| 6632 | Tall Tales | 12 | completed | 11940.4 | 11941.6 | 1.2 |
| 6636 | Ikthian Insights | 12 | completed | 11942.5 | 11961.9 | 19.4 |
| 6634 | Unidentified Flying Object | 12 | completed | 11962.7 | 11970.2 | 7.5 |
| 6635 | Dead End | 12 | completed | 11971.8 | 12377.4 | 405.6 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 12397.6 | 12446.3 | 48.7 |
| 6814 | Delayed Delivery | 12 | completed | 12466.1 | 12486.5 | 20.4 |
| 6616 | Scaring the Scavengers | 12 | completed | 12506.8 | 12557.3 | 50.5 |
| 6037 | Firewalker SOS | 12 | completed | 12577.9 | 12659.5 | 81.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 12679.4 | 12785.9 | 106.5 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 12805.7 | 13386.5 | 580.8 |
| 6047 | The Root of Treachery | 12 | completed | 13406.4 | 13468.0 | 61.6 |
| 6052 | Up in Flames | 12 | achieved | 13469.3 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 13525.9 | 14162.2 | 636.4 |
| 5881 | Conservation Efforts | 12 | completed | 14163.0 | 14176.1 | 13.1 |
| 5911 | Lost Mammodin | 12 | completed | 14177.0 | 14182.7 | 5.7 |
| 5914 | Delivering the Bad News | 12 | completed | 14183.5 | 14198.4 | 14.9 |
| 5915 | Poacher Hunt | 12 | completed | 14199.3 | 14202.5 | 3.2 |
| 5921 | Hunters Become Hunted | 12 | achieved | 14203.3 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [11492]; objective text: "Deactivate the $(creature=11492)"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6649 Into the Woods | the objective didn't advance in three tries | activate [30770]; objective text: "Find $(creature=30770)"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 6052 Up in Flames | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |

## Counters

- action_set_dead_retry: 3
- action_set_in_combat: 191
- action_set_updates: 7
- activations: 411
- amps_taken: 9
- bags_equipped: 1
- bags_full: 279
- cast_refused_0x35: 378
- cast_refused_0xB6: 216
- cast_refused_0xD: 72
- cast_refused_0xF: 5
- casts: 4781
- client_packets_received: 241711
- combat_log_entries: 11599
- csi_answered: 69
- deaths: 15
- doors: 44
- equipped_upgrades: 19
- events_not_started: 1
- fight_notes: 10
- fight_seconds: 2851
- fight_secs_died: 23
- fight_secs_futile: 74
- fight_secs_goal: 9
- fight_secs_killed: 2745
- fights_died: 4
- fights_futile: 6
- fights_goal: 2
- fights_killed: 372
- fights_unfinished: 12
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 7
- items_discarded: 265
- items_sold: 55
- junk_deleted: 197
- kills: 372
- loot_granted: 747
- loot_offered: 747
- objective_attempts: 341
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 17
- quests_completed: 172
- repairs: 3
- retreats: 5
- server_warnings_by_tag: {'Ability': 194, 'Terrain': 2}
- spells_started: 11904
- teleports: 52
- time_combat_s: 3046
- time_dialog_s: 110
- time_housekeeping_s: 93
- time_loot_s: 306
- time_overhead_s: 665
- time_pump_s: 14201
- time_recover_s: 8557
- time_side_s: 79
- time_stuck_s: 30
- time_travel_s: 370
- time_using_s: 1187
- training_room_entries: 1
- turn_in_room_made: 4
- vacuums: 366
- xp_kill: 26025
- xp_kill_events: 372
- xp_other: 456
- xp_quest: 61001
- xp_rest_bonus: 0
- zone_changes: 342
