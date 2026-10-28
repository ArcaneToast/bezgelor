# Day one: medic (Dominion), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `addfa88b` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 19307.8 s (budget 28800 s) |
| Quests | 182 completed of 185 attempted |
| Deaths | 2 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=medic DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.8 |
| 4 | 541.7 |
| 5 | 1722.3 |
| 6 | 2892.0 |
| 7 | 4054.9 |
| 8 | 5409.0 |
| 9 | 6838.8 |
| 10 | 8863.3 |
| 11 | 10274.4 |
| 12 | 12339.6 |
| 13 | 14447.5 |
| 14 | 16958.2 |
| 15 | 19307.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10089 | The Exploration Society | 3 | completed | 13.7 | 14.2 | 0.6 |
| 10087 | The Dominion Legions | 3 | completed | 15.0 | 15.6 | 0.6 |
| 10090 | The Settlement Authority | 3 | completed | 16.4 | 16.9 | 0.6 |
| 10088 | The Royal Collegium | 3 | completed | 17.6 | 18.7 | 1.1 |
| 6780 | Lighting the Way | 3 | completed | 20.7 | 161.0 | 140.3 |
| 5856 | Find Artemis Zin | 3 | completed | 161.5 | 295.8 | 134.2 |
| 5857 | Eldan Insecurity | 3 | completed | 296.3 | 400.6 | 104.3 |
| 5867 | Rerouting Power | 3 | completed | 401.1 | 541.7 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 542.4 | 599.5 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 600.2 | 601.6 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 602.8 | 633.6 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 659.7 | 684.7 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 720.8 | 721.4 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 769.0 | 769.6 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 787.1 | 890.0 | 102.9 |
| 8967 | The Wealthy Bones | 3 | completed | 891.3 | 891.9 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 893.0 | 1117.5 | 224.5 |
| 5860 | Automated Repairs | 4 | completed | 1118.2 | 1269.0 | 150.8 |
| 5959 | The Key to Power | 4 | completed | 1269.5 | 1546.8 | 277.3 |
| 5861 | Unlocking Knowledge | 4 | completed | 1547.7 | 1548.5 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1549.0 | 1550.7 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1551.8 | 1722.2 | 170.4 |
| 5865 | Lost in the Fog | 5 | completed | 1723.5 | 1911.6 | 188.1 |
| 5864 | Unwelcome Guests | 5 | completed | 1935.0 | 2052.4 | 117.4 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2069.8 | 2070.4 | 0.6 |
| 5866 | A Daring Escape | 5 | completed | 2108.1 | 2551.8 | 443.7 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2574.6 | 2729.6 | 155.0 |
| 6602 | First Impressions | 6 | completed | 2737.6 | 2756.9 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 2757.5 | 3234.6 | 477.1 |
| 6607 | Heightened Security | 6 | completed | 2772.1 | 2886.3 | 114.2 |
| 6608 | Building Up the Mission | 6 | completed | 2898.4 | 3165.5 | 267.1 |
| 6609 | Mysteries from the Lake | 6 | completed | 3178.1 | 3224.3 | 46.2 |
| 6604 | Vigilance | 6 | completed | 3239.7 | 3328.0 | 88.3 |
| 6605 | Against All Odds | 6 | completed | 3328.6 | 3438.7 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 3453.4 | 3563.7 | 110.3 |
| 9874 | Expedition: Lost in the Ring | 6 | accepted | 3583.1 |  |  |
| 9453 | Venture into Deradune! | 6 | completed | 3604.2 | 3733.1 | 128.8 |
| 3165 | Bloodrush | 6 | completed | 3733.7 | 3917.8 | 184.1 |
| 3167 | Scent of Blood | 6 | completed | 3940.0 | 4054.9 | 114.9 |
| 3170 | Blood for Blood | 6 | completed | 4055.7 | 4089.4 | 33.7 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4115.9 | 4174.0 | 58.1 |
| 3395 | A Skull Without a Home | 6 | completed | 4178.1 | 4186.1 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 4186.7 | 4191.8 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 4199.0 | 4206.9 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 4222.5 | 4247.6 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4266.5 | 4269.1 | 2.6 |
| 10073 | Support Training: Healing | 6 | completed | 4272.8 | 4296.2 | 23.4 |
| 3295 | Survival of the Fittest | 6 | completed | 4321.7 | 4353.4 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 4383.6 | 4386.5 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 4404.8 | 4512.4 | 107.7 |
| 6785 | Boon of Hydris | 6 | completed | 4803.5 | 4825.3 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 4826.6 | 4978.4 | 151.8 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 4997.5 | 5058.4 | 60.8 |
| 6779 | No Refunds | 7 | completed | 5061.7 | 5076.0 | 14.4 |
| 6601 | Veggie Launcher | 7 | completed | 5076.8 | 5122.1 | 45.4 |
| 6807 | Before the Storm | 7 | completed | 5172.9 | 5185.2 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 5185.8 | 5572.4 | 386.6 |
| 6592 | Mouths To Feed  | 7 | completed | 5285.1 | 5453.9 | 168.8 |
| 6593 | Spirits To Tend | 7 | completed | 5460.1 | 5513.2 | 53.1 |
| 6594 | Hearts To Grow | 7 | completed | 5531.6 | 5564.2 | 32.6 |
| 6588 | Fair Trade | 7 | completed | 5573.2 | 5746.3 | 173.1 |
| 6589 | Treacherous Territory | 7 | completed | 5802.2 | 5804.2 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 5804.9 | 5903.9 | 99.0 |
| 6591 | The Face of Justice | 7 | completed | 5904.5 | 5911.5 | 7.0 |
| 6600 | The Weight of Victory | 7 | completed | 5935.5 | 5936.2 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 5937.4 | 6001.7 | 64.3 |
| 3297 | Eaten! | 7 | completed | 6007.9 | 6082.2 | 74.3 |
| 3316 | Blasphemous Moodies | 7 | completed | 6107.8 | 6150.2 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 6150.9 | 6319.8 | 168.8 |
| 3304 | Tamolo's Necromojo | 7 | completed | 6320.4 | 6420.3 | 99.9 |
| 5799 | The Staff and the Shaman | 7 | completed | 6421.1 | 6463.9 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 6508.4 | 6578.6 | 70.2 |
| 6485 | Unstable Accelerite | 7 | completed | 6642.3 | 6712.7 | 70.4 |
| 6334 | Surface-to-Air | 7 | completed | 6772.3 | 6824.9 | 52.6 |
| 3369 | Clanlord Makaza | 8 | completed | 6846.4 | 6864.5 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 6865.2 | 6928.5 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 6929.1 | 7073.6 | 144.5 |
| 5607 | Capture the Mercenary | 8 | completed | 7074.3 | 7135.4 | 61.2 |
| 5608 | What's Mine is Mine | 8 | completed | 7161.5 | 7234.2 | 72.8 |
| 3163 | A Captive Audience | 8 | completed | 7260.3 | 7265.4 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 7266.0 | 7277.3 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 7288.5 | 7295.0 | 6.5 |
| 3160 | Cornered Prey | 8 | completed | 7295.6 | 7387.7 | 92.2 |
| 5501 | Dark Moodie Magic | 8 | completed | 7414.7 | 7422.1 | 7.5 |
| 6599 | Shrine of the Masters | 8 | completed | 7460.5 | 7461.1 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 7491.1 | 7663.9 | 172.8 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 7665.5 | 7738.4 | 73.0 |
| 6581 | Better Than This | 8 | completed | 7740.5 | 7817.9 | 77.4 |
| 6584 | Tracking Mistclaw | 8 | completed | 7835.0 | 7892.7 | 57.7 |
| 6575 | A Healing Hand | 8 | completed | 7894.1 | 8016.1 | 122.0 |
| 6577 | Unfortunate Force | 8 | accepted | 8016.7 |  |  |
| 6576 | The Storm's Power | 8 | completed | 8017.5 | 8206.4 | 188.9 |
| 6580 | More than Clay Jars | 8 | completed | 8208.6 | 8323.2 | 114.6 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 8325.4 | 8457.3 | 131.9 |
| 6598 | A Bad Snog | 9 | completed | 8458.6 | 8879.1 | 420.5 |
| 6887 | Out For Lunch | 9 | completed | 8890.8 | 8941.7 | 50.9 |
| 6888 | Kill Them All... for Science | 9 | completed | 8951.8 | 9302.3 | 350.6 |
| 6891 | Bug Zapper | 9 | completed | 9303.0 | 9323.1 | 20.1 |
| 6892 | Pincer Business | 9 | completed | 9323.8 | 9347.1 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 9347.7 | 9448.9 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 9462.1 | 9581.0 | 118.9 |
| 6890 | Lost In The Woods | 9 | completed | 9608.7 | 9687.0 | 78.4 |
| 6893 | Egg-Septional Coordination | 9 | completed | 9717.5 | 9787.3 | 69.7 |
| 7016 |  | 9 | completed | 9788.5 | 9825.2 | 36.7 |
| 5625 | Small Modifications | 9 | completed | 9826.5 | 10112.6 | 286.1 |
| 5626 | The Carnivorizor | 9 | completed | 10113.2 | 10165.0 | 51.8 |
| 5627 | Rogue Razortails | 9 | completed | 10165.8 | 10200.5 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 10201.1 | 10274.3 | 73.1 |
| 5692 | Terminite Containment | 9 | completed | 10320.7 | 10349.0 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 10349.7 | 10635.7 | 286.0 |
| 5758 | Mitey Infestation | 9 | completed | 10637.1 | 10823.3 | 186.2 |
| 5752 | Breaking Eggs | 9 | completed | 10825.8 | 10903.0 | 77.2 |
| 5751 | Venom Sacs | 9 | completed | 10903.7 | 11083.9 | 180.2 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 11098.8 | 11154.7 | 56.0 |
| 5693 | Into the Lab Below | 9 | completed | 11180.5 | 11234.2 | 53.7 |
| 5698 | Terminite Tissue Trial | 9 | completed | 11235.0 | 11376.3 | 141.3 |
| 5694 | Fragments of the Past | 9 | completed | 11402.8 | 11475.6 | 72.8 |
| 5695 | Powering the Fail-Safe | 9 | completed | 11476.3 | 11575.0 | 98.7 |
| 5696 | Terminated! | 9 | completed | 11575.6 | 11646.5 | 70.9 |
| 3507 | Chua Troubles | 9 | completed | 11648.0 | 11711.3 | 63.3 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 11722.4 | 11723.0 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 11765.4 | 11767.6 | 2.1 |
| 5510 | Diplomatic Preparations | 10 | completed | 11768.2 | 12056.9 | 288.7 |
| 5511 | Hostile Negotiations | 10 | completed | 12057.6 | 12132.3 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 12133.1 | 12152.6 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 12153.2 | 12369.0 | 215.8 |
| 5519 | Picking up the Pieces  | 10 | completed | 12369.8 | 12482.7 | 112.9 |
| 5513 | Challenge the Strongest | 10 | completed | 12501.8 | 12667.7 | 165.9 |
| 5514 | Innovative Methods | 10 | completed | 12669.3 | 12826.3 | 157.0 |
| 5515 | Secrets of the Falkrin | 10 | completed | 12827.5 | 12909.0 | 81.6 |
| 5632 | Cause and Defect | 10 | completed | 12938.8 | 13095.4 | 156.6 |
| 5688 | Zamm in a Jam | 10 | completed | 13119.7 | 13308.2 | 188.5 |
| 6914 | Security Protocol | 10 | completed | 13350.7 | 13488.1 | 137.4 |
| 6910 | The Datacube Tells All | 10 | completed | 13489.6 | 13641.6 | 152.0 |
| 6911 | Creepy Origins | 10 | completed | 13642.3 | 13726.7 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 13727.4 | 13859.7 | 132.3 |
| 6913 | Seeing is Believing | 10 | completed | 13860.3 | 14063.1 | 202.8 |
| 6916 | Ultrasonic Barriers | 10 | completed | 14068.9 | 14159.9 | 91.0 |
| 6915 | Antiquities Below the Soil | 10 | completed | 14162.1 | 14350.4 | 188.3 |
| 6917 | Power It Up | 10 | completed | 14351.5 | 14447.5 | 96.0 |
| 6918 | Unnatural Selection | 10 | completed | 14506.1 | 14869.5 | 363.5 |
| 6885 | Language of the Gods | 11 | completed | 14916.5 | 15101.1 | 184.6 |
| 6878 | Deciphering the Unknown | 11 | completed | 15114.0 | 15227.6 | 113.7 |
| 6879 | Blackout | 11 | completed | 15228.3 | 15316.6 | 88.2 |
| 6884 | Keep Them Separated | 11 | completed | 15317.3 | 15483.9 | 166.6 |
| 6880 | Fade from Black | 11 | completed | 15496.9 | 15565.4 | 68.4 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 15566.1 | 15660.2 | 94.1 |
| 6882 | Blinding Light | 11 | completed | 15660.9 | 15743.5 | 82.6 |
| 6883 | Shimmer of Hope | 11 | completed | 15744.2 | 15744.8 | 0.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 15769.1 | 15824.9 | 55.8 |
| 7047 | Mine Control | 11 | completed | 15844.0 | 15878.3 | 34.4 |
| 5521 | Primal Air Energies | 11 | completed | 15879.6 | 15991.0 | 111.4 |
| 5520 | Demoralize Them | 11 | completed | 15992.4 | 16164.4 | 172.1 |
| 3509 | An Aurin Infestation | 11 | completed | 16217.5 | 16251.1 | 33.6 |
| 5633 | Into the Wild | 11 | completed | 16251.7 | 16318.8 | 67.1 |
| 5634 | Wildwood Terraformer | 11 | completed | 16319.5 | 16514.3 | 194.8 |
| 5650 | The Guardian of the Grove | 11 | completed | 16543.2 | 16583.3 | 40.2 |
| 3645 |  | 11 | accepted | 16639.1 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 16651.4 | 16754.4 | 103.0 |
| 5881 | Conservation Efforts | 12 | completed | 16756.6 | 16884.4 | 127.8 |
| 5911 | Lost Mammodin | 12 | completed | 16885.2 | 16958.2 | 72.9 |
| 5914 | Delivering the Bad News | 12 | completed | 16959.2 | 17075.4 | 116.2 |
| 5915 | Poacher Hunt | 12 | completed | 17076.2 | 17079.1 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 17079.9 | 17244.0 | 164.1 |
| 5922 | What Must Be Done | 12 | completed | 17244.7 | 17249.6 | 4.9 |
| 6037 | Firewalker SOS | 12 | completed | 17287.8 | 17321.2 | 33.4 |
| 6045 | Hunting the Mercenary | 12 | completed | 17321.9 | 17430.3 | 108.4 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 17431.0 | 17506.6 | 75.6 |
| 6047 | The Root of Treachery | 12 | completed | 17532.4 | 17636.0 | 103.6 |
| 6052 | Up in Flames | 12 | completed | 17677.1 | 17734.8 | 57.7 |
| 6656 | Baiting the Giant | 12 | completed | 17757.0 | 17804.5 | 47.5 |
| 6648 | A Vigilant Defense | 12 | completed | 17832.5 | 17855.4 | 22.9 |
| 6649 | Into the Woods | 12 | completed | 17856.2 | 17936.1 | 79.9 |
| 6650 | Scientific Method | 12 | completed | 17936.8 | 18221.9 | 285.1 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 18246.3 | 18323.8 | 77.5 |
| 6814 | Delayed Delivery | 12 | completed | 18324.6 | 18325.8 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 18327.0 | 18404.6 | 77.5 |
| 6652 | Planned Fallout | 12 | completed | 18405.4 | 18524.4 | 119.1 |
| 6806 | Quarantine Enforcement | 12 | completed | 18526.0 | 18664.9 | 138.9 |
| 6653 | The Antidote | 12 | completed | 18665.6 | 18813.4 | 147.8 |
| 6737 | An Act of Aggression | 12 | completed | 18855.0 | 18936.9 | 82.0 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 18937.6 | 18952.8 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 18953.5 | 19034.0 | 80.6 |
| 6615 | Ravenok Menace | 12 | completed | 19034.8 | 19191.1 | 156.3 |
| 6613 | Locating the Crash Site | 12 | completed | 19191.9 | 19307.4 | 115.5 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 4 | 9874  | a creature the quest needs has no spawn in the world data | no spawn of [68961, 69012, 69029, 69030] ("Transport to Fragment Zero", "Transport to Fragment Zero", "Transport to Fragment Zero") in world 3180 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 9874 Expedition: Lost in the Ring | the objective didn't advance in three tries | activate [68961, 69012, 69029, 69030]; objective text: "Use the transport ship"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |

