# Day one: stalker (Dominion), strict mode, 2026-10-22

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `57a78aa2` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 7039.1 s (budget 14400 s) |
| Quests | 188 completed of 198 attempted |
| Deaths | 4 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.3 |
| 4 | 203.2 |
| 5 | 870.6 |
| 6 | 1603.7 |
| 7 | 1874.3 |
| 8 | 2132.3 |
| 9 | 2571.7 |
| 10 | 3239.3 |
| 11 | 3597.4 |
| 12 | 4273.6 |
| 13 | 5245.2 |
| 14 | 5988.2 |
| 15 | 7038.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 11.0 | 62.8 | 51.7 |
| 5856 | Find Artemis Zin | 3 | completed | 63.3 | 134.0 | 70.7 |
| 5857 | Eldan Insecurity | 3 | completed | 134.6 | 158.6 | 24.0 |
| 5867 | Rerouting Power | 3 | completed | 159.2 | 163.4 | 4.3 |
| 5868 | Enter the Station | 3 | completed | 164.0 | 169.4 | 5.4 |
| 6789 | Introduction to the Caretaker | 3 | completed | 170.0 | 170.7 | 0.8 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 171.9 | 172.6 | 0.7 |
| 6171 | Stand and Deliver | 3 | completed | 173.3 | 173.9 | 0.7 |
| 8963 | Eldan Transmitter  | 3 | completed | 174.6 | 175.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 176.2 | 176.7 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 177.6 | 200.9 | 23.3 |
| 8967 | The Wealthy Bones | 3 | completed | 204.5 | 205.1 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 206.2 | 277.6 | 71.4 |
| 5860 | Automated Repairs | 4 | completed | 278.4 | 319.0 | 40.6 |
| 5959 | The Key to Power | 4 | completed | 319.5 | 527.1 | 207.5 |
| 5861 | Unlocking Knowledge | 4 | completed | 527.6 | 528.2 | 0.6 |
| 8826 | The Elder Cube | 4 | completed | 528.8 | 530.2 | 1.4 |
| 5960 | Skeech Incursion  | 4 | completed | 530.7 | 671.6 | 140.8 |
| 5865 | Lost in the Fog | 5 | completed | 672.1 | 707.7 | 35.5 |
| 5864 | Unwelcome Guests | 5 | completed | 728.3 | 870.6 | 142.3 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 890.4 | 910.1 | 19.7 |
| 5866 | A Daring Escape | 5 | completed | 931.0 | 1369.7 | 438.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 1372.6 | 1383.9 | 11.3 |
| 6602 | First Impressions | 6 | completed | 1384.5 | 1385.2 | 0.6 |
| 6603 | Lightreach Mission | 6 | completed | 1385.8 | 1607.9 | 222.1 |
| 6607 | Heightened Security | 6 | completed | 1386.4 | 1445.0 | 58.5 |
| 6608 | Building Up the Mission | 6 | completed | 1445.8 | 1603.7 | 157.9 |
| 6609 | Mysteries from the Lake | 6 | completed | 1604.6 | 1607.3 | 2.7 |
| 6604 | Vigilance | 6 | completed | 1608.5 | 1617.6 | 9.1 |
| 6605 | Against All Odds | 6 | completed | 1618.2 | 1622.1 | 3.9 |
| 6606 | Recognition of Faith | 6 | completed | 1622.7 | 1626.1 | 3.4 |
| 10069 | Support Training: Tanking | 6 | accepted | 1628.9 |  |  |
| 6785 | Boon of Hydris | 6 | completed | 1692.4 | 1696.9 | 4.5 |
| 6610 | Glitterfur Assistance | 6 | completed | 1698.1 | 1784.4 | 86.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 1786.4 | 1800.4 | 14.0 |
| 9453 | Venture into Deradune! | 6 | completed | 1801.6 | 1803.0 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 1803.6 | 1848.4 | 44.8 |
| 3167 | Scent of Blood | 6 | completed | 1849.9 | 1874.3 | 24.4 |
| 3170 | Blood for Blood | 6 | completed | 1875.1 | 1883.6 | 8.6 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 1885.1 | 1891.5 | 6.4 |
| 3395 | A Skull Without a Home | 6 | completed | 1892.1 | 1892.7 | 0.6 |
| 3320 | The Bloodfeast | 6 | completed | 1893.4 | 1895.2 | 1.8 |
| 5796 | Enhanced Interrogation | 6 | completed | 1895.8 | 1898.6 | 2.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 1899.5 | 1901.6 | 2.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1903.3 | 1904.7 | 1.4 |
| 3295 | Survival of the Fittest | 6 | completed | 1905.9 | 1908.1 | 2.1 |
| 5420 | Fights of Passage | 6 | completed | 1908.9 | 1910.7 | 1.8 |
| 3177 | Garr Wrestler | 6 | completed | 1911.5 | 2008.9 | 97.4 |
| 3297 | Eaten! | 7 | completed | 2009.5 | 2012.3 | 2.8 |
| 3316 | Blasphemous Moodies | 7 | completed | 2013.9 | 2014.9 | 1.0 |
| 3302 | Mojo Moodies | 7 | completed | 2015.5 | 2120.9 | 105.5 |
| 3304 | Tamolo's Necromojo | 7 | completed | 2121.6 | 2132.2 | 10.6 |
| 5799 | The Staff and the Shaman | 7 | completed | 2132.9 | 2133.9 | 1.0 |
| 5444 | Explosive Mammodin | 7 | completed | 2135.0 | 2145.6 | 10.7 |
| 3179 | Totem Raider | 7 | completed | 2146.7 | 2155.4 | 8.7 |
| 6334 | Surface-to-Air | 7 | completed | 2156.6 | 2160.3 | 3.7 |
| 6485 | Unstable Accelerite | 7 | completed | 2162.4 | 2167.9 | 5.5 |
| 6593 | Spirits To Tend | 7 | completed | 2170.6 | 2187.4 | 16.8 |
| 6592 | Mouths To Feed  | 7 | completed | 2188.0 | 2251.3 | 63.3 |
| 6594 | Hearts To Grow | 7 | completed | 2252.1 | 2261.0 | 8.9 |
| 6779 | No Refunds | 7 | completed | 2262.2 | 2264.8 | 2.6 |
| 6601 | Veggie Launcher | 7 | completed | 2265.4 | 2271.0 | 5.5 |
| 6807 | Before the Storm | 7 | completed | 2273.4 | 2274.0 | 0.6 |
| 6587 | All In Good Faith | 7 | completed | 2274.7 | 2287.0 | 12.3 |
| 6588 | Fair Trade | 7 | completed | 2287.9 | 2290.6 | 2.7 |
| 6589 | Treacherous Territory | 7 | completed | 2291.7 | 2293.2 | 1.4 |
| 6590 | The Cruel and the Credulous | 7 | completed | 2293.8 | 2311.3 | 17.5 |
| 6591 | The Face of Justice | 7 | accepted | 2311.9 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 2325.7 | 2326.3 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 2327.0 | 2346.7 | 19.7 |
| 6582 | Dangerous Highlands | 8 | completed | 2347.5 | 2558.2 | 210.8 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 2559.0 | 2571.6 | 12.6 |
| 6581 | Better Than This | 8 | completed | 2572.4 | 2598.9 | 26.5 |
| 6599 | Shrine of the Masters | 8 | completed | 2600.1 | 2600.7 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 2601.9 | 2604.0 | 2.1 |
| 3369 | Clanlord Makaza | 8 | completed | 2605.5 | 2606.1 | 0.6 |
| 5943 | Scout Jagged Rock | 8 | completed | 2606.7 | 2607.8 | 1.1 |
| 5606 | Soften Them Up | 8 | completed | 2608.4 | 2681.7 | 73.3 |
| 5607 | Capture the Mercenary | 8 | completed | 2682.3 | 2688.7 | 6.4 |
| 5608 | What's Mine is Mine | 8 | completed | 2690.2 | 2736.3 | 46.0 |
| 3163 | A Captive Audience | 8 | completed | 2737.8 | 2740.5 | 2.7 |
| 3347 | Arrival of the Luminai | 8 | completed | 2741.1 | 2741.9 | 0.8 |
| 3162 | Communications Blackout | 8 | completed | 2742.8 | 2746.2 | 3.4 |
| 3160 | Cornered Prey | 8 | completed | 2746.8 | 2773.0 | 26.2 |
| 3507 | Chua Troubles | 9 | completed | 2774.6 | 2775.8 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 2776.4 | 2777.4 | 1.0 |
| 5714 | Turn Up the Heat | 9 | completed | 2778.0 | 2944.2 | 166.2 |
| 5758 | Mitey Infestation | 9 | completed | 2944.9 | 3086.4 | 141.6 |
| 5752 | Breaking Eggs | 9 | completed | 3087.1 | 3107.1 | 20.0 |
| 5751 | Venom Sacs | 9 | completed | 3107.7 | 3240.1 | 132.4 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 3241.6 | 3258.4 | 16.8 |
| 5693 | Into the Lab Below | 9 | completed | 3259.2 | 3262.4 | 3.3 |
| 5698 | Terminite Tissue Trial | 9 | completed | 3263.0 | 3389.0 | 126.0 |
| 5694 | Fragments of the Past | 9 | completed | 3390.6 | 3421.9 | 31.3 |
| 5695 | Powering the Fail-Safe | 9 | completed | 3422.5 | 3429.4 | 6.9 |
| 5696 | Terminated! | 9 | completed | 3430.0 | 3439.2 | 9.2 |
| 5625 | Small Modifications | 9 | completed | 3440.6 | 3518.2 | 77.7 |
| 5626 | The Carnivorizor | 9 | completed | 3518.9 | 3560.8 | 41.9 |
| 5627 | Rogue Razortails | 9 | completed | 3561.5 | 3568.8 | 7.3 |
| 5628 | Huge Success! | 9 | completed | 3569.5 | 3584.6 | 15.2 |
| 7016 |  | 9 | completed | 3586.0 | 3587.2 | 1.2 |
| 6890 | Lost In The Woods | 9 | completed | 3588.5 | 3597.4 | 8.8 |
| 6887 | Out For Lunch | 9 | completed | 3598.2 | 3606.9 | 8.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 3608.7 | 3785.9 | 177.2 |
| 6891 | Bug Zapper | 9 | completed | 3786.5 | 3791.7 | 5.2 |
| 6892 | Pincer Business | 9 | completed | 3792.3 | 3794.9 | 2.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 3795.5 | 3801.9 | 6.4 |
| 6597 | Raving Ravenok | 9 | completed | 3804.0 | 3813.3 | 9.4 |
| 6598 | A Bad Snog | 9 | completed | 3815.5 | 3973.2 | 157.7 |
| 6893 | Egg-Septional Coordination | 9 | completed | 3975.4 | 3999.4 | 24.0 |
| 6908 | Exciting Discoveries | 10 | completed | 4000.4 | 4001.5 | 1.1 |
| 6910 | The Datacube Tells All | 10 | completed | 4002.2 | 4104.6 | 102.4 |
| 6911 | Creepy Origins | 10 | completed | 4105.3 | 4112.9 | 7.6 |
| 6912 | Lost in Translation | 10 | completed | 4113.5 | 4133.2 | 19.7 |
| 6913 | Seeing is Believing | 10 | completed | 4133.8 | 4168.6 | 34.7 |
| 6916 | Ultrasonic Barriers | 10 | completed | 4170.5 | 4182.9 | 12.4 |
| 6914 | Security Protocol | 10 | completed | 4183.5 | 4274.7 | 91.2 |
| 6915 | Antiquities Below the Soil | 10 | completed | 4275.5 | 4302.0 | 26.5 |
| 6917 | Power It Up | 10 | completed | 4302.6 | 4324.4 | 21.8 |
| 6918 | Unnatural Selection | 10 | completed | 4326.1 | 4514.0 | 187.9 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 4515.2 | 4515.8 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 4518.4 | 4519.8 | 1.3 |
| 5510 | Diplomatic Preparations | 10 | completed | 4520.4 | 4597.6 | 77.2 |
| 5511 | Hostile Negotiations | 10 | completed | 4598.2 | 4603.9 | 5.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 4604.8 | 4605.7 | 0.8 |
| 5517 | Autarka's Response | 10 | completed | 4606.3 | 4756.8 | 150.5 |
| 5519 | Picking up the Pieces  | 10 | completed | 4757.4 | 4769.0 | 11.5 |
| 5513 | Challenge the Strongest | 10 | completed | 4769.9 | 4895.7 | 125.7 |
| 5514 | Innovative Methods | 10 | completed | 4896.3 | 4910.2 | 13.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 4910.8 | 4926.8 | 16.0 |
| 5632 | Cause and Defect | 10 | completed | 4928.0 | 4949.8 | 21.8 |
| 5688 | Zamm in a Jam | 10 | completed | 4950.7 | 5167.2 | 216.5 |
| 3509 | An Aurin Infestation | 11 | completed | 5167.9 | 5209.1 | 41.2 |
| 5633 | Into the Wild | 11 | completed | 5209.7 | 5216.7 | 7.0 |
| 5634 | Wildwood Terraformer | 11 | completed | 5217.4 | 5245.2 | 27.8 |
| 5650 | The Guardian of the Grove | 11 | completed | 5246.3 | 5299.6 | 53.3 |
| 5521 | Primal Air Energies | 11 | completed | 5300.9 | 5315.7 | 14.8 |
| 5520 | Demoralize Them | 11 | completed | 5316.3 | 5336.5 | 20.2 |
| 3645 |  | 11 | accepted | 5337.8 |  |  |
| 7047 | Mine Control | 11 | completed | 5339.0 | 5353.5 | 14.5 |
| 7031 | Augmentations for Analysis | 11 | completed | 5354.4 | 5362.5 | 8.0 |
| 6885 | Language of the Gods | 11 | completed | 5363.4 | 5375.6 | 12.2 |
| 6878 | Deciphering the Unknown | 11 | completed | 5376.6 | 5380.1 | 3.4 |
| 6879 | Blackout | 11 | completed | 5380.7 | 5419.4 | 38.6 |
| 6884 | Keep Them Separated | 11 | completed | 5420.0 | 5533.5 | 113.5 |
| 6880 | Fade from Black | 11 | completed | 5534.4 | 5566.0 | 31.6 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 5566.6 | 5597.7 | 31.1 |
| 6882 | Blinding Light | 11 | accepted | 5598.4 |  |  |
| 6656 | Baiting the Giant | 12 | completed | 5622.4 | 5641.9 | 19.5 |
| 6648 | A Vigilant Defense | 12 | completed | 5642.9 | 5649.4 | 6.5 |
| 6649 | Into the Woods | 12 | completed | 5650.1 | 5660.2 | 10.1 |
| 6650 | Scientific Method | 12 | completed | 5660.8 | 5759.2 | 98.4 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 5760.5 | 5770.8 | 10.3 |
| 6814 | Delayed Delivery | 12 | completed | 5771.4 | 5772.6 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 5773.3 | 5806.5 | 33.2 |
| 6652 | Planned Fallout | 12 | completed | 5807.2 | 5843.8 | 36.6 |
| 6806 | Quarantine Enforcement | 12 | completed | 5844.5 | 5908.1 | 63.7 |
| 6653 | The Antidote | 12 | completed | 5908.8 | 5920.9 | 12.1 |
| 6737 | An Act of Aggression | 12 | completed | 5922.1 | 5988.2 | 66.1 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 5989.0 | 5989.7 | 0.7 |
| 6612 | Sobering Up | 12 | completed | 5990.4 | 6001.4 | 11.1 |
| 6615 | Ravenok Menace | 12 | completed | 6002.1 | 6087.2 | 85.2 |
| 6613 | Locating the Crash Site | 12 | completed | 6087.9 | 6102.0 | 14.1 |
| 6617 | Identifying the Deceased | 12 | completed | 6102.6 | 6130.4 | 27.8 |
| 6644 | Copperworth Village | 12 | completed | 6131.1 | 6142.8 | 11.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 6143.4 | 6199.9 | 56.5 |
| 6734 | Knock Knock | 12 | completed | 6200.6 | 6211.9 | 11.4 |
| 6632 | Tall Tales | 12 | completed | 6212.8 | 6213.8 | 1.0 |
| 6636 | Ikthian Insights | 12 | completed | 6214.5 | 6241.8 | 27.3 |
| 6634 | Unidentified Flying Object | 12 | completed | 6242.5 | 6249.5 | 7.0 |
| 6635 | Dead End | 12 | completed | 6251.0 | 6326.4 | 75.4 |
| 6616 | Scaring the Scavengers | 12 | completed | 6327.5 | 6339.7 | 12.1 |
| 6037 | Firewalker SOS | 12 | completed | 6340.9 | 6365.6 | 24.7 |
| 6045 | Hunting the Mercenary | 12 | completed | 6366.3 | 6377.1 | 10.8 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 6377.8 | 6420.2 | 42.4 |
| 6047 | The Root of Treachery | 12 | completed | 6420.9 | 6424.5 | 3.6 |
| 6052 | Up in Flames | 12 | achieved | 6425.5 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 6443.6 | 6500.8 | 57.2 |
| 5881 | Conservation Efforts | 12 | completed | 6501.5 | 6513.3 | 11.9 |
| 5911 | Lost Mammodin | 12 | completed | 6514.0 | 6519.3 | 5.3 |
| 5914 | Delivering the Bad News | 12 | completed | 6520.0 | 6534.0 | 14.0 |
| 5915 | Poacher Hunt | 12 | completed | 6534.7 | 6537.6 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 6538.2 | 6608.7 | 70.4 |
| 5922 | What Must Be Done | 12 | achieved | 6609.4 |  |  |
| 3622 | A Grave Threat | 13 | completed | 6621.5 | 6622.4 | 0.9 |
| 5883 | Honor the Dead | 13 | completed | 6623.1 | 6634.3 | 11.2 |
| 5925 | A Meeting in Darkness | 13 | achieved | 6634.9 |  |  |
| 3655 | Collecting Bones | 13 | completed | 6643.1 | 6663.5 | 20.4 |
| 3651 | Stick It to Them! | 13 | achieved | 6664.4 |  |  |
| 5916 | Emergency Support | 13 | completed | 6832.6 | 6834.5 | 1.9 |
| 5917 | Getting the Band Back Together | 13 | completed | 6835.2 | 6840.6 | 5.4 |
| 5972 | Find Lady Zin | 13 | completed | 6841.3 | 6841.9 | 0.6 |
| 5918 | Eldan Decryption | 13 | completed | 6842.6 | 6849.9 | 7.3 |
| 5919 | Hostile Acquisitions | 13 | completed | 6850.6 | 6860.9 | 10.3 |
| 5920 | Unlocking the Gate | 13 | achieved | 6861.6 |  |  |
| 5952 | Lost to the Tar Pits | 13 | completed | 6866.5 | 6867.1 | 0.6 |
| 5941 | No Good Deed... | 13 | completed | 6867.9 | 6868.5 | 0.6 |
| 5988 | Swallowed Supplies | 13 | achieved | 6869.4 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| teleport_failed | 3 | 10069  | a GM teleport was refused | stepping onto teleporter 71103 gave no ServerChangeWorld | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 10069 Support Training: Tanking | the objective didn't advance in three tries | {:training_room, 4820}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| unsupported_objective | 1 | 6882 Blinding Light | an objective type nothing drives | {:unsupported, "objective type 5, data 3989, TargetGroup 0"}; objective text: "Leave the Recombination Chamber"; progress 0/1 after 1 attempts (0 s last) |  |
| turn_in_refused | 1 | 6052 Up in Flames | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5922 What Must Be Done | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5925 A Meeting in Darkness | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 3651 Stick It to Them! | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |
| turn_in_refused | 1 | 5920 Unlocking the Gate | the server didn't complete the quest | ServerGenericError ItemInventoryFull: the rewards take 1 slots, 0 free after making room |  |

