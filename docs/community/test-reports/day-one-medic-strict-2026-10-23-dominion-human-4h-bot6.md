# Day one: medic (Dominion), strict mode, 2026-10-23

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `33a035f8` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 6287.6 s (budget 14400 s) |
| Quests | 187 completed of 207 attempted |
| Deaths | 3 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.1 |
| 4 | 195.1 |
| 5 | 638.7 |
| 6 | 1155.9 |
| 7 | 1302.5 |
| 8 | 1547.2 |
| 9 | 1924.9 |
| 10 | 2425.8 |
| 11 | 2767.3 |
| 12 | 3320.1 |
| 13 | 4032.2 |
| 14 | 4703.2 |
| 15 | 6287.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 10.7 | 64.3 | 53.6 |
| 5856 | Find Artemis Zin | 3 | completed | 64.9 | 128.0 | 63.1 |
| 5857 | Eldan Insecurity | 3 | completed | 128.6 | 152.6 | 24.1 |
| 5867 | Rerouting Power | 3 | completed | 153.2 | 157.5 | 4.3 |
| 5868 | Enter the Station | 3 | completed | 158.0 | 163.5 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 164.0 | 164.8 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 166.0 | 166.6 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 167.3 | 168.0 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 168.7 | 169.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 170.3 | 170.9 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 171.7 | 195.0 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 196.5 | 197.0 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 198.2 | 229.7 | 31.5 |
| 5860 | Automated Repairs | 4 | completed | 230.4 | 271.1 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 271.6 | 458.8 | 187.2 |
| 5861 | Unlocking Knowledge | 4 | completed | 459.5 | 460.1 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 460.6 | 462.1 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 462.6 | 541.0 | 78.3 |
| 5865 | Lost in the Fog | 5 | completed | 541.7 | 558.1 | 16.4 |
| 5864 | Unwelcome Guests | 5 | completed | 559.8 | 638.7 | 79.0 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 639.5 | 640.0 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 641.8 | 965.6 | 323.8 |
| 9165 | The Amenities of Lightreach | 5 | completed | 967.3 | 978.4 | 11.1 |
| 6602 | First Impressions | 6 | completed | 979.1 | 979.7 | 0.6 |
| 6603 | Lightreach Mission | 6 | completed | 980.3 | 1160.2 | 179.9 |
| 6607 | Heightened Security | 6 | completed | 980.9 | 1031.4 | 50.5 |
| 6608 | Building Up the Mission | 6 | completed | 1033.0 | 1155.9 | 122.9 |
| 6609 | Mysteries from the Lake | 6 | completed | 1156.8 | 1159.5 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1161.6 | 1170.7 | 9.1 |
| 6605 | Against All Odds | 6 | completed | 1171.3 | 1175.3 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1175.9 | 1179.2 | 3.3 |
| 10074 | Support Training: Healing | 6 | accepted | 1181.4 |  |  |
| 9453 | Venture into Deradune! | 6 | completed | 1191.5 | 1192.9 | 1.4 |
| 3165 | Bloodrush | 6 | completed | 1193.5 | 1261.0 | 67.6 |
| 3167 | Scent of Blood | 6 | completed | 1262.5 | 1281.9 | 19.3 |
| 3170 | Blood for Blood | 6 | completed | 1282.5 | 1291.0 | 8.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1292.5 | 1298.9 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 1299.5 | 1300.1 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1300.7 | 1302.5 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1303.3 | 1306.1 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1307.0 | 1309.1 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1310.7 | 1312.2 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1313.4 | 1315.5 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1316.2 | 1318.0 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1318.8 | 1373.0 | 54.2 |
| 6785 | Boon of Hydris | 6 | completed | 1374.2 | 1378.5 | 4.2 |
| 6610 | Glitterfur Assistance | 6 | completed | 1379.7 | 1435.2 | 55.5 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1437.1 | 1451.0 | 14.0 |
| 6779 | No Refunds | 7 | completed | 1451.6 | 1454.2 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 1454.8 | 1460.2 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 1462.7 | 1463.3 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 1463.9 | 1547.8 | 83.9 |
| 6592 | Mouths To Feed  | 7 | completed | 1476.3 | 1520.1 | 43.8 |
| 6593 | Spirits To Tend | 7 | completed | 1520.8 | 1537.6 | 16.7 |
| 6594 | Hearts To Grow | 7 | completed | 1538.2 | 1547.0 | 8.8 |
| 6588 | Fair Trade | 7 | completed | 1548.7 | 1669.0 | 120.3 |
| 6589 | Treacherous Territory | 7 | completed | 1670.0 | 1671.5 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 1672.1 | 1689.6 | 17.5 |
| 6591 | The Face of Justice | 7 | accepted | 1690.2 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 1704.0 | 1704.6 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 1705.8 | 1714.4 | 8.6 |
| 3297 | Eaten! | 7 | completed | 1715.0 | 1717.9 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 1719.4 | 1720.4 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 1721.0 | 1792.6 | 71.6 |
| 3304 | Tamolo's Necromojo | 7 | completed | 1793.2 | 1800.4 | 7.2 |
| 5799 | The Staff and the Shaman | 7 | completed | 1801.2 | 1802.2 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 1803.2 | 1813.9 | 10.7 |
| 6485 | Unstable Accelerite | 7 | completed | 1815.2 | 1820.6 | 5.4 |
| 6334 | Surface-to-Air | 7 | completed | 1821.7 | 1825.3 | 3.7 |
| 3369 | Clanlord Makaza | 8 | completed | 1826.9 | 1827.5 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 1828.1 | 1829.2 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 1829.8 | 1882.1 | 52.3 |
| 5607 | Capture the Mercenary | 8 | completed | 1882.8 | 1889.1 | 6.3 |
| 5608 | What's Mine is Mine | 8 | completed | 1890.6 | 1926.2 | 35.6 |
| 3163 | A Captive Audience | 8 | completed | 1927.7 | 1930.4 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 1931.0 | 1931.9 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 1932.7 | 1936.2 | 3.5 |
| 3160 | Cornered Prey | 8 | completed | 1936.8 | 1963.0 | 26.2 |
| 5501 | Dark Moodie Magic | 8 | completed | 1965.1 | 1967.2 | 2.1 |
| 6599 | Shrine of the Masters | 8 | completed | 1970.6 | 1971.2 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 1972.1 | 2060.0 | 87.9 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2060.8 | 2072.5 | 11.7 |
| 6581 | Better Than This | 8 | completed | 2073.1 | 2099.6 | 26.4 |
| 6584 | Tracking Mistclaw | 8 | completed | 2100.7 | 2109.0 | 8.3 |
| 6598 | A Bad Snog | 9 | completed | 2110.4 | 2254.8 | 144.4 |
| 6887 | Out For Lunch | 9 | completed | 2256.6 | 2265.3 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 2267.2 | 2422.7 | 155.5 |
| 6892 | Pincer Business | 9 | completed | 2423.3 | 2425.8 | 2.5 |
| 6891 | Bug Zapper | 9 | completed | 2426.7 | 2431.7 | 5.1 |
| 6889 | Better, Faster, Stronger | 9 | completed | 2432.5 | 2438.9 | 6.3 |
| 6597 | Raving Ravenok | 9 | completed | 2441.1 | 2450.4 | 9.3 |
| 6890 | Lost In The Woods | 9 | completed | 2451.3 | 2460.1 | 8.8 |
| 6893 | Egg-Septional Coordination | 9 | completed | 2461.0 | 2485.1 | 24.0 |
| 7016 |  | 9 | completed | 2486.3 | 2487.3 | 1.0 |
| 5625 | Small Modifications | 9 | completed | 2488.5 | 2542.9 | 54.4 |
| 5626 | The Carnivorizor | 9 | completed | 2543.5 | 2585.4 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 2586.1 | 2593.4 | 7.3 |
| 5628 | Huge Success! | 9 | completed | 2594.0 | 2601.7 | 7.7 |
| 5692 | Terminite Containment | 9 | completed | 2602.9 | 2603.9 | 1.0 |
| 5714 | Turn Up the Heat | 9 | completed | 2604.5 | 2693.4 | 88.9 |
| 5758 | Mitey Infestation | 9 | completed | 2694.1 | 2768.2 | 74.1 |
| 5752 | Breaking Eggs | 9 | completed | 2768.8 | 2788.8 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 2789.4 | 2865.1 | 75.6 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 2866.6 | 2883.3 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 2884.1 | 2887.3 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 2887.9 | 2959.4 | 71.5 |
| 5694 | Fragments of the Past | 9 | completed | 2961.0 | 2992.3 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 2992.9 | 2999.8 | 6.9 |
| 5696 | Terminated! | 9 | completed | 3000.4 | 3009.5 | 9.1 |
| 3507 | Chua Troubles | 9 | completed | 3010.9 | 3012.1 | 1.2 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 3012.8 | 3013.3 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 3015.2 | 3016.5 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 3017.1 | 3091.9 | 74.8 |
| 5511 | Hostile Negotiations | 10 | completed | 3092.5 | 3098.3 | 5.8 |
| 5512 | Rescue the Emissaries | 10 | completed | 3099.1 | 3099.9 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 3100.6 | 3200.6 | 100.0 |
| 5519 | Picking up the Pieces  | 10 | completed | 3201.2 | 3212.6 | 11.5 |
| 5513 | Challenge the Strongest | 10 | completed | 3213.6 | 3320.1 | 106.5 |
| 5514 | Innovative Methods | 10 | completed | 3320.9 | 3334.8 | 13.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 3335.4 | 3344.8 | 9.4 |
| 5632 | Cause and Defect | 10 | completed | 3345.9 | 3367.6 | 21.7 |
| 5688 | Zamm in a Jam | 10 | completed | 3368.6 | 3441.3 | 72.7 |
| 6914 | Security Protocol | 10 | completed | 3443.9 | 3500.2 | 56.2 |
| 6910 | The Datacube Tells All | 10 | completed | 3500.8 | 3540.0 | 39.3 |
| 6911 | Creepy Origins | 10 | completed | 3540.7 | 3548.3 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 3548.9 | 3568.5 | 19.6 |
| 6913 | Seeing is Believing | 10 | completed | 3569.2 | 3599.4 | 30.2 |
| 6916 | Ultrasonic Barriers | 10 | completed | 3601.2 | 3613.5 | 12.3 |
| 6915 | Antiquities Below the Soil | 10 | completed | 3614.4 | 3640.7 | 26.4 |
| 6917 | Power It Up | 10 | completed | 3641.4 | 3663.1 | 21.7 |
| 6918 | Unnatural Selection | 10 | completed | 3664.8 | 3804.0 | 139.3 |
| 6885 | Language of the Gods | 11 | completed | 3805.2 | 3817.1 | 11.9 |
| 6878 | Deciphering the Unknown | 11 | completed | 3818.1 | 3906.2 | 88.0 |
| 6879 | Blackout | 11 | completed | 3906.8 | 3945.4 | 38.6 |
| 6884 | Keep Them Separated | 11 | completed | 3946.0 | 4032.2 | 86.1 |
| 6880 | Fade from Black | 11 | completed | 4033.2 | 4062.1 | 28.9 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 4062.8 | 4085.5 | 22.7 |
| 6882 | Blinding Light | 11 | accepted | 4086.1 |  |  |
| 7047 | Mine Control | 11 | completed | 4104.9 | 4119.3 | 14.4 |
| 7031 | Augmentations for Analysis | 11 | completed | 4120.3 | 4128.3 | 8.1 |
| 5521 | Primal Air Energies | 11 | completed | 4129.6 | 4144.5 | 14.9 |
| 5520 | Demoralize Them | 11 | completed | 4145.1 | 4165.1 | 20.0 |
| 3509 | An Aurin Infestation | 11 | completed | 4166.2 | 4184.9 | 18.7 |
| 5633 | Into the Wild | 11 | completed | 4185.6 | 4192.5 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | completed | 4193.2 | 4221.0 | 27.8 |
| 5650 | The Guardian of the Grove | 11 | achieved | 4221.9 |  |  |
| 3645 |  | 11 | accepted | 4250.4 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 4251.3 | 4290.8 | 39.5 |
| 5881 | Conservation Efforts | 12 | completed | 4291.4 | 4303.9 | 12.4 |
| 5911 | Lost Mammodin | 12 | completed | 4304.5 | 4309.7 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 4310.4 | 4324.3 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 4325.0 | 4327.9 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 4328.5 | 4392.6 | 64.1 |
| 5922 | What Must Be Done | 12 | achieved | 4393.3 |  |  |
| 6037 | Firewalker SOS | 12 | completed | 4400.0 | 4424.1 | 24.1 |
| 6045 | Hunting the Mercenary | 12 | completed | 4424.8 | 4435.2 | 10.5 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 4435.9 | 4467.6 | 31.6 |
| 6047 | The Root of Treachery | 12 | achieved | 4468.3 |  |  |
| 6052 | Up in Flames | 12 | achieved | 4472.9 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 4491.6 | 4499.0 | 7.5 |
| 6648 | A Vigilant Defense | 12 | completed | 4500.1 | 4506.6 | 6.5 |
| 6649 | Into the Woods | 12 | completed | 4507.2 | 4517.4 | 10.1 |
| 6650 | Scientific Method | 12 | achieved | 4518.0 |  |  |
| 6654 | Blown Up with Darkfangs | 12 | completed | 4595.1 | 4605.4 | 10.3 |
| 6814 | Delayed Delivery | 12 | completed | 4606.1 | 4607.3 | 1.2 |
| 6806 | Quarantine Enforcement | 12 | completed | 4607.9 | 4704.3 | 96.3 |
| 6737 | An Act of Aggression | 12 | completed | 4705.3 | 4748.7 | 43.4 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 4749.4 | 4750.0 | 0.6 |
| 6612 | Sobering Up | 12 | accepted | 4750.7 |  |  |
| 8989 | Expedition: The Steady Traveler | 13 | completed | 4761.9 | 4764.3 | 2.4 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 4765.0 |  |  |
| 3622 | A Grave Threat | 13 | completed | 4769.2 | 4770.1 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 4770.8 | 4781.9 | 11.2 |
| 5925 | A Meeting in Darkness | 13 | achieved | 4782.6 |  |  |
| 3655 | Collecting Bones | 13 | completed | 4790.5 | 4810.7 | 20.2 |
| 3651 | Stick It to Them! | 13 | achieved | 4811.6 |  |  |
| 5916 | Emergency Support | 13 | completed | 5030.1 | 5031.9 | 1.9 |
| 5917 | Getting the Band Back Together | 13 | completed | 5032.6 | 5038.0 | 5.4 |
| 5972 | Find Lady Zin | 13 | completed | 5038.6 | 5039.2 | 0.6 |
| 5918 | Eldan Decryption | 13 | completed | 5039.9 | 5047.2 | 7.3 |
| 5919 | Hostile Acquisitions | 13 | completed | 5047.9 | 5058.2 | 10.3 |
| 5920 | Unlocking the Gate | 13 | achieved | 5058.9 |  |  |
| 5952 | Lost to the Tar Pits | 13 | completed | 5063.9 | 5064.4 | 0.6 |
| 5941 | No Good Deed... | 13 | completed | 5065.2 | 5065.8 | 0.6 |
| 5988 | Swallowed Supplies | 13 | achieved | 5066.7 |  |  |
| 5940 | Trespassers Will Be Violated | 13 | completed | 5154.7 | 5317.2 | 162.6 |
| 9129 | The Leg Bone of Shala-Boog | 13 | completed | 5318.5 | 5322.9 | 4.4 |
| 9092 | Stormseeker Tech-Tome | 13 | completed | 5323.6 | 5327.4 | 3.8 |
| 8785 | Undermining Operation | 14 | achieved | 5328.4 |  |  |
| 3751 | Citizen Concerns | 14 | completed | 5346.2 | 5359.8 | 13.6 |
| 5630 | Gruesome Secrets | 14 | completed | 5360.4 | 5361.9 | 1.5 |
| 3753 | The Truth Comes Out | 14 | achieved | 5362.6 |  |  |
| 5754 | Ashes to Ashes | 14 | completed | 5379.0 | 5398.5 | 19.6 |
| 9878 | Illium Awaits | 14 | completed | 5399.8 | 5402.6 | 2.9 |
| 9902 | Illium Tour: Travel and Trade | 14 | completed | 5403.3 | 5640.8 | 237.5 |
| 9903 | Illium Tour: Equipment and Education | 14 | completed | 5641.5 | 5808.7 | 167.2 |
| 9904 | Illium Tour: Seat of the Empire | 14 | achieved | 5809.3 |  |  |
| 9102 | Chromatic Magnificence | 14 | accepted | 6000.7 |  |  |
| 9455 | Venture into Auroria! | 14 | completed | 6002.7 | 6003.9 | 1.2 |
| 9159 | Housing of the Future | 14 | achieved | 6005.2 |  |  |
| 9143 | Warhammer of Ugreth Foe-Breaker | 14 | completed | 6018.2 | 6022.6 | 4.4 |
| 5973 | Top Tier Taste | 15 | completed | 6023.9 | 6050.6 | 26.7 |
| 5651 | Redsnout the Ravenous | 15 | completed | 6051.9 | 6063.8 | 12.0 |
| 5652 | Strangling Strangleweed | 15 | completed | 6064.5 | 6076.2 | 11.7 |
| 5551 | Re-Salvage Operation | 15 | completed | 6077.3 | 6116.8 | 39.5 |
| 5674 | The Evil Within | 15 | completed | 6136.8 | 6244.9 | 108.1 |
| 5666 | Keeping an Eye Out | 15 | completed | 6245.9 | 6287.1 | 41.2 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_heal | 4 |  |  | no healing ability in the action set [38201, 16322, 26543, 26038, 25692] |  |
| objective_stuck | 1 | 10074 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 5650 The Guardian of the Grove | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 5922 What Must Be Done | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6047 The Root of Treachery | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6052 Up in Flames | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6650 Scientific Method | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 6612 Sobering Up | the objective didn't advance in three tries | buy [{31335, 13, 17861}]; objective text: "Buy a bottle of Oxian Oil"; progress 0/1 after 3 attempts (1 s last) | [#353](https://github.com/jrimmer/bezgelor/issues/353) |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 2 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5925 A Meeting in Darkness | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 3651 Stick It to Them! | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5920 Unlocking the Gate | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5988 Swallowed Supplies | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 8785 Undermining Operation | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 3753 The Truth Comes Out | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 9904 Illium Tour: Seat of the Empire | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 9102 Chromatic Magnificence | the objective didn't advance in three tries | activate [53449]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 9159 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |

## Counters

- action_set_updates: 10
- activations: 457
- amps_taken: 12
- bags_equipped: 1
- bags_full: 601
- cast_refused_0x33: 380
- cast_refused_0xD: 492
- cast_refused_0xF: 13
- casts: 2855
- client_packets_received: 247628
- combat_log_entries: 9557
- csi_answered: 82
- deaths: 3
- doors: 44
- equipped_upgrades: 14
- events_not_started: 1
- fight_notes: 1
- fight_seconds: 2136
- fight_secs_futile: 10
- fight_secs_killed: 2126
- fights_futile: 1
- fights_killed: 400
- fights_unfinished: 1
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 2
- items_discarded: 247
- items_sold: 45
- junk_deleted: 179
- kills: 400
- loot_granted: 907
- loot_offered: 907
- objective_attempts: 360
- path_missions_completed: 3
- path_missions_tried: 3
- purchases: 3
- quest_abilities_granted: 9
- quest_abilities_removed: 8
- quest_ability_casts: 51
- quests_completed: 187
- rest_heals: 41
- retreats: 1
- server_warnings_by_tag: {'Terrain': 1}
- spells_started: 14073
- teleports: 68
- time_combat_s: 2343
- time_dialog_s: 128
- time_housekeeping_s: 58
- time_loot_s: 329
- time_overhead_s: 1371
- time_pump_s: 6152
- time_recover_s: 330
- time_side_s: 133
- time_stuck_s: 21
- time_travel_s: 406
- time_using_s: 1190
- training_room_entries: 1
- turn_in_room_made: 16
- vacuums: 400
- xp_kill: 33987
- xp_kill_events: 435
- xp_other: 456
- xp_quest: 66219
- xp_rest_bonus: 0
- zone_changes: 389
