# Day one: engineer (Dominion), strict mode, 2026-10-28

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `addfa88b` |
| Race | human |
| Start | veteran |
| Result | reached_target, level 15 of 15 |
| Runtime | 22535.8 s (budget 28800 s) |
| Quests | 182 completed of 185 attempted |
| Deaths | 8 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=engineer DAY_ONE_MODES=strict DAY_ONE_FACTION=dominion DAY_ONE_RACE=human DAY_ONE_TIME_BUDGET=28800 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.5 |
| 4 | 616.1 |
| 5 | 2231.8 |
| 6 | 3701.8 |
| 7 | 4780.5 |
| 8 | 6218.9 |
| 9 | 7814.5 |
| 10 | 10079.4 |
| 11 | 11692.7 |
| 12 | 14128.5 |
| 13 | 16559.9 |
| 14 | 19832.1 |
| 15 | 22535.2 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 10089 | The Exploration Society | 3 | completed | 9.0 | 9.6 | 0.6 |
| 10087 | The Dominion Legions | 3 | completed | 10.4 | 10.9 | 0.6 |
| 10090 | The Settlement Authority | 3 | completed | 11.6 | 12.2 | 0.6 |
| 10088 | The Royal Collegium | 3 | completed | 12.9 | 13.4 | 0.6 |
| 6780 | Lighting the Way | 3 | completed | 15.2 | 163.0 | 147.8 |
| 5856 | Find Artemis Zin | 3 | completed | 163.6 | 312.4 | 148.8 |
| 5857 | Eldan Insecurity | 3 | completed | 312.9 | 417.2 | 104.3 |
| 5867 | Rerouting Power | 3 | completed | 417.8 | 558.3 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 558.9 | 616.1 | 57.2 |
| 6789 | Introduction to the Caretaker | 3 | completed | 616.8 | 618.2 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 619.3 | 650.1 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 676.3 | 701.3 | 25.1 |
| 8963 | Eldan Transmitter  | 3 | completed | 737.4 | 738.0 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 785.5 | 786.1 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 803.6 | 906.4 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 907.8 | 908.3 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 909.5 | 1197.0 | 287.5 |
| 5860 | Automated Repairs | 4 | completed | 1197.7 | 1348.5 | 150.8 |
| 5959 | The Key to Power | 4 | completed | 1349.0 | 1632.0 | 282.9 |
| 5861 | Unlocking Knowledge | 4 | completed | 1632.5 | 1633.3 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1633.9 | 1635.6 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1636.6 | 1937.5 | 300.9 |
| 5865 | Lost in the Fog | 5 | completed | 1938.8 | 2385.5 | 446.8 |
| 5864 | Unwelcome Guests | 5 | completed | 2409.0 | 2570.8 | 161.8 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2606.9 | 2657.3 | 50.4 |
| 5866 | A Daring Escape | 5 | completed | 2714.2 | 3141.2 | 427.0 |
| 9165 | The Amenities of Lightreach | 5 | completed | 3164.8 | 3270.1 | 105.3 |
| 6602 | First Impressions | 6 | completed | 3278.2 | 3297.4 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3298.0 | 3879.1 | 581.1 |
| 6607 | Heightened Security | 6 | completed | 3312.7 | 3471.6 | 158.9 |
| 6608 | Building Up the Mission | 6 | completed | 3477.8 | 3810.0 | 332.2 |
| 6609 | Mysteries from the Lake | 6 | completed | 3822.6 | 3868.8 | 46.2 |
| 6604 | Vigilance | 6 | completed | 3884.6 | 3972.8 | 88.2 |
| 6605 | Against All Odds | 6 | completed | 3973.4 | 4083.4 | 110.0 |
| 6606 | Recognition of Faith | 6 | completed | 4098.1 | 4208.4 | 110.3 |
| 9874 | Expedition: Lost in the Ring | 6 | accepted | 4227.8 |  |  |
| 9453 | Venture into Deradune! | 6 | completed | 4248.8 | 4377.5 | 128.8 |
| 3165 | Bloodrush | 6 | completed | 4378.2 | 4584.5 | 206.4 |
| 3167 | Scent of Blood | 6 | completed | 4606.7 | 4727.8 | 121.1 |
| 3170 | Blood for Blood | 6 | completed | 4728.4 | 4759.0 | 30.5 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4785.7 | 4843.7 | 58.0 |
| 3395 | A Skull Without a Home | 6 | completed | 4847.7 | 4855.7 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 4856.3 | 4861.4 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 4868.6 | 4876.5 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 4892.0 | 4917.2 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4936.0 | 4938.6 | 2.6 |
| 10037 | Support Training: Tanking | 6 | completed | 4942.3 | 5030.1 | 87.7 |
| 3295 | Survival of the Fittest | 6 | completed | 5055.6 | 5087.2 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 5117.5 | 5120.4 | 2.9 |
| 3177 | Garr Wrestler | 6 | completed | 5138.8 | 5321.5 | 182.8 |
| 6785 | Boon of Hydris | 6 | completed | 5612.5 | 5634.4 | 21.9 |
| 6610 | Glitterfur Assistance | 6 | completed | 5635.6 | 5787.7 | 152.0 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 5806.9 | 5867.9 | 61.0 |
| 6779 | No Refunds | 7 | completed | 5871.2 | 5885.6 | 14.4 |
| 6601 | Veggie Launcher | 7 | completed | 5886.3 | 5931.6 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 5982.3 | 5994.6 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 5995.3 | 6337.5 | 342.3 |
| 6592 | Mouths To Feed  | 7 | completed | 6094.6 | 6218.8 | 124.2 |
| 6593 | Spirits To Tend | 7 | completed | 6225.0 | 6278.2 | 53.2 |
| 6594 | Hearts To Grow | 7 | completed | 6296.8 | 6329.3 | 32.5 |
| 6588 | Fair Trade | 7 | completed | 6338.3 | 6511.3 | 173.0 |
| 6589 | Treacherous Territory | 7 | completed | 6567.2 | 6569.1 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6569.8 | 6668.6 | 98.8 |
| 6591 | The Face of Justice | 7 | completed | 6669.3 | 6680.0 | 10.8 |
| 6600 | The Weight of Victory | 7 | completed | 6704.2 | 6704.8 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 6706.0 | 6797.4 | 91.4 |
| 3297 | Eaten! | 7 | completed | 6803.7 | 6877.9 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 6903.7 | 6946.1 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 6946.7 | 7183.8 | 237.1 |
| 3304 | Tamolo's Necromojo | 7 | completed | 7184.4 | 7289.8 | 105.4 |
| 5799 | The Staff and the Shaman | 7 | completed | 7290.6 | 7333.4 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 7377.8 | 7464.3 | 86.5 |
| 6485 | Unstable Accelerite | 7 | completed | 7528.0 | 7598.4 | 70.4 |
| 6334 | Surface-to-Air | 7 | completed | 7658.2 | 7710.8 | 52.7 |
| 3369 | Clanlord Makaza | 8 | completed | 7732.4 | 7750.5 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 7751.2 | 7814.5 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 7815.3 | 7985.7 | 170.4 |
| 5607 | Capture the Mercenary | 8 | completed | 7986.4 | 8112.5 | 126.1 |
| 5608 | What's Mine is Mine | 8 | completed | 8138.7 | 8233.6 | 94.9 |
| 3163 | A Captive Audience | 8 | completed | 8259.6 | 8264.8 | 5.2 |
| 3347 | Arrival of the Luminai | 8 | completed | 8265.4 | 8276.7 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 8287.9 | 8300.1 | 12.2 |
| 3160 | Cornered Prey | 8 | completed | 8300.7 | 8413.9 | 113.2 |
| 5501 | Dark Moodie Magic | 8 | completed | 8440.9 | 8448.4 | 7.5 |
| 6599 | Shrine of the Masters | 8 | completed | 8486.7 | 8487.4 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 8517.4 | 8743.6 | 226.2 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 8745.6 | 8826.7 | 81.1 |
| 6581 | Better Than This | 8 | completed | 8828.7 | 8906.0 | 77.3 |
| 6584 | Tracking Mistclaw | 8 | completed | 8923.0 | 8989.3 | 66.3 |
| 6575 | A Healing Hand | 8 | completed | 8990.7 | 9112.8 | 122.0 |
| 6577 | Unfortunate Force | 8 | accepted | 9113.4 |  |  |
| 6576 | The Storm's Power | 8 | completed | 9114.1 | 9302.8 | 188.7 |
| 6580 | More than Clay Jars | 8 | completed | 9305.0 | 9419.6 | 114.6 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 9421.7 | 9582.2 | 160.5 |
| 6598 | A Bad Snog | 9 | completed | 9583.5 | 10071.9 | 488.4 |
| 6887 | Out For Lunch | 9 | completed | 10084.5 | 10135.3 | 50.8 |
| 6888 | Kill Them All... for Science | 9 | completed | 10145.3 | 10726.1 | 580.7 |
| 6891 | Bug Zapper | 9 | completed | 10726.7 | 10746.8 | 20.1 |
| 6892 | Pincer Business | 9 | completed | 10747.6 | 10770.9 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 10771.6 | 10872.8 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 10886.0 | 11033.5 | 147.5 |
| 6890 | Lost In The Woods | 9 | completed | 11061.2 | 11139.6 | 78.5 |
| 6893 | Egg-Septional Coordination | 9 | completed | 11170.2 | 11240.0 | 69.9 |
| 7016 |  | 9 | completed | 11241.3 | 11278.0 | 36.7 |
| 5625 | Small Modifications | 9 | completed | 11279.3 | 11502.0 | 222.6 |
| 5626 | The Carnivorizor | 9 | completed | 11502.6 | 11566.3 | 63.7 |
| 5627 | Rogue Razortails | 9 | completed | 11567.1 | 11601.8 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 11602.4 | 11692.5 | 90.1 |
| 5692 | Terminite Containment | 9 | completed | 11739.0 | 11767.2 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 11767.9 | 12147.7 | 379.8 |
| 5758 | Mitey Infestation | 9 | completed | 12149.0 | 12399.5 | 250.5 |
| 5752 | Breaking Eggs | 9 | completed | 12402.2 | 12479.8 | 77.5 |
| 5751 | Venom Sacs | 9 | completed | 12480.6 | 12718.0 | 237.5 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 12733.0 | 12788.9 | 55.9 |
| 5693 | Into the Lab Below | 9 | completed | 12814.6 | 12868.3 | 53.7 |
| 5698 | Terminite Tissue Trial | 9 | completed | 12869.1 | 13064.2 | 195.1 |
| 5694 | Fragments of the Past | 9 | completed | 13090.7 | 13176.7 | 86.0 |
| 5695 | Powering the Fail-Safe | 9 | completed | 13177.3 | 13285.6 | 108.3 |
| 5696 | Terminated! | 9 | completed | 13286.3 | 13357.2 | 70.9 |
| 3507 | Chua Troubles | 9 | completed | 13358.6 | 13422.0 | 63.4 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 13433.2 | 13433.7 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 13476.0 | 13478.1 | 2.1 |
| 5510 | Diplomatic Preparations | 10 | completed | 13478.8 | 13821.0 | 342.3 |
| 5511 | Hostile Negotiations | 10 | completed | 13821.7 | 13896.4 | 74.8 |
| 5512 | Rescue the Emissaries | 10 | completed | 13897.4 | 13916.9 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 13917.5 | 14193.3 | 275.8 |
| 5519 | Picking up the Pieces  | 10 | completed | 14194.0 | 14314.1 | 120.1 |
| 5513 | Challenge the Strongest | 10 | completed | 14333.0 | 14537.1 | 204.1 |
| 5514 | Innovative Methods | 10 | completed | 14538.7 | 14731.4 | 192.7 |
| 5515 | Secrets of the Falkrin | 10 | completed | 14732.9 | 14829.7 | 96.9 |
| 5632 | Cause and Defect | 10 | completed | 14859.7 | 15039.2 | 179.5 |
| 5688 | Zamm in a Jam | 10 | completed | 15063.5 | 15360.3 | 296.8 |
| 6914 | Security Protocol | 10 | completed | 15402.8 | 15533.3 | 130.5 |
| 6910 | The Datacube Tells All | 10 | completed | 15534.7 | 15656.9 | 122.2 |
| 6911 | Creepy Origins | 10 | completed | 15657.6 | 15742.4 | 84.8 |
| 6912 | Lost in Translation | 10 | completed | 15743.1 | 15898.1 | 155.0 |
| 6913 | Seeing is Believing | 10 | completed | 15898.8 | 16132.1 | 233.4 |
| 6916 | Ultrasonic Barriers | 10 | completed | 16138.0 | 16271.2 | 133.2 |
| 6915 | Antiquities Below the Soil | 10 | completed | 16273.4 | 16462.2 | 188.8 |
| 6917 | Power It Up | 10 | completed | 16463.9 | 16559.9 | 96.0 |
| 6918 | Unnatural Selection | 10 | completed | 16618.3 | 17008.5 | 390.2 |
| 6885 | Language of the Gods | 11 | completed | 17055.6 | 17278.1 | 222.5 |
| 6878 | Deciphering the Unknown | 11 | completed | 17291.1 | 17404.4 | 113.3 |
| 6879 | Blackout | 11 | completed | 17405.1 | 17507.8 | 102.7 |
| 6884 | Keep Them Separated | 11 | completed | 17508.5 | 17789.0 | 280.5 |
| 6880 | Fade from Black | 11 | completed | 17802.0 | 17881.1 | 79.1 |
| 6881 | An Eerie Eldan Glow | 11 | completed | 17881.9 | 18002.8 | 120.9 |
| 6882 | Blinding Light | 11 | completed | 18003.5 | 18101.7 | 98.2 |
| 6883 | Shimmer of Hope | 11 | completed | 18102.5 | 18103.1 | 0.6 |
| 7031 | Augmentations for Analysis | 11 | completed | 18127.5 | 18219.3 | 91.7 |
| 7047 | Mine Control | 11 | completed | 18238.4 | 18290.4 | 52.1 |
| 5521 | Primal Air Energies | 11 | completed | 18291.8 | 18410.2 | 118.4 |
| 5520 | Demoralize Them | 11 | completed | 18411.5 | 18633.7 | 222.2 |
| 3509 | An Aurin Infestation | 11 | completed | 18686.8 | 18761.5 | 74.7 |
| 5633 | Into the Wild | 11 | completed | 18762.2 | 18857.3 | 95.1 |
| 5634 | Wildwood Terraformer | 11 | completed | 18858.0 | 19265.1 | 407.1 |
| 5650 | The Guardian of the Grove | 11 | completed | 19294.2 | 19351.3 | 57.1 |
| 3645 |  | 11 | accepted | 19406.9 |  |  |
| 5924 | A Shocking Solution | 12 | completed | 19419.2 | 19526.8 | 107.6 |
| 5881 | Conservation Efforts | 12 | completed | 19528.8 | 19665.3 | 136.4 |
| 5911 | Lost Mammodin | 12 | completed | 19665.9 | 19701.2 | 35.2 |
| 5914 | Delivering the Bad News | 12 | completed | 19701.8 | 19832.1 | 130.3 |
| 5915 | Poacher Hunt | 12 | completed | 19833.0 | 19835.9 | 2.9 |
| 5921 | Hunters Become Hunted | 12 | completed | 19836.6 | 20044.2 | 207.6 |
| 5922 | What Must Be Done | 12 | completed | 20045.0 | 20060.3 | 15.3 |
| 6037 | Firewalker SOS | 12 | completed | 20098.9 | 20132.8 | 33.9 |
| 6045 | Hunting the Mercenary | 12 | completed | 20133.6 | 20242.2 | 108.6 |
| 6072 | Leave No Leaf Unturned | 12 | completed | 20242.9 | 20355.3 | 112.4 |
| 6047 | The Root of Treachery | 12 | completed | 20367.2 | 20475.5 | 108.3 |
| 6052 | Up in Flames | 12 | completed | 20516.5 | 20594.3 | 77.8 |
| 6656 | Baiting the Giant | 12 | completed | 20616.4 | 20680.9 | 64.5 |
| 6648 | A Vigilant Defense | 12 | completed | 20708.1 | 20738.3 | 30.2 |
| 6649 | Into the Woods | 12 | completed | 20739.8 | 20834.4 | 94.6 |
| 6650 | Scientific Method | 12 | completed | 20835.0 | 21214.7 | 379.6 |
| 6654 | Blown Up with Darkfangs | 12 | completed | 21239.1 | 21338.6 | 99.5 |
| 6814 | Delayed Delivery | 12 | completed | 21339.2 | 21340.4 | 1.2 |
| 6778 | Prisoner to the Mordesh | 12 | completed | 21341.6 | 21429.1 | 87.5 |
| 6652 | Planned Fallout | 12 | completed | 21429.8 | 21565.1 | 135.3 |
| 6806 | Quarantine Enforcement | 12 | completed | 21566.6 | 21788.7 | 222.1 |
| 6653 | The Antidote | 12 | completed | 21789.4 | 21943.7 | 154.3 |
| 6737 | An Act of Aggression | 12 | completed | 21985.3 | 22111.5 | 126.2 |
| 6664 | The Infamous Corrigan Doon | 12 | completed | 22112.1 | 22127.3 | 15.2 |
| 6612 | Sobering Up | 12 | completed | 22128.0 | 22208.4 | 80.4 |
| 6615 | Ravenok Menace | 12 | completed | 22209.0 | 22418.7 | 209.6 |
| 6613 | Locating the Crash Site | 12 | completed | 22419.5 | 22535.2 | 115.7 |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 4 | 9874  | a creature the quest needs has no spawn in the world data | no spawn of [68961, 69012, 69029, 69030] ("Transport to Fragment Zero", "Transport to Fragment Zero", "Transport to Fragment Zero") in world 3180 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 9874 Expedition: Lost in the Ring | the objective didn't advance in three tries | activate [68961, 69012, 69029, 69030]; objective text: "Use the transport ship"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| unsupported_objective | 1 | 3645  | an objective type nothing drives | {:unsupported, "CollectItem 0 without a TargetGroup (gathering, salvage or crafting)"}; objective text: nil; progress 0/10 after 1 attempts (0 s last) |  |