## Counters

- action_set_in_combat: 6
- action_set_updates: 10
- activations: 444
- amps_taken: 12
- bags_equipped: 1
- bags_full: 435
- cast_refused_0x35: 499
- cast_refused_0xB6: 237
- cast_refused_0xD: 76
- cast_refused_0xF: 13
- casts: 5338
- client_packets_received: 259448
- combat_log_entries: 13221
- csi_answered: 75
- deaths: 4
- doors: 47
- equipped_upgrades: 27
- events_not_started: 1
- fight_notes: 2
- fight_seconds: 3178
- fight_secs_futile: 20
- fight_secs_killed: 3158
- fights_futile: 2
- fights_killed: 399
- fights_unfinished: 2
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 1
- items_discarded: 268
- items_sold: 78
- junk_deleted: 192
- kills: 399
- loot_granted: 814
- loot_offered: 814
- objective_attempts: 351
- path_missions_completed: 3
- path_missions_tried: 3
- purchases: 1
- quest_abilities_granted: 8
- quest_abilities_removed: 8
- quest_ability_casts: 34
- quests_completed: 188
- repairs: 1
- retreats: 1
- server_warnings_by_tag: {'Ability': 6, 'Instance': 3, 'Terrain': 1}
- spells_started: 13650
- teleports: 52
- time_combat_s: 3379
- time_dialog_s: 124
- time_housekeeping_s: 71
- time_loot_s: 331
- time_overhead_s: 568
- time_pump_s: 6897
- time_recover_s: 840
- time_side_s: 131
- time_stuck_s: 73
- time_travel_s: 385
- time_using_s: 1211
- turn_in_room_made: 8
- vacuums: 389
- xp_kill: 29901
- xp_kill_events: 406
- xp_other: 456
- xp_quest: 69547
- xp_rest_bonus: 0
- zone_changes: 369
