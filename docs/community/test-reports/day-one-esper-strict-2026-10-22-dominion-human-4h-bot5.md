# Day one: esper (Dominion), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `57a78aa2` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 11061.6 s (budget 14400 s) |
| Quests | 187 completed of 201 attempted |
| Deaths | 24 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.0 |
| 4 | 279.1 |
| 5 | 1728.4 |
| 6 | 2506.6 |
| 7 | 2972.6 |
| 8 | 3353.6 |
| 9 | 3856.7 |
| 10 | 4655.3 |
| 11 | 5126.6 |
| 12 | 6046.1 |
| 13 | 7482.7 |
| 14 | 9071.0 |
| 15 | 11061.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 10.6 | 90.1 | 79.5 |
| 5856 | Find Artemis Zin | 3 | completed | 90.7 | 211.9 | 121.3 |
| 5857 | Eldan Insecurity | 3 | completed | 212.5 | 236.6 | 24.1 |
| 5867 | Rerouting Power | 3 | completed | 237.2 | 241.5 | 4.4 |
| 5868 | Enter the Station | 3 | completed | 242.1 | 247.5 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 248.1 | 248.8 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 250.0 | 250.7 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 251.4 | 252.0 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 252.8 | 253.3 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 254.3 | 254.9 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 255.7 | 279.0 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 280.4 | 281.0 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 282.2 | 588.9 | 306.7 |
| 5860 | Automated Repairs | 4 | completed | 589.6 | 630.2 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 630.8 | 958.4 | 327.6 |
| 5861 | Unlocking Knowledge | 4 | completed | 958.9 | 959.5 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 960.0 | 961.5 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 962.0 | 1395.6 | 433.6 |
| 5865 | Lost in the Fog | 5 | completed | 1396.2 | 1433.1 | 36.9 |
| 5864 | Unwelcome Guests | 5 | completed | 1434.7 | 1728.4 | 293.7 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1729.2 | 1729.7 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1731.6 | 2082.2 | 350.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2084.0 | 2095.2 | 11.1 |
| 6602 | First Impressions | 6 | completed | 2095.8 | 2096.4 | 0.6 |
| 6603 | Lightreach Mission | 6 | completed | 2097.0 | 2507.3 | 410.3 |
| 6607 | Heightened Security | 6 | completed | 2097.7 | 2230.2 | 132.6 |
| 6608 | Building Up the Mission | 6 | completed | 2231.8 | 2503.1 | 271.3 |
| 6609 | Mysteries from the Lake | 6 | completed | 2504.0 | 2506.6 | 2.7 |
| 6604 | Vigilance | 6 | completed | 2508.9 | 2518.0 | 9.1 |
| 6605 | Against All Odds | 6 | completed | 2518.6 | 2522.6 | 4.0 |
| 6606 | Recognition of Faith | 6 | completed | 2523.3 | 2526.6 | 3.3 |
| 10074 | Support Training: Healing | 6 | accepted | 2528.8 |  |  |
| 6785 | Boon of Hydris | 6 | completed | 2592.4 | 2596.9 | 4.5 |
| 6610 | Glitterfur Assistance | 6 | completed | 2598.1 | 2772.0 | 173.9 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2774.0 | 2788.0 | 14.0 |
| 9453 | Venture into Deradune! | 6 | completed | 2789.2 | 2790.6 | 1.5 |
| 3165 | Bloodrush | 6 | completed | 2791.2 | 2926.1 | 134.9 |
| 3167 | Scent of Blood | 6 | completed | 2927.6 | 2962.0 | 34.4 |
| 3170 | Blood for Blood | 6 | completed | 2962.6 | 2971.7 | 9.1 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2973.3 | 2979.7 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 2980.5 | 2981.1 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2981.7 | 2983.5 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2984.1 | 2987.0 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2987.8 | 2990.1 | 2.2 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2991.9 | 2993.3 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 2994.4 | 2996.6 | 2.2 |
| 5420 | Fights of Passage | 6 | completed | 2997.3 | 2999.1 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2999.9 | 3159.9 | 159.9 |
| 3297 | Eaten! | 7 | completed | 3160.5 | 3163.3 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 3164.8 | 3165.9 | 1.1 |
| 3302 | Mojo Moodies | 7 | completed | 3166.5 | 3316.8 | 150.2 |
| 3304 | Tamolo's Necromojo | 7 | completed | 3317.4 | 3353.3 | 36.0 |
| 5799 | The Staff and the Shaman | 7 | completed | 3354.2 | 3355.2 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 3356.2 | 3366.8 | 10.6 |
| 3179 | Totem Raider | 7 | completed | 3368.0 | 3376.6 | 8.6 |
| 6334 | Surface-to-Air | 7 | completed | 3377.9 | 3381.5 | 3.6 |
| 6485 | Unstable Accelerite | 7 | completed | 3383.5 | 3388.9 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 3391.5 | 3408.3 | 16.7 |
| 6592 | Mouths To Feed  | 7 | completed | 3408.9 | 3488.4 | 79.6 |
| 6594 | Hearts To Grow | 7 | completed | 3489.3 | 3498.1 | 8.8 |
| 6779 | No Refunds | 7 | completed | 3499.3 | 3501.8 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 3502.5 | 3507.9 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 3510.4 | 3511.0 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 3511.6 | 3524.0 | 12.4 |
| 6588 | Fair Trade | 7 | completed | 3524.8 | 3527.5 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 3528.6 | 3530.0 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 3530.7 | 3548.2 | 17.5 |
| 6591 | The Face of Justice | 7 | accepted | 3548.8 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 3562.6 | 3563.2 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 3563.9 | 3581.5 | 17.7 |
| 6582 | Dangerous Highlands | 8 | completed | 3582.3 | 3799.1 | 216.8 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 3799.9 | 3827.8 | 27.9 |
| 6581 | Better Than This | 8 | completed | 3828.4 | 3854.9 | 26.4 |
| 6599 | Shrine of the Masters | 8 | completed | 3856.1 | 3856.7 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 3858.1 | 3860.1 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 3861.6 | 3862.2 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 3862.9 | 3863.9 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 3864.5 | 3978.3 | 113.7 |
| 5607 | Capture the Mercenary | 8 | completed | 3978.9 | 3985.3 | 6.4 |
| 5608 | What's Mine is Mine | 8 | completed | 3986.8 | 4045.6 | 58.8 |
| 3163 | A Captive Audience | 8 | completed | 4047.2 | 4049.8 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 4050.5 | 4051.3 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 4052.2 | 4055.6 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 4056.3 | 4082.5 | 26.2 |
| 3507 | Chua Troubles | 9 | completed | 4084.2 | 4085.4 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 4086.0 | 4086.9 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 4087.5 | 4292.1 | 204.6 |
| 5758 | Mitey Infestation | 9 | completed | 4292.7 | 4469.8 | 177.0 |
| 5752 | Breaking Eggs | 9 | completed | 4470.4 | 4490.4 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 4491.0 | 4656.1 | 165.1 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 4657.6 | 4674.3 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 4675.1 | 4678.3 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 4678.9 | 4858.2 | 179.3 |
| 5694 | Fragments of the Past | 9 | completed | 4859.8 | 4891.1 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 4891.7 | 4898.6 | 6.9 |
| 5696 | Terminated! | 9 | completed | 4899.3 | 4908.4 | 9.2 |
| 5625 | Small Modifications | 9 | completed | 4909.8 | 5036.6 | 126.8 |
| 5626 | The Carnivorizor | 9 | completed | 5037.2 | 5079.1 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 5079.9 | 5087.2 | 7.3 |
| 5628 | Huge Success! | 9 | completed | 5087.8 | 5114.0 | 26.2 |
| 7016 |  | 9 | completed | 5115.3 | 5116.5 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 5117.7 | 5126.6 | 8.9 |
| 6887 | Out For Lunch | 9 | completed | 5127.4 | 5136.1 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 5138.1 | 5386.7 | 248.6 |
| 6891 | Bug Zapper | 9 | completed | 5387.4 | 5392.5 | 5.1 |
| 6892 | Pincer Business | 9 | completed | 5393.1 | 5395.6 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 5396.3 | 5402.7 | 6.4 |
| 6597 | Raving Ravenok | 9 | completed | 5404.9 | 5414.3 | 9.4 |
| 6598 | A Bad Snog | 9 | completed | 5416.5 | 5673.9 | 257.4 |
| 6893 | Egg-Septional Coordination | 9 | completed | 5676.1 | 5700.1 | 24.0 |
| 6908 | Exciting Discoveries | 10 | completed | 5701.1 | 5702.1 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 5702.7 | 5799.3 | 96.5 |
| 6911 | Creepy Origins | 10 | completed | 5799.9 | 5807.5 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 5808.2 | 5827.9 | 19.7 |
| 6913 | Seeing is Believing | 10 | completed | 5828.5 | 5880.4 | 51.8 |
| 6916 | Ultrasonic Barriers | 10 | completed | 5882.2 | 5894.7 | 12.5 |
| 6914 | Security Protocol | 10 | completed | 5895.4 | 6046.1 | 150.8 |
| 6915 | Antiquities Below the Soil | 10 | completed | 6047.2 | 6073.7 | 26.5 |
| 6917 | Power It Up | 10 | completed | 6074.4 | 6096.2 | 21.8 |
| 6918 | Unnatural Selection | 10 | completed | 6098.0 | 6367.6 | 269.6 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 6368.9 | 6369.5 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 6372.0 | 6373.4 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 6374.1 | 6482.4 | 108.4 |
| 5511 | Hostile Negotiations | 10 | completed | 6483.1 | 6488.8 | 5.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 6489.6 | 6490.4 | 0.9 |
| 5517 | Autarka's Response | 10 | completed | 6491.1 | 6710.1 | 219.0 |
| 5519 | Picking up the Pieces  | 10 | completed | 6710.7 | 6722.3 | 11.5 |
| 5513 | Challenge the Strongest | 10 | completed | 6723.2 | 6791.5 | 68.3 |
| 5514 | Innovative Methods | 10 | completed | 6792.1 | 6806.0 | 13.9 |
| 5515 | Secrets of the Falkrin | 10 | accepted | 6806.6 |  |  |
| 5632 | Cause and Defect | 10 | completed | 6878.0 | 6899.8 | 21.8 |
| 5688 | Zamm in a Jam | 10 | completed | 6900.8 | 7133.6 | 232.8 |
| 3509 | An Aurin Infestation | 11 | completed | 7134.2 | 7191.5 | 57.2 |
| 5633 | Into the Wild | 11 | completed | 7192.1 | 7199.1 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | completed | 7199.7 | 7246.6 | 46.9 |
| 5650 | The Guardian of the Grove | 11 | accepted | 7247.5 |  |  |
| 3645 |  | 11 | accepted | 7354.2 |  |  |
| 5521 | Primal Air Energies | 11 | completed | 7355.4 | 7370.2 | 14.8 |
| 5520 | Demoralize Them | 11 | completed | 7370.9 | 7410.0 | 39.1 |
| 7047 | Mine Control | 11 | completed | 7430.3 | 7482.7 | 52.5 |
| 7031 | Augmentations for Analysis | 11 | completed | 7504.4 | 7531.7 | 27.4 |
| 6885 | Language of the Gods | 11 | completed | 7551.8 | 7698.0 | 146.2 |
| 6878 | Deciphering the Unknown | 11 | completed | 7718.3 | 7760.5 | 42.2 |
| 6879 | Blackout | 11 | completed | 7780.3 | 7895.6 | 115.3 |
| 6884 | Keep Them Separated | 11 | completed | 7915.6 | 8189.6 | 274.0 |
| 6880 | Fade from Black | 11 | completed | 8190.6 | 8231.1 | 40.5 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 8231.9 | 8279.1 | 47.2 |
| 6882 | Blinding Light | 11 | accepted | 8279.9 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 8328.0 | 8351.1 | 23.1 |
| 6648 | A Vigilant Defense | 12 | completed | 8352.3 | 8359.3 | 7.1 |
| 6649 | Into the Woods | 12 | completed | 8360.1 | 8371.0 | 10.9 |
| 6650 | Scientific Method | 12 | completed | 8371.8 | 8535.8 | 164.0 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 8537.2 | 8547.8 | 10.6 |
| 6814 | Delayed Delivery | 12 | completed | 8548.6 | 8550.0 | 1.3 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 8550.8 | 8588.7 | 38.0 |
| 6652 | Planned Fallout | 12 | completed | 8589.5 | 8626.5 | 37.0 |
| 6806 | Quarantine Enforcement | 12 | completed | 8627.3 | 8774.1 | 146.7 |
| 6653 | The Antidote | 12 | completed | 8774.9 | 8795.5 | 20.6 |
| 6737 | An Act of Aggression | 12 | completed | 8797.0 | 8924.9 | 127.9 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 8925.7 | 8926.5 | 0.8 |
| 6612 | Sobering Up | 12 | completed | 8927.3 | 8939.1 | 11.8 |
| 6615 | Ravenok Menace | 12 | completed | 8939.9 | 9071.0 | 131.0 |
| 6613 | Locating the Crash Site | 12 | completed | 9071.8 | 9087.0 | 15.2 |
| 6617 | Identifying the Deceased | 12 | completed | 9087.8 | 9115.7 | 27.9 |
| 6644 | Copperworth Village | 12 | completed | 9116.5 | 9129.3 | 12.8 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 9130.1 | 9186.9 | 56.8 |
| 6734 | Knock Knock | 12 | completed | 9187.7 | 9207.6 | 19.9 |
| 6632 | Tall Tales | 12 | completed | 9208.7 | 9209.9 | 1.2 |
| 6636 | Ikthian Insights | 12 | completed | 9210.7 | 9236.4 | 25.7 |
| 6634 | Unidentified Flying Object | 12 | completed | 9237.3 | 9244.7 | 7.4 |
| 6635 | Dead End | 12 | completed | 9246.5 | 9542.7 | 296.2 |
| 6616 | Scaring the Scavengers | 12 | completed | 9544.0 | 9556.4 | 12.4 |
| 6037 | Firewalker SOS | 12 | completed | 9557.9 | 9583.0 | 25.1 |
| 6045 | Hunting the Mercenary | 12 | completed | 9583.8 | 9595.2 | 11.4 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 9596.0 | 9682.0 | 85.9 |
| 6047 | The Root of Treachery | 12 | completed | 9682.9 | 9687.0 | 4.1 |
| 6052 | Up in Flames | 12 | achieved | 9688.2 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 9706.8 | 9816.1 | 109.4 |
| 5881 | Conservation Efforts | 12 | completed | 9817.0 | 9829.4 | 12.4 |
| 5911 | Lost Mammodin | 12 | completed | 9830.2 | 9835.9 | 5.7 |
| 5914 | Delivering the Bad News | 12 | completed | 9836.8 | 9851.8 | 15.0 |
| 5915 | Poacher Hunt | 12 | completed | 9852.6 | 9855.8 | 3.2 |
| 5921 | Hunters Become Hunted | 12 | completed | 9856.7 | 10012.6 | 155.9 |
| 5922 | What Must Be Done | 12 | achieved | 10013.4 |  |  |
| 3622 | A Grave Threat | 13 | completed | 10033.2 | 10034.3 | 1.1 |
| 5883 | Honor the Dead | 13 | completed | 10035.1 | 10046.8 | 11.7 |
| 5925 | A Meeting in Darkness | 13 | achieved | 10047.6 |  |  |
| 3655 | Collecting Bones | 13 | completed | 10056.4 | 10115.3 | 58.8 |
| 3651 | Stick It to Them! | 13 | accepted | 10135.3 |  |  |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 10327.7 | 10330.0 | 2.3 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 10330.9 |  |  |
| 5988 | Swallowed Supplies | 13 | achieved | 10336.0 |  |  |
| 5916 | Emergency Support | 13 | completed | 10621.2 | 10623.4 | 2.2 |
| 5917 | Getting the Band Back Together | 13 | completed | 10624.2 | 10629.9 | 5.7 |
| 5972 | Find Lady Zin | 13 | completed | 10630.8 | 10631.5 | 0.8 |
| 5918 | Eldan Decryption | 13 | completed | 10632.4 | 10640.1 | 7.7 |
| 5919 | Hostile Acquisitions | 13 | completed | 10641.0 | 10651.7 | 10.7 |
| 5920 | Unlocking the Gate | 13 | achieved | 10652.5 |  |  |
| 5952 | Lost to the Tar Pits | 13 | completed | 10658.4 | 10659.2 | 0.7 |
| 5941 | No Good Deed... | 13 | completed | 10660.2 | 10660.9 | 0.7 |
| 5940 | Trespassers Will Be Violated | 13 | accepted | 10662.1 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| teleport_failed | 3 | 10074  | a GM teleport was refused | stepping onto teleporter 71122 gave no ServerChangeWorld | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 10074 Support Training: Healing | the objective didn't advance in three tries | {:training_room, 4822}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5515 Secrets of the Falkrin | the objective didn't advance in three tries | kill [24007]; objective text: "Kill $(creature=24007)"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5650 The Guardian of the Grove | the objective didn't advance in three tries | kill [24521]; objective text: "Kill $(creature=24521), the Grove Guardian"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 6052 Up in Flames | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5922 What Must Be Done | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5925 A Meeting in Darkness | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 4/9 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 2 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5988 Swallowed Supplies | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5920 Unlocking the Gate | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |

## Counters

- action_set_dead_retry: 6
- action_set_in_combat: 245
- action_set_updates: 7
- activations: 455
- amps_taken: 9
- bags_equipped: 1
- bags_full: 491
- cast_refused_0x33: 371
- cast_refused_0xB6: 534
- cast_refused_0xD: 5
- cast_refused_0xF: 9
- casts: 5694
- client_packets_received: 243821
- combat_log_entries: 7689
- csi_answered: 75
- deaths: 24
- doors: 49
- equipped_upgrades: 23
- events_not_started: 1
- fight_notes: 13
- fight_seconds: 5491
- fight_secs_died: 44
- fight_secs_futile: 120
- fight_secs_killed: 5267
- fight_secs_timeout: 60
- fights_died: 5
- fights_futile: 7
- fights_killed: 397
- fights_timeout: 1
- fights_unfinished: 13
- group_quests_skipped: 9
- heals_cast: 66
- holdouts_ended: 3
- holocrypt_wakes: 8
- items_discarded: 267
- items_sold: 59
- junk_deleted: 195
- kills: 397
- loot_granted: 789
- loot_offered: 790
- objective_attempts: 372
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 9
- quest_abilities_removed: 7
- quest_ability_casts: 51
- quests_completed: 187
- repairs: 3
- rest_heals: 256
- retreats: 7
- server_warnings_by_tag: {'Ability': 251, 'Instance': 3, 'Terrain': 1}
- shields_cast: 66
- spells_started: 12719
- teleports: 63
- time_combat_s: 5711
- time_dialog_s: 124
- time_housekeeping_s: 105
- time_loot_s: 328
- time_overhead_s: 599
- time_pump_s: 10896
- time_recover_s: 2435
- time_side_s: 54
- time_stuck_s: 161
- time_travel_s: 406
- time_using_s: 1299
- turn_in_room_made: 9
- vacuums: 389
- xp_kill: 31894
- xp_kill_events: 413
- xp_other: 456
- xp_quest: 68179
- xp_rest_bonus: 0
- zone_changes: 378
