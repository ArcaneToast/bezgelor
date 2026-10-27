# Day one: stalker (Dominion, draken), strict mode, 2026-10-27

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `b3095e60` |
| Race | draken |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 21206.9 s (budget 28800 s) |
| Quests | 178 completed of 182 attempted |
| Deaths | 10 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=draken DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.2 |
| 4 | 1033.7 |
| 5 | 2146.4 |
| 6 | 3722.0 |
| 7 | 4891.2 |
| 8 | 6236.7 |
| 9 | 7832.7 |
| 10 | 9806.8 |
| 11 | 11132.1 |
| 12 | 13053.1 |
| 13 | 16140.8 |
| 14 | 18246.0 |
| 15 | 21206.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5593 | Mind the Mines, Scrap the Scrab | 3 | completed | 9.5 | 83.3 | 73.8 |
| 5573 | Powering Down | 3 | completed | 83.9 | 205.0 | 121.1 |
| 5596 | Ordnance Recovery | 3 | completed | 205.5 | 277.2 | 71.7 |
| 5814 | Forward March | 3 | completed | 277.9 | 278.4 | 0.6 |
| 8855 | Stasis, Interrupted | 3 | completed | 279.0 | 700.4 | 421.4 |
| 10139 | The Eldan Enigma | 3 | completed | 704.0 | 704.5 | 0.6 |
| 5684 | Spatial Anomaly  | 3 | completed | 728.2 | 746.7 | 18.5 |
| 5584 | Venomous Intent | 3 | completed | 783.6 | 949.2 | 165.6 |
| 8980 | Don't Anger the Zax | 3 | completed | 984.0 | 984.6 | 0.6 |
| 8973 | Look What the Eldan Dregged In | 3 | completed | 1033.1 | 1033.7 | 0.6 |
| 8976 | Death Before Dishonor | 3 | completed | 1035.0 | 1035.6 | 0.6 |
| 5582 | Data Grab | 4 | completed | 1074.7 | 1122.7 | 48.0 |
| 6232 | It Smells Worse on the Inside | 4 | completed | 1171.3 | 1171.9 | 0.6 |
| 5609 | Fire and Brimstone | 4 | completed | 1187.5 | 1455.6 | 268.1 |
| 5597 | Dregs and Thieves | 4 | completed | 1456.1 | 1643.5 | 187.3 |
| 5604 | Tactical Demolitions  | 4 | completed | 1644.2 | 1769.4 | 125.2 |
| 5713 | Search and Seizure | 4 | completed | 1770.6 | 1844.6 | 74.1 |
| 5623 | Moving Up | 5 | completed | 1865.0 | 1884.5 | 19.6 |
| 5583 | Heavy Armor | 5 | completed | 1905.1 | 2146.4 | 241.3 |
| 5580 | Enforced Radio Silence | 5 | completed | 2147.1 | 2196.6 | 49.5 |
| 5594 | Last Resistance | 5 | completed | 2197.3 | 2347.7 | 150.4 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3389.2 | 3546.6 | 157.4 |
| 6811 | First Impressions | 6 | completed | 3554.7 | 3573.9 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3574.5 | 4034.3 | 459.9 |
| 6607 | Heightened Security | 6 | completed | 3589.1 | 3721.9 | 132.8 |
| 6608 | Building Up the Mission | 6 | completed | 3728.3 | 3965.3 | 237.0 |
| 6609 | Mysteries from the Lake | 6 | completed | 3977.8 | 4024.1 | 46.3 |
| 6604 | Vigilance | 6 | completed | 4040.5 | 4128.7 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 4129.3 | 4239.3 | 110.1 |
| 6606 | Recognition of Faith | 6 | completed | 4254.1 | 4364.3 | 110.2 |
| 10069 | Support Training: Tanking | 6 | completed | 4385.6 | 4595.3 | 209.7 |
| 6785 | Boon of Hydris | 6 | completed | 4622.1 | 4643.9 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 4645.1 | 4810.7 | 165.6 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 4830.4 | 4891.2 | 60.8 |
| 9453 | Venture into Deradune! | 6 | completed | 5052.1 | 5181.2 | 129.1 |
| 3165 | Bloodrush | 6 | completed | 5182.0 | 5346.5 | 164.6 |
| 3167 | Scent of Blood | 6 | completed | 5368.9 | 5482.9 | 113.9 |
| 3170 | Blood for Blood | 6 | completed | 5483.5 | 5513.8 | 30.3 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 5518.9 | 5576.9 | 58.1 |
| 3395 | A Skull Without a Home | 6 | completed | 5580.9 | 5588.9 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 5589.6 | 5594.8 | 5.2 |
| 5796 | Enhanced Interrogation | 6 | completed | 5601.9 | 5609.9 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 5625.4 | 5650.5 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 5669.5 | 5672.1 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 5695.3 | 5726.9 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 5757.2 | 5760.0 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 5778.3 | 5944.5 | 166.2 |
| 3297 | Eaten! | 7 | completed | 5951.3 | 6025.6 | 74.3 |
| 3316 | Blasphemous Moodies | 7 | completed | 6051.7 | 6094.1 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 6094.7 | 6282.1 | 187.4 |
| 3304 | Tamolo's Necromojo | 7 | completed | 6282.8 | 6392.2 | 109.4 |
| 5799 | The Staff and the Shaman | 7 | completed | 6392.9 | 6435.7 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 6480.2 | 6562.0 | 81.8 |
| 3179 | Totem Raider | 7 | completed | 6571.1 | 6674.4 | 103.3 |
| 6334 | Surface-to-Air | 7 | completed | 6731.8 | 6784.4 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 6858.7 | 6928.9 | 70.2 |
| 6593 | Spirits To Tend | 7 | completed | 6965.3 | 7018.2 | 52.9 |
| 6592 | Mouths To Feed  | 7 | completed | 7023.8 | 7167.9 | 144.1 |
| 6594 | Hearts To Grow | 7 | completed | 7181.6 | 7214.2 | 32.6 |
| 6779 | No Refunds | 7 | completed | 7248.9 | 7263.1 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 7263.8 | 7309.1 | 45.4 |
| 6807 | Before the Storm | 7 | completed | 7359.9 | 7372.2 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 7372.8 | 7465.4 | 92.6 |
| 6588 | Fair Trade | 7 | completed | 7466.2 | 7639.2 | 173.0 |
| 6589 | Treacherous Territory | 7 | completed | 7694.9 | 7696.9 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 7697.5 | 7796.4 | 98.9 |
| 6591 | The Face of Justice | 7 | completed | 7797.1 | 7809.8 | 12.7 |
| 6600 | The Weight of Victory | 7 | completed | 7834.1 | 7834.6 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 7851.0 | 7927.9 | 76.8 |
| 6582 | Dangerous Highlands | 8 | completed | 7928.7 | 8127.1 | 198.5 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 8128.6 | 8202.7 | 74.0 |
| 6581 | Better Than This | 8 | completed | 8204.7 | 8281.9 | 77.2 |
| 6599 | Shrine of the Masters | 8 | completed | 8313.8 | 8314.3 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 8315.6 | 8437.5 | 121.9 |
| 6577 | Unfortunate Force | 8 | accepted | 8438.1 |  |  |
| 6576 | The Storm's Power | 8 | completed | 8438.8 | 8627.5 | 188.7 |
| 6580 | More than Clay Jars | 8 | completed | 8629.6 | 8744.1 | 114.4 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 8746.2 | 8882.4 | 136.1 |
| 5501 | Dark Moodie Magic | 8 | completed | 8883.6 | 8891.2 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 8902.2 | 8920.3 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 8921.0 | 8984.3 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 8984.9 | 9138.5 | 153.6 |
| 5607 | Capture the Mercenary | 8 | completed | 9139.2 | 9210.5 | 71.3 |
| 5608 | What's Mine is Mine | 8 | completed | 9236.5 | 9315.0 | 78.5 |
| 3163 | A Captive Audience | 8 | completed | 9341.1 | 9346.2 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 9346.8 | 9358.0 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 9369.2 | 9378.3 | 9.1 |
| 3160 | Cornered Prey | 8 | completed | 9378.9 | 9476.2 | 97.2 |
| 3507 | Chua Troubles | 9 | completed | 9511.2 | 9574.4 | 63.2 |
| 5692 | Terminite Containment | 9 | completed | 9577.6 | 9605.9 | 28.2 |
| 5714 | Turn Up the Heat | 9 | completed | 9606.5 | 9913.2 | 306.7 |
| 5758 | Mitey Infestation | 9 | completed | 9914.6 | 10111.7 | 197.1 |
| 5752 | Breaking Eggs | 9 | completed | 10114.3 | 10191.3 | 77.0 |
| 5751 | Venom Sacs | 9 | completed | 10191.9 | 10400.9 | 209.0 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 10415.7 | 10471.4 | 55.7 |
| 5693 | Into the Lab Below | 9 | completed | 10497.1 | 10550.8 | 53.7 |
| 5698 | Terminite Tissue Trial | 9 | completed | 10551.5 | 10709.7 | 158.2 |
| 5694 | Fragments of the Past | 9 | completed | 10736.3 | 10809.3 | 73.0 |
| 5695 | Powering the Fail-Safe | 9 | completed | 10810.0 | 10912.1 | 102.1 |
| 5696 | Terminated! | 9 | completed | 10912.8 | 10983.7 | 70.9 |
| 5625 | Small Modifications | 9 | completed | 10985.3 | 11153.4 | 168.1 |
| 5626 | The Carnivorizor | 9 | completed | 11154.0 | 11210.1 | 56.1 |
| 5627 | Rogue Razortails | 9 | completed | 11211.0 | 11245.7 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 11246.4 | 11324.8 | 78.4 |
| 7016 |  | 9 | completed | 11382.1 | 11418.8 | 36.7 |
| 6890 | Lost In The Woods | 9 | completed | 11420.1 | 11498.3 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 11498.9 | 11550.7 | 51.8 |
| 6888 | Kill Them All... for Science | 9 | completed | 11560.2 | 11914.3 | 354.1 |
| 6891 | Bug Zapper | 9 | completed | 11915.0 | 11935.2 | 20.2 |
| 6892 | Pincer Business | 9 | completed | 11936.0 | 11959.5 | 23.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 11960.2 | 12061.5 | 101.3 |
| 6597 | Raving Ravenok | 9 | completed | 12074.7 | 12182.5 | 107.8 |
| 6598 | A Bad Snog | 9 | completed | 12202.7 | 12646.7 | 444.0 |
| 6893 | Egg-Septional Coordination | 9 | completed | 12689.4 | 12759.6 | 70.2 |
| 6908 | Exciting Discoveries | 10 | completed | 12789.7 | 12836.3 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 12836.9 | 13053.1 | 216.2 |
| 6911 | Creepy Origins | 10 | completed | 13053.9 | 13138.2 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 13138.9 | 13289.4 | 150.5 |
| 6913 | Seeing is Believing | 10 | completed | 13290.0 | 13496.1 | 206.1 |
| 6916 | Ultrasonic Barriers | 10 | completed | 13502.0 | 13600.0 | 98.0 |
| 6914 | Security Protocol | 10 | completed | 13600.7 | 13755.6 | 154.9 |
| 6915 | Antiquities Below the Soil | 10 | completed | 13757.8 | 13926.3 | 168.5 |
| 6917 | Power It Up | 10 | completed | 13927.1 | 14023.0 | 95.8 |
| 6918 | Unnatural Selection | 10 | completed | 14081.1 | 14601.0 | 519.9 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 14602.2 | 14602.8 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 14618.3 | 14620.2 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 14620.9 | 14907.5 | 286.6 |
| 5511 | Hostile Negotiations | 10 | completed | 14908.1 | 14982.9 | 74.8 |
| 5512 | Rescue the Emissaries | 10 | completed | 14983.7 | 15003.1 | 19.5 |
| 5517 | Autarka's Response | 10 | completed | 15003.8 | 15196.7 | 192.9 |
| 5519 | Picking up the Pieces  | 10 | completed | 15197.4 | 15312.7 | 115.3 |
| 5513 | Challenge the Strongest | 10 | completed | 15331.6 | 15522.2 | 190.7 |
| 5514 | Innovative Methods | 10 | completed | 15523.6 | 15687.4 | 163.7 |
| 5515 | Secrets of the Falkrin | 10 | completed | 15688.5 | 15775.4 | 86.9 |
| 5632 | Cause and Defect | 10 | completed | 15805.2 | 15966.8 | 161.6 |
| 5688 | Zamm in a Jam | 10 | completed | 15991.2 | 16185.3 | 194.0 |
| 3509 | An Aurin Infestation | 11 | completed | 16188.1 | 16238.0 | 49.9 |
| 5633 | Into the Wild | 11 | completed | 16238.7 | 16316.9 | 78.2 |
| 5634 | Wildwood Terraformer | 11 | completed | 16317.7 | 16529.2 | 211.5 |
| 5650 | The Guardian of the Grove | 11 | completed | 16558.0 | 16606.1 | 48.1 |
| 5521 | Primal Air Energies | 11 | completed | 16659.2 | 16771.0 | 111.8 |
| 5520 | Demoralize Them | 11 | completed | 16772.3 | 16954.1 | 181.8 |
| 3645 |  | 11 | accepted | 16955.3 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 16956.6 |  |  |
| 6885 | Language of the Gods | 11 | completed | 17093.9 | 17270.8 | 176.9 |
| 7031 | Augmentations for Analysis | 11 | completed | 17284.0 | 17348.4 | 64.4 |
| 7047 | Mine Control | 11 | completed | 17367.4 | 17404.5 | 37.1 |
| 6656 | Baiting the Giant | 12 | completed | 17423.6 | 17480.7 | 57.0 |
| 6648 | A Vigilant Defense | 12 | completed | 17507.7 | 17538.2 | 30.5 |
| 6649 | Into the Woods | 12 | completed | 17538.8 | 17637.6 | 98.8 |
| 6650 | Scientific Method | 12 | completed | 17638.2 | 17881.7 | 243.5 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 17906.0 | 18007.4 | 101.4 |
| 6814 | Delayed Delivery | 12 | completed | 18027.1 | 18028.3 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 18029.5 | 18111.0 | 81.5 |
| 6652 | Planned Fallout | 12 | completed | 18111.7 | 18246.0 | 134.3 |
| 6806 | Quarantine Enforcement | 12 | completed | 18246.8 | 18378.5 | 131.8 |
| 6653 | The Antidote | 12 | completed | 18379.3 | 18518.4 | 139.1 |
| 6737 | An Act of Aggression | 12 | completed | 18559.9 | 18654.6 | 94.7 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 18655.2 | 18670.4 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 18671.1 | 18751.5 | 80.5 |
| 6615 | Ravenok Menace | 12 | completed | 18752.2 | 18928.6 | 176.4 |
| 6613 | Locating the Crash Site | 12 | completed | 18929.3 | 19044.7 | 115.4 |
| 6617 | Identifying the Deceased | 12 | completed | 19045.4 | 19203.9 | 158.5 |
| 6644 | Copperworth Village | 12 | completed | 19204.5 | 19279.1 | 74.6 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 19279.8 | 19381.7 | 101.9 |
| 6734 | Knock Knock | 12 | completed | 19382.3 | 19394.2 | 11.9 |
| 6632 | Tall Tales | 12 | completed | 19395.0 | 19451.4 | 56.3 |
| 6636 | Ikthian Insights | 12 | completed | 19452.0 | 19556.5 | 104.5 |
| 6634 | Unidentified Flying Object | 12 | completed | 19557.1 | 19653.6 | 96.5 |
| 6635 | Dead End | 12 | completed | 19661.5 | 20120.1 | 458.7 |
| 6616 | Scaring the Scavengers | 12 | completed | 20174.0 | 20271.2 | 97.2 |
| 6037 | Firewalker SOS | 12 | completed | 20272.5 | 20305.8 | 33.3 |
| 6045 | Hunting the Mercenary | 12 | completed | 20306.4 | 20414.7 | 108.2 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 20415.3 | 20502.3 | 87.0 |
| 6047 | The Root of Treachery | 12 | completed | 20528.0 | 20625.9 | 97.8 |
| 6052 | Up in Flames | 12 | completed | 20666.8 | 20720.5 | 53.6 |
| 5924 | A Shocking Solution | 12 | completed | 20724.0 | 20832.7 | 108.7 |
| 5881 | Conservation Efforts | 12 | completed | 20834.6 | 20945.8 | 111.2 |
| 5911 | Lost Mammodin | 12 | completed | 20946.5 | 20981.7 | 35.2 |
| 5914 | Delivering the Bad News | 12 | completed | 20982.3 | 21097.8 | 115.4 |
| 5915 | Poacher Hunt | 12 | completed | 21098.4 | 21101.3 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | accepted | 21101.9 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1328 (type 0, object 197) not completed |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |

