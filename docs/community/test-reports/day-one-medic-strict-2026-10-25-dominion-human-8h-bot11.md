# Day one: medic (Dominion), strict mode, 2026-10-25

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `faa6bcee` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 19908.4 s (budget 28800 s) |
| Quests | 193 completed of 201 attempted |
| Deaths | 9 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 9.2 |
| 4 | 901.0 |
| 5 | 2233.9 |
| 6 | 3334.3 |
| 7 | 4414.3 |
| 8 | 5410.6 |
| 9 | 6897.1 |
| 10 | 8785.0 |
| 11 | 9832.8 |
| 12 | 11917.2 |
| 13 | 15006.0 |
| 14 | 17389.2 |
| 15 | 19907.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 13.2 | 144.1 | 130.9 |
| 5856 | Find Artemis Zin | 3 | completed | 144.7 | 307.1 | 162.4 |
| 5857 | Eldan Insecurity | 3 | completed | 307.7 | 412.0 | 104.3 |
| 5867 | Rerouting Power | 3 | completed | 412.5 | 553.1 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 553.6 | 610.8 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 611.3 | 612.7 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 613.9 | 644.7 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 670.8 | 695.8 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 731.9 | 732.5 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 780.0 | 780.6 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 798.1 | 900.9 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 902.3 | 902.9 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 904.1 | 1128.4 | 224.3 |
| 5860 | Automated Repairs | 4 | completed | 1129.1 | 1279.8 | 150.7 |
| 5959 | The Key to Power | 4 | completed | 1280.4 | 1600.2 | 319.8 |
| 5861 | Unlocking Knowledge | 4 | completed | 1601.1 | 1601.9 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1602.5 | 1604.2 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1605.2 | 1743.8 | 138.6 |
| 5865 | Lost in the Fog | 5 | accepted | 1745.0 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 1983.0 | 2215.7 | 232.7 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2233.3 | 2233.9 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2793.5 | 2899.5 | 106.0 |
| 6602 | First Impressions | 6 | completed | 2907.8 | 2927.0 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 2927.6 | 3344.7 | 417.1 |
| 6607 | Heightened Security | 6 | completed | 2942.3 | 3057.9 | 115.6 |
| 6608 | Building Up the Mission | 6 | completed | 3069.7 | 3275.5 | 205.7 |
| 6609 | Mysteries from the Lake | 6 | completed | 3288.0 | 3334.3 | 46.3 |
| 6604 | Vigilance | 6 | completed | 3350.2 | 3438.4 | 88.3 |
| 6605 | Against All Odds | 6 | completed | 3439.1 | 3549.2 | 110.1 |
| 6606 | Recognition of Faith | 6 | completed | 3564.0 | 3674.3 | 110.4 |
| 10074 | Support Training: Healing | 6 | completed | 3695.7 | 3722.6 | 26.8 |
| 6785 | Boon of Hydris | 6 | completed | 3749.4 | 3771.2 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 3772.5 | 3968.8 | 196.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 3988.1 | 4049.0 | 61.0 |
| 9453 | Venture into Deradune! | 6 | completed | 4050.4 | 4052.4 | 2.0 |
| 3165 | Bloodrush | 6 | completed | 4053.1 | 4221.3 | 168.3 |
| 3167 | Scent of Blood | 6 | completed | 4243.6 | 4358.2 | 114.7 |
| 3170 | Blood for Blood | 6 | completed | 4358.9 | 4392.8 | 33.9 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4419.6 | 4485.5 | 65.9 |
| 3395 | A Skull Without a Home | 6 | completed | 4489.5 | 4497.6 | 8.1 |
| 3320 | The Bloodfeast | 6 | completed | 4498.2 | 4503.4 | 5.2 |
| 5796 | Enhanced Interrogation | 6 | completed | 4510.6 | 4518.5 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 4534.1 | 4559.3 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4578.3 | 4581.1 | 2.8 |
| 3295 | Survival of the Fittest | 6 | completed | 4604.4 | 4636.1 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 4666.4 | 4669.3 | 2.9 |
| 3177 | Garr Wrestler | 6 | completed | 4687.7 | 4792.0 | 104.3 |
| 3297 | Eaten! | 7 | completed | 4798.6 | 4872.9 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 4899.0 | 4941.4 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 4942.0 | 5158.4 | 216.4 |
| 3304 | Tamolo's Necromojo | 7 | completed | 5159.1 | 5259.0 | 100.0 |
| 5799 | The Staff and the Shaman | 7 | completed | 5259.8 | 5302.6 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 5347.0 | 5410.5 | 63.5 |
| 3179 | Totem Raider | 7 | completed | 5419.5 | 5465.9 | 46.3 |
| 6334 | Surface-to-Air | 7 | completed | 5523.5 | 5576.1 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 5650.5 | 5720.7 | 70.3 |
| 6593 | Spirits To Tend | 7 | completed | 5757.1 | 5809.9 | 52.8 |
| 6592 | Mouths To Feed  | 7 | completed | 5815.6 | 5971.2 | 155.6 |
| 6594 | Hearts To Grow | 7 | completed | 5984.9 | 6017.3 | 32.5 |
| 6779 | No Refunds | 7 | completed | 6052.1 | 6066.2 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 6066.9 | 6112.1 | 45.2 |
| 6807 | Before the Storm | 7 | completed | 6163.0 | 6175.3 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 6175.9 | 6268.4 | 92.5 |
| 6588 | Fair Trade | 7 | completed | 6269.0 | 6442.3 | 173.2 |
| 6589 | Treacherous Territory | 7 | completed | 6498.3 | 6500.3 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6501.0 | 6599.9 | 98.9 |
| 6591 | The Face of Justice | 7 | completed | 6600.5 | 6607.5 | 7.0 |
| 6600 | The Weight of Victory | 7 | completed | 6631.7 | 6632.2 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 6648.6 | 6722.2 | 73.5 |
| 6582 | Dangerous Highlands | 8 | completed | 6723.0 | 6897.0 | 174.0 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 6898.7 | 6973.4 | 74.7 |
| 6581 | Better Than This | 8 | completed | 6975.5 | 7052.8 | 77.3 |
| 6599 | Shrine of the Masters | 8 | completed | 7084.7 | 7085.3 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 7086.6 | 7208.5 | 121.9 |
| 6577 | Unfortunate Force | 8 | accepted | 7209.1 |  |  |
| 6576 | The Storm's Power | 8 | completed | 7209.8 | 7398.2 | 188.4 |
| 6580 | More than Clay Jars | 8 | completed | 7400.4 | 7514.8 | 114.4 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 7517.0 | 7649.3 | 132.3 |
| 5501 | Dark Moodie Magic | 8 | completed | 7650.6 | 7658.2 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 7669.3 | 7687.4 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 7688.1 | 7751.4 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 7752.1 | 7950.8 | 198.6 |
| 5607 | Capture the Mercenary | 8 | completed | 7951.4 | 8001.1 | 49.7 |
| 5608 | What's Mine is Mine | 8 | completed | 8027.2 | 8103.1 | 75.9 |
| 3163 | A Captive Audience | 8 | completed | 8129.2 | 8134.3 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 8135.0 | 8146.3 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 8157.5 | 8161.3 | 3.8 |
| 3160 | Cornered Prey | 8 | completed | 8162.0 | 8232.1 | 70.1 |
| 3507 | Chua Troubles | 9 | completed | 8267.1 | 8268.3 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 8271.6 | 8299.8 | 28.2 |
| 5714 | Turn Up the Heat | 9 | completed | 8300.5 | 8596.0 | 295.5 |
| 5758 | Mitey Infestation | 9 | completed | 8597.4 | 8785.0 | 187.6 |
| 5752 | Breaking Eggs | 9 | completed | 8787.7 | 8864.7 | 77.0 |
| 5751 | Venom Sacs | 9 | completed | 8865.3 | 9063.8 | 198.5 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 9078.7 | 9134.3 | 55.7 |
| 5693 | Into the Lab Below | 9 | completed | 9160.1 | 9213.7 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 9214.5 | 9357.0 | 142.5 |
| 5694 | Fragments of the Past | 9 | completed | 9383.5 | 9456.1 | 72.6 |
| 5695 | Powering the Fail-Safe | 9 | completed | 9456.8 | 9543.1 | 86.3 |
| 5696 | Terminated! | 9 | completed | 9543.8 | 9614.7 | 70.9 |
| 5625 | Small Modifications | 9 | completed | 9616.4 | 9751.2 | 134.8 |
| 5626 | The Carnivorizor | 9 | completed | 9751.9 | 9797.3 | 45.4 |
| 5627 | Rogue Razortails | 9 | completed | 9798.1 | 9832.7 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 9833.6 | 9908.0 | 74.5 |
| 7016 |  | 9 | completed | 9965.3 | 10001.7 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 10003.1 | 10081.3 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 10082.0 | 10133.6 | 51.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 10143.1 | 10440.0 | 296.9 |
| 6892 | Pincer Business | 9 | completed | 10440.6 | 10464.3 | 23.7 |
| 6891 | Bug Zapper | 9 | completed | 10464.9 | 10485.0 | 20.1 |
| 6889 | Better, Faster, Stronger | 9 | completed | 10485.8 | 10586.9 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 10600.1 | 10682.9 | 82.8 |
| 6598 | A Bad Snog | 9 | completed | 10703.1 | 11006.7 | 303.5 |
| 6893 | Egg-Septional Coordination | 9 | completed | 11048.1 | 11117.7 | 69.6 |
| 6908 | Exciting Discoveries | 10 | completed | 11147.7 | 11194.2 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 11194.9 | 11349.1 | 154.2 |
| 6911 | Creepy Origins | 10 | completed | 11349.7 | 11434.0 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 11434.6 | 11563.9 | 129.3 |
| 6913 | Seeing is Believing | 10 | completed | 11564.7 | 11760.3 | 195.7 |
| 6916 | Ultrasonic Barriers | 10 | completed | 11766.1 | 11917.2 | 151.0 |
| 6914 | Security Protocol | 10 | completed | 11918.0 | 12040.0 | 122.0 |
| 6915 | Antiquities Below the Soil | 10 | completed | 12042.2 | 12198.2 | 156.0 |
| 6917 | Power It Up | 10 | completed | 12199.2 | 12295.1 | 95.9 |
| 6918 | Unnatural Selection | 10 | completed | 12353.4 | 12712.7 | 359.3 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 12714.0 | 12714.6 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 12729.9 | 12731.8 | 1.8 |
| 5510 | Diplomatic Preparations | 10 | completed | 12732.4 | 13009.6 | 277.2 |
| 5511 | Hostile Negotiations | 10 | completed | 13010.3 | 13085.0 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 13085.8 | 13105.2 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 13105.9 | 13481.5 | 375.6 |
| 5519 | Picking up the Pieces  | 10 | completed | 13482.2 | 13584.1 | 101.9 |
| 5513 | Challenge the Strongest | 10 | completed | 13603.0 | 13768.2 | 165.3 |
| 5514 | Innovative Methods | 10 | completed | 13769.8 | 13901.4 | 131.7 |
| 5515 | Secrets of the Falkrin | 10 | completed | 13902.7 | 13984.8 | 82.1 |
| 5632 | Cause and Defect | 10 | completed | 14014.6 | 14167.1 | 152.5 |
| 5688 | Zamm in a Jam | 10 | completed | 14191.5 | 14372.6 | 181.1 |
| 3509 | An Aurin Infestation | 11 | completed | 14375.4 | 14465.7 | 90.3 |
| 5633 | Into the Wild | 11 | completed | 14466.5 | 14526.9 | 60.5 |
| 5634 | Wildwood Terraformer | 11 | accepted | 14527.6 |  |  |
| 5650 | The Guardian of the Grove | 11 | completed | 14716.4 | 14778.9 | 62.5 |
| 5521 | Primal Air Energies | 11 | completed | 14832.2 | 15006.0 | 173.9 |
| 5520 | Demoralize Them | 11 | completed | 15007.5 | 15168.7 | 161.2 |
| 3645 |  | 11 | accepted | 15170.0 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 15171.4 |  |  |
| 6885 | Language of the Gods | 11 | completed | 15308.1 | 15474.2 | 166.1 |
| 7031 | Augmentations for Analysis | 11 | completed | 15487.6 | 15535.8 | 48.1 |
| 7047 | Mine Control | 11 | completed | 15555.0 | 15581.1 | 26.0 |
| 6656 | Baiting the Giant | 12 | completed | 15596.9 | 15752.1 | 155.3 |
| 6648 | A Vigilant Defense | 12 | completed | 15788.0 | 15807.7 | 19.7 |
| 6649 | Into the Woods | 12 | completed | 15808.4 | 15879.3 | 70.9 |
| 6650 | Scientific Method | 12 | completed | 15880.0 | 16071.9 | 191.9 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 16096.1 | 16133.3 | 37.1 |
| 6814 | Delayed Delivery | 12 | completed | 16133.9 | 16135.1 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 16136.3 | 16214.8 | 78.5 |
| 6652 | Planned Fallout | 12 | completed | 16215.4 | 16328.7 | 113.3 |
| 6806 | Quarantine Enforcement | 12 | completed | 16329.4 | 16421.8 | 92.4 |
| 6653 | The Antidote | 12 | completed | 16422.5 | 16551.6 | 129.1 |
| 6737 | An Act of Aggression | 12 | completed | 16592.9 | 16679.8 | 86.9 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 16680.4 | 16695.5 | 15.1 |
| 6612 | Sobering Up | 12 | completed | 16696.2 | 16776.4 | 80.2 |
| 6615 | Ravenok Menace | 12 | completed | 16777.1 | 16934.9 | 157.8 |
| 6613 | Locating the Crash Site | 12 | completed | 16935.7 | 17051.2 | 115.5 |
| 6617 | Identifying the Deceased | 12 | completed | 17051.9 | 17211.5 | 159.7 |
| 6644 | Copperworth Village | 12 | completed | 17212.3 | 17287.0 | 74.6 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 17287.6 | 17378.4 | 90.8 |
| 6734 | Knock Knock | 12 | completed | 17379.1 | 17389.0 | 9.9 |
| 6632 | Tall Tales | 12 | completed | 17390.1 | 17446.5 | 56.4 |
| 6636 | Ikthian Insights | 12 | completed | 17447.2 | 17501.8 | 54.5 |
| 6634 | Unidentified Flying Object | 12 | completed | 17502.4 | 17598.9 | 96.4 |
| 6635 | Dead End | 12 | completed | 17606.7 | 17790.6 | 183.9 |
| 6616 | Scaring the Scavengers | 12 | completed | 17844.5 | 17941.6 | 97.1 |
| 6037 | Firewalker SOS | 12 | completed | 17942.8 | 17976.0 | 33.2 |
| 6045 | Hunting the Mercenary | 12 | completed | 17976.7 | 18084.8 | 108.2 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 18085.5 | 18160.2 | 74.7 |
| 6047 | The Root of Treachery | 12 | completed | 18185.9 | 18272.8 | 86.9 |
| 6052 | Up in Flames | 12 | completed | 18313.8 | 18343.3 | 29.5 |
| 5924 | A Shocking Solution | 12 | completed | 18346.8 | 18469.9 | 123.1 |
| 5881 | Conservation Efforts | 12 | completed | 18471.9 | 18543.3 | 71.5 |
| 5911 | Lost Mammodin | 12 | completed | 18544.1 | 18579.3 | 35.2 |
| 5914 | Delivering the Bad News | 12 | completed | 18580.1 | 18695.7 | 115.6 |
| 5915 | Poacher Hunt | 12 | completed | 18696.4 | 18699.4 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 18700.2 | 18837.1 | 137.0 |
| 5922 | What Must Be Done | 12 | completed | 18837.8 | 18842.9 | 5.1 |
| 3622 | A Grave Threat | 13 | completed | 18887.1 | 18907.0 | 20.0 |
| 5883 | Honor the Dead | 13 | completed | 18907.7 | 18940.7 | 33.0 |
| 5925 | A Meeting in Darkness | 13 | accepted | 18941.5 |  |  |
| 3655 | Collecting Bones | 13 | completed | 18977.8 | 19060.0 | 82.2 |
| 3651 | Stick It to Them! | 13 | completed | 19070.9 | 19266.4 | 195.5 |
| 5916 | Emergency Support | 13 | completed | 19289.8 | 19292.5 | 2.6 |
| 5917 | Getting the Band Back Together | 13 | completed | 19293.2 | 19385.6 | 92.4 |
| 5972 | Find Lady Zin | 13 | completed | 19386.2 | 19395.3 | 9.0 |
| 5918 | Eldan Decryption | 13 | completed | 19396.0 | 19407.3 | 11.3 |
| 5919 | Hostile Acquisitions | 13 | completed | 19408.0 | 19443.3 | 35.3 |
| 5920 | Unlocking the Gate | 13 | completed | 19444.0 | 19500.4 | 56.4 |
| 6033 | Meet Me Inside | 13 | completed | 19501.3 | 19522.5 | 21.3 |
| 5958 | Ticket to Ride | 13 | completed | 19523.2 | 19523.9 | 0.7 |
| 5993 | Fragmented Memory | 13 | completed | 19524.6 | 19645.6 | 121.0 |
| 5992 | Security Sync | 13 | completed | 19646.2 | 19722.0 | 75.8 |
| 5905 | Organic Dismemberment | 13 | completed | 19722.7 | 19734.7 | 11.9 |
| 5907 | The Icing on the Cake | 13 | accepted | 19773.0 |  |  |
| 5908 | Cleaning Up the Lab | 13 | achieved | 19887.7 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 1/3 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 5634 Wildwood Terraformer | the objective didn't advance in three tries | activate [24439]; objective text: "Return the Eldan Power Crystals to the $m(creature=24439)"; progress 1/3 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 5925 A Meeting in Darkness | the objective didn't advance in three tries | {:zone, 1369}; objective text: "Find Witchwake Cavern"; progress 0/1 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 5907 The Icing on the Cake | the objective didn't advance in three tries | activate [40187]; objective text: "Access the $(creature=26217)"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 11
- activations: 454
- amps_taken: 12
- bags_equipped: 2
- bags_full: 49
- cast_refused_0x33: 476
- cast_refused_0xB6: 1
- cast_refused_0xD: 430
- cast_refused_0xF: 9
- casts: 2704
- client_packets_received: 272022
- combat_log_entries: 9841
- csi_answered: 68
- deaths: 9
- doors: 37
- equipped_upgrades: 22
- events_finished: 1
- events_joined: 1
- fight_notes: 7
- fight_seconds: 2228
- fight_secs_futile: 91
- fight_secs_killed: 1957
- fight_secs_timeout: 180
- fights_futile: 4
- fights_killed: 369
- fights_timeout: 3
- fights_unfinished: 7
- group_quests_skipped: 9
- heals_cast: 68
- holdouts_ended: 5
- holocrypt_wakes: 4
- items_discarded: 251
- items_sold: 72
- junk_deleted: 185
- kills: 369
- loot_granted: 818
- loot_offered: 818
- metres_straight: 137786.42171322912
- metres_walked: 137450.63215456376
- objective_attempts: 358
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 3
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 30
- quests_completed: 193
- repairs: 2
- repairs_refused: 1
- rest_heals: 13
- retreats: 3
- server_warnings_by_tag: {'Ability': 1, 'MoveCheck': 1, 'Repair': 1, 'Terrain': 1, 'ZoneChange': 42, 'ZoneMap': 1}
- spells_started: 15236
- teleports: 62
- time_combat_s: 2456
- time_dialog_s: 156
- time_housekeeping_s: 72
- time_loot_s: 318
- time_overhead_s: 694
- time_pump_s: 19566
- time_recover_s: 429
- time_side_s: 138
- time_stuck_s: 175
- time_travel_s: 14401
- time_using_s: 1244
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 380
- xp_kill: 26428
- xp_kill_events: 425
- xp_other: 456
- xp_quest: 73055
- xp_rest_bonus: 0
- zone_changes: 378
