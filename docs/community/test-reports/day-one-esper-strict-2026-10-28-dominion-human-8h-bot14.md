# Day one: esper (Dominion), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `addfa88b` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 25801.0 s (budget 28800 s) |
| Quests | 178 completed of 183 attempted |
| Deaths | 43 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.2 |
| 4 | 670.3 |
| 5 | 4253.9 |
| 6 | 6283.9 |
| 7 | 7331.7 |
| 8 | 8936.9 |
| 9 | 11148.5 |
| 10 | 13465.8 |
| 11 | 15021.8 |
| 12 | 17301.2 |
| 13 | 20094.8 |
| 14 | 23087.1 |
| 15 | 25800.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10089 | The Exploration Society | 3 | completed | 8.8 | 9.3 | 0.6 |
| 10087 | The Dominion Legions | 3 | completed | 10.2 | 10.7 | 0.6 |
| 10090 | The Settlement Authority | 3 | completed | 11.4 | 12.0 | 0.6 |
| 10088 | The Royal Collegium | 3 | completed | 12.7 | 13.2 | 0.6 |
| 6780 | Lighting the Way | 3 | completed | 14.9 | 169.6 | 154.7 |
| 5856 | Find Artemis Zin | 3 | completed | 170.1 | 366.6 | 196.4 |
| 5857 | Eldan Insecurity | 3 | completed | 367.3 | 471.5 | 104.3 |
| 5867 | Rerouting Power | 3 | completed | 472.1 | 612.6 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 613.2 | 670.3 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 671.0 | 672.4 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 673.6 | 704.4 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 730.5 | 755.6 | 25.1 |
| 8963 | Eldan Transmitter  | 3 | completed | 791.8 | 792.4 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 839.9 | 840.5 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 858.0 | 960.9 | 102.9 |
| 8967 | The Wealthy Bones | 3 | completed | 962.3 | 962.8 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 964.0 | 1654.2 | 690.2 |
| 5860 | Automated Repairs | 4 | completed | 1654.9 | 1805.7 | 150.8 |
| 5959 | The Key to Power | 4 | completed | 1806.3 | 2284.2 | 478.0 |
| 5861 | Unlocking Knowledge | 4 | completed | 2284.8 | 2286.1 | 1.3 |
| 8826 | The Elder Cube | 4 | completed | 2286.7 | 2288.3 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 2289.4 | 2747.7 | 458.3 |
| 5865 | Lost in the Fog | 5 | accepted | 2748.8 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 3688.0 | 4253.9 | 565.9 |
| 9165 | The Amenities of Lightreach | 5 | completed | 5545.6 | 5698.2 | 152.7 |
| 6602 | First Impressions | 6 | completed | 5706.8 | 5726.0 | 19.3 |
| 6603 | Lightreach Mission | 6 | completed | 5726.8 | 6294.3 | 567.5 |
| 6607 | Heightened Security | 6 | completed | 5741.5 | 5897.9 | 156.5 |
| 6608 | Building Up the Mission | 6 | completed | 5904.2 | 6225.0 | 320.8 |
| 6609 | Mysteries from the Lake | 6 | completed | 6237.5 | 6283.9 | 46.3 |
| 6604 | Vigilance | 6 | completed | 6299.6 | 6387.9 | 88.3 |
| 6605 | Against All Odds | 6 | completed | 6388.6 | 6498.6 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 6513.4 | 6623.6 | 110.2 |
| 9874 | Expedition: Lost in the Ring | 6 | accepted | 6642.9 |  |  |
| 9453 | Venture into Deradune! | 6 | completed | 6664.1 | 6792.9 | 128.7 |
| 3165 | Bloodrush | 6 | completed | 6793.5 | 6975.1 | 181.6 |
| 3167 | Scent of Blood | 6 | completed | 6997.2 | 7121.0 | 123.8 |
| 3170 | Blood for Blood | 6 | completed | 7121.6 | 7151.9 | 30.3 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 7178.4 | 7236.5 | 58.0 |
| 3395 | A Skull Without a Home | 6 | completed | 7240.5 | 7248.5 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 7249.1 | 7254.2 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 7261.4 | 7269.3 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 7284.8 | 7309.9 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 7328.8 | 7331.4 | 2.6 |
| 10073 | Support Training: Healing | 6 | completed | 7335.2 | 7389.5 | 54.3 |
| 3295 | Survival of the Fittest | 6 | completed | 7415.0 | 7446.7 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 7477.0 | 7479.8 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 7498.2 | 7752.1 | 253.9 |
| 6785 | Boon of Hydris | 6 | completed | 8043.3 | 8065.2 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 8066.4 | 8280.7 | 214.3 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 8300.3 | 8361.2 | 60.9 |
| 6779 | No Refunds | 7 | completed | 8364.5 | 8378.9 | 14.4 |
| 6601 | Veggie Launcher | 7 | completed | 8379.5 | 8424.9 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 8475.7 | 8488.0 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 8488.6 | 8936.6 | 448.0 |
| 6592 | Mouths To Feed  | 7 | completed | 8588.0 | 8818.4 | 230.4 |
| 6593 | Spirits To Tend | 7 | completed | 8824.5 | 8877.6 | 53.1 |
| 6594 | Hearts To Grow | 7 | completed | 8896.0 | 8928.5 | 32.5 |
| 6588 | Fair Trade | 7 | completed | 8937.6 | 9110.6 | 173.1 |
| 6589 | Treacherous Territory | 7 | completed | 9166.4 | 9168.4 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 9169.0 | 9267.8 | 98.9 |
| 6591 | The Face of Justice | 7 | completed | 9268.5 | 9286.0 | 17.5 |
| 6600 | The Weight of Victory | 7 | completed | 9310.1 | 9310.7 | 0.6 |
| 3179 | Totem Raider | 7 | achieved | 9311.9 |  |  |
| 5444 | Explosive Mammodin | 7 | completed | 9541.1 | 9650.8 | 109.7 |
| 3302 | Mojo Moodies | 7 | completed | 9656.2 | 10049.0 | 392.8 |
| 3304 | Tamolo's Necromojo | 7 | completed | 10049.7 | 10188.1 | 138.5 |
| 5799 | The Staff and the Shaman | 7 | completed | 10205.9 | 10248.8 | 42.9 |
| 3297 | Eaten! | 7 | completed | 10258.9 | 10333.2 | 74.4 |
| 6334 | Surface-to-Air | 7 | completed | 10412.2 | 10464.8 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 10539.0 | 10609.5 | 70.4 |
| 3369 | Clanlord Makaza | 8 | completed | 10616.4 | 10634.3 | 17.8 |
| 5943 | Scout Jagged Rock | 8 | completed | 10635.0 | 10698.3 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 10698.9 | 11013.0 | 314.1 |
| 5607 | Capture the Mercenary | 8 | completed | 11013.6 | 11123.0 | 109.4 |
| 5608 | What's Mine is Mine | 8 | completed | 11149.3 | 11247.0 | 97.7 |
| 3163 | A Captive Audience | 8 | completed | 11273.4 | 11278.7 | 5.3 |
| 3347 | Arrival of the Luminai | 8 | completed | 11279.3 | 11290.6 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 11301.8 | 11305.6 | 3.8 |
| 3160 | Cornered Prey | 8 | completed | 11306.2 | 11393.1 | 86.8 |
| 5501 | Dark Moodie Magic | 8 | completed | 11420.1 | 11427.6 | 7.5 |
| 6599 | Shrine of the Masters | 8 | completed | 11466.0 | 11466.6 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 11496.5 | 11739.8 | 243.3 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 11741.4 | 11821.2 | 79.7 |
| 6581 | Better Than This | 8 | completed | 11823.2 | 11900.4 | 77.2 |
| 6584 | Tracking Mistclaw | 8 | completed | 11917.5 | 11984.9 | 67.5 |
| 6575 | A Healing Hand | 8 | completed | 11986.4 | 12108.3 | 122.0 |
| 6577 | Unfortunate Force | 8 | accepted | 12108.9 |  |  |
| 6576 | The Storm's Power | 8 | completed | 12109.7 | 12298.4 | 188.7 |
| 6580 | More than Clay Jars | 8 | completed | 12300.6 | 12416.1 | 115.5 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 12418.5 | 12581.5 | 163.1 |
| 6598 | A Bad Snog | 9 | completed | 12583.1 | 13205.4 | 622.3 |
| 6887 | Out For Lunch | 9 | completed | 13217.9 | 13268.7 | 50.8 |
| 6888 | Kill Them All... for Science | 9 | completed | 13279.0 | 13711.4 | 432.4 |
| 6891 | Bug Zapper | 9 | completed | 13712.1 | 13732.2 | 20.1 |
| 6892 | Pincer Business | 9 | completed | 13733.0 | 13756.3 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 13756.9 | 13858.2 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 13871.5 | 14011.3 | 139.8 |
| 6890 | Lost In The Woods | 9 | completed | 14039.3 | 14117.7 | 78.5 |
| 6893 | Egg-Septional Coordination | 9 | completed | 14148.2 | 14217.9 | 69.7 |
| 7016 |  | 9 | completed | 14219.2 | 14255.9 | 36.7 |
| 5625 | Small Modifications | 9 | completed | 14257.1 | 14429.5 | 172.4 |
| 5626 | The Carnivorizor | 9 | completed | 14430.2 | 14490.6 | 60.4 |
| 5627 | Rogue Razortails | 9 | completed | 14491.5 | 14526.7 | 35.2 |
| 5628 | Huge Success! | 9 | completed | 14527.5 | 14617.0 | 89.5 |
| 5692 | Terminite Containment | 9 | completed | 14663.6 | 14691.9 | 28.4 |
| 5714 | Turn Up the Heat | 9 | completed | 14692.8 | 15021.8 | 329.0 |
| 5758 | Mitey Infestation | 9 | completed | 15023.4 | 15258.6 | 235.2 |
| 5752 | Breaking Eggs | 9 | completed | 15261.1 | 15338.5 | 77.3 |
| 5751 | Venom Sacs | 9 | completed | 15339.1 | 15569.8 | 230.7 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 15585.2 | 15641.1 | 55.9 |
| 5693 | Into the Lab Below | 9 | completed | 15666.9 | 15721.2 | 54.3 |
| 5698 | Terminite Tissue Trial | 9 | completed | 15722.0 | 15921.7 | 199.7 |
| 5694 | Fragments of the Past | 9 | completed | 15948.2 | 16021.1 | 72.9 |
| 5695 | Powering the Fail-Safe | 9 | completed | 16021.7 | 16127.3 | 105.6 |
| 5696 | Terminated! | 9 | completed | 16128.0 | 16198.9 | 70.9 |
| 3507 | Chua Troubles | 9 | completed | 16200.3 | 16263.6 | 63.3 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 16274.7 | 16275.3 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 16317.6 | 16319.8 | 2.1 |
| 5510 | Diplomatic Preparations | 10 | completed | 16320.4 | 16673.7 | 353.3 |
| 5511 | Hostile Negotiations | 10 | completed | 16674.3 | 16749.0 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 16749.9 | 16769.4 | 19.5 |
| 5517 | Autarka's Response | 10 | completed | 16770.2 | 17301.2 | 530.9 |
| 5519 | Picking up the Pieces  | 10 | completed | 17302.0 | 17448.0 | 146.0 |
| 5513 | Challenge the Strongest | 10 | completed | 17466.9 | 17681.3 | 214.4 |
| 5514 | Innovative Methods | 10 | completed | 17682.8 | 17902.7 | 219.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 17904.2 | 18006.4 | 102.2 |
| 5632 | Cause and Defect | 10 | completed | 18036.2 | 18216.8 | 180.6 |
| 5688 | Zamm in a Jam | 10 | completed | 18241.2 | 18647.9 | 406.7 |
| 6914 | Security Protocol | 10 | completed | 18709.5 | 18795.1 | 85.6 |
| 6910 | The Datacube Tells All | 10 | completed | 18796.7 | 18946.3 | 149.6 |
| 6911 | Creepy Origins | 10 | completed | 18947.0 | 19031.3 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 19032.0 | 19171.5 | 139.5 |
| 6913 | Seeing is Believing | 10 | completed | 19172.1 | 19394.7 | 222.6 |
| 6916 | Ultrasonic Barriers | 10 | completed | 19400.5 | 19532.0 | 131.5 |
| 6915 | Antiquities Below the Soil | 10 | completed | 19534.3 | 19724.2 | 189.9 |
| 6917 | Power It Up | 10 | completed | 19725.1 | 19821.2 | 96.1 |
| 6918 | Unnatural Selection | 10 | completed | 19879.5 | 20275.6 | 396.1 |
| 6885 | Language of the Gods | 11 | completed | 20322.4 | 20505.0 | 182.6 |
| 6878 | Deciphering the Unknown | 11 | completed | 20518.3 | 20678.8 | 160.4 |
| 6879 | Blackout | 11 | completed | 20679.4 | 20776.0 | 96.5 |
| 6884 | Keep Them Separated | 11 | completed | 20776.7 | 20982.4 | 205.7 |
| 6880 | Fade from Black | 11 | completed | 20995.3 | 21071.2 | 75.9 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 21071.8 | 21180.9 | 109.1 |
| 6882 | Blinding Light | 11 | completed | 21181.6 | 21276.8 | 95.2 |
| 6883 | Shimmer of Hope | 11 | completed | 21277.5 | 21278.1 | 0.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 21302.4 | 21381.6 | 79.2 |
| 7047 | Mine Control | 11 | completed | 21400.8 | 21445.4 | 44.6 |
| 5521 | Primal Air Energies | 11 | completed | 21446.7 | 21562.1 | 115.5 |
| 5520 | Demoralize Them | 11 | completed | 21563.4 | 21764.3 | 200.9 |
| 3509 | An Aurin Infestation | 11 | completed | 21817.4 | 21896.6 | 79.2 |
| 5633 | Into the Wild | 11 | completed | 21897.3 | 21986.1 | 88.8 |
| 5634 | Wildwood Terraformer | 11 | completed | 21986.8 | 22447.7 | 460.9 |
| 5650 | The Guardian of the Grove | 11 | completed | 22476.7 | 22535.6 | 58.9 |
| 3645 |  | 11 | accepted | 22591.4 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 22603.6 | 22727.7 | 124.0 |
| 5881 | Conservation Efforts | 12 | completed | 22729.8 | 22880.0 | 150.2 |
| 5911 | Lost Mammodin | 12 | completed | 22880.7 | 22960.2 | 79.6 |
| 5914 | Delivering the Bad News | 12 | completed | 22960.9 | 23087.1 | 126.1 |
| 5915 | Poacher Hunt | 12 | completed | 23087.9 | 23090.8 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 23091.5 | 23259.1 | 167.6 |
| 5922 | What Must Be Done | 12 | completed | 23259.7 | 23272.2 | 12.4 |
| 6037 | Firewalker SOS | 12 | completed | 23310.5 | 23343.8 | 33.3 |
| 6045 | Hunting the Mercenary | 12 | completed | 23344.5 | 23452.9 | 108.4 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 23453.6 | 23545.2 | 91.7 |
| 6047 | The Root of Treachery | 12 | completed | 23555.1 | 23662.1 | 107.0 |
| 6052 | Up in Flames | 12 | completed | 23703.1 | 23783.7 | 80.6 |
| 6656 | Baiting the Giant | 12 | completed | 23787.8 | 23877.2 | 89.3 |
| 6648 | A Vigilant Defense | 12 | completed | 23915.1 | 23934.7 | 19.6 |
| 6649 | Into the Woods | 12 | completed | 23935.4 | 24034.9 | 99.5 |
| 6650 | Scientific Method | 12 | completed | 24035.5 | 24295.0 | 259.4 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 24319.2 | 24460.2 | 141.0 |
| 6814 | Delayed Delivery | 12 | completed | 24479.9 | 24481.1 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 24482.3 | 24567.8 | 85.5 |
| 6652 | Planned Fallout | 12 | completed | 24568.5 | 24717.2 | 148.6 |
| 6806 | Quarantine Enforcement | 12 | completed | 24717.9 | 24943.1 | 225.2 |
| 6653 | The Antidote | 12 | completed | 24943.8 | 25101.6 | 157.9 |
| 6737 | An Act of Aggression | 12 | completed | 25143.3 | 25231.1 | 87.8 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 25231.9 | 25247.1 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 25247.8 | 25328.5 | 80.7 |
| 6615 | Ravenok Menace | 12 | completed | 25329.2 | 25524.9 | 195.8 |
| 6613 | Locating the Crash Site | 12 | completed | 25525.7 | 25641.3 | 115.5 |
| 6617 | Identifying the Deceased | 12 | completed | 25641.9 | 25800.7 | 158.7 |
| 8964 | Girrok Ate My Status Report | 5 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 1/3 after 3 attempts (45 s last) |  |
| accept_refused | 1 | 8964 Girrok Ate My Status Report | the server didn't accept the quest | no ServerQuestStateChange Accepted from Girrok Vomit (51018) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| no_spawn | 4 | 9874  | a creature the quest needs has no spawn in the world data | no spawn of [68961, 69012, 69029, 69030] ("Transport to Fragment Zero", "Transport to Fragment Zero", "Transport to Fragment Zero") in world 3180 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 9874 Expedition: Lost in the Ring | the objective didn't advance in three tries | activate [68961, 69012, 69029, 69030]; objective text: "Use the transport ship"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| turn_in_refused | 1 | 3179 Totem Raider | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 1
- action_set_updates: 11
- activations: 429
- amps_taken: 12
- attackers_cleared: 100
- bags_equipped: 2
- bags_full: 76
- cast_refused_0x33: 249
- cast_refused_0xB6: 576
- cast_refused_0xD: 2
- casts: 5677
- client_packets_received: 555852
- combat_log_entries: 26985
- creatures_avoided: 10
- csi_answered: 68
- deaths: 43
- doors: 70
- equipped_upgrades: 26
- events_finished: 1
- events_joined: 1
- fight_notes: 40
- fight_seconds: 6085
- fight_secs_died: 195
- fight_secs_futile: 481
- fight_secs_goal: 0
- fight_secs_killed: 5229
- fight_secs_timeout: 180
- fights_died: 22
- fights_futile: 30
- fights_goal: 1
- fights_killed: 509
- fights_timeout: 3
- fights_unfinished: 56
- group_quests_skipped: 9
- heals_cast: 186
- holdouts_ended: 9
- holocrypt_wakes: 32
- items_discarded: 324
- items_sold: 81
- junk_deleted: 249
- kills: 509
- loot_granted: 1058
- loot_offered: 1076
- metres_straight: 140525.2911855116
- metres_walked: 139679.78754437945
- objective_attempts: 351
- path_missions_tried: 3
- position_resyncs: 16
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 12
- quests_completed: 178
- repair_not_reached: 5
- repairs: 5
- rest_heals: 42
- retreats: 10
- server_warnings_by_tag: {'Ability': 1, 'MoveCheck': 5, 'Quest': 2, 'Terrain': 1, 'ZoneChange': 25, 'untagged': 2}
- shields_cast: 28
- spell_cast_notes: 8
- spells_started: 36104
- taxi_flights: 3
- taxi_gate_other_world: 3
- taxi_no_margin: 6
- taxi_no_no_node_near_target: 308
- taxi_no_no_unlocked_nodes: 153
- taxi_no_no_vendor_in_reach: 336
- taxi_notes: 80
- taxi_s: 414
- teleports: 102
- time_combat_s: 6421
- time_dialog_s: 169
- time_housekeeping_s: 82
- time_loot_s: 429
- time_overhead_s: 563
- time_pump_s: 25430
- time_recover_s: 1639
- time_side_s: 159
- time_stuck_s: 781
- time_travel_s: 15138
- time_using_s: 1202
- training_room_entries: 1
- travel_calls: 809
- turn_in_room_made: 0
- units_credited: 432
- units_missed: 3
- vacuums: 499
- xp_kill: 34983
- xp_kill_events: 527
- xp_other: 456
- xp_quest: 64482
- xp_rest_bonus: 0
- zone_changes: 446
