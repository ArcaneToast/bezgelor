# Day one: spellslinger (Dominion), strict mode, 2026-10-26

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `8c8d6927` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 27910.7 s (budget 28800 s) |
| Quests | 177 completed of 184 attempted |
| Deaths | 41 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 12.7 |
| 4 | 959.3 |
| 5 | 3476.1 |
| 6 | 5143.2 |
| 7 | 6922.3 |
| 8 | 8723.3 |
| 9 | 10648.5 |
| 10 | 13085.0 |
| 11 | 14949.5 |
| 12 | 17655.4 |
| 13 | 21318.2 |
| 14 | 24575.0 |
| 15 | 27910.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 16.8 | 174.6 | 157.7 |
| 5856 | Find Artemis Zin | 3 | completed | 175.1 | 365.2 | 190.1 |
| 5857 | Eldan Insecurity | 3 | completed | 365.9 | 470.1 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 470.7 | 611.2 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 611.8 | 668.9 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 669.5 | 670.8 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 672.0 | 702.8 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 729.0 | 754.0 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 790.1 | 790.7 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 838.2 | 838.8 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 856.3 | 959.1 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 960.6 | 961.2 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 962.3 | 1690.0 | 727.7 |
| 5860 | Automated Repairs | 4 | completed | 1690.7 | 1841.5 | 150.7 |
| 5959 | The Key to Power | 4 | completed | 1842.1 | 2198.5 | 356.5 |
| 5861 | Unlocking Knowledge | 4 | completed | 2199.1 | 2199.9 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 2200.5 | 2202.1 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 2203.2 | 2597.8 | 394.6 |
| 5865 | Lost in the Fog | 5 | accepted | 2598.9 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 2945.0 | 3318.1 | 373.1 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 3362.0 | 3387.3 | 25.3 |
| 9165 | The Amenities of Lightreach | 5 | completed | 4310.7 | 4466.5 | 155.7 |
| 6602 | First Impressions | 6 | completed | 4474.8 | 4494.0 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 4494.6 | 5138.8 | 644.2 |
| 6607 | Heightened Security | 6 | completed | 4509.2 | 4727.9 | 218.7 |
| 6608 | Building Up the Mission | 6 | completed | 4739.5 | 5069.7 | 330.2 |
| 6609 | Mysteries from the Lake | 6 | completed | 5082.3 | 5128.5 | 46.2 |
| 6604 | Vigilance | 6 | completed | 5143.9 | 5232.2 | 88.3 |
| 6605 | Against All Odds | 6 | completed | 5232.8 | 5342.8 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 5357.6 | 5467.8 | 110.2 |
| 10074 | Support Training: Healing | 6 | completed | 5513.0 | 5575.7 | 62.6 |
| 6785 | Boon of Hydris | 6 | completed | 5602.4 | 5624.3 | 21.8 |
| 6610 | Glitterfur Assistance | 6 | completed | 5625.5 | 6078.3 | 452.8 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 6097.6 | 6158.3 | 60.7 |
| 9453 | Venture into Deradune! | 6 | completed | 6319.1 | 6448.3 | 129.1 |
| 3165 | Bloodrush | 6 | completed | 6448.9 | 6654.4 | 205.5 |
| 3167 | Scent of Blood | 6 | completed | 6677.3 | 6806.8 | 129.5 |
| 3170 | Blood for Blood | 6 | completed | 6807.4 | 6837.7 | 30.3 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 6864.2 | 6922.3 | 58.0 |
| 3395 | A Skull Without a Home | 6 | completed | 6926.4 | 6934.5 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 6935.1 | 6940.2 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 6947.4 | 6955.3 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 6970.8 | 6995.9 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 7014.8 | 7017.4 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 7040.7 | 7072.3 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 7102.5 | 7105.4 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 7123.7 | 7581.5 | 457.8 |
| 3297 | Eaten! | 7 | completed | 7588.1 | 7662.3 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 7688.4 | 7730.7 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 7731.3 | 8385.1 | 653.8 |
| 3304 | Tamolo's Necromojo | 7 | completed | 8385.7 | 8526.1 | 140.3 |
| 5799 | The Staff and the Shaman | 7 | completed | 8527.0 | 8569.8 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 8614.3 | 8723.0 | 108.7 |
| 3179 | Totem Raider | 7 | completed | 8732.0 | 8778.5 | 46.5 |
| 6334 | Surface-to-Air | 7 | completed | 8836.1 | 8888.7 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 8962.8 | 9033.0 | 70.3 |
| 6593 | Spirits To Tend | 7 | completed | 9069.4 | 9122.3 | 52.9 |
| 6592 | Mouths To Feed  | 7 | completed | 9127.9 | 9374.5 | 246.5 |
| 6594 | Hearts To Grow | 7 | completed | 9388.1 | 9420.6 | 32.5 |
| 6779 | No Refunds | 7 | completed | 9455.3 | 9469.5 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 9470.1 | 9515.4 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 9566.1 | 9578.4 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 9579.0 | 9671.6 | 92.6 |
| 6588 | Fair Trade | 7 | completed | 9672.5 | 9845.6 | 173.1 |
| 6589 | Treacherous Territory | 7 | completed | 9901.4 | 9903.4 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 9904.0 | 10002.9 | 98.9 |
| 6591 | The Face of Justice | 7 | completed | 10003.6 | 10022.8 | 19.2 |
| 6600 | The Weight of Victory | 7 | completed | 10046.9 | 10047.5 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 10063.9 | 10158.7 | 94.8 |
| 6582 | Dangerous Highlands | 8 | completed | 10159.5 | 10566.4 | 406.9 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 10567.9 | 10648.5 | 80.6 |
| 6581 | Better Than This | 8 | completed | 10650.7 | 10727.9 | 77.3 |
| 6599 | Shrine of the Masters | 8 | completed | 10759.8 | 10760.4 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 10761.7 | 10883.6 | 121.9 |
| 6577 | Unfortunate Force | 8 | accepted | 10884.2 |  |  |
| 6576 | The Storm's Power | 8 | completed | 10884.9 | 11073.6 | 188.7 |
| 6580 | More than Clay Jars | 8 | completed | 11075.8 | 11190.3 | 114.5 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 11192.4 | 11375.9 | 183.4 |
| 5501 | Dark Moodie Magic | 8 | completed | 11377.1 | 11384.7 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 11395.7 | 11413.9 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 11414.5 | 11477.8 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 11478.4 | 11737.7 | 259.3 |
| 5607 | Capture the Mercenary | 8 | accepted | 11738.3 |  |  |
| 5608 | What's Mine is Mine | 8 | completed | 12080.6 | 12223.7 | 143.1 |
| 3162 | Communications Blackout | 8 | completed | 12249.8 | 12253.5 | 3.8 |
| 3160 | Cornered Prey | 8 | completed | 12254.2 | 12365.1 | 111.0 |
| 5625 | Small Modifications | 9 | completed | 12392.3 | 12870.8 | 478.5 |
| 5626 | The Carnivorizor | 9 | completed | 12871.4 | 12944.8 | 73.3 |
| 5627 | Rogue Razortails | 9 | completed | 12945.6 | 12980.2 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 12980.9 | 13084.8 | 104.0 |
| 5692 | Terminite Containment | 9 | completed | 13131.3 | 13159.5 | 28.2 |
| 5714 | Turn Up the Heat | 9 | completed | 13160.2 | 13600.8 | 440.6 |
| 5758 | Mitey Infestation | 9 | completed | 13602.2 | 13883.4 | 281.2 |
| 5752 | Breaking Eggs | 9 | completed | 13886.0 | 13963.0 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 13963.7 | 14260.9 | 297.2 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 14276.2 | 14332.0 | 55.8 |
| 5693 | Into the Lab Below | 9 | completed | 14357.7 | 14411.3 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 14412.1 | 14674.7 | 262.6 |
| 5694 | Fragments of the Past | 9 | completed | 14701.2 | 14774.0 | 72.8 |
| 5695 | Powering the Fail-Safe | 9 | completed | 14774.7 | 14877.8 | 103.1 |
| 5696 | Terminated! | 9 | completed | 14878.4 | 14949.3 | 70.9 |
| 7016 |  | 9 | completed | 14951.0 | 14987.7 | 36.7 |
| 6890 | Lost In The Woods | 9 | completed | 14989.0 | 15067.1 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 15067.7 | 15119.5 | 51.8 |
| 6888 | Kill Them All... for Science | 9 | completed | 15129.1 | 15573.1 | 444.0 |
| 6891 | Bug Zapper | 9 | completed | 15573.7 | 15593.8 | 20.1 |
| 6892 | Pincer Business | 9 | completed | 15594.6 | 15617.9 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 15618.6 | 15719.8 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 15733.1 | 15882.1 | 149.0 |
| 6598 | A Bad Snog | 9 | completed | 15902.4 | 16439.4 | 537.0 |
| 6893 | Egg-Septional Coordination | 9 | completed | 16481.8 | 16551.6 | 69.8 |
| 6908 | Exciting Discoveries | 10 | completed | 16581.7 | 16628.2 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 16628.8 | 17048.8 | 419.9 |
| 6911 | Creepy Origins | 10 | completed | 17049.4 | 17133.7 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 17134.4 | 17290.0 | 155.6 |
| 6913 | Seeing is Believing | 10 | completed | 17290.6 | 17515.5 | 224.9 |
| 6916 | Ultrasonic Barriers | 10 | completed | 17521.3 | 17688.6 | 167.4 |
| 6914 | Security Protocol | 10 | completed | 17689.3 | 18266.2 | 576.9 |
| 6915 | Antiquities Below the Soil | 10 | completed | 18268.4 | 18477.3 | 208.9 |
| 6917 | Power It Up | 10 | completed | 18478.2 | 18574.2 | 95.9 |
| 6918 | Unnatural Selection | 10 | completed | 18632.4 | 19102.4 | 470.0 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 19103.6 | 19104.2 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 19119.6 | 19121.4 | 1.8 |
| 5510 | Diplomatic Preparations | 10 | completed | 19122.0 | 19456.7 | 334.7 |
| 5511 | Hostile Negotiations | 10 | completed | 19457.4 | 19532.1 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 19533.0 | 19552.4 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 19553.1 | 19849.8 | 296.8 |
| 5519 | Picking up the Pieces  | 10 | completed | 19850.5 | 19976.7 | 126.2 |
| 5513 | Challenge the Strongest | 10 | completed | 19995.6 | 20217.7 | 222.2 |
| 5514 | Innovative Methods | 10 | completed | 20219.2 | 20444.5 | 225.3 |
| 5515 | Secrets of the Falkrin | 10 | completed | 20445.6 | 20545.3 | 99.7 |
| 5632 | Cause and Defect | 10 | completed | 20575.0 | 20744.0 | 169.0 |
| 5688 | Zamm in a Jam | 10 | completed | 20768.3 | 21318.2 | 549.9 |
| 3509 | An Aurin Infestation | 11 | completed | 21321.1 | 21390.8 | 69.6 |
| 5633 | Into the Wild | 11 | completed | 21391.4 | 21487.6 | 96.2 |
| 5634 | Wildwood Terraformer | 11 | completed | 21488.3 | 22103.5 | 615.2 |
| 5650 | The Guardian of the Grove | 11 | completed | 22132.5 | 22192.7 | 60.2 |
| 5521 | Primal Air Energies | 11 | completed | 22245.7 | 22363.5 | 117.8 |
| 5520 | Demoralize Them | 11 | completed | 22364.8 | 22576.1 | 211.3 |
| 3645 |  | 11 | accepted | 22577.5 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 22578.9 |  |  |
| 6885 | Language of the Gods | 11 | completed | 22715.9 | 22905.0 | 189.1 |
| 7031 | Augmentations for Analysis | 11 | completed | 22918.3 | 23012.5 | 94.2 |
| 7047 | Mine Control | 11 | completed | 23031.5 | 23081.8 | 50.3 |
| 6656 | Baiting the Giant | 12 | completed | 23097.2 | 23169.0 | 71.8 |
| 6648 | A Vigilant Defense | 12 | completed | 23198.3 | 23217.9 | 19.6 |
| 6649 | Into the Woods | 12 | completed | 23218.6 | 23352.9 | 134.3 |
| 6650 | Scientific Method | 12 | completed | 23353.6 | 23689.2 | 335.7 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 23713.5 | 23860.1 | 146.6 |
| 6814 | Delayed Delivery | 12 | completed | 23860.7 | 23861.9 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 23863.1 | 23953.5 | 90.4 |
| 6652 | Planned Fallout | 12 | completed | 23954.2 | 24107.2 | 153.0 |
| 6806 | Quarantine Enforcement | 12 | completed | 24107.8 | 24404.2 | 296.3 |
| 6653 | The Antidote | 12 | completed | 24405.0 | 24574.7 | 169.7 |
| 6737 | An Act of Aggression | 12 | completed | 24616.5 | 24713.2 | 96.7 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 24713.9 | 24729.1 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 24729.8 | 24810.4 | 80.5 |
| 6615 | Ravenok Menace | 12 | completed | 24811.1 | 25070.4 | 259.2 |
| 6613 | Locating the Crash Site | 12 | completed | 25071.2 | 25186.7 | 115.5 |
| 6617 | Identifying the Deceased | 12 | completed | 25187.3 | 25345.9 | 158.6 |
| 6644 | Copperworth Village | 12 | completed | 25346.6 | 25421.3 | 74.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 25421.9 | 25512.8 | 90.9 |
| 6734 | Knock Knock | 12 | completed | 25513.5 | 25539.8 | 26.4 |
| 6632 | Tall Tales | 12 | completed | 25540.7 | 25597.0 | 56.4 |
| 6636 | Ikthian Insights | 12 | completed | 25597.7 | 25727.2 | 129.5 |
| 6634 | Unidentified Flying Object | 12 | completed | 25727.8 | 25824.3 | 96.4 |
| 6635 | Dead End | 12 | completed | 25832.2 | 26112.2 | 280.0 |
| 6616 | Scaring the Scavengers | 12 | completed | 26166.1 | 26263.3 | 97.1 |
| 6037 | Firewalker SOS | 12 | completed | 26264.5 | 26297.8 | 33.3 |
| 6045 | Hunting the Mercenary | 12 | completed | 26298.4 | 26406.6 | 108.2 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 26407.2 | 26543.8 | 136.5 |
| 6047 | The Root of Treachery | 12 | completed | 26569.5 | 26683.4 | 113.9 |
| 6052 | Up in Flames | 12 | completed | 26724.4 | 26798.7 | 74.3 |
| 5924 | A Shocking Solution | 12 | completed | 26802.2 | 26976.6 | 174.4 |
| 5881 | Conservation Efforts | 12 | completed | 26978.5 | 27178.5 | 200.0 |
| 5911 | Lost Mammodin | 12 | completed | 27179.1 | 27264.7 | 85.5 |
| 5914 | Delivering the Bad News | 12 | completed | 27265.4 | 27381.0 | 115.6 |
| 5915 | Poacher Hunt | 12 | completed | 27381.8 | 27384.7 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 27385.4 | 27615.2 | 229.8 |
| 5922 | What Must Be Done | 12 | completed | 27615.9 | 27653.2 | 37.3 |
| 3622 | A Grave Threat | 13 | completed | 27698.1 | 27718.1 | 19.9 |
| 5883 | Honor the Dead | 13 | completed | 27718.7 | 27751.7 | 32.9 |
| 5925 | A Meeting in Darkness | 13 | accepted | 27752.4 |  |  |
| 3655 | Collecting Bones | 13 | accepted | 27788.4 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 0/3 after 3 attempts (187 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5607 Capture the Mercenary | the objective didn't advance in three tries | activate [30705]; objective text: ""; progress 0/1 after 3 attempts (123 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 5925 A Meeting in Darkness | the objective didn't advance in three tries | {:zone, 1369}; objective text: "Find Witchwake Cavern"; progress 0/1 after 3 attempts (1 s last) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 10
- activations: 500
- amps_taken: 11
- attackers_cleared: 92
- bags_equipped: 2
- bags_full: 75
- cast_refused_0xA7: 3
- cast_refused_0xF: 149
- casts: 6071
- client_packets_received: 377874
- combat_log_entries: 20353
- creatures_avoided: 10
- csi_answered: 67
- deaths: 41
- doors: 47
- equipped_upgrades: 28
- events_finished: 1
- events_joined: 1
- fight_notes: 40
- fight_seconds: 7510
- fight_secs_died: 209
- fight_secs_futile: 510
- fight_secs_goal: 0
- fight_secs_killed: 6541
- fight_secs_timeout: 240
- fight_secs_unproven: 10
- fights_died: 27
- fights_futile: 41
- fights_goal: 1
- fights_killed: 450
- fights_timeout: 4
- fights_unfinished: 74
- fights_unproven: 1
- group_quests_skipped: 9
- heals_cast: 263
- holdouts_ended: 9
- holocrypt_wakes: 29
- items_discarded: 298
- items_sold: 90
- junk_deleted: 219
- kills: 450
- loot_granted: 979
- loot_offered: 986
- metres_straight: 143499.70002198065
- metres_walked: 143105.7403600363
- objective_attempts: 365
- path_missions_tried: 3
- position_resyncs: 8
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 177
- repairs: 6
- repairs_refused: 1
- rest_heals: 107
- retreats: 25
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 1, 'MoveCheck': 5, 'Repair': 1, 'Terrain': 1, 'ZoneChange': 53, 'ZoneMap': 1}
- spell_cast_notes: 7
- spells_started: 25224
- taxi_flights: 3
- taxi_gate_other_world: 2
- taxi_no_margin: 7
- taxi_no_no_node_near_target: 318
- taxi_no_no_unlocked_nodes: 115
- taxi_no_no_vendor_in_reach: 374
- taxi_notes: 80
- taxi_s: 303
- teleports: 82
- time_combat_s: 7837
- time_dialog_s: 133
- time_housekeeping_s: 81
- time_loot_s: 379
- time_overhead_s: 502
- time_pump_s: 27530
- time_recover_s: 1931
- time_side_s: 69
- time_stuck_s: 631
- time_travel_s: 15380
- time_using_s: 1599
- training_room_entries: 1
- travel_calls: 819
- turn_in_room_made: 0
- units_credited: 446
- units_missed: 2
- vacuums: 448
- xp_kill: 33853
- xp_kill_events: 490
- xp_other: 456
- xp_quest: 66099
- xp_rest_bonus: 0
- zone_changes: 434