## Counters

- action_set_in_combat: 2
- action_set_updates: 10
- activations: 490
- amps_taken: 12
- attackers_cleared: 108
- bags_equipped: 2
- bags_full: 71
- cast_refused_0x35: 410
- cast_refused_0xB6: 213
- cast_refused_0xD: 30
- cast_refused_0xF: 1
- casts: 5605
- client_packets_received: 461766
- combat_log_entries: 24464
- creatures_avoided: 1
- csi_answered: 65
- deaths: 10
- doors: 20
- equipped_upgrades: 22
- events_finished: 1
- events_joined: 1
- fight_notes: 23
- fight_seconds: 3462
- fight_secs_died: 46
- fight_secs_futile: 173
- fight_secs_goal: 12
- fight_secs_killed: 3051
- fight_secs_timeout: 180
- fights_died: 6
- fights_futile: 14
- fights_goal: 3
- fights_killed: 522
- fights_timeout: 3
- fights_unfinished: 26
- group_quests_skipped: 9
- holdouts_ended: 5
- holocrypt_wakes: 9
- items_discarded: 311
- items_sold: 97
- junk_deleted: 252
- kills: 522
- loot_granted: 1098
- loot_offered: 1103
- metres_straight: 131516.6845066466
- metres_walked: 131515.68450662977
- objective_attempts: 319
- path_missions_completed: 2
- path_missions_tried: 3
- position_resyncs: 3
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 178
- repairs: 2
- retreats: 3
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 2, 'MoveCheck': 1, 'Terrain': 1, 'ZoneChange': 31}
- spell_cast_notes: 7
- spells_started: 27807
- taxi_flights: 3
- taxi_gate_other_world: 2
- taxi_no_margin: 7
- taxi_no_no_node_near_target: 314
- taxi_no_no_unlocked_nodes: 72
- taxi_no_no_vendor_in_reach: 350
- taxi_notes: 80
- taxi_s: 308
- teleports: 60
- time_combat_s: 3786
- time_dialog_s: 134
- time_housekeeping_s: 81
- time_loot_s: 434
- time_overhead_s: 413
- time_pump_s: 20937
- time_recover_s: 768
- time_side_s: 309
- time_stuck_s: 102
- time_travel_s: 13977
- time_using_s: 1305
- training_room_entries: 1
- travel_calls: 748
- turn_in_room_made: 0
- units_credited: 435
- units_missed: 3
- vacuums: 511
- xp_kill: 35083
- xp_kill_events: 559
- xp_other: 502
- xp_quest: 64426
- xp_rest_bonus: 0
- zone_changes: 374
