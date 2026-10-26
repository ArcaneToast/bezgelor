# Day one: warrior (Dominion, chua), strict mode, 2026-10-26

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `fff1e4c8` |
| Race | chua |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 23896.4 s (budget 28800 s) |
| Quests | 177 completed of 182 attempted |
| Deaths | 16 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=chua DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.6 |
| 4 | 1079.8 |
| 5 | 3656.9 |
| 6 | 4876.1 |
| 7 | 6336.4 |
| 8 | 7258.8 |
| 9 | 8969.3 |
| 10 | 11230.4 |
| 11 | 12754.4 |
| 12 | 14823.1 |
| 13 | 18011.2 |
| 14 | 20737.5 |
| 15 | 23895.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 5593 | Mind the Mines, Scrap the Scrab | 3 | completed | 9.5 | 106.9 | 97.4 |
| 5573 | Powering Down | 3 | completed | 107.5 | 228.5 | 121.0 |
| 5596 | Ordnance Recovery | 3 | completed | 229.0 | 300.7 | 71.7 |
| 5814 | Forward March | 3 | completed | 301.3 | 301.8 | 0.6 |
| 8855 | Stasis, Interrupted | 3 | completed | 302.4 | 742.6 | 440.2 |
| 5684 | Spatial Anomaly  | 3 | completed | 743.7 | 762.5 | 18.8 |
| 10139 | The Eldan Enigma | 3 | completed | 770.9 | 771.4 | 0.6 |
| 5584 | Venomous Intent | 3 | completed | 809.4 | 995.5 | 186.1 |
| 8980 | Don't Anger the Zax | 3 | completed | 1030.1 | 1030.7 | 0.6 |
| 8973 | Look What the Eldan Dregged In | 3 | completed | 1079.2 | 1079.8 | 0.6 |
| 8976 | Death Before Dishonor | 3 | completed | 1081.1 | 1081.7 | 0.6 |
| 5582 | Data Grab | 4 | completed | 1120.8 | 1180.5 | 59.7 |
| 6232 | It Smells Worse on the Inside | 4 | completed | 1229.1 | 1229.7 | 0.6 |
| 5609 | Fire and Brimstone | 4 | accepted | 1245.3 |  |  |
| 5713 | Search and Seizure | 4 | completed | 2048.0 | 2300.6 | 252.6 |
| 5597 | Dregs and Thieves | 4 | completed | 2379.7 | 2886.0 | 506.3 |
| 5604 | Tactical Demolitions  | 4 | completed | 2886.8 | 3041.8 | 155.0 |
| 5623 | Moving Up | 5 | completed | 3042.5 | 3043.0 | 0.6 |
| 5583 | Heavy Armor | 5 | completed | 3044.6 | 3572.5 | 528.0 |
| 5580 | Enforced Radio Silence | 5 | completed | 3592.1 | 3656.8 | 64.6 |
| 5594 | Last Resistance | 5 | completed | 3657.6 | 3797.8 | 140.2 |
| 9165 | The Amenities of Lightreach | 5 | completed | 4319.2 | 4480.4 | 161.2 |
| 6811 | First Impressions | 6 | completed | 4489.7 | 4508.9 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 4509.5 | 5024.9 | 515.3 |
| 6607 | Heightened Security | 6 | completed | 4524.1 | 4675.5 | 151.3 |
| 6608 | Building Up the Mission | 6 | completed | 4681.7 | 4955.1 | 273.4 |
| 6609 | Mysteries from the Lake | 6 | completed | 4968.1 | 5014.5 | 46.3 |
| 6604 | Vigilance | 6 | completed | 5025.5 | 5114.0 | 88.5 |
| 6605 | Against All Odds | 6 | completed | 5114.7 | 5224.8 | 110.2 |
| 6606 | Recognition of Faith | 6 | completed | 5239.6 | 5349.9 | 110.3 |
| 10069 | Support Training: Tanking | 6 | completed | 5371.3 | 5582.8 | 211.5 |
| 6785 | Boon of Hydris | 6 | completed | 5609.6 | 5631.6 | 22.0 |
| 6610 | Glitterfur Assistance | 6 | completed | 5632.9 | 5826.8 | 193.9 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 5847.4 | 5908.4 | 61.0 |
| 9453 | Venture into Deradune! | 6 | completed | 6069.3 | 6198.4 | 129.1 |
| 3165 | Bloodrush | 6 | completed | 6199.0 | 6381.4 | 182.5 |
| 3167 | Scent of Blood | 6 | completed | 6382.0 | 6494.2 | 112.2 |
| 3170 | Blood for Blood | 6 | completed | 6494.8 | 6527.1 | 32.3 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 6532.1 | 6590.1 | 58.0 |
| 3395 | A Skull Without a Home | 6 | completed | 6594.1 | 6602.1 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 6602.8 | 6607.9 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 6615.0 | 6622.9 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 6638.5 | 6663.6 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6683.0 | 6685.6 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 6708.6 | 6740.3 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 6770.5 | 6773.4 | 2.9 |
| 3177 | Garr Wrestler | 6 | completed | 6791.7 | 6941.3 | 149.6 |
| 3297 | Eaten! | 7 | completed | 6947.9 | 7022.1 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 7032.6 | 7074.9 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 7075.6 | 7310.6 | 235.0 |
| 3304 | Tamolo's Necromojo | 7 | completed | 7311.3 | 7421.6 | 110.3 |
| 5799 | The Staff and the Shaman | 7 | completed | 7422.4 | 7465.2 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 7509.7 | 7602.0 | 92.3 |
| 3179 | Totem Raider | 7 | completed | 7611.1 | 7679.6 | 68.5 |
| 6334 | Surface-to-Air | 7 | completed | 7737.0 | 7789.6 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 7864.6 | 7934.9 | 70.4 |
| 6593 | Spirits To Tend | 7 | completed | 7971.4 | 8024.3 | 52.9 |
| 6592 | Mouths To Feed  | 7 | completed | 8030.0 | 8217.6 | 187.6 |
| 6594 | Hearts To Grow | 7 | completed | 8231.2 | 8263.7 | 32.6 |
| 6779 | No Refunds | 7 | completed | 8298.3 | 8312.5 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 8313.1 | 8358.4 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 8392.9 | 8405.2 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 8405.8 | 8498.3 | 92.5 |
| 6588 | Fair Trade | 7 | completed | 8498.9 | 8671.9 | 172.9 |
| 6589 | Treacherous Territory | 7 | completed | 8727.6 | 8729.6 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 8730.2 | 8828.9 | 98.8 |
| 6591 | The Face of Justice | 7 | completed | 8829.6 | 8842.4 | 12.9 |
| 6600 | The Weight of Victory | 7 | completed | 8867.0 | 8867.6 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 8883.9 | 8969.3 | 85.3 |
| 6582 | Dangerous Highlands | 8 | completed | 8970.0 | 9229.4 | 259.3 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 9231.0 | 9305.9 | 74.9 |
| 6581 | Better Than This | 8 | completed | 9307.9 | 9385.1 | 77.2 |
| 6599 | Shrine of the Masters | 8 | completed | 9416.9 | 9417.5 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 9418.7 | 9540.5 | 121.8 |
| 6577 | Unfortunate Force | 8 | accepted | 9541.1 |  |  |
| 6576 | The Storm's Power | 8 | completed | 9541.7 | 9730.3 | 188.6 |
| 6580 | More than Clay Jars | 8 | completed | 9732.4 | 9846.9 | 114.4 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 9849.0 | 10019.1 | 170.1 |
| 5501 | Dark Moodie Magic | 8 | completed | 10020.3 | 10027.9 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 10039.0 | 10057.1 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 10057.7 | 10120.9 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 10121.5 | 10343.9 | 222.4 |
| 5607 | Capture the Mercenary | 8 | completed | 10344.5 | 10423.1 | 78.6 |
| 5608 | What's Mine is Mine | 8 | completed | 10449.2 | 10562.6 | 113.4 |
| 3163 | A Captive Audience | 8 | completed | 10588.8 | 10593.9 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 10594.5 | 10605.8 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 10617.0 | 10620.7 | 3.7 |
| 3160 | Cornered Prey | 8 | completed | 10621.3 | 10723.0 | 101.7 |
| 3507 | Chua Troubles | 9 | completed | 10758.0 | 10821.2 | 63.2 |
| 5692 | Terminite Containment | 9 | completed | 10824.4 | 10852.6 | 28.2 |
| 5714 | Turn Up the Heat | 9 | completed | 10853.2 | 11230.4 | 377.2 |
| 5758 | Mitey Infestation | 9 | completed | 11232.0 | 11523.1 | 291.1 |
| 5752 | Breaking Eggs | 9 | completed | 11525.7 | 11602.8 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 11603.4 | 11936.2 | 332.8 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 11951.3 | 12007.2 | 55.9 |
| 5693 | Into the Lab Below | 9 | completed | 12032.9 | 12086.5 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 12087.2 | 12289.2 | 202.0 |
| 5694 | Fragments of the Past | 9 | completed | 12315.7 | 12388.6 | 72.9 |
| 5695 | Powering the Fail-Safe | 9 | completed | 12389.3 | 12491.4 | 102.2 |
| 5696 | Terminated! | 9 | completed | 12492.1 | 12562.9 | 70.9 |
| 5625 | Small Modifications | 9 | completed | 12564.3 | 12809.1 | 244.7 |
| 5626 | The Carnivorizor | 9 | completed | 12809.7 | 12891.5 | 81.8 |
| 5627 | Rogue Razortails | 9 | completed | 12892.3 | 12927.0 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 12927.6 | 13014.6 | 86.9 |
| 7016 |  | 9 | completed | 13071.8 | 13108.2 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 13109.4 | 13187.5 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 13188.1 | 13239.7 | 51.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 13249.2 | 13683.2 | 434.0 |
| 6891 | Bug Zapper | 9 | completed | 13683.8 | 13703.9 | 20.1 |
| 6892 | Pincer Business | 9 | completed | 13704.6 | 13727.9 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 13728.5 | 13829.7 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 13842.9 | 13991.1 | 148.3 |
| 6598 | A Bad Snog | 9 | completed | 14011.3 | 14476.1 | 464.8 |
| 6893 | Egg-Septional Coordination | 9 | completed | 14517.5 | 14587.3 | 69.8 |
| 6908 | Exciting Discoveries | 10 | completed | 14617.3 | 14663.9 | 46.6 |
| 6910 | The Datacube Tells All | 10 | completed | 14664.6 | 14823.1 | 158.5 |
| 6911 | Creepy Origins | 10 | completed | 14823.9 | 14908.2 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 14908.8 | 15074.6 | 165.8 |
| 6913 | Seeing is Believing | 10 | completed | 15075.3 | 15308.0 | 232.7 |
| 6916 | Ultrasonic Barriers | 10 | completed | 15313.7 | 15447.4 | 133.7 |
| 6914 | Security Protocol | 10 | completed | 15448.0 | 15640.9 | 192.9 |
| 6915 | Antiquities Below the Soil | 10 | completed | 15643.1 | 15857.6 | 214.5 |
| 6917 | Power It Up | 10 | completed | 15858.5 | 15954.4 | 95.8 |
| 6918 | Unnatural Selection | 10 | completed | 16012.6 | 16439.8 | 427.2 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 16441.2 | 16441.8 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 16457.2 | 16459.1 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 16459.7 | 16734.9 | 275.1 |
| 5511 | Hostile Negotiations | 10 | completed | 16735.5 | 16810.1 | 74.6 |
| 5512 | Rescue the Emissaries | 10 | completed | 16811.1 | 16830.5 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 16831.2 | 17147.3 | 316.1 |
| 5519 | Picking up the Pieces  | 10 | completed | 17147.9 | 17287.5 | 139.5 |
| 5513 | Challenge the Strongest | 10 | completed | 17306.4 | 17528.4 | 222.0 |
| 5514 | Innovative Methods | 10 | completed | 17529.8 | 17715.9 | 186.1 |
| 5515 | Secrets of the Falkrin | 10 | completed | 17717.0 | 17814.4 | 97.4 |
| 5632 | Cause and Defect | 10 | completed | 17844.1 | 18011.2 | 167.0 |
| 5688 | Zamm in a Jam | 10 | completed | 18035.6 | 18305.1 | 269.5 |
| 3509 | An Aurin Infestation | 11 | completed | 18307.9 | 18340.2 | 32.3 |
| 5633 | Into the Wild | 11 | completed | 18340.8 | 18403.1 | 62.3 |
| 5634 | Wildwood Terraformer | 11 | completed | 18403.7 | 18971.7 | 567.9 |
| 5650 | The Guardian of the Grove | 11 | completed | 19000.8 | 19054.4 | 53.6 |
| 5521 | Primal Air Energies | 11 | completed | 19107.3 | 19224.7 | 117.3 |
| 5520 | Demoralize Them | 11 | completed | 19225.9 | 19431.4 | 205.5 |
| 3645 |  | 11 | accepted | 19432.8 |  |  |
| 6878 | Deciphering the Unknown | 11 | accepted | 19434.2 |  |  |
| 6885 | Language of the Gods | 11 | completed | 19571.1 | 19753.8 | 182.8 |
| 7031 | Augmentations for Analysis | 11 | completed | 19768.0 | 19850.5 | 82.4 |
| 7047 | Mine Control | 11 | completed | 19869.6 | 19915.2 | 45.6 |
| 6656 | Baiting the Giant | 12 | completed | 19931.3 | 19996.1 | 64.9 |
| 6648 | A Vigilant Defense | 12 | completed | 20025.1 | 20074.8 | 49.7 |
| 6649 | Into the Woods | 12 | completed | 20075.4 | 20173.3 | 98.0 |
| 6650 | Scientific Method | 12 | completed | 20174.0 | 20428.5 | 254.5 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 20452.8 | 20543.4 | 90.6 |
| 6814 | Delayed Delivery | 12 | completed | 20544.0 | 20545.2 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 20546.4 | 20634.2 | 87.8 |
| 6652 | Planned Fallout | 12 | completed | 20634.8 | 20791.5 | 156.7 |
| 6806 | Quarantine Enforcement | 12 | completed | 20792.1 | 20976.5 | 184.4 |
| 6653 | The Antidote | 12 | completed | 20977.3 | 21127.8 | 150.5 |
| 6737 | An Act of Aggression | 12 | completed | 21170.0 | 21308.8 | 138.8 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 21309.5 | 21324.7 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 21325.3 | 21405.6 | 80.3 |
| 6615 | Ravenok Menace | 12 | completed | 21406.2 | 21601.3 | 195.1 |
| 6613 | Locating the Crash Site | 12 | completed | 21602.1 | 21717.6 | 115.5 |
| 6617 | Identifying the Deceased | 12 | completed | 21718.2 | 21876.8 | 158.6 |
| 6644 | Copperworth Village | 12 | completed | 21877.4 | 21952.0 | 74.6 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 21952.6 | 22043.5 | 90.8 |
| 6734 | Knock Knock | 12 | completed | 22044.1 | 22064.4 | 20.3 |
| 6632 | Tall Tales | 12 | completed | 22065.2 | 22121.5 | 56.3 |
| 6636 | Ikthian Insights | 12 | completed | 22122.1 | 22242.5 | 120.3 |
| 6634 | Unidentified Flying Object | 12 | completed | 22243.1 | 22339.5 | 96.4 |
| 6635 | Dead End | 12 | completed | 22347.3 | 22595.2 | 247.9 |
| 6616 | Scaring the Scavengers | 12 | completed | 22649.1 | 22746.5 | 97.4 |
| 6037 | Firewalker SOS | 12 | completed | 22747.7 | 22781.0 | 33.2 |
| 6045 | Hunting the Mercenary | 12 | completed | 22781.6 | 22889.7 | 108.1 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 22890.3 | 23017.6 | 127.3 |
| 6047 | The Root of Treachery | 12 | completed | 23043.4 | 23150.5 | 107.1 |
| 6052 | Up in Flames | 12 | completed | 23191.4 | 23258.7 | 67.3 |
| 5924 | A Shocking Solution | 12 | completed | 23262.2 | 23409.2 | 146.9 |
| 5881 | Conservation Efforts | 12 | completed | 23411.3 | 23527.2 | 115.8 |
| 5911 | Lost Mammodin | 12 | completed | 23527.8 | 23609.2 | 81.4 |
| 5914 | Delivering the Bad News | 12 | completed | 23609.8 | 23725.2 | 115.4 |
| 5915 | Poacher Hunt | 12 | completed | 23725.9 | 23728.7 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | accepted | 23729.4 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5609 Fire and Brimstone | the objective didn't advance in three tries | activate [24312]; objective text: "Burn $m(creature=24312)"; progress 1/3 after 3 attempts (160 s last) |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |
| objective_stuck | 1 | 6878 Deciphering the Unknown | the objective didn't advance in three tries | {:zone, 406}; objective text: "Enter the Recombination Complex"; progress 0/1 after 3 attempts (1 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |

