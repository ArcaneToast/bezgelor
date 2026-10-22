# Day one: engineer (Dominion), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `57a78aa2` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 9028.4 s (budget 14400 s) |
| Quests | 186 completed of 207 attempted |
| Deaths | 9 |

## Reproduce

```bash
DAY_ONE_CLASSES=engineer DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.7 |
| 4 | 207.8 |
| 5 | 958.6 |
| 6 | 1655.7 |
| 7 | 1972.8 |
| 8 | 2259.1 |
| 9 | 2710.1 |
| 10 | 3519.1 |
| 11 | 3964.7 |
| 12 | 4845.6 |
| 13 | 5995.2 |
| 14 | 7118.0 |
| 15 | 9027.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 11.6 | 68.8 | 57.3 |
| 5856 | Find Artemis Zin | 3 | completed | 69.4 | 138.3 | 68.9 |
| 5857 | Eldan Insecurity | 3 | completed | 139.0 | 163.2 | 24.2 |
| 5867 | Rerouting Power | 3 | completed | 163.8 | 168.1 | 4.4 |
| 5868 | Enter the Station | 3 | completed | 168.7 | 174.1 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 174.7 | 175.4 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 176.6 | 177.3 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 178.1 | 178.7 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 179.4 | 180.0 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 181.0 | 181.5 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 182.4 | 205.7 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 209.1 | 209.7 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 210.8 | 308.3 | 97.4 |
| 5860 | Automated Repairs | 4 | completed | 309.0 | 349.6 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 350.2 | 596.4 | 246.2 |
| 5861 | Unlocking Knowledge | 4 | completed | 597.1 | 597.7 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 598.3 | 599.7 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 600.2 | 760.0 | 159.8 |
| 5865 | Lost in the Fog | 5 | completed | 760.9 | 796.4 | 35.5 |
| 5864 | Unwelcome Guests | 5 | completed | 817.1 | 957.3 | 140.3 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 959.4 | 960.1 | 0.7 |
| 5866 | A Daring Escape | 5 | completed | 962.0 | 1420.6 | 458.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1422.4 | 1433.5 | 11.1 |
| 6602 | First Impressions | 6 | completed | 1434.1 | 1434.7 | 0.6 |
| 6603 | Lightreach Mission | 6 | completed | 1435.3 | 1660.0 | 224.7 |
| 6607 | Heightened Security | 6 | completed | 1436.0 | 1499.0 | 63.0 |
| 6608 | Building Up the Mission | 6 | completed | 1500.7 | 1655.7 | 155.0 |
| 6609 | Mysteries from the Lake | 6 | completed | 1656.6 | 1659.3 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1661.4 | 1670.5 | 9.1 |
| 6605 | Against All Odds | 6 | completed | 1671.2 | 1675.0 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1675.7 | 1679.0 | 3.3 |
| 10069 | Support Training: Tanking | 6 | accepted | 1681.2 |  |  |
| 6785 | Boon of Hydris | 6 | completed | 1744.7 | 1749.2 | 4.5 |
| 6610 | Glitterfur Assistance | 6 | completed | 1750.4 | 1850.1 | 99.7 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1852.0 | 1866.0 | 14.0 |
| 9453 | Venture into Deradune! | 6 | completed | 1867.2 | 1868.7 | 1.5 |
| 3165 | Bloodrush | 6 | completed | 1869.3 | 1936.1 | 66.7 |
| 3167 | Scent of Blood | 6 | completed | 1937.6 | 1972.8 | 35.2 |
| 3170 | Blood for Blood | 6 | completed | 1973.6 | 1982.7 | 9.1 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1984.2 | 1990.6 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 1991.2 | 1991.8 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1992.4 | 1994.2 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1994.9 | 1997.7 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1998.5 | 2000.7 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2002.3 | 2003.8 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 2005.0 | 2007.2 | 2.2 |
| 5420 | Fights of Passage | 6 | completed | 2008.0 | 2009.8 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 2010.6 | 2120.2 | 109.6 |
| 3297 | Eaten! | 7 | completed | 2120.8 | 2123.6 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 2125.2 | 2126.2 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2126.8 | 2245.0 | 118.3 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2245.6 | 2258.9 | 13.3 |
| 5799 | The Staff and the Shaman | 7 | completed | 2259.7 | 2260.7 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2261.7 | 2272.4 | 10.7 |
| 3179 | Totem Raider | 7 | completed | 2273.4 | 2282.1 | 8.7 |
| 6334 | Surface-to-Air | 7 | completed | 2283.2 | 2286.8 | 3.7 |
| 6485 | Unstable Accelerite | 7 | completed | 2288.8 | 2294.3 | 5.4 |
| 6593 | Spirits To Tend | 7 | completed | 2296.9 | 2313.7 | 16.8 |
| 6592 | Mouths To Feed  | 7 | completed | 2314.3 | 2383.4 | 69.1 |
| 6594 | Hearts To Grow | 7 | completed | 2384.3 | 2393.1 | 8.8 |
| 6779 | No Refunds | 7 | completed | 2394.3 | 2396.9 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2397.5 | 2402.9 | 5.4 |
| 6807 | Before the Storm | 7 | completed | 2405.4 | 2406.0 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2406.6 | 2418.9 | 12.3 |
| 6588 | Fair Trade | 7 | completed | 2419.7 | 2422.5 | 2.8 |
| 6589 | Treacherous Territory | 7 | completed | 2423.6 | 2425.0 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2425.6 | 2443.2 | 17.5 |
| 6591 | The Face of Justice | 7 | accepted | 2443.8 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2457.5 | 2458.1 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2458.8 | 2475.8 | 17.0 |
| 6582 | Dangerous Highlands | 8 | completed | 2476.6 | 2663.6 | 187.0 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2664.4 | 2682.8 | 18.4 |
| 6581 | Better Than This | 8 | completed | 2683.4 | 2709.8 | 26.4 |
| 6599 | Shrine of the Masters | 8 | completed | 2711.3 | 2711.8 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2713.0 | 2715.1 | 2.0 |
| 3369 | Clanlord Makaza | 8 | completed | 2716.5 | 2717.2 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2717.8 | 2718.8 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2719.4 | 2840.2 | 120.8 |
| 5607 | Capture the Mercenary | 8 | completed | 2840.8 | 2847.2 | 6.3 |
| 5608 | What's Mine is Mine | 8 | completed | 2848.7 | 2908.6 | 60.0 |
| 3163 | A Captive Audience | 8 | completed | 2910.1 | 2912.8 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 2913.5 | 2914.3 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 2915.1 | 2918.6 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 2919.2 | 2945.3 | 26.2 |
| 3507 | Chua Troubles | 9 | completed | 2946.9 | 2948.1 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 2948.7 | 2949.6 | 0.9 |
| 5714 | Turn Up the Heat | 9 | completed | 2950.2 | 3147.5 | 197.2 |
| 5758 | Mitey Infestation | 9 | completed | 3148.1 | 3330.0 | 181.9 |
| 5752 | Breaking Eggs | 9 | completed | 3330.6 | 3350.6 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 3351.2 | 3519.9 | 168.7 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3521.4 | 3538.2 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 3538.9 | 3542.1 | 3.2 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3542.7 | 3716.7 | 174.0 |
| 5694 | Fragments of the Past | 9 | completed | 3718.2 | 3749.5 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 3750.2 | 3757.1 | 6.9 |
| 5696 | Terminated! | 9 | completed | 3757.7 | 3766.8 | 9.1 |
| 5625 | Small Modifications | 9 | completed | 3768.4 | 3880.2 | 111.8 |
| 5626 | The Carnivorizor | 9 | completed | 3880.8 | 3922.7 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 3923.3 | 3930.6 | 7.3 |
| 5628 | Huge Success! | 9 | completed | 3931.2 | 3952.2 | 21.0 |
| 7016 |  | 9 | completed | 3953.4 | 3954.6 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 3955.8 | 3964.7 | 8.8 |
| 6887 | Out For Lunch | 9 | completed | 3965.4 | 3974.1 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 3976.0 | 4244.0 | 268.0 |
| 6891 | Bug Zapper | 9 | completed | 4244.6 | 4249.7 | 5.1 |
| 6892 | Pincer Business | 9 | completed | 4250.3 | 4252.9 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 4253.5 | 4259.9 | 6.4 |
| 6597 | Raving Ravenok | 9 | completed | 4261.9 | 4271.3 | 9.4 |
| 6598 | A Bad Snog | 9 | completed | 4273.4 | 4483.8 | 210.4 |
| 6893 | Egg-Septional Coordination | 9 | completed | 4486.0 | 4510.0 | 24.0 |
| 6908 | Exciting Discoveries | 10 | completed | 4510.9 | 4511.9 | 1.0 |
| 6910 | The Datacube Tells All | 10 | completed | 4512.6 | 4630.5 | 117.9 |
| 6911 | Creepy Origins | 10 | completed | 4631.1 | 4638.8 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 4639.4 | 4659.1 | 19.7 |
| 6913 | Seeing is Believing | 10 | completed | 4659.7 | 4700.3 | 40.6 |
| 6916 | Ultrasonic Barriers | 10 | completed | 4702.2 | 4714.6 | 12.4 |
| 6914 | Security Protocol | 10 | completed | 4715.2 | 4846.7 | 131.4 |
| 6915 | Antiquities Below the Soil | 10 | completed | 4847.5 | 4873.9 | 26.4 |
| 6917 | Power It Up | 10 | completed | 4874.5 | 4896.2 | 21.7 |
| 6918 | Unnatural Selection | 10 | completed | 4897.9 | 5144.2 | 246.3 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 5145.5 | 5146.1 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 5148.6 | 5150.0 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 5150.6 | 5246.9 | 96.3 |
| 5511 | Hostile Negotiations | 10 | completed | 5247.6 | 5253.4 | 5.8 |
| 5512 | Rescue the Emissaries | 10 | completed | 5254.2 | 5255.1 | 0.9 |
| 5517 | Autarka's Response | 10 | completed | 5255.7 | 5446.6 | 190.9 |
| 5519 | Picking up the Pieces  | 10 | completed | 5447.3 | 5458.8 | 11.5 |
| 5513 | Challenge the Strongest | 10 | completed | 5459.8 | 5594.4 | 134.6 |
| 5514 | Innovative Methods | 10 | completed | 5595.0 | 5608.9 | 13.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 5609.6 | 5633.5 | 24.0 |
| 5632 | Cause and Defect | 10 | completed | 5634.6 | 5656.4 | 21.8 |
| 5688 | Zamm in a Jam | 10 | completed | 5657.3 | 5885.0 | 227.6 |
| 3509 | An Aurin Infestation | 11 | completed | 5885.6 | 5919.4 | 33.8 |
| 5633 | Into the Wild | 11 | completed | 5920.1 | 5927.0 | 7.0 |
| 5634 | Wildwood Terraformer | 11 | completed | 5927.7 | 5995.2 | 67.5 |
| 5650 | The Guardian of the Grove | 11 | completed | 6015.4 | 6062.8 | 47.4 |
| 5521 | Primal Air Energies | 11 | completed | 6064.1 | 6078.8 | 14.8 |
| 5520 | Demoralize Them | 11 | completed | 6079.5 | 6099.5 | 20.0 |
| 3645 |  | 11 | accepted | 6100.8 |  |  |
| 7047 | Mine Control | 11 | completed | 6102.1 | 6116.4 | 14.4 |
| 7031 | Augmentations for Analysis | 11 | completed | 6117.4 | 6125.5 | 8.1 |
| 6885 | Language of the Gods | 11 | achieved | 6126.4 |  |  |
| 6878 | Deciphering the Unknown | 11 | completed | 6139.4 | 6142.7 | 3.4 |
| 6879 | Blackout | 11 | completed | 6143.4 | 6182.0 | 38.6 |
| 6884 | Keep Them Separated | 11 | completed | 6182.6 | 6368.5 | 185.9 |
| 6880 | Fade from Black | 11 | completed | 6369.4 | 6406.0 | 36.6 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 6406.6 | 6447.2 | 40.6 |
| 6882 | Blinding Light | 11 | accepted | 6447.8 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 6470.8 | 6494.4 | 23.7 |
| 6648 | A Vigilant Defense | 12 | completed | 6495.4 | 6501.9 | 6.5 |
| 6649 | Into the Woods | 12 | completed | 6502.6 | 6512.7 | 10.1 |
| 6650 | Scientific Method | 12 | achieved | 6513.4 |  |  |
| 6654 | Blown Up with Darkfangs | 12 | completed | 6627.2 | 6637.5 | 10.3 |
| 6814 | Delayed Delivery | 12 | completed | 6638.2 | 6639.4 | 1.2 |
| 6806 | Quarantine Enforcement | 12 | completed | 6640.0 | 6771.0 | 131.0 |
| 6737 | An Act of Aggression | 12 | completed | 6772.2 | 6883.9 | 111.7 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 6884.6 | 6885.2 | 0.6 |
| 6612 | Sobering Up | 12 | accepted | 6885.9 |  |  |
| 6037 | Firewalker SOS | 12 | completed | 6897.5 | 6922.2 | 24.7 |
| 6045 | Hunting the Mercenary | 12 | completed | 6922.9 | 6933.5 | 10.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 6934.2 | 7007.1 | 73.0 |
| 6047 | The Root of Treachery | 12 | achieved | 7007.9 |  |  |
| 6052 | Up in Flames | 12 | achieved | 7012.5 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 7030.5 | 7118.8 | 88.2 |
| 5881 | Conservation Efforts | 12 | completed | 7119.5 | 7131.3 | 11.8 |
| 5911 | Lost Mammodin | 12 | completed | 7131.9 | 7137.2 | 5.2 |
| 5914 | Delivering the Bad News | 12 | completed | 7137.8 | 7151.9 | 14.1 |
| 5915 | Poacher Hunt | 12 | completed | 7152.6 | 7155.5 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 7156.2 | 7262.1 | 105.9 |
| 5922 | What Must Be Done | 12 | achieved | 7262.8 |  |  |
| 3622 | A Grave Threat | 13 | completed | 7277.7 | 7278.6 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 7279.3 | 7290.5 | 11.2 |
| 5925 | A Meeting in Darkness | 13 | achieved | 7291.2 |  |  |
| 3655 | Collecting Bones | 13 | completed | 7299.3 | 7319.6 | 20.4 |
| 3651 | Stick It to Them! | 13 | accepted | 7320.6 |  |  |
| 6426 | Expedition: The Steady Traveler | 13 | completed | 7558.9 | 7560.8 | 1.9 |
| 10125 | Expedition: Outpost M-13 | 13 | achieved | 7561.5 |  |  |
| 5988 | Swallowed Supplies | 13 | achieved | 7566.0 |  |  |
| 5916 | Emergency Support | 13 | completed | 7835.7 | 7837.5 | 1.9 |
| 5917 | Getting the Band Back Together | 13 | completed | 7838.2 | 7843.6 | 5.4 |
| 5972 | Find Lady Zin | 13 | completed | 7844.3 | 7844.9 | 0.6 |
| 5918 | Eldan Decryption | 13 | completed | 7845.6 | 7852.9 | 7.3 |
| 5919 | Hostile Acquisitions | 13 | completed | 7853.5 | 7863.9 | 10.3 |
| 5920 | Unlocking the Gate | 13 | achieved | 7864.6 |  |  |
| 5952 | Lost to the Tar Pits | 13 | completed | 7869.5 | 7870.1 | 0.6 |
| 5941 | No Good Deed... | 13 | completed | 7870.9 | 7871.5 | 0.6 |
| 5940 | Trespassers Will Be Violated | 13 | completed | 7872.5 | 8358.3 | 485.8 |
| 9129 | The Leg Bone of Shala-Boog | 13 | completed | 8378.7 | 8383.2 | 4.5 |
| 9092 | Stormseeker Tech-Tome | 13 | completed | 8383.9 | 8387.8 | 3.9 |
| 8785 | Undermining Operation | 14 | achieved | 8389.1 |  |  |
| 3751 | Citizen Concerns | 14 | completed | 8432.9 | 8464.5 | 31.6 |
| 5630 | Gruesome Secrets | 14 | completed | 8465.2 | 8466.7 | 1.5 |
| 3753 | The Truth Comes Out | 14 | achieved | 8467.4 |  |  |
| 5754 | Ashes to Ashes | 14 | completed | 8484.1 | 8503.7 | 19.6 |
| 9878 | Illium Awaits | 14 | completed | 8505.0 | 8507.9 | 2.9 |
| 9902 | Illium Tour: Travel and Trade | 14 | completed | 8508.6 | 8512.0 | 3.4 |
| 9903 | Illium Tour: Equipment and Education | 14 | completed | 8512.8 | 8516.3 | 3.5 |
| 9904 | Illium Tour: Seat of the Empire | 14 | achieved | 8516.9 |  |  |
| 9102 | Chromatic Magnificence | 14 | accepted | 8521.2 |  |  |
| 9455 | Venture into Auroria! | 14 | completed | 8523.3 | 8524.5 | 1.2 |
| 9159 | Housing of the Future | 14 | achieved | 8525.9 |  |  |
| 9143 | Warhammer of Ugreth Foe-Breaker | 14 | completed | 8539.0 | 8543.5 | 4.5 |
| 5973 | Top Tier Taste | 15 | completed | 8544.8 | 8724.4 | 179.6 |
| 5651 | Redsnout the Ravenous | 15 | completed | 8725.7 | 8768.5 | 42.8 |
| 5652 | Strangling Strangleweed | 15 | completed | 8769.2 | 8780.9 | 11.7 |
| 5551 | Re-Salvage Operation | 15 | completed | 8782.0 | 8821.6 | 39.6 |
| 5674 | The Evil Within | 15 | accepted | 8822.6 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| teleport_failed | 3 | 10069  | a GM teleport was refused | stepping onto teleporter 71103 gave no ServerChangeWorld | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 10069 Support Training: Tanking | the objective didn't advance in three tries | {:training_room, 4820}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 6885 Language of the Gods | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 6650 Scientific Method | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 6612 Sobering Up | the objective didn't advance in three tries | buy [{31335, 13, 17861}]; objective text: "Buy a bottle of Oxian Oil"; progress 0/1 after 3 attempts (1 s last) | [#353](https://github.com/jrimmer/bezgelor/issues/353) |
| turn_in_refused | 1 | 6047 The Root of Treachery | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 6052 Up in Flames | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5922 What Must Be Done | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5925 A Meeting in Darkness | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 3651 Stick It to Them! | the objective didn't advance in three tries | {:spell, 23229, [26201, 26197, 12347, 26193, 26202, 26194, 61591, 50890, 50892, 26174, 61592, 61593, 61542]}; objective text: "Use the Glop Gun on tar pit creatures"; progress 8/9 after 3 attempts (65 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| turn_in_refused | 1 | 10125 Expedition: Outpost M-13 | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 2 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5988 Swallowed Supplies | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5920 Unlocking the Gate | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 8785 Undermining Operation | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 3753 The Truth Comes Out | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 9904 Illium Tour: Seat of the Empire | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| objective_stuck | 1 | 9102 Chromatic Magnificence | the objective didn't advance in three tries | activate [53449]; objective text: "Find the $(creature=53310)"; progress 0/1 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 9159 Housing of the Future | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |

## Counters

- action_set_in_combat: 6
- action_set_updates: 10
- activations: 450
- amps_taken: 12
- bags_equipped: 1
- bags_full: 729
- cast_refused_0x33: 32
- cast_refused_0xD: 161
- cast_refused_0xF: 13
- casts: 4085
- client_packets_received: 350450
- combat_log_entries: 14202
- csi_answered: 82
- deaths: 9
- doors: 45
- equipped_upgrades: 20
- events_not_started: 1
- fight_notes: 5
- fight_seconds: 4680
- fight_secs_died: 14
- fight_secs_futile: 34
- fight_secs_killed: 4572
- fight_secs_timeout: 60
- fights_died: 1
- fights_futile: 3
- fights_killed: 420
- fights_timeout: 1
- fights_unfinished: 5
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 4
- items_discarded: 228
- items_sold: 55
- junk_deleted: 157
- kills: 420
- loot_granted: 862
- loot_offered: 865
- objective_attempts: 363
- path_missions_completed: 1
- path_missions_tried: 3
- purchases: 3
- quest_abilities_granted: 11
- quest_abilities_removed: 7
- quest_ability_casts: 59
- quests_completed: 186
- repairs: 3
- retreats: 3
- server_warnings_by_tag: {'Ability': 6, 'Instance': 3, 'Terrain': 1}
- spells_started: 17759
- teleports: 70
- time_combat_s: 4873
- time_dialog_s: 128
- time_housekeeping_s: 62
- time_loot_s: 358
- time_overhead_s: 628
- time_pump_s: 8851
- time_recover_s: 1323
- time_side_s: 97
- time_stuck_s: 145
- time_travel_s: 399
- time_using_s: 1161
- turn_in_room_made: 18
- vacuums: 411
- xp_kill: 35245
- xp_kill_events: 431
- xp_other: 456
- xp_quest: 64551
- xp_rest_bonus: 0
- zone_changes: 373
