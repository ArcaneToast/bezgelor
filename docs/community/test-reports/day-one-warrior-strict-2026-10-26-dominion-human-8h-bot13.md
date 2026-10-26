# Day one: warrior (Dominion), strict mode, 2026-10-26

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `e7d733a4` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 24133.4 s (budget 28800 s) |
| Quests | 178 completed of 183 attempted |
| Deaths | 18 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 9.4 |
| 4 | 989.7 |
| 5 | 3579.0 |
| 6 | 4979.3 |
| 7 | 6545.5 |
| 8 | 7566.3 |
| 9 | 9260.1 |
| 10 | 11453.6 |
| 11 | 12803.2 |
| 12 | 15113.1 |
| 13 | 18250.3 |
| 14 | 21013.3 |
| 15 | 24132.5 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 13.7 | 195.5 | 181.8 |
| 5856 | Find Artemis Zin | 3 | completed | 196.1 | 395.4 | 199.3 |
| 5857 | Eldan Insecurity | 3 | completed | 395.9 | 500.5 | 104.5 |
| 5867 | Rerouting Power | 3 | completed | 501.1 | 641.6 | 140.6 |
| 5868 | Enter the Station | 3 | completed | 642.2 | 699.3 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 699.9 | 701.3 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 702.5 | 733.3 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 759.5 | 784.5 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 820.6 | 821.1 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 868.6 | 869.2 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 886.7 | 989.6 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 991.1 | 991.6 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 992.8 | 1756.8 | 764.0 |
| 5860 | Automated Repairs | 4 | completed | 1757.5 | 1908.2 | 150.7 |
| 5959 | The Key to Power | 4 | completed | 1908.8 | 2251.9 | 343.1 |
| 5861 | Unlocking Knowledge | 4 | completed | 2252.5 | 2253.3 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 2253.8 | 2255.5 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 2256.6 | 2639.2 | 382.6 |
| 5865 | Lost in the Fog | 5 | accepted | 2640.3 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 2874.8 | 3172.8 | 298.0 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 3197.1 | 3216.7 | 19.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 4157.2 | 4315.5 | 158.3 |
| 6602 | First Impressions | 6 | completed | 4323.6 | 4342.9 | 19.3 |
| 6603 | Lightreach Mission | 6 | completed | 4343.5 | 4886.0 | 542.4 |
| 6607 | Heightened Security | 6 | completed | 4358.2 | 4502.2 | 144.0 |
| 6608 | Building Up the Mission | 6 | completed | 4513.8 | 4816.7 | 302.8 |
| 6609 | Mysteries from the Lake | 6 | completed | 4829.4 | 4875.6 | 46.3 |
| 6604 | Vigilance | 6 | completed | 4891.0 | 4979.3 | 88.3 |
| 6605 | Against All Odds | 6 | completed | 4980.0 | 5090.1 | 110.1 |
| 6606 | Recognition of Faith | 6 | completed | 5105.0 | 5215.4 | 110.4 |
| 10069 | Support Training: Tanking | 6 | completed | 5260.9 | 5471.7 | 210.8 |
| 6785 | Boon of Hydris | 6 | completed | 5498.4 | 5520.4 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 5521.6 | 5729.4 | 207.8 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 5748.8 | 5809.8 | 61.0 |
| 9453 | Venture into Deradune! | 6 | completed | 5970.9 | 6101.3 | 130.5 |
| 3165 | Bloodrush | 6 | completed | 6102.0 | 6287.4 | 185.4 |
| 3167 | Scent of Blood | 6 | completed | 6309.6 | 6427.9 | 118.3 |
| 3170 | Blood for Blood | 6 | completed | 6428.6 | 6460.6 | 32.0 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 6487.3 | 6545.5 | 58.2 |
| 3395 | A Skull Without a Home | 6 | completed | 6549.7 | 6557.7 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 6558.4 | 6563.6 | 5.2 |
| 5796 | Enhanced Interrogation | 6 | completed | 6570.8 | 6578.7 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 6594.3 | 6619.5 | 25.2 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6638.4 | 6641.0 | 2.7 |
| 3295 | Survival of the Fittest | 6 | completed | 6664.4 | 6696.1 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 6726.4 | 6729.3 | 2.9 |
| 3177 | Garr Wrestler | 6 | completed | 6747.6 | 6901.2 | 153.6 |
| 3297 | Eaten! | 7 | completed | 6907.9 | 6982.1 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 7007.9 | 7050.3 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 7050.9 | 7294.9 | 244.0 |
| 3304 | Tamolo's Necromojo | 7 | completed | 7295.5 | 7407.1 | 111.6 |
| 5799 | The Staff and the Shaman | 7 | completed | 7407.9 | 7450.6 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 7495.0 | 7566.2 | 71.1 |
| 3179 | Totem Raider | 7 | completed | 7575.1 | 7666.2 | 91.1 |
| 6334 | Surface-to-Air | 7 | completed | 7724.6 | 7777.1 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 7851.2 | 7922.7 | 71.5 |
| 6593 | Spirits To Tend | 7 | completed | 7959.1 | 8012.1 | 52.9 |
| 6592 | Mouths To Feed  | 7 | completed | 8017.8 | 8223.6 | 205.8 |
| 6594 | Hearts To Grow | 7 | completed | 8237.4 | 8270.0 | 32.6 |
| 6779 | No Refunds | 7 | completed | 8304.7 | 8319.0 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 8319.6 | 8364.9 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 8415.7 | 8428.0 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 8428.7 | 8521.2 | 92.5 |
| 6588 | Fair Trade | 7 | completed | 8522.0 | 8695.0 | 173.0 |
| 6589 | Treacherous Territory | 7 | completed | 8750.7 | 8752.7 | 1.9 |
| 6590 | The Cruel and the Credulous | 7 | completed | 8753.3 | 8852.2 | 98.9 |
| 6591 | The Face of Justice | 7 | completed | 8852.8 | 8866.0 | 13.2 |
| 6600 | The Weight of Victory | 7 | completed | 8890.0 | 8890.6 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 8906.9 | 8989.3 | 82.4 |
| 6582 | Dangerous Highlands | 8 | completed | 8990.1 | 9259.8 | 269.7 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 9261.6 | 9335.6 | 74.0 |
| 6581 | Better Than This | 8 | completed | 9337.7 | 9415.1 | 77.4 |
| 6599 | Shrine of the Masters | 8 | completed | 9447.0 | 9447.6 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 9449.0 | 9571.2 | 122.2 |
| 6577 | Unfortunate Force | 8 | accepted | 9571.8 |  |  |
| 6576 | The Storm's Power | 8 | completed | 9572.5 | 9761.7 | 189.2 |
| 6580 | More than Clay Jars | 8 | completed | 9764.1 | 9878.7 | 114.7 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 9881.0 | 10044.6 | 163.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 10045.9 | 10053.5 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 10064.6 | 10082.7 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 10083.3 | 10146.6 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 10147.2 | 10342.9 | 195.7 |
| 5607 | Capture the Mercenary | 8 | completed | 10343.5 | 10412.4 | 68.9 |
| 5608 | What's Mine is Mine | 8 | completed | 10438.5 | 10550.0 | 111.6 |
| 3163 | A Captive Audience | 8 | completed | 10576.1 | 10581.2 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 10581.8 | 10593.1 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 10604.2 | 10637.1 | 32.8 |
| 3160 | Cornered Prey | 8 | completed | 10637.7 | 10750.8 | 113.1 |
| 3507 | Chua Troubles | 9 | completed | 10786.0 | 10850.7 | 64.7 |
| 5692 | Terminite Containment | 9 | completed | 10854.0 | 10882.2 | 28.2 |
| 5714 | Turn Up the Heat | 9 | completed | 10882.8 | 11239.5 | 356.7 |
| 5758 | Mitey Infestation | 9 | completed | 11241.0 | 11487.3 | 246.3 |
| 5752 | Breaking Eggs | 9 | completed | 11489.8 | 11566.9 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 11567.5 | 11866.2 | 298.7 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 11881.0 | 11936.9 | 55.9 |
| 5693 | Into the Lab Below | 9 | completed | 11962.6 | 12025.0 | 62.4 |
| 5698 | Terminite Tissue Trial | 9 | completed | 12025.9 | 12262.4 | 236.5 |
| 5694 | Fragments of the Past | 9 | completed | 12289.0 | 12361.8 | 72.9 |
| 5695 | Powering the Fail-Safe | 9 | completed | 12362.5 | 12472.6 | 110.1 |
| 5696 | Terminated! | 9 | completed | 12473.2 | 12544.3 | 71.0 |
| 5625 | Small Modifications | 9 | completed | 12545.7 | 12748.0 | 202.3 |
| 5626 | The Carnivorizor | 9 | completed | 12748.8 | 12837.8 | 89.0 |
| 5627 | Rogue Razortails | 9 | completed | 12839.3 | 12874.2 | 35.0 |
| 5628 | Huge Success! | 9 | completed | 12875.0 | 12960.2 | 85.2 |
| 7016 |  | 9 | completed | 13017.4 | 13053.9 | 36.5 |
| 6890 | Lost In The Woods | 9 | completed | 13055.2 | 13133.6 | 78.4 |
| 6887 | Out For Lunch | 9 | completed | 13134.2 | 13186.1 | 51.9 |
| 6888 | Kill Them All... for Science | 9 | completed | 13195.7 | 13603.5 | 407.8 |
| 6891 | Bug Zapper | 9 | completed | 13604.3 | 13624.5 | 20.2 |
| 6892 | Pincer Business | 9 | completed | 13625.3 | 13648.6 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 13649.3 | 13750.6 | 101.3 |
| 6597 | Raving Ravenok | 9 | completed | 13763.8 | 13902.6 | 138.8 |
| 6598 | A Bad Snog | 9 | completed | 13922.9 | 14440.9 | 517.9 |
| 6893 | Egg-Septional Coordination | 9 | completed | 14483.4 | 14553.5 | 70.1 |
| 6908 | Exciting Discoveries | 10 | completed | 14583.7 | 14630.3 | 46.6 |
| 6910 | The Datacube Tells All | 10 | completed | 14631.0 | 14877.2 | 246.1 |
| 6911 | Creepy Origins | 10 | completed | 14877.8 | 14962.1 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 14962.8 | 15113.1 | 150.3 |
| 6913 | Seeing is Believing | 10 | completed | 15114.0 | 15341.6 | 227.6 |
| 6916 | Ultrasonic Barriers | 10 | completed | 15347.5 | 15461.3 | 113.9 |
| 6914 | Security Protocol | 10 | completed | 15462.1 | 15622.2 | 160.1 |
| 6915 | Antiquities Below the Soil | 10 | completed | 15625.3 | 15835.3 | 209.9 |
| 6917 | Power It Up | 10 | completed | 15836.4 | 15934.9 | 98.4 |
| 6918 | Unnatural Selection | 10 | completed | 15993.5 | 16406.0 | 412.5 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 16407.3 | 16407.9 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 16423.6 | 16425.5 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 16426.2 | 16687.6 | 261.4 |
| 5511 | Hostile Negotiations | 10 | completed | 16688.4 | 16763.0 | 74.6 |
| 5512 | Rescue the Emissaries | 10 | completed | 16764.1 | 16783.6 | 19.5 |
| 5517 | Autarka's Response | 10 | completed | 16784.3 | 17153.3 | 369.0 |
| 5519 | Picking up the Pieces  | 10 | completed | 17154.1 | 17297.1 | 143.0 |
| 5513 | Challenge the Strongest | 10 | completed | 17316.1 | 17535.9 | 219.8 |
| 5514 | Innovative Methods | 10 | completed | 17537.3 | 17730.2 | 192.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 17731.3 | 17829.6 | 98.3 |
| 5632 | Cause and Defect | 10 | completed | 17859.3 | 18038.7 | 179.4 |
| 5688 | Zamm in a Jam | 10 | completed | 18063.2 | 18387.1 | 323.9 |
| 3509 | An Aurin Infestation | 11 | completed | 18390.0 | 18458.3 | 68.4 |
| 5633 | Into the Wild | 11 | completed | 18459.0 | 18535.9 | 76.9 |
| 5634 | Wildwood Terraformer | 11 | accepted | 18536.6 |  |  |
| 3645 |  | 11 | accepted | 18866.7 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 18920.6 | 18974.7 | 54.2 |
| 5521 | Primal Air Energies | 11 | completed | 19027.8 | 19147.6 | 119.9 |
| 5520 | Demoralize Them | 11 | completed | 19149.0 | 19363.2 | 214.2 |
| 6878 | Deciphering the Unknown | 11 | accepted | 19364.6 |  |  |
| 6885 | Language of the Gods | 11 | completed | 19502.7 | 19705.2 | 202.5 |
| 7031 | Augmentations for Analysis | 11 | completed | 19718.6 | 19808.7 | 90.1 |
| 7047 | Mine Control | 11 | completed | 19827.8 | 19874.7 | 46.9 |
| 6656 | Baiting the Giant | 12 | completed | 19882.0 | 19964.9 | 82.8 |
| 6648 | A Vigilant Defense | 12 | completed | 19998.3 | 20018.0 | 19.7 |
| 6649 | Into the Woods | 12 | completed | 20018.7 | 20118.3 | 99.6 |
| 6650 | Scientific Method | 12 | completed | 20118.9 | 20405.7 | 286.7 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 20429.9 | 20517.7 | 87.7 |
| 6814 | Delayed Delivery | 12 | completed | 20519.2 | 20520.4 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 20521.6 | 20607.2 | 85.6 |
| 6652 | Planned Fallout | 12 | completed | 20607.9 | 20772.6 | 164.7 |
| 6806 | Quarantine Enforcement | 12 | completed | 20773.2 | 20936.6 | 163.4 |
| 6653 | The Antidote | 12 | completed | 20937.3 | 21091.2 | 153.9 |
| 6737 | An Act of Aggression | 12 | completed | 21132.6 | 21274.2 | 141.6 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 21274.9 | 21290.1 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 21290.8 | 21371.1 | 80.3 |
| 6615 | Ravenok Menace | 12 | completed | 21371.8 | 21601.3 | 229.5 |
| 6613 | Locating the Crash Site | 12 | completed | 21602.1 | 21717.5 | 115.4 |
| 6617 | Identifying the Deceased | 12 | completed | 21718.1 | 21876.7 | 158.6 |
| 6644 | Copperworth Village | 12 | completed | 21877.4 | 21952.2 | 74.8 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 21952.8 | 22066.4 | 113.6 |
| 6734 | Knock Knock | 12 | completed | 22067.1 | 22088.2 | 21.1 |
| 6632 | Tall Tales | 12 | completed | 22089.0 | 22145.3 | 56.3 |
| 6636 | Ikthian Insights | 12 | completed | 22146.1 | 22266.5 | 120.3 |
| 6634 | Unidentified Flying Object | 12 | completed | 22267.3 | 22363.9 | 96.6 |
| 6635 | Dead End | 12 | completed | 22371.8 | 22629.6 | 257.8 |
| 6616 | Scaring the Scavengers | 12 | completed | 22683.6 | 22781.1 | 97.5 |
| 6037 | Firewalker SOS | 12 | completed | 22782.5 | 22816.1 | 33.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 22816.9 | 22925.3 | 108.5 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 22926.0 | 23039.1 | 113.1 |
| 6047 | The Root of Treachery | 12 | completed | 23064.9 | 23170.1 | 105.2 |
| 6052 | Up in Flames | 12 | completed | 23211.1 | 23272.4 | 61.3 |
| 5924 | A Shocking Solution | 12 | completed | 23276.0 | 23435.3 | 159.3 |
| 5881 | Conservation Efforts | 12 | completed | 23437.5 | 23592.3 | 154.9 |
| 5911 | Lost Mammodin | 12 | completed | 23593.0 | 23628.2 | 35.2 |
| 5914 | Delivering the Bad News | 12 | completed | 23628.8 | 23744.3 | 115.4 |
| 5915 | Poacher Hunt | 12 | completed | 23744.9 | 23747.8 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 23748.4 | 24104.3 | 355.8 |
| 5922 | What Must Be Done | 12 | completed | 24105.0 | 24125.8 | 20.8 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 0/3 after 3 attempts (72 s last) |  |
| event_not_started | 1 |  | a public event didn't start on arrival | public event 163 (The Iron Sentry (Levian Bay, Greyshore)) didn't start on arrival: its units alive within the radius [25992] (of [25992]); events in the zone %{} |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [11492]; objective text: "Deactivate the $(creature=11492)"; progress 0/1 after 3 attempts (8 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 1
- action_set_updates: 10
- activations: 425
- amps_taken: 12
- attackers_cleared: 101
- bags_equipped: 2
- bags_full: 75
- cast_refused_0x33: 228
- cast_refused_0xD: 76
- cast_refused_0xF: 170
- casts: 9222
- client_packets_received: 333499
- combat_log_entries: 14058
- creatures_avoided: 4
- csi_answered: 66
- deaths: 18
- doors: 37
- equipped_upgrades: 28
- events_not_started: 1
- fight_notes: 17
- fight_seconds: 6017
- fight_secs_died: 109
- fight_secs_futile: 27
- fight_secs_goal: 13
- fight_secs_killed: 5454
- fight_secs_timeout: 180
- fight_secs_unproven: 234
- fights_died: 10
- fights_futile: 2
- fights_goal: 4
- fights_killed: 477
- fights_timeout: 3
- fights_unfinished: 21
- fights_unproven: 2
- group_quests_skipped: 9
- holdouts_ended: 6
- holocrypt_wakes: 12
- items_discarded: 327
- items_sold: 89
- junk_deleted: 250
- kills: 477
- loot_granted: 1052
- loot_offered: 1056
- metres_straight: 143619.36048169734
- metres_walked: 143450.78108047694
- objective_attempts: 342
- path_missions_completed: 2
- path_missions_tried: 3
- position_resyncs: 382
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 178
- repairs: 3
- repairs_refused: 1
- retreats: 8
- server_warnings_by_tag: {'Ability': 2, 'MoveCheck': 1, 'Repair': 1, 'Terrain': 1, 'ZoneChange': 41, 'ZoneMap': 1}
- spell_cast_notes: 7
- spells_started: 22968
- taxi_flights: 3
- taxi_gate_other_world: 2
- taxi_no_margin: 7
- taxi_no_no_node_near_target: 308
- taxi_no_no_unlocked_nodes: 99
- taxi_no_no_vendor_in_reach: 356
- taxi_notes: 80
- taxi_s: 310
- teleports: 62
- time_combat_s: 6268
- time_dialog_s: 135
- time_housekeeping_s: 87
- time_loot_s: 403
- time_overhead_s: 450
- time_pump_s: 23701
- time_recover_s: 1013
- time_side_s: 119
- time_stuck_s: 496
- time_travel_s: 14473
- time_using_s: 1187
- training_room_entries: 1
- travel_calls: 775
- turn_in_room_made: 0
- units_credited: 433
- units_missed: 12
- vacuums: 477
- xp_kill: 35301
- xp_kill_events: 538
- xp_other: 76
- xp_quest: 65253
- xp_rest_bonus: 0
- zone_changes: 388
