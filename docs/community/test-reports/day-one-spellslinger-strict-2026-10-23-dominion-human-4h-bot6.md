# Day one: spellslinger (Dominion), strict mode, 2026-10-23

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `33a035f8` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 12224.2 s (budget 14400 s) |
| Quests | 186 completed of 206 attempted |
| Deaths | 39 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.8 |
| 4 | 301.0 |
| 5 | 2422.0 |
| 6 | 3248.3 |
| 7 | 3505.3 |
| 8 | 4332.8 |
| 9 | 4954.3 |
| 10 | 5870.5 |
| 11 | 6436.5 |
| 12 | 7283.7 |
| 13 | 8619.9 |
| 14 | 9524.7 |
| 15 | 12223.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 9.3 | 100.7 | 91.4 |
| 5856 | Find Artemis Zin | 3 | completed | 101.3 | 234.1 | 132.9 |
| 5857 | Eldan Insecurity | 3 | completed | 234.7 | 258.7 | 24.0 |
| 5867 | Rerouting Power | 3 | completed | 259.2 | 263.4 | 4.2 |
| 5868 | Enter the Station | 3 | completed | 264.0 | 269.4 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 270.0 | 270.7 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 271.9 | 272.6 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 273.2 | 273.9 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 274.6 | 275.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 276.2 | 276.7 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 277.5 | 300.8 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 302.3 | 302.9 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 304.0 | 692.8 | 388.8 |
| 5860 | Automated Repairs | 4 | completed | 693.5 | 734.3 | 40.8 |
| 5959 | The Key to Power | 4 | completed | 734.9 | 1167.2 | 432.4 |
| 5861 | Unlocking Knowledge | 4 | completed | 1167.8 | 1168.4 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 1168.9 | 1170.4 | 1.4 |
| 5960 | Skeech Incursion  | 4 | accepted | 1170.9 |  |  |
| 5865 | Lost in the Fog | 5 | completed | 1938.7 | 1974.1 | 35.4 |
| 5864 | Unwelcome Guests | 5 | completed | 1975.7 | 2381.5 | 405.8 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2382.1 | 2382.7 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 2384.4 | 2767.8 | 383.4 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2768.5 | 2779.6 | 11.2 |
| 6602 | First Impressions | 6 | completed | 2780.3 | 2780.9 | 0.6 |
| 6603 | Lightreach Mission | 6 | completed | 2781.5 | 3246.9 | 465.4 |
| 6607 | Heightened Security | 6 | completed | 2782.1 | 2919.8 | 137.6 |
| 6608 | Building Up the Mission | 6 | completed | 2920.6 | 3242.8 | 322.2 |
| 6609 | Mysteries from the Lake | 6 | completed | 3243.6 | 3246.3 | 2.7 |
| 6604 | Vigilance | 6 | completed | 3248.9 | 3258.0 | 9.1 |
| 6605 | Against All Odds | 6 | completed | 3258.6 | 3262.5 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 3263.1 | 3266.3 | 3.2 |
| 10074 | Support Training: Healing | 6 | accepted | 3267.2 |  |  |
| 9453 | Venture into Deradune! | 6 | completed | 3277.3 | 3278.6 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 3279.2 | 3415.0 | 135.8 |
| 3167 | Scent of Blood | 6 | completed | 3416.5 | 3474.7 | 58.2 |
| 3170 | Blood for Blood | 6 | completed | 3475.3 | 3483.8 | 8.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 3485.5 | 3491.8 | 6.3 |
| 3395 | A Skull Without a Home | 6 | completed | 3492.4 | 3493.0 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 3493.6 | 3495.4 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 3496.1 | 3498.9 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 3499.7 | 3501.9 | 2.2 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3503.5 | 3505.0 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 3506.3 | 3508.5 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 3509.2 | 3511.0 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 3511.8 | 3837.6 | 325.8 |
| 6785 | Boon of Hydris | 6 | completed | 3838.8 | 3842.9 | 4.1 |
| 6610 | Glitterfur Assistance | 6 | completed | 3844.2 | 3965.1 | 121.0 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 3967.1 | 3981.1 | 14.0 |
| 6779 | No Refunds | 7 | completed | 3981.7 | 3984.3 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 3984.9 | 3990.3 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 3992.7 | 3993.3 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 3993.9 | 4208.5 | 214.6 |
| 6592 | Mouths To Feed  | 7 | completed | 4006.3 | 4180.8 | 174.5 |
| 6593 | Spirits To Tend | 7 | completed | 4181.6 | 4198.3 | 16.7 |
| 6594 | Hearts To Grow | 7 | completed | 4198.9 | 4207.7 | 8.8 |
| 6588 | Fair Trade | 7 | completed | 4209.2 | 4330.3 | 121.1 |
| 6589 | Treacherous Territory | 7 | completed | 4331.4 | 4332.8 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 4333.4 | 4350.9 | 17.4 |
| 6591 | The Face of Justice | 7 | accepted | 4351.5 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 4365.2 | 4365.8 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 4367.0 | 4375.6 | 8.6 |
| 3297 | Eaten! | 7 | completed | 4376.2 | 4379.0 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 4380.6 | 4381.6 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 4382.2 | 4575.6 | 193.4 |
| 3304 | Tamolo's Necromojo | 7 | completed | 4576.2 | 4593.1 | 17.0 |
| 5799 | The Staff and the Shaman | 7 | completed | 4594.0 | 4595.0 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 4596.0 | 4606.7 | 10.6 |
| 6485 | Unstable Accelerite | 7 | completed | 4608.1 | 4613.5 | 5.4 |
| 6334 | Surface-to-Air | 7 | completed | 4614.7 | 4618.4 | 3.6 |
| 3369 | Clanlord Makaza | 8 | completed | 4619.9 | 4620.5 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 4621.1 | 4622.2 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 4622.8 | 4809.6 | 186.8 |
| 5607 | Capture the Mercenary | 8 | completed | 4810.2 | 4816.5 | 6.3 |
| 5608 | What's Mine is Mine | 8 | completed | 4818.1 | 4916.7 | 98.5 |
| 3163 | A Captive Audience | 8 | completed | 4918.2 | 4920.8 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 4921.4 | 4922.3 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 4923.1 | 4926.5 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 4927.1 | 4953.3 | 26.1 |
| 5501 | Dark Moodie Magic | 8 | completed | 4955.7 | 4957.7 | 2.0 |
| 6599 | Shrine of the Masters | 8 | completed | 4961.1 | 4961.7 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 4962.6 | 5106.3 | 143.7 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 5107.1 | 5120.8 | 13.7 |
| 6581 | Better Than This | 8 | completed | 5121.4 | 5147.8 | 26.4 |
| 6584 | Tracking Mistclaw | 8 | completed | 5149.0 | 5167.0 | 18.0 |
| 6598 | A Bad Snog | 9 | completed | 5168.4 | 5503.8 | 335.4 |
| 6887 | Out For Lunch | 9 | completed | 5505.6 | 5514.3 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 5516.3 | 5861.7 | 345.4 |
| 6891 | Bug Zapper | 9 | completed | 5862.3 | 5867.3 | 5.1 |
| 6892 | Pincer Business | 9 | completed | 5868.0 | 5870.5 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 5871.2 | 5877.6 | 6.3 |
| 6597 | Raving Ravenok | 9 | completed | 5879.7 | 5889.1 | 9.4 |
| 6890 | Lost In The Woods | 9 | completed | 5891.3 | 5900.1 | 8.8 |
| 6893 | Egg-Septional Coordination | 9 | completed | 5901.0 | 5925.0 | 24.0 |
| 7016 |  | 9 | completed | 5926.2 | 5927.1 | 0.9 |
| 5625 | Small Modifications | 9 | completed | 5928.4 | 6045.4 | 117.1 |
| 5626 | The Carnivorizor | 9 | completed | 6046.1 | 6087.9 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 6088.7 | 6096.0 | 7.3 |
| 5628 | Huge Success! | 9 | completed | 6096.6 | 6118.1 | 21.5 |
| 5692 | Terminite Containment | 9 | completed | 6119.3 | 6120.2 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 6120.8 | 6280.6 | 159.8 |
| 5758 | Mitey Infestation | 9 | completed | 6281.2 | 6416.0 | 134.8 |
| 5752 | Breaking Eggs | 9 | completed | 6416.6 | 6436.5 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 6437.3 | 6587.1 | 149.8 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 6588.6 | 6605.3 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 6606.1 | 6609.3 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 6609.9 | 6754.1 | 144.2 |
| 5694 | Fragments of the Past | 9 | completed | 6755.7 | 6786.9 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 6787.6 | 6794.4 | 6.9 |
| 5696 | Terminated! | 9 | completed | 6795.0 | 6804.2 | 9.1 |
| 3507 | Chua Troubles | 9 | completed | 6805.6 | 6806.7 | 1.2 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 6807.4 | 6808.0 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 6809.7 | 6811.0 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 6811.7 | 6923.2 | 111.5 |
| 5511 | Hostile Negotiations | 10 | completed | 6923.8 | 6929.5 | 5.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 6930.2 | 6931.1 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 6931.7 | 7125.9 | 194.2 |
| 5519 | Picking up the Pieces  | 10 | completed | 7126.6 | 7138.0 | 11.4 |
| 5513 | Challenge the Strongest | 10 | completed | 7138.9 | 7231.0 | 92.1 |
| 5514 | Innovative Methods | 10 | completed | 7231.7 | 7245.5 | 13.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 7246.1 | 7283.5 | 37.4 |
| 5632 | Cause and Defect | 10 | completed | 7284.8 | 7306.5 | 21.7 |
| 5688 | Zamm in a Jam | 10 | completed | 7307.4 | 7568.1 | 260.7 |
| 6914 | Security Protocol | 10 | completed | 7570.8 | 7707.6 | 136.8 |
| 6910 | The Datacube Tells All | 10 | completed | 7708.3 | 7825.9 | 117.7 |
| 6911 | Creepy Origins | 10 | completed | 7826.6 | 7834.1 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 7834.8 | 7854.4 | 19.6 |
| 6913 | Seeing is Believing | 10 | completed | 7855.0 | 7896.1 | 41.1 |
| 6916 | Ultrasonic Barriers | 10 | completed | 7898.0 | 7910.2 | 12.3 |
| 6915 | Antiquities Below the Soil | 10 | completed | 7911.1 | 7937.5 | 26.4 |
| 6917 | Power It Up | 10 | completed | 7938.1 | 7959.8 | 21.7 |
| 6918 | Unnatural Selection | 10 | completed | 7961.5 | 8227.2 | 265.7 |
| 6885 | Language of the Gods | 11 | completed | 8229.0 | 8240.9 | 11.9 |
| 6878 | Deciphering the Unknown | 11 | completed | 8241.9 | 8330.9 | 88.9 |
| 6879 | Blackout | 11 | completed | 8331.5 | 8370.0 | 38.5 |
| 6884 | Keep Them Separated | 11 | completed | 8370.6 | 8619.9 | 249.3 |
| 6880 | Fade from Black | 11 | completed | 8621.0 | 8656.2 | 35.2 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 8656.8 | 8701.2 | 44.4 |
| 6882 | Blinding Light | 11 | accepted | 8701.8 |  |  |
| 7047 | Mine Control | 11 | completed | 8731.4 | 8745.8 | 14.3 |
| 7031 | Augmentations for Analysis | 11 | completed | 8746.7 | 8754.7 | 8.0 |
| 5521 | Primal Air Energies | 11 | completed | 8756.0 | 8770.7 | 14.7 |
| 5520 | Demoralize Them | 11 | completed | 8771.3 | 8791.3 | 20.0 |
| 3509 | An Aurin Infestation | 11 | completed | 8792.4 | 8837.9 | 45.5 |
| 5633 | Into the Wild | 11 | completed | 8838.5 | 8845.4 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | accepted | 8846.1 |  |  |
| 3645 |  | 11 | accepted | 8937.3 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 8938.4 | 8967.0 | 28.6 |
| 6037 | Firewalker SOS | 12 | completed | 8968.3 | 8992.3 | 24.0 |
| 6045 | Hunting the Mercenary | 12 | completed | 8992.9 | 9003.4 | 10.4 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 9004.0 | 9083.2 | 79.2 |
| 6047 | The Root of Treachery | 12 | completed | 9084.0 | 9087.5 | 3.5 |
| 6052 | Up in Flames | 12 | completed | 9088.5 | 9105.8 | 17.3 |
| 5924 | A Shocking Solution | 12 | completed | 9106.5 | 9192.8 | 86.3 |
| 5881 | Conservation Efforts | 12 | completed | 9193.5 | 9205.9 | 12.4 |
| 5911 | Lost Mammodin | 12 | completed | 9206.5 | 9211.7 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 9212.4 | 9226.3 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 9227.0 | 9229.8 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 9230.5 | 9351.9 | 121.4 |
| 5922 | What Must Be Done | 12 | achieved | 9352.5 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 9369.3 | 9393.7 | 24.5 |
| 6648 | A Vigilant Defense | 12 | completed | 9394.7 | 9401.2 | 6.5 |
| 6649 | Into the Woods | 12 | completed | 9401.8 | 9411.9 | 10.1 |
| 6650 | Scientific Method | 12 | achieved | 9412.6 |  |  |
| 6654 | Blown Up with Darkfangs | 12 | completed | 9536.6 | 9546.9 | 10.3 |
| 6814 | Delayed Delivery | 12 | completed | 9547.5 | 9548.7 | 1.2 |
| 6806 | Quarantine Enforcement | 12 | completed | 9549.4 | 9714.6 | 165.3 |
| 6737 | An Act of Aggression | 12 | completed | 9715.8 | 9790.5 | 74.8 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 9791.2 | 9791.8 | 0.6 |
| 6612 | Sobering Up | 12 | accepted | 9792.5 |  |  |
| 8989 | Expedition: The Steady Traveler | 13 | completed | 9803.7 | 9806.1 | 2.4 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 9806.8 |  |  |
| 3622 | A Grave Threat | 13 | completed | 9811.0 | 9811.9 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 9812.5 | 9823.7 | 11.2 |
| 5925 | A Meeting in Darkness | 13 | achieved | 9824.3 |  |  |
| 3655 | Collecting Bones | 13 | completed | 9832.3 | 9852.5 | 20.2 |
| 3651 | Stick It to Them! | 13 | achieved | 9853.4 |  |  |
| 5916 | Emergency Support | 13 | completed | 10006.7 | 10008.6 | 1.9 |
| 5917 | Getting the Band Back Together | 13 | completed | 10009.3 | 10014.6 | 5.3 |
| 5972 | Find Lady Zin | 13 | completed | 10015.2 | 10015.8 | 0.6 |
| 5918 | Eldan Decryption | 13 | completed | 10016.5 | 10023.7 | 7.2 |
| 5919 | Hostile Acquisitions | 13 | completed | 10024.4 | 10034.7 | 10.3 |
| 5920 | Unlocking the Gate | 13 | achieved | 10035.4 |  |  |
| 5952 | Lost to the Tar Pits | 13 | completed | 10040.2 | 10040.8 | 0.6 |
| 5941 | No Good Deed... | 13 | completed | 10041.6 | 10042.2 | 0.6 |
| 5988 | Swallowed Supplies | 13 | achieved | 10043.1 |  |  |
| 5940 | Trespassers Will Be Violated | 13 | completed | 10314.3 | 10870.2 | 556.0 |
| 9129 | The Leg Bone of Shala-Boog | 13 | completed | 10871.5 | 10876.0 | 4.4 |
| 9092 | Stormseeker Tech-Tome | 13 | completed | 10876.6 | 10880.4 | 3.8 |
| 8785 | Undermining Operation | 14 | achieved | 10881.4 |  |  |
| 3751 | Citizen Concerns | 14 | completed | 10928.8 | 10972.8 | 43.9 |
| 5630 | Gruesome Secrets | 14 | completed | 10973.4 | 10974.9 | 1.5 |
| 3753 | The Truth Comes Out | 14 | achieved | 10975.5 |  |  |
| 5754 | Ashes to Ashes | 14 | completed | 10991.9 | 11011.5 | 19.5 |
| 9878 | Illium Awaits | 14 | completed | 11012.7 | 11015.6 | 2.9 |
| 9902 | Illium Tour: Travel and Trade | 14 | completed | 11016.3 | 11253.8 | 237.5 |
| 9903 | Illium Tour: Equipment and Education | 14 | completed | 11254.4 | 11421.6 | 167.2 |
| 9904 | Illium Tour: Seat of the Empire | 14 | achieved | 11422.3 |  |  |
| 9102 | Chromatic Magnificence | 14 | accepted | 11613.6 |  |  |
| 9455 | Venture into Auroria! | 14 | completed | 11615.6 | 11616.8 | 1.2 |
| 9159 | Housing of the Future | 14 | achieved | 11618.1 |  |  |
| 9143 | Warhammer of Ugreth Foe-Breaker | 14 | completed | 11631.1 | 11635.5 | 4.4 |
| 5973 | Top Tier Taste | 15 | completed | 11636.8 | 11927.3 | 290.5 |
| 5651 | Redsnout the Ravenous | 15 | completed | 11928.6 | 11956.2 | 27.6 |
| 5652 | Strangling Strangleweed | 15 | completed | 11956.8 | 11968.5 | 11.7 |
| 5551 | Re-Salvage Operation | 15 | completed | 11969.6 | 12028.2 | 58.6 |
| 5674 | The Evil Within | 15 | accepted | 12029.1 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5960 Skeech Incursion  | the objective didn't advance in three tries | kill [26047, 26049, 26620]; objective text: "Kill Skeech"; progress 0/1000 after 3 attempts (0 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| no_heal | 4 |  |  | no healing ability in the action set [27638, 20684, 20325, 20718, 30666] |  |
| objective_stuck | 1 | 10074 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [11492]; objective text: "Deactivate the $(creature=11492)"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 5922 What Must Be Done | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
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
- activations: 488
- amps_taken: 12
- bags_equipped: 1
- bags_full: 461
- cast_refused_0xA7: 12
- cast_refused_0xF: 37
- casts: 5650
- client_packets_received: 340709
- combat_log_entries: 17957
- creatures_avoided: 7
- csi_answered: 82
- deaths: 39
- doors: 65
- equipped_upgrades: 21
- events_not_started: 1
- fight_notes: 40
- fight_seconds: 6235
- fight_secs_died: 143
- fight_secs_futile: 546
- fight_secs_killed: 5426
- fight_secs_timeout: 120
- fights_died: 16
- fights_futile: 27
- fights_killed: 380
- fights_timeout: 2
- fights_unfinished: 45
- group_quests_skipped: 9
- heals_cast: 86
- holdouts_ended: 3
- holocrypt_wakes: 23
- items_discarded: 236
- items_sold: 64
- junk_deleted: 161
- kills: 380
- loot_granted: 814
- loot_offered: 822
- objective_attempts: 376
- path_missions_tried: 3
- purchases: 3
- quest_abilities_granted: 8
- quest_abilities_removed: 8
- quest_ability_casts: 35
- quests_completed: 186
- repairs: 7
- rest_heals: 155
- retreats: 17
- server_warnings_by_tag: {'Terrain': 1}
- shields_cast: 178
- spells_started: 26334
- teleports: 95
- time_combat_s: 6441
- time_dialog_s: 126
- time_housekeeping_s: 62
- time_loot_s: 321
- time_overhead_s: 1442
- time_pump_s: 12070
- time_recover_s: 1856
- time_side_s: 43
- time_stuck_s: 342
- time_travel_s: 475
- time_using_s: 1458
- training_room_entries: 1
- turn_in_room_made: 12
- vacuums: 375
- xp_kill: 33851
- xp_kill_events: 402
- xp_other: 456
- xp_quest: 65933
- xp_rest_bonus: 0
- zone_changes: 426
