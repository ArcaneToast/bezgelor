# Day one: warrior (Dominion, chua), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `b3095e60` |
| Race | chua |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 22793.3 s (budget 28800 s) |
| Quests | 178 completed of 181 attempted |
| Deaths | 11 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=chua DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 2.8 |
| 4 | 1079.8 |
| 5 | 2965.2 |
| 6 | 4196.7 |
| 7 | 5645.1 |
| 8 | 6579.5 |
| 9 | 8204.4 |
| 10 | 10384.8 |
| 11 | 11914.1 |
| 12 | 13994.7 |
| 13 | 16986.7 |
| 14 | 19712.6 |
| 15 | 22792.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5593 | Mind the Mines, Scrap the Scrab | 3 | completed | 8.7 | 106.7 | 98.0 |
| 5573 | Powering Down | 3 | completed | 107.3 | 228.3 | 121.0 |
| 5596 | Ordnance Recovery | 3 | completed | 228.9 | 300.5 | 71.7 |
| 5814 | Forward March | 3 | completed | 301.1 | 301.7 | 0.6 |
| 8855 | Stasis, Interrupted | 3 | completed | 302.2 | 741.0 | 438.8 |
| 5684 | Spatial Anomaly  | 3 | completed | 742.2 | 761.1 | 18.9 |
| 10139 | The Eldan Enigma | 3 | completed | 769.5 | 770.0 | 0.6 |
| 5584 | Venomous Intent | 3 | completed | 807.9 | 995.5 | 187.6 |
| 8980 | Don't Anger the Zax | 3 | completed | 1030.1 | 1030.7 | 0.6 |
| 8973 | Look What the Eldan Dregged In | 3 | completed | 1079.3 | 1079.8 | 0.6 |
| 8976 | Death Before Dishonor | 3 | completed | 1081.1 | 1081.7 | 0.6 |
| 5582 | Data Grab | 4 | completed | 1120.9 | 1178.1 | 57.2 |
| 6232 | It Smells Worse on the Inside | 4 | completed | 1226.8 | 1227.3 | 0.6 |
| 5609 | Fire and Brimstone | 4 | completed | 1243.0 | 1834.6 | 591.7 |
| 5597 | Dregs and Thieves | 4 | completed | 1835.2 | 2072.1 | 236.9 |
| 5604 | Tactical Demolitions  | 4 | completed | 2072.8 | 2214.4 | 141.6 |
| 5713 | Search and Seizure | 4 | completed | 2215.7 | 2421.7 | 206.0 |
| 5623 | Moving Up | 5 | completed | 2441.9 | 2461.5 | 19.6 |
| 5583 | Heavy Armor | 5 | completed | 2463.1 | 2965.2 | 502.1 |
| 5580 | Enforced Radio Silence | 5 | completed | 2965.9 | 3020.7 | 54.8 |
| 5594 | Last Resistance | 5 | completed | 3021.4 | 3162.4 | 140.9 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3619.4 | 3780.5 | 161.0 |
| 6811 | First Impressions | 6 | completed | 3789.3 | 3808.5 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3809.1 | 4342.3 | 533.2 |
| 6607 | Heightened Security | 6 | completed | 3823.7 | 3968.2 | 144.5 |
| 6608 | Building Up the Mission | 6 | completed | 3981.1 | 4273.2 | 292.0 |
| 6609 | Mysteries from the Lake | 6 | completed | 4285.8 | 4332.0 | 46.2 |
| 6604 | Vigilance | 6 | completed | 4342.9 | 4431.0 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 4431.6 | 4541.6 | 109.9 |
| 6606 | Recognition of Faith | 6 | completed | 4556.3 | 4666.4 | 110.2 |
| 10069 | Support Training: Tanking | 6 | completed | 4687.8 | 4900.5 | 212.8 |
| 6785 | Boon of Hydris | 6 | completed | 4927.3 | 4949.1 | 21.8 |
| 6610 | Glitterfur Assistance | 6 | completed | 4950.3 | 5143.1 | 192.7 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 5162.9 | 5223.6 | 60.7 |
| 9453 | Venture into Deradune! | 6 | completed | 5384.3 | 5513.5 | 129.2 |
| 3165 | Bloodrush | 6 | completed | 5514.1 | 5691.2 | 177.1 |
| 3167 | Scent of Blood | 6 | completed | 5691.8 | 5806.3 | 114.5 |
| 3170 | Blood for Blood | 6 | completed | 5806.9 | 5841.7 | 34.9 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 5868.4 | 5926.4 | 58.0 |
| 3395 | A Skull Without a Home | 6 | completed | 5930.4 | 5938.4 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 5939.0 | 5944.1 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 5951.2 | 5959.1 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 5974.6 | 5999.7 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6015.7 | 6018.3 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 6041.6 | 6073.2 | 31.6 |
| 5420 | Fights of Passage | 6 | completed | 6103.4 | 6106.2 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 6124.5 | 6262.3 | 137.8 |
| 3297 | Eaten! | 7 | completed | 6269.0 | 6343.1 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 6369.1 | 6411.4 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 6412.0 | 6624.5 | 212.5 |
| 3304 | Tamolo's Necromojo | 7 | completed | 6625.9 | 6738.1 | 112.2 |
| 5799 | The Staff and the Shaman | 7 | completed | 6738.9 | 6781.6 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 6826.0 | 6902.3 | 76.3 |
| 3179 | Totem Raider | 7 | completed | 6911.3 | 7005.3 | 94.0 |
| 6334 | Surface-to-Air | 7 | completed | 7062.7 | 7115.2 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 7189.5 | 7259.7 | 70.3 |
| 6593 | Spirits To Tend | 7 | completed | 7296.1 | 7348.9 | 52.8 |
| 6592 | Mouths To Feed  | 7 | completed | 7354.6 | 7536.7 | 182.2 |
| 6594 | Hearts To Grow | 7 | completed | 7550.5 | 7583.0 | 32.5 |
| 6779 | No Refunds | 7 | completed | 7617.7 | 7631.9 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 7632.5 | 7677.7 | 45.2 |
| 6807 | Before the Storm | 7 | completed | 7728.4 | 7740.7 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 7741.3 | 7833.8 | 92.5 |
| 6588 | Fair Trade | 7 | completed | 7834.6 | 8008.4 | 173.8 |
| 6589 | Treacherous Territory | 7 | completed | 8064.1 | 8066.1 | 1.9 |
| 6590 | The Cruel and the Credulous | 7 | completed | 8066.7 | 8165.5 | 98.8 |
| 6591 | The Face of Justice | 7 | completed | 8166.1 | 8179.9 | 13.8 |
| 6600 | The Weight of Victory | 7 | completed | 8203.8 | 8204.4 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 8220.9 | 8305.1 | 84.1 |
| 6582 | Dangerous Highlands | 8 | completed | 8305.8 | 8563.6 | 257.8 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 8565.3 | 8641.2 | 75.9 |
| 6581 | Better Than This | 8 | completed | 8643.2 | 8720.4 | 77.2 |
| 6599 | Shrine of the Masters | 8 | completed | 8752.2 | 8752.8 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 8754.0 | 8875.8 | 121.8 |
| 6577 | Unfortunate Force | 8 | accepted | 8876.4 |  |  |
| 6576 | The Storm's Power | 8 | completed | 8877.1 | 9065.9 | 188.8 |
| 6580 | More than Clay Jars | 8 | completed | 9068.2 | 9182.7 | 114.5 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 9184.8 | 9339.3 | 154.4 |
| 5501 | Dark Moodie Magic | 8 | completed | 9340.5 | 9348.1 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 9359.1 | 9377.3 | 18.2 |
| 5943 | Scout Jagged Rock | 8 | completed | 9377.9 | 9441.2 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 9441.8 | 9626.6 | 184.8 |
| 5607 | Capture the Mercenary | 8 | completed | 9627.3 | 9697.3 | 70.0 |
| 5608 | What's Mine is Mine | 8 | completed | 9723.3 | 9824.2 | 100.9 |
| 3163 | A Captive Audience | 8 | completed | 9850.3 | 9855.4 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 9856.0 | 9867.3 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 9878.4 | 9914.8 | 36.3 |
| 3160 | Cornered Prey | 8 | completed | 9915.5 | 10010.8 | 95.2 |
| 3507 | Chua Troubles | 9 | completed | 10045.7 | 10108.9 | 63.2 |
| 5692 | Terminite Containment | 9 | completed | 10112.2 | 10140.4 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 10141.0 | 10498.4 | 357.4 |
| 5758 | Mitey Infestation | 9 | completed | 10499.8 | 10749.2 | 249.4 |
| 5752 | Breaking Eggs | 9 | completed | 10751.7 | 10828.7 | 77.0 |
| 5751 | Venom Sacs | 9 | completed | 10829.4 | 11101.5 | 272.1 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 11116.3 | 11172.2 | 55.8 |
| 5693 | Into the Lab Below | 9 | completed | 11197.9 | 11251.6 | 53.7 |
| 5698 | Terminite Tissue Trial | 9 | completed | 11252.3 | 11482.7 | 230.4 |
| 5694 | Fragments of the Past | 9 | completed | 11509.2 | 11582.2 | 73.0 |
| 5695 | Powering the Fail-Safe | 9 | completed | 11582.9 | 11681.8 | 99.0 |
| 5696 | Terminated! | 9 | completed | 11682.5 | 11753.4 | 70.9 |
| 5625 | Small Modifications | 9 | completed | 11754.8 | 11943.7 | 188.9 |
| 5626 | The Carnivorizor | 9 | completed | 11944.3 | 12008.9 | 64.6 |
| 5627 | Rogue Razortails | 9 | completed | 12010.5 | 12045.2 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 12045.9 | 12131.3 | 85.4 |
| 7016 |  | 9 | completed | 12189.3 | 12225.8 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 12227.0 | 12305.1 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 12305.7 | 12357.3 | 51.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 12366.7 | 12779.0 | 412.3 |
| 6891 | Bug Zapper | 9 | completed | 12779.6 | 12799.9 | 20.3 |
| 6892 | Pincer Business | 9 | completed | 12800.7 | 12824.0 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 12824.7 | 12926.0 | 101.3 |
| 6597 | Raving Ravenok | 9 | completed | 12939.2 | 13083.5 | 144.4 |
| 6598 | A Bad Snog | 9 | completed | 13103.7 | 13617.4 | 513.6 |
| 6893 | Egg-Septional Coordination | 9 | completed | 13659.5 | 13729.2 | 69.7 |
| 6908 | Exciting Discoveries | 10 | completed | 13759.2 | 13805.8 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 13806.4 | 13994.7 | 188.3 |
| 6911 | Creepy Origins | 10 | completed | 13995.5 | 14079.8 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 14080.4 | 14233.0 | 152.6 |
| 6913 | Seeing is Believing | 10 | completed | 14233.6 | 14473.8 | 240.2 |
| 6916 | Ultrasonic Barriers | 10 | completed | 14479.7 | 14608.7 | 128.9 |
| 6914 | Security Protocol | 10 | completed | 14609.4 | 14774.3 | 164.9 |
| 6915 | Antiquities Below the Soil | 10 | completed | 14776.4 | 14957.0 | 180.6 |
| 6917 | Power It Up | 10 | completed | 14957.9 | 15053.8 | 95.9 |
| 6918 | Unnatural Selection | 10 | completed | 15112.0 | 15531.8 | 419.8 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 15533.1 | 15533.7 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 15549.3 | 15551.2 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 15551.9 | 15797.9 | 246.1 |
| 5511 | Hostile Negotiations | 10 | completed | 15798.6 | 15873.3 | 74.6 |
| 5512 | Rescue the Emissaries | 10 | completed | 15874.2 | 15893.7 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 15894.3 | 16148.4 | 254.1 |
| 5519 | Picking up the Pieces  | 10 | completed | 16149.1 | 16270.2 | 121.2 |
| 5513 | Challenge the Strongest | 10 | completed | 16289.1 | 16497.4 | 208.3 |
| 5514 | Innovative Methods | 10 | completed | 16498.9 | 16689.2 | 190.3 |
| 5515 | Secrets of the Falkrin | 10 | completed | 16690.4 | 16786.6 | 96.3 |
| 5632 | Cause and Defect | 10 | completed | 16816.4 | 16986.7 | 170.3 |
| 5688 | Zamm in a Jam | 10 | completed | 17011.1 | 17247.3 | 236.2 |
| 3509 | An Aurin Infestation | 11 | completed | 17250.1 | 17282.2 | 32.1 |
| 5633 | Into the Wild | 11 | completed | 17282.8 | 17358.6 | 75.8 |
| 5634 | Wildwood Terraformer | 11 | completed | 17359.2 | 17871.1 | 511.9 |
| 5650 | The Guardian of the Grove | 11 | completed | 17899.9 | 17961.1 | 61.2 |
| 5521 | Primal Air Energies | 11 | completed | 18014.0 | 18131.8 | 117.7 |
| 5520 | Demoralize Them | 11 | completed | 18133.0 | 18333.7 | 200.6 |
| 3645 |  | 11 | accepted | 18334.9 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 18336.3 |  |  |
| 6885 | Language of the Gods | 11 | completed | 18472.8 | 18668.8 | 195.9 |
| 7031 | Augmentations for Analysis | 11 | completed | 18682.0 | 18775.0 | 93.0 |
| 7047 | Mine Control | 11 | completed | 18794.0 | 18843.5 | 49.4 |
| 6656 | Baiting the Giant | 12 | completed | 18862.6 | 18927.9 | 65.3 |
| 6648 | A Vigilant Defense | 12 | completed | 18955.2 | 18985.6 | 30.4 |
| 6649 | Into the Woods | 12 | completed | 18986.3 | 19095.9 | 109.6 |
| 6650 | Scientific Method | 12 | completed | 19096.5 | 19382.4 | 285.9 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 19406.7 | 19530.6 | 124.0 |
| 6814 | Delayed Delivery | 12 | completed | 19550.5 | 19551.7 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 19552.8 | 19641.0 | 88.3 |
| 6652 | Planned Fallout | 12 | completed | 19641.7 | 19785.7 | 144.0 |
| 6806 | Quarantine Enforcement | 12 | completed | 19786.4 | 19947.2 | 160.8 |
| 6653 | The Antidote | 12 | completed | 19947.9 | 20092.9 | 144.9 |
| 6737 | An Act of Aggression | 12 | completed | 20134.5 | 20264.7 | 130.2 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 20265.3 | 20280.5 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 20281.2 | 20361.6 | 80.4 |
| 6615 | Ravenok Menace | 12 | completed | 20362.2 | 20582.5 | 220.2 |
| 6613 | Locating the Crash Site | 12 | completed | 20583.3 | 20698.7 | 115.4 |
| 6617 | Identifying the Deceased | 12 | completed | 20699.4 | 20858.0 | 158.6 |
| 6644 | Copperworth Village | 12 | completed | 20858.6 | 20933.4 | 74.8 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 20934.0 | 21044.7 | 110.7 |
| 6734 | Knock Knock | 12 | completed | 21045.3 | 21065.0 | 19.6 |
| 6632 | Tall Tales | 12 | completed | 21066.0 | 21122.3 | 56.4 |
| 6636 | Ikthian Insights | 12 | completed | 21123.0 | 21245.4 | 122.4 |
| 6634 | Unidentified Flying Object | 12 | completed | 21246.1 | 21342.5 | 96.4 |
| 6635 | Dead End | 12 | completed | 21350.3 | 21648.7 | 298.5 |
| 6616 | Scaring the Scavengers | 12 | completed | 21702.7 | 21799.8 | 97.1 |
| 6037 | Firewalker SOS | 12 | completed | 21801.0 | 21834.5 | 33.5 |
| 6045 | Hunting the Mercenary | 12 | completed | 21835.2 | 21943.6 | 108.4 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 21944.3 | 22064.6 | 120.3 |
| 6047 | The Root of Treachery | 12 | completed | 22090.3 | 22195.9 | 105.6 |
| 6052 | Up in Flames | 12 | completed | 22236.9 | 22311.0 | 74.1 |
| 5924 | A Shocking Solution | 12 | completed | 22314.6 | 22474.9 | 160.4 |
| 5881 | Conservation Efforts | 12 | completed | 22477.1 | 22637.3 | 160.2 |
| 5911 | Lost Mammodin | 12 | completed | 22638.0 | 22673.2 | 35.2 |
| 5914 | Delivering the Bad News | 12 | completed | 22673.8 | 22789.3 | 115.5 |
| 5915 | Poacher Hunt | 12 | completed | 22790.0 | 22792.8 | 2.9 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |

