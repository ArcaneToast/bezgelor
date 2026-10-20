# Day one: engineer (Dominion), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `eb46f339` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 8765.9 s (budget 14400 s) |
| Quests | 181 completed of 190 attempted |
| Deaths | 8 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.4 |
| 4 | 159.8 |
| 5 | 852.6 |
| 6 | 1516.7 |
| 7 | 1752.0 |
| 8 | 2074.4 |
| 9 | 2491.3 |
| 10 | 3406.6 |
| 11 | 4068.6 |
| 12 | 5215.4 |
| 13 | 6310.8 |
| 14 | 7392.0 |
| 15 | 8765.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 9.1 | 56.4 | 47.3 |
| 5856 | Find Artemis Zin | 3 | completed | 56.9 | 118.6 | 61.6 |
| 5857 | Eldan Insecurity | 3 | completed | 119.3 | 131.3 | 12.0 |
| 5867 | Rerouting Power | 3 | completed | 131.8 | 136.3 | 4.5 |
| 5868 | Enter the Station | 3 | completed | 136.8 | 142.5 | 5.6 |
| 6789 | Introduction to the Caretaker | 3 | completed | 143.0 | 143.6 | 0.6 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 144.7 | 145.4 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 146.1 | 146.8 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 147.5 | 148.0 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 149.0 | 149.6 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 150.4 | 159.7 | 9.3 |
| 8967 | The Wealthy Bones | 3 | completed | 161.1 | 161.7 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 162.9 | 212.9 | 50.1 |
| 5860 | Automated Repairs | 4 | completed | 213.5 | 238.2 | 24.7 |
| 5959 | The Key to Power | 4 | completed | 238.8 | 398.7 | 159.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 399.4 | 400.0 | 0.6 |
| 5960 | Skeech Incursion  | 4 | accepted | 400.6 |  |  |
| 8826 | The Elder Cube | 4 | completed | 675.1 | 676.5 | 1.4 |
| 5865 | Lost in the Fog | 5 | completed | 677.1 | 692.0 | 14.9 |
| 5864 | Unwelcome Guests | 5 | completed | 693.7 | 852.6 | 158.9 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 853.3 | 854.0 | 0.7 |
| 5866 | A Daring Escape | 5 | completed | 855.9 | 899.4 | 43.4 |
| 6602 | First Impressions | 6 | completed | 900.1 | 1264.6 | 364.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1265.3 | 1276.4 | 11.1 |
| 6603 | Lightreach Mission | 6 | completed | 1277.0 | 1520.8 | 243.8 |
| 6607 | Heightened Security | 6 | completed | 1277.7 | 1341.2 | 63.5 |
| 6608 | Building Up the Mission | 6 | completed | 1342.1 | 1516.7 | 174.6 |
| 6609 | Mysteries from the Lake | 6 | completed | 1517.6 | 1520.2 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1521.4 | 1528.5 | 7.1 |
| 6605 | Against All Odds | 6 | completed | 1529.1 | 1532.9 | 3.8 |
| 6606 | Recognition of Faith | 6 | completed | 1533.6 | 1536.9 | 3.3 |
| 6610 | Glitterfur Assistance | 6 | completed | 1537.9 | 1629.4 | 91.5 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1630.0 | 1637.9 | 7.9 |
| 6785 | Boon of Hydris | 6 | completed | 1639.0 | 1641.5 | 2.5 |
| 9453 | Venture into Deradune! | 6 | completed | 1642.7 | 1644.1 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 1644.7 | 1722.9 | 78.2 |
| 3167 | Scent of Blood | 6 | completed | 1723.5 | 1752.0 | 28.5 |
| 3170 | Blood for Blood | 6 | completed | 1752.7 | 1758.8 | 6.1 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1759.4 | 1765.7 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 1766.4 | 1767.0 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1767.6 | 1769.4 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1770.0 | 1771.8 | 1.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1772.7 | 1774.8 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1775.5 | 1776.9 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1777.8 | 1780.0 | 2.2 |
| 5420 | Fights of Passage | 6 | completed | 1780.7 | 1782.5 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1783.2 | 1927.5 | 144.3 |
| 3297 | Eaten! | 7 | completed | 1928.1 | 1930.9 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 1931.5 | 1932.5 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 1933.1 | 2057.6 | 124.5 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2058.2 | 2074.4 | 16.2 |
| 5799 | The Staff and the Shaman | 7 | completed | 2075.1 | 2076.1 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2077.2 | 2088.0 | 10.8 |
| 3179 | Totem Raider | 7 | completed | 2088.8 | 2097.2 | 8.4 |
| 6334 | Surface-to-Air | 7 | completed | 2098.4 | 2102.0 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 2103.2 | 2108.7 | 5.5 |
| 6593 | Spirits To Tend | 7 | completed | 2111.4 | 2118.2 | 6.8 |
| 6592 | Mouths To Feed  | 7 | completed | 2118.8 | 2186.3 | 67.5 |
| 6594 | Hearts To Grow | 7 | completed | 2187.0 | 2193.8 | 6.8 |
| 6779 | No Refunds | 7 | completed | 2194.8 | 2197.4 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2198.0 | 2203.4 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2204.6 | 2205.2 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2205.8 | 2212.2 | 6.4 |
| 6588 | Fair Trade | 7 | completed | 2212.9 | 2215.6 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 2216.7 | 2218.1 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2218.7 | 2226.4 | 7.6 |
| 6591 | The Face of Justice | 7 | accepted | 2227.0 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2240.8 | 2241.4 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2242.1 | 2260.2 | 18.2 |
| 6582 | Dangerous Highlands | 8 | completed | 2260.8 | 2459.1 | 198.3 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2459.8 | 2491.3 | 31.6 |
| 6581 | Better Than This | 8 | completed | 2492.1 | 2502.6 | 10.5 |
| 6599 | Shrine of the Masters | 8 | completed | 2503.6 | 2504.1 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2505.4 | 2507.5 | 2.1 |
| 3369 | Clanlord Makaza | 8 | completed | 2508.1 | 2508.8 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2509.4 | 2510.5 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2511.1 | 2624.2 | 113.1 |
| 5607 | Capture the Mercenary | 8 | completed | 2624.8 | 2629.2 | 4.4 |
| 5608 | What's Mine is Mine | 8 | completed | 2629.8 | 2711.2 | 81.4 |
| 3163 | A Captive Audience | 8 | completed | 2711.9 | 2714.5 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 2715.2 | 2716.0 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 2716.8 | 2720.3 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 2720.9 | 2733.1 | 12.2 |
| 3507 | Chua Troubles | 9 | completed | 2733.8 | 2734.9 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 2735.6 | 2736.5 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 2737.1 | 2979.6 | 242.5 |
| 5758 | Mitey Infestation | 9 | completed | 2980.2 | 3200.5 | 220.3 |
| 5752 | Breaking Eggs | 9 | completed | 3201.2 | 3209.2 | 8.0 |
| 5751 | Venom Sacs | 9 | completed | 3209.8 | 3407.4 | 197.6 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3408.0 | 3424.8 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 3425.5 | 3428.8 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3429.4 | 3616.4 | 187.1 |
| 5694 | Fragments of the Past | 9 | accepted | 3617.9 |  |  |
| 5625 | Small Modifications | 9 | completed | 3621.8 | 3742.9 | 121.1 |
| 5626 | The Carnivorizor | 9 | completed | 3743.5 | 3785.4 | 41.8 |
| 5627 | Rogue Razortails | 9 | completed | 3786.0 | 3790.3 | 4.3 |
| 5628 | Huge Success! | 9 | completed | 3790.9 | 3810.2 | 19.3 |
| 7016 |  | 9 | completed | 3811.2 | 3812.4 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 3813.6 | 3818.5 | 4.9 |
| 6887 | Out For Lunch | 9 | completed | 3819.2 | 3827.8 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 3828.4 | 4068.6 | 240.2 |
| 6892 | Pincer Business | 9 | completed | 4088.4 | 4091.1 | 2.7 |
| 6891 | Bug Zapper | 9 | completed | 4091.7 | 4094.8 | 3.1 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4095.4 | 4099.7 | 4.3 |
| 6597 | Raving Ravenok | 9 | completed | 4100.6 | 4109.9 | 9.3 |
| 6598 | A Bad Snog | 9 | completed | 4110.7 | 4436.7 | 326.0 |
| 6893 | Egg-Septional Coordination | 9 | completed | 4437.7 | 4447.7 | 10.0 |
| 6908 | Exciting Discoveries | 10 | completed | 4448.7 | 4449.7 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 4450.3 | 4619.7 | 169.3 |
| 6911 | Creepy Origins | 10 | completed | 4620.3 | 4627.9 | 7.6 |
| 6912 | Lost in Translation | 10 | accepted | 4628.5 |  |  |
| 6918 | Unnatural Selection | 10 | completed | 4641.1 | 4921.4 | 280.4 |
| 6917 | Power It Up | 10 | completed | 4922.1 | 4931.8 | 9.7 |
| 6915 | Antiquities Below the Soil | 10 | completed | 4932.5 | 4944.9 | 12.5 |
| 6916 | Ultrasonic Barriers | 10 | completed | 4945.8 | 4958.0 | 12.3 |
| 6914 | Security Protocol | 10 | completed | 4958.6 | 5097.0 | 138.4 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 5098.3 | 5098.9 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 5100.1 | 5101.4 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 5102.1 | 5211.1 | 109.0 |
| 5511 | Hostile Negotiations | 10 | completed | 5211.7 | 5215.4 | 3.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 5216.2 | 5217.1 | 0.9 |
| 5517 | Autarka's Response | 10 | completed | 5217.7 | 5488.9 | 271.2 |
| 5519 | Picking up the Pieces  | 10 | completed | 5489.6 | 5495.1 | 5.5 |
| 5513 | Challenge the Strongest | 10 | completed | 5496.0 | 5621.6 | 125.6 |
| 5514 | Innovative Methods | 10 | completed | 5622.2 | 5633.6 | 11.3 |
| 5515 | Secrets of the Falkrin | 10 | completed | 5634.2 | 5678.5 | 44.3 |
| 5632 | Cause and Defect | 10 | completed | 5679.5 | 5688.9 | 9.5 |
| 5688 | Zamm in a Jam | 10 | completed | 5689.9 | 6039.8 | 349.9 |
| 3509 | An Aurin Infestation | 11 | completed | 6040.5 | 6100.0 | 59.5 |
| 5633 | Into the Wild | 11 | completed | 6100.6 | 6107.5 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | accepted | 6108.2 |  |  |
| 3645 |  | 11 | accepted | 6186.7 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 6187.8 | 6220.5 | 32.7 |
| 5521 | Primal Air Energies | 11 | completed | 6221.6 | 6228.4 | 6.8 |
| 5520 | Demoralize Them | 11 | completed | 6229.0 | 6248.6 | 19.6 |
| 7047 | Mine Control | 11 | completed | 6249.8 | 6263.6 | 13.7 |
| 7031 | Augmentations for Analysis | 11 | completed | 6264.5 | 6272.5 | 8.0 |
| 6885 | Language of the Gods | 11 | completed | 6273.4 | 6285.3 | 11.9 |
| 6878 | Deciphering the Unknown | 11 | completed | 6286.3 | 6289.7 | 3.4 |
| 6879 | Blackout | 11 | completed | 6290.3 | 6310.8 | 20.5 |
| 6884 | Keep Them Separated | 11 | completed | 6311.6 | 6551.3 | 239.7 |
| 6880 | Fade from Black | 11 | completed | 6552.1 | 6593.6 | 41.5 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 6594.3 | 6635.9 | 41.7 |
| 6882 | Blinding Light | 11 | accepted | 6636.6 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 6664.2 | 6683.5 | 19.3 |
| 6648 | A Vigilant Defense | 12 | completed | 6684.5 | 6687.9 | 3.5 |
| 6649 | Into the Woods | 12 | completed | 6688.6 | 6694.6 | 6.1 |
| 6650 | Scientific Method | 12 | completed | 6695.3 | 6836.3 | 141.1 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 6837.2 | 6860.6 | 23.3 |
| 6814 | Delayed Delivery | 12 | completed | 6880.2 | 6881.4 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 6882.0 | 6914.0 | 32.0 |
| 6652 | Planned Fallout | 12 | completed | 6914.6 | 6927.2 | 12.5 |
| 6806 | Quarantine Enforcement | 12 | completed | 6927.8 | 7076.4 | 148.7 |
| 6653 | The Antidote | 12 | completed | 7077.1 | 7092.1 | 15.1 |
| 6737 | An Act of Aggression | 12 | completed | 7093.2 | 7201.2 | 108.0 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 7201.8 | 7202.5 | 0.6 |
| 6612 | Sobering Up | 12 | completed | 7203.1 | 7212.0 | 8.9 |
| 6615 | Ravenok Menace | 12 | completed | 7212.6 | 7336.8 | 124.2 |
| 6613 | Locating the Crash Site | 12 | completed | 7337.5 | 7351.6 | 14.1 |
| 6617 | Identifying the Deceased | 12 | completed | 7352.2 | 7379.8 | 27.6 |
| 6644 | Copperworth Village | 12 | completed | 7380.4 | 7392.0 | 11.6 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 7392.8 | 7424.9 | 32.1 |
| 6734 | Knock Knock | 12 | completed | 7425.6 | 7443.1 | 17.5 |
| 6632 | Tall Tales | 12 | completed | 7443.7 | 7444.8 | 1.0 |
| 6636 | Ikthian Insights | 12 | completed | 7445.4 | 7466.5 | 21.1 |
| 6634 | Unidentified Flying Object | 12 | completed | 7467.1 | 7471.1 | 4.0 |
| 6635 | Dead End | 12 | completed | 7471.7 | 7633.6 | 161.8 |
| 6616 | Scaring the Scavengers | 12 | completed | 7634.7 | 7645.4 | 10.8 |
| 6037 | Firewalker SOS | 12 | completed | 7646.7 | 7669.3 | 22.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 7669.9 | 7680.5 | 10.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 7681.2 | 7748.5 | 67.3 |
| 6047 | The Root of Treachery | 12 | completed | 7749.2 | 7752.8 | 3.6 |
| 6052 | Up in Flames | 12 | completed | 7753.8 | 7761.2 | 7.3 |
| 5924 | A Shocking Solution | 12 | completed | 7761.8 | 7854.4 | 92.6 |
| 5881 | Conservation Efforts | 12 | completed | 7855.0 | 7866.7 | 11.7 |
| 5911 | Lost Mammodin | 12 | completed | 7867.4 | 7872.6 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 7873.2 | 7887.2 | 14.0 |
| 5915 | Poacher Hunt | 12 | completed | 7887.9 | 7890.8 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 7891.4 | 8011.8 | 120.4 |
| 5922 | What Must Be Done | 12 | completed | 8012.5 | 8025.2 | 12.7 |
| 3622 | A Grave Threat | 13 | completed | 8026.2 | 8027.1 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 8027.7 | 8032.8 | 5.1 |
| 5925 | A Meeting in Darkness | 13 | completed | 8033.5 | 8040.5 | 7.0 |
| 5926 | Righteous Fury | 13 | completed | 8041.2 | 8279.9 | 238.7 |
| 5927 | A Violent End | 13 | completed | 8280.5 | 8322.8 | 42.3 |
| 3655 | Collecting Bones | 13 | completed | 8323.7 | 8335.9 | 12.2 |
| 3651 | Stick It to Them! | 13 | accepted | 8336.8 |  |  |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 8527.7 | 8529.6 | 1.9 |
| 10125 | Expedition: Outpost M-13 | 13 | completed | 8530.3 | 8533.9 | 3.5 |
| 5988 | Swallowed Supplies | 13 | accepted | 8534.9 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5960 Skeech Incursion  | the objective didn't advance in three tries | activate [26640]; objective text: "Collapse $m(creature=26640)"; progress 3/5 after 3 attempts (0 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | {:mixed, [25248], []}; objective text: "Collect $m(vitem=34)"; progress 1/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5694 Fragments of the Past | the objective didn't advance in three tries | activate [25253]; objective text: "Use the $(creature=25253) to reconstruct the Datacube"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6912 Lost in Translation | the objective didn't advance in three tries | activate [32998]; objective text: "Find the second Bio-Mech Infosphere Data"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [11492]; objective text: "Deactivate the $(creature=11492)"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 5/9 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |

