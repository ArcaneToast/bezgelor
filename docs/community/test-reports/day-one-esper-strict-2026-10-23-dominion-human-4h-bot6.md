# Day one: esper (Dominion), strict mode, 2026-10-23

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `33a035f8` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 10789.5 s (budget 14400 s) |
| Quests | 184 completed of 206 attempted |
| Deaths | 13 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.7 |
| 4 | 283.8 |
| 5 | 1522.3 |
| 6 | 2212.1 |
| 7 | 2409.3 |
| 8 | 2831.3 |
| 9 | 3440.6 |
| 10 | 4459.4 |
| 11 | 5052.7 |
| 12 | 6043.6 |
| 13 | 7319.6 |
| 14 | 8511.0 |
| 15 | 10788.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 10.4 | 92.9 | 82.5 |
| 5856 | Find Artemis Zin | 3 | completed | 93.4 | 216.8 | 123.4 |
| 5857 | Eldan Insecurity | 3 | completed | 217.4 | 241.4 | 24.1 |
| 5867 | Rerouting Power | 3 | completed | 242.0 | 246.3 | 4.3 |
| 5868 | Enter the Station | 3 | completed | 246.8 | 252.2 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 252.8 | 253.6 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 254.7 | 255.4 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 256.1 | 256.8 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 257.5 | 258.0 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 259.0 | 259.6 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 260.4 | 283.7 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 285.1 | 285.7 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 286.9 | 553.5 | 266.6 |
| 5860 | Automated Repairs | 4 | completed | 554.2 | 594.8 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 595.3 | 919.6 | 324.3 |
| 5861 | Unlocking Knowledge | 4 | completed | 920.2 | 920.8 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 921.3 | 922.7 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 923.3 | 1120.5 | 197.2 |
| 5865 | Lost in the Fog | 5 | completed | 1121.1 | 1156.5 | 35.4 |
| 5864 | Unwelcome Guests | 5 | completed | 1177.2 | 1522.2 | 345.1 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1523.0 | 1523.6 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 1525.3 | 1875.7 | 350.4 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1878.5 | 1889.6 | 11.2 |
| 6602 | First Impressions | 6 | completed | 1890.2 | 1890.9 | 0.6 |
| 6603 | Lightreach Mission | 6 | completed | 1891.5 | 2212.7 | 321.2 |
| 6607 | Heightened Security | 6 | completed | 1892.1 | 1986.2 | 94.0 |
| 6608 | Building Up the Mission | 6 | completed | 1987.0 | 2208.6 | 221.6 |
| 6609 | Mysteries from the Lake | 6 | completed | 2209.4 | 2212.1 | 2.7 |
| 6604 | Vigilance | 6 | completed | 2215.0 | 2224.1 | 9.1 |
| 6605 | Against All Odds | 6 | completed | 2224.7 | 2228.6 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 2229.2 | 2232.6 | 3.3 |
| 10074 | Support Training: Healing | 6 | accepted | 2233.4 |  |  |
| 9453 | Venture into Deradune! | 6 | completed | 2243.5 | 2244.8 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 2245.4 | 2338.6 | 93.2 |
| 3167 | Scent of Blood | 6 | completed | 2340.4 | 2381.9 | 41.5 |
| 3170 | Blood for Blood | 6 | completed | 2382.5 | 2391.0 | 8.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2391.8 | 2398.1 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 2398.7 | 2399.3 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 2399.9 | 2401.7 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 2402.4 | 2405.2 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 2406.0 | 2408.2 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2410.1 | 2411.5 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 2412.6 | 2414.7 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 2415.4 | 2417.2 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2418.1 | 2571.7 | 153.6 |
| 6785 | Boon of Hydris | 6 | completed | 2572.9 | 2577.0 | 4.1 |
| 6610 | Glitterfur Assistance | 6 | completed | 2578.2 | 2674.3 | 96.1 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 2676.3 | 2690.3 | 14.0 |
| 6779 | No Refunds | 7 | completed | 2690.9 | 2693.5 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2694.1 | 2699.5 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2701.9 | 2702.5 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2703.1 | 2831.1 | 128.0 |
| 6592 | Mouths To Feed  | 7 | completed | 2715.4 | 2803.4 | 88.0 |
| 6593 | Spirits To Tend | 7 | completed | 2804.2 | 2820.9 | 16.7 |
| 6594 | Hearts To Grow | 7 | completed | 2821.6 | 2830.4 | 8.8 |
| 6588 | Fair Trade | 7 | completed | 2831.9 | 2952.0 | 120.1 |
| 6589 | Treacherous Territory | 7 | completed | 2953.1 | 2954.5 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2955.1 | 2972.7 | 17.5 |
| 6591 | The Face of Justice | 7 | accepted | 2973.3 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2987.0 | 2987.6 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 2988.8 | 2997.4 | 8.6 |
| 3297 | Eaten! | 7 | completed | 2998.0 | 3000.9 | 2.9 |
| 3316 | Blasphemous Moodies | 7 | completed | 3002.4 | 3003.4 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 3004.0 | 3143.2 | 139.2 |
| 3304 | Tamolo's Necromojo | 7 | completed | 3143.8 | 3202.6 | 58.8 |
| 5799 | The Staff and the Shaman | 7 | completed | 3203.4 | 3204.3 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 3205.4 | 3216.1 | 10.6 |
| 6485 | Unstable Accelerite | 7 | completed | 3217.3 | 3222.7 | 5.4 |
| 6334 | Surface-to-Air | 7 | completed | 3223.8 | 3227.5 | 3.7 |
| 3369 | Clanlord Makaza | 8 | completed | 3229.0 | 3229.7 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 3230.3 | 3231.4 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 3232.0 | 3356.2 | 124.2 |
| 5607 | Capture the Mercenary | 8 | completed | 3356.8 | 3363.2 | 6.4 |
| 5608 | What's Mine is Mine | 8 | completed | 3364.7 | 3435.1 | 70.4 |
| 3163 | A Captive Audience | 8 | completed | 3436.6 | 3439.2 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 3439.8 | 3440.6 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 3441.6 | 3445.1 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 3445.7 | 3471.8 | 26.1 |
| 5501 | Dark Moodie Magic | 8 | completed | 3474.0 | 3476.1 | 2.0 |
| 6599 | Shrine of the Masters | 8 | completed | 3479.6 | 3480.2 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 3481.1 | 3686.5 | 205.4 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 3687.3 | 3706.3 | 19.0 |
| 6581 | Better Than This | 8 | completed | 3706.9 | 3733.3 | 26.4 |
| 6584 | Tracking Mistclaw | 8 | completed | 3734.5 | 3754.6 | 20.1 |
| 6598 | A Bad Snog | 9 | completed | 3755.9 | 4118.2 | 362.2 |
| 6887 | Out For Lunch | 9 | completed | 4120.0 | 4128.7 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 4130.6 | 4453.7 | 323.1 |
| 6891 | Bug Zapper | 9 | completed | 4454.3 | 4459.4 | 5.1 |
| 6892 | Pincer Business | 9 | completed | 4460.2 | 4462.7 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4463.3 | 4469.6 | 6.3 |
| 6597 | Raving Ravenok | 9 | completed | 4471.8 | 4481.1 | 9.3 |
| 6890 | Lost In The Woods | 9 | completed | 4483.2 | 4492.0 | 8.8 |
| 6893 | Egg-Septional Coordination | 9 | completed | 4492.9 | 4516.9 | 24.0 |
| 7016 |  | 9 | completed | 4518.1 | 4519.1 | 0.9 |
| 5625 | Small Modifications | 9 | completed | 4520.3 | 4633.4 | 113.1 |
| 5626 | The Carnivorizor | 9 | completed | 4634.1 | 4675.9 | 41.8 |
| 5627 | Rogue Razortails | 9 | completed | 4676.5 | 4683.8 | 7.3 |
| 5628 | Huge Success! | 9 | completed | 4684.4 | 4705.3 | 20.9 |
| 5692 | Terminite Containment | 9 | completed | 4706.5 | 4707.4 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 4708.0 | 4905.1 | 197.1 |
| 5758 | Mitey Infestation | 9 | completed | 4905.7 | 5052.7 | 147.0 |
| 5752 | Breaking Eggs | 9 | completed | 5053.5 | 5073.4 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 5074.1 | 5235.0 | 160.9 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 5236.5 | 5253.2 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 5254.0 | 5257.2 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 5257.8 | 5413.7 | 155.9 |
| 5694 | Fragments of the Past | 9 | completed | 5415.2 | 5446.5 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 5447.1 | 5454.0 | 6.9 |
| 5696 | Terminated! | 9 | completed | 5454.6 | 5463.8 | 9.1 |
| 3507 | Chua Troubles | 9 | completed | 5465.1 | 5466.3 | 1.2 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 5467.0 | 5467.6 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 5469.3 | 5470.6 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 5471.3 | 5588.9 | 117.6 |
| 5511 | Hostile Negotiations | 10 | completed | 5589.5 | 5595.2 | 5.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 5596.0 | 5596.8 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 5597.4 | 5837.6 | 240.1 |
| 5519 | Picking up the Pieces  | 10 | completed | 5838.2 | 5849.6 | 11.4 |
| 5513 | Challenge the Strongest | 10 | completed | 5850.6 | 6029.1 | 178.5 |
| 5514 | Innovative Methods | 10 | completed | 6029.7 | 6043.6 | 13.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 6044.4 | 6070.5 | 26.1 |
| 5632 | Cause and Defect | 10 | completed | 6071.6 | 6093.3 | 21.7 |
| 5688 | Zamm in a Jam | 10 | completed | 6094.2 | 6313.4 | 219.2 |
| 6914 | Security Protocol | 10 | completed | 6316.1 | 6418.0 | 101.9 |
| 6910 | The Datacube Tells All | 10 | completed | 6418.6 | 6549.3 | 130.7 |
| 6911 | Creepy Origins | 10 | completed | 6549.9 | 6557.5 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 6558.1 | 6577.9 | 19.7 |
| 6913 | Seeing is Believing | 10 | completed | 6578.5 | 6624.9 | 46.4 |
| 6916 | Ultrasonic Barriers | 10 | completed | 6625.5 | 6637.7 | 12.2 |
| 6915 | Antiquities Below the Soil | 10 | completed | 6638.6 | 6664.9 | 26.4 |
| 6917 | Power It Up | 10 | completed | 6665.6 | 6687.3 | 21.7 |
| 6918 | Unnatural Selection | 10 | completed | 6689.0 | 6960.3 | 271.3 |
| 6885 | Language of the Gods | 11 | achieved | 6961.3 |  |  |
| 6878 | Deciphering the Unknown | 11 | completed | 6974.1 | 7063.0 | 88.9 |
| 6879 | Blackout | 11 | completed | 7063.6 | 7102.2 | 38.6 |
| 6884 | Keep Them Separated | 11 | completed | 7102.8 | 7319.6 | 216.8 |
| 6880 | Fade from Black | 11 | completed | 7320.6 | 7359.7 | 39.1 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 7360.4 | 7404.7 | 44.3 |
| 6882 | Blinding Light | 11 | accepted | 7405.3 |  |  |
| 7047 | Mine Control | 11 | completed | 7436.8 | 7451.1 | 14.3 |
| 7031 | Augmentations for Analysis | 11 | achieved | 7452.1 |  |  |
| 5521 | Primal Air Energies | 11 | completed | 7461.3 | 7476.1 | 14.7 |
| 5520 | Demoralize Them | 11 | completed | 7476.7 | 7496.7 | 20.0 |
| 3509 | An Aurin Infestation | 11 | completed | 7497.8 | 7538.8 | 41.0 |
| 5633 | Into the Wild | 11 | completed | 7539.5 | 7546.4 | 6.9 |
| 5634 | Wildwood Terraformer | 11 | completed | 7547.1 | 7593.9 | 46.8 |
| 5650 | The Guardian of the Grove | 11 | achieved | 7594.8 |  |  |
| 3645 |  | 11 | accepted | 7627.9 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 7628.8 | 7734.9 | 106.0 |
| 5881 | Conservation Efforts | 12 | completed | 7735.5 | 7747.9 | 12.4 |
| 5911 | Lost Mammodin | 12 | completed | 7748.5 | 7753.8 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 7754.4 | 7768.3 | 13.9 |
| 5915 | Poacher Hunt | 12 | completed | 7769.0 | 7771.9 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 7772.5 | 7904.6 | 132.1 |
| 5922 | What Must Be Done | 12 | achieved | 7905.2 |  |  |
| 6037 | Firewalker SOS | 12 | completed | 7922.7 | 7946.8 | 24.0 |
| 6045 | Hunting the Mercenary | 12 | completed | 7947.4 | 7957.9 | 10.4 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 7958.5 | 8047.8 | 89.3 |
| 6047 | The Root of Treachery | 12 | achieved | 8048.5 |  |  |
| 6052 | Up in Flames | 12 | achieved | 8053.1 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 8071.7 | 8096.8 | 25.2 |
| 6648 | A Vigilant Defense | 12 | completed | 8097.8 | 8104.3 | 6.5 |
| 6649 | Into the Woods | 12 | completed | 8104.9 | 8115.0 | 10.1 |
| 6650 | Scientific Method | 12 | achieved | 8115.7 |  |  |
| 6654 | Blown Up with Darkfangs | 12 | completed | 8264.0 | 8274.3 | 10.3 |
| 6814 | Delayed Delivery | 12 | completed | 8275.0 | 8276.2 | 1.2 |
| 6806 | Quarantine Enforcement | 12 | completed | 8276.8 | 8392.1 | 115.3 |
| 6737 | An Act of Aggression | 12 | completed | 8393.2 | 8512.3 | 119.1 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 8513.0 | 8513.7 | 0.6 |
| 6612 | Sobering Up | 12 | accepted | 8514.3 |  |  |
| 8989 | Expedition: The Steady Traveler | 13 | completed | 8525.6 | 8528.0 | 2.4 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 8528.7 |  |  |
| 3622 | A Grave Threat | 13 | completed | 8533.0 | 8533.9 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 8534.6 | 8545.8 | 11.2 |
| 5925 | A Meeting in Darkness | 13 | achieved | 8546.5 |  |  |
| 3655 | Collecting Bones | 13 | completed | 8554.5 | 8574.9 | 20.4 |
| 3651 | Stick It to Them! | 13 | accepted | 8575.8 |  |  |
| 5916 | Emergency Support | 13 | completed | 8798.6 | 8800.5 | 1.9 |
| 5917 | Getting the Band Back Together | 13 | completed | 8801.3 | 8806.7 | 5.4 |
| 5972 | Find Lady Zin | 13 | completed | 8807.4 | 8808.1 | 0.6 |
| 5918 | Eldan Decryption | 13 | completed | 8808.8 | 8816.1 | 7.3 |
| 5919 | Hostile Acquisitions | 13 | completed | 8816.8 | 8827.2 | 10.4 |
| 5920 | Unlocking the Gate | 13 | achieved | 8827.9 |  |  |
| 5952 | Lost to the Tar Pits | 13 | completed | 8832.9 | 8833.5 | 0.6 |
| 5941 | No Good Deed... | 13 | completed | 8834.3 | 8834.9 | 0.6 |
| 5988 | Swallowed Supplies | 13 | achieved | 8835.9 |  |  |
| 5940 | Trespassers Will Be Violated | 13 | completed | 9090.4 | 9529.0 | 438.7 |
| 9129 | The Leg Bone of Shala-Boog | 13 | completed | 9530.3 | 9534.8 | 4.4 |
| 9092 | Stormseeker Tech-Tome | 13 | completed | 9535.4 | 9539.3 | 3.9 |
| 8785 | Undermining Operation | 14 | achieved | 9540.3 |  |  |
| 3751 | Citizen Concerns | 14 | completed | 9581.5 | 9617.0 | 35.5 |
| 5630 | Gruesome Secrets | 14 | completed | 9617.7 | 9619.1 | 1.5 |
| 3753 | The Truth Comes Out | 14 | achieved | 9619.8 |  |  |
| 5754 | Ashes to Ashes | 14 | completed | 9636.3 | 9655.9 | 19.6 |
| 9878 | Illium Awaits | 14 | completed | 9657.2 | 9660.1 | 2.9 |
| 9902 | Illium Tour: Travel and Trade | 14 | completed | 9660.7 | 9898.6 | 237.8 |
| 9903 | Illium Tour: Equipment and Education | 14 | completed | 9899.3 | 10065.7 | 166.4 |
| 9904 | Illium Tour: Seat of the Empire | 14 | achieved | 10066.3 |  |  |
| 9102 | Chromatic Magnificence | 14 | accepted | 10257.9 |  |  |
| 9455 | Venture into Auroria! | 14 | completed | 10259.9 | 10261.1 | 1.2 |
| 9159 | Housing of the Future | 14 | achieved | 10262.4 |  |  |
| 9143 | Warhammer of Ugreth Foe-Breaker | 14 | completed | 10275.5 | 10279.9 | 4.4 |
| 5973 | Top Tier Taste | 15 | completed | 10281.2 | 10419.1 | 137.9 |
| 5651 | Redsnout the Ravenous | 15 | completed | 10420.4 | 10469.1 | 48.8 |
| 5652 | Strangling Strangleweed | 15 | completed | 10469.8 | 10481.5 | 11.7 |
| 5551 | Re-Salvage Operation | 15 | completed | 10482.6 | 10522.1 | 39.5 |
| 5674 | The Evil Within | 15 | completed | 10523.1 | 10788.9 | 265.9 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| no_heal | 4 |  |  | no healing ability in the action set [19102, 19019, 19022, 28756, 19136] |  |
| objective_stuck | 1 | 10074 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 6885 Language of the Gods | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 7031 Augmentations for Analysis | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5650 The Guardian of the Grove | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 5922 What Must Be Done | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6047 The Root of Treachery | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6052 Up in Flames | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6650 Scientific Method | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 6612 Sobering Up | the objective didn't advance in three tries | buy [{31335, 13, 17861}]; objective text: "Buy a bottle of Oxian Oil"; progress 0/1 after 3 attempts (1 s last) | [#353](https://github.com/jrimmer/bezgelor/issues/353) |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 2 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5925 A Meeting in Darkness | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 7/9 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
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
- activations: 452
- amps_taken: 11
- bags_equipped: 1
- bags_full: 740
- cast_refused_0x33: 414
- cast_refused_0xB6: 564
- cast_refused_0xD: 5
- cast_refused_0xF: 12
- casts: 5876
- client_packets_received: 249106
- combat_log_entries: 7853
- csi_answered: 82
- deaths: 13
- doors: 51
- equipped_upgrades: 17
- events_not_started: 1
- fight_notes: 9
- fight_seconds: 5774
- fight_secs_died: 44
- fight_secs_futile: 71
- fight_secs_killed: 5599
- fight_secs_timeout: 60
- fights_died: 3
- fights_futile: 5
- fights_killed: 402
- fights_timeout: 1
- fights_unfinished: 9
- group_quests_skipped: 9
- heals_cast: 64
- holdouts_ended: 3
- holocrypt_wakes: 6
- items_discarded: 176
- items_sold: 67
- junk_deleted: 116
- kills: 402
- loot_granted: 806
- loot_offered: 811
- objective_attempts: 369
- path_missions_tried: 3
- purchases: 3
- quest_abilities_granted: 9
- quest_abilities_removed: 7
- quest_ability_casts: 57
- quests_completed: 184
- repairs: 2
- rest_heals: 162
- retreats: 5
- server_warnings_by_tag: {'Ability': 1, 'Terrain': 1}
- shields_cast: 61
- spells_started: 12918
- teleports: 74
- time_combat_s: 5994
- time_dialog_s: 127
- time_housekeeping_s: 51
- time_loot_s: 333
- time_overhead_s: 1403
- time_pump_s: 10639
- time_recover_s: 1273
- time_side_s: 41
- time_stuck_s: 87
- time_travel_s: 398
- time_using_s: 1169
- training_room_entries: 1
- turn_in_room_made: 16
- vacuums: 393
- xp_kill: 35335
- xp_kill_events: 409
- xp_other: 456
- xp_quest: 64110
- xp_rest_bonus: 0
- zone_changes: 362
