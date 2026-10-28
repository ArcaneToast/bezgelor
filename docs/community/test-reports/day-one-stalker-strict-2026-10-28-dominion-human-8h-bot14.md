# Day one: stalker (Dominion), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `addfa88b` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 20695.4 s (budget 28800 s) |
| Quests | 181 completed of 184 attempted |
| Deaths | 8 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=stalker DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.6 |
| 4 | 594.2 |
| 5 | 2012.7 |
| 6 | 3470.4 |
| 7 | 4633.3 |
| 8 | 5928.2 |
| 9 | 7629.5 |
| 10 | 9843.9 |
| 11 | 11207.0 |
| 12 | 13386.9 |
| 13 | 15542.5 |
| 14 | 18305.6 |
| 15 | 20694.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10089 | The Exploration Society | 3 | completed | 11.8 | 12.4 | 0.6 |
| 10087 | The Dominion Legions | 3 | completed | 13.2 | 13.8 | 0.6 |
| 10090 | The Settlement Authority | 3 | completed | 14.5 | 15.4 | 1.0 |
| 10088 | The Royal Collegium | 3 | completed | 16.1 | 16.9 | 0.8 |
| 6780 | Lighting the Way | 3 | completed | 18.9 | 164.0 | 145.1 |
| 5856 | Find Artemis Zin | 3 | completed | 164.6 | 306.0 | 141.5 |
| 5857 | Eldan Insecurity | 3 | completed | 306.6 | 453.1 | 146.5 |
| 5867 | Rerouting Power | 3 | completed | 453.7 | 594.2 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 594.9 | 652.0 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 652.6 | 654.0 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 655.2 | 686.0 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 712.2 | 737.2 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 773.3 | 773.9 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 821.4 | 822.0 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 839.5 | 942.4 | 102.9 |
| 8967 | The Wealthy Bones | 3 | completed | 943.7 | 944.3 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 945.4 | 1234.1 | 288.6 |
| 5860 | Automated Repairs | 4 | completed | 1234.8 | 1385.7 | 150.9 |
| 5959 | The Key to Power | 4 | completed | 1386.3 | 1727.5 | 341.2 |
| 5861 | Unlocking Knowledge | 4 | completed | 1728.3 | 1729.7 | 1.3 |
| 8826 | The Elder Cube | 4 | completed | 1730.2 | 1731.9 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1733.0 | 2012.6 | 279.6 |
| 5865 | Lost in the Fog | 5 | completed | 2014.0 | 2298.4 | 284.5 |
| 5864 | Unwelcome Guests | 5 | completed | 2322.0 | 2468.2 | 146.2 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2485.5 | 2486.1 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 2523.8 | 3121.3 | 597.5 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3144.4 | 3296.2 | 151.8 |
| 6602 | First Impressions | 6 | completed | 3304.3 | 3323.5 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3324.1 | 3821.6 | 497.5 |
| 6607 | Heightened Security | 6 | completed | 3338.8 | 3464.7 | 125.9 |
| 6608 | Building Up the Mission | 6 | completed | 3476.5 | 3752.5 | 276.0 |
| 6609 | Mysteries from the Lake | 6 | completed | 3765.1 | 3811.4 | 46.3 |
| 6604 | Vigilance | 6 | completed | 3826.9 | 3915.2 | 88.3 |
| 6605 | Against All Odds | 6 | completed | 3915.8 | 4026.0 | 110.2 |
| 6606 | Recognition of Faith | 6 | completed | 4040.8 | 4151.0 | 110.2 |
| 9874 | Expedition: Lost in the Ring | 6 | accepted | 4170.4 |  |  |
| 9453 | Venture into Deradune! | 6 | completed | 4191.4 | 4320.2 | 128.8 |
| 3165 | Bloodrush | 6 | completed | 4320.8 | 4498.1 | 177.3 |
| 3167 | Scent of Blood | 6 | completed | 4520.3 | 4633.3 | 113.0 |
| 3170 | Blood for Blood | 6 | completed | 4634.1 | 4669.1 | 35.1 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4695.7 | 4753.8 | 58.1 |
| 3395 | A Skull Without a Home | 6 | completed | 4757.8 | 4765.8 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 4766.4 | 4771.5 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 4778.7 | 4786.6 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 4802.1 | 4827.2 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4846.1 | 4848.7 | 2.6 |
| 10037 | Support Training: Tanking | 6 | completed | 4852.4 | 5062.7 | 210.3 |
| 3295 | Survival of the Fittest | 6 | completed | 5088.2 | 5120.0 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 5150.2 | 5153.1 | 2.9 |
| 3177 | Garr Wrestler | 6 | completed | 5171.4 | 5301.6 | 130.3 |
| 6785 | Boon of Hydris | 6 | completed | 5592.9 | 5614.8 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 5616.1 | 5767.9 | 151.9 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 5787.2 | 5848.1 | 61.0 |
| 6779 | No Refunds | 7 | completed | 5851.5 | 5865.8 | 14.4 |
| 6601 | Veggie Launcher | 7 | completed | 5866.5 | 5911.8 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 5962.6 | 5974.9 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 5975.5 | 6317.3 | 341.8 |
| 6592 | Mouths To Feed  | 7 | completed | 6074.9 | 6198.7 | 123.8 |
| 6593 | Spirits To Tend | 7 | completed | 6204.9 | 6258.1 | 53.2 |
| 6594 | Hearts To Grow | 7 | completed | 6276.5 | 6309.1 | 32.6 |
| 6588 | Fair Trade | 7 | completed | 6318.1 | 6491.0 | 172.9 |
| 6589 | Treacherous Territory | 7 | completed | 6546.9 | 6548.8 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6549.5 | 6648.3 | 98.8 |
| 6591 | The Face of Justice | 7 | completed | 6649.0 | 6660.2 | 11.2 |
| 6600 | The Weight of Victory | 7 | completed | 6684.1 | 6684.7 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 6685.9 | 6761.6 | 75.6 |
| 3297 | Eaten! | 7 | completed | 6767.7 | 6842.0 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 6867.6 | 6910.0 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 6910.7 | 7164.4 | 253.8 |
| 3304 | Tamolo's Necromojo | 7 | completed | 7165.1 | 7269.5 | 104.5 |
| 5799 | The Staff and the Shaman | 7 | completed | 7270.3 | 7313.1 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 7357.5 | 7431.5 | 74.0 |
| 6485 | Unstable Accelerite | 7 | completed | 7432.9 | 7503.4 | 70.5 |
| 6334 | Surface-to-Air | 7 | completed | 7563.0 | 7615.6 | 52.6 |
| 3369 | Clanlord Makaza | 8 | completed | 7637.1 | 7655.3 | 18.2 |
| 5943 | Scout Jagged Rock | 8 | completed | 7655.9 | 7719.3 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 7719.9 | 7904.0 | 184.1 |
| 5607 | Capture the Mercenary | 8 | completed | 7904.7 | 7985.9 | 81.2 |
| 5608 | What's Mine is Mine | 8 | completed | 8012.0 | 8104.0 | 92.0 |
| 3163 | A Captive Audience | 8 | completed | 8130.0 | 8135.1 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 8135.8 | 8147.0 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 8158.2 | 8169.1 | 10.9 |
| 3160 | Cornered Prey | 8 | completed | 8169.8 | 8258.4 | 88.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 8285.4 | 8292.9 | 7.5 |
| 6599 | Shrine of the Masters | 8 | completed | 8331.3 | 8331.9 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 8361.9 | 8590.5 | 228.6 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 8592.1 | 8665.0 | 72.9 |
| 6581 | Better Than This | 8 | completed | 8667.1 | 8744.3 | 77.2 |
| 6584 | Tracking Mistclaw | 8 | completed | 8761.3 | 8824.5 | 63.1 |
| 6575 | A Healing Hand | 8 | completed | 8825.9 | 8948.0 | 122.1 |
| 6577 | Unfortunate Force | 8 | accepted | 8948.7 |  |  |
| 6576 | The Storm's Power | 8 | completed | 8949.4 | 9138.1 | 188.8 |
| 6580 | More than Clay Jars | 8 | completed | 9140.3 | 9254.8 | 114.5 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 9257.0 | 9393.5 | 136.5 |
| 6598 | A Bad Snog | 9 | completed | 9394.7 | 9856.7 | 461.9 |
| 6887 | Out For Lunch | 9 | completed | 9868.9 | 9919.8 | 50.9 |
| 6888 | Kill Them All... for Science | 9 | completed | 9929.9 | 10311.4 | 381.5 |
| 6891 | Bug Zapper | 9 | completed | 10312.1 | 10332.2 | 20.1 |
| 6892 | Pincer Business | 9 | completed | 10333.0 | 10356.3 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 10357.0 | 10458.3 | 101.3 |
| 6597 | Raving Ravenok | 9 | completed | 10471.5 | 10616.3 | 144.8 |
| 6890 | Lost In The Woods | 9 | completed | 10644.0 | 10722.4 | 78.4 |
| 6893 | Egg-Septional Coordination | 9 | completed | 10752.9 | 10822.7 | 69.8 |
| 7016 |  | 9 | completed | 10823.9 | 10860.6 | 36.7 |
| 5625 | Small Modifications | 9 | completed | 10861.9 | 11032.7 | 170.8 |
| 5626 | The Carnivorizor | 9 | completed | 11033.3 | 11089.5 | 56.2 |
| 5627 | Rogue Razortails | 9 | completed | 11090.3 | 11125.0 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 11125.7 | 11206.8 | 81.1 |
| 5692 | Terminite Containment | 9 | completed | 11253.3 | 11281.6 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 11282.2 | 11576.4 | 294.2 |
| 5758 | Mitey Infestation | 9 | completed | 11577.8 | 11778.0 | 200.2 |
| 5752 | Breaking Eggs | 9 | completed | 11780.6 | 11857.7 | 77.1 |
| 5751 | Venom Sacs | 9 | completed | 11858.3 | 12071.3 | 213.0 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 12086.4 | 12142.2 | 55.8 |
| 5693 | Into the Lab Below | 9 | completed | 12167.9 | 12221.5 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 12222.3 | 12390.0 | 167.7 |
| 5694 | Fragments of the Past | 9 | completed | 12416.7 | 12490.3 | 73.6 |
| 5695 | Powering the Fail-Safe | 9 | completed | 12491.0 | 12584.9 | 93.8 |
| 5696 | Terminated! | 9 | completed | 12585.6 | 12657.0 | 71.3 |
| 3507 | Chua Troubles | 9 | completed | 12658.4 | 12721.8 | 63.3 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 12733.0 | 12733.6 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 12775.9 | 12778.0 | 2.1 |
| 5510 | Diplomatic Preparations | 10 | completed | 12778.7 | 13084.1 | 305.4 |
| 5511 | Hostile Negotiations | 10 | completed | 13084.7 | 13159.5 | 74.8 |
| 5512 | Rescue the Emissaries | 10 | completed | 13160.3 | 13179.8 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 13180.4 | 13396.4 | 216.0 |
| 5519 | Picking up the Pieces  | 10 | completed | 13397.1 | 13522.9 | 125.8 |
| 5513 | Challenge the Strongest | 10 | completed | 13541.8 | 13723.0 | 181.2 |
| 5514 | Innovative Methods | 10 | completed | 13724.5 | 13891.7 | 167.2 |
| 5515 | Secrets of the Falkrin | 10 | completed | 13892.9 | 13981.4 | 88.6 |
| 5632 | Cause and Defect | 10 | completed | 14011.2 | 14170.2 | 159.1 |
| 5688 | Zamm in a Jam | 10 | completed | 14194.5 | 14420.2 | 225.7 |
| 6914 | Security Protocol | 10 | completed | 14462.8 | 14562.5 | 99.7 |
| 6910 | The Datacube Tells All | 10 | completed | 14564.3 | 14715.8 | 151.5 |
| 6911 | Creepy Origins | 10 | completed | 14716.6 | 14801.4 | 84.8 |
| 6912 | Lost in Translation | 10 | completed | 14802.3 | 14937.5 | 135.2 |
| 6913 | Seeing is Believing | 10 | completed | 14938.2 | 15150.0 | 211.9 |
| 6916 | Ultrasonic Barriers | 10 | completed | 15155.9 | 15263.5 | 107.6 |
| 6915 | Antiquities Below the Soil | 10 | completed | 15265.8 | 15445.4 | 179.6 |
| 6917 | Power It Up | 10 | completed | 15446.3 | 15542.4 | 96.1 |
| 6918 | Unnatural Selection | 10 | completed | 15600.9 | 15958.5 | 357.6 |
| 6885 | Language of the Gods | 11 | completed | 16005.3 | 16181.5 | 176.2 |
| 6878 | Deciphering the Unknown | 11 | completed | 16194.5 | 16307.8 | 113.3 |
| 6879 | Blackout | 11 | completed | 16308.4 | 16401.8 | 93.3 |
| 6884 | Keep Them Separated | 11 | completed | 16402.4 | 16620.5 | 218.0 |
| 6880 | Fade from Black | 11 | completed | 16633.4 | 16705.7 | 72.2 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 16706.3 | 16812.2 | 105.9 |
| 6882 | Blinding Light | 11 | completed | 16813.1 | 16900.8 | 87.6 |
| 6883 | Shimmer of Hope | 11 | completed | 16901.5 | 16902.1 | 0.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 16926.7 | 16993.5 | 66.8 |
| 7047 | Mine Control | 11 | completed | 17012.7 | 17051.1 | 38.4 |
| 5521 | Primal Air Energies | 11 | completed | 17052.4 | 17165.2 | 112.7 |
| 5520 | Demoralize Them | 11 | completed | 17166.5 | 17348.3 | 181.7 |
| 3509 | An Aurin Infestation | 11 | completed | 17401.5 | 17458.2 | 56.8 |
| 5633 | Into the Wild | 11 | completed | 17458.9 | 17520.7 | 61.8 |
| 5634 | Wildwood Terraformer | 11 | completed | 17521.4 | 17853.6 | 332.2 |
| 5650 | The Guardian of the Grove | 11 | completed | 17882.6 | 17929.7 | 47.1 |
| 3645 |  | 11 | accepted | 17985.3 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 17997.6 | 18104.8 | 107.2 |
| 5881 | Conservation Efforts | 12 | completed | 18106.9 | 18229.0 | 122.1 |
| 5911 | Lost Mammodin | 12 | completed | 18229.8 | 18305.6 | 75.8 |
| 5914 | Delivering the Bad News | 12 | completed | 18306.5 | 18422.6 | 116.0 |
| 5915 | Poacher Hunt | 12 | completed | 18423.3 | 18426.4 | 3.1 |
| 5921 | Hunters Become Hunted | 12 | completed | 18427.2 | 18616.3 | 189.1 |
| 5922 | What Must Be Done | 12 | completed | 18617.1 | 18625.8 | 8.8 |
| 6037 | Firewalker SOS | 12 | completed | 18664.1 | 18697.7 | 33.6 |
| 6045 | Hunting the Mercenary | 12 | completed | 18698.4 | 18806.9 | 108.5 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 18807.7 | 18897.5 | 89.9 |
| 6047 | The Root of Treachery | 12 | completed | 18923.3 | 19022.0 | 98.7 |
| 6052 | Up in Flames | 12 | completed | 19063.0 | 19112.5 | 49.5 |
| 6656 | Baiting the Giant | 12 | completed | 19134.4 | 19189.8 | 55.4 |
| 6648 | A Vigilant Defense | 12 | completed | 19217.1 | 19241.9 | 24.8 |
| 6649 | Into the Woods | 12 | completed | 19242.6 | 19330.0 | 87.4 |
| 6650 | Scientific Method | 12 | completed | 19330.7 | 19555.3 | 224.7 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 19579.6 | 19660.3 | 80.7 |
| 6814 | Delayed Delivery | 12 | completed | 19661.1 | 19662.3 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 19663.5 | 19806.5 | 143.0 |
| 6652 | Planned Fallout | 12 | completed | 19807.2 | 19937.6 | 130.4 |
| 6806 | Quarantine Enforcement | 12 | completed | 19938.4 | 20112.9 | 174.5 |
| 6653 | The Antidote | 12 | completed | 20113.6 | 20260.7 | 147.0 |
| 6737 | An Act of Aggression | 12 | completed | 20302.2 | 20410.2 | 108.0 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 20411.0 | 20426.2 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 20426.9 | 20507.4 | 80.5 |
| 6615 | Ravenok Menace | 12 | completed | 20508.1 | 20694.8 | 186.7 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 4 | 9874  | a creature the quest needs has no spawn in the world data | no spawn of [68961, 69012, 69029, 69030] ("Transport to Fragment Zero", "Transport to Fragment Zero", "Transport to Fragment Zero") in world 3180 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 9874 Expedition: Lost in the Ring | the objective didn't advance in three tries | activate [68961, 69012, 69029, 69030]; objective text: "Use the transport ship"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |

