# Day one: stalker (Dominion), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2380b183` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 20480.6 s (budget 28800 s) |
| Quests | 182 completed of 184 attempted |
| Deaths | 6 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.2 |
| 4 | 611.3 |
| 5 | 1975.1 |
| 6 | 3472.8 |
| 7 | 4328.6 |
| 8 | 5857.9 |
| 9 | 7557.3 |
| 10 | 9739.7 |
| 11 | 11119.7 |
| 12 | 13208.8 |
| 13 | 15536.6 |
| 14 | 18177.2 |
| 15 | 20480.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10089 | The Exploration Society | 3 | completed | 10.0 | 10.5 | 0.6 |
| 10087 | The Dominion Legions | 3 | completed | 11.4 | 12.0 | 0.6 |
| 10090 | The Settlement Authority | 3 | completed | 12.9 | 13.5 | 0.6 |
| 10088 | The Royal Collegium | 3 | completed | 14.2 | 14.7 | 0.6 |
| 6780 | Lighting the Way | 3 | completed | 16.4 | 169.5 | 153.1 |
| 5856 | Find Artemis Zin | 3 | completed | 170.1 | 307.8 | 137.7 |
| 5857 | Eldan Insecurity | 3 | completed | 308.3 | 412.6 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 413.1 | 553.6 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 554.2 | 611.3 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 612.0 | 613.4 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 614.6 | 645.4 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 671.5 | 696.5 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 732.6 | 733.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 780.7 | 781.3 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 798.8 | 901.6 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 902.9 | 903.5 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 904.7 | 1239.8 | 335.2 |
| 5860 | Automated Repairs | 4 | completed | 1240.5 | 1391.3 | 150.8 |
| 5959 | The Key to Power | 4 | completed | 1391.9 | 1672.9 | 281.0 |
| 5861 | Unlocking Knowledge | 4 | completed | 1673.8 | 1674.6 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1675.1 | 1676.8 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1677.9 | 1974.9 | 297.0 |
| 5865 | Lost in the Fog | 5 | completed | 1976.3 | 2162.5 | 186.2 |
| 5864 | Unwelcome Guests | 5 | completed | 2185.8 | 2364.0 | 178.2 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2388.2 | 2388.8 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 2426.4 | 3118.3 | 692.0 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3141.1 | 3295.8 | 154.7 |
| 6602 | First Impressions | 6 | completed | 3303.9 | 3323.1 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3323.7 | 3779.9 | 456.1 |
| 6607 | Heightened Security | 6 | completed | 3338.3 | 3467.3 | 129.0 |
| 6608 | Building Up the Mission | 6 | completed | 3479.1 | 3710.8 | 231.8 |
| 6609 | Mysteries from the Lake | 6 | completed | 3723.4 | 3769.6 | 46.2 |
| 6604 | Vigilance | 6 | completed | 3784.8 | 3873.1 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 3873.7 | 3983.7 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 3998.4 | 4108.7 | 110.3 |
| 9874 | Expedition: Lost in the Ring | 6 | completed | 4151.9 | 4173.1 | 21.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4173.7 | 4176.4 | 2.7 |
| 10037 | Support Training: Tanking | 6 | completed | 4180.1 | 4328.6 | 148.5 |
| 3395 | A Skull Without a Home | 6 | completed | 4332.7 | 4351.7 | 19.0 |
| 3320 | The Bloodfeast | 6 | completed | 4352.3 | 4357.5 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 4364.6 | 4372.5 | 7.9 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4379.6 | 4437.3 | 57.8 |
| 3165 | Bloodrush | 6 | completed | 4442.9 | 4687.2 | 244.4 |
| 6489 | Sanguine Sanctity | 6 | completed | 4709.4 | 4724.9 | 15.6 |
| 5420 | Fights of Passage | 6 | completed | 4725.5 | 4728.5 | 3.0 |
| 3295 | Survival of the Fittest | 6 | completed | 4743.2 | 4788.2 | 45.0 |
| 3167 | Scent of Blood | 6 | completed | 4805.1 | 4918.8 | 113.6 |
| 3170 | Blood for Blood | 6 | completed | 4919.4 | 4954.4 | 35.0 |
| 5600 | The Watchers of Deradune | 6 | completed | 4981.2 | 5006.3 | 25.1 |
| 3177 | Garr Wrestler | 6 | completed | 5034.7 | 5190.7 | 156.0 |
| 6785 | Boon of Hydris | 6 | completed | 5482.0 | 5504.0 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 5505.3 | 5697.4 | 192.2 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 5716.6 | 5777.5 | 60.9 |
| 6779 | No Refunds | 7 | completed | 5780.8 | 5795.4 | 14.5 |
| 6601 | Veggie Launcher | 7 | completed | 5796.0 | 5841.5 | 45.4 |
| 6807 | Before the Storm | 7 | completed | 5892.3 | 5904.6 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 5905.2 | 6269.3 | 364.0 |
| 6592 | Mouths To Feed  | 7 | completed | 6004.7 | 6150.5 | 145.8 |
| 6593 | Spirits To Tend | 7 | completed | 6156.6 | 6209.8 | 53.2 |
| 6594 | Hearts To Grow | 7 | completed | 6228.3 | 6261.0 | 32.7 |
| 6588 | Fair Trade | 7 | completed | 6270.1 | 6443.5 | 173.4 |
| 6589 | Treacherous Territory | 7 | completed | 6499.3 | 6501.3 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6501.9 | 6600.9 | 98.9 |
| 6591 | The Face of Justice | 7 | completed | 6601.5 | 6615.0 | 13.5 |
| 6600 | The Weight of Victory | 7 | completed | 6639.2 | 6639.8 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 6641.2 | 6765.4 | 124.3 |
| 3297 | Eaten! | 7 | completed | 6790.8 | 6865.2 | 74.4 |
| 3316 | Blasphemous Moodies | 7 | completed | 6891.0 | 6933.4 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 6934.1 | 7147.2 | 213.1 |
| 3304 | Tamolo's Necromojo | 7 | completed | 7147.8 | 7252.8 | 105.0 |
| 5799 | The Staff and the Shaman | 7 | completed | 7253.7 | 7296.4 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 7340.9 | 7423.0 | 82.1 |
| 6485 | Unstable Accelerite | 7 | completed | 7486.6 | 7557.2 | 70.6 |
| 6334 | Surface-to-Air | 7 | completed | 7617.2 | 7669.9 | 52.7 |
| 3369 | Clanlord Makaza | 8 | completed | 7691.4 | 7709.5 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 7710.2 | 7773.6 | 63.4 |
| 5606 | Soften Them Up | 8 | completed | 7774.3 | 7926.4 | 152.1 |
| 5607 | Capture the Mercenary | 8 | completed | 7927.0 | 7990.6 | 63.6 |
| 5608 | What's Mine is Mine | 8 | completed | 8016.8 | 8100.9 | 84.1 |
| 3163 | A Captive Audience | 8 | completed | 8127.1 | 8132.3 | 5.2 |
| 3347 | Arrival of the Luminai | 8 | completed | 8133.1 | 8144.4 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 8155.6 | 8159.4 | 3.8 |
| 3160 | Cornered Prey | 8 | completed | 8160.1 | 8250.2 | 90.0 |
| 5501 | Dark Moodie Magic | 8 | completed | 8277.2 | 8284.7 | 7.5 |
| 6599 | Shrine of the Masters | 8 | completed | 8323.1 | 8323.8 | 0.7 |
| 6582 | Dangerous Highlands | 8 | completed | 8353.8 | 8562.8 | 209.0 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 8564.5 | 8651.4 | 86.9 |
| 6581 | Better Than This | 8 | completed | 8653.9 | 8731.8 | 77.9 |
| 6584 | Tracking Mistclaw | 8 | completed | 8748.9 | 8811.7 | 62.8 |
| 6575 | A Healing Hand | 8 | completed | 8813.3 | 8935.4 | 122.1 |
| 6577 | Unfortunate Force | 8 | accepted | 8936.0 |  |  |
| 6576 | The Storm's Power | 8 | completed | 8936.7 | 9125.5 | 188.8 |
| 6580 | More than Clay Jars | 8 | completed | 9127.7 | 9242.4 | 114.7 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 9244.6 | 9379.6 | 135.0 |
| 6598 | A Bad Snog | 9 | completed | 9380.9 | 9781.0 | 400.2 |
| 6887 | Out For Lunch | 9 | completed | 9792.3 | 9843.3 | 51.0 |
| 6888 | Kill Them All... for Science | 9 | completed | 9853.4 | 10248.9 | 395.5 |
| 6891 | Bug Zapper | 9 | completed | 10249.6 | 10269.9 | 20.3 |
| 6892 | Pincer Business | 9 | completed | 10270.7 | 10294.0 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 10294.7 | 10396.3 | 101.6 |
| 6597 | Raving Ravenok | 9 | completed | 10409.5 | 10546.0 | 136.5 |
| 6890 | Lost In The Woods | 9 | completed | 10573.8 | 10652.3 | 78.5 |
| 6893 | Egg-Septional Coordination | 9 | completed | 10682.8 | 10752.6 | 69.8 |
| 7016 |  | 9 | completed | 10754.0 | 10790.8 | 36.8 |
| 5625 | Small Modifications | 9 | completed | 10792.1 | 10948.2 | 156.2 |
| 5626 | The Carnivorizor | 9 | completed | 10948.9 | 11005.0 | 56.1 |
| 5627 | Rogue Razortails | 9 | completed | 11005.8 | 11040.6 | 34.8 |
| 5628 | Huge Success! | 9 | completed | 11041.3 | 11119.5 | 78.3 |
| 5692 | Terminite Containment | 9 | completed | 11166.0 | 11194.3 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 11195.0 | 11479.2 | 284.2 |
| 5758 | Mitey Infestation | 9 | completed | 11480.7 | 11677.1 | 196.3 |
| 5752 | Breaking Eggs | 9 | completed | 11679.6 | 11756.8 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 11757.4 | 11953.8 | 196.4 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 11968.7 | 12024.6 | 55.9 |
| 5693 | Into the Lab Below | 9 | completed | 12050.4 | 12104.1 | 53.7 |
| 5698 | Terminite Tissue Trial | 9 | completed | 12104.9 | 12256.2 | 151.3 |
| 5694 | Fragments of the Past | 9 | completed | 12282.9 | 12355.9 | 73.1 |
| 5695 | Powering the Fail-Safe | 9 | completed | 12356.6 | 12450.5 | 93.9 |
| 5696 | Terminated! | 9 | completed | 12451.3 | 12522.5 | 71.2 |
| 3507 | Chua Troubles | 9 | completed | 12524.1 | 12587.9 | 63.8 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 12599.1 | 12599.7 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 12642.1 | 12644.3 | 2.2 |
| 5510 | Diplomatic Preparations | 10 | completed | 12645.0 | 12946.2 | 301.2 |
| 5511 | Hostile Negotiations | 10 | completed | 12946.9 | 13021.9 | 75.0 |
| 5512 | Rescue the Emissaries | 10 | completed | 13022.7 | 13042.2 | 19.5 |
| 5517 | Autarka's Response | 10 | completed | 13042.9 | 13221.1 | 178.2 |
| 5519 | Picking up the Pieces  | 10 | completed | 13221.8 | 13346.7 | 124.9 |
| 5513 | Challenge the Strongest | 10 | completed | 13365.8 | 13549.0 | 183.2 |
| 5514 | Innovative Methods | 10 | completed | 13550.5 | 13721.3 | 170.8 |
| 5515 | Secrets of the Falkrin | 10 | completed | 13722.4 | 13809.5 | 87.1 |
| 5632 | Cause and Defect | 10 | completed | 13839.3 | 14002.4 | 163.1 |
| 5688 | Zamm in a Jam | 10 | completed | 14026.7 | 14225.2 | 198.5 |
| 6914 | Security Protocol | 10 | completed | 14267.8 | 14471.0 | 203.2 |
| 6910 | The Datacube Tells All | 10 | completed | 14472.6 | 14705.2 | 232.7 |
| 6911 | Creepy Origins | 10 | completed | 14705.9 | 14790.3 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 14791.0 | 14932.1 | 141.1 |
| 6913 | Seeing is Believing | 10 | completed | 14932.8 | 15138.8 | 206.0 |
| 6916 | Ultrasonic Barriers | 10 | completed | 15144.7 | 15262.0 | 117.2 |
| 6915 | Antiquities Below the Soil | 10 | completed | 15264.2 | 15439.6 | 175.4 |
| 6917 | Power It Up | 10 | completed | 15440.5 | 15536.6 | 96.0 |
| 6918 | Unnatural Selection | 10 | completed | 15594.9 | 15948.8 | 353.8 |
| 6885 | Language of the Gods | 11 | completed | 15995.6 | 16185.8 | 190.2 |
| 6878 | Deciphering the Unknown | 11 | completed | 16198.8 | 16312.0 | 113.1 |
| 6879 | Blackout | 11 | completed | 16312.6 | 16404.7 | 92.1 |
| 6884 | Keep Them Separated | 11 | completed | 16405.3 | 16612.2 | 206.8 |
| 6880 | Fade from Black | 11 | completed | 16625.0 | 16697.3 | 72.3 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 16698.0 | 16803.0 | 105.0 |
| 6882 | Blinding Light | 11 | completed | 16803.7 | 16892.0 | 88.3 |
| 6883 | Shimmer of Hope | 11 | completed | 16892.7 | 16893.3 | 0.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 16917.6 | 16987.4 | 69.8 |
| 7047 | Mine Control | 11 | completed | 17006.5 | 17044.6 | 38.1 |
| 5521 | Primal Air Energies | 11 | completed | 17045.8 | 17158.4 | 112.5 |
| 5520 | Demoralize Them | 11 | completed | 17159.7 | 17344.8 | 185.1 |
| 3509 | An Aurin Infestation | 11 | completed | 17397.8 | 17446.0 | 48.1 |
| 5633 | Into the Wild | 11 | completed | 17446.7 | 17510.9 | 64.2 |
| 5634 | Wildwood Terraformer | 11 | completed | 17511.6 | 17781.4 | 269.8 |
| 5650 | The Guardian of the Grove | 11 | completed | 17810.5 | 17860.6 | 50.2 |
| 3645 |  | 11 | accepted | 17916.3 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 17928.6 | 18016.7 | 88.1 |
| 5881 | Conservation Efforts | 12 | completed | 18018.8 | 18132.0 | 113.2 |
| 5911 | Lost Mammodin | 12 | completed | 18132.7 | 18177.2 | 44.5 |
| 5914 | Delivering the Bad News | 12 | completed | 18178.0 | 18293.6 | 115.6 |
| 5915 | Poacher Hunt | 12 | completed | 18294.3 | 18297.2 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 18298.0 | 18453.6 | 155.6 |
| 5922 | What Must Be Done | 12 | completed | 18454.3 | 18463.8 | 9.5 |
| 6037 | Firewalker SOS | 12 | completed | 18502.1 | 18535.6 | 33.5 |
| 6045 | Hunting the Mercenary | 12 | completed | 18536.3 | 18644.6 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 18645.3 | 18735.7 | 90.4 |
| 6047 | The Root of Treachery | 12 | completed | 18761.5 | 18859.9 | 98.4 |
| 6052 | Up in Flames | 12 | completed | 18901.0 | 18964.8 | 63.8 |
| 6656 | Baiting the Giant | 12 | completed | 18986.7 | 19042.9 | 56.2 |
| 6648 | A Vigilant Defense | 12 | completed | 19070.2 | 19097.0 | 26.8 |
| 6649 | Into the Woods | 12 | completed | 19097.6 | 19182.4 | 84.8 |
| 6650 | Scientific Method | 12 | completed | 19183.1 | 19430.8 | 247.7 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 19455.1 | 19538.7 | 83.6 |
| 6814 | Delayed Delivery | 12 | completed | 19539.6 | 19540.8 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 19542.0 | 19624.4 | 82.4 |
| 6652 | Planned Fallout | 12 | completed | 19625.1 | 19749.8 | 124.7 |
| 6806 | Quarantine Enforcement | 12 | completed | 19750.5 | 19918.7 | 168.3 |
| 6653 | The Antidote | 12 | completed | 19919.4 | 20066.1 | 146.6 |
| 6737 | An Act of Aggression | 12 | completed | 20107.6 | 20217.4 | 109.8 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 20218.1 | 20233.2 | 15.1 |
| 6612 | Sobering Up | 12 | completed | 20233.9 | 20314.4 | 80.5 |
| 6615 | Ravenok Menace | 12 | completed | 20315.1 | 20480.1 | 165.1 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 9874  | a creature the quest needs has no spawn in the world data | no spawn of [68961, 69012, 69029, 69030] ("Transport to Fragment Zero", "Transport to Fragment Zero", "Transport to Fragment Zero") in world 3180 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |

