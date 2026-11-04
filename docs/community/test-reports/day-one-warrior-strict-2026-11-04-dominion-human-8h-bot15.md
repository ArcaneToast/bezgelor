# Day one: warrior (Dominion), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2380b183` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 23600.3 s (budget 28800 s) |
| Quests | 182 completed of 184 attempted |
| Deaths | 11 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.4 |
| 4 | 631.4 |
| 5 | 2739.4 |
| 6 | 3983.8 |
| 7 | 4706.8 |
| 8 | 6199.5 |
| 9 | 7866.5 |
| 10 | 10497.1 |
| 11 | 12220.2 |
| 12 | 14503.3 |
| 13 | 16979.8 |
| 14 | 20177.9 |
| 15 | 23600.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10089 | The Exploration Society | 3 | completed | 8.6 | 9.1 | 0.6 |
| 10087 | The Dominion Legions | 3 | completed | 9.9 | 10.5 | 0.6 |
| 10090 | The Settlement Authority | 3 | completed | 11.2 | 11.7 | 0.6 |
| 10088 | The Royal Collegium | 3 | completed | 12.4 | 13.0 | 0.6 |
| 6780 | Lighting the Way | 3 | completed | 14.7 | 170.1 | 155.4 |
| 5856 | Find Artemis Zin | 3 | completed | 170.6 | 327.8 | 157.2 |
| 5857 | Eldan Insecurity | 3 | completed | 328.4 | 432.7 | 104.3 |
| 5867 | Rerouting Power | 3 | completed | 433.2 | 573.7 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 574.3 | 631.4 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 632.1 | 633.5 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 634.8 | 665.6 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 691.8 | 716.8 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 752.9 | 753.5 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 801.0 | 801.6 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 819.1 | 921.9 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 923.2 | 923.7 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 924.9 | 1244.7 | 319.8 |
| 5860 | Automated Repairs | 4 | completed | 1245.4 | 1396.2 | 150.8 |
| 5959 | The Key to Power | 4 | completed | 1396.7 | 1864.4 | 467.7 |
| 5861 | Unlocking Knowledge | 4 | completed | 1865.8 | 1866.6 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1867.1 | 1868.8 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1869.9 | 2279.7 | 409.8 |
| 5865 | Lost in the Fog | 5 | completed | 2281.0 | 2738.6 | 457.5 |
| 5864 | Unwelcome Guests | 5 | completed | 2762.9 | 2986.3 | 223.4 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 3003.6 | 3023.1 | 19.6 |
| 5866 | A Daring Escape | 5 | completed | 3080.0 | 3659.1 | 579.1 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3683.2 | 3840.3 | 157.2 |
| 6602 | First Impressions | 6 | completed | 3848.4 | 3867.6 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3868.2 | 4333.7 | 465.5 |
| 6607 | Heightened Security | 6 | completed | 3882.8 | 4018.0 | 135.2 |
| 6608 | Building Up the Mission | 6 | completed | 4030.1 | 4264.6 | 234.6 |
| 6609 | Mysteries from the Lake | 6 | completed | 4277.2 | 4323.4 | 46.2 |
| 6604 | Vigilance | 6 | completed | 4338.8 | 4427.1 | 88.3 |
| 6605 | Against All Odds | 6 | completed | 4427.7 | 4537.7 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 4552.4 | 4662.7 | 110.2 |
| 9874 | Expedition: Lost in the Ring | 6 | completed | 4682.0 | 4703.2 | 21.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4703.8 | 4706.5 | 2.7 |
| 10037 | Support Training: Tanking | 6 | completed | 4710.3 | 4794.4 | 84.0 |
| 3395 | A Skull Without a Home | 6 | completed | 4798.4 | 4817.3 | 19.0 |
| 3320 | The Bloodfeast | 6 | completed | 4818.0 | 4823.1 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 4830.2 | 4838.1 | 7.9 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4845.1 | 4902.9 | 57.8 |
| 3165 | Bloodrush | 6 | completed | 4908.5 | 5068.6 | 160.1 |
| 6489 | Sanguine Sanctity | 6 | completed | 5090.7 | 5106.3 | 15.6 |
| 5420 | Fights of Passage | 6 | completed | 5106.9 | 5109.9 | 3.0 |
| 3295 | Survival of the Fittest | 6 | completed | 5124.6 | 5169.6 | 45.0 |
| 3167 | Scent of Blood | 6 | completed | 5186.5 | 5299.9 | 113.4 |
| 3170 | Blood for Blood | 6 | completed | 5300.5 | 5333.5 | 33.0 |
| 5600 | The Watchers of Deradune | 6 | completed | 5360.3 | 5385.4 | 25.1 |
| 3177 | Garr Wrestler | 6 | completed | 5413.8 | 5529.9 | 116.1 |
| 6785 | Boon of Hydris | 6 | completed | 5820.9 | 5842.8 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 5844.1 | 6039.2 | 195.0 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 6058.3 | 6119.3 | 61.0 |
| 6779 | No Refunds | 7 | completed | 6122.6 | 6137.0 | 14.4 |
| 6601 | Veggie Launcher | 7 | completed | 6137.6 | 6183.0 | 45.4 |
| 6807 | Before the Storm | 7 | completed | 6233.9 | 6246.2 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 6246.9 | 6662.3 | 415.4 |
| 6592 | Mouths To Feed  | 7 | completed | 6346.5 | 6543.6 | 197.2 |
| 6593 | Spirits To Tend | 7 | completed | 6549.8 | 6603.0 | 53.2 |
| 6594 | Hearts To Grow | 7 | completed | 6621.4 | 6654.1 | 32.7 |
| 6588 | Fair Trade | 7 | completed | 6663.2 | 6836.6 | 173.4 |
| 6589 | Treacherous Territory | 7 | completed | 6892.5 | 6894.5 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6895.2 | 6994.3 | 99.1 |
| 6591 | The Face of Justice | 7 | completed | 6995.0 | 7008.5 | 13.5 |
| 6600 | The Weight of Victory | 7 | completed | 7032.7 | 7033.3 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 7034.6 | 7104.0 | 69.4 |
| 3297 | Eaten! | 7 | completed | 7110.2 | 7184.5 | 74.3 |
| 3316 | Blasphemous Moodies | 7 | completed | 7210.2 | 7252.6 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 7253.3 | 7456.4 | 203.2 |
| 3304 | Tamolo's Necromojo | 7 | completed | 7457.1 | 7572.8 | 115.7 |
| 5799 | The Staff and the Shaman | 7 | completed | 7573.7 | 7616.6 | 42.9 |
| 5444 | Explosive Mammodin | 7 | completed | 7661.2 | 7732.0 | 70.8 |
| 6485 | Unstable Accelerite | 7 | completed | 7795.8 | 7866.5 | 70.7 |
| 6334 | Surface-to-Air | 7 | completed | 7926.4 | 7979.1 | 52.6 |
| 3369 | Clanlord Makaza | 8 | completed | 8000.7 | 8018.9 | 18.3 |
| 5943 | Scout Jagged Rock | 8 | completed | 8019.6 | 8083.1 | 63.4 |
| 5606 | Soften Them Up | 8 | completed | 8083.8 | 8230.6 | 146.8 |
| 5607 | Capture the Mercenary | 8 | completed | 8231.3 | 8299.3 | 68.0 |
| 5608 | What's Mine is Mine | 8 | completed | 8325.6 | 8404.8 | 79.1 |
| 3163 | A Captive Audience | 8 | completed | 8431.0 | 8436.2 | 5.2 |
| 3347 | Arrival of the Luminai | 8 | completed | 8436.8 | 8448.1 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 8459.4 | 8470.1 | 10.7 |
| 3160 | Cornered Prey | 8 | completed | 8470.8 | 8565.2 | 94.4 |
| 5501 | Dark Moodie Magic | 8 | completed | 8592.2 | 8599.8 | 7.6 |
| 6599 | Shrine of the Masters | 8 | completed | 8638.4 | 8639.0 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 8669.1 | 8971.2 | 302.1 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 8972.9 | 9048.3 | 75.5 |
| 6581 | Better Than This | 8 | completed | 9050.4 | 9127.7 | 77.4 |
| 6584 | Tracking Mistclaw | 8 | completed | 9144.7 | 9213.6 | 68.8 |
| 6575 | A Healing Hand | 8 | completed | 9215.0 | 9337.1 | 122.1 |
| 6577 | Unfortunate Force | 8 | accepted | 9337.8 |  |  |
| 6576 | The Storm's Power | 8 | completed | 9338.5 | 9527.9 | 189.4 |
| 6580 | More than Clay Jars | 8 | completed | 9530.2 | 9644.9 | 114.7 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 9647.1 | 9858.2 | 211.2 |
| 6598 | A Bad Snog | 9 | completed | 9859.5 | 10509.6 | 650.0 |
| 6887 | Out For Lunch | 9 | completed | 10521.9 | 10572.9 | 51.0 |
| 6888 | Kill Them All... for Science | 9 | completed | 10583.1 | 11123.9 | 540.8 |
| 6891 | Bug Zapper | 9 | completed | 11124.5 | 11144.7 | 20.2 |
| 6892 | Pincer Business | 9 | completed | 11145.5 | 11168.9 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 11169.6 | 11270.9 | 101.3 |
| 6597 | Raving Ravenok | 9 | completed | 11284.1 | 11448.6 | 164.5 |
| 6890 | Lost In The Woods | 9 | completed | 11476.3 | 11554.9 | 78.5 |
| 6893 | Egg-Septional Coordination | 9 | completed | 11585.4 | 11655.1 | 69.7 |
| 7016 |  | 9 | completed | 11656.4 | 11693.1 | 36.8 |
| 5625 | Small Modifications | 9 | completed | 11694.4 | 11933.7 | 239.3 |
| 5626 | The Carnivorizor | 9 | completed | 11934.3 | 12019.8 | 85.4 |
| 5627 | Rogue Razortails | 9 | completed | 12021.4 | 12056.1 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 12056.8 | 12220.1 | 163.3 |
| 5692 | Terminite Containment | 9 | completed | 12266.5 | 12294.8 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 12295.5 | 12798.7 | 503.3 |
| 5758 | Mitey Infestation | 9 | completed | 12800.2 | 13047.7 | 247.5 |
| 5752 | Breaking Eggs | 9 | completed | 13050.3 | 13127.6 | 77.3 |
| 5751 | Venom Sacs | 9 | completed | 13128.2 | 13389.9 | 261.7 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 13405.4 | 13461.4 | 56.0 |
| 5693 | Into the Lab Below | 9 | completed | 13487.2 | 13540.9 | 53.7 |
| 5698 | Terminite Tissue Trial | 9 | completed | 13541.7 | 13742.0 | 200.3 |
| 5694 | Fragments of the Past | 9 | completed | 13768.6 | 13841.5 | 72.9 |
| 5695 | Powering the Fail-Safe | 9 | completed | 13842.1 | 13945.4 | 103.2 |
| 5696 | Terminated! | 9 | completed | 13946.0 | 14017.0 | 71.0 |
| 3507 | Chua Troubles | 9 | completed | 14018.4 | 14081.8 | 63.4 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 14093.0 | 14093.6 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 14136.2 | 14138.4 | 2.2 |
| 5510 | Diplomatic Preparations | 10 | completed | 14139.1 | 14427.6 | 288.5 |
| 5511 | Hostile Negotiations | 10 | completed | 14428.2 | 14502.9 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 14504.1 | 14523.5 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 14524.2 | 14770.7 | 246.5 |
| 5519 | Picking up the Pieces  | 10 | completed | 14771.3 | 14913.8 | 142.5 |
| 5513 | Challenge the Strongest | 10 | completed | 14932.7 | 15149.3 | 216.5 |
| 5514 | Innovative Methods | 10 | completed | 15150.7 | 15341.6 | 190.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 15342.7 | 15442.1 | 99.4 |
| 5632 | Cause and Defect | 10 | completed | 15471.9 | 15637.8 | 165.9 |
| 5688 | Zamm in a Jam | 10 | completed | 15662.1 | 15897.2 | 235.1 |
| 6914 | Security Protocol | 10 | completed | 15939.7 | 16147.2 | 207.5 |
| 6910 | The Datacube Tells All | 10 | completed | 16148.8 | 16391.7 | 243.0 |
| 6911 | Creepy Origins | 10 | completed | 16392.4 | 16476.7 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 16477.4 | 16628.7 | 151.3 |
| 6913 | Seeing is Believing | 10 | completed | 16629.4 | 16849.7 | 220.4 |
| 6916 | Ultrasonic Barriers | 10 | completed | 16855.6 | 16979.8 | 124.3 |
| 6915 | Antiquities Below the Soil | 10 | completed | 16982.2 | 17160.5 | 178.2 |
| 6917 | Power It Up | 10 | completed | 17161.4 | 17257.3 | 95.9 |
| 6918 | Unnatural Selection | 10 | completed | 17315.5 | 17722.6 | 407.1 |
| 6885 | Language of the Gods | 11 | completed | 17769.4 | 17956.3 | 186.9 |
| 6878 | Deciphering the Unknown | 11 | completed | 17969.4 | 18082.9 | 113.5 |
| 6879 | Blackout | 11 | completed | 18083.5 | 18181.9 | 98.3 |
| 6884 | Keep Them Separated | 11 | completed | 18182.5 | 18417.2 | 234.7 |
| 6880 | Fade from Black | 11 | completed | 18430.1 | 18545.8 | 115.7 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 18546.5 | 18675.9 | 129.3 |
| 6882 | Blinding Light | 11 | completed | 18676.5 | 18772.3 | 95.7 |
| 6883 | Shimmer of Hope | 11 | completed | 18773.0 | 18773.6 | 0.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 18798.0 | 18880.3 | 82.3 |
| 7047 | Mine Control | 11 | completed | 18899.2 | 18944.2 | 45.0 |
| 5521 | Primal Air Energies | 11 | completed | 18945.5 | 19065.2 | 119.7 |
| 5520 | Demoralize Them | 11 | completed | 19066.5 | 19260.5 | 194.0 |
| 3509 | An Aurin Infestation | 11 | completed | 19313.5 | 19362.3 | 48.8 |
| 5633 | Into the Wild | 11 | completed | 19363.0 | 19445.2 | 82.1 |
| 5634 | Wildwood Terraformer | 11 | completed | 19445.8 | 19697.6 | 251.8 |
| 5650 | The Guardian of the Grove | 11 | completed | 19726.5 | 19814.7 | 88.2 |
| 3645 |  | 11 | accepted | 19870.4 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 19882.8 | 20000.9 | 118.1 |
| 5881 | Conservation Efforts | 12 | completed | 20002.9 | 20177.9 | 174.9 |
| 5911 | Lost Mammodin | 12 | completed | 20178.8 | 20213.9 | 35.2 |
| 5914 | Delivering the Bad News | 12 | completed | 20214.6 | 20330.2 | 115.6 |
| 5915 | Poacher Hunt | 12 | completed | 20330.9 | 20333.8 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 20334.4 | 20537.7 | 203.2 |
| 5922 | What Must Be Done | 12 | completed | 20538.3 | 20551.2 | 12.9 |
| 6037 | Firewalker SOS | 12 | completed | 20589.4 | 20622.8 | 33.4 |
| 6045 | Hunting the Mercenary | 12 | completed | 20623.5 | 20731.8 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 20732.5 | 20833.5 | 100.9 |
| 6047 | The Root of Treachery | 12 | completed | 20857.1 | 20964.0 | 106.9 |
| 6052 | Up in Flames | 12 | completed | 21005.0 | 21054.7 | 49.7 |
| 6656 | Baiting the Giant | 12 | completed | 21058.9 | 21150.5 | 91.6 |
| 6648 | A Vigilant Defense | 12 | completed | 21188.9 | 21208.6 | 19.7 |
| 6649 | Into the Woods | 12 | completed | 21209.2 | 21306.5 | 97.3 |
| 6650 | Scientific Method | 12 | completed | 21307.2 | 21606.3 | 299.1 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 21630.5 | 21729.6 | 99.0 |
| 6814 | Delayed Delivery | 12 | completed | 21730.2 | 21731.4 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 21732.6 | 21821.3 | 88.7 |
| 6652 | Planned Fallout | 12 | completed | 21822.0 | 21959.8 | 137.8 |
| 6806 | Quarantine Enforcement | 12 | completed | 21960.4 | 22270.9 | 310.5 |
| 6653 | The Antidote | 12 | completed | 22271.6 | 22428.9 | 157.3 |
| 6737 | An Act of Aggression | 12 | completed | 22470.4 | 22632.7 | 162.3 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 22633.4 | 22648.4 | 15.1 |
| 6612 | Sobering Up | 12 | completed | 22649.1 | 22729.6 | 80.5 |
| 6615 | Ravenok Menace | 12 | completed | 22730.3 | 23600.0 | 869.6 |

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
- attackers_cleared: 88
- bags_equipped: 2
- bags_full: 77
- cast_refused_0x33: 258
- cast_refused_0xD: 138
- cast_refused_0xF: 195
- casts: 9884
- client_packets_received: 534947
- combat_log_entries: 28054
- creatures_avoided: 2
- csi_answered: 69
- deaths: 11
- doors: 41
- equipped_upgrades: 26
- events_not_started: 1
- fight_notes: 40
- fight_seconds: 5951
- fight_secs_died: 86
- fight_secs_futile: 1133
- fight_secs_goal: 6
- fight_secs_killed: 4606
- fight_secs_timeout: 120
- fights_died: 6
- fights_futile: 56
- fights_goal: 3
- fights_killed: 438
- fights_timeout: 2
- fights_unfinished: 67
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 8
- items_discarded: 328
- items_sold: 82
- junk_deleted: 260
- kills: 438
- loot_granted: 1051
- loot_offered: 1071
- metres_straight: 133156.42403906852
- metres_walked: 132968.61279410828
- objective_attempts: 335
- path_missions_completed: 3
- path_missions_offered: 3
- path_missions_stuck: 0
- path_missions_tried: 3
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 391
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 13
- quests_completed: 182
- repair_not_reached: 2
- repairs: 2
- server_warnings_by_tag: {'Challenge': 2, 'Terrain': 1, 'ZoneChange': 23, 'untagged': 2}
- side_content_checks: 7
- side_content_foreign_world: 2
- spell_cast_notes: 9
- spells_started: 37236
- taxi_flights: 2
- taxi_gate_other_world: 3
- taxi_no_margin: 6
- taxi_no_no_node_near_target: 308
- taxi_no_no_unlocked_nodes: 107
- taxi_no_no_vendor_in_reach: 344
- taxi_notes: 80
- taxi_s: 294
- teleports: 62
- time_combat_s: 6215
- time_dialog_s: 133
- time_housekeeping_s: 83
- time_loot_s: 379
- time_overhead_s: 526
- time_pump_s: 23221
- time_recover_s: 780
- time_side_s: 180
- time_stuck_s: 168
- time_travel_s: 14196
- time_using_s: 1108
- training_room_entries: 1
- travel_calls: 770
- turn_in_room_made: 0
- units_credited: 423
- units_missed: 5
- vacuums: 440
- xp_kill: 35301
- xp_kill_events: 527
- xp_other: 806
- xp_quest: 64597
- xp_rest_bonus: 0
- zone_changes: 391