## Counters

- action_set_dead_retry: 1
- action_set_in_combat: 1
- action_set_updates: 10
- activations: 414
- amps_taken: 12
- attackers_cleared: 108
- bags_equipped: 2
- bags_full: 70
- cast_refused_0x33: 77
- cast_refused_0xD: 277
- casts: 4622
- client_packets_received: 706518
- combat_log_entries: 32825
- csi_answered: 69
- deaths: 8
- doors: 38
- equipped_upgrades: 25
- events_not_started: 1
- fight_notes: 4
- fight_seconds: 4934
- fight_secs_died: 26
- fight_secs_goal: 11
- fight_secs_killed: 4777
- fight_secs_timeout: 120
- fights_died: 2
- fights_goal: 5
- fights_killed: 470
- fights_timeout: 2
- fights_unfinished: 9
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 5
- items_discarded: 302
- items_sold: 84
- junk_deleted: 233
- kills: 470
- loot_granted: 971
- loot_offered: 977
- metres_straight: 133823.82093408538
- metres_walked: 133823.8209340796
- objective_attempts: 337
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 3
- purchases: 1
- quest_abilities_granted: 7
- quest_abilities_removed: 7
- quest_ability_casts: 12
- quests_completed: 182
- repairs: 4
- retreats: 3
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 1, 'Terrain': 1, 'ZoneChange': 25, 'untagged': 2}
- spell_cast_notes: 8
- spells_started: 37156
- taxi_flights: 3
- taxi_gate_other_world: 3
- taxi_no_margin: 6
- taxi_no_no_node_near_target: 310
- taxi_no_no_unlocked_nodes: 96
- taxi_no_no_vendor_in_reach: 349
- taxi_notes: 80
- taxi_s: 414
- teleports: 61
- time_combat_s: 5183
- time_dialog_s: 136
- time_housekeeping_s: 77
- time_loot_s: 404
- time_overhead_s: 518
- time_pump_s: 22144
- time_recover_s: 494
- time_side_s: 127
- time_stuck_s: 103
- time_travel_s: 14473
- time_using_s: 1122
- training_room_entries: 1
- travel_calls: 767
- turn_in_room_made: 0
- units_credited: 427
- units_missed: 6
- vacuums: 457
- xp_kill: 34519
- xp_kill_events: 492
- xp_other: 502
- xp_quest: 65020
- xp_rest_bonus: 0
- zone_changes: 382