## Counters

- action_set_updates: 10
- activations: 544
- amps_taken: 12
- attackers_cleared: 110
- bags_equipped: 2
- bags_full: 83
- cast_refused_0x33: 212
- cast_refused_0xD: 60
- cast_refused_0xF: 166
- casts: 9346
- client_packets_received: 505310
- combat_log_entries: 21564
- creatures_avoided: 2
- csi_answered: 65
- deaths: 16
- doors: 19
- equipped_upgrades: 29
- events_finished: 1
- events_joined: 1
- fight_notes: 17
- fight_seconds: 5713
- fight_secs_died: 57
- fight_secs_futile: 40
- fight_secs_goal: 13
- fight_secs_killed: 5347
- fight_secs_timeout: 240
- fight_secs_unproven: 16
- fights_died: 9
- fights_futile: 3
- fights_goal: 4
- fights_killed: 475
- fights_timeout: 4
- fights_unfinished: 21
- fights_unproven: 1
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 10
- items_discarded: 319
- items_sold: 103
- junk_deleted: 262
- kills: 475
- loot_granted: 1090
- loot_offered: 1093
- metres_straight: 137906.150535186
- metres_walked: 137905.15053515267
- objective_attempts: 336
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 363
- purchases: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 177
- repairs: 2
- retreats: 9
- server_warnings_by_tag: {'Challenge': 5, 'MoveCheck': 1, 'Quest': 2, 'Terrain': 1, 'ZoneChange': 27}
- spell_cast_notes: 7
- spells_started: 34409
- taxi_flights: 3
- taxi_gate_other_world: 2
- taxi_no_margin: 7
- taxi_no_no_node_near_target: 291
- taxi_no_no_unlocked_nodes: 81
- taxi_no_no_vendor_in_reach: 352
- taxi_notes: 80
- taxi_s: 308
- teleports: 64
- time_combat_s: 5978
- time_dialog_s: 132
- time_housekeeping_s: 82
- time_loot_s: 405
- time_overhead_s: 477
- time_pump_s: 23601
- time_recover_s: 954
- time_side_s: 91
- time_stuck_s: 904
- time_travel_s: 13991
- time_using_s: 1788
- training_room_entries: 1
- travel_calls: 736
- turn_in_room_made: 0
- units_credited: 429
- units_missed: 4
- vacuums: 474
- xp_kill: 35395
- xp_kill_events: 563
- xp_other: 456
- xp_quest: 64274
- xp_rest_bonus: 0
- zone_changes: 370