## Counters

- action_set_updates: 10
- activations: 412
- amps_taken: 12
- attackers_cleared: 105
- bags_equipped: 2
- bags_full: 73
- cast_refused_0x35: 368
- cast_refused_0xB6: 200
- cast_refused_0xD: 39
- casts: 4974
- client_packets_received: 543880
- combat_log_entries: 31572
- csi_answered: 69
- deaths: 8
- doors: 39
- equipped_upgrades: 24
- events_not_started: 1
- fight_notes: 10
- fight_seconds: 3268
- fight_secs_died: 16
- fight_secs_futile: 40
- fight_secs_goal: 14
- fight_secs_killed: 3018
- fight_secs_timeout: 180
- fights_died: 3
- fights_futile: 4
- fights_goal: 3
- fights_killed: 488
- fights_timeout: 3
- fights_unfinished: 13
- group_quests_skipped: 9
- holdouts_ended: 5
- holocrypt_wakes: 5
- items_discarded: 333
- items_sold: 78
- junk_deleted: 263
- kills: 488
- loot_granted: 1030
- loot_offered: 1030
- metres_straight: 132263.98668545563
- metres_walked: 132263.98668543453
- objective_attempts: 322
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 3
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 12
- quests_completed: 181
- repairs: 3
- retreats: 3
- server_warnings_by_tag: {'Terrain': 1, 'ZoneChange': 25, 'ZoneMap': 1, 'untagged': 1}
- spell_cast_notes: 8
- spells_started: 34968
- taxi_flights: 3
- taxi_gate_other_world: 3
- taxi_no_margin: 8
- taxi_no_no_node_near_target: 319
- taxi_no_no_unlocked_nodes: 98
- taxi_no_no_vendor_in_reach: 344
- taxi_notes: 80
- taxi_s: 414
- teleports: 61
- time_combat_s: 3558
- time_dialog_s: 136
- time_housekeeping_s: 82
- time_loot_s: 409
- time_overhead_s: 462
- time_pump_s: 20347
- time_recover_s: 477
- time_side_s: 138
- time_stuck_s: 37
- time_travel_s: 14303
- time_using_s: 1129
- training_room_entries: 1
- travel_calls: 775
- turn_in_room_made: 0
- units_credited: 423
- units_missed: 6
- vacuums: 474
- xp_kill: 34796
- xp_kill_events: 503
- xp_other: 502
- xp_quest: 64536
- xp_rest_bonus: 0
- zone_changes: 381
