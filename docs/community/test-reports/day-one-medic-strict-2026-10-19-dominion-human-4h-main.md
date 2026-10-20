# Day one: medic (Dominion), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `cfbf50ec` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 5228.1 s (budget 14400 s) |
| Quests | 182 completed of 192 attempted |
| Deaths | 3 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.5 |
| 4 | 159.6 |
| 5 | 609.4 |
| 6 | 1186.6 |
| 7 | 1334.1 |
| 8 | 1531.9 |
| 9 | 1790.7 |
| 10 | 2222.5 |
| 11 | 2733.0 |
| 12 | 3176.1 |
| 13 | 3990.1 |
| 14 | 4570.4 |
| 15 | 5227.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 8.0 | 56.4 | 48.4 |
| 5856 | Find Artemis Zin | 3 | completed | 56.9 | 118.6 | 61.7 |
| 5857 | Eldan Insecurity | 3 | completed | 119.2 | 131.1 | 11.9 |
| 5867 | Rerouting Power | 3 | completed | 131.7 | 136.0 | 4.3 |
| 5868 | Enter the Station | 3 | completed | 136.6 | 142.3 | 5.7 |
| 6789 | Introduction to the Caretaker | 3 | completed | 142.8 | 143.4 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 144.5 | 145.2 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 145.9 | 146.6 | 0.6 |
| 8963 | Eldan Transmitter  | 3 | completed | 147.3 | 147.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 148.8 | 149.4 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 150.2 | 159.5 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 160.9 | 161.5 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 162.6 | 192.8 | 30.2 |
| 5860 | Automated Repairs | 4 | completed | 193.4 | 217.9 | 24.5 |
| 5959 | The Key to Power | 4 | completed | 218.5 | 279.7 | 61.2 |
| 5861 | Unlocking Knowledge | 4 | completed | 280.2 | 280.8 | 0.6 |
| 5960 | Skeech Incursion  | 4 | completed | 281.3 | 495.7 | 214.4 |
| 8826 | The Elder Cube | 4 | completed | 496.3 | 497.7 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 498.2 | 532.2 | 33.9 |
| 5864 | Unwelcome Guests | 5 | completed | 533.8 | 610.2 | 76.4 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 610.8 | 611.4 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 613.1 | 626.6 | 13.5 |
| 6602 | First Impressions | 6 | completed | 627.2 | 1010.5 | 383.3 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1011.1 | 1022.3 | 11.2 |
| 6603 | Lightreach Mission | 6 | completed | 1022.9 | 1191.7 | 168.8 |
| 6607 | Heightened Security | 6 | completed | 1023.5 | 1069.2 | 45.6 |
| 6608 | Building Up the Mission | 6 | completed | 1069.9 | 1187.6 | 117.7 |
| 6609 | Mysteries from the Lake | 6 | completed | 1188.4 | 1191.1 | 2.6 |
| 6604 | Vigilance | 6 | completed | 1192.3 | 1199.3 | 7.0 |
| 6605 | Against All Odds | 6 | completed | 1199.9 | 1203.8 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1204.4 | 1207.7 | 3.2 |
| 6610 | Glitterfur Assistance | 6 | completed | 1208.6 | 1271.0 | 62.4 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1271.6 | 1279.5 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 1280.6 | 1283.0 | 2.4 |
| 9453 | Venture into Deradune! | 6 | completed | 1284.2 | 1285.5 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 1286.1 | 1334.1 | 48.0 |
| 3167 | Scent of Blood | 6 | completed | 1334.8 | 1348.9 | 14.1 |
| 3170 | Blood for Blood | 6 | completed | 1349.5 | 1355.1 | 5.5 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1355.7 | 1362.0 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 1362.6 | 1363.2 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1363.8 | 1365.5 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1366.2 | 1368.0 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1368.8 | 1370.9 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1371.6 | 1373.0 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1373.9 | 1376.0 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1376.7 | 1378.5 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1379.2 | 1454.0 | 74.9 |
| 3297 | Eaten! | 7 | completed | 1454.6 | 1457.4 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 1458.0 | 1459.0 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 1459.6 | 1520.1 | 60.5 |
| 3304 | Tamolo's Necromojo | 7 | completed | 1520.7 | 1531.9 | 11.2 |
| 5799 | The Staff and the Shaman | 7 | completed | 1532.5 | 1533.4 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 1534.4 | 1545.0 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 1545.8 | 1554.1 | 8.3 |
| 6334 | Surface-to-Air | 7 | completed | 1555.2 | 1558.8 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 1559.9 | 1565.3 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 1567.9 | 1574.6 | 6.7 |
| 6592 | Mouths To Feed  | 7 | completed | 1575.2 | 1615.4 | 40.2 |
| 6594 | Hearts To Grow | 7 | completed | 1616.1 | 1622.8 | 6.8 |
| 6779 | No Refunds | 7 | completed | 1623.8 | 1626.4 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 1627.0 | 1632.3 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 1633.3 | 1633.9 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 1634.5 | 1640.8 | 6.3 |
| 6588 | Fair Trade | 7 | completed | 1641.4 | 1644.1 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 1645.2 | 1646.7 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 1647.3 | 1654.8 | 7.5 |
| 6591 | The Face of Justice | 7 | accepted | 1655.4 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 1669.1 | 1669.7 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 1670.3 | 1678.3 | 7.9 |
| 6582 | Dangerous Highlands | 8 | completed | 1678.9 | 1790.7 | 111.8 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 1791.4 | 1804.5 | 13.1 |
| 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | completed | 1805.1 | 1839.2 | 34.1 |
| 6599 | Shrine of the Masters | 8 | completed | 1840.5 | 1841.0 | 0.6 |
| 6581 | Better Than This | 8 | completed | 1842.0 | 1852.3 | 10.4 |
| 5501 | Dark Moodie Magic | 8 | completed | 1853.6 | 1855.6 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 1856.2 | 1856.8 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 1857.4 | 1858.5 | 1.0 |
| 5606 | Soften Them Up | 8 | completed | 1859.1 | 1916.6 | 57.5 |
| 5607 | Capture the Mercenary | 8 | completed | 1917.2 | 1921.5 | 4.3 |
| 5608 | What's Mine is Mine | 8 | completed | 1922.1 | 1956.2 | 34.1 |
| 3163 | A Captive Audience | 8 | completed | 1956.8 | 1959.5 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 1960.1 | 1960.9 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 1961.7 | 1965.1 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 1965.7 | 1977.8 | 12.1 |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | accepted | 1978.9 |  |  |
| 3507 | Chua Troubles | 9 | completed | 2018.5 | 2019.6 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 2020.2 | 2021.2 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 2021.8 | 2129.1 | 107.3 |
| 5758 | Mitey Infestation | 9 | completed | 2129.7 | 2222.5 | 92.8 |
| 5752 | Breaking Eggs | 9 | completed | 2223.3 | 2231.3 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 2231.9 | 2312.2 | 80.3 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 2312.8 | 2329.6 | 16.7 |
| 5693 | Into the Lab Below | 9 | completed | 2330.3 | 2333.5 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 2334.1 | 2435.6 | 101.5 |
| 5694 | Fragments of the Past | 9 | accepted | 2437.1 |  |  |
| 5625 | Small Modifications | 9 | completed | 2447.0 | 2518.1 | 71.1 |
| 5626 | The Carnivorizor | 9 | completed | 2518.7 | 2549.4 | 30.7 |
| 5627 | Rogue Razortails | 9 | completed | 2550.1 | 2554.3 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 2554.9 | 2562.7 | 7.8 |
| 7016 |  | 9 | completed | 2563.9 | 2565.0 | 1.2 |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | accepted | 2566.2 |  |  |
| 6598 | A Bad Snog | 9 | completed | 2585.0 | 2734.1 | 149.2 |
| 6887 | Out For Lunch | 9 | completed | 2734.8 | 2743.4 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 2744.0 | 2889.5 | 145.5 |
| 6891 | Bug Zapper | 9 | completed | 2890.1 | 2893.2 | 3.1 |
| 6892 | Pincer Business | 9 | completed | 2893.8 | 2896.3 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 2896.9 | 2901.1 | 4.1 |
| 6894 | All Hail the Queen [GROUP 2+] | 9 | completed | 2901.7 | 2935.1 | 33.4 |
| 6597 | Raving Ravenok | 9 | completed | 2935.9 | 2945.2 | 9.3 |
| 6890 | Lost In The Woods | 9 | completed | 2946.1 | 2950.9 | 4.8 |
| 6893 | Egg-Septional Coordination | 9 | completed | 2951.9 | 2961.8 | 10.0 |
| 6908 | Exciting Discoveries | 10 | completed | 2962.9 | 2963.9 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 2964.5 | 3037.8 | 73.3 |
| 6911 | Creepy Origins | 10 | completed | 3038.4 | 3045.8 | 7.4 |
| 6912 | Lost in Translation | 10 | completed | 3046.4 | 3075.7 | 29.3 |
| 6913 | Seeing is Believing | 10 | completed | 3076.3 | 3101.1 | 24.8 |
| 6916 | Ultrasonic Barriers | 10 | completed | 3101.8 | 3114.0 | 12.2 |
| 6914 | Security Protocol | 10 | completed | 3114.6 | 3178.1 | 63.5 |
| 6915 | Antiquities Below the Soil | 10 | completed | 3178.9 | 3191.3 | 12.4 |
| 6917 | Power It Up | 10 | completed | 3192.0 | 3201.6 | 9.7 |
| 6918 | Unnatural Selection | 10 | completed | 3203.3 | 3346.3 | 143.0 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 3347.5 | 3348.1 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 3349.3 | 3350.6 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 3351.2 | 3423.3 | 72.1 |
| 5511 | Hostile Negotiations | 10 | completed | 3423.9 | 3427.7 | 3.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 3428.3 | 3429.1 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 3429.7 | 3530.6 | 100.9 |
| 5519 | Picking up the Pieces  | 10 | completed | 3531.2 | 3536.6 | 5.4 |
| 5513 | Challenge the Strongest | 10 | completed | 3537.6 | 3666.9 | 129.3 |
| 5514 | Innovative Methods | 10 | completed | 3667.5 | 3678.8 | 11.3 |
| 5515 | Secrets of the Falkrin | 10 | completed | 3679.4 | 3688.3 | 8.9 |
| 5632 | Cause and Defect | 10 | accepted | 3689.3 |  |  |
| 5765 | WANTED: The Hillscourge Horror [GROUP 2+] | 10 | completed | 3723.0 | 3773.3 | 50.3 |
| 5688 | Zamm in a Jam | 10 | completed | 3774.5 | 3893.7 | 119.2 |
| 3509 | An Aurin Infestation | 11 | completed | 3894.3 | 3906.3 | 12.0 |
| 5633 | Into the Wild | 11 | completed | 3906.9 | 3913.8 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | accepted | 3914.4 |  |  |
| 3645 |  | 11 | accepted | 3981.4 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 3982.4 | 3992.4 | 9.9 |
| 5521 | Primal Air Energies | 11 | completed | 3993.4 | 4000.2 | 6.7 |
| 5520 | Demoralize Them | 11 | accepted | 4000.8 |  |  |
| 7047 | Mine Control | 11 | completed | 4048.3 | 4062.4 | 14.1 |
| 7031 | Augmentations for Analysis | 11 | completed | 4063.3 | 4071.3 | 8.0 |
| 6885 | Language of the Gods | 11 | completed | 4072.2 | 4084.0 | 11.8 |
| 6878 | Deciphering the Unknown | 11 | completed | 4084.9 | 4088.2 | 3.3 |
| 6879 | Blackout | 11 | completed | 4088.9 | 4109.3 | 20.5 |
| 6884 | Keep Them Separated | 11 | completed | 4110.0 | 4199.3 | 89.3 |
| 6880 | Fade from Black | 11 | completed | 4200.1 | 4234.2 | 34.0 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 4234.8 | 4261.3 | 26.5 |
| 6882 | Blinding Light | 11 | accepted | 4261.9 |  |  |
| 8832 | WANTED: Larallen Sentinel [GROUP 2+] | 11 | completed | 4278.2 | 4317.5 | 39.3 |
| 6656 | Baiting the Giant | 12 | completed | 4318.7 | 4332.1 | 13.4 |
| 6648 | A Vigilant Defense | 12 | completed | 4333.1 | 4336.5 | 3.4 |
| 6649 | Into the Woods | 12 | completed | 4337.1 | 4343.3 | 6.1 |
| 6650 | Scientific Method | 12 | completed | 4343.9 | 4417.5 | 73.6 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 4418.4 | 4422.7 | 4.3 |
| 6814 | Delayed Delivery | 12 | completed | 4423.3 | 4424.5 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 4425.1 | 4443.0 | 17.9 |
| 6652 | Planned Fallout | 12 | completed | 4443.6 | 4456.1 | 12.5 |
| 6806 | Quarantine Enforcement | 12 | completed | 4456.7 | 4507.3 | 50.6 |
| 6653 | The Antidote | 12 | completed | 4508.0 | 4521.7 | 13.7 |
| 6737 | An Act of Aggression | 12 | completed | 4522.7 | 4571.7 | 49.0 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 4572.4 | 4573.0 | 0.6 |
| 6612 | Sobering Up | 12 | completed | 4573.6 | 4582.3 | 8.7 |
| 6615 | Ravenok Menace | 12 | completed | 4582.9 | 4643.1 | 60.1 |
| 6613 | Locating the Crash Site | 12 | completed | 4643.7 | 4657.6 | 13.9 |
| 6617 | Identifying the Deceased | 12 | completed | 4658.3 | 4685.8 | 27.5 |
| 6644 | Copperworth Village | 12 | completed | 4686.5 | 4698.1 | 11.6 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 4698.7 | 4730.8 | 32.1 |
| 6734 | Knock Knock | 12 | completed | 4731.4 | 4738.7 | 7.3 |
| 6632 | Tall Tales | 12 | completed | 4739.4 | 4740.4 | 1.0 |
| 6636 | Ikthian Insights | 12 | completed | 4741.0 | 4753.3 | 12.3 |
| 6634 | Unidentified Flying Object | 12 | completed | 4754.0 | 4757.9 | 3.9 |
| 6635 | Dead End | 12 | completed | 4758.6 | 4823.1 | 64.6 |
| 6616 | Scaring the Scavengers | 12 | completed | 4824.3 | 4836.3 | 12.0 |
| 6037 | Firewalker SOS | 12 | completed | 4837.5 | 4860.1 | 22.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 4860.8 | 4871.4 | 10.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 4872.0 | 4913.6 | 41.6 |
| 6047 | The Root of Treachery | 12 | completed | 4914.4 | 4917.9 | 3.5 |
| 6052 | Up in Flames | 12 | completed | 4918.9 | 4926.2 | 7.3 |
| 5924 | A Shocking Solution | 12 | completed | 4926.8 | 4976.3 | 49.4 |
| 5881 | Conservation Efforts | 12 | completed | 4976.9 | 4988.5 | 11.6 |
| 5911 | Lost Mammodin | 12 | completed | 4989.2 | 4994.4 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 4995.0 | 5008.9 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 5009.5 | 5012.4 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 5013.0 | 5075.0 | 62.0 |
| 5922 | What Must Be Done | 12 | completed | 5075.7 | 5088.0 | 12.3 |
| 5937 | WANTED: Razorhorn [GROUP 2+]  | 12 | completed | 5088.7 | 5153.0 | 64.3 |
| 3622 | A Grave Threat | 13 | completed | 5154.0 | 5154.8 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 5155.5 | 5160.6 | 5.1 |
| 5925 | A Meeting in Darkness | 13 | completed | 5161.2 | 5168.2 | 7.0 |
| 5926 | Righteous Fury | 13 | accepted | 5168.9 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5474 WANTED: Chompy the Devourer [GROUP 2+] | the objective didn't advance in three tries | activate [23428]; objective text: "Retrieve the tooth of Chompy the Devourer"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 6794 The Sunken Temple [GROUP 2+] | the objective didn't advance in three tries | activate []; objective text: nil; progress 0/9 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6794 The Sunken Temple [GROUP 2+] | the objective didn't advance in three tries | location [{22, {-2649.158936, -858.141602, -3147.411133}}]; objective text: "Return to the main room"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5632 Cause and Defect | the objective didn't advance in three tries | activate [25080, 33098, 33099, 33100, 33101]; objective text: "Collect test data from $m(creature=25080)"; progress 4/5 after 3 attempts (6 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [11492]; objective text: "Deactivate the $(creature=11492)"; progress 0/1 after 3 attempts (3 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 5520 Demoralize Them | the objective didn't advance in three tries | activate [24006]; objective text: "Destroy $m(creature=24006)"; progress 3/5 after 3 attempts (11 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |

## Counters

- action_set_updates: 10
- activations: 456
- amps_taken: 12
- bags_full: 325
- cast_refused_0x33: 473
- cast_refused_0xD: 549
- cast_refused_0xF: 7
- casts: 3225
- client_packets_received: 254162
- combat_log_entries: 10835
- csi_answered: 78
- deaths: 3
- doors: 35
- equipped_upgrades: 1
- events_not_started: 1
- fight_notes: 2
- fight_seconds: 2412
- fight_secs_futile: 10
- fight_secs_killed: 2342
- fight_secs_timeout: 60
- fights_futile: 1
- fights_killed: 392
- fights_timeout: 1
- fights_unfinished: 2
- heals_cast: 87
- holdouts_ended: 3
- holocrypt_wakes: 2
- junk_deleted: 7
- kills: 392
- loot_granted: 864
- loot_offered: 864
- objective_attempts: 375
- path_missions_completed: 3
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 17
- quests_completed: 182
- repairs: 2
- rest_heals: 105
- server_warnings_by_tag: {'Terrain': 1}
- spells_started: 16785
- teleports: 62
- time_combat_s: 2610
- time_dialog_s: 117
- time_housekeeping_s: 4
- time_loot_s: 336
- time_overhead_s: 273
- time_pump_s: 5114
- time_recover_s: 569
- time_side_s: 126
- time_stuck_s: 173
- time_travel_s: 379
- time_using_s: 815
- vacuums: 383
- xp_kill: 30595
- xp_kill_events: 424
- xp_other: 456
- xp_quest: 69055
- xp_rest_bonus: 0
- zone_changes: 375