## Counters

- action_set_in_combat: 6
- action_set_updates: 9
- activations: 415
- amps_taken: 11
- bags_full: 332
- cast_refused_0x33: 42
- cast_refused_0xD: 153
- cast_refused_0xF: 11
- casts: 4249
- client_packets_received: 356203
- combat_log_entries: 15066
- csi_answered: 68
- deaths: 8
- doors: 30
- equipped_upgrades: 5
- events_not_started: 1
- fight_notes: 5
- fight_seconds: 4928
- fight_secs_died: 67
- fight_secs_futile: 30
- fight_secs_killed: 4831
- fights_died: 2
- fights_futile: 3
- fights_killed: 414
- fights_unfinished: 5
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 5
- junk_deleted: 24
- kills: 414
- loot_granted: 823
- loot_offered: 827
- objective_attempts: 358
- path_missions_completed: 1
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 7
- quest_ability_casts: 53
- quests_completed: 181
- repairs: 3
- retreats: 2
- server_warnings_by_tag: {'Ability': 6, 'Terrain': 1}
- spells_started: 17900
- teleports: 61
- time_combat_s: 5120
- time_dialog_s: 116
- time_housekeeping_s: 10
- time_loot_s: 368
- time_overhead_s: 378
- time_pump_s: 8598
- time_recover_s: 1642
- time_side_s: 58
- time_stuck_s: 88
- time_travel_s: 376
- time_using_s: 698
- vacuums: 396
- xp_kill: 32258
- xp_kill_events: 432
- xp_other: 456
- xp_quest: 68515
- xp_rest_bonus: 0
- zone_changes: 346
