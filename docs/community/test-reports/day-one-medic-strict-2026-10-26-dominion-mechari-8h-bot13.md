# Day one: medic (Dominion, mechari), strict mode, 2026-10-26

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `0efc6045` |
| Race | mechari |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 19491.1 s (budget 28800 s) |
| Quests | 180 completed of 183 attempted |
| Deaths | 4 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=mechari DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 9.0 |
| 4 | 904.0 |
| 5 | 2077.7 |
| 6 | 3212.7 |
| 7 | 4520.5 |
| 8 | 5489.1 |
| 9 | 6978.2 |
| 10 | 8897.6 |
| 11 | 10061.2 |
| 12 | 11840.0 |
| 13 | 14842.2 |
| 14 | 17009.5 |
| 15 | 19490.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 13.1 | 148.7 | 135.6 |
| 5856 | Find Artemis Zin | 3 | completed | 149.3 | 310.1 | 160.8 |
| 5857 | Eldan Insecurity | 3 | completed | 310.6 | 414.9 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 415.4 | 555.9 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 556.5 | 613.6 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 614.2 | 615.6 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 616.8 | 647.6 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 673.7 | 698.8 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 734.9 | 735.4 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 783.0 | 783.5 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 801.0 | 903.8 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 905.3 | 905.9 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 907.0 | 1162.2 | 255.2 |
| 5860 | Automated Repairs | 4 | completed | 1162.9 | 1313.7 | 150.7 |
| 5959 | The Key to Power | 4 | completed | 1314.2 | 1555.1 | 240.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 1556.0 | 1556.8 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1557.3 | 1559.0 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1560.1 | 1721.9 | 161.8 |
| 5865 | Lost in the Fog | 5 | completed | 1723.9 | 1913.0 | 189.1 |
| 5864 | Unwelcome Guests | 5 | completed | 1936.4 | 2090.4 | 154.0 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2114.6 | 2134.2 | 19.6 |
| 5866 | A Daring Escape | 5 | completed | 2191.1 | 2716.2 | 525.1 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2738.7 | 2897.5 | 158.8 |
| 6602 | First Impressions | 6 | completed | 2905.6 | 2924.8 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 2925.4 | 3361.4 | 436.0 |
| 6607 | Heightened Security | 6 | completed | 2940.0 | 3068.5 | 128.5 |
| 6608 | Building Up the Mission | 6 | completed | 3080.3 | 3292.1 | 211.8 |
| 6609 | Mysteries from the Lake | 6 | completed | 3304.9 | 3351.1 | 46.2 |
| 6604 | Vigilance | 6 | completed | 3366.5 | 3454.7 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 3455.3 | 3565.2 | 109.9 |
| 6606 | Recognition of Faith | 6 | completed | 3579.9 | 3690.1 | 110.2 |
| 10074 | Support Training: Healing | 6 | completed | 3711.5 | 3732.0 | 20.5 |
| 6785 | Boon of Hydris | 6 | completed | 3758.8 | 3780.6 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 3781.9 | 3959.1 | 177.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 3978.3 | 4039.1 | 60.8 |
| 9453 | Venture into Deradune! | 6 | completed | 4200.0 | 4329.1 | 129.1 |
| 3165 | Bloodrush | 6 | completed | 4329.7 | 4499.0 | 169.2 |
| 3167 | Scent of Blood | 6 | completed | 4521.3 | 4629.3 | 108.1 |
| 3170 | Blood for Blood | 6 | completed | 4629.9 | 4666.4 | 36.5 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4693.0 | 4751.0 | 58.1 |
| 3395 | A Skull Without a Home | 6 | completed | 4755.0 | 4763.1 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 4763.7 | 4768.8 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 4776.0 | 4783.8 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 4799.4 | 4824.5 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4843.4 | 4845.9 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 4869.2 | 4900.9 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 4931.1 | 4934.0 | 2.9 |
| 3177 | Garr Wrestler | 6 | completed | 4952.3 | 5068.8 | 116.5 |
| 3297 | Eaten! | 7 | completed | 5075.6 | 5149.8 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 5175.8 | 5218.1 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 5218.7 | 5388.3 | 169.6 |
| 3304 | Tamolo's Necromojo | 7 | completed | 5388.9 | 5488.9 | 100.0 |
| 5799 | The Staff and the Shaman | 7 | completed | 5489.7 | 5532.4 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 5576.9 | 5641.6 | 64.7 |
| 3179 | Totem Raider | 7 | completed | 5651.5 | 5714.8 | 63.3 |
| 6334 | Surface-to-Air | 7 | completed | 5773.1 | 5825.7 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 5899.8 | 5970.0 | 70.3 |
| 6593 | Spirits To Tend | 7 | completed | 6006.4 | 6059.3 | 52.9 |
| 6592 | Mouths To Feed  | 7 | completed | 6064.9 | 6226.9 | 162.0 |
| 6594 | Hearts To Grow | 7 | completed | 6240.7 | 6273.2 | 32.6 |
| 6779 | No Refunds | 7 | completed | 6308.0 | 6322.2 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 6322.8 | 6368.1 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 6419.0 | 6431.3 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 6431.9 | 6524.4 | 92.5 |
| 6588 | Fair Trade | 7 | completed | 6525.2 | 6698.2 | 173.0 |
| 6589 | Treacherous Territory | 7 | completed | 6753.9 | 6755.9 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6756.6 | 6855.4 | 98.8 |
| 6591 | The Face of Justice | 7 | completed | 6856.0 | 6863.3 | 7.3 |
| 6600 | The Weight of Victory | 7 | completed | 6887.3 | 6887.9 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 6904.3 | 6978.1 | 73.8 |
| 6582 | Dangerous Highlands | 8 | completed | 6979.0 | 7154.4 | 175.4 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 7156.0 | 7229.1 | 73.1 |
| 6581 | Better Than This | 8 | completed | 7231.1 | 7308.4 | 77.2 |
| 6599 | Shrine of the Masters | 8 | completed | 7340.2 | 7340.8 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 7342.1 | 7464.0 | 122.0 |
| 6577 | Unfortunate Force | 8 | accepted | 7464.6 |  |  |
| 6576 | The Storm's Power | 8 | completed | 7465.3 | 7654.1 | 188.8 |
| 6580 | More than Clay Jars | 8 | completed | 7656.3 | 7770.8 | 114.5 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 7773.0 | 7906.3 | 133.3 |
| 5501 | Dark Moodie Magic | 8 | completed | 7907.6 | 7915.2 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 7926.2 | 7944.4 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 7945.0 | 8008.3 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 8008.9 | 8172.3 | 163.4 |
| 5607 | Capture the Mercenary | 8 | completed | 8173.0 | 8238.3 | 65.3 |
| 5608 | What's Mine is Mine | 8 | completed | 8264.7 | 8339.1 | 74.5 |
| 3163 | A Captive Audience | 8 | completed | 8365.2 | 8370.3 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 8370.9 | 8382.1 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 8393.3 | 8402.5 | 9.2 |
| 3160 | Cornered Prey | 8 | completed | 8403.1 | 8489.3 | 86.2 |
| 3507 | Chua Troubles | 9 | completed | 8524.3 | 8587.4 | 63.2 |
| 5692 | Terminite Containment | 9 | completed | 8590.7 | 8618.8 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 8619.4 | 8897.5 | 278.1 |
| 5758 | Mitey Infestation | 9 | completed | 8899.1 | 9081.8 | 182.7 |
| 5752 | Breaking Eggs | 9 | completed | 9084.4 | 9161.5 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 9162.2 | 9357.9 | 195.7 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 9372.7 | 9428.5 | 55.8 |
| 5693 | Into the Lab Below | 9 | completed | 9454.3 | 9507.9 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 9508.7 | 9661.0 | 152.4 |
| 5694 | Fragments of the Past | 9 | completed | 9687.6 | 9760.3 | 72.8 |
| 5695 | Powering the Fail-Safe | 9 | completed | 9761.0 | 9853.3 | 92.3 |
| 5696 | Terminated! | 9 | completed | 9854.0 | 9924.9 | 70.9 |
| 5625 | Small Modifications | 9 | completed | 9926.4 | 10061.2 | 134.8 |
| 5626 | The Carnivorizor | 9 | completed | 10062.0 | 10114.5 | 52.5 |
| 5627 | Rogue Razortails | 9 | completed | 10115.4 | 10150.0 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 10150.7 | 10225.0 | 74.3 |
| 7016 |  | 9 | completed | 10282.2 | 10318.7 | 36.5 |
| 6890 | Lost In The Woods | 9 | completed | 10320.0 | 10398.1 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 10398.7 | 10450.3 | 51.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 10459.7 | 10751.6 | 291.8 |
| 6891 | Bug Zapper | 9 | completed | 10752.2 | 10772.4 | 20.2 |
| 6892 | Pincer Business | 9 | completed | 10773.2 | 10796.5 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 10797.1 | 10898.4 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 10911.6 | 11029.9 | 118.3 |
| 6598 | A Bad Snog | 9 | completed | 11050.4 | 11284.4 | 234.1 |
| 6893 | Egg-Septional Coordination | 9 | completed | 11325.8 | 11395.6 | 69.7 |
| 6908 | Exciting Discoveries | 10 | completed | 11425.6 | 11472.1 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 11472.8 | 11622.5 | 149.6 |
| 6911 | Creepy Origins | 10 | completed | 11623.1 | 11707.4 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 11708.1 | 11840.0 | 132.0 |
| 6913 | Seeing is Believing | 10 | completed | 11840.9 | 12052.3 | 211.4 |
| 6916 | Ultrasonic Barriers | 10 | completed | 12058.1 | 12146.2 | 88.1 |
| 6914 | Security Protocol | 10 | completed | 12146.9 | 12283.3 | 136.4 |
| 6915 | Antiquities Below the Soil | 10 | completed | 12285.6 | 12464.1 | 178.6 |
| 6917 | Power It Up | 10 | completed | 12465.1 | 12561.1 | 96.0 |
| 6918 | Unnatural Selection | 10 | completed | 12619.3 | 12981.1 | 361.9 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 12982.5 | 12983.1 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 12998.4 | 13000.3 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 13001.0 | 13280.3 | 279.3 |
| 5511 | Hostile Negotiations | 10 | completed | 13280.9 | 13355.6 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 13356.4 | 13375.9 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 13376.5 | 13734.6 | 358.0 |
| 5519 | Picking up the Pieces  | 10 | completed | 13735.2 | 13849.8 | 114.6 |
| 5513 | Challenge the Strongest | 10 | completed | 13868.7 | 14083.9 | 215.3 |
| 5514 | Innovative Methods | 10 | completed | 14085.4 | 14242.5 | 157.2 |
| 5515 | Secrets of the Falkrin | 10 | completed | 14243.7 | 14414.4 | 170.7 |
| 5632 | Cause and Defect | 10 | completed | 14444.1 | 14617.1 | 173.0 |
| 5688 | Zamm in a Jam | 10 | completed | 14641.6 | 14936.7 | 295.2 |
| 3509 | An Aurin Infestation | 11 | completed | 14939.5 | 15009.6 | 70.0 |
| 5633 | Into the Wild | 11 | completed | 15010.2 | 15107.2 | 97.0 |
| 5634 | Wildwood Terraformer | 11 | completed | 15107.8 | 15270.4 | 162.6 |
| 5650 | The Guardian of the Grove | 11 | completed | 15299.3 | 15336.6 | 37.3 |
| 5521 | Primal Air Energies | 11 | completed | 15389.6 | 15502.8 | 113.2 |
| 5520 | Demoralize Them | 11 | completed | 15504.0 | 15673.9 | 169.9 |
| 3645 |  | 11 | accepted | 15675.2 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 15676.4 |  |  |
| 6885 | Language of the Gods | 11 | completed | 15813.7 | 15988.9 | 175.1 |
| 7031 | Augmentations for Analysis | 11 | completed | 16002.2 | 16058.0 | 55.8 |
| 7047 | Mine Control | 11 | completed | 16077.1 | 16111.8 | 34.7 |
| 6656 | Baiting the Giant | 12 | completed | 16129.1 | 16242.6 | 113.6 |
| 6648 | A Vigilant Defense | 12 | completed | 16279.0 | 16298.6 | 19.7 |
| 6649 | Into the Woods | 12 | completed | 16299.3 | 16399.4 | 100.1 |
| 6650 | Scientific Method | 12 | completed | 16400.1 | 16601.9 | 201.9 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 16626.4 | 16701.5 | 75.2 |
| 6814 | Delayed Delivery | 12 | completed | 16702.3 | 16703.5 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 16704.8 | 16785.1 | 80.3 |
| 6652 | Planned Fallout | 12 | completed | 16785.8 | 16915.2 | 129.4 |
| 6806 | Quarantine Enforcement | 12 | completed | 16916.0 | 17014.6 | 98.7 |
| 6653 | The Antidote | 12 | completed | 17015.3 | 17156.0 | 140.7 |
| 6737 | An Act of Aggression | 12 | completed | 17197.5 | 17289.8 | 92.3 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 17290.4 | 17305.6 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 17306.3 | 17386.6 | 80.4 |
| 6615 | Ravenok Menace | 12 | completed | 17387.3 | 17520.0 | 132.7 |
| 6613 | Locating the Crash Site | 12 | completed | 17520.9 | 17636.4 | 115.5 |
| 6617 | Identifying the Deceased | 12 | completed | 17637.1 | 17795.7 | 158.6 |
| 6644 | Copperworth Village | 12 | completed | 17796.4 | 17871.1 | 74.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 17871.7 | 17969.9 | 98.2 |
| 6734 | Knock Knock | 12 | completed | 17970.5 | 17980.2 | 9.7 |
| 6632 | Tall Tales | 12 | completed | 17981.0 | 18037.4 | 56.3 |
| 6636 | Ikthian Insights | 12 | completed | 18038.0 | 18113.6 | 75.6 |
| 6634 | Unidentified Flying Object | 12 | completed | 18114.3 | 18210.7 | 96.4 |
| 6635 | Dead End | 12 | completed | 18218.5 | 18411.4 | 192.9 |
| 6616 | Scaring the Scavengers | 12 | completed | 18465.5 | 18562.6 | 97.1 |
| 6037 | Firewalker SOS | 12 | completed | 18563.9 | 18597.3 | 33.5 |
| 6045 | Hunting the Mercenary | 12 | completed | 18598.0 | 18706.3 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 18707.1 | 18782.1 | 75.0 |
| 6047 | The Root of Treachery | 12 | completed | 18807.9 | 18900.8 | 92.9 |
| 6052 | Up in Flames | 12 | completed | 18942.7 | 18995.2 | 52.5 |
| 5924 | A Shocking Solution | 12 | completed | 18998.7 | 19094.0 | 95.3 |
| 5881 | Conservation Efforts | 12 | completed | 19095.9 | 19200.6 | 104.7 |
| 5911 | Lost Mammodin | 12 | completed | 19201.3 | 19236.5 | 35.3 |
| 5914 | Delivering the Bad News | 12 | completed | 19237.2 | 19352.7 | 115.5 |
| 5915 | Poacher Hunt | 12 | completed | 19353.4 | 19356.2 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 19356.9 | 19490.6 | 133.7 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |

## Counters

- action_set_updates: 11
- activations: 421
- amps_taken: 12
- attackers_cleared: 89
- bags_equipped: 2
- bags_full: 87
- cast_refused_0x33: 512
- cast_refused_0xA7: 46
- cast_refused_0xB6: 5
- cast_refused_0xD: 484
- casts: 3140
- client_packets_received: 273441
- combat_log_entries: 10805
- csi_answered: 68
- deaths: 4
- doors: 32
- equipped_upgrades: 29
- events_not_started: 1
- fight_notes: 14
- fight_seconds: 2526
- fight_secs_died: 8
- fight_secs_futile: 174
- fight_secs_goal: 0
- fight_secs_killed: 2207
- fight_secs_timeout: 120
- fight_secs_unproven: 17
- fights_died: 1
- fights_futile: 10
- fights_goal: 1
- fights_killed: 442
- fights_timeout: 2
- fights_unfinished: 15
- fights_unproven: 1
- group_quests_skipped: 9
- heals_cast: 138
- holdouts_ended: 3
- holocrypt_wakes: 2
- items_discarded: 344
- items_sold: 71
- junk_deleted: 254
- kills: 442
- loot_granted: 1022
- loot_offered: 1027
- metres_straight: 131522.38739410185
- metres_walked: 131522.38739409097
- objective_attempts: 325
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 3
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 180
- rest_heals: 30
- retreats: 1
- server_warnings_by_tag: {'Terrain': 1, 'ZoneChange': 34, 'ZoneMap': 1}
- spell_cast_notes: 7
- spells_started: 17014
- taxi_flights: 3
- taxi_gate_other_world: 2
- taxi_no_margin: 7
- taxi_no_no_node_near_target: 302
- taxi_no_no_unlocked_nodes: 85
- taxi_no_no_vendor_in_reach: 345
- taxi_notes: 80
- taxi_s: 309
- teleports: 52
- time_combat_s: 2783
- time_dialog_s: 146
- time_housekeeping_s: 81
- time_loot_s: 372
- time_overhead_s: 414
- time_pump_s: 19207
- time_recover_s: 362
- time_side_s: 127
- time_stuck_s: 17
- time_travel_s: 14072
- time_using_s: 1135
- training_room_entries: 1
- travel_calls: 744
- turn_in_room_made: 0
- units_credited: 440
- units_missed: 2
- vacuums: 451
- xp_kill: 34333
- xp_kill_events: 513
- xp_other: 456
- xp_quest: 65362
- xp_rest_bonus: 0
- zone_changes: 358
