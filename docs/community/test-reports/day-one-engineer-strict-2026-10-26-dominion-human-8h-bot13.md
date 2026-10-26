# Day one: engineer (Dominion), strict mode, 2026-10-26

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `8c8d6927` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 24853.5 s (budget 28800 s) |
| Quests | 178 completed of 183 attempted |
| Deaths | 18 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 13.1 |
| 4 | 917.5 |
| 5 | 3938.1 |
| 6 | 5117.5 |
| 7 | 6518.6 |
| 8 | 7709.8 |
| 9 | 9497.1 |
| 10 | 11875.4 |
| 11 | 13147.7 |
| 12 | 15440.8 |
| 13 | 18814.2 |
| 14 | 21596.5 |
| 15 | 24852.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 17.5 | 161.6 | 144.1 |
| 5856 | Find Artemis Zin | 3 | completed | 162.1 | 323.3 | 161.2 |
| 5857 | Eldan Insecurity | 3 | completed | 323.9 | 428.2 | 104.3 |
| 5867 | Rerouting Power | 3 | completed | 428.7 | 569.2 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 569.8 | 627.0 | 57.2 |
| 6789 | Introduction to the Caretaker | 3 | completed | 627.5 | 628.9 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 630.1 | 660.9 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 687.1 | 712.1 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 748.2 | 748.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 796.3 | 796.9 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 814.4 | 917.3 | 102.9 |
| 8967 | The Wealthy Bones | 3 | completed | 918.8 | 919.3 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 920.5 | 1213.4 | 292.9 |
| 5860 | Automated Repairs | 4 | completed | 1214.1 | 1364.9 | 150.8 |
| 5959 | The Key to Power | 4 | completed | 1365.5 | 1641.9 | 276.4 |
| 5861 | Unlocking Knowledge | 4 | completed | 1642.5 | 1643.3 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1643.9 | 1645.5 | 1.7 |
| 5960 | Skeech Incursion  | 4 | accepted | 1646.6 |  |  |
| 5865 | Lost in the Fog | 5 | accepted | 2048.3 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 2395.9 | 2825.2 | 429.3 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2866.3 | 2885.9 | 19.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3984.0 | 4141.7 | 157.7 |
| 6602 | First Impressions | 6 | completed | 4149.7 | 4168.9 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 4169.5 | 4788.1 | 618.6 |
| 6607 | Heightened Security | 6 | completed | 4184.1 | 4344.7 | 160.6 |
| 6608 | Building Up the Mission | 6 | completed | 4351.0 | 4719.1 | 368.1 |
| 6609 | Mysteries from the Lake | 6 | completed | 4731.6 | 4777.9 | 46.2 |
| 6604 | Vigilance | 6 | completed | 4793.6 | 4881.8 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 4882.4 | 4992.4 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 5007.2 | 5117.4 | 110.2 |
| 10069 | Support Training: Tanking | 6 | completed | 5138.9 | 5349.9 | 211.1 |
| 6785 | Boon of Hydris | 6 | completed | 5376.7 | 5398.6 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 5399.8 | 5600.6 | 200.8 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 5619.9 | 5680.7 | 60.7 |
| 9453 | Venture into Deradune! | 6 | completed | 5841.5 | 5970.7 | 129.2 |
| 3165 | Bloodrush | 6 | completed | 5971.3 | 6184.3 | 213.1 |
| 3167 | Scent of Blood | 6 | completed | 6206.4 | 6324.7 | 118.2 |
| 3170 | Blood for Blood | 6 | completed | 6325.3 | 6357.4 | 32.1 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 6383.9 | 6442.0 | 58.1 |
| 3395 | A Skull Without a Home | 6 | completed | 6446.0 | 6454.0 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 6454.7 | 6459.8 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 6467.0 | 6474.9 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 6490.4 | 6515.6 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6534.6 | 6537.2 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 6560.5 | 6592.2 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 6622.5 | 6625.3 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 6643.6 | 6849.0 | 205.4 |
| 3297 | Eaten! | 7 | completed | 6855.7 | 6929.9 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 6955.8 | 6998.2 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 6998.8 | 7256.3 | 257.5 |
| 3304 | Tamolo's Necromojo | 7 | completed | 7256.9 | 7373.3 | 116.4 |
| 5799 | The Staff and the Shaman | 7 | completed | 7374.1 | 7416.8 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 7461.2 | 7556.1 | 94.9 |
| 3179 | Totem Raider | 7 | completed | 7565.1 | 7709.8 | 144.6 |
| 6334 | Surface-to-Air | 7 | completed | 7786.3 | 7838.9 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 7913.4 | 7983.7 | 70.3 |
| 6593 | Spirits To Tend | 7 | completed | 8020.0 | 8072.9 | 52.9 |
| 6592 | Mouths To Feed  | 7 | completed | 8078.6 | 8241.5 | 162.9 |
| 6594 | Hearts To Grow | 7 | completed | 8255.2 | 8287.9 | 32.7 |
| 6779 | No Refunds | 7 | completed | 8322.6 | 8336.8 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 8337.4 | 8382.7 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 8433.6 | 8446.0 | 12.4 |
| 6587 | All In Good Faith | 7 | completed | 8446.6 | 8539.1 | 92.5 |
| 6588 | Fair Trade | 7 | completed | 8539.8 | 8712.9 | 173.1 |
| 6589 | Treacherous Territory | 7 | completed | 8768.7 | 8770.7 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 8771.3 | 8870.1 | 98.8 |
| 6591 | The Face of Justice | 7 | completed | 8870.7 | 8890.0 | 19.3 |
| 6600 | The Weight of Victory | 7 | completed | 8914.1 | 8914.7 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 8931.1 | 9016.8 | 85.7 |
| 6582 | Dangerous Highlands | 8 | completed | 9017.6 | 9336.8 | 319.3 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 9338.4 | 9417.7 | 79.3 |
| 6581 | Better Than This | 8 | completed | 9419.7 | 9496.8 | 77.2 |
| 6599 | Shrine of the Masters | 8 | completed | 9528.8 | 9529.4 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 9530.7 | 9652.5 | 121.9 |
| 6577 | Unfortunate Force | 8 | accepted | 9653.9 |  |  |
| 6576 | The Storm's Power | 8 | completed | 9654.6 | 9843.4 | 188.8 |
| 6580 | More than Clay Jars | 8 | completed | 9845.7 | 9960.3 | 114.6 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 9962.5 | 10122.6 | 160.1 |
| 5501 | Dark Moodie Magic | 8 | completed | 10123.8 | 10131.4 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 10142.4 | 10160.5 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 10161.2 | 10224.4 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 10225.1 | 10431.1 | 206.0 |
| 5607 | Capture the Mercenary | 8 | completed | 10431.7 | 10789.0 | 357.3 |
| 5608 | What's Mine is Mine | 8 | completed | 10815.1 | 10916.1 | 101.0 |
| 3163 | A Captive Audience | 8 | completed | 10942.1 | 10947.3 | 5.2 |
| 3347 | Arrival of the Luminai | 8 | completed | 10947.9 | 10959.2 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 10970.3 | 10984.1 | 13.8 |
| 3160 | Cornered Prey | 8 | completed | 10984.7 | 11085.3 | 100.5 |
| 3507 | Chua Troubles | 9 | completed | 11120.2 | 11183.4 | 63.2 |
| 5692 | Terminite Containment | 9 | completed | 11186.7 | 11214.8 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 11215.4 | 11618.3 | 402.9 |
| 5758 | Mitey Infestation | 9 | completed | 11619.7 | 11875.4 | 255.7 |
| 5752 | Breaking Eggs | 9 | completed | 11878.1 | 11955.1 | 77.0 |
| 5751 | Venom Sacs | 9 | completed | 11955.7 | 12226.3 | 270.6 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 12241.7 | 12297.5 | 55.8 |
| 5693 | Into the Lab Below | 9 | completed | 12323.2 | 12376.8 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 12377.6 | 12575.7 | 198.1 |
| 5694 | Fragments of the Past | 9 | completed | 12602.2 | 12688.8 | 86.6 |
| 5695 | Powering the Fail-Safe | 9 | completed | 12689.4 | 12808.6 | 119.1 |
| 5696 | Terminated! | 9 | completed | 12809.2 | 12880.1 | 70.9 |
| 5625 | Small Modifications | 9 | completed | 12881.5 | 13049.7 | 168.2 |
| 5626 | The Carnivorizor | 9 | completed | 13050.3 | 13112.0 | 61.7 |
| 5627 | Rogue Razortails | 9 | completed | 13113.0 | 13147.7 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 13148.5 | 13233.1 | 84.6 |
| 7016 |  | 9 | completed | 13290.3 | 13326.7 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 13328.0 | 13406.1 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 13406.8 | 13458.4 | 51.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 13467.8 | 13840.6 | 372.8 |
| 6891 | Bug Zapper | 9 | completed | 13841.2 | 13861.4 | 20.1 |
| 6892 | Pincer Business | 9 | completed | 13862.1 | 13885.5 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 13886.1 | 13987.4 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 14000.5 | 14138.0 | 137.4 |
| 6598 | A Bad Snog | 9 | completed | 14158.2 | 14608.3 | 450.1 |
| 6893 | Egg-Septional Coordination | 9 | completed | 14650.7 | 14720.5 | 69.8 |
| 6908 | Exciting Discoveries | 10 | completed | 14750.5 | 14797.1 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 14797.7 | 14989.7 | 191.9 |
| 6911 | Creepy Origins | 10 | completed | 14990.3 | 15074.6 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 15075.4 | 15217.4 | 142.0 |
| 6913 | Seeing is Believing | 10 | completed | 15218.0 | 15436.5 | 218.5 |
| 6916 | Ultrasonic Barriers | 10 | completed | 15442.5 | 15575.6 | 133.1 |
| 6914 | Security Protocol | 10 | completed | 15576.3 | 15713.9 | 137.5 |
| 6915 | Antiquities Below the Soil | 10 | completed | 15716.1 | 15918.5 | 202.4 |
| 6917 | Power It Up | 10 | completed | 15919.6 | 16015.4 | 95.9 |
| 6918 | Unnatural Selection | 10 | completed | 16073.6 | 16458.9 | 385.3 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 16460.2 | 16460.7 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 16476.3 | 16478.2 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 16478.8 | 16791.5 | 312.7 |
| 5511 | Hostile Negotiations | 10 | completed | 16792.2 | 16866.9 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 16867.8 | 16887.3 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 16888.0 | 17261.8 | 373.8 |
| 5519 | Picking up the Pieces  | 10 | completed | 17262.4 | 17399.3 | 136.9 |
| 5513 | Challenge the Strongest | 10 | completed | 17418.2 | 17987.5 | 569.3 |
| 5514 | Innovative Methods | 10 | completed | 17988.9 | 18175.2 | 186.3 |
| 5515 | Secrets of the Falkrin | 10 | completed | 18176.4 | 18272.0 | 95.6 |
| 5632 | Cause and Defect | 10 | completed | 18301.8 | 18468.2 | 166.4 |
| 5688 | Zamm in a Jam | 10 | completed | 18492.6 | 18760.4 | 267.8 |
| 3509 | An Aurin Infestation | 11 | completed | 18763.2 | 18830.7 | 67.5 |
| 5633 | Into the Wild | 11 | completed | 18831.5 | 18905.6 | 74.1 |
| 5634 | Wildwood Terraformer | 11 | completed | 18906.2 | 19561.7 | 655.4 |
| 5650 | The Guardian of the Grove | 11 | completed | 19590.7 | 19646.1 | 55.3 |
| 5521 | Primal Air Energies | 11 | completed | 19699.0 | 19817.6 | 118.6 |
| 5520 | Demoralize Them | 11 | completed | 19818.9 | 20038.1 | 219.2 |
| 3645 |  | 11 | accepted | 20039.3 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 20040.6 |  |  |
| 6885 | Language of the Gods | 11 | completed | 20176.8 | 20372.5 | 195.8 |
| 7031 | Augmentations for Analysis | 11 | completed | 20385.8 | 20463.7 | 77.9 |
| 7047 | Mine Control | 11 | completed | 20482.7 | 20528.2 | 45.5 |
| 6656 | Baiting the Giant | 12 | completed | 20543.6 | 20607.2 | 63.6 |
| 6648 | A Vigilant Defense | 12 | completed | 20636.0 | 20666.8 | 30.8 |
| 6649 | Into the Woods | 12 | completed | 20667.4 | 20777.4 | 109.9 |
| 6650 | Scientific Method | 12 | completed | 20778.0 | 21058.6 | 280.6 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 21082.9 | 21180.4 | 97.5 |
| 6814 | Delayed Delivery | 12 | completed | 21181.1 | 21182.2 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 21183.4 | 21270.8 | 87.4 |
| 6652 | Planned Fallout | 12 | completed | 21271.4 | 21423.9 | 152.5 |
| 6806 | Quarantine Enforcement | 12 | completed | 21424.6 | 21596.5 | 171.9 |
| 6653 | The Antidote | 12 | completed | 21597.4 | 21760.6 | 163.2 |
| 6737 | An Act of Aggression | 12 | completed | 21802.1 | 22059.5 | 257.4 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 22060.2 | 22075.5 | 15.3 |
| 6612 | Sobering Up | 12 | completed | 22076.2 | 22156.8 | 80.6 |
| 6615 | Ravenok Menace | 12 | completed | 22157.5 | 22379.4 | 221.9 |
| 6613 | Locating the Crash Site | 12 | completed | 22380.2 | 22495.8 | 115.7 |
| 6617 | Identifying the Deceased | 12 | completed | 22497.2 | 22656.4 | 159.2 |
| 6644 | Copperworth Village | 12 | completed | 22657.1 | 22732.0 | 74.9 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 22732.7 | 22823.7 | 91.0 |
| 6734 | Knock Knock | 12 | completed | 22824.4 | 22845.9 | 21.5 |
| 6632 | Tall Tales | 12 | completed | 22846.9 | 22903.2 | 56.4 |
| 6636 | Ikthian Insights | 12 | completed | 22904.0 | 23023.6 | 119.6 |
| 6634 | Unidentified Flying Object | 12 | completed | 23024.2 | 23120.7 | 96.4 |
| 6635 | Dead End | 12 | completed | 23128.5 | 23466.3 | 337.8 |
| 6616 | Scaring the Scavengers | 12 | completed | 23520.2 | 23617.3 | 97.1 |
| 6037 | Firewalker SOS | 12 | completed | 23618.5 | 23651.8 | 33.3 |
| 6045 | Hunting the Mercenary | 12 | completed | 23652.5 | 23760.8 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 23761.5 | 23873.8 | 112.3 |
| 6047 | The Root of Treachery | 12 | completed | 23899.6 | 24006.9 | 107.4 |
| 6052 | Up in Flames | 12 | completed | 24047.9 | 24114.1 | 66.3 |
| 5924 | A Shocking Solution | 12 | completed | 24117.7 | 24266.1 | 148.5 |
| 5881 | Conservation Efforts | 12 | completed | 24268.1 | 24422.0 | 153.9 |
| 5911 | Lost Mammodin | 12 | completed | 24422.7 | 24503.8 | 81.1 |
| 5914 | Delivering the Bad News | 12 | completed | 24504.4 | 24620.0 | 115.6 |
| 5915 | Poacher Hunt | 12 | completed | 24620.7 | 24623.7 | 3.0 |
| 5921 | Hunters Become Hunted | 12 | completed | 24624.4 | 24831.0 | 206.6 |
| 5922 | What Must Be Done | 12 | completed | 24831.8 | 24847.0 | 15.2 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5960 Skeech Incursion  | the objective didn't advance in three tries | activate [26640]; objective text: "Collapse $m(creature=26640)"; progress 0/5 after 3 attempts (184 s last) |  |
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 0/3 after 3 attempts (187 s last) |  |
| event_not_started | 1 |  | a public event didn't start on arrival | public event 163 (The Iron Sentry (Levian Bay, Greyshore)) didn't start on arrival: its units alive within the radius [25992] (of [25992]); events in the zone %{} |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |

## Counters

- action_set_in_combat: 3
- action_set_updates: 10
- activations: 481
- amps_taken: 12
- attackers_cleared: 113
- bags_equipped: 2
- bags_full: 57
- cast_refused_0x33: 87
- cast_refused_0xD: 258
- casts: 5187
- client_packets_received: 462252
- combat_log_entries: 20368
- csi_answered: 67
- deaths: 18
- doors: 36
- equipped_upgrades: 22
- events_not_started: 1
- fight_notes: 22
- fight_seconds: 5792
- fight_secs_died: 162
- fight_secs_futile: 40
- fight_secs_goal: 14
- fight_secs_killed: 4916
- fight_secs_timeout: 660
- fights_died: 7
- fights_futile: 4
- fights_goal: 3
- fights_killed: 500
- fights_timeout: 11
- fights_unfinished: 25
- group_quests_skipped: 9
- holdouts_ended: 9
- holocrypt_wakes: 11
- items_discarded: 279
- items_sold: 88
- junk_deleted: 216
- kills: 500
- loot_granted: 1010
- loot_offered: 1018
- metres_straight: 138091.86306479527
- metres_walked: 138090.86306478753
- objective_attempts: 345
- path_missions_tried: 3
- position_resyncs: 5
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 178
- repairs: 5
- retreats: 10
- server_warnings_by_tag: {'Ability': 3, 'MoveCheck': 2, 'Terrain': 1, 'ZoneChange': 44, 'ZoneMap': 1}
- spell_cast_notes: 7
- spells_started: 25988
- taxi_flights: 3
- taxi_gate_other_world: 2
- taxi_no_margin: 7
- taxi_no_no_node_near_target: 300
- taxi_no_no_unlocked_nodes: 99
- taxi_no_no_vendor_in_reach: 359
- taxi_notes: 80
- taxi_s: 309
- teleports: 65
- time_combat_s: 6052
- time_dialog_s: 131
- time_housekeeping_s: 75
- time_loot_s: 429
- time_overhead_s: 494
- time_pump_s: 24481
- time_recover_s: 1133
- time_side_s: 108
- time_stuck_s: 1053
- time_travel_s: 14804
- time_using_s: 1628
- training_room_entries: 1
- travel_calls: 770
- turn_in_room_made: 0
- units_credited: 433
- units_missed: 2
- vacuums: 494
- xp_kill: 34578
- xp_kill_events: 529
- xp_other: 76
- xp_quest: 65906
- xp_rest_bonus: 0
- zone_changes: 383
