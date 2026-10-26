# Day one: esper (Dominion), strict mode, 2026-10-26

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `fff1e4c8` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 24762.2 s (budget 28800 s) |
| Quests | 175 completed of 179 attempted |
| Deaths | 19 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.8 |
| 4 | 988.4 |
| 5 | 4037.5 |
| 6 | 5316.2 |
| 7 | 6568.8 |
| 8 | 8216.0 |
| 9 | 10242.0 |
| 10 | 12279.2 |
| 11 | 13453.8 |
| 12 | 16113.5 |
| 13 | 19137.4 |
| 14 | 21858.9 |
| 15 | 24761.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.9 | 189.2 | 180.4 |
| 5856 | Find Artemis Zin | 3 | completed | 189.8 | 394.2 | 204.4 |
| 5857 | Eldan Insecurity | 3 | completed | 394.9 | 499.1 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 499.7 | 640.2 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 640.8 | 697.9 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 698.5 | 699.8 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 701.0 | 731.8 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 758.0 | 783.1 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 819.2 | 819.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 867.3 | 867.9 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 885.4 | 988.3 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 989.8 | 990.3 | 0.6 |
| 5859 | Seizing Control | 4 | accepted | 991.5 |  |  |
| 5860 | Automated Repairs | 4 | completed | 1954.1 | 2104.8 | 150.8 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2143.5 | 2144.1 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3119.4 | 3276.6 | 157.3 |
| 3395 | A Skull Without a Home | 6 | completed | 3575.0 | 3594.3 | 19.2 |
| 3320 | The Bloodfeast | 6 | completed | 3594.9 | 3600.0 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 3607.2 | 3615.0 | 7.9 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 3622.1 | 3679.9 | 57.8 |
| 3165 | Bloodrush | 6 | completed | 3685.4 | 4016.0 | 330.6 |
| 6489 | Sanguine Sanctity | 6 | completed | 4038.2 | 4053.8 | 15.6 |
| 5420 | Fights of Passage | 6 | completed | 4054.4 | 4057.4 | 3.0 |
| 3295 | Survival of the Fittest | 6 | completed | 4071.9 | 4116.9 | 45.0 |
| 3167 | Scent of Blood | 6 | completed | 4133.8 | 4249.6 | 115.8 |
| 3170 | Blood for Blood | 6 | completed | 4250.2 | 4283.6 | 33.4 |
| 5600 | The Watchers of Deradune | 6 | completed | 4310.4 | 4335.4 | 25.1 |
| 3177 | Garr Wrestler | 6 | completed | 4363.8 | 4751.7 | 387.8 |
| 6785 | Boon of Hydris | 6 | completed | 5042.7 | 5064.6 | 22.0 |
| 6602 | First Impressions | 6 | completed | 5112.8 | 5132.3 | 19.5 |
| 6603 | Lightreach Mission | 6 | completed | 5132.9 | 5719.5 | 586.6 |
| 6607 | Heightened Security | 6 | completed | 5147.5 | 5310.5 | 163.0 |
| 6608 | Building Up the Mission | 6 | completed | 5322.6 | 5650.3 | 327.7 |
| 6609 | Mysteries from the Lake | 6 | completed | 5662.9 | 5709.2 | 46.3 |
| 6604 | Vigilance | 6 | completed | 5724.5 | 5813.0 | 88.5 |
| 6605 | Against All Odds | 6 | completed | 5813.6 | 5923.7 | 110.1 |
| 6606 | Recognition of Faith | 6 | completed | 5938.4 | 6048.6 | 110.2 |
| 10074 | Support Training: Healing | 6 | completed | 6093.9 | 6206.4 | 112.6 |
| 6610 | Glitterfur Assistance | 6 | completed | 6237.4 | 6488.6 | 251.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 6508.0 | 6568.8 | 60.8 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6872.2 | 6874.9 | 2.7 |
| 3297 | Eaten! | 7 | completed | 6884.9 | 6958.7 | 73.7 |
| 3316 | Blasphemous Moodies | 7 | completed | 6984.3 | 7026.7 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 7027.3 | 7296.0 | 268.7 |
| 3304 | Tamolo's Necromojo | 7 | completed | 7296.7 | 7401.8 | 105.1 |
| 5799 | The Staff and the Shaman | 7 | completed | 7402.7 | 7445.5 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 7490.0 | 7576.0 | 86.0 |
| 3179 | Totem Raider | 7 | completed | 7585.2 | 7677.7 | 92.5 |
| 6334 | Surface-to-Air | 7 | completed | 7735.1 | 7787.7 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 7861.9 | 7932.3 | 70.4 |
| 6593 | Spirits To Tend | 7 | completed | 7968.8 | 8040.1 | 71.3 |
| 6592 | Mouths To Feed  | 7 | completed | 8045.6 | 8234.6 | 189.0 |
| 6594 | Hearts To Grow | 7 | completed | 8248.4 | 8288.0 | 39.6 |
| 6779 | No Refunds | 7 | completed | 8322.7 | 8336.9 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 8337.5 | 8382.8 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 8433.5 | 8445.8 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 8446.4 | 8539.0 | 92.5 |
| 6588 | Fair Trade | 7 | completed | 8539.9 | 8713.6 | 173.7 |
| 6589 | Treacherous Territory | 7 | completed | 8769.4 | 8771.3 | 1.9 |
| 6590 | The Cruel and the Credulous | 7 | completed | 8771.9 | 8891.7 | 119.7 |
| 6591 | The Face of Justice | 7 | completed | 8892.3 | 8912.6 | 20.4 |
| 6600 | The Weight of Victory | 7 | completed | 8936.8 | 8937.3 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 8953.7 | 9090.0 | 136.3 |
| 6582 | Dangerous Highlands | 8 | completed | 9090.8 | 9417.8 | 327.0 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 9419.4 | 9500.2 | 80.8 |
| 6581 | Better Than This | 8 | completed | 9502.2 | 9579.3 | 77.2 |
| 6599 | Shrine of the Masters | 8 | completed | 9611.2 | 9611.8 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 9613.0 | 9734.8 | 121.8 |
| 6577 | Unfortunate Force | 8 | accepted | 9735.4 |  |  |
| 6576 | The Storm's Power | 8 | completed | 9736.1 | 9924.6 | 188.6 |
| 6580 | More than Clay Jars | 8 | completed | 9926.8 | 10041.2 | 114.5 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 10043.4 | 10222.8 | 179.4 |
| 5501 | Dark Moodie Magic | 8 | completed | 10224.0 | 10231.6 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 10242.8 | 10260.9 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 10261.5 | 10324.8 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 10325.5 | 10640.1 | 314.6 |
| 5607 | Capture the Mercenary | 8 | completed | 10640.7 | 10748.5 | 107.9 |
| 5608 | What's Mine is Mine | 8 | completed | 10775.5 | 10889.6 | 114.1 |
| 3163 | A Captive Audience | 8 | completed | 10915.6 | 10920.8 | 5.2 |
| 3347 | Arrival of the Luminai | 8 | completed | 10921.4 | 10932.7 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 10944.0 | 10947.7 | 3.7 |
| 3160 | Cornered Prey | 8 | completed | 10948.3 | 11059.5 | 111.1 |
| 3507 | Chua Troubles | 9 | completed | 11094.7 | 11157.8 | 63.2 |
| 5692 | Terminite Containment | 9 | completed | 11161.1 | 11189.3 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 11189.9 | 11731.9 | 542.0 |
| 5758 | Mitey Infestation | 9 | completed | 11733.2 | 12006.3 | 273.1 |
| 5752 | Breaking Eggs | 9 | completed | 12008.8 | 12085.8 | 77.0 |
| 5751 | Venom Sacs | 9 | completed | 12086.4 | 12371.9 | 285.5 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 12386.9 | 12442.7 | 55.8 |
| 5693 | Into the Lab Below | 9 | completed | 12468.4 | 12522.0 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 12522.7 | 12745.5 | 222.7 |
| 5694 | Fragments of the Past | 9 | completed | 12772.0 | 12844.7 | 72.7 |
| 5695 | Powering the Fail-Safe | 9 | completed | 12845.3 | 12955.6 | 110.2 |
| 5696 | Terminated! | 9 | completed | 12956.2 | 13027.1 | 70.9 |
| 5625 | Small Modifications | 9 | completed | 13028.5 | 13260.7 | 232.2 |
| 5626 | The Carnivorizor | 9 | completed | 13261.4 | 13325.1 | 63.8 |
| 5627 | Rogue Razortails | 9 | completed | 13325.9 | 13360.6 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 13361.3 | 13453.6 | 92.4 |
| 7016 |  | 9 | completed | 13511.0 | 13547.4 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 13548.6 | 13626.8 | 78.2 |
| 6887 | Out For Lunch | 9 | completed | 13627.4 | 13679.0 | 51.5 |
| 6888 | Kill Them All... for Science | 9 | completed | 13688.5 | 14115.8 | 427.3 |
| 6891 | Bug Zapper | 9 | completed | 14116.5 | 14136.6 | 20.1 |
| 6892 | Pincer Business | 9 | completed | 14137.4 | 14160.7 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 14161.4 | 14262.7 | 101.3 |
| 6597 | Raving Ravenok | 9 | completed | 14276.0 | 14417.6 | 141.5 |
| 6598 | A Bad Snog | 9 | completed | 14437.8 | 14985.4 | 547.6 |
| 6893 | Egg-Septional Coordination | 9 | completed | 15027.8 | 15097.6 | 69.8 |
| 6908 | Exciting Discoveries | 10 | completed | 15127.7 | 15174.2 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 15174.8 | 15310.6 | 135.8 |
| 6911 | Creepy Origins | 10 | completed | 15311.3 | 15395.5 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 15396.2 | 15535.4 | 139.2 |
| 6913 | Seeing is Believing | 10 | completed | 15536.0 | 15771.4 | 235.4 |
| 6916 | Ultrasonic Barriers | 10 | completed | 15777.1 | 15919.6 | 142.4 |
| 6914 | Security Protocol | 10 | completed | 15920.3 | 16123.9 | 203.6 |
| 6915 | Antiquities Below the Soil | 10 | completed | 16126.1 | 16324.6 | 198.4 |
| 6917 | Power It Up | 10 | completed | 16325.5 | 16421.4 | 95.9 |
| 6918 | Unnatural Selection | 10 | completed | 16479.6 | 16907.6 | 428.0 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 16908.8 | 16909.4 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 16924.9 | 16926.8 | 1.8 |
| 5510 | Diplomatic Preparations | 10 | completed | 16927.4 | 17257.3 | 329.9 |
| 5511 | Hostile Negotiations | 10 | completed | 17257.9 | 17332.6 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 17333.4 | 17352.8 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 17353.4 | 17649.5 | 296.1 |
| 5519 | Picking up the Pieces  | 10 | completed | 17650.1 | 17777.4 | 127.2 |
| 5513 | Challenge the Strongest | 10 | completed | 17796.3 | 18020.4 | 224.1 |
| 5514 | Innovative Methods | 10 | completed | 18021.9 | 18242.3 | 220.4 |
| 5515 | Secrets of the Falkrin | 10 | completed | 18243.4 | 18344.5 | 101.0 |
| 5632 | Cause and Defect | 10 | completed | 18374.2 | 18554.4 | 180.2 |
| 5688 | Zamm in a Jam | 10 | completed | 18578.7 | 19094.8 | 516.1 |
| 3509 | An Aurin Infestation | 11 | completed | 19097.6 | 19137.4 | 39.7 |
| 5633 | Into the Wild | 11 | completed | 19138.2 | 19190.0 | 51.9 |
| 5634 | Wildwood Terraformer | 11 | completed | 19190.7 | 19578.2 | 387.5 |
| 5650 | The Guardian of the Grove | 11 | completed | 19607.0 | 19665.7 | 58.7 |
| 5521 | Primal Air Energies | 11 | completed | 19718.6 | 19836.8 | 118.2 |
| 5520 | Demoralize Them | 11 | completed | 19838.2 | 20045.8 | 207.6 |
| 3645 |  | 11 | accepted | 20047.1 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 20048.4 |  |  |
| 6885 | Language of the Gods | 11 | completed | 20184.5 | 20374.7 | 190.2 |
| 7031 | Augmentations for Analysis | 11 | completed | 20388.1 | 20475.8 | 87.7 |
| 7047 | Mine Control | 11 | completed | 20495.0 | 20543.9 | 48.9 |
| 6656 | Baiting the Giant | 12 | completed | 20547.4 | 20643.0 | 95.6 |
| 6648 | A Vigilant Defense | 12 | completed | 20683.3 | 20702.9 | 19.6 |
| 6649 | Into the Woods | 12 | completed | 20703.6 | 20833.8 | 130.2 |
| 6650 | Scientific Method | 12 | completed | 20834.4 | 21115.3 | 280.8 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 21139.5 | 21264.7 | 125.2 |
| 6814 | Delayed Delivery | 12 | completed | 21284.3 | 21285.5 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 21286.7 | 21371.8 | 85.1 |
| 6652 | Planned Fallout | 12 | completed | 21372.4 | 21529.7 | 157.3 |
| 6806 | Quarantine Enforcement | 12 | completed | 21530.3 | 21693.3 | 163.0 |
| 6653 | The Antidote | 12 | completed | 21694.0 | 21858.6 | 164.6 |
| 6737 | An Act of Aggression | 12 | completed | 21900.4 | 22009.9 | 109.6 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 22010.6 | 22025.7 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 22026.4 | 22106.6 | 80.2 |
| 6615 | Ravenok Menace | 12 | completed | 22107.3 | 22328.6 | 221.3 |
| 6613 | Locating the Crash Site | 12 | completed | 22329.2 | 22444.7 | 115.4 |
| 6617 | Identifying the Deceased | 12 | completed | 22445.3 | 22603.9 | 158.6 |
| 6644 | Copperworth Village | 12 | completed | 22604.6 | 22679.3 | 74.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 22679.9 | 22788.3 | 108.4 |
| 6734 | Knock Knock | 12 | completed | 22789.0 | 22806.3 | 17.3 |
| 6632 | Tall Tales | 12 | completed | 22807.1 | 22863.5 | 56.3 |
| 6636 | Ikthian Insights | 12 | completed | 22864.1 | 22984.8 | 120.7 |
| 6634 | Unidentified Flying Object | 12 | completed | 22985.5 | 23082.1 | 96.6 |
| 6635 | Dead End | 12 | completed | 23090.1 | 23376.8 | 286.7 |
| 6616 | Scaring the Scavengers | 12 | completed | 23430.7 | 23528.8 | 98.1 |
| 6037 | Firewalker SOS | 12 | completed | 23530.0 | 23563.3 | 33.3 |
| 6045 | Hunting the Mercenary | 12 | completed | 23563.9 | 23672.1 | 108.2 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 23672.8 | 23788.7 | 116.0 |
| 6047 | The Root of Treachery | 12 | completed | 23814.5 | 23928.1 | 113.6 |
| 6052 | Up in Flames | 12 | completed | 23968.9 | 24047.9 | 79.0 |
| 5924 | A Shocking Solution | 12 | completed | 24048.6 | 24193.8 | 145.2 |
| 5881 | Conservation Efforts | 12 | completed | 24195.8 | 24336.4 | 140.6 |
| 5911 | Lost Mammodin | 12 | completed | 24337.1 | 24372.3 | 35.2 |
| 5914 | Delivering the Bad News | 12 | completed | 24373.0 | 24488.5 | 115.5 |
| 5915 | Poacher Hunt | 12 | completed | 24489.3 | 24492.1 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 24492.8 | 24650.6 | 157.7 |
| 5922 | What Must Be Done | 12 | completed | 24651.3 | 24664.3 | 12.9 |
| 3622 | A Grave Threat | 13 | completed | 24708.3 | 24728.3 | 19.9 |
| 5883 | Honor the Dead | 13 | completed | 24728.9 | 24761.9 | 32.9 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5859 Seizing Control | the objective didn't advance in three tries | {:mixed, [], [25986, 25988, 28883, 50920]}; objective text: "Collect $m(vitem=22) from Eldan Constructs"; progress 3/5 after 3 attempts (0 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |

## Counters

- action_set_updates: 11
- activations: 417
- amps_taken: 12
- attackers_cleared: 96
- bags_equipped: 1
- bags_full: 142
- cast_refused_0x33: 334
- cast_refused_0xB6: 574
- cast_refused_0xD: 5
- casts: 5829
- client_packets_received: 501718
- combat_log_entries: 20888
- creatures_avoided: 6
- csi_answered: 67
- deaths: 19
- doors: 38
- equipped_upgrades: 24
- events_finished: 1
- events_joined: 1
- fight_notes: 40
- fight_seconds: 6458
- fight_secs_died: 225
- fight_secs_futile: 392
- fight_secs_goal: 0
- fight_secs_killed: 5485
- fight_secs_timeout: 120
- fight_secs_unproven: 236
- fights_died: 13
- fights_futile: 26
- fights_goal: 1
- fights_killed: 439
- fights_timeout: 2
- fights_unfinished: 44
- fights_unproven: 2
- group_quests_skipped: 9
- heals_cast: 119
- holdouts_ended: 9
- holocrypt_wakes: 15
- items_discarded: 300
- items_sold: 92
- junk_deleted: 225
- kills: 439
- loot_granted: 933
- loot_offered: 941
- metres_straight: 135666.83119072387
- metres_walked: 135500.2718803364
- objective_attempts: 333
- path_missions_tried: 3
- position_resyncs: 6
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 175
- repairs: 4
- rest_heals: 35
- retreats: 15
- server_warnings_by_tag: {'MoveCheck': 3, 'Terrain': 1, 'ZoneChange': 44}
- shields_cast: 42
- spell_cast_notes: 7
- spells_started: 31979
- taxi_flights: 4
- taxi_gate_other_world: 2
- taxi_no_margin: 6
- taxi_no_no_node_near_target: 326
- taxi_no_no_unlocked_nodes: 84
- taxi_no_no_vendor_in_reach: 354
- taxi_notes: 80
- taxi_s: 806
- teleports: 71
- time_combat_s: 6799
- time_dialog_s: 132
- time_housekeeping_s: 80
- time_loot_s: 368
- time_overhead_s: 389
- time_pump_s: 24456
- time_recover_s: 944
- time_side_s: 116
- time_stuck_s: 327
- time_travel_s: 14825
- time_using_s: 1108
- training_room_entries: 1
- travel_calls: 776
- turn_in_room_made: 0
- units_credited: 432
- units_missed: 2
- vacuums: 426
- xp_kill: 33712
- xp_kill_events: 457
- xp_other: 502
- xp_quest: 65840
- xp_rest_bonus: 0
- zone_changes: 392
