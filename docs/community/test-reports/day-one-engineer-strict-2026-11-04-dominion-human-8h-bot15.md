# Day one: engineer (Dominion), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2380b183` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 23115.8 s (budget 28800 s) |
| Quests | 182 completed of 184 attempted |
| Deaths | 18 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.2 |
| 4 | 616.7 |
| 5 | 2204.0 |
| 6 | 4425.2 |
| 7 | 5420.7 |
| 8 | 6993.8 |
| 9 | 8745.7 |
| 10 | 11164.2 |
| 11 | 12537.2 |
| 12 | 14816.1 |
| 13 | 17371.2 |
| 14 | 20498.8 |
| 15 | 23115.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10089 | The Exploration Society | 3 | completed | 8.4 | 9.0 | 0.6 |
| 10087 | The Dominion Legions | 3 | completed | 9.8 | 10.3 | 0.6 |
| 10090 | The Settlement Authority | 3 | completed | 11.0 | 11.6 | 0.6 |
| 10088 | The Royal Collegium | 3 | completed | 12.3 | 12.8 | 0.6 |
| 6780 | Lighting the Way | 3 | completed | 14.5 | 150.7 | 136.2 |
| 5856 | Find Artemis Zin | 3 | completed | 151.3 | 313.2 | 161.9 |
| 5857 | Eldan Insecurity | 3 | completed | 313.8 | 418.0 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 418.5 | 559.0 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 559.6 | 616.7 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 617.4 | 618.8 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 620.0 | 650.8 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 676.9 | 701.9 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 738.0 | 738.6 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 786.1 | 786.7 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 804.2 | 907.0 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 908.3 | 908.8 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 910.0 | 1211.2 | 301.2 |
| 5860 | Automated Repairs | 4 | completed | 1212.0 | 1362.7 | 150.8 |
| 5959 | The Key to Power | 4 | completed | 1363.3 | 1639.5 | 276.2 |
| 5861 | Unlocking Knowledge | 4 | completed | 1640.2 | 1641.0 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1641.6 | 1643.3 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1644.3 | 1935.6 | 291.2 |
| 5865 | Lost in the Fog | 5 | completed | 1936.9 | 2614.2 | 677.3 |
| 5864 | Unwelcome Guests | 5 | completed | 2637.7 | 2753.6 | 115.9 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2770.9 | 2771.4 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 2809.1 | 4038.6 | 1229.5 |
| 9165 | The Amenities of Lightreach | 5 | completed | 4061.3 | 4216.0 | 154.8 |
| 6602 | First Impressions | 6 | completed | 4224.1 | 4243.3 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 4243.9 | 4812.5 | 568.5 |
| 6607 | Heightened Security | 6 | completed | 4258.5 | 4419.8 | 161.2 |
| 6608 | Building Up the Mission | 6 | completed | 4431.4 | 4743.3 | 311.9 |
| 6609 | Mysteries from the Lake | 6 | completed | 4756.0 | 4802.2 | 46.2 |
| 6604 | Vigilance | 6 | completed | 4817.5 | 4905.7 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 4906.3 | 5016.3 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 5031.0 | 5141.2 | 110.2 |
| 9874 | Expedition: Lost in the Ring | 6 | completed | 5184.5 | 5205.5 | 21.0 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5206.1 | 5208.8 | 2.7 |
| 10037 | Support Training: Tanking | 6 | completed | 5212.5 | 5420.6 | 208.1 |
| 3395 | A Skull Without a Home | 6 | completed | 5424.9 | 5443.9 | 19.0 |
| 3320 | The Bloodfeast | 6 | completed | 5444.5 | 5449.7 | 5.2 |
| 5796 | Enhanced Interrogation | 6 | completed | 5456.9 | 5464.8 | 7.9 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 5471.9 | 5529.9 | 58.0 |
| 3165 | Bloodrush | 6 | completed | 5535.5 | 5700.7 | 165.3 |
| 6489 | Sanguine Sanctity | 6 | completed | 5722.9 | 5738.5 | 15.6 |
| 5420 | Fights of Passage | 6 | completed | 5739.1 | 5742.1 | 3.0 |
| 3295 | Survival of the Fittest | 6 | completed | 5756.8 | 5801.9 | 45.0 |
| 3167 | Scent of Blood | 6 | completed | 5818.8 | 5962.8 | 144.0 |
| 3170 | Blood for Blood | 6 | completed | 5963.5 | 5996.4 | 32.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 6045.2 | 6070.3 | 25.2 |
| 3177 | Garr Wrestler | 6 | completed | 6098.7 | 6275.9 | 177.2 |
| 6785 | Boon of Hydris | 6 | completed | 6567.0 | 6588.9 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 6590.2 | 6832.6 | 242.4 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 6852.0 | 6913.2 | 61.3 |
| 6779 | No Refunds | 7 | completed | 6916.7 | 6931.2 | 14.5 |
| 6601 | Veggie Launcher | 7 | completed | 6931.8 | 6977.4 | 45.5 |
| 6807 | Before the Storm | 7 | completed | 7028.3 | 7040.6 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 7041.4 | 7421.3 | 380.0 |
| 6592 | Mouths To Feed  | 7 | completed | 7140.8 | 7302.7 | 161.9 |
| 6593 | Spirits To Tend | 7 | completed | 7308.9 | 7362.1 | 53.2 |
| 6594 | Hearts To Grow | 7 | completed | 7380.6 | 7413.2 | 32.6 |
| 6588 | Fair Trade | 7 | completed | 7422.1 | 7595.5 | 173.3 |
| 6589 | Treacherous Territory | 7 | completed | 7651.4 | 7653.4 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 7654.1 | 7753.2 | 99.1 |
| 6591 | The Face of Justice | 7 | completed | 7753.9 | 7770.7 | 16.7 |
| 6600 | The Weight of Victory | 7 | completed | 7794.9 | 7795.6 | 0.7 |
| 3179 | Totem Raider | 7 | completed | 7796.9 | 7905.5 | 108.6 |
| 3297 | Eaten! | 7 | completed | 7911.9 | 7986.3 | 74.4 |
| 3316 | Blasphemous Moodies | 7 | completed | 8012.3 | 8054.8 | 42.5 |
| 3302 | Mojo Moodies | 7 | completed | 8055.6 | 8320.1 | 264.5 |
| 3304 | Tamolo's Necromojo | 7 | completed | 8320.7 | 8434.7 | 114.0 |
| 5799 | The Staff and the Shaman | 7 | completed | 8435.6 | 8478.5 | 43.0 |
| 5444 | Explosive Mammodin | 7 | completed | 8523.2 | 8611.0 | 87.8 |
| 6485 | Unstable Accelerite | 7 | completed | 8674.8 | 8745.7 | 70.9 |
| 6334 | Surface-to-Air | 7 | completed | 8805.8 | 8858.5 | 52.7 |
| 3369 | Clanlord Makaza | 8 | completed | 8880.0 | 8898.1 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 8898.7 | 8962.0 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 8962.7 | 9168.7 | 206.0 |
| 5607 | Capture the Mercenary | 8 | completed | 9169.3 | 9253.1 | 83.8 |
| 5608 | What's Mine is Mine | 8 | completed | 9279.2 | 9388.9 | 109.7 |
| 3163 | A Captive Audience | 8 | completed | 9415.0 | 9420.2 | 5.2 |
| 3347 | Arrival of the Luminai | 8 | completed | 9420.9 | 9432.2 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 9443.5 | 9457.8 | 14.3 |
| 3160 | Cornered Prey | 8 | completed | 9458.6 | 9583.3 | 124.8 |
| 5501 | Dark Moodie Magic | 8 | completed | 9610.3 | 9617.8 | 7.5 |
| 6599 | Shrine of the Masters | 8 | completed | 9656.2 | 9656.8 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 9686.7 | 9903.9 | 217.1 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 9905.5 | 9985.3 | 79.7 |
| 6581 | Better Than This | 8 | completed | 9987.3 | 10064.7 | 77.4 |
| 6584 | Tracking Mistclaw | 8 | completed | 10081.8 | 10146.8 | 64.9 |
| 6575 | A Healing Hand | 8 | completed | 10149.0 | 10271.2 | 122.2 |
| 6577 | Unfortunate Force | 8 | accepted | 10272.6 |  |  |
| 6576 | The Storm's Power | 8 | completed | 10273.3 | 10462.6 | 189.2 |
| 6580 | More than Clay Jars | 8 | completed | 10464.8 | 10579.8 | 115.0 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 10582.0 | 10728.6 | 146.5 |
| 6598 | A Bad Snog | 9 | completed | 10729.8 | 11176.9 | 447.0 |
| 6887 | Out For Lunch | 9 | completed | 11189.1 | 11240.2 | 51.0 |
| 6888 | Kill Them All... for Science | 9 | completed | 11250.3 | 11624.3 | 374.0 |
| 6891 | Bug Zapper | 9 | completed | 11624.9 | 11645.1 | 20.1 |
| 6892 | Pincer Business | 9 | completed | 11645.8 | 11669.2 | 23.4 |
| 6889 | Better, Faster, Stronger | 9 | completed | 11669.8 | 11771.1 | 101.3 |
| 6597 | Raving Ravenok | 9 | completed | 11784.3 | 11926.8 | 142.5 |
| 6890 | Lost In The Woods | 9 | completed | 11954.6 | 12033.0 | 78.4 |
| 6893 | Egg-Septional Coordination | 9 | completed | 12063.5 | 12133.5 | 70.0 |
| 7016 |  | 9 | completed | 12134.8 | 12171.5 | 36.8 |
| 5625 | Small Modifications | 9 | completed | 12172.8 | 12356.1 | 183.3 |
| 5626 | The Carnivorizor | 9 | completed | 12356.8 | 12416.3 | 59.5 |
| 5627 | Rogue Razortails | 9 | completed | 12417.2 | 12452.1 | 34.9 |
| 5628 | Huge Success! | 9 | completed | 12452.8 | 12537.0 | 84.2 |
| 5692 | Terminite Containment | 9 | completed | 12583.6 | 12612.0 | 28.5 |
| 5714 | Turn Up the Heat | 9 | completed | 12612.7 | 12911.9 | 299.2 |
| 5758 | Mitey Infestation | 9 | completed | 12913.4 | 13137.8 | 224.4 |
| 5752 | Breaking Eggs | 9 | completed | 13140.4 | 13217.6 | 77.2 |
| 5751 | Venom Sacs | 9 | completed | 13218.3 | 13463.2 | 244.9 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 13478.6 | 13534.6 | 56.0 |
| 5693 | Into the Lab Below | 9 | completed | 13560.4 | 13614.0 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 13614.8 | 13798.7 | 183.9 |
| 5694 | Fragments of the Past | 9 | completed | 13825.3 | 13910.1 | 84.8 |
| 5695 | Powering the Fail-Safe | 9 | completed | 13910.9 | 14022.5 | 111.6 |
| 5696 | Terminated! | 9 | completed | 14023.2 | 14094.2 | 71.0 |
| 3507 | Chua Troubles | 9 | completed | 14095.7 | 14159.2 | 63.4 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 14170.3 | 14170.9 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 14213.3 | 14215.4 | 2.1 |
| 5510 | Diplomatic Preparations | 10 | completed | 14216.1 | 14552.0 | 335.9 |
| 5511 | Hostile Negotiations | 10 | completed | 14552.7 | 14627.4 | 74.8 |
| 5512 | Rescue the Emissaries | 10 | completed | 14628.2 | 14647.7 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 14648.4 | 14848.6 | 200.2 |
| 5519 | Picking up the Pieces  | 10 | completed | 14866.4 | 15004.4 | 138.0 |
| 5513 | Challenge the Strongest | 10 | completed | 15023.3 | 15221.6 | 198.3 |
| 5514 | Innovative Methods | 10 | completed | 15223.0 | 15424.2 | 201.2 |
| 5515 | Secrets of the Falkrin | 10 | completed | 15425.4 | 15520.0 | 94.7 |
| 5632 | Cause and Defect | 10 | completed | 15549.8 | 15715.6 | 165.8 |
| 5688 | Zamm in a Jam | 10 | completed | 15740.0 | 15971.3 | 231.3 |
| 6914 | Security Protocol | 10 | completed | 16013.8 | 16204.7 | 190.8 |
| 6910 | The Datacube Tells All | 10 | completed | 16206.1 | 16461.4 | 255.3 |
| 6911 | Creepy Origins | 10 | completed | 16462.0 | 16546.4 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 16547.0 | 16731.3 | 184.2 |
| 6913 | Seeing is Believing | 10 | completed | 16731.9 | 16952.2 | 220.3 |
| 6916 | Ultrasonic Barriers | 10 | completed | 16958.1 | 17073.7 | 115.6 |
| 6915 | Antiquities Below the Soil | 10 | completed | 17076.0 | 17274.3 | 198.4 |
| 6917 | Power It Up | 10 | completed | 17275.2 | 17371.2 | 96.0 |
| 6918 | Unnatural Selection | 10 | completed | 17429.5 | 17808.1 | 378.6 |
| 6885 | Language of the Gods | 11 | completed | 17854.9 | 18040.2 | 185.3 |
| 6878 | Deciphering the Unknown | 11 | completed | 18053.4 | 18166.7 | 113.4 |
| 6879 | Blackout | 11 | completed | 18167.4 | 18265.9 | 98.5 |
| 6884 | Keep Them Separated | 11 | completed | 18266.8 | 18530.0 | 263.2 |
| 6880 | Fade from Black | 11 | completed | 18543.0 | 18637.6 | 94.6 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 18638.2 | 18750.6 | 112.4 |
| 6882 | Blinding Light | 11 | completed | 18751.3 | 18844.3 | 93.0 |
| 6883 | Shimmer of Hope | 11 | completed | 18845.1 | 18845.6 | 0.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 18870.1 | 18947.5 | 77.4 |
| 7047 | Mine Control | 11 | completed | 18966.6 | 19016.0 | 49.4 |
| 5521 | Primal Air Energies | 11 | completed | 19017.2 | 19135.4 | 118.1 |
| 5520 | Demoralize Them | 11 | completed | 19136.7 | 19350.3 | 213.7 |
| 3509 | An Aurin Infestation | 11 | completed | 19403.4 | 19452.6 | 49.2 |
| 5633 | Into the Wild | 11 | completed | 19453.2 | 19526.0 | 72.8 |
| 5634 | Wildwood Terraformer | 11 | completed | 19526.7 | 19967.8 | 441.1 |
| 5650 | The Guardian of the Grove | 11 | completed | 19996.7 | 20052.2 | 55.5 |
| 3645 |  | 11 | accepted | 20107.8 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 20120.1 | 20275.1 | 155.0 |
| 5881 | Conservation Efforts | 12 | completed | 20277.2 | 20463.0 | 185.8 |
| 5911 | Lost Mammodin | 12 | completed | 20463.6 | 20498.8 | 35.2 |
| 5914 | Delivering the Bad News | 12 | completed | 20499.7 | 20615.6 | 116.0 |
| 5915 | Poacher Hunt | 12 | completed | 20616.3 | 20619.2 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 20620.0 | 20823.7 | 203.7 |
| 5922 | What Must Be Done | 12 | completed | 20824.4 | 20842.5 | 18.1 |
| 6037 | Firewalker SOS | 12 | completed | 20880.6 | 20914.0 | 33.4 |
| 6045 | Hunting the Mercenary | 12 | completed | 20914.7 | 21023.0 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 21023.7 | 21147.3 | 123.6 |
| 6047 | The Root of Treachery | 12 | completed | 21159.2 | 21268.0 | 108.8 |
| 6052 | Up in Flames | 12 | completed | 21309.0 | 21374.8 | 65.8 |
| 6656 | Baiting the Giant | 12 | completed | 21396.7 | 21463.5 | 66.8 |
| 6648 | A Vigilant Defense | 12 | completed | 21491.0 | 21522.5 | 31.5 |
| 6649 | Into the Woods | 12 | completed | 21523.2 | 21622.1 | 98.9 |
| 6650 | Scientific Method | 12 | completed | 21622.8 | 21927.8 | 305.0 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 21952.1 | 22046.8 | 94.8 |
| 6814 | Delayed Delivery | 12 | completed | 22047.5 | 22048.8 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 22050.0 | 22136.0 | 86.1 |
| 6652 | Planned Fallout | 12 | completed | 22136.7 | 22275.1 | 138.4 |
| 6806 | Quarantine Enforcement | 12 | completed | 22275.8 | 22494.6 | 218.8 |
| 6653 | The Antidote | 12 | completed | 22495.2 | 22656.2 | 161.0 |
| 6737 | An Act of Aggression | 12 | completed | 22697.8 | 22812.0 | 114.3 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 22812.7 | 22827.9 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 22828.7 | 22909.2 | 80.6 |
| 6615 | Ravenok Menace | 12 | completed | 22909.9 | 23115.3 | 205.4 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| no_spawn | 1 | 9874  | a creature the quest needs has no spawn in the world data | no spawn of [68961, 69012, 69029, 69030] ("Transport to Fragment Zero", "Transport to Fragment Zero", "Transport to Fragment Zero") in world 3180 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 4
- action_set_in_combat: 4
- action_set_updates: 10
- activations: 419
- amps_taken: 12
- attackers_cleared: 122
- bags_equipped: 2
- bags_full: 89
- cast_refused_0x33: 79
- cast_refused_0xD: 257
- casts: 4773
- client_packets_received: 720295
- combat_log_entries: 33074
- creatures_avoided: 1
- csi_answered: 69
- deaths: 18
- doors: 45
- equipped_upgrades: 26
- events_not_started: 1
- fight_notes: 9
- fight_seconds: 5139
- fight_secs_died: 43
- fight_secs_goal: 11
- fight_secs_killed: 4845
- fight_secs_timeout: 240
- fights_died: 5
- fights_goal: 3
- fights_killed: 531
- fights_timeout: 4
- fights_unfinished: 12
- group_quests_skipped: 9
- holdouts_ended: 9
- holocrypt_wakes: 10
- items_discarded: 375
- items_sold: 66
- junk_deleted: 276
- kills: 531
- loot_granted: 1098
- loot_offered: 1106
- metres_straight: 135221.1070447484
- metres_walked: 135074.55651393806
- objective_attempts: 327
- path_missions_completed: 0
- path_missions_offered: 3
- path_missions_stuck: 3
- path_missions_tried: 3
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 4
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 12
- quests_completed: 182
- repair_not_reached: 2
- repairs: 5
- retreats: 5
- server_warnings_by_tag: {'Ability': 8, 'MoveCheck': 2, 'Terrain': 1, 'ZoneChange': 23, 'ZoneMap': 1, 'untagged': 2}
- side_content_checks: 7
- side_content_foreign_world: 2
- spell_cast_notes: 8
- spells_started: 41082
- taxi_flights: 2
- taxi_gate_other_world: 3
- taxi_no_margin: 6
- taxi_no_no_node_near_target: 306
- taxi_no_no_unlocked_nodes: 118
- taxi_no_no_vendor_in_reach: 349
- taxi_notes: 80
- taxi_s: 294
- teleports: 74
- time_combat_s: 5411
- time_dialog_s: 135
- time_housekeeping_s: 89
- time_loot_s: 457
- time_overhead_s: 466
- time_pump_s: 22717
- time_recover_s: 805
- time_side_s: 117
- time_stuck_s: 211
- time_travel_s: 14490
- time_using_s: 1146
- training_room_entries: 1
- travel_calls: 784
- turn_in_room_made: 0
- units_credited: 424
- units_missed: 3
- vacuums: 522
- xp_kill: 34909
- xp_kill_events: 548
- xp_other: 502
- xp_quest: 64597
- xp_rest_bonus: 0
- zone_changes: 407
