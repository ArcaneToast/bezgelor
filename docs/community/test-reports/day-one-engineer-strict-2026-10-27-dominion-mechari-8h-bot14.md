# Day one: engineer (Dominion, mechari), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `b3095e60` |
| Race | mechari |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 23540.0 s (budget 28800 s) |
| Quests | 177 completed of 182 attempted |
| Deaths | 19 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=mechari DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 4.6 |
| 4 | 916.2 |
| 5 | 2533.4 |
| 6 | 4392.5 |
| 7 | 5975.1 |
| 8 | 7097.5 |
| 9 | 8811.4 |
| 10 | 10945.8 |
| 11 | 12259.2 |
| 12 | 14754.0 |
| 13 | 17538.6 |
| 14 | 20624.2 |
| 15 | 23539.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.7 | 158.5 | 149.8 |
| 5856 | Find Artemis Zin | 3 | completed | 159.0 | 322.4 | 163.4 |
| 5857 | Eldan Insecurity | 3 | completed | 323.0 | 427.2 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 427.8 | 568.3 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 568.8 | 625.9 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 626.5 | 627.9 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 629.1 | 659.9 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 686.0 | 711.0 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 747.1 | 747.7 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 795.2 | 795.7 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 813.3 | 916.0 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 917.5 | 918.0 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 919.2 | 1269.4 | 350.2 |
| 5860 | Automated Repairs | 4 | completed | 1270.2 | 1420.9 | 150.7 |
| 5959 | The Key to Power | 4 | completed | 1421.4 | 1685.1 | 263.6 |
| 5861 | Unlocking Knowledge | 4 | completed | 1685.6 | 1686.4 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1687.0 | 1688.7 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1689.7 | 2150.5 | 460.8 |
| 5865 | Lost in the Fog | 5 | accepted | 2151.7 |  |  |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2500.5 | 2501.1 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3622.4 | 3778.1 | 155.8 |
| 6602 | First Impressions | 6 | completed | 3786.3 | 3805.5 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3806.1 | 4388.2 | 582.0 |
| 6607 | Heightened Security | 6 | completed | 3820.7 | 3997.0 | 176.3 |
| 6608 | Building Up the Mission | 6 | completed | 4008.6 | 4319.2 | 310.6 |
| 6609 | Mysteries from the Lake | 6 | completed | 4331.7 | 4377.9 | 46.2 |
| 6604 | Vigilance | 6 | completed | 4393.1 | 4481.4 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 4482.1 | 4592.1 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 4607.6 | 4717.8 | 110.2 |
| 10069 | Support Training: Tanking | 6 | completed | 4763.3 | 4971.4 | 208.1 |
| 6785 | Boon of Hydris | 6 | completed | 4998.2 | 5020.0 | 21.8 |
| 6610 | Glitterfur Assistance | 6 | completed | 5021.3 | 5219.3 | 198.0 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 5238.6 | 5299.3 | 60.7 |
| 9453 | Venture into Deradune! | 6 | completed | 5460.1 | 5589.3 | 129.2 |
| 3165 | Bloodrush | 6 | completed | 5589.9 | 5780.5 | 190.6 |
| 3167 | Scent of Blood | 6 | completed | 5802.6 | 5921.9 | 119.3 |
| 3170 | Blood for Blood | 6 | completed | 5922.5 | 5953.6 | 31.1 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 5980.3 | 6038.3 | 58.0 |
| 3395 | A Skull Without a Home | 6 | completed | 6042.3 | 6050.3 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 6050.9 | 6056.0 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 6063.2 | 6071.0 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 6086.6 | 6111.7 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6130.5 | 6133.1 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 6156.4 | 6188.1 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 6218.3 | 6221.2 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 6239.5 | 6432.1 | 192.6 |
| 3297 | Eaten! | 7 | completed | 6438.7 | 6513.0 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 6538.7 | 6581.1 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 6581.7 | 6801.5 | 219.8 |
| 3304 | Tamolo's Necromojo | 7 | completed | 6802.1 | 6915.9 | 113.8 |
| 5799 | The Staff and the Shaman | 7 | completed | 6916.6 | 6959.3 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 7003.8 | 7097.3 | 93.6 |
| 3179 | Totem Raider | 7 | completed | 7106.2 | 7205.8 | 99.5 |
| 6334 | Surface-to-Air | 7 | completed | 7263.2 | 7315.8 | 52.5 |
| 6485 | Unstable Accelerite | 7 | completed | 7389.9 | 7460.1 | 70.3 |
| 6593 | Spirits To Tend | 7 | completed | 7496.5 | 7549.3 | 52.8 |
| 6592 | Mouths To Feed  | 7 | completed | 7555.0 | 7718.8 | 163.8 |
| 6594 | Hearts To Grow | 7 | completed | 7732.4 | 7765.0 | 32.5 |
| 6779 | No Refunds | 7 | completed | 7799.7 | 7813.9 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 7814.5 | 7859.7 | 45.2 |
| 6807 | Before the Storm | 7 | completed | 7910.5 | 7922.7 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 7923.4 | 8016.0 | 92.6 |
| 6588 | Fair Trade | 7 | completed | 8016.7 | 8189.5 | 172.8 |
| 6589 | Treacherous Territory | 7 | completed | 8266.8 | 8268.7 | 1.9 |
| 6590 | The Cruel and the Credulous | 7 | completed | 8269.4 | 8368.1 | 98.8 |
| 6591 | The Face of Justice | 7 | completed | 8368.7 | 8387.1 | 18.4 |
| 6600 | The Weight of Victory | 7 | completed | 8411.1 | 8411.7 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 8428.1 | 8513.8 | 85.7 |
| 6582 | Dangerous Highlands | 8 | completed | 8514.6 | 8811.2 | 296.6 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 8812.9 | 8892.5 | 79.6 |
| 6581 | Better Than This | 8 | completed | 8894.5 | 8971.8 | 77.2 |
| 6599 | Shrine of the Masters | 8 | completed | 9003.6 | 9004.2 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 9006.3 | 9128.2 | 121.9 |
| 6577 | Unfortunate Force | 8 | accepted | 9129.7 |  |  |
| 6576 | The Storm's Power | 8 | completed | 9130.3 | 9319.1 | 188.8 |
| 6580 | More than Clay Jars | 8 | completed | 9321.3 | 9435.8 | 114.5 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 9438.0 | 9596.0 | 158.0 |
| 5501 | Dark Moodie Magic | 8 | completed | 9597.2 | 9604.8 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 9615.8 | 9634.0 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 9634.6 | 9697.9 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 9698.5 | 9888.0 | 189.5 |
| 5607 | Capture the Mercenary | 8 | completed | 9888.6 | 9972.4 | 83.8 |
| 5608 | What's Mine is Mine | 8 | completed | 9998.4 | 10092.8 | 94.4 |
| 3163 | A Captive Audience | 8 | completed | 10118.9 | 10124.0 | 5.2 |
| 3347 | Arrival of the Luminai | 8 | completed | 10124.7 | 10135.9 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 10147.1 | 10150.8 | 3.7 |
| 3160 | Cornered Prey | 8 | completed | 10151.4 | 10250.6 | 99.2 |
| 3507 | Chua Troubles | 9 | completed | 10285.6 | 10348.9 | 63.3 |
| 5692 | Terminite Containment | 9 | completed | 10352.2 | 10380.3 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 10380.9 | 10737.2 | 356.3 |
| 5758 | Mitey Infestation | 9 | completed | 10738.6 | 10980.2 | 241.6 |
| 5752 | Breaking Eggs | 9 | completed | 10982.7 | 11059.8 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 11060.5 | 11313.1 | 252.6 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 11328.4 | 11384.2 | 55.8 |
| 5693 | Into the Lab Below | 9 | completed | 11410.0 | 11463.7 | 53.7 |
| 5698 | Terminite Tissue Trial | 9 | completed | 11464.5 | 11682.3 | 217.8 |
| 5694 | Fragments of the Past | 9 | completed | 11708.9 | 11796.3 | 87.5 |
| 5695 | Powering the Fail-Safe | 9 | completed | 11797.0 | 11909.8 | 112.9 |
| 5696 | Terminated! | 9 | completed | 11910.5 | 11981.4 | 70.9 |
| 5625 | Small Modifications | 9 | completed | 11982.8 | 12196.1 | 213.3 |
| 5626 | The Carnivorizor | 9 | completed | 12196.7 | 12259.0 | 62.3 |
| 5627 | Rogue Razortails | 9 | completed | 12260.0 | 12294.6 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 12295.3 | 12387.6 | 92.3 |
| 7016 |  | 9 | completed | 12444.8 | 12481.2 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 12482.4 | 12560.5 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 12561.1 | 12612.7 | 51.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 12622.3 | 13076.5 | 454.2 |
| 6892 | Pincer Business | 9 | completed | 13077.1 | 13100.8 | 23.7 |
| 6891 | Bug Zapper | 9 | completed | 13101.5 | 13121.6 | 20.1 |
| 6889 | Better, Faster, Stronger | 9 | completed | 13122.4 | 13223.6 | 101.3 |
| 6597 | Raving Ravenok | 9 | completed | 13236.8 | 13381.1 | 144.2 |
| 6598 | A Bad Snog | 9 | completed | 13401.3 | 13934.5 | 533.2 |
| 6893 | Egg-Septional Coordination | 9 | completed | 13977.0 | 14046.7 | 69.7 |
| 6908 | Exciting Discoveries | 10 | completed | 14076.8 | 14123.3 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 14123.9 | 14280.7 | 156.8 |
| 6911 | Creepy Origins | 10 | completed | 14281.3 | 14365.6 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 14366.2 | 14512.1 | 145.9 |
| 6913 | Seeing is Believing | 10 | completed | 14512.8 | 14749.8 | 236.9 |
| 6916 | Ultrasonic Barriers | 10 | completed | 14755.8 | 14869.6 | 113.8 |
| 6914 | Security Protocol | 10 | completed | 14870.2 | 14966.0 | 95.8 |
| 6915 | Antiquities Below the Soil | 10 | completed | 14968.3 | 15160.3 | 192.1 |
| 6917 | Power It Up | 10 | completed | 15161.3 | 15257.5 | 96.2 |
| 6918 | Unnatural Selection | 10 | completed | 15315.8 | 15712.3 | 396.5 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 15713.6 | 15714.2 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 15729.7 | 15731.6 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 15732.3 | 16052.2 | 320.0 |
| 5511 | Hostile Negotiations | 10 | completed | 16052.9 | 16127.7 | 74.8 |
| 5512 | Rescue the Emissaries | 10 | completed | 16128.5 | 16148.0 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 16148.6 | 16370.1 | 221.5 |
| 5519 | Picking up the Pieces  | 10 | completed | 16370.9 | 16494.4 | 123.5 |
| 5513 | Challenge the Strongest | 10 | completed | 16513.4 | 16721.1 | 207.6 |
| 5514 | Innovative Methods | 10 | completed | 16722.5 | 16926.7 | 204.2 |
| 5515 | Secrets of the Falkrin | 10 | completed | 16927.9 | 17023.7 | 95.8 |
| 5632 | Cause and Defect | 10 | completed | 17053.4 | 17232.2 | 178.8 |
| 5688 | Zamm in a Jam | 10 | completed | 17256.6 | 17538.6 | 281.9 |
| 3509 | An Aurin Infestation | 11 | completed | 17541.5 | 17589.8 | 48.3 |
| 5633 | Into the Wild | 11 | completed | 17590.5 | 17682.7 | 92.2 |
| 5634 | Wildwood Terraformer | 11 | completed | 17683.3 | 18348.9 | 665.6 |
| 5650 | The Guardian of the Grove | 11 | completed | 18378.0 | 18433.6 | 55.6 |
| 5521 | Primal Air Energies | 11 | completed | 18486.6 | 18604.9 | 118.3 |
| 5520 | Demoralize Them | 11 | completed | 18606.2 | 18818.1 | 212.0 |
| 3645 |  | 11 | accepted | 18819.4 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 18820.7 |  |  |
| 6885 | Language of the Gods | 11 | completed | 18958.7 | 19143.2 | 184.5 |
| 7031 | Augmentations for Analysis | 11 | completed | 19156.5 | 19337.8 | 181.4 |
| 7047 | Mine Control | 11 | completed | 19356.8 | 19406.0 | 49.2 |
| 6656 | Baiting the Giant | 12 | completed | 19425.2 | 19490.7 | 65.5 |
| 6648 | A Vigilant Defense | 12 | completed | 19518.0 | 19553.2 | 35.2 |
| 6649 | Into the Woods | 12 | completed | 19553.8 | 19697.4 | 143.6 |
| 6650 | Scientific Method | 12 | completed | 19698.0 | 20029.0 | 331.0 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 20053.4 | 20171.5 | 118.1 |
| 6814 | Delayed Delivery | 12 | completed | 20191.3 | 20192.5 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 20193.7 | 20281.3 | 87.6 |
| 6652 | Planned Fallout | 12 | completed | 20282.0 | 20441.0 | 159.0 |
| 6806 | Quarantine Enforcement | 12 | completed | 20441.7 | 20624.2 | 182.5 |
| 6653 | The Antidote | 12 | completed | 20625.1 | 20789.4 | 164.3 |
| 6737 | An Act of Aggression | 12 | completed | 20830.9 | 20918.7 | 87.7 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 20919.3 | 20934.5 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 20935.2 | 21015.5 | 80.4 |
| 6615 | Ravenok Menace | 12 | completed | 21016.2 | 21225.3 | 209.1 |
| 6613 | Locating the Crash Site | 12 | completed | 21226.1 | 21341.5 | 115.4 |
| 6617 | Identifying the Deceased | 12 | completed | 21342.2 | 21500.8 | 158.6 |
| 6644 | Copperworth Village | 12 | completed | 21501.4 | 21576.1 | 74.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 21576.8 | 21667.6 | 90.9 |
| 6734 | Knock Knock | 12 | completed | 21668.3 | 21685.9 | 17.6 |
| 6632 | Tall Tales | 12 | completed | 21686.8 | 21743.3 | 56.5 |
| 6636 | Ikthian Insights | 12 | completed | 21744.0 | 21862.4 | 118.4 |
| 6634 | Unidentified Flying Object | 12 | completed | 21863.1 | 21959.7 | 96.5 |
| 6635 | Dead End | 12 | completed | 21967.5 | 22242.9 | 275.4 |
| 6616 | Scaring the Scavengers | 12 | completed | 22296.8 | 22394.0 | 97.2 |
| 6037 | Firewalker SOS | 12 | completed | 22395.2 | 22428.6 | 33.3 |
| 6045 | Hunting the Mercenary | 12 | completed | 22429.2 | 22537.5 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 22538.2 | 22655.5 | 117.3 |
| 6047 | The Root of Treachery | 12 | completed | 22681.2 | 22790.7 | 109.5 |
| 6052 | Up in Flames | 12 | completed | 22831.7 | 22903.7 | 72.0 |
| 5924 | A Shocking Solution | 12 | completed | 22907.2 | 23048.0 | 140.8 |
| 5881 | Conservation Efforts | 12 | completed | 23049.9 | 23157.1 | 107.2 |
| 5911 | Lost Mammodin | 12 | completed | 23157.7 | 23193.0 | 35.3 |
| 5914 | Delivering the Bad News | 12 | completed | 23193.6 | 23309.1 | 115.4 |
| 5915 | Poacher Hunt | 12 | completed | 23309.7 | 23312.6 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 23313.3 | 23524.6 | 211.3 |
| 5922 | What Must Be Done | 12 | achieved | 23525.3 |  |  |
| 5864 | Unwelcome Guests | 5 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 0/3 after 3 attempts (119 s last) |  |
| accept_refused | 1 | 5864 Unwelcome Guests | the server didn't accept the quest | no ServerQuestStateChange Accepted from Kevo (26081) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |

## Counters

- action_set_in_combat: 3
- action_set_updates: 9
- activations: 429
- amps_taken: 11
- attackers_cleared: 123
- bags_equipped: 2
- bags_full: 73
- cast_refused_0x33: 90
- cast_refused_0xD: 267
- casts: 5053
- client_packets_received: 750147
- combat_log_entries: 34961
- creatures_avoided: 1
- csi_answered: 67
- deaths: 19
- doors: 40
- equipped_upgrades: 27
- events_finished: 1
- events_joined: 1
- fight_notes: 12
- fight_seconds: 5474
- fight_secs_died: 47
- fight_secs_goal: 11
- fight_secs_killed: 5176
- fight_secs_timeout: 240
- fights_died: 8
- fights_goal: 3
- fights_killed: 523
- fights_timeout: 4
- fights_unfinished: 15
- group_quests_skipped: 9
- holdouts_ended: 9
- holocrypt_wakes: 11
- items_discarded: 332
- items_sold: 72
- junk_deleted: 262
- kills: 523
- loot_granted: 1081
- loot_offered: 1090
- metres_straight: 135365.7148228199
- metres_walked: 135261.5473189681
- objective_attempts: 345
- path_missions_tried: 3
- position_resyncs: 4
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 12
- quests_completed: 177
- repairs: 5
- retreats: 8
- server_warnings_by_tag: {'Ability': 3, 'Challenge': 1, 'MoveCheck': 2, 'Quest': 1, 'Terrain': 1, 'ZoneChange': 50}
- spell_cast_notes: 8
- spells_started: 43194
- taxi_flights: 3
- taxi_gate_other_world: 2
- taxi_no_margin: 7
- taxi_no_no_node_near_target: 314
- taxi_no_no_unlocked_nodes: 99
- taxi_no_no_vendor_in_reach: 350
- taxi_notes: 80
- taxi_s: 309
- teleports: 68
- time_combat_s: 5746
- time_dialog_s: 158
- time_housekeeping_s: 81
- time_loot_s: 448
- time_overhead_s: 432
- time_pump_s: 23193
- time_recover_s: 878
- time_side_s: 126
- time_stuck_s: 255
- time_travel_s: 14495
- time_using_s: 1175
- training_room_entries: 1
- travel_calls: 775
- turn_in_room_made: 0
- units_credited: 437
- units_missed: 3
- vacuums: 520
- xp_kill: 34528
- xp_kill_events: 547
- xp_other: 456
- xp_quest: 64938
- xp_rest_bonus: 0
- zone_changes: 391
