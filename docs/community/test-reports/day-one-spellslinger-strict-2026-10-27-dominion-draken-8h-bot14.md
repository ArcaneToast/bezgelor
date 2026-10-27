# Day one: spellslinger (Dominion, draken), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `b3095e60` |
| Race | draken |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 26976.0 s (budget 28800 s) |
| Quests | 177 completed of 184 attempted |
| Deaths | 33 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=draken DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.2 |
| 4 | 1048.3 |
| 5 | 2800.9 |
| 6 | 4831.3 |
| 7 | 6375.9 |
| 8 | 7856.5 |
| 9 | 9749.1 |
| 10 | 12196.4 |
| 11 | 13910.7 |
| 12 | 16518.1 |
| 13 | 20372.5 |
| 14 | 23923.3 |
| 15 | 26975.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5593 | Mind the Mines, Scrap the Scrab | 3 | completed | 9.1 | 99.9 | 90.8 |
| 5573 | Powering Down | 3 | completed | 100.6 | 221.6 | 121.0 |
| 5596 | Ordnance Recovery | 3 | completed | 222.2 | 293.9 | 71.7 |
| 5814 | Forward March | 3 | completed | 294.4 | 295.0 | 0.6 |
| 8855 | Stasis, Interrupted | 3 | completed | 295.5 | 717.9 | 422.4 |
| 10139 | The Eldan Enigma | 3 | completed | 721.5 | 722.1 | 0.6 |
| 5684 | Spatial Anomaly  | 3 | completed | 745.8 | 764.2 | 18.5 |
| 5584 | Venomous Intent | 3 | completed | 801.2 | 963.8 | 162.7 |
| 8980 | Don't Anger the Zax | 3 | completed | 998.6 | 999.1 | 0.6 |
| 8973 | Look What the Eldan Dregged In | 3 | completed | 1047.7 | 1048.3 | 0.6 |
| 8976 | Death Before Dishonor | 3 | completed | 1049.6 | 1050.1 | 0.6 |
| 5582 | Data Grab | 4 | completed | 1089.2 | 1145.8 | 56.6 |
| 6232 | It Smells Worse on the Inside | 4 | completed | 1194.5 | 1195.0 | 0.6 |
| 5609 | Fire and Brimstone | 4 | accepted | 1210.7 |  |  |
| 5713 | Search and Seizure | 4 | completed | 1776.9 | 1888.9 | 112.0 |
| 5597 | Dregs and Thieves | 4 | completed | 1948.7 | 2138.3 | 189.5 |
| 5604 | Tactical Demolitions  | 4 | completed | 2139.0 | 2276.0 | 137.0 |
| 5623 | Moving Up | 5 | completed | 2276.6 | 2277.1 | 0.6 |
| 5583 | Heavy Armor | 5 | completed | 2278.7 | 2720.9 | 442.2 |
| 5580 | Enforced Radio Silence | 5 | completed | 2740.4 | 2800.9 | 60.5 |
| 5594 | Last Resistance | 5 | completed | 2801.6 | 2991.6 | 190.0 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3851.4 | 4007.5 | 156.1 |
| 6811 | First Impressions | 6 | completed | 4015.5 | 4034.8 | 19.3 |
| 6603 | Lightreach Mission | 6 | completed | 4035.4 | 4831.3 | 795.9 |
| 6607 | Heightened Security | 6 | completed | 4050.0 | 4250.7 | 200.8 |
| 6608 | Building Up the Mission | 6 | completed | 4263.4 | 4762.3 | 498.9 |
| 6609 | Mysteries from the Lake | 6 | completed | 4774.8 | 4821.0 | 46.2 |
| 6604 | Vigilance | 6 | completed | 4832.0 | 4920.2 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 4920.9 | 5030.9 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 5045.6 | 5155.8 | 110.2 |
| 10074 | Support Training: Healing | 6 | completed | 5177.2 | 5240.9 | 63.8 |
| 6785 | Boon of Hydris | 6 | completed | 5267.7 | 5289.5 | 21.8 |
| 6610 | Glitterfur Assistance | 6 | completed | 5290.7 | 5622.3 | 331.6 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 5642.2 | 5703.1 | 60.9 |
| 9453 | Venture into Deradune! | 6 | completed | 5863.9 | 5993.0 | 129.1 |
| 3165 | Bloodrush | 6 | completed | 5993.6 | 6175.1 | 181.5 |
| 3167 | Scent of Blood | 6 | completed | 6197.2 | 6318.7 | 121.6 |
| 3170 | Blood for Blood | 6 | completed | 6319.3 | 6354.4 | 35.0 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 6381.0 | 6439.0 | 58.0 |
| 3395 | A Skull Without a Home | 6 | completed | 6443.0 | 6451.0 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 6451.6 | 6456.7 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 6463.8 | 6471.7 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 6487.2 | 6512.3 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6531.2 | 6533.8 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 6557.0 | 6588.7 | 31.6 |
| 5420 | Fights of Passage | 6 | completed | 6618.9 | 6621.7 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 6640.0 | 6958.8 | 318.8 |
| 3297 | Eaten! | 7 | completed | 6965.6 | 7039.9 | 74.3 |
| 3316 | Blasphemous Moodies | 7 | completed | 7066.0 | 7108.3 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 7108.9 | 7478.9 | 370.0 |
| 3304 | Tamolo's Necromojo | 7 | completed | 7479.5 | 7676.5 | 197.0 |
| 5799 | The Staff and the Shaman | 7 | completed | 7677.4 | 7720.1 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 7764.5 | 7871.3 | 106.8 |
| 3179 | Totem Raider | 7 | completed | 7880.5 | 8097.2 | 216.7 |
| 6334 | Surface-to-Air | 7 | completed | 8154.6 | 8207.1 | 52.5 |
| 6485 | Unstable Accelerite | 7 | completed | 8281.4 | 8351.6 | 70.2 |
| 6593 | Spirits To Tend | 7 | completed | 8388.0 | 8440.9 | 52.9 |
| 6592 | Mouths To Feed  | 7 | completed | 8446.5 | 8651.4 | 204.9 |
| 6594 | Hearts To Grow | 7 | completed | 8665.2 | 8697.7 | 32.5 |
| 6779 | No Refunds | 7 | completed | 8732.4 | 8746.6 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 8747.2 | 8792.4 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 8843.1 | 8855.5 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 8856.1 | 8948.7 | 92.6 |
| 6588 | Fair Trade | 7 | completed | 8949.6 | 9122.5 | 172.9 |
| 6589 | Treacherous Territory | 7 | completed | 9178.3 | 9180.3 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 9180.9 | 9279.7 | 98.8 |
| 6591 | The Face of Justice | 7 | completed | 9280.3 | 9303.0 | 22.7 |
| 6600 | The Weight of Victory | 7 | completed | 9327.2 | 9327.8 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 9344.2 | 9438.7 | 94.5 |
| 6582 | Dangerous Highlands | 8 | completed | 9439.5 | 9765.4 | 325.9 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 9766.9 | 9847.5 | 80.6 |
| 6581 | Better Than This | 8 | completed | 9849.5 | 9926.7 | 77.2 |
| 6599 | Shrine of the Masters | 8 | completed | 9958.6 | 9959.2 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 9960.4 | 10082.5 | 122.0 |
| 6577 | Unfortunate Force | 8 | accepted | 10083.1 |  |  |
| 6576 | The Storm's Power | 8 | completed | 10083.8 | 10272.6 | 188.8 |
| 6580 | More than Clay Jars | 8 | completed | 10274.8 | 10389.4 | 114.6 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 10391.6 | 10579.5 | 187.9 |
| 5501 | Dark Moodie Magic | 8 | completed | 10580.7 | 10588.3 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 10599.3 | 10617.4 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 10618.1 | 10681.3 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 10682.0 | 11032.3 | 350.4 |
| 5607 | Capture the Mercenary | 8 | achieved | 11032.9 |  |  |
| 5608 | What's Mine is Mine | 8 | completed | 11326.1 | 11483.3 | 157.2 |
| 3162 | Communications Blackout | 8 | completed | 11509.4 | 11513.1 | 3.8 |
| 3160 | Cornered Prey | 8 | completed | 11513.8 | 11625.5 | 111.7 |
| 5625 | Small Modifications | 9 | completed | 11652.6 | 11983.5 | 330.9 |
| 5626 | The Carnivorizor | 9 | completed | 11984.1 | 12058.5 | 74.4 |
| 5627 | Rogue Razortails | 9 | completed | 12059.3 | 12094.0 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 12094.6 | 12196.3 | 101.6 |
| 5692 | Terminite Containment | 9 | completed | 12242.6 | 12270.9 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 12271.5 | 12685.8 | 414.3 |
| 5758 | Mitey Infestation | 9 | completed | 12687.2 | 12975.8 | 288.5 |
| 5752 | Breaking Eggs | 9 | completed | 12978.3 | 13055.3 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 13056.0 | 13321.6 | 265.6 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 13337.0 | 13392.9 | 55.9 |
| 5693 | Into the Lab Below | 9 | completed | 13418.6 | 13472.3 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 13473.0 | 13710.3 | 237.3 |
| 5694 | Fragments of the Past | 9 | completed | 13736.9 | 13809.6 | 72.8 |
| 5695 | Powering the Fail-Safe | 9 | completed | 13810.3 | 13910.7 | 100.4 |
| 5696 | Terminated! | 9 | completed | 13911.5 | 13982.3 | 70.8 |
| 7016 |  | 9 | completed | 13983.7 | 14020.4 | 36.7 |
| 6890 | Lost In The Woods | 9 | completed | 14021.6 | 14099.7 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 14100.3 | 14151.9 | 51.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 14161.5 | 14567.1 | 405.6 |
| 6891 | Bug Zapper | 9 | completed | 14567.8 | 14588.0 | 20.2 |
| 6892 | Pincer Business | 9 | completed | 14588.9 | 14612.3 | 23.4 |
| 6889 | Better, Faster, Stronger | 9 | completed | 14613.0 | 14714.6 | 101.6 |
| 6597 | Raving Ravenok | 9 | completed | 14727.9 | 14874.8 | 146.8 |
| 6598 | A Bad Snog | 9 | completed | 14895.2 | 15400.7 | 505.6 |
| 6893 | Egg-Septional Coordination | 9 | completed | 15443.2 | 15513.2 | 70.0 |
| 6908 | Exciting Discoveries | 10 | completed | 15543.3 | 15589.9 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 15590.6 | 16055.9 | 465.3 |
| 6911 | Creepy Origins | 10 | completed | 16056.5 | 16141.0 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 16141.7 | 16287.3 | 145.7 |
| 6913 | Seeing is Believing | 10 | completed | 16288.1 | 16513.9 | 225.8 |
| 6916 | Ultrasonic Barriers | 10 | completed | 16519.9 | 16750.5 | 230.5 |
| 6914 | Security Protocol | 10 | completed | 16751.1 | 17194.7 | 443.6 |
| 6915 | Antiquities Below the Soil | 10 | completed | 17196.9 | 17525.3 | 328.4 |
| 6917 | Power It Up | 10 | completed | 17526.2 | 17622.2 | 95.9 |
| 6918 | Unnatural Selection | 10 | completed | 17680.3 | 18145.7 | 465.4 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 18147.8 | 18148.4 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 18163.9 | 18165.8 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 18166.5 | 18499.9 | 333.4 |
| 5511 | Hostile Negotiations | 10 | completed | 18500.6 | 18575.3 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 18576.1 | 18595.5 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 18596.2 | 18908.8 | 312.6 |
| 5519 | Picking up the Pieces  | 10 | completed | 18909.5 | 19056.5 | 146.9 |
| 5513 | Challenge the Strongest | 10 | completed | 19075.3 | 19309.9 | 234.6 |
| 5514 | Innovative Methods | 10 | completed | 19311.3 | 19516.4 | 205.1 |
| 5515 | Secrets of the Falkrin | 10 | completed | 19517.6 | 19636.4 | 118.8 |
| 5632 | Cause and Defect | 10 | completed | 19666.1 | 19834.5 | 168.4 |
| 5688 | Zamm in a Jam | 10 | completed | 19858.8 | 20312.7 | 453.9 |
| 3509 | An Aurin Infestation | 11 | completed | 20315.5 | 20372.5 | 57.0 |
| 5633 | Into the Wild | 11 | completed | 20373.3 | 20460.2 | 86.9 |
| 5634 | Wildwood Terraformer | 11 | completed | 20460.9 | 20829.1 | 368.2 |
| 5650 | The Guardian of the Grove | 11 | completed | 20857.9 | 21101.9 | 243.9 |
| 5521 | Primal Air Energies | 11 | completed | 21154.9 | 21272.4 | 117.5 |
| 5520 | Demoralize Them | 11 | completed | 21273.7 | 21482.7 | 209.0 |
| 3645 |  | 11 | accepted | 21483.9 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 21485.2 |  |  |
| 6885 | Language of the Gods | 11 | completed | 21622.5 | 21810.1 | 187.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 21823.5 | 21917.6 | 94.1 |
| 7047 | Mine Control | 11 | completed | 21936.7 | 21987.7 | 51.1 |
| 6656 | Baiting the Giant | 12 | completed | 21989.0 | 22084.2 | 95.2 |
| 6648 | A Vigilant Defense | 12 | completed | 22123.7 | 22143.4 | 19.7 |
| 6649 | Into the Woods | 12 | completed | 22144.1 | 22306.6 | 162.6 |
| 6650 | Scientific Method | 12 | completed | 22307.3 | 22666.0 | 358.7 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 22690.4 | 22825.6 | 135.2 |
| 6814 | Delayed Delivery | 12 | completed | 22826.4 | 22827.6 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 22828.8 | 22919.5 | 90.7 |
| 6652 | Planned Fallout | 12 | completed | 22920.2 | 23121.2 | 201.1 |
| 6806 | Quarantine Enforcement | 12 | completed | 23121.9 | 23596.2 | 474.3 |
| 6653 | The Antidote | 12 | completed | 23596.8 | 23762.2 | 165.4 |
| 6737 | An Act of Aggression | 12 | completed | 23803.7 | 23924.7 | 121.0 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 23925.4 | 23940.6 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 23941.3 | 24021.6 | 80.4 |
| 6615 | Ravenok Menace | 12 | completed | 24022.3 | 24278.9 | 256.6 |
| 6613 | Locating the Crash Site | 12 | completed | 24279.7 | 24395.1 | 115.4 |
| 6617 | Identifying the Deceased | 12 | completed | 24395.8 | 24554.4 | 158.6 |
| 6644 | Copperworth Village | 12 | completed | 24555.1 | 24629.7 | 74.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 24630.4 | 24745.0 | 114.6 |
| 6734 | Knock Knock | 12 | completed | 24745.6 | 24771.7 | 26.1 |
| 6632 | Tall Tales | 12 | completed | 24772.5 | 24828.9 | 56.3 |
| 6636 | Ikthian Insights | 12 | completed | 24829.5 | 24958.8 | 129.3 |
| 6634 | Unidentified Flying Object | 12 | completed | 24959.5 | 25056.0 | 96.5 |
| 6635 | Dead End | 12 | completed | 25063.9 | 25347.8 | 283.9 |
| 6616 | Scaring the Scavengers | 12 | completed | 25401.7 | 25498.8 | 97.1 |
| 6037 | Firewalker SOS | 12 | completed | 25500.0 | 25533.3 | 33.3 |
| 6045 | Hunting the Mercenary | 12 | completed | 25534.0 | 25642.3 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 25643.0 | 25774.5 | 131.5 |
| 6047 | The Root of Treachery | 12 | completed | 25783.4 | 25897.0 | 113.6 |
| 6052 | Up in Flames | 12 | completed | 25938.0 | 26013.9 | 75.9 |
| 5924 | A Shocking Solution | 12 | completed | 26018.2 | 26161.9 | 143.8 |
| 5881 | Conservation Efforts | 12 | completed | 26163.9 | 26335.2 | 171.3 |
| 5911 | Lost Mammodin | 12 | completed | 26335.8 | 26371.0 | 35.2 |
| 5914 | Delivering the Bad News | 12 | completed | 26371.7 | 26487.1 | 115.4 |
| 5915 | Poacher Hunt | 12 | completed | 26487.8 | 26490.6 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 26491.3 | 26713.9 | 222.6 |
| 5922 | What Must Be Done | 12 | completed | 26714.5 | 26733.8 | 19.3 |
| 3622 | A Grave Threat | 13 | completed | 26777.9 | 26797.8 | 19.9 |
| 5883 | Honor the Dead | 13 | completed | 26798.4 | 26831.3 | 32.9 |
| 5925 | A Meeting in Darkness | 13 | accepted | 26831.9 |  |  |
| 3655 | Collecting Bones | 13 | accepted | 26867.9 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5609 Fire and Brimstone | the objective didn't advance in three tries | activate [24312]; objective text: "Burn $m(creature=24312)"; progress 2/3 after 3 attempts (0 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1053 (type 0, object 157) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1328 (type 0, object 197) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1766 (type 0, object 308) not completed |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| turn_in_refused | 1 | 5607 Capture the Mercenary | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 5925 A Meeting in Darkness | the objective didn't advance in three tries | {:zone, 1369}; objective text: "Find Witchwake Cavern"; progress 0/1 after 3 attempts (1 s last) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 10
- activations: 506
- amps_taken: 11
- attackers_cleared: 118
- bags_equipped: 2
- bags_full: 75
- cast_refused_0xA7: 2
- cast_refused_0xF: 140
- casts: 6100
- client_packets_received: 618956
- combat_log_entries: 37816
- creatures_avoided: 4
- csi_answered: 67
- deaths: 33
- doors: 22
- equipped_upgrades: 29
- events_not_started: 1
- fight_notes: 40
- fight_seconds: 7475
- fight_secs_died: 152
- fight_secs_futile: 531
- fight_secs_goal: 0
- fight_secs_killed: 6612
- fight_secs_timeout: 180
- fights_died: 18
- fights_futile: 41
- fights_goal: 2
- fights_killed: 488
- fights_timeout: 3
- fights_unfinished: 64
- group_quests_skipped: 9
- heals_cast: 246
- holdouts_ended: 9
- holocrypt_wakes: 22
- items_discarded: 308
- items_sold: 103
- junk_deleted: 236
- kills: 488
- loot_granted: 1057
- loot_offered: 1064
- metres_straight: 139597.81471651688
- metres_walked: 139597.8147165172
- objective_attempts: 352
- path_missions_tried: 3
- position_resyncs: 6
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 177
- repairs: 6
- rest_heals: 121
- retreats: 9
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 4, 'MoveCheck': 6, 'Terrain': 1, 'ZoneChange': 36}
- spell_cast_notes: 7
- spells_started: 47492
- taxi_flights: 2
- taxi_gate_other_world: 2
- taxi_no_margin: 9
- taxi_no_no_node_near_target: 307
- taxi_no_no_unlocked_nodes: 89
- taxi_no_no_vendor_in_reach: 366
- taxi_notes: 80
- taxi_s: 256
- teleports: 73
- time_combat_s: 7847
- time_dialog_s: 230
- time_housekeeping_s: 83
- time_loot_s: 407
- time_overhead_s: 543
- time_pump_s: 26614
- time_recover_s: 1732
- time_side_s: 77
- time_stuck_s: 307
- time_travel_s: 14697
- time_using_s: 1359
- training_room_entries: 1
- travel_calls: 775
- turn_in_room_made: 0
- units_credited: 450
- units_missed: 4
- vacuums: 482
- xp_kill: 33809
- xp_kill_events: 516
- xp_other: 76
- xp_quest: 66251
- xp_rest_bonus: 0
- zone_changes: 399
