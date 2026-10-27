# Day one: medic (Dominion, mechari), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `b3095e60` |
| Race | mechari |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 19054.1 s (budget 28800 s) |
| Quests | 180 completed of 183 attempted |
| Deaths | 2 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=mechari DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.6 |
| 4 | 898.2 |
| 5 | 2031.6 |
| 6 | 3075.1 |
| 7 | 4342.3 |
| 8 | 5313.4 |
| 9 | 6792.0 |
| 10 | 8711.0 |
| 11 | 9847.1 |
| 12 | 11727.6 |
| 13 | 14374.5 |
| 14 | 16418.0 |
| 15 | 19053.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.5 | 143.4 | 134.9 |
| 5856 | Find Artemis Zin | 3 | completed | 144.0 | 304.4 | 160.4 |
| 5857 | Eldan Insecurity | 3 | completed | 304.9 | 409.2 | 104.3 |
| 5867 | Rerouting Power | 3 | completed | 409.8 | 550.3 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 550.8 | 607.9 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 608.5 | 609.9 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 611.1 | 641.8 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 668.0 | 693.0 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 729.1 | 729.6 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 777.2 | 777.7 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 795.2 | 898.0 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 899.5 | 900.0 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 901.4 | 1129.5 | 228.2 |
| 5860 | Automated Repairs | 4 | completed | 1130.2 | 1280.9 | 150.7 |
| 5959 | The Key to Power | 4 | completed | 1281.5 | 1500.6 | 219.1 |
| 5861 | Unlocking Knowledge | 4 | completed | 1501.4 | 1502.2 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1502.7 | 1504.4 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1505.5 | 1651.4 | 146.0 |
| 5865 | Lost in the Fog | 5 | completed | 1653.5 | 1840.9 | 187.4 |
| 5864 | Unwelcome Guests | 5 | completed | 1883.3 | 2042.3 | 159.0 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2059.8 | 2060.3 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 2097.9 | 2518.0 | 420.0 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2541.2 | 2699.5 | 158.3 |
| 6602 | First Impressions | 6 | completed | 2707.5 | 2726.7 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 2727.3 | 3144.4 | 417.0 |
| 6607 | Heightened Security | 6 | completed | 2741.9 | 2854.6 | 112.6 |
| 6608 | Building Up the Mission | 6 | completed | 2866.3 | 3075.1 | 208.8 |
| 6609 | Mysteries from the Lake | 6 | completed | 3087.7 | 3133.9 | 46.2 |
| 6604 | Vigilance | 6 | completed | 3149.3 | 3237.5 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 3238.1 | 3348.0 | 109.9 |
| 6606 | Recognition of Faith | 6 | completed | 3362.8 | 3473.0 | 110.2 |
| 10074 | Support Training: Healing | 6 | completed | 3518.2 | 3541.9 | 23.7 |
| 6785 | Boon of Hydris | 6 | completed | 3568.7 | 3590.5 | 21.8 |
| 6610 | Glitterfur Assistance | 6 | completed | 3591.7 | 3772.7 | 181.0 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 3791.8 | 3852.5 | 60.7 |
| 9453 | Venture into Deradune! | 6 | completed | 4013.4 | 4142.6 | 129.2 |
| 3165 | Bloodrush | 6 | completed | 4143.2 | 4320.8 | 177.6 |
| 3167 | Scent of Blood | 6 | completed | 4343.1 | 4450.5 | 107.4 |
| 3170 | Blood for Blood | 6 | completed | 4451.1 | 4487.4 | 36.4 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4513.9 | 4571.9 | 58.0 |
| 3395 | A Skull Without a Home | 6 | completed | 4575.9 | 4583.9 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 4584.5 | 4589.6 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 4596.8 | 4604.6 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 4620.2 | 4645.3 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4664.1 | 4666.7 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 4690.0 | 4721.7 | 31.6 |
| 5420 | Fights of Passage | 6 | completed | 4751.9 | 4754.7 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 4773.0 | 4882.1 | 109.1 |
| 3297 | Eaten! | 7 | completed | 4888.9 | 4963.1 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 4988.9 | 5031.3 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 5031.9 | 5211.2 | 179.3 |
| 3304 | Tamolo's Necromojo | 7 | completed | 5211.8 | 5313.2 | 101.4 |
| 5799 | The Staff and the Shaman | 7 | completed | 5314.0 | 5356.8 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 5401.2 | 5466.2 | 65.0 |
| 3179 | Totem Raider | 7 | completed | 5475.3 | 5537.4 | 62.1 |
| 6334 | Surface-to-Air | 7 | completed | 5595.6 | 5648.1 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 5722.3 | 5792.6 | 70.3 |
| 6593 | Spirits To Tend | 7 | completed | 5828.9 | 5881.9 | 52.9 |
| 6592 | Mouths To Feed  | 7 | completed | 5887.5 | 6040.0 | 152.5 |
| 6594 | Hearts To Grow | 7 | completed | 6053.8 | 6086.3 | 32.6 |
| 6779 | No Refunds | 7 | completed | 6121.1 | 6135.3 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 6135.9 | 6181.2 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 6232.0 | 6244.3 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 6244.9 | 6337.5 | 92.5 |
| 6588 | Fair Trade | 7 | completed | 6338.2 | 6511.9 | 173.7 |
| 6589 | Treacherous Territory | 7 | completed | 6567.7 | 6569.7 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6570.4 | 6669.3 | 98.9 |
| 6591 | The Face of Justice | 7 | completed | 6669.9 | 6677.0 | 7.1 |
| 6600 | The Weight of Victory | 7 | completed | 6701.0 | 6701.6 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 6718.0 | 6791.8 | 73.9 |
| 6582 | Dangerous Highlands | 8 | completed | 6792.8 | 6964.6 | 171.8 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 6966.1 | 7041.1 | 75.0 |
| 6581 | Better Than This | 8 | completed | 7043.1 | 7120.3 | 77.2 |
| 6599 | Shrine of the Masters | 8 | completed | 7152.2 | 7152.8 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 7154.0 | 7276.0 | 122.0 |
| 6577 | Unfortunate Force | 8 | accepted | 7276.6 |  |  |
| 6576 | The Storm's Power | 8 | completed | 7277.3 | 7466.2 | 188.9 |
| 6580 | More than Clay Jars | 8 | completed | 7468.4 | 7582.9 | 114.5 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 7585.1 | 7717.9 | 132.8 |
| 5501 | Dark Moodie Magic | 8 | completed | 7719.2 | 7726.9 | 7.7 |
| 3369 | Clanlord Makaza | 8 | completed | 7737.9 | 7756.0 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 7756.7 | 7820.0 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 7820.7 | 7957.9 | 137.2 |
| 5607 | Capture the Mercenary | 8 | completed | 7958.6 | 8044.7 | 86.1 |
| 5608 | What's Mine is Mine | 8 | completed | 8070.7 | 8147.4 | 76.7 |
| 3163 | A Captive Audience | 8 | completed | 8173.4 | 8178.5 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 8179.1 | 8190.4 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 8201.5 | 8209.2 | 7.7 |
| 3160 | Cornered Prey | 8 | completed | 8209.8 | 8304.4 | 94.6 |
| 3507 | Chua Troubles | 9 | completed | 8339.4 | 8402.6 | 63.2 |
| 5692 | Terminite Containment | 9 | completed | 8405.8 | 8434.0 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 8434.6 | 8711.0 | 276.4 |
| 5758 | Mitey Infestation | 9 | completed | 8712.5 | 8889.9 | 177.4 |
| 5752 | Breaking Eggs | 9 | completed | 8892.4 | 8969.5 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 8970.1 | 9156.0 | 185.8 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 9170.9 | 9226.7 | 55.9 |
| 5693 | Into the Lab Below | 9 | completed | 9252.5 | 9306.1 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 9306.9 | 9446.6 | 139.7 |
| 5694 | Fragments of the Past | 9 | completed | 9473.1 | 9546.0 | 72.9 |
| 5695 | Powering the Fail-Safe | 9 | completed | 9546.7 | 9642.6 | 96.0 |
| 5696 | Terminated! | 9 | completed | 9643.3 | 9714.2 | 70.9 |
| 5625 | Small Modifications | 9 | completed | 9715.8 | 9847.1 | 131.3 |
| 5626 | The Carnivorizor | 9 | completed | 9847.9 | 9897.7 | 49.8 |
| 5627 | Rogue Razortails | 9 | completed | 9898.5 | 9933.2 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 9933.9 | 10008.1 | 74.2 |
| 7016 |  | 9 | completed | 10065.3 | 10101.7 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 10103.0 | 10181.0 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 10181.7 | 10233.3 | 51.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 10242.7 | 10610.5 | 367.8 |
| 6891 | Bug Zapper | 9 | completed | 10611.2 | 10631.5 | 20.3 |
| 6892 | Pincer Business | 9 | completed | 10632.2 | 10655.7 | 23.4 |
| 6889 | Better, Faster, Stronger | 9 | completed | 10656.4 | 10758.0 | 101.6 |
| 6597 | Raving Ravenok | 9 | completed | 10771.3 | 10891.1 | 119.8 |
| 6598 | A Bad Snog | 9 | completed | 10911.5 | 11180.7 | 269.2 |
| 6893 | Egg-Septional Coordination | 9 | completed | 11222.1 | 11292.0 | 69.9 |
| 6908 | Exciting Discoveries | 10 | completed | 11322.2 | 11368.8 | 46.6 |
| 6910 | The Datacube Tells All | 10 | completed | 11369.5 | 11506.9 | 137.4 |
| 6911 | Creepy Origins | 10 | completed | 11507.6 | 11592.0 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 11592.7 | 11727.6 | 134.9 |
| 6913 | Seeing is Believing | 10 | completed | 11728.5 | 11934.8 | 206.3 |
| 6916 | Ultrasonic Barriers | 10 | completed | 11940.7 | 12029.0 | 88.4 |
| 6914 | Security Protocol | 10 | completed | 12029.7 | 12155.0 | 125.4 |
| 6915 | Antiquities Below the Soil | 10 | completed | 12157.2 | 12339.3 | 182.1 |
| 6917 | Power It Up | 10 | completed | 12340.3 | 12436.4 | 96.1 |
| 6918 | Unnatural Selection | 10 | completed | 12494.8 | 12856.8 | 362.1 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 12858.1 | 12858.7 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 12874.1 | 12876.0 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 12876.7 | 13156.2 | 279.4 |
| 5511 | Hostile Negotiations | 10 | completed | 13156.8 | 13231.5 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 13232.4 | 13251.8 | 19.5 |
| 5517 | Autarka's Response | 10 | completed | 13252.5 | 13467.0 | 214.5 |
| 5519 | Picking up the Pieces  | 10 | completed | 13467.7 | 13580.6 | 113.0 |
| 5513 | Challenge the Strongest | 10 | completed | 13599.5 | 13763.4 | 163.9 |
| 5514 | Innovative Methods | 10 | completed | 13764.8 | 13922.3 | 157.5 |
| 5515 | Secrets of the Falkrin | 10 | completed | 13923.5 | 14004.9 | 81.5 |
| 5632 | Cause and Defect | 10 | completed | 14034.6 | 14193.4 | 158.8 |
| 5688 | Zamm in a Jam | 10 | completed | 14217.7 | 14413.6 | 195.9 |
| 3509 | An Aurin Infestation | 11 | completed | 14416.4 | 14478.9 | 62.5 |
| 5633 | Into the Wild | 11 | completed | 14479.6 | 14533.0 | 53.3 |
| 5634 | Wildwood Terraformer | 11 | completed | 14533.6 | 14744.9 | 211.3 |
| 5650 | The Guardian of the Grove | 11 | completed | 14773.9 | 14812.9 | 38.9 |
| 5521 | Primal Air Energies | 11 | completed | 14866.0 | 14976.4 | 110.4 |
| 5520 | Demoralize Them | 11 | completed | 14977.7 | 15148.3 | 170.6 |
| 3645 |  | 11 | accepted | 15149.5 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 15150.8 |  |  |
| 6885 | Language of the Gods | 11 | completed | 15287.3 | 15461.8 | 174.5 |
| 7031 | Augmentations for Analysis | 11 | completed | 15475.0 | 15534.6 | 59.6 |
| 7047 | Mine Control | 11 | completed | 15553.8 | 15588.1 | 34.3 |
| 6656 | Baiting the Giant | 12 | completed | 15603.8 | 15658.2 | 54.4 |
| 6648 | A Vigilant Defense | 12 | completed | 15689.2 | 15708.7 | 19.6 |
| 6649 | Into the Woods | 12 | completed | 15709.4 | 15799.1 | 89.7 |
| 6650 | Scientific Method | 12 | completed | 15799.7 | 16009.2 | 209.4 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 16033.4 | 16110.5 | 77.1 |
| 6814 | Delayed Delivery | 12 | completed | 16111.1 | 16112.3 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 16113.5 | 16193.6 | 80.1 |
| 6652 | Planned Fallout | 12 | completed | 16194.4 | 16328.8 | 134.4 |
| 6806 | Quarantine Enforcement | 12 | completed | 16329.5 | 16422.9 | 93.5 |
| 6653 | The Antidote | 12 | completed | 16423.6 | 16558.0 | 134.4 |
| 6737 | An Act of Aggression | 12 | completed | 16599.5 | 16669.6 | 70.1 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 16670.2 | 16685.4 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 16686.1 | 16766.5 | 80.4 |
| 6615 | Ravenok Menace | 12 | completed | 16767.1 | 16904.7 | 137.5 |
| 6613 | Locating the Crash Site | 12 | completed | 16905.6 | 17021.0 | 115.5 |
| 6617 | Identifying the Deceased | 12 | completed | 17021.8 | 17180.4 | 158.6 |
| 6644 | Copperworth Village | 12 | completed | 17181.0 | 17255.8 | 74.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 17256.5 | 17347.4 | 90.9 |
| 6734 | Knock Knock | 12 | completed | 17348.1 | 17354.7 | 6.6 |
| 6632 | Tall Tales | 12 | completed | 17355.6 | 17411.9 | 56.3 |
| 6636 | Ikthian Insights | 12 | completed | 17412.5 | 17509.8 | 97.2 |
| 6634 | Unidentified Flying Object | 12 | completed | 17510.4 | 17606.9 | 96.5 |
| 6635 | Dead End | 12 | completed | 17614.7 | 17786.5 | 171.8 |
| 6616 | Scaring the Scavengers | 12 | completed | 17840.5 | 17937.5 | 97.0 |
| 6037 | Firewalker SOS | 12 | completed | 17938.9 | 17972.3 | 33.5 |
| 6045 | Hunting the Mercenary | 12 | completed | 17973.0 | 18081.3 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 18082.0 | 18157.9 | 75.9 |
| 6047 | The Root of Treachery | 12 | completed | 18183.7 | 18273.4 | 89.7 |
| 6052 | Up in Flames | 12 | completed | 18314.4 | 18366.6 | 52.2 |
| 5924 | A Shocking Solution | 12 | completed | 18370.1 | 18482.0 | 111.8 |
| 5881 | Conservation Efforts | 12 | completed | 18483.9 | 18591.0 | 107.1 |
| 5911 | Lost Mammodin | 12 | completed | 18591.8 | 18665.1 | 73.3 |
| 5914 | Delivering the Bad News | 12 | completed | 18665.8 | 18781.2 | 115.4 |
| 5915 | Poacher Hunt | 12 | completed | 18781.9 | 18784.8 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 18785.5 | 19053.6 | 268.2 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |

