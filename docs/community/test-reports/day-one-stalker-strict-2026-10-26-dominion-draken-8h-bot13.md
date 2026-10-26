# Day one: stalker (Dominion, draken), strict mode, 2026-10-26

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `0efc6045` |
| Race | draken |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 22023.7 s (budget 28800 s) |
| Quests | 178 completed of 182 attempted |
| Deaths | 13 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=draken DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.1 |
| 4 | 1024.0 |
| 5 | 2418.0 |
| 6 | 4001.6 |
| 7 | 5517.4 |
| 8 | 6432.8 |
| 9 | 8308.0 |
| 10 | 10171.9 |
| 11 | 11412.3 |
| 12 | 13421.2 |
| 13 | 16809.6 |
| 14 | 19252.3 |
| 15 | 22023.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5593 | Mind the Mines, Scrap the Scrab | 3 | completed | 14.0 | 92.8 | 78.7 |
| 5573 | Powering Down | 3 | completed | 93.3 | 214.4 | 121.1 |
| 5596 | Ordnance Recovery | 3 | completed | 214.9 | 286.6 | 71.7 |
| 5814 | Forward March | 3 | completed | 287.3 | 287.9 | 0.6 |
| 8855 | Stasis, Interrupted | 3 | completed | 288.4 | 704.0 | 415.5 |
| 10139 | The Eldan Enigma | 3 | completed | 707.5 | 708.1 | 0.6 |
| 5684 | Spatial Anomaly  | 3 | completed | 731.8 | 750.3 | 18.5 |
| 5584 | Venomous Intent | 3 | completed | 787.2 | 939.5 | 152.3 |
| 8980 | Don't Anger the Zax | 3 | completed | 974.3 | 974.8 | 0.6 |
| 8973 | Look What the Eldan Dregged In | 3 | completed | 1023.4 | 1024.0 | 0.6 |
| 8976 | Death Before Dishonor | 3 | completed | 1025.3 | 1025.9 | 0.6 |
| 5582 | Data Grab | 4 | completed | 1065.0 | 1113.1 | 48.1 |
| 6232 | It Smells Worse on the Inside | 4 | completed | 1161.7 | 1162.3 | 0.6 |
| 5609 | Fire and Brimstone | 4 | completed | 1178.0 | 1670.0 | 492.1 |
| 5597 | Dregs and Thieves | 4 | completed | 1670.6 | 1841.6 | 171.1 |
| 5604 | Tactical Demolitions  | 4 | completed | 1842.4 | 1967.6 | 125.2 |
| 5713 | Search and Seizure | 4 | completed | 1968.7 | 2051.1 | 82.3 |
| 5623 | Moving Up | 5 | accepted | 2071.3 |  |  |
| 5583 | Heavy Armor | 5 | completed | 2108.7 | 2418.0 | 309.3 |
| 5580 | Enforced Radio Silence | 5 | completed | 2418.8 | 2462.4 | 43.6 |
| 5594 | Last Resistance | 5 | completed | 2463.1 | 2660.5 | 197.4 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3382.2 | 3539.6 | 157.4 |
| 6811 | First Impressions | 6 | completed | 3547.9 | 3567.2 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3567.7 | 4071.2 | 503.4 |
| 6607 | Heightened Security | 6 | completed | 3582.3 | 3728.3 | 146.0 |
| 6608 | Building Up the Mission | 6 | completed | 3734.7 | 4001.6 | 266.9 |
| 6609 | Mysteries from the Lake | 6 | completed | 4014.1 | 4060.4 | 46.2 |
| 6604 | Vigilance | 6 | completed | 4071.8 | 4160.0 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 4160.6 | 4270.6 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 4285.3 | 4395.5 | 110.2 |
| 10069 | Support Training: Tanking | 6 | completed | 4442.2 | 4651.2 | 209.0 |
| 6785 | Boon of Hydris | 6 | completed | 4678.0 | 4699.9 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 4701.1 | 4870.7 | 169.7 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 4873.2 | 4934.0 | 60.8 |
| 9453 | Venture into Deradune! | 6 | completed | 5094.9 | 5224.0 | 129.1 |
| 3165 | Bloodrush | 6 | completed | 5224.6 | 5386.0 | 161.5 |
| 3167 | Scent of Blood | 6 | completed | 5408.4 | 5518.7 | 110.3 |
| 3170 | Blood for Blood | 6 | completed | 5519.3 | 5555.7 | 36.4 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 5560.7 | 5618.8 | 58.0 |
| 3395 | A Skull Without a Home | 6 | completed | 5622.8 | 5630.8 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 5631.4 | 5636.5 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 5643.7 | 5651.5 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 5667.1 | 5692.2 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5711.3 | 5713.9 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 5736.9 | 5768.6 | 31.6 |
| 5420 | Fights of Passage | 6 | completed | 5798.8 | 5801.6 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 5819.9 | 5970.9 | 151.0 |
| 3297 | Eaten! | 7 | completed | 5977.6 | 6051.8 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 6077.9 | 6120.3 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 6120.9 | 6319.5 | 198.7 |
| 3304 | Tamolo's Necromojo | 7 | completed | 6320.1 | 6432.6 | 112.5 |
| 5799 | The Staff and the Shaman | 7 | completed | 6433.4 | 6476.1 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 6520.6 | 6706.2 | 185.7 |
| 3179 | Totem Raider | 7 | completed | 6715.1 | 6805.2 | 90.1 |
| 6334 | Surface-to-Air | 7 | completed | 6862.7 | 6915.3 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 6989.7 | 7060.0 | 70.3 |
| 6593 | Spirits To Tend | 7 | completed | 7096.3 | 7149.3 | 52.9 |
| 6592 | Mouths To Feed  | 7 | completed | 7154.9 | 7346.9 | 191.9 |
| 6594 | Hearts To Grow | 7 | completed | 7360.6 | 7393.2 | 32.6 |
| 6779 | No Refunds | 7 | completed | 7427.9 | 7442.1 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 7442.8 | 7488.0 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 7538.9 | 7551.2 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 7551.9 | 7644.4 | 92.5 |
| 6588 | Fair Trade | 7 | completed | 7645.0 | 7818.1 | 173.1 |
| 6589 | Treacherous Territory | 7 | completed | 7873.9 | 7875.8 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 7876.5 | 7975.3 | 98.8 |
| 6591 | The Face of Justice | 7 | completed | 7975.9 | 7989.1 | 13.2 |
| 6600 | The Weight of Victory | 7 | completed | 8013.2 | 8013.8 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 8030.2 | 8111.4 | 81.2 |
| 6582 | Dangerous Highlands | 8 | completed | 8112.2 | 8358.7 | 246.5 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 8360.2 | 8432.4 | 72.2 |
| 6581 | Better Than This | 8 | completed | 8434.4 | 8511.6 | 77.2 |
| 6599 | Shrine of the Masters | 8 | completed | 8543.5 | 8544.0 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 8545.3 | 8667.1 | 121.8 |
| 6577 | Unfortunate Force | 8 | accepted | 8667.7 |  |  |
| 6576 | The Storm's Power | 8 | completed | 8668.4 | 8857.0 | 188.6 |
| 6580 | More than Clay Jars | 8 | completed | 8859.2 | 8973.7 | 114.6 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 8975.9 | 9114.9 | 139.0 |
| 5501 | Dark Moodie Magic | 8 | completed | 9116.1 | 9123.7 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 9134.8 | 9152.9 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 9153.5 | 9216.8 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 9217.4 | 9372.9 | 155.4 |
| 5607 | Capture the Mercenary | 8 | completed | 9373.5 | 9451.1 | 77.6 |
| 5608 | What's Mine is Mine | 8 | completed | 9477.1 | 9576.9 | 99.7 |
| 3163 | A Captive Audience | 8 | completed | 9602.9 | 9608.0 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 9608.7 | 9619.9 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 9631.1 | 9642.6 | 11.6 |
| 3160 | Cornered Prey | 8 | completed | 9643.3 | 9740.8 | 97.5 |
| 3507 | Chua Troubles | 9 | completed | 9775.7 | 9838.9 | 63.2 |
| 5692 | Terminite Containment | 9 | completed | 9842.2 | 9870.3 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 9870.9 | 10171.9 | 301.0 |
| 5758 | Mitey Infestation | 9 | completed | 10173.5 | 10369.0 | 195.5 |
| 5752 | Breaking Eggs | 9 | completed | 10371.5 | 10448.6 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 10449.2 | 10652.0 | 202.8 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 10666.9 | 10722.7 | 55.8 |
| 5693 | Into the Lab Below | 9 | completed | 10748.4 | 10801.9 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 10802.7 | 10955.9 | 153.2 |
| 5694 | Fragments of the Past | 9 | completed | 10982.5 | 11055.3 | 72.8 |
| 5695 | Powering the Fail-Safe | 9 | completed | 11055.9 | 11149.3 | 93.4 |
| 5696 | Terminated! | 9 | completed | 11149.9 | 11220.8 | 70.9 |
| 5625 | Small Modifications | 9 | completed | 11222.3 | 11368.8 | 146.4 |
| 5626 | The Carnivorizor | 9 | completed | 11369.4 | 11425.1 | 55.7 |
| 5627 | Rogue Razortails | 9 | completed | 11425.8 | 11460.5 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 11461.2 | 11539.8 | 78.7 |
| 7016 |  | 9 | completed | 11597.0 | 11633.5 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 11634.7 | 11712.8 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 11713.4 | 11765.0 | 51.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 11774.5 | 12128.2 | 353.7 |
| 6892 | Pincer Business | 9 | completed | 12128.9 | 12152.5 | 23.6 |
| 6891 | Bug Zapper | 9 | completed | 12153.1 | 12173.2 | 20.1 |
| 6889 | Better, Faster, Stronger | 9 | completed | 12174.0 | 12275.2 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 12288.4 | 12421.7 | 133.2 |
| 6598 | A Bad Snog | 9 | completed | 12441.9 | 12840.4 | 398.5 |
| 6893 | Egg-Septional Coordination | 9 | completed | 12882.9 | 12952.7 | 69.8 |
| 6908 | Exciting Discoveries | 10 | completed | 12982.8 | 13029.4 | 46.6 |
| 6910 | The Datacube Tells All | 10 | completed | 13030.0 | 13200.3 | 170.3 |
| 6911 | Creepy Origins | 10 | completed | 13200.9 | 13285.2 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 13285.8 | 13421.2 | 135.4 |
| 6913 | Seeing is Believing | 10 | completed | 13422.0 | 13627.7 | 205.7 |
| 6916 | Ultrasonic Barriers | 10 | completed | 13633.5 | 13747.5 | 113.9 |
| 6914 | Security Protocol | 10 | completed | 13748.1 | 13907.0 | 158.9 |
| 6915 | Antiquities Below the Soil | 10 | completed | 13909.2 | 14090.9 | 181.6 |
| 6917 | Power It Up | 10 | completed | 14091.8 | 14187.6 | 95.9 |
| 6918 | Unnatural Selection | 10 | completed | 14245.8 | 14599.9 | 354.1 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 14601.1 | 14601.7 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 14617.0 | 14618.8 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 14619.5 | 14907.8 | 288.3 |
| 5511 | Hostile Negotiations | 10 | completed | 14908.4 | 14983.1 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 14983.9 | 15003.4 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 15004.0 | 15533.4 | 529.3 |
| 5519 | Picking up the Pieces  | 10 | completed | 15534.0 | 15636.4 | 102.4 |
| 5513 | Challenge the Strongest | 10 | completed | 15655.3 | 16188.1 | 532.9 |
| 5514 | Innovative Methods | 10 | completed | 16189.6 | 16333.7 | 144.1 |
| 5515 | Secrets of the Falkrin | 10 | completed | 16334.8 | 16425.7 | 90.9 |
| 5632 | Cause and Defect | 10 | completed | 16455.5 | 16617.9 | 162.5 |
| 5688 | Zamm in a Jam | 10 | completed | 16642.3 | 16869.0 | 226.7 |
| 3509 | An Aurin Infestation | 11 | completed | 16871.8 | 16912.0 | 40.2 |
| 5633 | Into the Wild | 11 | completed | 16912.7 | 17028.0 | 115.3 |
| 5634 | Wildwood Terraformer | 11 | completed | 17028.7 | 17283.6 | 254.9 |
| 5650 | The Guardian of the Grove | 11 | completed | 17312.4 | 17363.1 | 50.7 |
| 5521 | Primal Air Energies | 11 | completed | 17416.2 | 17528.0 | 111.7 |
| 5520 | Demoralize Them | 11 | completed | 17529.2 | 17702.8 | 173.6 |
| 3645 |  | 11 | accepted | 17704.0 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 17705.3 |  |  |
| 6885 | Language of the Gods | 11 | completed | 17842.8 | 18019.2 | 176.4 |
| 7031 | Augmentations for Analysis | 11 | completed | 18032.4 | 18099.6 | 67.2 |
| 7047 | Mine Control | 11 | completed | 18118.7 | 18155.6 | 36.9 |
| 6656 | Baiting the Giant | 12 | completed | 18171.3 | 18410.7 | 239.4 |
| 6648 | A Vigilant Defense | 12 | completed | 18437.7 | 18468.0 | 30.3 |
| 6649 | Into the Woods | 12 | completed | 18468.7 | 18568.8 | 100.1 |
| 6650 | Scientific Method | 12 | completed | 18569.5 | 18762.3 | 192.8 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 18786.6 | 18892.1 | 105.5 |
| 6814 | Delayed Delivery | 12 | completed | 18892.8 | 18894.0 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 18895.3 | 18976.8 | 81.5 |
| 6652 | Planned Fallout | 12 | completed | 18977.6 | 19113.7 | 136.2 |
| 6806 | Quarantine Enforcement | 12 | completed | 19114.4 | 19252.3 | 138.0 |
| 6653 | The Antidote | 12 | completed | 19253.2 | 19395.5 | 142.3 |
| 6737 | An Act of Aggression | 12 | completed | 19436.9 | 19535.9 | 99.0 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 19536.6 | 19551.8 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 19552.4 | 19632.8 | 80.3 |
| 6615 | Ravenok Menace | 12 | completed | 19633.4 | 19811.6 | 178.2 |
| 6613 | Locating the Crash Site | 12 | completed | 19812.4 | 19927.7 | 115.4 |
| 6617 | Identifying the Deceased | 12 | completed | 19928.4 | 20087.0 | 158.6 |
| 6644 | Copperworth Village | 12 | completed | 20087.6 | 20162.3 | 74.7 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 20162.9 | 20265.3 | 102.4 |
| 6734 | Knock Knock | 12 | completed | 20266.0 | 20279.3 | 13.4 |
| 6632 | Tall Tales | 12 | completed | 20280.1 | 20336.5 | 56.3 |
| 6636 | Ikthian Insights | 12 | completed | 20337.1 | 20441.2 | 104.1 |
| 6634 | Unidentified Flying Object | 12 | completed | 20441.8 | 20538.3 | 96.4 |
| 6635 | Dead End | 12 | completed | 20546.0 | 20933.2 | 387.2 |
| 6616 | Scaring the Scavengers | 12 | completed | 20987.1 | 21084.1 | 97.1 |
| 6037 | Firewalker SOS | 12 | completed | 21085.4 | 21118.7 | 33.3 |
| 6045 | Hunting the Mercenary | 12 | completed | 21119.3 | 21227.5 | 108.1 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 21228.1 | 21315.4 | 87.3 |
| 6047 | The Root of Treachery | 12 | completed | 21341.1 | 21440.0 | 98.9 |
| 6052 | Up in Flames | 12 | completed | 21481.0 | 21529.2 | 48.1 |
| 5924 | A Shocking Solution | 12 | completed | 21532.7 | 21623.1 | 90.4 |
| 5881 | Conservation Efforts | 12 | completed | 21625.1 | 21736.2 | 111.1 |
| 5911 | Lost Mammodin | 12 | completed | 21736.8 | 21772.1 | 35.3 |
| 5914 | Delivering the Bad News | 12 | completed | 21772.8 | 21888.3 | 115.6 |
| 5915 | Poacher Hunt | 12 | completed | 21889.0 | 21891.9 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 21892.6 | 22023.0 | 130.4 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 5623 Moving Up | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| event_not_finished | 1 |  | a joined public event didn't finish | public event 142 (The Last Resistance (Crimson Isle, Megatech Station)) joined but not finished in 4 minutes (units [31895, 31864, 31792]) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1766 (type 0, object 308) not completed |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| no_live_target | 1 | 6656  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [31056] near their spawns in world 22 | [#354](https://github.com/jrimmer/bezgelor/issues/354) |

