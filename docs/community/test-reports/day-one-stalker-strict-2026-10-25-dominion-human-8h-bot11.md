# Day one: stalker (Dominion), strict mode, 2026-10-25

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `faa6bcee` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 21073.9 s (budget 28800 s) |
| Quests | 193 completed of 199 attempted |
| Deaths | 8 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 9.0 |
| 4 | 895.9 |
| 5 | 2306.0 |
| 6 | 3630.8 |
| 7 | 4631.4 |
| 8 | 5612.5 |
| 9 | 7371.6 |
| 10 | 9230.9 |
| 11 | 10473.6 |
| 12 | 12958.1 |
| 13 | 16082.5 |
| 14 | 18549.9 |
| 15 | 21073.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 13.2 | 151.4 | 138.3 |
| 5856 | Find Artemis Zin | 3 | completed | 152.0 | 302.0 | 150.0 |
| 5857 | Eldan Insecurity | 3 | completed | 302.6 | 406.8 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 407.4 | 547.9 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 548.5 | 605.6 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 606.2 | 607.6 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 608.8 | 639.6 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 665.7 | 690.7 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 726.8 | 727.4 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 774.9 | 775.5 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 793.0 | 895.8 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 897.3 | 897.8 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 899.1 | 1169.9 | 270.7 |
| 5860 | Automated Repairs | 4 | completed | 1170.6 | 1321.3 | 150.7 |
| 5959 | The Key to Power | 4 | completed | 1321.9 | 1663.2 | 341.3 |
| 5861 | Unlocking Knowledge | 4 | completed | 1663.9 | 1664.7 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1665.3 | 1667.0 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1668.0 | 1878.1 | 210.0 |
| 5865 | Lost in the Fog | 5 | accepted | 1879.3 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 2080.4 | 2287.9 | 207.6 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2305.5 | 2306.0 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3015.0 | 3120.8 | 105.8 |
| 6602 | First Impressions | 6 | completed | 3129.0 | 3148.2 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3148.9 | 3641.1 | 492.2 |
| 6607 | Heightened Security | 6 | completed | 3163.5 | 3308.0 | 144.4 |
| 6608 | Building Up the Mission | 6 | completed | 3320.2 | 3572.0 | 251.7 |
| 6609 | Mysteries from the Lake | 6 | completed | 3584.5 | 3630.8 | 46.3 |
| 6604 | Vigilance | 6 | completed | 3641.7 | 3730.0 | 88.3 |
| 6605 | Against All Odds | 6 | completed | 3730.6 | 3840.8 | 110.2 |
| 6606 | Recognition of Faith | 6 | completed | 3855.5 | 3966.3 | 110.8 |
| 10069 | Support Training: Tanking | 6 | completed | 4012.1 | 4042.2 | 30.1 |
| 6785 | Boon of Hydris | 6 | completed | 4069.1 | 4091.1 | 22.0 |
| 6610 | Glitterfur Assistance | 6 | completed | 4092.5 | 4258.6 | 166.1 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 4277.8 | 4338.6 | 60.8 |
| 9453 | Venture into Deradune! | 6 | completed | 4339.9 | 4341.7 | 1.8 |
| 3165 | Bloodrush | 6 | completed | 4342.3 | 4498.1 | 155.8 |
| 3167 | Scent of Blood | 6 | completed | 4520.5 | 4631.4 | 110.9 |
| 3170 | Blood for Blood | 6 | completed | 4632.2 | 4667.9 | 35.7 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4694.5 | 4752.7 | 58.1 |
| 3395 | A Skull Without a Home | 6 | completed | 4756.8 | 4764.8 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 4765.5 | 4770.7 | 5.2 |
| 5796 | Enhanced Interrogation | 6 | completed | 4777.9 | 4785.9 | 8.0 |
| 5600 | The Watchers of Deradune | 6 | completed | 4801.5 | 4826.6 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4845.6 | 4848.2 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 4871.5 | 4903.1 | 31.6 |
| 5420 | Fights of Passage | 6 | completed | 4933.4 | 4936.2 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 4954.6 | 5133.3 | 178.7 |
| 3297 | Eaten! | 7 | completed | 5140.1 | 5214.3 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 5240.1 | 5282.5 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 5283.1 | 5499.2 | 216.1 |
| 3304 | Tamolo's Necromojo | 7 | completed | 5499.8 | 5612.3 | 112.5 |
| 5799 | The Staff and the Shaman | 7 | completed | 5613.1 | 5655.8 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 5700.4 | 5765.0 | 64.6 |
| 3179 | Totem Raider | 7 | completed | 5774.1 | 5820.4 | 46.3 |
| 6334 | Surface-to-Air | 7 | completed | 5877.9 | 5930.5 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 6004.6 | 6074.9 | 70.3 |
| 6593 | Spirits To Tend | 7 | completed | 6111.3 | 6164.0 | 52.7 |
| 6592 | Mouths To Feed  | 7 | completed | 6169.6 | 6313.9 | 144.3 |
| 6594 | Hearts To Grow | 7 | completed | 6327.8 | 6360.7 | 32.8 |
| 6779 | No Refunds | 7 | completed | 6395.6 | 6410.0 | 14.4 |
| 6601 | Veggie Launcher | 7 | completed | 6410.7 | 6456.3 | 45.6 |
| 6807 | Before the Storm | 7 | completed | 6507.2 | 6519.5 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 6520.2 | 6613.0 | 92.8 |
| 6588 | Fair Trade | 7 | completed | 6613.8 | 6787.0 | 173.2 |
| 6589 | Treacherous Territory | 7 | completed | 6842.7 | 6844.7 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6845.4 | 6944.3 | 98.9 |
| 6591 | The Face of Justice | 7 | completed | 6945.0 | 6960.0 | 15.1 |
| 6600 | The Weight of Victory | 7 | completed | 6984.1 | 6984.8 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 7001.2 | 7081.8 | 80.6 |
| 6582 | Dangerous Highlands | 8 | completed | 7082.6 | 7371.4 | 288.8 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 7373.1 | 7446.0 | 72.9 |
| 6581 | Better Than This | 8 | completed | 7448.1 | 7525.2 | 77.1 |
| 6599 | Shrine of the Masters | 8 | completed | 7557.1 | 7557.6 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 7558.9 | 7680.8 | 121.9 |
| 6577 | Unfortunate Force | 8 | accepted | 7681.5 |  |  |
| 6576 | The Storm's Power | 8 | completed | 7682.2 | 7871.1 | 188.9 |
| 6580 | More than Clay Jars | 8 | completed | 7873.4 | 7988.0 | 114.6 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 7990.2 | 8130.5 | 140.3 |
| 5501 | Dark Moodie Magic | 8 | completed | 8131.7 | 8139.5 | 7.8 |
| 3369 | Clanlord Makaza | 8 | completed | 8150.6 | 8168.8 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 8169.4 | 8232.8 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 8233.4 | 8388.4 | 155.0 |
| 5607 | Capture the Mercenary | 8 | completed | 8389.1 | 8438.7 | 49.6 |
| 5608 | What's Mine is Mine | 8 | completed | 8464.7 | 8552.3 | 87.6 |
| 3163 | A Captive Audience | 8 | completed | 8578.4 | 8583.5 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 8584.1 | 8595.4 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 8606.6 | 8610.4 | 3.8 |
| 3160 | Cornered Prey | 8 | completed | 8611.0 | 8680.9 | 69.9 |
| 3507 | Chua Troubles | 9 | completed | 8715.9 | 8717.1 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 8720.4 | 8748.5 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 8749.1 | 9059.9 | 310.8 |
| 5758 | Mitey Infestation | 9 | completed | 9061.3 | 9274.9 | 213.5 |
| 5752 | Breaking Eggs | 9 | completed | 9277.4 | 9354.3 | 76.9 |
| 5751 | Venom Sacs | 9 | completed | 9354.9 | 9568.8 | 213.9 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 9583.7 | 9639.6 | 55.8 |
| 5693 | Into the Lab Below | 9 | completed | 9665.3 | 9719.0 | 53.7 |
| 5698 | Terminite Tissue Trial | 9 | completed | 9719.8 | 9892.8 | 173.0 |
| 5694 | Fragments of the Past | 9 | completed | 9919.3 | 9991.9 | 72.6 |
| 5695 | Powering the Fail-Safe | 9 | completed | 9992.6 | 10079.0 | 86.4 |
| 5696 | Terminated! | 9 | completed | 10079.7 | 10150.6 | 70.9 |
| 5625 | Small Modifications | 9 | completed | 10152.2 | 10392.2 | 240.1 |
| 5626 | The Carnivorizor | 9 | completed | 10392.9 | 10438.2 | 45.3 |
| 5627 | Rogue Razortails | 9 | completed | 10439.0 | 10473.6 | 34.6 |
| 5628 | Huge Success! | 9 | completed | 10474.4 | 10553.4 | 79.0 |
| 7016 |  | 9 | completed | 10610.6 | 10647.1 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 10648.3 | 10726.3 | 78.0 |
| 6887 | Out For Lunch | 9 | completed | 10727.0 | 10778.4 | 51.4 |
| 6888 | Kill Them All... for Science | 9 | completed | 10787.8 | 11179.0 | 391.2 |
| 6891 | Bug Zapper | 9 | completed | 11179.6 | 11199.8 | 20.2 |
| 6892 | Pincer Business | 9 | completed | 11200.6 | 11223.8 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 11224.5 | 11325.6 | 101.1 |
| 6597 | Raving Ravenok | 9 | completed | 11338.7 | 11421.4 | 82.7 |
| 6598 | A Bad Snog | 9 | completed | 11441.8 | 11906.6 | 464.8 |
| 6893 | Egg-Septional Coordination | 9 | completed | 11949.2 | 12018.9 | 69.8 |
| 6908 | Exciting Discoveries | 10 | completed | 12049.2 | 12095.8 | 46.6 |
| 6910 | The Datacube Tells All | 10 | completed | 12096.5 | 12255.3 | 158.8 |
| 6911 | Creepy Origins | 10 | completed | 12256.0 | 12340.4 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 12341.1 | 12470.5 | 129.4 |
| 6913 | Seeing is Believing | 10 | completed | 12471.1 | 12672.9 | 201.8 |
| 6916 | Ultrasonic Barriers | 10 | completed | 12678.7 | 12829.7 | 151.0 |
| 6914 | Security Protocol | 10 | completed | 12830.3 | 12973.6 | 143.2 |
| 6915 | Antiquities Below the Soil | 10 | completed | 12975.7 | 13131.3 | 155.7 |
| 6917 | Power It Up | 10 | completed | 13132.3 | 13228.2 | 96.0 |
| 6918 | Unnatural Selection | 10 | completed | 13286.5 | 13656.5 | 370.0 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 13657.8 | 13658.4 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 13673.8 | 13675.7 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 13676.4 | 13969.9 | 293.5 |
| 5511 | Hostile Negotiations | 10 | completed | 13970.6 | 14045.4 | 74.8 |
| 5512 | Rescue the Emissaries | 10 | completed | 14046.3 | 14065.7 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 14066.4 | 14243.8 | 177.3 |
| 5519 | Picking up the Pieces  | 10 | completed | 14244.5 | 14346.6 | 102.2 |
| 5513 | Challenge the Strongest | 10 | completed | 14365.6 | 14554.1 | 188.5 |
| 5514 | Innovative Methods | 10 | completed | 14555.5 | 14686.7 | 131.2 |
| 5515 | Secrets of the Falkrin | 10 | completed | 14687.9 | 14791.9 | 104.0 |
| 5632 | Cause and Defect | 10 | completed | 14821.7 | 14974.4 | 152.7 |
| 5688 | Zamm in a Jam | 10 | completed | 14998.8 | 15483.2 | 484.5 |
| 3509 | An Aurin Infestation | 11 | completed | 15486.1 | 15576.7 | 90.6 |
| 5633 | Into the Wild | 11 | completed | 15577.5 | 15637.9 | 60.4 |
| 5634 | Wildwood Terraformer | 11 | accepted | 15638.6 |  |  |
| 3645 |  | 11 | accepted | 15816.5 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 15870.3 | 15921.5 | 51.2 |
| 5521 | Primal Air Energies | 11 | completed | 15974.6 | 16082.5 | 107.9 |
| 5520 | Demoralize Them | 11 | completed | 16083.9 | 16244.3 | 160.4 |
| 6878 | Deciphering the Unknown | 11 | accepted | 16245.5 |  |  |
| 6885 | Language of the Gods | 11 | completed | 16381.7 | 16547.4 | 165.7 |
| 7031 | Augmentations for Analysis | 11 | completed | 16560.6 | 16608.6 | 48.0 |
| 7047 | Mine Control | 11 | completed | 16627.8 | 16653.7 | 25.9 |
| 6656 | Baiting the Giant | 12 | completed | 16669.1 | 16724.4 | 55.3 |
| 6648 | A Vigilant Defense | 12 | completed | 16752.4 | 16772.0 | 19.7 |
| 6649 | Into the Woods | 12 | completed | 16772.7 | 16843.5 | 70.9 |
| 6650 | Scientific Method | 12 | completed | 16844.2 | 17056.3 | 212.1 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 17081.1 | 17118.4 | 37.4 |
| 6814 | Delayed Delivery | 12 | completed | 17119.1 | 17120.3 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 17121.6 | 17204.4 | 82.8 |
| 6652 | Planned Fallout | 12 | completed | 17205.1 | 17318.5 | 113.3 |
| 6806 | Quarantine Enforcement | 12 | completed | 17319.1 | 17513.9 | 194.8 |
| 6653 | The Antidote | 12 | completed | 17514.5 | 17652.4 | 137.9 |
| 6737 | An Act of Aggression | 12 | completed | 17693.8 | 17799.4 | 105.6 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 17800.1 | 17815.1 | 15.1 |
| 6612 | Sobering Up | 12 | completed | 17815.8 | 17896.1 | 80.3 |
| 6615 | Ravenok Menace | 12 | completed | 17896.7 | 18093.4 | 196.7 |
| 6613 | Locating the Crash Site | 12 | completed | 18094.3 | 18209.7 | 115.4 |
| 6617 | Identifying the Deceased | 12 | completed | 18210.3 | 18368.8 | 158.5 |
| 6644 | Copperworth Village | 12 | completed | 18369.5 | 18444.2 | 74.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 18444.9 | 18535.9 | 91.0 |
| 6734 | Knock Knock | 12 | completed | 18536.6 | 18551.0 | 14.3 |
| 6632 | Tall Tales | 12 | completed | 18551.9 | 18608.3 | 56.4 |
| 6636 | Ikthian Insights | 12 | completed | 18609.0 | 18690.6 | 81.6 |
| 6634 | Unidentified Flying Object | 12 | completed | 18691.4 | 18787.9 | 96.6 |
| 6635 | Dead End | 12 | completed | 18795.8 | 19026.6 | 230.8 |
| 6616 | Scaring the Scavengers | 12 | completed | 19080.6 | 19177.7 | 97.1 |
| 6037 | Firewalker SOS | 12 | completed | 19179.0 | 19212.2 | 33.2 |
| 6045 | Hunting the Mercenary | 12 | completed | 19212.9 | 19321.2 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 19321.9 | 19415.3 | 93.4 |
| 6047 | The Root of Treachery | 12 | completed | 19441.1 | 19528.0 | 86.9 |
| 6052 | Up in Flames | 12 | completed | 19568.9 | 19598.4 | 29.5 |
| 5924 | A Shocking Solution | 12 | completed | 19602.0 | 19721.0 | 119.0 |
| 5881 | Conservation Efforts | 12 | completed | 19722.9 | 19794.1 | 71.2 |
| 5911 | Lost Mammodin | 12 | completed | 19794.8 | 19830.0 | 35.2 |
| 5914 | Delivering the Bad News | 12 | completed | 19830.7 | 19946.2 | 115.5 |
| 5915 | Poacher Hunt | 12 | completed | 19946.9 | 19949.8 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 19950.5 | 20129.8 | 179.3 |
| 5922 | What Must Be Done | 12 | completed | 20130.6 | 20141.4 | 10.8 |
| 3622 | A Grave Threat | 13 | completed | 20185.6 | 20205.6 | 20.0 |
| 5883 | Honor the Dead | 13 | completed | 20206.4 | 20239.4 | 33.0 |
| 5925 | A Meeting in Darkness | 13 | accepted | 20240.1 |  |  |
| 3655 | Collecting Bones | 13 | completed | 20276.3 | 20377.1 | 100.8 |
| 3651 | Stick It to Them! | 13 | completed | 20388.0 | 20550.2 | 162.2 |
| 5916 | Emergency Support | 13 | completed | 20573.3 | 20595.0 | 21.6 |
| 5917 | Getting the Band Back Together | 13 | completed | 20595.7 | 20686.1 | 90.4 |
| 5972 | Find Lady Zin | 13 | completed | 20705.8 | 20714.9 | 9.0 |
| 5918 | Eldan Decryption | 13 | completed | 20715.5 | 20726.8 | 11.3 |
| 5919 | Hostile Acquisitions | 13 | completed | 20727.5 | 20762.8 | 35.3 |
| 5920 | Unlocking the Gate | 13 | completed | 20763.6 | 20822.4 | 58.8 |
| 6033 | Meet Me Inside | 13 | completed | 20823.4 | 20844.7 | 21.4 |
| 5958 | Ticket to Ride | 13 | completed | 20845.4 | 20846.2 | 0.7 |
| 5993 | Fragmented Memory | 13 | completed | 20846.9 | 20970.7 | 123.9 |
| 5992 | Security Sync | 13 | completed | 20971.4 | 21051.0 | 79.6 |
| 5905 | Organic Dismemberment | 13 | completed | 21051.7 | 21073.1 | 21.4 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 1/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [11492]; objective text: "Deactivate the $(creature=11492)"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 5925 A Meeting in Darkness | the objective didn't advance in three tries | {:zone, 1369}; objective text: "Find Witchwake Cavern"; progress 0/1 after 3 attempts (1 s last) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 2
- action_set_updates: 9
- activations: 455
- amps_taken: 11
- bags_equipped: 2
- bags_full: 53
- cast_refused_0x35: 346
- cast_refused_0xB6: 172
- cast_refused_0xD: 40
- cast_refused_0xF: 8
- casts: 4610
- client_packets_received: 293083
- combat_log_entries: 14106
- csi_answered: 68
- deaths: 8
- doors: 36
- equipped_upgrades: 23
- events_finished: 1
- events_joined: 1
- fight_notes: 10
- fight_seconds: 2972
- fight_secs_died: 4
- fight_secs_futile: 101
- fight_secs_goal: 12
- fight_secs_killed: 2855
- fights_died: 1
- fights_futile: 9
- fights_goal: 2
- fights_killed: 395
- fights_unfinished: 12
- group_quests_skipped: 9
- holdouts_ended: 5
- holocrypt_wakes: 6
- items_discarded: 266
- items_sold: 82
- junk_deleted: 198
- kills: 395
- loot_granted: 822
- loot_offered: 824
- metres_straight: 139481.09752909513
- metres_walked: 139480.09752908326
- objective_attempts: 359
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 1
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 28
- quests_completed: 193
- repairs: 3
- retreats: 4
- server_warnings_by_tag: {'Ability': 3, 'Terrain': 1, 'ZoneChange': 41, 'ZoneMap': 1}
- spells_started: 13623
- teleports: 61
- time_combat_s: 3190
- time_dialog_s: 141
- time_housekeeping_s: 73
- time_loot_s: 326
- time_overhead_s: 619
- time_pump_s: 20738
- time_recover_s: 669
- time_side_s: 136
- time_stuck_s: 94
- time_travel_s: 14683
- time_using_s: 1236
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 388
- xp_kill: 26403
- xp_kill_events: 418
- xp_other: 456
- xp_quest: 73239
- xp_rest_bonus: 0
- zone_changes: 396