## Counters

- action_set_updates: 11
- activations: 421
- amps_taken: 12
- attackers_cleared: 92
- bags_equipped: 2
- bags_full: 82
- cast_refused_0x33: 375
- cast_refused_0xD: 382
- casts: 2523
- client_packets_received: 432032
- combat_log_entries: 21577
- csi_answered: 68
- deaths: 2
- doors: 32
- equipped_upgrades: 28
- events_not_started: 1
- fight_notes: 3
- fight_seconds: 2006
- fight_secs_died: 8
- fight_secs_futile: 10
- fight_secs_goal: 0
- fight_secs_killed: 1975
- fight_secs_unproven: 13
- fights_died: 1
- fights_futile: 1
- fights_goal: 3
- fights_killed: 442
- fights_unfinished: 6
- fights_unproven: 1
- group_quests_skipped: 9
- heals_cast: 6
- holdouts_ended: 3
- holocrypt_wakes: 2
- items_discarded: 326
- items_sold: 85
- junk_deleted: 243
- kills: 442
- loot_granted: 1035
- loot_offered: 1038
- metres_straight: 133462.08146960553
- metres_walked: 133462.0814695771
- objective_attempts: 324
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 3
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 180
- repairs: 2
- rest_heals: 3
- server_warnings_by_tag: {'Terrain': 1, 'ZoneChange': 32}
- spell_cast_notes: 7
- spells_started: 25679
- taxi_flights: 3
- taxi_gate_other_world: 2
- taxi_no_margin: 7
- taxi_no_no_node_near_target: 313
- taxi_no_no_unlocked_nodes: 80
- taxi_no_no_vendor_in_reach: 344
- taxi_notes: 80
- taxi_s: 309
- teleports: 52
- time_combat_s: 2282
- time_dialog_s: 138
- time_housekeeping_s: 82
- time_loot_s: 372
- time_overhead_s: 413
- time_pump_s: 18779
- time_recover_s: 202
- time_side_s: 133
- time_stuck_s: 17
- time_travel_s: 14298
- time_using_s: 1135
- training_room_entries: 1
- travel_calls: 749
- turn_in_room_made: 0
- units_credited: 439
- units_missed: 4
- vacuums: 448
- xp_kill: 34202
- xp_kill_events: 513
- xp_other: 456
- xp_quest: 65362
- xp_rest_bonus: 0
- zone_changes: 360