## Counters

- action_set_in_combat: 2
- action_set_updates: 10
- activations: 507
- amps_taken: 12
- attackers_cleared: 110
- bags_equipped: 2
- bags_full: 72
- cast_refused_0x35: 503
- cast_refused_0xB6: 242
- cast_refused_0xD: 33
- casts: 6197
- client_packets_received: 308357
- combat_log_entries: 16313
- creatures_avoided: 1
- csi_answered: 67
- deaths: 13
- doors: 19
- equipped_upgrades: 24
- events_joined: 1
- events_timeout: 1
- fight_notes: 40
- fight_seconds: 3833
- fight_secs_died: 24
- fight_secs_futile: 485
- fight_secs_goal: 12
- fight_secs_killed: 3122
- fight_secs_timeout: 180
- fight_secs_unproven: 10
- fights_died: 7
- fights_futile: 43
- fights_goal: 4
- fights_killed: 504
- fights_timeout: 3
- fights_unfinished: 58
- fights_unproven: 1
- group_quests_skipped: 9
- holdouts_ended: 5
- holocrypt_wakes: 9
- items_discarded: 314
- items_sold: 98
- junk_deleted: 260
- kills: 504
- loot_granted: 1058
- loot_offered: 1058
- metres_straight: 133824.25942292882
- metres_walked: 133823.25942291578
- objective_attempts: 324
- path_missions_completed: 2
- path_missions_tried: 3
- position_resyncs: 5
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 178
- repairs: 3
- retreats: 8
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 2, 'MoveCheck': 3, 'Quest': 1, 'Terrain': 1, 'ZoneChange': 28, 'ZoneMap': 1}
- spell_cast_notes: 7
- spells_started: 16120
- taxi_flights: 3
- taxi_gate_other_world: 2
- taxi_no_margin: 7
- taxi_no_no_node_near_target: 306
- taxi_no_no_unlocked_nodes: 77
- taxi_no_no_vendor_in_reach: 358
- taxi_notes: 80
- taxi_s: 308
- teleports: 61
- time_combat_s: 4150
- time_dialog_s: 146
- time_housekeeping_s: 81
- time_loot_s: 418
- time_overhead_s: 659
- time_pump_s: 21749
- time_recover_s: 676
- time_side_s: 204
- time_stuck_s: 755
- time_travel_s: 14231
- time_using_s: 1459
- training_room_entries: 1
- travel_calls: 753
- turn_in_room_made: 0
- units_credited: 435
- units_missed: 3
- vacuums: 496
- xp_kill: 34417
- xp_kill_events: 536
- xp_other: 152
- xp_quest: 65356
- xp_rest_bonus: 0
- zone_changes: 373
