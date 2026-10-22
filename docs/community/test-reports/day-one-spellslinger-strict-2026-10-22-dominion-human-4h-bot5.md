# Day one: spellslinger (Dominion), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `57a78aa2` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 10986.0 s (budget 14400 s) |
| Quests | 193 completed of 213 attempted |
| Deaths | 25 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.9 |
| 4 | 284.6 |
| 5 | 2216.9 |
| 6 | 3062.7 |
| 7 | 3551.9 |
| 8 | 3951.1 |
| 9 | 4418.1 |
| 10 | 5248.4 |
| 11 | 5745.4 |
| 12 | 6719.4 |
| 13 | 7999.2 |
| 14 | 9059.6 |
| 15 | 10985.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 9.6 | 85.0 | 75.4 |
| 5856 | Find Artemis Zin | 3 | completed | 85.5 | 217.6 | 132.1 |
| 5857 | Eldan Insecurity | 3 | completed | 218.1 | 242.2 | 24.0 |
| 5867 | Rerouting Power | 3 | completed | 242.8 | 246.9 | 4.2 |
| 5868 | Enter the Station | 3 | completed | 247.5 | 253.0 | 5.5 |
| 6789 | Introduction to the Caretaker | 3 | completed | 253.5 | 254.3 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 255.5 | 256.1 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 256.8 | 257.5 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 258.2 | 258.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 259.8 | 260.3 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 261.2 | 284.4 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 285.9 | 286.5 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 287.6 | 742.6 | 454.9 |
| 5860 | Automated Repairs | 4 | completed | 743.3 | 783.9 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 784.5 | 1106.0 | 321.5 |
| 5861 | Unlocking Knowledge | 4 | completed | 1106.6 | 1107.1 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 1107.7 | 1109.1 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 1109.7 | 1788.3 | 678.6 |
| 5865 | Lost in the Fog | 5 | completed | 1788.9 | 1824.3 | 35.4 |
| 5864 | Unwelcome Guests | 5 | completed | 1844.9 | 2215.2 | 370.2 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2236.7 | 2250.1 | 13.4 |
| 5866 | A Daring Escape | 5 | completed | 2252.1 | 2650.4 | 398.3 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2652.5 | 2663.7 | 11.2 |
| 6602 | First Impressions | 6 | completed | 2664.3 | 2665.0 | 0.6 |
| 6603 | Lightreach Mission | 6 | completed | 2665.6 | 3063.3 | 397.7 |
| 6607 | Heightened Security | 6 | completed | 2666.2 | 2799.6 | 133.4 |
| 6608 | Building Up the Mission | 6 | completed | 2800.4 | 3059.1 | 258.7 |
| 6609 | Mysteries from the Lake | 6 | completed | 3060.0 | 3062.7 | 2.7 |
| 6604 | Vigilance | 6 | completed | 3064.8 | 3074.0 | 9.1 |
| 6605 | Against All Odds | 6 | completed | 3074.6 | 3078.6 | 4.0 |
| 6606 | Recognition of Faith | 6 | completed | 3079.3 | 3082.5 | 3.3 |
| 10074 | Support Training: Healing | 6 | accepted | 3083.4 |  |  |
| 6785 | Boon of Hydris | 6 | completed | 3147.1 | 3151.5 | 4.5 |
| 6610 | Glitterfur Assistance | 6 | completed | 3152.7 | 3353.2 | 200.5 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 3355.3 | 3369.2 | 14.0 |
| 9453 | Venture into Deradune! | 6 | completed | 3370.4 | 3371.9 | 1.5 |
| 3165 | Bloodrush | 6 | completed | 3372.6 | 3500.7 | 128.1 |
| 3167 | Scent of Blood | 6 | completed | 3502.2 | 3541.0 | 38.8 |
| 3170 | Blood for Blood | 6 | completed | 3541.6 | 3550.7 | 9.1 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 3552.6 | 3559.0 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 3559.6 | 3560.2 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 3560.9 | 3562.7 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 3563.3 | 3566.2 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 3567.0 | 3569.2 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3570.9 | 3572.3 | 1.5 |
| 3295 | Survival of the Fittest | 6 | completed | 3573.6 | 3575.7 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 3576.5 | 3578.3 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 3579.1 | 3762.8 | 183.7 |
| 3297 | Eaten! | 7 | completed | 3763.4 | 3766.3 | 2.9 |
| 3316 | Blasphemous Moodies | 7 | completed | 3767.9 | 3768.8 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 3769.4 | 3918.4 | 149.0 |
| 3304 | Tamolo's Necromojo | 7 | completed | 3919.0 | 3937.2 | 18.2 |
| 5799 | The Staff and the Shaman | 7 | completed | 3938.1 | 3939.1 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 3940.1 | 3950.7 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 3951.9 | 3960.6 | 8.7 |
| 6334 | Surface-to-Air | 7 | completed | 3961.7 | 3965.4 | 3.7 |
| 6485 | Unstable Accelerite | 7 | completed | 3967.5 | 3972.9 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 3975.6 | 3992.3 | 16.8 |
| 6592 | Mouths To Feed  | 7 | completed | 3993.0 | 4072.0 | 79.0 |
| 6594 | Hearts To Grow | 7 | completed | 4072.8 | 4081.7 | 8.8 |
| 6779 | No Refunds | 7 | completed | 4082.8 | 4085.4 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 4086.0 | 4091.4 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 4093.9 | 4094.5 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 4095.1 | 4107.5 | 12.4 |
| 6588 | Fair Trade | 7 | completed | 4108.3 | 4111.1 | 2.8 |
| 6589 | Treacherous Territory | 7 | completed | 4112.2 | 4113.6 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 4114.2 | 4131.7 | 17.5 |
| 6591 | The Face of Justice | 7 | accepted | 4132.3 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 4146.1 | 4146.7 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 4147.4 | 4167.6 | 20.2 |
| 6582 | Dangerous Highlands | 8 | completed | 4168.4 | 4372.0 | 203.6 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 4372.8 | 4385.1 | 12.3 |
| 6581 | Better Than This | 8 | completed | 4385.7 | 4412.1 | 26.5 |
| 6599 | Shrine of the Masters | 8 | completed | 4413.4 | 4414.0 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 4415.2 | 4417.3 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 4418.9 | 4419.5 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 4420.2 | 4421.3 | 1.2 |
| 5606 | Soften Them Up | 8 | completed | 4422.0 | 4538.6 | 116.6 |
| 5607 | Capture the Mercenary | 8 | completed | 4539.2 | 4545.6 | 6.4 |
| 5608 | What's Mine is Mine | 8 | completed | 4547.2 | 4615.4 | 68.2 |
| 3163 | A Captive Audience | 8 | completed | 4617.1 | 4619.7 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 4620.4 | 4621.2 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 4622.0 | 4625.5 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 4626.1 | 4652.3 | 26.2 |
| 3507 | Chua Troubles | 9 | completed | 4654.0 | 4655.2 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 4655.8 | 4656.7 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 4657.3 | 4860.7 | 203.4 |
| 5758 | Mitey Infestation | 9 | completed | 4861.3 | 5046.1 | 184.7 |
| 5752 | Breaking Eggs | 9 | completed | 5046.7 | 5066.7 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 5067.3 | 5276.0 | 208.7 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 5277.5 | 5294.2 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 5295.0 | 5298.2 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 5298.9 | 5474.1 | 175.2 |
| 5694 | Fragments of the Past | 9 | completed | 5475.6 | 5506.9 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 5507.6 | 5514.5 | 6.9 |
| 5696 | Terminated! | 9 | completed | 5515.1 | 5524.3 | 9.2 |
| 5625 | Small Modifications | 9 | completed | 5525.7 | 5656.8 | 131.1 |
| 5626 | The Carnivorizor | 9 | completed | 5657.4 | 5699.3 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 5700.1 | 5707.5 | 7.3 |
| 5628 | Huge Success! | 9 | completed | 5708.1 | 5732.8 | 24.7 |
| 7016 |  | 9 | completed | 5734.0 | 5735.2 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 5736.5 | 5745.3 | 8.9 |
| 6887 | Out For Lunch | 9 | completed | 5746.1 | 5754.9 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 5756.9 | 6047.5 | 290.6 |
| 6891 | Bug Zapper | 9 | completed | 6048.1 | 6053.2 | 5.1 |
| 6892 | Pincer Business | 9 | completed | 6053.9 | 6056.4 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 6057.0 | 6063.4 | 6.3 |
| 6597 | Raving Ravenok | 9 | completed | 6065.6 | 6075.0 | 9.4 |
| 6598 | A Bad Snog | 9 | completed | 6077.2 | 6338.0 | 260.8 |
| 6893 | Egg-Septional Coordination | 9 | completed | 6340.3 | 6364.3 | 24.0 |
| 6908 | Exciting Discoveries | 10 | completed | 6365.3 | 6366.3 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 6366.9 | 6487.2 | 120.3 |
| 6911 | Creepy Origins | 10 | completed | 6487.8 | 6495.5 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 6496.1 | 6515.7 | 19.7 |
| 6913 | Seeing is Believing | 10 | completed | 6516.4 | 6559.5 | 43.1 |
| 6916 | Ultrasonic Barriers | 10 | completed | 6561.4 | 6573.7 | 12.4 |
| 6914 | Security Protocol | 10 | completed | 6574.4 | 6719.4 | 145.0 |
| 6915 | Antiquities Below the Soil | 10 | completed | 6720.4 | 6746.9 | 26.5 |
| 6917 | Power It Up | 10 | completed | 6747.5 | 6769.3 | 21.8 |
| 6918 | Unnatural Selection | 10 | completed | 6771.0 | 7046.4 | 275.4 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 7047.7 | 7048.3 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 7050.8 | 7052.1 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 7052.8 | 7163.5 | 110.8 |
| 5511 | Hostile Negotiations | 10 | completed | 7164.2 | 7169.9 | 5.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 7170.7 | 7171.5 | 0.9 |
| 5517 | Autarka's Response | 10 | completed | 7172.2 | 7374.6 | 202.4 |
| 5519 | Picking up the Pieces  | 10 | completed | 7375.2 | 7386.7 | 11.5 |
| 5513 | Challenge the Strongest | 10 | completed | 7387.7 | 7472.0 | 84.4 |
| 5514 | Innovative Methods | 10 | completed | 7472.7 | 7486.6 | 13.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 7487.2 | 7533.8 | 46.6 |
| 5632 | Cause and Defect | 10 | completed | 7534.9 | 7556.8 | 21.9 |
| 5688 | Zamm in a Jam | 10 | completed | 7557.7 | 7780.3 | 222.6 |
| 3509 | An Aurin Infestation | 11 | completed | 7781.0 | 7842.8 | 61.8 |
| 5633 | Into the Wild | 11 | completed | 7843.4 | 7850.3 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | accepted | 7851.0 |  |  |
| 3645 |  | 11 | accepted | 7930.4 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 7931.5 | 7962.3 | 30.8 |
| 5521 | Primal Air Energies | 11 | completed | 7963.7 | 7978.5 | 14.8 |
| 5520 | Demoralize Them | 11 | completed | 7979.1 | 7999.2 | 20.1 |
| 7047 | Mine Control | 11 | completed | 8000.6 | 8015.0 | 14.4 |
| 7031 | Augmentations for Analysis | 11 | completed | 8015.9 | 8024.0 | 8.0 |
| 6885 | Language of the Gods | 11 | completed | 8024.9 | 8036.9 | 12.0 |
| 6878 | Deciphering the Unknown | 11 | completed | 8038.1 | 8041.5 | 3.4 |
| 6879 | Blackout | 11 | completed | 8042.1 | 8080.8 | 38.6 |
| 6884 | Keep Them Separated | 11 | completed | 8081.4 | 8288.3 | 206.9 |
| 6880 | Fade from Black | 11 | completed | 8289.3 | 8325.1 | 35.8 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 8325.8 | 8369.8 | 44.0 |
| 6882 | Blinding Light | 11 | accepted | 8370.5 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 8401.4 | 8424.8 | 23.4 |
| 6648 | A Vigilant Defense | 12 | completed | 8425.8 | 8432.4 | 6.5 |
| 6649 | Into the Woods | 12 | completed | 8433.0 | 8443.2 | 10.2 |
| 6650 | Scientific Method | 12 | completed | 8443.9 | 8572.6 | 128.7 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 8573.8 | 8584.2 | 10.3 |
| 6814 | Delayed Delivery | 12 | completed | 8584.8 | 8586.0 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 8586.7 | 8628.5 | 41.8 |
| 6652 | Planned Fallout | 12 | completed | 8629.2 | 8665.8 | 36.6 |
| 6806 | Quarantine Enforcement | 12 | completed | 8666.5 | 8782.5 | 116.0 |
| 6653 | The Antidote | 12 | completed | 8783.1 | 8803.0 | 19.8 |
| 6737 | An Act of Aggression | 12 | completed | 8804.4 | 8918.7 | 114.4 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 8919.4 | 8920.1 | 0.7 |
| 6612 | Sobering Up | 12 | completed | 8920.7 | 8931.9 | 11.2 |
| 6615 | Ravenok Menace | 12 | completed | 8932.5 | 9060.7 | 128.2 |
| 6613 | Locating the Crash Site | 12 | completed | 9061.4 | 9075.5 | 14.1 |
| 6617 | Identifying the Deceased | 12 | completed | 9076.2 | 9103.9 | 27.6 |
| 6644 | Copperworth Village | 12 | completed | 9104.5 | 9116.3 | 11.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 9116.9 | 9173.4 | 56.5 |
| 6734 | Knock Knock | 12 | achieved | 9174.1 |  |  |
| 6616 | Scaring the Scavengers | 12 | completed | 9193.0 | 9205.6 | 12.5 |
| 6037 | Firewalker SOS | 12 | completed | 9206.9 | 9231.5 | 24.7 |
| 6045 | Hunting the Mercenary | 12 | completed | 9232.2 | 9242.9 | 10.7 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 9243.6 | 9324.6 | 81.0 |
| 6047 | The Root of Treachery | 12 | achieved | 9325.4 |  |  |
| 6052 | Up in Flames | 12 | achieved | 9330.2 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 9348.3 | 9463.1 | 114.8 |
| 5881 | Conservation Efforts | 12 | completed | 9463.7 | 9475.5 | 11.8 |
| 5911 | Lost Mammodin | 12 | completed | 9476.2 | 9481.6 | 5.4 |
| 5914 | Delivering the Bad News | 12 | completed | 9482.3 | 9496.3 | 14.0 |
| 5915 | Poacher Hunt | 12 | completed | 9497.0 | 9499.9 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 9500.6 | 9637.2 | 136.6 |
| 5922 | What Must Be Done | 12 | achieved | 9637.8 |  |  |
| 3622 | A Grave Threat | 13 | completed | 9655.7 | 9656.5 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 9657.2 | 9668.4 | 11.2 |
| 5925 | A Meeting in Darkness | 13 | achieved | 9669.1 |  |  |
| 3655 | Collecting Bones | 13 | completed | 9677.1 | 9697.4 | 20.3 |
| 3651 | Stick It to Them! | 13 | achieved | 9698.3 |  |  |
| 5916 | Emergency Support | 13 | completed | 9924.5 | 9926.4 | 1.9 |
| 5917 | Getting the Band Back Together | 13 | completed | 9927.1 | 9932.6 | 5.5 |
| 5972 | Find Lady Zin | 13 | completed | 9933.3 | 9933.9 | 0.6 |
| 5918 | Eldan Decryption | 13 | completed | 9934.6 | 9941.9 | 7.3 |
| 5919 | Hostile Acquisitions | 13 | completed | 9942.6 | 9953.0 | 10.3 |
| 5920 | Unlocking the Gate | 13 | achieved | 9953.7 |  |  |
| 5952 | Lost to the Tar Pits | 13 | completed | 9958.6 | 9959.2 | 0.6 |
| 5941 | No Good Deed... | 13 | completed | 9960.0 | 9960.7 | 0.6 |
| 5988 | Swallowed Supplies | 13 | achieved | 9961.7 |  |  |
| 5940 | Trespassers Will Be Violated | 13 | completed | 10216.5 | 10581.3 | 364.7 |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 10582.3 | 10584.2 | 1.9 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 10584.9 |  |  |
| 9129 | The Leg Bone of Shala-Boog | 13 | completed | 10589.7 | 10594.1 | 4.4 |
| 9092 | Stormseeker Tech-Tome | 13 | completed | 10594.8 | 10598.6 | 3.8 |
| 8785 | Undermining Operation | 14 | achieved | 10599.9 |  |  |
| 3751 | Citizen Concerns | 14 | completed | 10647.0 | 10683.7 | 36.7 |
| 5630 | Gruesome Secrets | 14 | completed | 10684.3 | 10685.8 | 1.5 |
| 3753 | The Truth Comes Out | 14 | achieved | 10686.5 |  |  |
| 5754 | Ashes to Ashes | 14 | completed | 10702.9 | 10722.5 | 19.6 |
| 9878 | Illium Awaits | 14 | completed | 10723.8 | 10726.7 | 2.9 |
| 9902 | Illium Tour: Travel and Trade | 14 | completed | 10727.4 | 10730.8 | 3.4 |
| 9903 | Illium Tour: Equipment and Education | 14 | completed | 10731.5 | 10735.0 | 3.5 |
| 9904 | Illium Tour: Seat of the Empire | 14 | achieved | 10735.7 |  |  |
| 9102 | Chromatic Magnificence | 14 | accepted | 10740.1 |  |  |
| 9455 | Venture into Auroria! | 14 | completed | 10742.2 | 10743.4 | 1.2 |
| 9159 | Housing of the Future | 14 | achieved | 10744.7 |  |  |
| 9143 | Warhammer of Ugreth Foe-Breaker | 14 | completed | 10757.7 | 10762.2 | 4.5 |
| 5973 | Top Tier Taste | 15 | achieved | 10763.5 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| teleport_failed | 3 | 10074  | a GM teleport was refused | stepping onto teleporter 71122 gave no ServerChangeWorld | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 10074 Support Training: Healing | the objective didn't advance in three tries | {:training_room, 4822}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [11492]; objective text: "Deactivate the $(creature=11492)"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 6734 Knock Knock | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6047 The Root of Treachery | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6052 Up in Flames | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5922 What Must Be Done | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5925 A Meeting in Darkness | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 3651 Stick It to Them! | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5920 Unlocking the Gate | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5988 Swallowed Supplies | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 2 slots, 0 free after making room |  |
| turn_in_refused | 1 | 8785 Undermining Operation | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 3753 The Truth Comes Out | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 9904 Illium Tour: Seat of the Empire | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 9102 Chromatic Magnificence | the objective didn't advance in three tries | activate [53449]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 9159 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |

## Counters

- action_set_dead_retry: 2
- action_set_in_combat: 2
- action_set_updates: 10
- activations: 490
- amps_taken: 12
- bags_equipped: 1
- bags_full: 474
- cast_refused_0xA7: 13
- cast_refused_0xF: 38
- casts: 5396
- client_packets_received: 331059
- combat_log_entries: 17509
- creatures_avoided: 4
- csi_answered: 85
- deaths: 25
- doors: 58
- equipped_upgrades: 22
- events_not_started: 1
- fight_notes: 24
- fight_seconds: 5940
- fight_secs_died: 94
- fight_secs_futile: 313
- fight_secs_killed: 5473
- fight_secs_timeout: 60
- fights_died: 10
- fights_futile: 13
- fights_killed: 398
- fights_timeout: 1
- fights_unfinished: 24
- group_quests_skipped: 9
- heals_cast: 45
- holdouts_ended: 3
- holocrypt_wakes: 19
- items_discarded: 238
- items_sold: 59
- junk_deleted: 180
- kills: 398
- loot_granted: 806
- loot_offered: 810
- objective_attempts: 394
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 8
- quest_ability_casts: 57
- quests_completed: 193
- repairs: 5
- rest_heals: 153
- retreats: 12
- server_warnings_by_tag: {'Ability': 4, 'Instance': 3, 'Terrain': 1}
- shields_cast: 155
- spells_started: 25988
- teleports: 87
- time_combat_s: 6164
- time_dialog_s: 132
- time_housekeeping_s: 63
- time_loot_s: 334
- time_overhead_s: 667
- time_pump_s: 10818
- time_recover_s: 1688
- time_side_s: 57
- time_stuck_s: 82
- time_travel_s: 457
- time_using_s: 1423
- turn_in_room_made: 15
- vacuums: 387
- xp_kill: 32288
- xp_kill_events: 418
- xp_other: 456
- xp_quest: 68197
- xp_rest_bonus: 0
- zone_changes: 416
