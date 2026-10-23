# Day one: medic (Dominion), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `827d6e66` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 5454.1 s (budget 14400 s) |
| Quests | 188 completed of 206 attempted |
| Deaths | 2 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.0 |
| 4 | 194.9 |
| 5 | 648.3 |
| 6 | 1190.5 |
| 7 | 1305.3 |
| 8 | 1556.4 |
| 9 | 1845.6 |
| 10 | 2354.0 |
| 11 | 2702.6 |
| 12 | 3198.9 |
| 13 | 3897.4 |
| 14 | 4349.0 |
| 15 | 5453.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 10.6 | 68.1 | 57.5 |
| 5856 | Find Artemis Zin | 3 | completed | 68.6 | 127.6 | 59.0 |
| 5857 | Eldan Insecurity | 3 | completed | 128.1 | 152.3 | 24.2 |
| 5867 | Rerouting Power | 3 | completed | 152.9 | 157.3 | 4.4 |
| 5868 | Enter the Station | 3 | completed | 157.8 | 163.3 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 163.8 | 164.6 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 165.8 | 166.5 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 167.1 | 167.8 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 168.5 | 169.1 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 170.1 | 170.6 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 171.4 | 194.8 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 196.2 | 196.8 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 198.0 | 229.6 | 31.7 |
| 5860 | Automated Repairs | 4 | completed | 230.4 | 271.0 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 271.6 | 458.3 | 186.7 |
| 5861 | Unlocking Knowledge | 4 | completed | 458.8 | 459.4 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 460.0 | 461.4 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 461.9 | 558.4 | 96.5 |
| 5865 | Lost in the Fog | 5 | completed | 559.1 | 575.5 | 16.4 |
| 5864 | Unwelcome Guests | 5 | completed | 577.2 | 648.3 | 71.1 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 649.0 | 649.6 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 651.3 | 1014.4 | 363.1 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1016.7 | 1027.9 | 11.2 |
| 6602 | First Impressions | 6 | completed | 1028.5 | 1029.2 | 0.6 |
| 6603 | Lightreach Mission | 6 | completed | 1029.8 | 1194.6 | 164.9 |
| 6607 | Heightened Security | 6 | completed | 1030.4 | 1082.5 | 52.0 |
| 6608 | Building Up the Mission | 6 | completed | 1084.4 | 1190.5 | 106.1 |
| 6609 | Mysteries from the Lake | 6 | completed | 1191.4 | 1194.0 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1196.2 | 1205.3 | 9.1 |
| 6605 | Against All Odds | 6 | completed | 1205.9 | 1209.8 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1210.5 | 1213.8 | 3.3 |
| 10074 | Support Training: Healing | 6 | accepted | 1214.7 |  |  |
| 9453 | Venture into Deradune! | 6 | completed | 1224.9 | 1226.3 | 1.5 |
| 3165 | Bloodrush | 6 | completed | 1226.9 | 1261.8 | 34.9 |
| 3167 | Scent of Blood | 6 | completed | 1263.3 | 1284.7 | 21.3 |
| 3170 | Blood for Blood | 6 | completed | 1285.3 | 1293.8 | 8.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1295.3 | 1301.7 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 1302.3 | 1302.9 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1303.5 | 1305.3 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1306.1 | 1308.9 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1309.8 | 1311.9 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1313.5 | 1315.0 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1316.2 | 1318.3 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1319.0 | 1320.8 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1321.7 | 1387.6 | 65.9 |
| 6785 | Boon of Hydris | 6 | completed | 1388.8 | 1393.3 | 4.5 |
| 6610 | Glitterfur Assistance | 6 | completed | 1394.5 | 1446.2 | 51.7 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1448.1 | 1462.1 | 14.0 |
| 6779 | No Refunds | 7 | completed | 1462.7 | 1465.3 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 1465.9 | 1471.3 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 1473.7 | 1474.3 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 1474.9 | 1557.0 | 82.1 |
| 6592 | Mouths To Feed  | 7 | completed | 1487.4 | 1529.3 | 41.9 |
| 6593 | Spirits To Tend | 7 | completed | 1530.0 | 1546.8 | 16.7 |
| 6594 | Hearts To Grow | 7 | completed | 1547.4 | 1556.3 | 8.8 |
| 6588 | Fair Trade | 7 | completed | 1558.0 | 1560.8 | 2.8 |
| 6589 | Treacherous Territory | 7 | completed | 1561.8 | 1563.3 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 1563.9 | 1581.4 | 17.5 |
| 6591 | The Face of Justice | 7 | accepted | 1582.1 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 1596.0 | 1596.6 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 1597.8 | 1606.5 | 8.7 |
| 3297 | Eaten! | 7 | completed | 1607.1 | 1609.9 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 1611.5 | 1612.4 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 1613.1 | 1677.9 | 64.8 |
| 3304 | Tamolo's Necromojo | 7 | completed | 1678.5 | 1687.5 | 9.0 |
| 5799 | The Staff and the Shaman | 7 | completed | 1688.2 | 1689.2 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 1690.2 | 1700.9 | 10.7 |
| 6485 | Unstable Accelerite | 7 | completed | 1702.1 | 1707.5 | 5.4 |
| 6334 | Surface-to-Air | 7 | completed | 1708.8 | 1712.4 | 3.6 |
| 3369 | Clanlord Makaza | 8 | completed | 1714.0 | 1714.6 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 1715.3 | 1716.3 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 1716.9 | 1789.6 | 72.6 |
| 5607 | Capture the Mercenary | 8 | completed | 1790.2 | 1796.5 | 6.3 |
| 5608 | What's Mine is Mine | 8 | completed | 1798.0 | 1844.7 | 46.7 |
| 3163 | A Captive Audience | 8 | completed | 1846.4 | 1849.1 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 1849.7 | 1850.5 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 1851.4 | 1854.8 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 1855.5 | 1881.7 | 26.2 |
| 5501 | Dark Moodie Magic | 8 | completed | 1883.8 | 1885.8 | 2.0 |
| 6599 | Shrine of the Masters | 8 | completed | 1889.3 | 1889.8 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 1890.8 | 1972.7 | 81.9 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 1973.5 | 1987.6 | 14.1 |
| 6581 | Better Than This | 8 | completed | 1988.2 | 2014.7 | 26.4 |
| 6584 | Tracking Mistclaw | 8 | completed | 2015.9 | 2023.7 | 7.9 |
| 6598 | A Bad Snog | 9 | completed | 2025.1 | 2173.3 | 148.2 |
| 6887 | Out For Lunch | 9 | completed | 2175.1 | 2183.8 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 2185.7 | 2348.3 | 162.6 |
| 6891 | Bug Zapper | 9 | completed | 2348.9 | 2354.0 | 5.1 |
| 6892 | Pincer Business | 9 | completed | 2354.8 | 2356.6 | 1.8 |
| 6889 | Better, Faster, Stronger | 9 | completed | 2357.4 | 2363.7 | 6.3 |
| 6597 | Raving Ravenok | 9 | completed | 2365.9 | 2375.3 | 9.3 |
| 6890 | Lost In The Woods | 9 | completed | 2376.1 | 2385.0 | 8.8 |
| 6893 | Egg-Septional Coordination | 9 | completed | 2385.9 | 2409.9 | 24.0 |
| 7016 |  | 9 | completed | 2411.2 | 2412.4 | 1.2 |
| 5625 | Small Modifications | 9 | completed | 2413.6 | 2473.4 | 59.8 |
| 5626 | The Carnivorizor | 9 | completed | 2474.1 | 2515.9 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 2516.7 | 2524.0 | 7.3 |
| 5628 | Huge Success! | 9 | completed | 2524.6 | 2532.7 | 8.1 |
| 5692 | Terminite Containment | 9 | completed | 2534.1 | 2535.1 | 1.0 |
| 5714 | Turn Up the Heat | 9 | completed | 2535.7 | 2627.1 | 91.4 |
| 5758 | Mitey Infestation | 9 | completed | 2627.7 | 2702.6 | 74.9 |
| 5752 | Breaking Eggs | 9 | completed | 2703.4 | 2723.4 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 2724.0 | 2809.4 | 85.3 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 2810.9 | 2827.7 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 2828.4 | 2831.7 | 3.3 |
| 5698 | Terminite Tissue Trial | 9 | completed | 2832.4 | 2909.7 | 77.3 |
| 5694 | Fragments of the Past | 9 | completed | 2911.2 | 2942.5 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 2943.2 | 2950.1 | 6.9 |
| 5696 | Terminated! | 9 | completed | 2950.7 | 2959.8 | 9.1 |
| 3507 | Chua Troubles | 9 | completed | 2961.2 | 2962.4 | 1.2 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 2963.1 | 2963.6 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 2965.4 | 2966.7 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 2967.4 | 3043.1 | 75.7 |
| 5511 | Hostile Negotiations | 10 | completed | 3043.7 | 3049.4 | 5.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 3050.3 | 3051.2 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 3051.8 | 3152.8 | 101.0 |
| 5519 | Picking up the Pieces  | 10 | completed | 3153.4 | 3164.9 | 11.5 |
| 5513 | Challenge the Strongest | 10 | completed | 3165.9 | 3198.9 | 33.0 |
| 5514 | Innovative Methods | 10 | completed | 3199.7 | 3213.6 | 13.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 3214.2 | 3223.3 | 9.1 |
| 5632 | Cause and Defect | 10 | completed | 3224.5 | 3246.2 | 21.7 |
| 5688 | Zamm in a Jam | 10 | completed | 3247.1 | 3345.6 | 98.5 |
| 6914 | Security Protocol | 10 | completed | 3348.3 | 3421.3 | 73.0 |
| 6910 | The Datacube Tells All | 10 | completed | 3422.0 | 3466.3 | 44.4 |
| 6911 | Creepy Origins | 10 | completed | 3467.0 | 3474.6 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 3475.2 | 3494.8 | 19.6 |
| 6913 | Seeing is Believing | 10 | completed | 3495.4 | 3525.6 | 30.2 |
| 6916 | Ultrasonic Barriers | 10 | completed | 3527.5 | 3539.9 | 12.4 |
| 6915 | Antiquities Below the Soil | 10 | completed | 3540.7 | 3567.1 | 26.4 |
| 6917 | Power It Up | 10 | completed | 3567.8 | 3589.6 | 21.8 |
| 6918 | Unnatural Selection | 10 | completed | 3591.3 | 3738.0 | 146.7 |
| 6885 | Language of the Gods | 11 | completed | 3739.1 | 3751.2 | 12.1 |
| 6878 | Deciphering the Unknown | 11 | completed | 3752.2 | 3755.6 | 3.4 |
| 6879 | Blackout | 11 | completed | 3756.3 | 3794.8 | 38.6 |
| 6884 | Keep Them Separated | 11 | completed | 3795.5 | 3898.4 | 103.0 |
| 6880 | Fade from Black | 11 | completed | 3899.3 | 3928.3 | 29.0 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 3928.9 | 3951.7 | 22.8 |
| 6882 | Blinding Light | 11 | accepted | 3952.4 |  |  |
| 7047 | Mine Control | 11 | completed | 3970.0 | 3984.4 | 14.4 |
| 7031 | Augmentations for Analysis | 11 | completed | 3985.3 | 3993.4 | 8.0 |
| 5521 | Primal Air Energies | 11 | completed | 3994.6 | 4009.4 | 14.8 |
| 5520 | Demoralize Them | 11 | completed | 4010.1 | 4030.1 | 20.0 |
| 3509 | An Aurin Infestation | 11 | completed | 4031.2 | 4051.3 | 20.1 |
| 5633 | Into the Wild | 11 | completed | 4052.0 | 4059.0 | 7.0 |
| 5634 | Wildwood Terraformer | 11 | completed | 4059.6 | 4087.4 | 27.8 |
| 5650 | The Guardian of the Grove | 11 | completed | 4088.4 | 4097.0 | 8.6 |
| 3645 |  | 11 | accepted | 4098.3 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 4099.2 | 4137.0 | 37.9 |
| 5881 | Conservation Efforts | 12 | completed | 4137.7 | 4150.2 | 12.5 |
| 5911 | Lost Mammodin | 12 | completed | 4150.8 | 4156.1 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 4156.7 | 4170.7 | 14.0 |
| 5915 | Poacher Hunt | 12 | completed | 4171.3 | 4174.2 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 4174.9 | 4235.0 | 60.2 |
| 5922 | What Must Be Done | 12 | completed | 4235.7 | 4240.6 | 4.9 |
| 6037 | Firewalker SOS | 12 | completed | 4242.5 | 4267.2 | 24.7 |
| 6045 | Hunting the Mercenary | 12 | completed | 4267.9 | 4278.6 | 10.7 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 4279.2 | 4310.4 | 31.2 |
| 6047 | The Root of Treachery | 12 | completed | 4311.2 | 4314.7 | 3.6 |
| 6052 | Up in Flames | 12 | achieved | 4315.8 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 4334.4 | 4341.5 | 7.1 |
| 6648 | A Vigilant Defense | 12 | completed | 4342.5 | 4349.0 | 6.5 |
| 6649 | Into the Woods | 12 | completed | 4349.8 | 4359.9 | 10.1 |
| 6650 | Scientific Method | 12 | achieved | 4360.6 |  |  |
| 6654 | Blown Up with Darkfangs | 12 | completed | 4436.9 | 4447.2 | 10.3 |
| 6814 | Delayed Delivery | 12 | completed | 4447.9 | 4449.1 | 1.2 |
| 6806 | Quarantine Enforcement | 12 | completed | 4449.7 | 4515.3 | 65.6 |
| 6737 | An Act of Aggression | 12 | completed | 4516.4 | 4556.9 | 40.5 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 4557.6 | 4558.2 | 0.7 |
| 6612 | Sobering Up | 12 | accepted | 4558.9 |  |  |
| 8989 | Expedition: The Steady Traveler | 13 | completed | 4570.3 | 4572.7 | 2.4 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 4573.4 |  |  |
| 3622 | A Grave Threat | 13 | completed | 4577.7 | 4578.6 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 4579.3 | 4590.4 | 11.2 |
| 5925 | A Meeting in Darkness | 13 | achieved | 4591.1 |  |  |
| 3655 | Collecting Bones | 13 | completed | 4599.1 | 4619.3 | 20.3 |
| 3651 | Stick It to Them! | 13 | accepted | 4620.2 |  |  |
| 5916 | Emergency Support | 13 | completed | 4858.7 | 4860.5 | 1.9 |
| 5917 | Getting the Band Back Together | 13 | completed | 4861.2 | 4866.7 | 5.4 |
| 5972 | Find Lady Zin | 13 | completed | 4867.4 | 4868.1 | 0.6 |
| 5918 | Eldan Decryption | 13 | completed | 4868.8 | 4876.0 | 7.3 |
| 5919 | Hostile Acquisitions | 13 | completed | 4876.7 | 4887.0 | 10.3 |
| 5920 | Unlocking the Gate | 13 | achieved | 4887.7 |  |  |
| 5952 | Lost to the Tar Pits | 13 | completed | 4892.6 | 4893.2 | 0.6 |
| 5941 | No Good Deed... | 13 | completed | 4894.0 | 4894.6 | 0.6 |
| 5988 | Swallowed Supplies | 13 | achieved | 4895.5 |  |  |
| 5940 | Trespassers Will Be Violated | 13 | completed | 4979.3 | 5135.3 | 156.0 |
| 9129 | The Leg Bone of Shala-Boog | 13 | completed | 5136.6 | 5141.0 | 4.5 |
| 9092 | Stormseeker Tech-Tome | 13 | completed | 5141.7 | 5145.6 | 3.8 |
| 8785 | Undermining Operation | 14 | achieved | 5146.8 |  |  |
| 3751 | Citizen Concerns | 14 | completed | 5169.4 | 5181.6 | 12.2 |
| 5630 | Gruesome Secrets | 14 | completed | 5182.3 | 5183.8 | 1.5 |
| 3753 | The Truth Comes Out | 14 | achieved | 5184.5 |  |  |
| 5754 | Ashes to Ashes | 14 | completed | 5201.0 | 5220.6 | 19.6 |
| 9878 | Illium Awaits | 14 | completed | 5222.0 | 5224.9 | 2.9 |
| 9902 | Illium Tour: Travel and Trade | 14 | completed | 5225.6 | 5229.0 | 3.4 |
| 9903 | Illium Tour: Equipment and Education | 14 | completed | 5229.6 | 5233.1 | 3.5 |
| 9904 | Illium Tour: Seat of the Empire | 14 | achieved | 5233.8 |  |  |
| 9102 | Chromatic Magnificence | 14 | accepted | 5238.0 |  |  |
| 9455 | Venture into Auroria! | 14 | completed | 5240.1 | 5241.3 | 1.2 |
| 9159 | Housing of the Future | 14 | achieved | 5242.6 |  |  |
| 9143 | Warhammer of Ugreth Foe-Breaker | 14 | completed | 5255.6 | 5260.1 | 4.4 |
| 5973 | Top Tier Taste | 15 | completed | 5261.3 | 5282.8 | 21.4 |
| 5651 | Redsnout the Ravenous | 15 | completed | 5284.1 | 5295.6 | 11.5 |
| 5652 | Strangling Strangleweed | 15 | completed | 5296.3 | 5308.0 | 11.7 |
| 5551 | Re-Salvage Operation | 15 | completed | 5309.2 | 5348.8 | 39.6 |
| 5674 | The Evil Within | 15 | accepted | 5349.8 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_heal | 4 |  |  | no healing ability in the action set [38201, 16322, 26543, 26038, 25692] |  |
| objective_stuck | 1 | 10074 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 6052 Up in Flames | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6650 Scientific Method | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 6612 Sobering Up | the objective didn't advance in three tries | buy [{31335, 13, 17861}]; objective text: "Buy a bottle of Oxian Oil"; progress 0/1 after 3 attempts (1 s last) | [#353](https://github.com/jrimmer/bezgelor/issues/353) |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 2 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5925 A Meeting in Darkness | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 8/9 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 5920 Unlocking the Gate | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5988 Swallowed Supplies | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 8785 Undermining Operation | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 3753 The Truth Comes Out | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 9904 Illium Tour: Seat of the Empire | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 9102 Chromatic Magnificence | the objective didn't advance in three tries | activate [53449]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 9159 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 9
- activations: 454
- amps_taken: 11
- bags_equipped: 1
- bags_full: 559
- cast_refused_0x33: 383
- cast_refused_0xD: 510
- cast_refused_0xF: 13
- casts: 2900
- client_packets_received: 250055
- combat_log_entries: 9757
- csi_answered: 82
- deaths: 2
- doors: 48
- equipped_upgrades: 22
- events_not_started: 1
- fight_notes: 1
- fight_seconds: 2187
- fight_secs_futile: 10
- fight_secs_killed: 2177
- fights_futile: 1
- fights_killed: 413
- fights_unfinished: 1
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 2
- items_discarded: 215
- items_sold: 63
- junk_deleted: 151
- kills: 413
- loot_granted: 865
- loot_offered: 865
- objective_attempts: 358
- path_missions_completed: 3
- path_missions_tried: 3
- purchases: 3
- quest_abilities_granted: 9
- quest_abilities_removed: 7
- quest_ability_casts: 59
- quests_completed: 188
- rest_heals: 37
- retreats: 1
- server_warnings_by_tag: {'Ability': 1, 'Terrain': 1}
- spells_started: 15752
- teleports: 71
- time_combat_s: 2386
- time_dialog_s: 127
- time_housekeeping_s: 59
- time_loot_s: 350
- time_overhead_s: 496
- time_pump_s: 5313
- time_recover_s: 335
- time_side_s: 135
- time_stuck_s: 87
- time_travel_s: 401
- time_using_s: 1165
- training_room_entries: 1
- turn_in_room_made: 13
- vacuums: 409
- xp_kill: 35478
- xp_kill_events: 436
- xp_other: 456
- xp_quest: 66890
- xp_rest_bonus: 0
- zone_changes: 376
