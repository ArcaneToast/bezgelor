# Day one: warrior (Dominion), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `addfa88b` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 23360.9 s (budget 28800 s) |
| Quests | 179 completed of 182 attempted |
| Deaths | 12 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.4 |
| 4 | 619.3 |
| 5 | 2595.3 |
| 6 | 3796.8 |
| 7 | 4953.6 |
| 8 | 6216.7 |
| 9 | 7794.2 |
| 10 | 10553.8 |
| 11 | 12403.6 |
| 12 | 14523.5 |
| 13 | 17105.5 |
| 14 | 20414.5 |
| 15 | 23360.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10089 | The Exploration Society | 3 | completed | 8.8 | 9.3 | 0.6 |
| 10087 | The Dominion Legions | 3 | completed | 10.2 | 10.7 | 0.6 |
| 10090 | The Settlement Authority | 3 | completed | 11.4 | 12.0 | 0.6 |
| 10088 | The Royal Collegium | 3 | completed | 12.6 | 13.2 | 0.6 |
| 6780 | Lighting the Way | 3 | completed | 14.9 | 176.1 | 161.2 |
| 5856 | Find Artemis Zin | 3 | completed | 176.6 | 315.7 | 139.1 |
| 5857 | Eldan Insecurity | 3 | completed | 316.3 | 420.6 | 104.3 |
| 5867 | Rerouting Power | 3 | completed | 421.1 | 561.7 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 562.2 | 619.3 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 620.1 | 621.4 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 622.6 | 653.4 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 679.6 | 704.6 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 740.7 | 741.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 788.8 | 789.4 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 806.9 | 909.7 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 911.1 | 911.7 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 912.8 | 1138.0 | 225.2 |
| 5860 | Automated Repairs | 4 | completed | 1138.7 | 1289.5 | 150.8 |
| 5959 | The Key to Power | 4 | completed | 1290.1 | 1639.4 | 349.3 |
| 5861 | Unlocking Knowledge | 4 | completed | 1640.0 | 1640.8 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1641.4 | 1643.0 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1644.1 | 2030.5 | 386.4 |
| 5865 | Lost in the Fog | 5 | completed | 2031.9 | 2718.6 | 686.8 |
| 5864 | Unwelcome Guests | 5 | completed | 2742.3 | 2922.8 | 180.5 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2941.0 | 2960.6 | 19.6 |
| 5866 | A Daring Escape | 5 | completed | 3017.5 | 3470.4 | 452.9 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3493.8 | 3652.0 | 158.1 |
| 6602 | First Impressions | 6 | completed | 3660.0 | 3679.3 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3679.9 | 4152.6 | 472.7 |
| 6607 | Heightened Security | 6 | completed | 3694.5 | 3832.2 | 137.7 |
| 6608 | Building Up the Mission | 6 | completed | 3844.2 | 4083.2 | 239.0 |
| 6609 | Mysteries from the Lake | 6 | completed | 4096.0 | 4142.3 | 46.3 |
| 6604 | Vigilance | 6 | completed | 4157.7 | 4246.0 | 88.3 |
| 6605 | Against All Odds | 6 | completed | 4246.6 | 4356.7 | 110.1 |
| 6606 | Recognition of Faith | 6 | completed | 4371.4 | 4481.6 | 110.2 |
| 9874 | Expedition: Lost in the Ring | 6 | accepted | 4501.0 |  |  |
| 9453 | Venture into Deradune! | 6 | completed | 4521.9 | 4650.7 | 128.8 |
| 3165 | Bloodrush | 6 | completed | 4651.3 | 4819.2 | 167.9 |
| 3167 | Scent of Blood | 6 | completed | 4841.3 | 4953.6 | 112.3 |
| 3170 | Blood for Blood | 6 | completed | 4954.4 | 4986.9 | 32.5 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 5013.7 | 5071.8 | 58.0 |
| 3395 | A Skull Without a Home | 6 | completed | 5075.8 | 5083.8 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 5084.4 | 5089.5 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 5096.7 | 5104.6 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 5120.2 | 5145.3 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5161.3 | 5163.9 | 2.6 |
| 10037 | Support Training: Tanking | 6 | completed | 5167.6 | 5251.7 | 84.1 |
| 3295 | Survival of the Fittest | 6 | completed | 5277.2 | 5308.9 | 31.6 |
| 5420 | Fights of Passage | 6 | completed | 5339.1 | 5342.0 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 5360.3 | 5603.6 | 243.3 |
| 6785 | Boon of Hydris | 6 | completed | 5894.7 | 5916.6 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 5917.8 | 6119.0 | 201.2 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 6138.1 | 6199.0 | 60.9 |
| 6779 | No Refunds | 7 | completed | 6202.3 | 6216.7 | 14.4 |
| 6601 | Veggie Launcher | 7 | completed | 6217.4 | 6262.7 | 45.4 |
| 6807 | Before the Storm | 7 | completed | 6313.5 | 6325.8 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 6326.4 | 6721.1 | 394.7 |
| 6592 | Mouths To Feed  | 7 | completed | 6425.8 | 6602.8 | 177.0 |
| 6593 | Spirits To Tend | 7 | completed | 6608.9 | 6662.0 | 53.1 |
| 6594 | Hearts To Grow | 7 | completed | 6680.4 | 6712.9 | 32.5 |
| 6588 | Fair Trade | 7 | completed | 6721.9 | 6894.9 | 173.0 |
| 6589 | Treacherous Territory | 7 | completed | 6950.7 | 6952.7 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6953.3 | 7052.2 | 98.8 |
| 6591 | The Face of Justice | 7 | completed | 7052.8 | 7066.7 | 13.8 |
| 6600 | The Weight of Victory | 7 | completed | 7090.6 | 7091.2 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 7092.4 | 7165.6 | 73.1 |
| 3297 | Eaten! | 7 | completed | 7172.6 | 7246.8 | 74.3 |
| 3316 | Blasphemous Moodies | 7 | completed | 7272.5 | 7314.9 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 7315.5 | 7521.4 | 205.9 |
| 3304 | Tamolo's Necromojo | 7 | completed | 7522.2 | 7631.2 | 109.0 |
| 5799 | The Staff and the Shaman | 7 | completed | 7632.0 | 7674.8 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 7719.2 | 7794.1 | 74.8 |
| 6485 | Unstable Accelerite | 7 | completed | 7858.1 | 7928.7 | 70.6 |
| 6334 | Surface-to-Air | 7 | completed | 7988.3 | 8040.9 | 52.6 |
| 3369 | Clanlord Makaza | 8 | completed | 8062.2 | 8080.4 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 8081.0 | 8144.3 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 8145.0 | 8341.0 | 196.0 |
| 5607 | Capture the Mercenary | 8 | completed | 8341.6 | 8418.6 | 77.0 |
| 5608 | What's Mine is Mine | 8 | completed | 8444.9 | 8543.8 | 98.9 |
| 3163 | A Captive Audience | 8 | completed | 8570.1 | 8575.2 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 8575.9 | 8587.1 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 8598.3 | 8640.0 | 41.6 |
| 3160 | Cornered Prey | 8 | completed | 8640.6 | 8728.4 | 87.8 |
| 5501 | Dark Moodie Magic | 8 | completed | 8755.3 | 8762.8 | 7.5 |
| 6599 | Shrine of the Masters | 8 | completed | 8801.3 | 8801.9 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 8831.8 | 9181.5 | 349.7 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 9183.4 | 9270.2 | 86.8 |
| 6581 | Better Than This | 8 | completed | 9272.6 | 9349.8 | 77.2 |
| 6584 | Tracking Mistclaw | 8 | completed | 9366.8 | 9435.4 | 68.5 |
| 6575 | A Healing Hand | 8 | completed | 9436.8 | 9558.7 | 121.9 |
| 6577 | Unfortunate Force | 8 | accepted | 9559.4 |  |  |
| 6576 | The Storm's Power | 8 | completed | 9560.0 | 9748.7 | 188.7 |
| 6580 | More than Clay Jars | 8 | completed | 9750.9 | 9865.4 | 114.5 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 9867.6 | 10093.2 | 225.6 |
| 6598 | A Bad Snog | 9 | completed | 10094.4 | 10862.3 | 767.9 |
| 6887 | Out For Lunch | 9 | completed | 10874.3 | 10925.2 | 50.9 |
| 6888 | Kill Them All... for Science | 9 | completed | 10935.3 | 11396.3 | 461.0 |
| 6891 | Bug Zapper | 9 | completed | 11396.9 | 11417.3 | 20.4 |
| 6892 | Pincer Business | 9 | completed | 11418.0 | 11441.3 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 11442.0 | 11543.2 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 11556.5 | 11710.8 | 154.3 |
| 6890 | Lost In The Woods | 9 | completed | 11738.5 | 11816.8 | 78.4 |
| 6893 | Egg-Septional Coordination | 9 | completed | 11847.3 | 11917.0 | 69.7 |
| 7016 |  | 9 | completed | 11918.2 | 11954.9 | 36.7 |
| 5625 | Small Modifications | 9 | completed | 11956.2 | 12321.1 | 364.9 |
| 5626 | The Carnivorizor | 9 | completed | 12321.7 | 12403.4 | 81.7 |
| 5627 | Rogue Razortails | 9 | completed | 12404.5 | 12439.4 | 34.9 |
| 5628 | Huge Success! | 9 | completed | 12440.2 | 12527.4 | 87.2 |
| 5692 | Terminite Containment | 9 | completed | 12573.8 | 12602.2 | 28.4 |
| 5714 | Turn Up the Heat | 9 | completed | 12602.9 | 13062.1 | 459.2 |
| 5758 | Mitey Infestation | 9 | completed | 13063.5 | 13317.6 | 254.1 |
| 5752 | Breaking Eggs | 9 | completed | 13320.1 | 13397.2 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 13397.9 | 13736.5 | 338.6 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 13751.9 | 13807.7 | 55.8 |
| 5693 | Into the Lab Below | 9 | completed | 13833.4 | 13887.1 | 53.7 |
| 5698 | Terminite Tissue Trial | 9 | completed | 13887.9 | 14156.6 | 268.7 |
| 5694 | Fragments of the Past | 9 | completed | 14183.2 | 14255.9 | 72.7 |
| 5695 | Powering the Fail-Safe | 9 | completed | 14256.5 | 14363.2 | 106.7 |
| 5696 | Terminated! | 9 | completed | 14363.9 | 14434.8 | 70.9 |
| 3507 | Chua Troubles | 9 | completed | 14436.2 | 14499.6 | 63.4 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 14511.0 | 14511.6 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 14554.5 | 14556.7 | 2.2 |
| 5510 | Diplomatic Preparations | 10 | completed | 14557.5 | 14809.1 | 251.6 |
| 5511 | Hostile Negotiations | 10 | completed | 14810.0 | 14884.9 | 74.9 |
| 5512 | Rescue the Emissaries | 10 | completed | 14885.9 | 14905.5 | 19.5 |
| 5517 | Autarka's Response | 10 | completed | 14906.4 | 15105.6 | 199.2 |
| 5519 | Picking up the Pieces  | 10 | completed | 15106.3 | 15249.2 | 142.9 |
| 5513 | Challenge the Strongest | 10 | completed | 15268.3 | 15486.4 | 218.1 |
| 5514 | Innovative Methods | 10 | completed | 15487.8 | 15675.8 | 187.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 15677.0 | 15774.8 | 97.9 |
| 5632 | Cause and Defect | 10 | completed | 15804.6 | 15980.4 | 175.9 |
| 5688 | Zamm in a Jam | 10 | completed | 16004.9 | 16267.4 | 262.5 |
| 6914 | Security Protocol | 10 | completed | 16309.9 | 16399.2 | 89.3 |
| 6910 | The Datacube Tells All | 10 | completed | 16400.8 | 16528.2 | 127.4 |
| 6911 | Creepy Origins | 10 | completed | 16528.8 | 16613.2 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 16613.9 | 16772.6 | 158.7 |
| 6913 | Seeing is Believing | 10 | completed | 16773.5 | 16999.2 | 225.7 |
| 6916 | Ultrasonic Barriers | 10 | completed | 17005.7 | 17138.9 | 133.2 |
| 6915 | Antiquities Below the Soil | 10 | completed | 17141.2 | 17322.6 | 181.4 |
| 6917 | Power It Up | 10 | completed | 17323.6 | 17419.5 | 96.0 |
| 6918 | Unnatural Selection | 10 | completed | 17477.7 | 17925.3 | 447.6 |
| 6885 | Language of the Gods | 11 | completed | 17972.1 | 18159.6 | 187.5 |
| 6878 | Deciphering the Unknown | 11 | completed | 18172.6 | 18286.3 | 113.6 |
| 6879 | Blackout | 11 | completed | 18287.0 | 18385.0 | 98.0 |
| 6884 | Keep Them Separated | 11 | completed | 18385.7 | 18656.8 | 271.0 |
| 6880 | Fade from Black | 11 | completed | 18669.6 | 18747.7 | 78.0 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 18748.3 | 18883.3 | 135.0 |
| 6882 | Blinding Light | 11 | completed | 18884.0 | 18975.1 | 91.1 |
| 6883 | Shimmer of Hope | 11 | completed | 18975.8 | 18976.4 | 0.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 19000.7 | 19078.4 | 77.7 |
| 7047 | Mine Control | 11 | completed | 19097.3 | 19169.0 | 71.7 |
| 5521 | Primal Air Energies | 11 | completed | 19170.3 | 19287.3 | 117.0 |
| 5520 | Demoralize Them | 11 | completed | 19288.6 | 19482.8 | 194.2 |
| 3509 | An Aurin Infestation | 11 | completed | 19535.9 | 19597.6 | 61.7 |
| 5633 | Into the Wild | 11 | completed | 19598.3 | 19790.7 | 192.4 |
| 5634 | Wildwood Terraformer | 11 | completed | 19792.2 | 20054.8 | 262.6 |
| 5650 | The Guardian of the Grove | 11 | completed | 20083.8 | 20167.9 | 84.1 |
| 3645 |  | 11 | accepted | 20223.7 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 20235.9 | 20414.5 | 178.6 |
| 5881 | Conservation Efforts | 12 | completed | 20416.8 | 20584.7 | 167.9 |
| 5911 | Lost Mammodin | 12 | completed | 20585.4 | 20683.1 | 97.7 |
| 5914 | Delivering the Bad News | 12 | completed | 20683.8 | 20799.4 | 115.7 |
| 5915 | Poacher Hunt | 12 | completed | 20800.1 | 20803.0 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 20803.7 | 21163.7 | 360.1 |
| 5922 | What Must Be Done | 12 | completed | 21165.2 | 21179.0 | 13.8 |
| 6037 | Firewalker SOS | 12 | completed | 21217.2 | 21250.6 | 33.4 |
| 6045 | Hunting the Mercenary | 12 | completed | 21251.3 | 21359.6 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 21360.3 | 21476.4 | 116.1 |
| 6047 | The Root of Treachery | 12 | completed | 21488.3 | 21592.0 | 103.7 |
| 6052 | Up in Flames | 12 | completed | 21633.0 | 21709.1 | 76.1 |
| 6656 | Baiting the Giant | 12 | completed | 21714.0 | 21912.2 | 198.2 |
| 6648 | A Vigilant Defense | 12 | completed | 21941.0 | 21960.7 | 19.6 |
| 6649 | Into the Woods | 12 | completed | 21961.3 | 22067.3 | 105.9 |
| 6650 | Scientific Method | 12 | completed | 22067.9 | 22455.8 | 387.9 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 22480.1 | 22563.6 | 83.5 |
| 6814 | Delayed Delivery | 12 | completed | 22564.3 | 22565.5 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 22566.7 | 22656.7 | 90.1 |
| 6652 | Planned Fallout | 12 | completed | 22657.4 | 22793.0 | 135.6 |
| 6806 | Quarantine Enforcement | 12 | completed | 22793.7 | 23013.7 | 220.0 |
| 6653 | The Antidote | 12 | completed | 23014.3 | 23164.0 | 149.6 |
| 6737 | An Act of Aggression | 12 | completed | 23206.4 | 23344.8 | 138.4 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 23345.4 | 23360.6 | 15.2 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 4 | 9874  | a creature the quest needs has no spawn in the world data | no spawn of [68961, 69012, 69029, 69030] ("Transport to Fragment Zero", "Transport to Fragment Zero", "Transport to Fragment Zero") in world 3180 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 9874 Expedition: Lost in the Ring | the objective didn't advance in three tries | activate [68961, 69012, 69029, 69030]; objective text: "Use the transport ship"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 1
- action_set_updates: 10
- activations: 407
- amps_taken: 12
- attackers_cleared: 96
- bags_equipped: 2
- bags_full: 77
- cast_refused_0x33: 292
- cast_refused_0xD: 125
- cast_refused_0xF: 169
- casts: 9426
- client_packets_received: 519313
- combat_log_entries: 24878
- creatures_avoided: 1
- csi_answered: 69
- deaths: 12
- doors: 44
- equipped_upgrades: 26
- events_not_started: 1
- fight_notes: 40
- fight_seconds: 5646
- fight_secs_died: 69
- fight_secs_futile: 798
- fight_secs_goal: 6
- fight_secs_killed: 4773
- fights_died: 5
- fights_futile: 49
- fights_goal: 4
- fights_killed: 435
- fights_unfinished: 58
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 7
- items_discarded: 331
- items_sold: 88
- junk_deleted: 249
- kills: 435
- loot_granted: 1060
- loot_offered: 1070
- metres_straight: 134724.45345008047
- metres_walked: 134473.79331995032
- objective_attempts: 329
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 384
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 12
- quests_completed: 179
- repair_not_reached: 2
- repairs: 2
- retreats: 4
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 1, 'MoveCheck': 1, 'Quest': 2, 'Terrain': 1, 'ZoneChange': 20, 'untagged': 2}
- spell_cast_notes: 8
- spells_started: 38582
- taxi_flights: 3
- taxi_gate_other_world: 3
- taxi_no_margin: 6
- taxi_no_no_node_near_target: 319
- taxi_no_no_unlocked_nodes: 110
- taxi_no_no_vendor_in_reach: 331
- taxi_notes: 80
- taxi_s: 414
- teleports: 66
- time_combat_s: 5925
- time_dialog_s: 118
- time_housekeeping_s: 85
- time_loot_s: 379
- time_overhead_s: 455
- time_pump_s: 22980
- time_recover_s: 666
- time_side_s: 133
- time_stuck_s: 330
- time_travel_s: 14492
- time_using_s: 1110
- training_room_entries: 1
- travel_calls: 772
- turn_in_room_made: 0
- units_credited: 419
- units_missed: 4
- vacuums: 441
- xp_kill: 35693
- xp_kill_events: 527
- xp_other: 806
- xp_quest: 63326
- xp_rest_bonus: 0
- zone_changes: 381