## Counters

- action_set_in_combat: 1
- action_set_updates: 10
- activations: 483
- amps_taken: 12
- attackers_cleared: 102
- bags_equipped: 2
- bags_full: 70
- cast_refused_0x33: 196
- cast_refused_0xD: 61
- cast_refused_0xF: 181
- casts: 8855
- client_packets_received: 487164
- combat_log_entries: 21363
- creatures_avoided: 2
- csi_answered: 65
- deaths: 11
- doors: 19
- equipped_upgrades: 25
- events_finished: 1
- events_joined: 1
- fight_notes: 12
- fight_seconds: 5446
- fight_secs_died: 64
- fight_secs_futile: 13
- fight_secs_goal: 14
- fight_secs_killed: 5104
- fight_secs_timeout: 241
- fight_secs_unproven: 10
- fights_died: 6
- fights_futile: 1
- fights_goal: 3
- fights_killed: 449
- fights_timeout: 4
- fights_unfinished: 15
- fights_unproven: 1
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 8
- items_discarded: 302
- items_sold: 87
- junk_deleted: 232
- kills: 449
- loot_granted: 1050
- loot_offered: 1057
- metres_straight: 136928.5533317928
- metres_walked: 136353.9789553842
- objective_attempts: 331
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 353
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 178
- repairs: 1
- repairs_refused: 1
- retreats: 3
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 2, 'MoveCheck': 2, 'Repair': 1, 'Terrain': 1, 'ZoneChange': 26}
- spell_cast_notes: 7
- spells_started: 33581
- taxi_flights: 3
- taxi_gate_other_world: 2
- taxi_no_margin: 7
- taxi_no_no_node_near_target: 298
- taxi_no_no_unlocked_nodes: 76
- taxi_no_no_vendor_in_reach: 350
- taxi_notes: 80
- taxi_s: 309
- teleports: 57
- time_combat_s: 5702
- time_dialog_s: 132
- time_housekeeping_s: 77
- time_loot_s: 380
- time_overhead_s: 414
- time_pump_s: 22511
- time_recover_s: 813
- time_side_s: 116
- time_stuck_s: 283
- time_travel_s: 13854
- time_using_s: 1306
- training_room_entries: 1
- travel_calls: 736
- turn_in_room_made: 0
- units_credited: 431
- units_missed: 2
- vacuums: 451
- xp_kill: 34897
- xp_kill_events: 548
- xp_other: 502
- xp_quest: 64426
- xp_rest_bonus: 0
- zone_changes: 366