## Counters

- action_set_updates: 11
- activations: 410
- amps_taken: 12
- attackers_cleared: 96
- bags_equipped: 2
- bags_full: 78
- cast_refused_0x33: 441
- cast_refused_0xA6: 1
- cast_refused_0xD: 417
- casts: 2733
- client_packets_received: 462454
- combat_log_entries: 20985
- csi_answered: 69
- deaths: 2
- doors: 34
- equipped_upgrades: 22
- events_not_started: 1
- fight_notes: 1
- fight_seconds: 2161
- fight_secs_died: 8
- fight_secs_goal: 0
- fight_secs_killed: 2153
- fights_died: 1
- fights_goal: 3
- fights_killed: 458
- fights_unfinished: 4
- group_quests_skipped: 9
- heals_cast: 16
- holdouts_ended: 3
- holocrypt_wakes: 2
- items_discarded: 324
- items_sold: 78
- junk_deleted: 251
- kills: 458
- loot_granted: 1031
- loot_offered: 1032
- metres_straight: 133380.5645307671
- metres_walked: 133379.5645307512
- objective_attempts: 325
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 3
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 12
- quests_completed: 182
- repairs: 2
- rest_heals: 3
- retreats: 1
- server_warnings_by_tag: {'Terrain': 1, 'ZoneChange': 24, 'ZoneMap': 2, 'untagged': 1}
- spell_cast_notes: 8
- spells_started: 32564
- taxi_flights: 3
- taxi_gate_other_world: 3
- taxi_no_margin: 6
- taxi_no_no_node_near_target: 322
- taxi_no_no_unlocked_nodes: 93
- taxi_no_no_vendor_in_reach: 351
- taxi_notes: 80
- taxi_s: 414
- teleports: 56
- time_combat_s: 2441
- time_dialog_s: 135
- time_housekeeping_s: 81
- time_loot_s: 383
- time_overhead_s: 457
- time_pump_s: 18971
- time_recover_s: 167
- time_side_s: 126
- time_stuck_s: 18
- time_travel_s: 14425
- time_using_s: 1093
- training_room_entries: 1
- travel_calls: 778
- turn_in_room_made: 0
- units_credited: 427
- units_missed: 5
- vacuums: 464
- xp_kill: 34743
- xp_kill_events: 519
- xp_other: 502
- xp_quest: 64836
- xp_rest_bonus: 0
- zone_changes: 379
