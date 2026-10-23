# Day one: warrior (Dominion), strict mode, 2026-10-23

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `33a035f8` |
| Race | human |
| Start | veteran |
| Result | stopped, level 14 of 15 |
| Runtime | 14460.3 s (budget 14400 s) |
| Quests | 164 completed of 173 attempted |
| Deaths | 15 |

## Reproduce

```bash
DAY_ONE_CLASSES=warrior DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.8 |
| 4 | 286.9 |
| 5 | 1572.4 |
| 6 | 2086.2 |
| 7 | 2292.2 |
| 8 | 2562.4 |
| 9 | 3051.1 |
| 10 | 3654.1 |
| 11 | 4261.7 |
| 12 | 5198.0 |
| 13 | 6820.4 |
| 14 | 12474.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 9.4 | 93.8 | 84.3 |
| 5856 | Find Artemis Zin | 3 | completed | 94.3 | 219.7 | 125.4 |
| 5857 | Eldan Insecurity | 3 | completed | 220.5 | 244.5 | 24.0 |
| 5867 | Rerouting Power | 3 | completed | 245.0 | 249.3 | 4.3 |
| 5868 | Enter the Station | 3 | completed | 249.9 | 255.3 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 255.9 | 256.6 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 257.8 | 258.5 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 259.1 | 259.8 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 260.6 | 261.1 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 262.1 | 262.7 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 263.5 | 286.8 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 288.2 | 288.8 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 290.0 | 541.0 | 251.0 |
| 5860 | Automated Repairs | 4 | completed | 541.7 | 582.4 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 582.9 | 879.3 | 296.4 |
| 5861 | Unlocking Knowledge | 4 | completed | 880.2 | 880.8 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 881.3 | 882.7 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 883.3 | 1187.2 | 303.9 |
| 5865 | Lost in the Fog | 5 | completed | 1188.0 | 1223.4 | 35.4 |
| 5864 | Unwelcome Guests | 5 | completed | 1244.1 | 1570.6 | 326.6 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1573.1 | 1573.7 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1575.4 | 1884.1 | 308.7 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1886.1 | 1897.2 | 11.1 |
| 6602 | First Impressions | 6 | completed | 1897.8 | 1898.5 | 0.7 |
| 6603 | Lightreach Mission | 6 | completed | 1899.1 | 2090.5 | 191.4 |
| 6607 | Heightened Security | 6 | completed | 1899.8 | 1950.8 | 51.0 |
| 6608 | Building Up the Mission | 6 | completed | 1952.5 | 2086.2 | 133.7 |
| 6609 | Mysteries from the Lake | 6 | completed | 2087.1 | 2089.7 | 2.7 |
| 6604 | Vigilance | 6 | completed | 2091.9 | 2101.0 | 9.1 |
| 6605 | Against All Odds | 6 | completed | 2101.6 | 2105.5 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 2106.2 | 2109.5 | 3.3 |
| 10069 | Support Training: Tanking | 6 | completed | 2111.6 | 2132.1 | 20.5 |
| 6785 | Boon of Hydris | 6 | completed | 2133.0 | 2137.2 | 4.1 |
| 6610 | Glitterfur Assistance | 6 | completed | 2138.4 | 2217.1 | 78.8 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2219.0 | 2232.9 | 13.9 |
| 9453 | Venture into Deradune! | 6 | completed | 2234.1 | 2235.4 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 2236.0 | 2291.3 | 55.3 |
| 3167 | Scent of Blood | 6 | completed | 2292.9 | 2315.7 | 22.8 |
| 3170 | Blood for Blood | 6 | completed | 2316.3 | 2324.9 | 8.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2326.4 | 2332.7 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 2333.3 | 2334.0 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2334.6 | 2336.4 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2337.0 | 2339.8 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2340.7 | 2342.8 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2344.4 | 2345.9 | 1.5 |
| 3295 | Survival of the Fittest | 6 | completed | 2347.1 | 2349.2 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 2350.0 | 2351.8 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2352.6 | 2447.6 | 95.0 |
| 3297 | Eaten! | 7 | completed | 2448.2 | 2451.1 | 2.9 |
| 3316 | Blasphemous Moodies | 7 | completed | 2452.7 | 2453.6 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2454.2 | 2550.5 | 96.3 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2551.2 | 2563.6 | 12.4 |
| 5799 | The Staff and the Shaman | 7 | completed | 2564.4 | 2565.3 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2566.4 | 2577.1 | 10.7 |
| 3179 | Totem Raider | 7 | completed | 2578.2 | 2586.8 | 8.7 |
| 6334 | Surface-to-Air | 7 | completed | 2588.0 | 2591.7 | 3.7 |
| 6485 | Unstable Accelerite | 7 | completed | 2593.7 | 2599.2 | 5.5 |
| 6593 | Spirits To Tend | 7 | completed | 2601.8 | 2618.6 | 16.8 |
| 6592 | Mouths To Feed  | 7 | completed | 2619.2 | 2683.2 | 63.9 |
| 6594 | Hearts To Grow | 7 | completed | 2684.0 | 2692.9 | 8.9 |
| 6779 | No Refunds | 7 | completed | 2694.0 | 2696.6 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2697.2 | 2702.7 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2705.2 | 2705.8 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2706.4 | 2718.8 | 12.4 |
| 6588 | Fair Trade | 7 | completed | 2719.6 | 2840.7 | 121.1 |
| 6589 | Treacherous Territory | 7 | completed | 2841.8 | 2843.2 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2843.8 | 2861.4 | 17.6 |
| 6591 | The Face of Justice | 7 | accepted | 2862.0 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2875.8 | 2876.4 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2877.1 | 2890.3 | 13.3 |
| 6582 | Dangerous Highlands | 8 | completed | 2891.1 | 3050.8 | 159.7 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 3051.9 | 3065.4 | 13.5 |
| 6581 | Better Than This | 8 | completed | 3066.0 | 3092.5 | 26.5 |
| 6599 | Shrine of the Masters | 8 | completed | 3093.7 | 3094.3 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 3095.5 | 3097.6 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 3099.0 | 3099.7 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 3100.3 | 3101.4 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 3102.0 | 3179.3 | 77.3 |
| 5607 | Capture the Mercenary | 8 | completed | 3179.9 | 3186.3 | 6.3 |
| 5608 | What's Mine is Mine | 8 | completed | 3187.8 | 3247.8 | 60.0 |
| 3163 | A Captive Audience | 8 | completed | 3249.3 | 3252.0 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3252.6 | 3253.4 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3254.3 | 3257.7 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 3258.3 | 3284.6 | 26.2 |
| 3507 | Chua Troubles | 9 | completed | 3286.1 | 3287.3 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 3287.9 | 3288.8 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 3289.5 | 3443.1 | 153.6 |
| 5758 | Mitey Infestation | 9 | completed | 3443.7 | 3633.5 | 189.8 |
| 5752 | Breaking Eggs | 9 | completed | 3634.1 | 3654.1 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 3654.9 | 3824.1 | 169.2 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3825.6 | 3842.3 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 3843.1 | 3846.3 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3846.9 | 4007.9 | 161.0 |
| 5694 | Fragments of the Past | 9 | completed | 4009.5 | 4040.8 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 4041.4 | 4048.3 | 6.9 |
| 5696 | Terminated! | 9 | completed | 4048.9 | 4058.1 | 9.2 |
| 5625 | Small Modifications | 9 | completed | 4059.5 | 4180.7 | 121.2 |
| 5626 | The Carnivorizor | 9 | completed | 4181.3 | 4223.2 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 4224.0 | 4231.4 | 7.4 |
| 5628 | Huge Success! | 9 | completed | 4232.0 | 4261.5 | 29.5 |
| 7016 |  | 9 | completed | 4262.9 | 4263.9 | 0.9 |
| 6890 | Lost In The Woods | 9 | completed | 4265.1 | 4274.0 | 8.9 |
| 6887 | Out For Lunch | 9 | completed | 4274.6 | 4283.3 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 4285.2 | 4497.5 | 212.4 |
| 6891 | Bug Zapper | 9 | completed | 4498.2 | 4503.3 | 5.1 |
| 6892 | Pincer Business | 9 | completed | 4503.9 | 4506.5 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4507.1 | 4513.5 | 6.4 |
| 6597 | Raving Ravenok | 9 | completed | 4515.5 | 4524.9 | 9.3 |
| 6598 | A Bad Snog | 9 | completed | 4527.0 | 4806.5 | 279.5 |
| 6893 | Egg-Septional Coordination | 9 | completed | 4808.7 | 4832.7 | 24.0 |
| 6908 | Exciting Discoveries | 10 | completed | 4833.7 | 4834.7 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 4835.3 | 4989.2 | 153.9 |
| 6911 | Creepy Origins | 10 | completed | 4989.8 | 4997.5 | 7.7 |
| 6912 | Lost in Translation | 10 | completed | 4998.1 | 5017.7 | 19.6 |
| 6913 | Seeing is Believing | 10 | completed | 5018.3 | 5061.4 | 43.1 |
| 6916 | Ultrasonic Barriers | 10 | completed | 5063.3 | 5075.5 | 12.2 |
| 6914 | Security Protocol | 10 | completed | 5076.1 | 5198.0 | 121.8 |
| 6915 | Antiquities Below the Soil | 10 | completed | 5198.9 | 5225.3 | 26.3 |
| 6917 | Power It Up | 10 | completed | 5225.9 | 5247.6 | 21.7 |
| 6918 | Unnatural Selection | 10 | completed | 5249.2 | 5543.2 | 293.9 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 5544.4 | 5545.0 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 5547.7 | 5549.0 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 5549.6 | 5649.0 | 99.4 |
| 5511 | Hostile Negotiations | 10 | completed | 5649.6 | 5655.3 | 5.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 5656.1 | 5656.9 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 5657.6 | 6071.6 | 414.0 |
| 5519 | Picking up the Pieces  | 10 | completed | 6072.2 | 6083.7 | 11.5 |
| 5513 | Challenge the Strongest | 10 | completed | 6084.6 | 6207.3 | 122.7 |
| 5514 | Innovative Methods | 10 | completed | 6208.0 | 6221.9 | 13.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 6222.5 | 6247.0 | 24.6 |
| 5632 | Cause and Defect | 10 | completed | 6248.2 | 6269.9 | 21.8 |
| 5688 | Zamm in a Jam | 10 | completed | 6270.9 | 6506.6 | 235.7 |
| 3509 | An Aurin Infestation | 11 | completed | 6507.2 | 6681.1 | 173.9 |
| 5633 | Into the Wild | 11 | completed | 6681.8 | 6688.7 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | accepted | 6689.3 |  |  |
| 3645 |  | 11 | accepted | 6785.6 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 6786.8 | 6820.2 | 33.4 |
| 5521 | Primal Air Energies | 11 | completed | 6821.6 | 6836.7 | 15.1 |
| 5520 | Demoralize Them | 11 | completed | 6837.5 | 6857.9 | 20.4 |
| 6878 | Deciphering the Unknown | 11 | completed | 6859.3 | 6948.3 | 89.0 |
| 6879 | Blackout | 11 | completed | 6949.1 | 6988.3 | 39.2 |
| 6884 | Keep Them Separated | 11 | completed | 6989.1 | 8087.3 | 1098.1 |
| 6885 | Language of the Gods | 11 | completed | 8107.1 | 8253.5 | 146.5 |
| 6880 | Fade from Black | 11 | completed | 8273.8 | 8474.0 | 200.2 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 8493.9 | 8715.6 | 221.7 |
| 6882 | Blinding Light | 11 | accepted | 8716.4 |  |  |
| 7047 | Mine Control | 11 | completed | 8737.5 | 8752.2 | 14.7 |
| 7031 | Augmentations for Analysis | 11 | completed | 8753.4 | 8761.8 | 8.4 |
| 6656 | Baiting the Giant | 12 | completed | 8763.2 | 8870.5 | 107.3 |
| 6648 | A Vigilant Defense | 12 | completed | 8871.6 | 8878.7 | 7.1 |
| 6649 | Into the Woods | 12 | completed | 8879.5 | 8947.4 | 67.9 |
| 6650 | Scientific Method | 12 | completed | 8967.3 | 9764.0 | 796.7 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 9765.3 | 9795.0 | 29.6 |
| 6814 | Delayed Delivery | 12 | completed | 9814.8 | 9835.2 | 20.4 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 9855.0 | 10038.8 | 183.8 |
| 6652 | Planned Fallout | 12 | accepted | 10058.6 |  |  |
| 6806 | Quarantine Enforcement | 12 | completed | 10157.8 | 10533.0 | 375.2 |
| 6737 | An Act of Aggression | 12 | completed | 10553.3 | 11359.3 | 806.1 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 11379.1 | 11398.9 | 19.8 |
| 6612 | Sobering Up | 12 | completed | 11418.7 | 11544.8 | 126.1 |
| 6615 | Ravenok Menace | 12 | completed | 11564.7 | 12474.8 | 910.2 |
| 6613 | Locating the Crash Site | 12 | completed | 12494.6 | 12642.9 | 148.2 |
| 6617 | Identifying the Deceased | 12 | completed | 12662.7 | 12728.7 | 66.0 |
| 6644 | Copperworth Village | 12 | completed | 12748.5 | 12894.5 | 146.0 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 12914.3 | 13009.3 | 94.9 |
| 6734 | Knock Knock | 12 | achieved | 13029.1 |  |  |
| 6616 | Scaring the Scavengers | 12 | completed | 13211.8 | 13262.4 | 50.5 |
| 6037 | Firewalker SOS | 12 | completed | 13282.8 | 13364.4 | 81.7 |
| 6045 | Hunting the Mercenary | 12 | completed | 13384.3 | 13490.7 | 106.4 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 13510.5 | 14094.2 | 583.7 |
| 6047 | The Root of Treachery | 12 | achieved | 14114.1 |  |  |
| 6052 | Up in Flames | 12 | achieved | 14196.9 |  |  |
| 5924 | A Shocking Solution | 12 | accepted | 14253.5 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [11492]; objective text: "Deactivate the $(creature=11492)"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6652 Planned Fallout | the objective didn't advance in three tries | activate [52999]; objective text: "Sabotage the vents"; progress 0/3 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 6734 Knock Knock | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6047 The Root of Treachery | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6052 Up in Flames | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 168
- action_set_updates: 7
- activations: 405
- amps_taken: 9
- bags_equipped: 1
- bags_full: 356
- cast_refused_0x33: 105
- cast_refused_0xD: 42
- cast_refused_0xF: 199
- casts: 7404
- client_packets_received: 244441
- combat_log_entries: 9338
- creatures_avoided: 2
- csi_answered: 68
- deaths: 15
- doors: 50
- equipped_upgrades: 21
- events_not_started: 1
- fight_notes: 14
- fight_seconds: 4140
- fight_secs_died: 63
- fight_secs_futile: 86
- fight_secs_goal: 12
- fight_secs_killed: 3919
- fight_secs_timeout: 60
- fights_died: 8
- fights_futile: 5
- fights_goal: 2
- fights_killed: 334
- fights_timeout: 1
- fights_unfinished: 16
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 11
- items_discarded: 250
- items_sold: 55
- junk_deleted: 173
- kills: 334
- loot_granted: 750
- loot_offered: 754
- objective_attempts: 331
- path_missions_completed: 3
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 17
- quests_completed: 164
- repairs: 2
- retreats: 9
- server_warnings_by_tag: {'Ability': 169, 'Terrain': 2}
- spells_started: 16271
- teleports: 56
- time_combat_s: 4319
- time_dialog_s: 107
- time_housekeeping_s: 87
- time_loot_s: 277
- time_overhead_s: 490
- time_pump_s: 14259
- time_recover_s: 7516
- time_side_s: 158
- time_stuck_s: 50
- time_travel_s: 374
- time_using_s: 1132
- training_room_entries: 1
- turn_in_room_made: 4
- vacuums: 335
- xp_kill: 24238
- xp_kill_events: 378
- xp_other: 456
- xp_quest: 56645
- xp_rest_bonus: 0
- zone_changes: 349
