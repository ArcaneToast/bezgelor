# Day one: esper (Dominion), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `b3095e60` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 24830.4 s (budget 28800 s) |
| Quests | 175 completed of 180 attempted |
| Deaths | 31 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.4 |
| 4 | 971.7 |
| 5 | 3665.0 |
| 6 | 5583.1 |
| 7 | 7165.4 |
| 8 | 8454.5 |
| 9 | 10210.9 |
| 10 | 12246.9 |
| 11 | 13801.9 |
| 12 | 16141.5 |
| 13 | 19220.0 |
| 14 | 21983.0 |
| 15 | 24830.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 9.6 | 176.0 | 166.4 |
| 5856 | Find Artemis Zin | 3 | completed | 176.6 | 377.9 | 201.3 |
| 5857 | Eldan Insecurity | 3 | completed | 378.6 | 482.8 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 483.3 | 623.8 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 624.4 | 681.5 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 682.1 | 683.4 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 684.6 | 715.4 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 741.6 | 766.6 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 802.7 | 803.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 850.7 | 851.3 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 868.8 | 971.6 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 973.0 | 973.6 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 974.8 | 1665.5 | 690.7 |
| 5860 | Automated Repairs | 4 | completed | 1666.2 | 1816.9 | 150.7 |
| 5959 | The Key to Power | 4 | completed | 1817.5 | 2394.2 | 576.7 |
| 5861 | Unlocking Knowledge | 4 | completed | 2394.8 | 2395.6 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 2396.2 | 2397.8 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 2398.9 | 2742.0 | 343.1 |
| 5865 | Lost in the Fog | 5 | accepted | 2743.1 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 3337.6 | 3708.3 | 370.6 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 3751.4 | 3752.0 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 4774.3 | 4930.5 | 156.2 |
| 6602 | First Impressions | 6 | completed | 4938.5 | 4957.8 | 19.3 |
| 6603 | Lightreach Mission | 6 | completed | 4958.4 | 5578.7 | 620.3 |
| 6607 | Heightened Security | 6 | completed | 4973.0 | 5138.6 | 165.6 |
| 6608 | Building Up the Mission | 6 | completed | 5150.2 | 5509.7 | 359.5 |
| 6609 | Mysteries from the Lake | 6 | completed | 5522.2 | 5568.4 | 46.2 |
| 6604 | Vigilance | 6 | completed | 5583.8 | 5672.0 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 5672.7 | 5782.6 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 5797.3 | 5907.5 | 110.2 |
| 10074 | Support Training: Healing | 6 | completed | 5952.8 | 6067.5 | 114.7 |
| 6785 | Boon of Hydris | 6 | completed | 6094.3 | 6116.2 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 6117.4 | 6404.2 | 286.8 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 6423.7 | 6484.6 | 60.9 |
| 9453 | Venture into Deradune! | 6 | completed | 6645.4 | 6774.6 | 129.2 |
| 3165 | Bloodrush | 6 | completed | 6775.2 | 6967.8 | 192.6 |
| 3167 | Scent of Blood | 6 | completed | 6989.9 | 7112.0 | 122.2 |
| 3170 | Blood for Blood | 6 | completed | 7112.6 | 7143.9 | 31.3 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 7170.6 | 7228.6 | 58.0 |
| 3395 | A Skull Without a Home | 6 | completed | 7232.7 | 7240.7 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 7241.4 | 7246.5 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 7253.6 | 7261.5 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 7277.0 | 7302.1 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 7321.1 | 7323.7 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 7346.8 | 7378.5 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 7408.7 | 7411.5 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 7429.8 | 7687.6 | 257.8 |
| 3297 | Eaten! | 7 | completed | 7694.3 | 7768.6 | 74.3 |
| 3316 | Blasphemous Moodies | 7 | completed | 7794.2 | 7836.5 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 7837.1 | 8101.6 | 264.5 |
| 3304 | Tamolo's Necromojo | 7 | completed | 8102.3 | 8256.1 | 153.8 |
| 5799 | The Staff and the Shaman | 7 | completed | 8257.0 | 8299.7 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 8344.1 | 8454.0 | 109.9 |
| 3179 | Totem Raider | 7 | completed | 8463.2 | 8574.4 | 111.1 |
| 6334 | Surface-to-Air | 7 | completed | 8631.8 | 8684.3 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 8758.4 | 8828.6 | 70.2 |
| 6593 | Spirits To Tend | 7 | completed | 8865.0 | 8917.9 | 52.9 |
| 6592 | Mouths To Feed  | 7 | completed | 8923.6 | 9108.2 | 184.5 |
| 6594 | Hearts To Grow | 7 | completed | 9121.9 | 9154.5 | 32.6 |
| 6779 | No Refunds | 7 | completed | 9189.4 | 9203.6 | 14.3 |
| 6601 | Veggie Launcher | 7 | completed | 9204.3 | 9249.6 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 9300.3 | 9312.6 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 9313.2 | 9405.8 | 92.6 |
| 6588 | Fair Trade | 7 | completed | 9406.6 | 9579.5 | 172.9 |
| 6589 | Treacherous Territory | 7 | completed | 9635.2 | 9637.2 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 9637.8 | 9736.7 | 98.9 |
| 6591 | The Face of Justice | 7 | completed | 9737.3 | 9755.0 | 17.7 |
| 6600 | The Weight of Victory | 7 | completed | 9779.1 | 9779.7 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 9796.1 | 9886.5 | 90.4 |
| 6582 | Dangerous Highlands | 8 | completed | 9887.3 | 10210.8 | 323.5 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 10212.8 | 10293.2 | 80.3 |
| 6581 | Better Than This | 8 | completed | 10295.2 | 10372.5 | 77.3 |
| 6599 | Shrine of the Masters | 8 | completed | 10404.4 | 10404.9 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 10406.2 | 10528.2 | 122.0 |
| 6577 | Unfortunate Force | 8 | accepted | 10528.8 |  |  |
| 6576 | The Storm's Power | 8 | completed | 10529.5 | 10718.2 | 188.7 |
| 6580 | More than Clay Jars | 8 | completed | 10720.4 | 10834.8 | 114.5 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 10837.0 | 11001.2 | 164.2 |
| 5501 | Dark Moodie Magic | 8 | completed | 11002.5 | 11010.1 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 11021.2 | 11039.3 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 11039.9 | 11103.2 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 11103.9 | 11312.4 | 208.5 |
| 5607 | Capture the Mercenary | 8 | accepted | 11313.1 |  |  |
| 5608 | What's Mine is Mine | 8 | completed | 11476.9 | 11584.2 | 107.3 |
| 3162 | Communications Blackout | 8 | completed | 11610.3 | 11624.0 | 13.7 |
| 3160 | Cornered Prey | 8 | completed | 11624.7 | 11736.2 | 111.5 |
| 5625 | Small Modifications | 9 | completed | 11763.3 | 12047.9 | 284.6 |
| 5626 | The Carnivorizor | 9 | completed | 12048.5 | 12117.2 | 68.7 |
| 5627 | Rogue Razortails | 9 | completed | 12118.2 | 12152.9 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 12153.5 | 12246.7 | 93.3 |
| 5692 | Terminite Containment | 9 | completed | 12293.1 | 12321.4 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 12322.0 | 12600.6 | 278.6 |
| 5758 | Mitey Infestation | 9 | completed | 12602.0 | 12851.9 | 249.9 |
| 5752 | Breaking Eggs | 9 | completed | 12854.5 | 12931.6 | 77.2 |
| 5751 | Venom Sacs | 9 | completed | 12932.3 | 13224.1 | 291.8 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 13239.0 | 13294.9 | 55.9 |
| 5693 | Into the Lab Below | 9 | completed | 13320.6 | 13374.2 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 13375.0 | 13602.2 | 227.2 |
| 5694 | Fragments of the Past | 9 | completed | 13628.8 | 13701.5 | 72.7 |
| 5695 | Powering the Fail-Safe | 9 | completed | 13702.1 | 13801.9 | 99.8 |
| 5696 | Terminated! | 9 | completed | 13802.7 | 13873.6 | 70.9 |
| 7016 |  | 9 | completed | 13875.0 | 13911.7 | 36.7 |
| 6890 | Lost In The Woods | 9 | completed | 13913.0 | 13991.1 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 13991.7 | 14043.2 | 51.5 |
| 6888 | Kill Them All... for Science | 9 | completed | 14052.8 | 14425.8 | 373.0 |
| 6891 | Bug Zapper | 9 | completed | 14426.5 | 14446.7 | 20.3 |
| 6892 | Pincer Business | 9 | completed | 14447.7 | 14471.1 | 23.4 |
| 6889 | Better, Faster, Stronger | 9 | completed | 14471.9 | 14573.3 | 101.4 |
| 6597 | Raving Ravenok | 9 | completed | 14586.8 | 14704.3 | 117.5 |
| 6598 | A Bad Snog | 9 | completed | 14724.6 | 15217.4 | 492.8 |
| 6893 | Egg-Septional Coordination | 9 | completed | 15259.9 | 15329.9 | 70.0 |
| 6908 | Exciting Discoveries | 10 | completed | 15360.0 | 15406.6 | 46.6 |
| 6910 | The Datacube Tells All | 10 | completed | 15407.3 | 15540.9 | 133.6 |
| 6911 | Creepy Origins | 10 | completed | 15541.6 | 15625.9 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 15626.6 | 15769.1 | 142.5 |
| 6913 | Seeing is Believing | 10 | completed | 15769.8 | 16021.4 | 251.6 |
| 6916 | Ultrasonic Barriers | 10 | completed | 16027.2 | 16174.9 | 147.7 |
| 6914 | Security Protocol | 10 | completed | 16175.5 | 16298.5 | 122.9 |
| 6915 | Antiquities Below the Soil | 10 | completed | 16300.8 | 16495.5 | 194.7 |
| 6917 | Power It Up | 10 | completed | 16496.4 | 16592.7 | 96.3 |
| 6918 | Unnatural Selection | 10 | completed | 16650.9 | 17072.3 | 421.4 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 17073.6 | 17074.1 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 17089.7 | 17091.6 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 17092.2 | 17421.8 | 329.5 |
| 5511 | Hostile Negotiations | 10 | completed | 17422.4 | 17497.2 | 74.8 |
| 5512 | Rescue the Emissaries | 10 | completed | 17498.1 | 17517.5 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 17518.1 | 17831.6 | 313.5 |
| 5519 | Picking up the Pieces  | 10 | completed | 17832.3 | 17961.2 | 128.9 |
| 5513 | Challenge the Strongest | 10 | completed | 17980.0 | 18269.3 | 289.2 |
| 5514 | Innovative Methods | 10 | completed | 18270.7 | 18499.1 | 228.5 |
| 5515 | Secrets of the Falkrin | 10 | completed | 18500.3 | 18604.4 | 104.1 |
| 5632 | Cause and Defect | 10 | completed | 18634.1 | 18801.7 | 167.6 |
| 5688 | Zamm in a Jam | 10 | completed | 18826.0 | 19150.7 | 324.6 |
| 3509 | An Aurin Infestation | 11 | completed | 19153.5 | 19227.2 | 73.7 |
| 5633 | Into the Wild | 11 | completed | 19228.1 | 19279.9 | 51.8 |
| 5634 | Wildwood Terraformer | 11 | completed | 19280.6 | 19660.0 | 379.4 |
| 5650 | The Guardian of the Grove | 11 | completed | 19688.8 | 19747.6 | 58.8 |
| 5521 | Primal Air Energies | 11 | completed | 19800.6 | 19917.7 | 117.2 |
| 5520 | Demoralize Them | 11 | completed | 19919.0 | 20128.8 | 209.8 |
| 3645 |  | 11 | accepted | 20130.3 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 20131.5 |  |  |
| 6885 | Language of the Gods | 11 | completed | 20267.9 | 20456.3 | 188.4 |
| 7031 | Augmentations for Analysis | 11 | completed | 20469.7 | 20560.6 | 90.9 |
| 7047 | Mine Control | 11 | completed | 20579.6 | 20630.0 | 50.3 |
| 6656 | Baiting the Giant | 12 | completed | 20631.2 | 20725.6 | 94.3 |
| 6648 | A Vigilant Defense | 12 | completed | 20764.8 | 20784.4 | 19.6 |
| 6649 | Into the Woods | 12 | completed | 20785.0 | 20915.0 | 129.9 |
| 6650 | Scientific Method | 12 | completed | 20915.8 | 21232.6 | 316.8 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 21256.8 | 21377.5 | 120.7 |
| 6814 | Delayed Delivery | 12 | completed | 21397.2 | 21398.4 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 21399.5 | 21487.2 | 87.6 |
| 6652 | Planned Fallout | 12 | completed | 21487.8 | 21635.2 | 147.3 |
| 6806 | Quarantine Enforcement | 12 | completed | 21635.8 | 21810.9 | 175.1 |
| 6653 | The Antidote | 12 | completed | 21811.6 | 21982.7 | 171.0 |
| 6737 | An Act of Aggression | 12 | completed | 22024.6 | 22165.8 | 141.3 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 22166.5 | 22181.7 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 22182.4 | 22262.8 | 80.4 |
| 6615 | Ravenok Menace | 12 | completed | 22263.5 | 22499.8 | 236.3 |
| 6613 | Locating the Crash Site | 12 | completed | 22500.6 | 22616.1 | 115.5 |
| 6617 | Identifying the Deceased | 12 | completed | 22616.8 | 22775.4 | 158.6 |
| 6644 | Copperworth Village | 12 | completed | 22776.0 | 22850.7 | 74.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 22851.4 | 22942.2 | 90.8 |
| 6734 | Knock Knock | 12 | completed | 22942.9 | 22963.0 | 20.1 |
| 6632 | Tall Tales | 12 | completed | 22963.8 | 23020.1 | 56.3 |
| 6636 | Ikthian Insights | 12 | completed | 23020.8 | 23143.4 | 122.6 |
| 6634 | Unidentified Flying Object | 12 | completed | 23144.0 | 23240.5 | 96.4 |
| 6635 | Dead End | 12 | completed | 23248.3 | 23533.4 | 285.2 |
| 6616 | Scaring the Scavengers | 12 | completed | 23587.4 | 23684.8 | 97.3 |
| 6037 | Firewalker SOS | 12 | completed | 23686.0 | 23719.4 | 33.4 |
| 6045 | Hunting the Mercenary | 12 | completed | 23720.1 | 23828.3 | 108.2 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 23829.0 | 23945.0 | 116.0 |
| 6047 | The Root of Treachery | 12 | completed | 23968.1 | 24080.8 | 112.7 |
| 6052 | Up in Flames | 12 | completed | 24121.8 | 24220.7 | 98.9 |
| 5924 | A Shocking Solution | 12 | completed | 24225.0 | 24368.3 | 143.3 |
| 5881 | Conservation Efforts | 12 | completed | 24370.2 | 24482.2 | 112.0 |
| 5911 | Lost Mammodin | 12 | completed | 24482.9 | 24518.1 | 35.3 |
| 5914 | Delivering the Bad News | 12 | completed | 24518.8 | 24634.3 | 115.5 |
| 5915 | Poacher Hunt | 12 | completed | 24635.0 | 24637.8 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 24638.5 | 24810.7 | 172.2 |
| 5922 | What Must Be Done | 12 | completed | 24811.3 | 24824.2 | 12.9 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 1/3 after 3 attempts (65 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5607 Capture the Mercenary | the objective didn't advance in three tries | activate [30705]; objective text: ""; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |

## Counters

- action_set_in_combat: 1
- action_set_updates: 11
- activations: 426
- amps_taken: 12
- attackers_cleared: 108
- bags_equipped: 2
- bags_full: 76
- cast_refused_0x33: 300
- cast_refused_0xB6: 591
- cast_refused_0xD: 7
- casts: 5896
- client_packets_received: 481580
- combat_log_entries: 21069
- creatures_avoided: 8
- csi_answered: 67
- deaths: 31
- doors: 51
- equipped_upgrades: 33
- events_not_started: 1
- fight_notes: 23
- fight_seconds: 6309
- fight_secs_died: 179
- fight_secs_futile: 103
- fight_secs_goal: 0
- fight_secs_killed: 5907
- fight_secs_timeout: 120
- fights_died: 17
- fights_futile: 4
- fights_goal: 1
- fights_killed: 498
- fights_timeout: 2
- fights_unfinished: 24
- group_quests_skipped: 9
- heals_cast: 94
- holdouts_ended: 9
- holocrypt_wakes: 22
- items_discarded: 337
- items_sold: 79
- junk_deleted: 247
- kills: 498
- loot_granted: 1032
- loot_offered: 1041
- metres_straight: 134574.1227446374
- metres_walked: 134378.53039803726
- objective_attempts: 349
- path_missions_tried: 3
- position_resyncs: 6
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 175
- repairs: 4
- repairs_refused: 2
- rest_heals: 37
- retreats: 6
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 1, 'MoveCheck': 6, 'Quest': 2, 'Repair': 2, 'Terrain': 1, 'ZoneChange': 49}
- shields_cast: 36
- spell_cast_notes: 7
- spells_started: 31405
- taxi_flights: 2
- taxi_gate_other_world: 2
- taxi_no_margin: 8
- taxi_no_no_node_near_target: 291
- taxi_no_no_unlocked_nodes: 125
- taxi_no_no_vendor_in_reach: 341
- taxi_notes: 80
- taxi_s: 257
- teleports: 83
- time_combat_s: 6697
- time_dialog_s: 129
- time_housekeeping_s: 84
- time_loot_s: 415
- time_overhead_s: 421
- time_pump_s: 24530
- time_recover_s: 1441
- time_side_s: 104
- time_stuck_s: 189
- time_travel_s: 14374
- time_using_s: 1165
- training_room_entries: 1
- travel_calls: 769
- turn_in_room_made: 0
- units_credited: 436
- units_missed: 3
- vacuums: 489
- xp_kill: 34068
- xp_kill_events: 521
- xp_other: 456
- xp_quest: 65373
- xp_rest_bonus: 0
- zone_changes: 400