## Counters

- action_set_updates: 10
- activations: 408
- amps_taken: 12
- attackers_cleared: 99
- bags_equipped: 2
- bags_full: 62
- cast_refused_0x35: 326
- cast_refused_0xB6: 193
- cast_refused_0xD: 34
- casts: 5049
- client_packets_received: 495820
- combat_log_entries: 25651
- csi_answered: 69
- deaths: 6
- doors: 37
- equipped_upgrades: 27
- events_not_started: 1
- fight_notes: 10
- fight_seconds: 3261
- fight_secs_died: 24
- fight_secs_futile: 56
- fight_secs_goal: 12
- fight_secs_killed: 3049
- fight_secs_timeout: 120
- fights_died: 3
- fights_futile: 5
- fights_goal: 4
- fights_killed: 495
- fights_timeout: 2
- fights_unfinished: 14
- group_quests_skipped: 9
- holdouts_ended: 5
- holocrypt_wakes: 3
- items_discarded: 324
- items_sold: 63
- junk_deleted: 238
- kills: 495
- loot_granted: 1013
- loot_offered: 1013
- metres_straight: 130242.97208786779
- metres_walked: 130242.97208786577
- objective_attempts: 319
- path_missions_completed: 3
- path_missions_offered: 3
- path_missions_stuck: 0
- path_missions_tried: 3
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 3
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 12
- quests_completed: 182
- repairs: 2
- retreats: 1
- server_warnings_by_tag: {'Terrain': 1, 'ZoneChange': 23, 'ZoneMap': 2, 'untagged': 1}
- side_content_checks: 7
- side_content_foreign_world: 2
- spell_cast_notes: 8
- spells_started: 32135
- taxi_flights: 2
- taxi_gate_other_world: 3
- taxi_no_margin: 6
- taxi_no_no_node_near_target: 305
- taxi_no_no_unlocked_nodes: 110
- taxi_no_no_vendor_in_reach: 340
- taxi_notes: 80
- taxi_s: 295
- teleports: 59
- time_combat_s: 3549
- time_dialog_s: 136
- time_housekeeping_s: 79
- time_loot_s: 409
- time_overhead_s: 452
- time_pump_s: 20154
- time_recover_s: 658
- time_side_s: 148
- time_stuck_s: 0
- time_travel_s: 13962
- time_using_s: 1089
- training_room_entries: 1
- travel_calls: 766
- turn_in_room_made: 0
- units_credited: 423
- units_missed: 4
- vacuums: 485
- xp_kill: 34911
- xp_kill_events: 518
- xp_other: 502
- xp_quest: 64597
- xp_rest_bonus: 0
- zone_changes: 369
