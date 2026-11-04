# Day one: medic (Dominion), strict mode, 2026-11-04

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2380b183` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 18944.8 s (budget 28800 s) |
| Quests | 183 completed of 185 attempted |
| Deaths | 3 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.4 |
| 4 | 613.3 |
| 5 | 1715.3 |
| 6 | 2928.2 |
| 7 | 3685.0 |
| 8 | 5280.9 |
| 9 | 6600.3 |
| 10 | 8652.6 |
| 11 | 9958.1 |
| 12 | 11973.2 |
| 13 | 14415.2 |
| 14 | 16854.3 |
| 15 | 18944.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10089 | The Exploration Society | 3 | completed | 8.9 | 9.5 | 0.6 |
| 10087 | The Dominion Legions | 3 | completed | 10.3 | 10.9 | 0.6 |
| 10090 | The Settlement Authority | 3 | completed | 11.5 | 12.1 | 0.6 |
| 10088 | The Royal Collegium | 3 | completed | 12.8 | 13.3 | 0.6 |
| 6780 | Lighting the Way | 3 | completed | 15.0 | 146.8 | 131.8 |
| 5856 | Find Artemis Zin | 3 | completed | 147.4 | 309.7 | 162.4 |
| 5857 | Eldan Insecurity | 3 | completed | 310.3 | 414.5 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 415.1 | 555.6 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 556.2 | 613.3 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 614.0 | 615.4 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 616.6 | 647.4 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 673.5 | 698.5 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 734.6 | 735.2 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 782.7 | 783.3 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 800.8 | 903.6 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 904.9 | 905.4 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 906.6 | 1128.2 | 221.6 |
| 5860 | Automated Repairs | 4 | completed | 1129.0 | 1279.7 | 150.8 |
| 5959 | The Key to Power | 4 | completed | 1280.3 | 1511.2 | 230.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 1512.1 | 1512.9 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1513.4 | 1515.1 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1516.2 | 1715.2 | 199.0 |
| 5865 | Lost in the Fog | 5 | completed | 1716.5 | 1900.1 | 183.5 |
| 5864 | Unwelcome Guests | 5 | completed | 1923.5 | 2052.0 | 128.5 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2069.3 | 2069.9 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 2107.6 | 2584.7 | 477.1 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2607.8 | 2764.1 | 156.3 |
| 6602 | First Impressions | 6 | completed | 2772.1 | 2791.3 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 2792.0 | 3259.0 | 467.0 |
| 6607 | Heightened Security | 6 | completed | 2806.6 | 2922.6 | 116.0 |
| 6608 | Building Up the Mission | 6 | completed | 2934.6 | 3190.0 | 255.3 |
| 6609 | Mysteries from the Lake | 6 | completed | 3202.5 | 3248.7 | 46.2 |
| 6604 | Vigilance | 6 | completed | 3264.1 | 3352.3 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 3353.0 | 3462.9 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 3477.7 | 3587.9 | 110.2 |
| 9874 | Expedition: Lost in the Ring | 6 | completed | 3607.2 | 3628.3 | 21.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3628.9 | 3631.7 | 2.7 |
| 10073 | Support Training: Healing | 6 | completed | 3635.3 | 3662.0 | 26.6 |
| 3395 | A Skull Without a Home | 6 | completed | 3666.0 | 3685.0 | 19.0 |
| 3320 | The Bloodfeast | 6 | completed | 3685.7 | 3690.8 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 3698.0 | 3705.9 | 7.9 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 3712.9 | 3770.7 | 57.8 |
| 3165 | Bloodrush | 6 | completed | 3776.2 | 3917.9 | 141.6 |
| 6489 | Sanguine Sanctity | 6 | completed | 3940.0 | 3955.5 | 15.6 |
| 5420 | Fights of Passage | 6 | completed | 3956.2 | 3959.1 | 3.0 |
| 3295 | Survival of the Fittest | 6 | completed | 3973.9 | 4018.9 | 45.0 |
| 3167 | Scent of Blood | 6 | completed | 4035.8 | 4148.6 | 112.8 |
| 3170 | Blood for Blood | 6 | completed | 4149.2 | 4184.2 | 35.0 |
| 5600 | The Watchers of Deradune | 6 | completed | 4211.0 | 4236.1 | 25.1 |
| 3177 | Garr Wrestler | 6 | completed | 4264.5 | 4382.4 | 118.0 |
| 6785 | Boon of Hydris | 6 | completed | 4673.5 | 4695.4 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 4696.6 | 4855.5 | 158.9 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 4874.6 | 4935.4 | 60.8 |
| 6779 | No Refunds | 7 | completed | 4938.7 | 4953.0 | 14.3 |
| 6601 | Veggie Launcher | 7 | completed | 4953.6 | 4998.9 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 5049.6 | 5062.0 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 5062.6 | 5444.4 | 381.9 |
| 6592 | Mouths To Feed  | 7 | completed | 5161.9 | 5325.8 | 163.9 |
| 6593 | Spirits To Tend | 7 | completed | 5331.9 | 5385.0 | 53.1 |
| 6594 | Hearts To Grow | 7 | completed | 5403.4 | 5436.2 | 32.9 |
| 6588 | Fair Trade | 7 | completed | 5445.2 | 5618.7 | 173.5 |
| 6589 | Treacherous Territory | 7 | completed | 5674.5 | 5676.5 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 5677.2 | 5776.1 | 98.9 |
| 6591 | The Face of Justice | 7 | completed | 5776.7 | 5787.1 | 10.3 |
| 6600 | The Weight of Victory | 7 | completed | 5811.2 | 5811.8 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 5813.2 | 5894.6 | 81.5 |
| 3297 | Eaten! | 7 | completed | 5900.9 | 5975.2 | 74.3 |
| 3316 | Blasphemous Moodies | 7 | completed | 6000.9 | 6043.3 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 6044.0 | 6212.9 | 169.0 |
| 3304 | Tamolo's Necromojo | 7 | completed | 6213.6 | 6316.6 | 103.0 |
| 5799 | The Staff and the Shaman | 7 | completed | 6317.5 | 6360.2 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 6404.7 | 6466.1 | 61.4 |
| 6485 | Unstable Accelerite | 7 | completed | 6529.8 | 6600.3 | 70.5 |
| 6334 | Surface-to-Air | 7 | completed | 6660.2 | 6712.9 | 52.7 |
| 3369 | Clanlord Makaza | 8 | completed | 6734.5 | 6752.7 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 6753.4 | 6816.8 | 63.4 |
| 5606 | Soften Them Up | 8 | completed | 6817.5 | 6974.5 | 157.0 |
| 5607 | Capture the Mercenary | 8 | completed | 6975.3 | 7037.3 | 62.0 |
| 5608 | What's Mine is Mine | 8 | completed | 7063.4 | 7139.3 | 75.9 |
| 3163 | A Captive Audience | 8 | completed | 7165.4 | 7170.6 | 5.2 |
| 3347 | Arrival of the Luminai | 8 | completed | 7171.2 | 7182.5 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 7193.7 | 7203.1 | 9.4 |
| 3160 | Cornered Prey | 8 | completed | 7203.8 | 7289.3 | 85.5 |
| 5501 | Dark Moodie Magic | 8 | completed | 7316.2 | 7323.7 | 7.5 |
| 6599 | Shrine of the Masters | 8 | completed | 7362.2 | 7362.7 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 7392.7 | 7565.6 | 172.9 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 7567.3 | 7642.4 | 75.0 |
| 6581 | Better Than This | 8 | completed | 7644.4 | 7721.9 | 77.5 |
| 6584 | Tracking Mistclaw | 8 | completed | 7739.0 | 7798.1 | 59.1 |
| 6575 | A Healing Hand | 8 | completed | 7799.6 | 7921.8 | 122.2 |
| 6577 | Unfortunate Force | 8 | accepted | 7922.5 |  |  |
| 6576 | The Storm's Power | 8 | completed | 7923.2 | 8112.7 | 189.5 |
| 6580 | More than Clay Jars | 8 | completed | 8115.0 | 8229.8 | 114.8 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 8232.1 | 8365.1 | 133.0 |
| 6598 | A Bad Snog | 9 | completed | 8366.4 | 8697.8 | 331.3 |
| 6887 | Out For Lunch | 9 | completed | 8709.3 | 8760.4 | 51.1 |
| 6888 | Kill Them All... for Science | 9 | completed | 8770.6 | 9131.2 | 360.5 |
| 6891 | Bug Zapper | 9 | completed | 9131.8 | 9152.1 | 20.3 |
| 6892 | Pincer Business | 9 | completed | 9152.9 | 9176.2 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 9176.9 | 9278.2 | 101.3 |
| 6597 | Raving Ravenok | 9 | completed | 9291.4 | 9408.2 | 116.8 |
| 6890 | Lost In The Woods | 9 | completed | 9436.0 | 9514.5 | 78.5 |
| 6893 | Egg-Septional Coordination | 9 | completed | 9545.0 | 9614.8 | 69.8 |
| 7016 |  | 9 | completed | 9616.1 | 9652.9 | 36.7 |
| 5625 | Small Modifications | 9 | completed | 9654.1 | 9793.4 | 139.3 |
| 5626 | The Carnivorizor | 9 | completed | 9794.1 | 9846.2 | 52.1 |
| 5627 | Rogue Razortails | 9 | completed | 9847.0 | 9881.8 | 34.8 |
| 5628 | Huge Success! | 9 | completed | 9882.5 | 9957.9 | 75.4 |
| 5692 | Terminite Containment | 9 | completed | 10004.4 | 10032.7 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 10033.4 | 10307.0 | 273.6 |
| 5758 | Mitey Infestation | 9 | completed | 10308.5 | 10489.0 | 180.5 |
| 5752 | Breaking Eggs | 9 | completed | 10491.6 | 10568.9 | 77.3 |
| 5751 | Venom Sacs | 9 | completed | 10569.6 | 10751.4 | 181.8 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 10766.3 | 10822.1 | 55.9 |
| 5693 | Into the Lab Below | 9 | completed | 10847.9 | 10901.6 | 53.7 |
| 5698 | Terminite Tissue Trial | 9 | completed | 10902.4 | 11043.5 | 141.1 |
| 5694 | Fragments of the Past | 9 | completed | 11070.1 | 11143.0 | 72.9 |
| 5695 | Powering the Fail-Safe | 9 | completed | 11143.7 | 11242.2 | 98.5 |
| 5696 | Terminated! | 9 | completed | 11242.9 | 11313.8 | 70.9 |
| 3507 | Chua Troubles | 9 | completed | 11315.2 | 11378.6 | 63.3 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 11389.7 | 11390.3 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 11432.6 | 11434.7 | 2.1 |
| 5510 | Diplomatic Preparations | 10 | completed | 11435.4 | 11720.9 | 285.5 |
| 5511 | Hostile Negotiations | 10 | completed | 11721.5 | 11796.3 | 74.8 |
| 5512 | Rescue the Emissaries | 10 | completed | 11797.1 | 11816.6 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 11817.2 | 11985.7 | 168.5 |
| 5519 | Picking up the Pieces  | 10 | completed | 11986.4 | 12101.2 | 114.8 |
| 5513 | Challenge the Strongest | 10 | completed | 12120.1 | 12314.4 | 194.3 |
| 5514 | Innovative Methods | 10 | completed | 12315.9 | 12464.8 | 148.9 |
| 5515 | Secrets of the Falkrin | 10 | completed | 12466.1 | 12581.3 | 115.2 |
| 5632 | Cause and Defect | 10 | completed | 12611.1 | 12770.1 | 159.0 |
| 5688 | Zamm in a Jam | 10 | completed | 12794.5 | 13002.4 | 207.9 |
| 6914 | Security Protocol | 10 | completed | 13045.0 | 13192.8 | 147.8 |
| 6910 | The Datacube Tells All | 10 | completed | 13194.4 | 13341.5 | 147.1 |
| 6911 | Creepy Origins | 10 | completed | 13342.3 | 13426.7 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 13427.5 | 13565.9 | 138.4 |
| 6913 | Seeing is Believing | 10 | completed | 13567.4 | 13765.3 | 198.0 |
| 6916 | Ultrasonic Barriers | 10 | completed | 13771.2 | 13862.7 | 91.5 |
| 6915 | Antiquities Below the Soil | 10 | completed | 13865.0 | 14053.5 | 188.5 |
| 6917 | Power It Up | 10 | completed | 14054.6 | 14150.7 | 96.1 |
| 6918 | Unnatural Selection | 10 | completed | 14209.0 | 14571.6 | 362.6 |
| 6885 | Language of the Gods | 11 | completed | 14618.4 | 14806.3 | 188.0 |
| 6878 | Deciphering the Unknown | 11 | completed | 14819.3 | 14932.9 | 113.5 |
| 6879 | Blackout | 11 | completed | 14933.6 | 15021.8 | 88.2 |
| 6884 | Keep Them Separated | 11 | completed | 15022.5 | 15308.5 | 286.0 |
| 6880 | Fade from Black | 11 | completed | 15321.5 | 15392.6 | 71.1 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 15393.2 | 15489.7 | 96.4 |
| 6882 | Blinding Light | 11 | completed | 15490.4 | 15572.7 | 82.4 |
| 6883 | Shimmer of Hope | 11 | completed | 15573.5 | 15574.1 | 0.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 15598.5 | 15658.5 | 60.1 |
| 7047 | Mine Control | 11 | completed | 15677.8 | 15713.1 | 35.3 |
| 5521 | Primal Air Energies | 11 | completed | 15714.6 | 15827.8 | 113.2 |
| 5520 | Demoralize Them | 11 | completed | 15829.2 | 16002.3 | 173.2 |
| 3509 | An Aurin Infestation | 11 | completed | 16055.4 | 16071.7 | 16.3 |
| 5633 | Into the Wild | 11 | completed | 16072.4 | 16147.9 | 75.5 |
| 5634 | Wildwood Terraformer | 11 | completed | 16148.6 | 16310.7 | 162.1 |
| 5650 | The Guardian of the Grove | 11 | completed | 16340.3 | 16380.2 | 39.9 |
| 3645 |  | 11 | accepted | 16435.9 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 16448.1 | 16542.1 | 94.0 |
| 5881 | Conservation Efforts | 12 | completed | 16544.2 | 16656.5 | 112.3 |
| 5911 | Lost Mammodin | 12 | completed | 16657.2 | 16728.5 | 71.3 |
| 5914 | Delivering the Bad News | 12 | completed | 16729.2 | 16850.7 | 121.5 |
| 5915 | Poacher Hunt | 12 | completed | 16851.4 | 16854.3 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 16855.1 | 16982.1 | 127.0 |
| 5922 | What Must Be Done | 12 | completed | 16982.8 | 16991.1 | 8.4 |
| 6037 | Firewalker SOS | 12 | completed | 17029.5 | 17062.8 | 33.4 |
| 6045 | Hunting the Mercenary | 12 | completed | 17063.5 | 17171.8 | 108.3 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 17172.5 | 17246.2 | 73.7 |
| 6047 | The Root of Treachery | 12 | completed | 17272.0 | 17361.8 | 89.8 |
| 6052 | Up in Flames | 12 | completed | 17402.8 | 17461.7 | 58.9 |
| 6656 | Baiting the Giant | 12 | completed | 17471.8 | 17536.0 | 64.2 |
| 6648 | A Vigilant Defense | 12 | completed | 17566.5 | 17586.2 | 19.8 |
| 6649 | Into the Woods | 12 | completed | 17587.0 | 17669.7 | 82.7 |
| 6650 | Scientific Method | 12 | completed | 17670.4 | 17876.8 | 206.4 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 17901.3 | 17977.4 | 76.1 |
| 6814 | Delayed Delivery | 12 | completed | 17978.1 | 17979.3 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 17980.5 | 18059.1 | 78.6 |
| 6652 | Planned Fallout | 12 | completed | 18059.8 | 18181.7 | 121.8 |
| 6806 | Quarantine Enforcement | 12 | completed | 18183.2 | 18318.9 | 135.7 |
| 6653 | The Antidote | 12 | completed | 18319.6 | 18459.1 | 139.5 |
| 6737 | An Act of Aggression | 12 | completed | 18500.6 | 18589.5 | 88.9 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 18590.1 | 18605.4 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 18606.1 | 18686.5 | 80.4 |
| 6615 | Ravenok Menace | 12 | completed | 18687.2 | 18827.6 | 140.4 |
| 6613 | Locating the Crash Site | 12 | completed | 18828.6 | 18944.3 | 115.8 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 1 | 9874  | a creature the quest needs has no spawn in the world data | no spawn of [68961, 69012, 69029, 69030] ("Transport to Fragment Zero", "Transport to Fragment Zero", "Transport to Fragment Zero") in world 3180 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |

## Counters

- action_set_updates: 11
- activations: 408
- amps_taken: 12
- attackers_cleared: 89
- bags_equipped: 2
- bags_full: 73
- cast_refused_0x33: 456
- cast_refused_0xD: 413
- casts: 2727
- client_packets_received: 265658
- combat_log_entries: 11014
- csi_answered: 69
- deaths: 3
- doors: 33
- equipped_upgrades: 23
- events_not_started: 1
- fight_notes: 1
- fight_seconds: 2210
- fight_secs_died: 8
- fight_secs_goal: 0
- fight_secs_killed: 2202
- fights_died: 1
- fights_goal: 1
- fights_killed: 440
- fights_unfinished: 2
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 2
- items_discarded: 323
- items_sold: 74
- junk_deleted: 251
- kills: 440
- loot_granted: 1025
- loot_offered: 1030
- metres_straight: 130366.77290463727
- metres_walked: 130365.77290462467
- objective_attempts: 322
- path_missions_completed: 3
- path_missions_offered: 3
- path_missions_stuck: 0
- path_missions_tried: 3
- path_missions_unsupported: 0
- path_no_episode: 0
- position_resyncs: 2
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 12
- quests_completed: 183
- repairs: 1
- rest_heals: 3
- server_warnings_by_tag: {'Terrain': 1, 'ZoneChange': 22, 'ZoneMap': 2, 'untagged': 1}
- side_content_checks: 7
- side_content_foreign_world: 2
- spell_cast_notes: 8
- spells_started: 15528
- taxi_flights: 2
- taxi_gate_other_world: 3
- taxi_no_margin: 6
- taxi_no_no_node_near_target: 311
- taxi_no_no_unlocked_nodes: 89
- taxi_no_no_vendor_in_reach: 340
- taxi_notes: 80
- taxi_s: 294
- teleports: 56
- time_combat_s: 2479
- time_dialog_s: 130
- time_housekeeping_s: 79
- time_loot_s: 376
- time_overhead_s: 450
- time_pump_s: 18629
- time_recover_s: 254
- time_side_s: 133
- time_stuck_s: 0
- time_travel_s: 13956
- time_using_s: 1088
- training_room_entries: 1
- travel_calls: 751
- turn_in_room_made: 0
- units_credited: 427
- units_missed: 3
- vacuums: 452
- xp_kill: 34433
- xp_kill_events: 517
- xp_other: 502
- xp_quest: 64897
- xp_rest_bonus: 0
- zone_changes: 368
