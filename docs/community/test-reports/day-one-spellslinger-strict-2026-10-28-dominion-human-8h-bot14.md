# Day one: spellslinger (Dominion), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `addfa88b` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 25498.2 s (budget 28800 s) |
| Quests | 178 completed of 182 attempted |
| Deaths | 27 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=spellslinger DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 6.5 |
| 4 | 691.4 |
| 5 | 3857.9 |
| 6 | 5269.8 |
| 7 | 6468.6 |
| 8 | 8460.2 |
| 9 | 10526.3 |
| 10 | 12536.7 |
| 11 | 13938.5 |
| 12 | 16521.6 |
| 13 | 19607.9 |
| 14 | 22337.4 |
| 15 | 25497.9 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10089 | The Exploration Society | 3 | completed | 9.9 | 10.5 | 0.6 |
| 10087 | The Dominion Legions | 3 | completed | 11.5 | 12.1 | 0.6 |
| 10090 | The Settlement Authority | 3 | completed | 12.8 | 13.4 | 0.7 |
| 10088 | The Royal Collegium | 3 | completed | 14.1 | 14.7 | 0.6 |
| 6780 | Lighting the Way | 3 | completed | 16.4 | 195.4 | 179.1 |
| 5856 | Find Artemis Zin | 3 | completed | 196.0 | 387.7 | 191.7 |
| 5857 | Eldan Insecurity | 3 | completed | 388.4 | 492.6 | 104.3 |
| 5867 | Rerouting Power | 3 | completed | 493.2 | 633.7 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 634.3 | 691.4 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 692.1 | 693.5 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 694.7 | 725.5 | 30.9 |
| 6171 | Stand and Deliver | 3 | completed | 751.7 | 776.7 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 812.9 | 813.4 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 860.9 | 861.5 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 879.0 | 981.9 | 102.9 |
| 8967 | The Wealthy Bones | 3 | completed | 983.2 | 983.8 | 0.6 |
| 5859 | Seizing Control | 4 | accepted | 984.9 |  |  |
| 5860 | Automated Repairs | 4 | completed | 1776.7 | 1956.6 | 179.9 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1995.2 | 2014.8 | 19.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2932.1 | 3088.2 | 156.1 |
| 3395 | A Skull Without a Home | 6 | completed | 3386.3 | 3405.6 | 19.2 |
| 3320 | The Bloodfeast | 6 | completed | 3406.2 | 3411.3 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 3418.5 | 3426.4 | 7.9 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 3433.4 | 3491.2 | 57.8 |
| 3165 | Bloodrush | 6 | completed | 3496.8 | 3836.4 | 339.7 |
| 6489 | Sanguine Sanctity | 6 | completed | 3858.7 | 3874.3 | 15.6 |
| 5420 | Fights of Passage | 6 | completed | 3874.9 | 3877.9 | 3.0 |
| 3295 | Survival of the Fittest | 6 | completed | 3892.6 | 3937.6 | 45.0 |
| 3167 | Scent of Blood | 6 | completed | 3954.4 | 4076.4 | 121.9 |
| 3170 | Blood for Blood | 6 | completed | 4077.0 | 4107.3 | 30.4 |
| 5600 | The Watchers of Deradune | 6 | completed | 4134.1 | 4159.2 | 25.1 |
| 3177 | Garr Wrestler | 6 | completed | 4187.6 | 4697.0 | 509.4 |
| 6785 | Boon of Hydris | 6 | completed | 4988.0 | 5009.9 | 21.9 |
| 6602 | First Impressions | 6 | completed | 5057.7 | 5077.2 | 19.5 |
| 6603 | Lightreach Mission | 6 | completed | 5077.8 | 5666.1 | 588.3 |
| 6607 | Heightened Security | 6 | completed | 5092.4 | 5264.0 | 171.6 |
| 6608 | Building Up the Mission | 6 | completed | 5276.2 | 5597.0 | 320.8 |
| 6609 | Mysteries from the Lake | 6 | completed | 5609.6 | 5655.8 | 46.3 |
| 6604 | Vigilance | 6 | completed | 5671.3 | 5759.6 | 88.3 |
| 6605 | Against All Odds | 6 | completed | 5760.3 | 5870.4 | 110.1 |
| 6606 | Recognition of Faith | 6 | completed | 5885.1 | 5995.4 | 110.3 |
| 9874 | Expedition: Lost in the Ring | 6 | accepted | 6014.8 |  |  |
| 10074 | Support Training: Healing | 6 | completed | 6035.5 | 6098.1 | 62.6 |
| 6610 | Glitterfur Assistance | 6 | completed | 6129.1 | 6388.2 | 259.1 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 6407.8 | 6468.6 | 60.9 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 6772.1 | 6774.8 | 2.7 |
| 3297 | Eaten! | 7 | completed | 6784.8 | 6858.4 | 73.6 |
| 3316 | Blasphemous Moodies | 7 | completed | 6884.1 | 6926.5 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 6927.1 | 7542.6 | 615.5 |
| 3304 | Tamolo's Necromojo | 7 | completed | 7543.2 | 7683.4 | 140.2 |
| 5799 | The Staff and the Shaman | 7 | completed | 7685.2 | 7728.0 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 7772.4 | 7883.2 | 110.8 |
| 3179 | Totem Raider | 7 | completed | 7892.4 | 7938.8 | 46.4 |
| 6334 | Surface-to-Air | 7 | completed | 7996.3 | 8048.9 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 8123.0 | 8193.3 | 70.3 |
| 6593 | Spirits To Tend | 7 | completed | 8229.7 | 8282.7 | 53.0 |
| 6592 | Mouths To Feed  | 7 | completed | 8288.4 | 8481.9 | 193.5 |
| 6594 | Hearts To Grow | 7 | completed | 8495.5 | 8528.2 | 32.7 |
| 6779 | No Refunds | 7 | completed | 8563.0 | 8577.3 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 8577.9 | 8623.2 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 8674.0 | 8686.3 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 8686.9 | 8779.5 | 92.6 |
| 6588 | Fair Trade | 7 | completed | 8780.5 | 8953.4 | 173.0 |
| 6589 | Treacherous Territory | 7 | completed | 9009.2 | 9011.2 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 9011.8 | 9110.7 | 98.8 |
| 6591 | The Face of Justice | 7 | completed | 9111.3 | 9132.3 | 21.1 |
| 6600 | The Weight of Victory | 7 | completed | 9156.5 | 9157.1 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 9173.4 | 9268.4 | 95.0 |
| 6582 | Dangerous Highlands | 8 | completed | 9269.2 | 9698.4 | 429.2 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 9700.2 | 9780.3 | 80.1 |
| 6581 | Better Than This | 8 | completed | 9782.3 | 9859.5 | 77.2 |
| 6599 | Shrine of the Masters | 8 | completed | 9891.5 | 9892.1 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 9893.3 | 10015.2 | 121.9 |
| 6577 | Unfortunate Force | 8 | accepted | 10015.9 |  |  |
| 6576 | The Storm's Power | 8 | completed | 10016.5 | 10205.1 | 188.6 |
| 6580 | More than Clay Jars | 8 | completed | 10207.3 | 10321.8 | 114.5 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 10324.0 | 10507.0 | 183.0 |
| 5501 | Dark Moodie Magic | 8 | completed | 10508.2 | 10515.8 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 10527.1 | 10545.2 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 10545.9 | 10609.2 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 10609.9 | 10857.5 | 247.7 |
| 5607 | Capture the Mercenary | 8 | completed | 10858.2 | 11062.3 | 204.2 |
| 5608 | What's Mine is Mine | 8 | completed | 11088.4 | 11227.1 | 138.6 |
| 3163 | A Captive Audience | 8 | completed | 11253.3 | 11258.5 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 11259.1 | 11270.4 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 11281.6 | 11285.4 | 3.8 |
| 3160 | Cornered Prey | 8 | completed | 11286.0 | 11377.6 | 91.6 |
| 3507 | Chua Troubles | 9 | completed | 11412.7 | 11476.0 | 63.2 |
| 5692 | Terminite Containment | 9 | completed | 11479.3 | 11507.4 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 11508.1 | 11893.9 | 385.9 |
| 5758 | Mitey Infestation | 9 | completed | 11895.3 | 12255.2 | 359.9 |
| 5752 | Breaking Eggs | 9 | completed | 12257.8 | 12335.0 | 77.2 |
| 5751 | Venom Sacs | 9 | completed | 12335.6 | 12650.0 | 314.4 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 12665.4 | 12721.5 | 56.0 |
| 5693 | Into the Lab Below | 9 | completed | 12747.3 | 12800.9 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 12801.7 | 13057.6 | 255.8 |
| 5694 | Fragments of the Past | 9 | completed | 13084.1 | 13156.9 | 72.8 |
| 5695 | Powering the Fail-Safe | 9 | completed | 13157.6 | 13264.0 | 106.4 |
| 5696 | Terminated! | 9 | completed | 13264.6 | 13335.5 | 70.9 |
| 5625 | Small Modifications | 9 | completed | 13336.9 | 13565.1 | 228.2 |
| 5626 | The Carnivorizor | 9 | completed | 13565.8 | 13635.4 | 69.6 |
| 5627 | Rogue Razortails | 9 | completed | 13636.2 | 13670.9 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 13671.5 | 13765.4 | 93.9 |
| 7016 |  | 9 | completed | 13822.6 | 13859.1 | 36.5 |
| 6890 | Lost In The Woods | 9 | completed | 13860.4 | 13938.5 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 13939.3 | 13990.9 | 51.6 |
| 6888 | Kill Them All... for Science | 9 | completed | 14000.5 | 14502.4 | 502.0 |
| 6891 | Bug Zapper | 9 | completed | 14503.2 | 14523.6 | 20.4 |
| 6892 | Pincer Business | 9 | completed | 14524.6 | 14548.1 | 23.5 |
| 6889 | Better, Faster, Stronger | 9 | completed | 14548.9 | 14651.0 | 102.1 |
| 6597 | Raving Ravenok | 9 | completed | 14664.5 | 14792.3 | 127.7 |
| 6598 | A Bad Snog | 9 | completed | 14812.8 | 15406.5 | 593.7 |
| 6893 | Egg-Septional Coordination | 9 | completed | 15447.9 | 15517.8 | 69.9 |
| 6908 | Exciting Discoveries | 10 | completed | 15548.0 | 15594.5 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 15595.2 | 15763.5 | 168.3 |
| 6911 | Creepy Origins | 10 | completed | 15764.1 | 15848.5 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 15849.1 | 15994.7 | 145.5 |
| 6913 | Seeing is Believing | 10 | completed | 15995.3 | 16241.9 | 246.6 |
| 6916 | Ultrasonic Barriers | 10 | completed | 16247.7 | 16415.9 | 168.2 |
| 6914 | Security Protocol | 10 | completed | 16416.5 | 16555.9 | 139.4 |
| 6915 | Antiquities Below the Soil | 10 | completed | 16558.4 | 16766.2 | 207.8 |
| 6917 | Power It Up | 10 | completed | 16767.2 | 16864.0 | 96.7 |
| 6918 | Unnatural Selection | 10 | completed | 16922.4 | 17420.0 | 497.6 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 17422.1 | 17422.7 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 17438.1 | 17439.9 | 1.9 |
| 5510 | Diplomatic Preparations | 10 | completed | 17440.6 | 17784.6 | 343.9 |
| 5511 | Hostile Negotiations | 10 | completed | 17785.2 | 17860.1 | 74.9 |
| 5512 | Rescue the Emissaries | 10 | completed | 17861.0 | 17880.5 | 19.5 |
| 5517 | Autarka's Response | 10 | completed | 17881.2 | 18167.2 | 286.1 |
| 5519 | Picking up the Pieces  | 10 | completed | 18167.9 | 18320.6 | 152.7 |
| 5513 | Challenge the Strongest | 10 | completed | 18339.6 | 18565.1 | 225.5 |
| 5514 | Innovative Methods | 10 | completed | 18566.6 | 18801.6 | 235.0 |
| 5515 | Secrets of the Falkrin | 10 | completed | 18802.8 | 18905.2 | 102.4 |
| 5632 | Cause and Defect | 10 | completed | 18935.0 | 19107.6 | 172.6 |
| 5688 | Zamm in a Jam | 10 | completed | 19131.9 | 19471.9 | 340.0 |
| 3509 | An Aurin Infestation | 11 | completed | 19474.7 | 19522.3 | 47.6 |
| 5633 | Into the Wild | 11 | completed | 19523.0 | 19609.5 | 86.6 |
| 5634 | Wildwood Terraformer | 11 | completed | 19610.3 | 20038.3 | 428.1 |
| 5650 | The Guardian of the Grove | 11 | completed | 20067.5 | 20132.8 | 65.3 |
| 5521 | Primal Air Energies | 11 | completed | 20185.9 | 20303.9 | 118.0 |
| 5520 | Demoralize Them | 11 | completed | 20305.2 | 20518.6 | 213.4 |
| 3645 |  | 11 | accepted | 20520.0 |  |  |
| 6878 | Deciphering the Unknown | 11 | completed | 20521.3 | 20664.8 | 143.5 |
| 6879 | Blackout | 11 | completed | 20665.5 | 20747.4 | 82.0 |
| 6884 | Keep Them Separated | 11 | completed | 20748.1 | 20962.5 | 214.3 |
| 6885 | Language of the Gods | 11 | completed | 20963.1 | 21156.7 | 193.5 |
| 6880 | Fade from Black | 11 | completed | 21169.7 | 21251.8 | 82.1 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 21252.5 | 21380.7 | 128.1 |
| 6882 | Blinding Light | 11 | completed | 21381.4 | 21481.3 | 99.9 |
| 6883 | Shimmer of Hope | 11 | completed | 21482.0 | 21482.6 | 0.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 21506.9 | 21601.2 | 94.3 |
| 7047 | Mine Control | 11 | completed | 21620.3 | 21670.6 | 50.3 |
| 6656 | Baiting the Giant | 12 | completed | 21689.8 | 21757.0 | 67.3 |
| 6648 | A Vigilant Defense | 12 | completed | 21784.6 | 21817.7 | 33.1 |
| 6649 | Into the Woods | 12 | completed | 21818.4 | 21946.2 | 127.8 |
| 6650 | Scientific Method | 12 | completed | 21946.9 | 22337.1 | 390.2 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 22361.6 | 22465.5 | 103.9 |
| 6814 | Delayed Delivery | 12 | completed | 22466.3 | 22467.5 | 1.3 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 22468.7 | 22557.3 | 88.6 |
| 6652 | Planned Fallout | 12 | completed | 22558.0 | 22697.3 | 139.3 |
| 6806 | Quarantine Enforcement | 12 | completed | 22698.0 | 22965.7 | 267.7 |
| 6653 | The Antidote | 12 | completed | 22966.4 | 23134.7 | 168.4 |
| 6737 | An Act of Aggression | 12 | completed | 23176.4 | 23291.3 | 114.9 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 23292.0 | 23307.0 | 15.1 |
| 6612 | Sobering Up | 12 | completed | 23307.7 | 23379.4 | 71.6 |
| 6615 | Ravenok Menace | 12 | completed | 23380.0 | 23612.6 | 232.6 |
| 6613 | Locating the Crash Site | 12 | completed | 23613.5 | 23729.1 | 115.7 |
| 6617 | Identifying the Deceased | 12 | completed | 23729.9 | 23888.6 | 158.7 |
| 6644 | Copperworth Village | 12 | completed | 23889.3 | 23964.0 | 74.8 |
| 6681 | Rescue at Tideborn Station | 12 | completed | 23964.7 | 24078.8 | 114.1 |
| 6734 | Knock Knock | 12 | completed | 24079.5 | 24106.0 | 26.5 |
| 6632 | Tall Tales | 12 | completed | 24106.8 | 24163.2 | 56.4 |
| 6636 | Ikthian Insights | 12 | completed | 24164.0 | 24268.7 | 104.7 |
| 6634 | Unidentified Flying Object | 12 | completed | 24269.4 | 24365.9 | 96.5 |
| 6635 | Dead End | 12 | completed | 24374.0 | 24657.4 | 283.5 |
| 6616 | Scaring the Scavengers | 12 | completed | 24711.5 | 24809.0 | 97.4 |
| 6037 | Firewalker SOS | 12 | completed | 24810.3 | 24843.8 | 33.5 |
| 6045 | Hunting the Mercenary | 12 | completed | 24844.5 | 24952.9 | 108.4 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 24953.7 | 25083.7 | 130.0 |
| 6047 | The Root of Treachery | 12 | completed | 25091.6 | 25204.5 | 112.9 |
| 6052 | Up in Flames | 12 | completed | 25245.5 | 25322.7 | 77.2 |
| 5924 | A Shocking Solution | 12 | completed | 25323.4 | 25497.9 | 174.4 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5859 Seizing Control | the objective didn't advance in three tries | {:mixed, [], [25986, 25988, 28883, 50920]}; objective text: "Collect $m(vitem=22) from Eldan Constructs"; progress 4/5 after 3 attempts (0 s last) |  |
| event_not_started | 1 |  | a public event didn't start on arrival | public event 163 (The Iron Sentry (Levian Bay, Greyshore)) didn't start on arrival: its units alive within the radius [25992] (of [25992]); events in the zone %{} |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| no_spawn | 4 | 9874  | a creature the quest needs has no spawn in the world data | no spawn of [68961, 69012, 69029, 69030] ("Transport to Fragment Zero", "Transport to Fragment Zero", "Transport to Fragment Zero") in world 3180 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 9874 Expedition: Lost in the Ring | the objective didn't advance in three tries | activate [68961, 69012, 69029, 69030]; objective text: "Use the transport ship"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 11
- activations: 416
- amps_taken: 12
- attackers_cleared: 85
- bags_equipped: 1
- bags_full: 91
- cast_refused_0xA6: 2
- cast_refused_0xF: 155
- casts: 5714
- client_packets_received: 562560
- combat_log_entries: 27481
- creatures_avoided: 8
- csi_answered: 72
- deaths: 27
- doors: 40
- equipped_upgrades: 28
- events_not_started: 1
- fight_notes: 16
- fight_seconds: 6909
- fight_secs_died: 309
- fight_secs_goal: 0
- fight_secs_killed: 6600
- fights_died: 16
- fights_goal: 2
- fights_killed: 441
- fights_unfinished: 18
- group_quests_skipped: 9
- heals_cast: 19
- holdouts_ended: 9
- holocrypt_wakes: 19
- items_discarded: 314
- items_sold: 68
- junk_deleted: 237
- kills: 441
- loot_granted: 926
- loot_offered: 944
- metres_straight: 132849.48759004692
- metres_walked: 132820.47753522676
- objective_attempts: 338
- path_missions_tried: 3
- position_resyncs: 5
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 12
- quests_completed: 178
- repairs: 5
- rest_heals: 18
- retreats: 7
- server_warnings_by_tag: {'Ability': 1, 'Challenge': 1, 'MoveCheck': 1, 'Quest': 1, 'Terrain': 1, 'ZoneChange': 25, 'ZoneMap': 1, 'untagged': 1}
- spell_cast_notes: 8
- spells_started: 36709
- taxi_flights: 4
- taxi_gate_other_world: 3
- taxi_no_margin: 6
- taxi_no_no_node_near_target: 300
- taxi_no_no_unlocked_nodes: 96
- taxi_no_no_vendor_in_reach: 343
- taxi_notes: 80
- taxi_s: 806
- teleports: 75
- time_combat_s: 7219
- time_dialog_s: 133
- time_housekeeping_s: 78
- time_loot_s: 369
- time_overhead_s: 389
- time_pump_s: 25120
- time_recover_s: 1308
- time_side_s: 58
- time_stuck_s: 18
- time_travel_s: 14796
- time_using_s: 1148
- training_room_entries: 1
- travel_calls: 752
- turn_in_room_made: 0
- units_credited: 426
- units_missed: 5
- vacuums: 437
- xp_kill: 34565
- xp_kill_events: 468
- xp_other: 122
- xp_quest: 65206
- xp_rest_bonus: 0
- zone_changes: 395
