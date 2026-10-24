# Day one: medic (Dominion), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `973098ef` |
| Race | human |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 14419.5 s (budget 14400 s) |
| Quests | 131 completed of 135 attempted |
| Deaths | 3 |

## Reproduce

```bash
DAY_ONE_CLASSES=medic DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 7.5 |
| 4 | 906.1 |
| 5 | 2061.8 |
| 6 | 3172.2 |
| 7 | 3948.9 |
| 8 | 5164.7 |
| 9 | 6679.8 |
| 10 | 8648.2 |
| 11 | 9847.4 |
| 12 | 11725.4 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 11.5 | 148.2 | 136.7 |
| 5856 | Find Artemis Zin | 3 | completed | 148.7 | 312.4 | 163.6 |
| 5857 | Eldan Insecurity | 3 | completed | 312.9 | 417.1 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 417.7 | 558.2 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 558.8 | 615.9 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 616.4 | 617.8 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 619.0 | 649.8 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 675.9 | 700.9 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 737.0 | 737.6 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 785.1 | 785.7 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 803.2 | 906.0 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 907.4 | 908.0 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 909.2 | 1131.9 | 222.7 |
| 5860 | Automated Repairs | 4 | completed | 1132.6 | 1286.1 | 153.5 |
| 5959 | The Key to Power | 4 | completed | 1286.6 | 1605.0 | 318.4 |
| 5861 | Unlocking Knowledge | 4 | completed | 1605.9 | 1606.7 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1607.3 | 1608.9 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1610.0 | 1755.2 | 145.2 |
| 5865 | Lost in the Fog | 5 | accepted | 1756.5 |  |  |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2043.2 | 2043.7 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2494.9 | 2629.0 | 134.1 |
| 6602 | First Impressions | 6 | completed | 2637.1 | 2656.3 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 2657.0 | 3078.9 | 421.9 |
| 6607 | Heightened Security | 6 | completed | 2671.6 | 2801.6 | 130.0 |
| 6608 | Building Up the Mission | 6 | completed | 2813.3 | 3009.9 | 196.6 |
| 6609 | Mysteries from the Lake | 6 | completed | 3022.4 | 3068.6 | 46.2 |
| 6604 | Vigilance | 6 | completed | 3083.8 | 3172.2 | 88.4 |
| 6605 | Against All Odds | 6 | completed | 3172.8 | 3282.8 | 109.9 |
| 6606 | Recognition of Faith | 6 | completed | 3297.6 | 3407.9 | 110.3 |
| 10074 | Support Training: Healing | 6 | accepted | 3453.7 |  |  |
| 9453 | Venture into Deradune! | 6 | completed | 3467.2 | 3468.5 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 3469.2 | 3601.3 | 132.1 |
| 3167 | Scent of Blood | 6 | completed | 3623.4 | 3732.5 | 109.2 |
| 3170 | Blood for Blood | 6 | completed | 3733.1 | 3769.4 | 36.3 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 3795.9 | 3853.8 | 57.9 |
| 3395 | A Skull Without a Home | 6 | completed | 3857.9 | 3865.9 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 3866.5 | 3871.5 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 3878.7 | 3886.6 | 7.8 |
| 5600 | The Watchers of Deradune | 6 | completed | 3902.1 | 3927.2 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 3946.0 | 3948.6 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 3972.0 | 4003.6 | 31.6 |
| 5420 | Fights of Passage | 6 | completed | 4033.9 | 4036.7 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 4055.0 | 4161.6 | 106.7 |
| 6785 | Boon of Hydris | 6 | completed | 4162.8 | 4185.2 | 22.3 |
| 6610 | Glitterfur Assistance | 6 | completed | 4186.4 | 4345.0 | 158.6 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 4364.1 | 4424.7 | 60.7 |
| 6779 | No Refunds | 7 | completed | 4428.0 | 4442.3 | 14.3 |
| 6601 | Veggie Launcher | 7 | completed | 4442.9 | 4488.1 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 4538.8 | 4551.1 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 4551.7 | 4932.7 | 381.0 |
| 6592 | Mouths To Feed  | 7 | completed | 4650.8 | 4814.8 | 164.0 |
| 6593 | Spirits To Tend | 7 | completed | 4820.9 | 4873.9 | 53.0 |
| 6594 | Hearts To Grow | 7 | completed | 4892.2 | 4924.5 | 32.3 |
| 6588 | Fair Trade | 7 | completed | 4933.5 | 5107.0 | 173.6 |
| 6589 | Treacherous Territory | 7 | completed | 5162.8 | 5164.7 | 1.9 |
| 6590 | The Cruel and the Credulous | 7 | completed | 5165.3 | 5264.0 | 98.7 |
| 6591 | The Face of Justice | 7 | completed | 5264.6 | 5331.7 | 67.0 |
| 6600 | The Weight of Victory | 7 | completed | 5355.7 | 5356.2 | 0.6 |
| 3179 | Totem Raider | 7 | completed | 5357.5 | 5403.3 | 45.8 |
| 3297 | Eaten! | 7 | completed | 5409.4 | 5483.6 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 5509.2 | 5551.6 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 5552.2 | 5722.1 | 169.9 |
| 3304 | Tamolo's Necromojo | 7 | completed | 5722.7 | 5824.4 | 101.7 |
| 5799 | The Staff and the Shaman | 7 | completed | 5825.1 | 5867.9 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 5912.3 | 5977.6 | 65.3 |
| 6485 | Unstable Accelerite | 7 | completed | 6041.2 | 6111.6 | 70.4 |
| 6334 | Surface-to-Air | 7 | completed | 6171.3 | 6223.8 | 52.6 |
| 3369 | Clanlord Makaza | 8 | completed | 6245.2 | 6263.3 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 6263.9 | 6327.1 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 6327.8 | 6468.3 | 140.5 |
| 5607 | Capture the Mercenary | 8 | completed | 6468.9 | 6517.8 | 49.0 |
| 5608 | What's Mine is Mine | 8 | completed | 6543.8 | 6621.9 | 78.0 |
| 3163 | A Captive Audience | 8 | completed | 6648.0 | 6653.1 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 6653.7 | 6665.0 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 6676.1 | 6679.8 | 3.7 |
| 3160 | Cornered Prey | 8 | completed | 6680.6 | 6750.3 | 69.7 |
| 5501 | Dark Moodie Magic | 8 | completed | 6777.2 | 6784.6 | 7.5 |
| 6599 | Shrine of the Masters | 8 | completed | 6823.0 | 6823.5 | 0.6 |
| 6582 | Dangerous Highlands | 8 | completed | 6853.5 | 7029.4 | 176.0 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 7031.0 | 7105.9 | 74.9 |
| 6581 | Better Than This | 8 | completed | 7107.9 | 7184.9 | 77.0 |
| 6584 | Tracking Mistclaw | 8 | completed | 7201.9 | 7259.2 | 57.3 |
| 6575 | A Healing Hand | 8 | completed | 7260.6 | 7382.3 | 121.7 |
| 6577 | Unfortunate Force | 8 | accepted | 7382.9 |  |  |
| 6576 | The Storm's Power | 8 | completed | 7383.6 | 7571.9 | 188.3 |
| 6580 | More than Clay Jars | 8 | completed | 7574.1 | 7688.4 | 114.3 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 7690.5 | 7823.3 | 132.8 |
| 6598 | A Bad Snog | 9 | completed | 7824.5 | 8270.8 | 446.3 |
| 6887 | Out For Lunch | 9 | completed | 8283.3 | 8334.0 | 50.7 |
| 6888 | Kill Them All... for Science | 9 | completed | 8344.0 | 8648.2 | 304.2 |
| 6891 | Bug Zapper | 9 | completed | 8649.1 | 8669.3 | 20.2 |
| 6892 | Pincer Business | 9 | completed | 8670.2 | 8693.4 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 8694.1 | 8795.2 | 101.1 |
| 6597 | Raving Ravenok | 9 | completed | 8808.5 | 8890.7 | 82.2 |
| 6890 | Lost In The Woods | 9 | completed | 8903.7 | 8982.0 | 78.3 |
| 6893 | Egg-Septional Coordination | 9 | completed | 9012.4 | 9082.0 | 69.6 |
| 7016 |  | 9 | completed | 9083.3 | 9120.0 | 36.7 |
| 5625 | Small Modifications | 9 | completed | 9121.2 | 9335.9 | 214.7 |
| 5626 | The Carnivorizor | 9 | completed | 9336.6 | 9381.9 | 45.3 |
| 5627 | Rogue Razortails | 9 | completed | 9382.7 | 9417.3 | 34.6 |
| 5628 | Huge Success! | 9 | completed | 9418.0 | 9491.9 | 74.0 |
| 5692 | Terminite Containment | 9 | completed | 9538.2 | 9566.4 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 9567.1 | 9769.1 | 202.0 |
| 5752 | Breaking Eggs | 9 | completed | 9770.6 | 9847.4 | 76.8 |
| 5751 | Venom Sacs | 9 | completed | 9848.2 | 10022.9 | 174.7 |
| 5758 | Mitey Infestation | 9 | completed | 10029.9 | 10207.4 | 177.5 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 10219.4 | 10280.3 | 60.9 |
| 5693 | Into the Lab Below | 9 | completed | 10306.0 | 10359.6 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 10360.4 | 10493.1 | 132.8 |
| 5694 | Fragments of the Past | 9 | completed | 10519.6 | 10592.2 | 72.5 |
| 5695 | Powering the Fail-Safe | 9 | completed | 10592.8 | 10678.9 | 86.1 |
| 5696 | Terminated! | 9 | completed | 10679.6 | 10750.4 | 70.8 |
| 3507 | Chua Troubles | 9 | completed | 10751.8 | 10752.9 | 1.2 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 10764.0 | 10764.6 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 10806.8 | 10808.9 | 2.1 |
| 5510 | Diplomatic Preparations | 10 | completed | 10809.5 | 11081.3 | 271.8 |
| 5511 | Hostile Negotiations | 10 | completed | 11082.0 | 11156.6 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 11157.4 | 11176.9 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 11177.5 | 11373.9 | 196.4 |
| 5519 | Picking up the Pieces  | 10 | completed | 11374.5 | 11476.8 | 102.2 |
| 5513 | Challenge the Strongest | 10 | completed | 11495.6 | 11725.3 | 229.7 |
| 5514 | Innovative Methods | 10 | completed | 11726.6 | 11857.6 | 131.0 |
| 5515 | Secrets of the Falkrin | 10 | completed | 11858.7 | 11940.2 | 81.5 |
| 5632 | Cause and Defect | 10 | completed | 11969.9 | 12122.2 | 152.3 |
| 5688 | Zamm in a Jam | 10 | completed | 12146.5 | 12329.3 | 182.8 |
| 6914 | Security Protocol | 10 | completed | 12371.7 | 12655.6 | 283.9 |
| 6910 | The Datacube Tells All | 10 | completed | 12657.0 | 12915.0 | 258.0 |
| 6911 | Creepy Origins | 10 | completed | 12915.7 | 13000.0 | 84.4 |
| 6912 | Lost in Translation | 10 | completed | 13000.7 | 13154.8 | 154.1 |
| 6913 | Seeing is Believing | 10 | completed | 13155.5 | 13350.5 | 195.1 |
| 6916 | Ultrasonic Barriers | 10 | completed | 13356.3 | 13600.8 | 244.5 |
| 6915 | Antiquities Below the Soil | 10 | completed | 13603.2 | 13783.8 | 180.6 |
| 6917 | Power It Up | 10 | completed | 13784.7 | 13909.7 | 125.0 |
| 6918 | Unnatural Selection | 10 | completed | 13967.8 | 14334.4 | 366.6 |
| 6885 | Language of the Gods | 11 | accepted | 14380.8 |  |  |
| 5864 | Unwelcome Guests | 5 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 1/3 after 3 attempts (0 s last) |  |
| accept_refused | 1 | 5864 Unwelcome Guests | the server didn't accept the quest | no ServerQuestStateChange Accepted from Kevo (26081) |  |
| no_heal | 4 |  |  | no healing ability in the action set [38201, 16322, 26543, 26038, 25692] |  |
| objective_stuck | 1 | 10074 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| equip_refused | 1 |  | an equipment move was refused | item 16572 (bag 4) to equipped slot 17: ServerItemError 600000000000000023000000 |  |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 1
- action_set_updates: 7
- activations: 295
- amps_taken: 9
- bags_equipped: 2
- bags_full: 49
- cast_refused_0x33: 206
- cast_refused_0xD: 302
- casts: 1760
- client_packets_received: 192443
- combat_log_entries: 6704
- csi_answered: 34
- deaths: 3
- doors: 43
- equipped_upgrades: 23
- events_finished: 1
- events_joined: 1
- fight_notes: 2
- fight_seconds: 1399
- fight_secs_futile: 17
- fight_secs_killed: 1322
- fight_secs_timeout: 60
- fights_futile: 1
- fights_killed: 283
- fights_timeout: 1
- fights_unfinished: 2
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 3
- items_discarded: 223
- items_sold: 51
- junk_deleted: 153
- kills: 283
- loot_granted: 646
- loot_offered: 646
- objective_attempts: 226
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 131
- repairs: 1
- rest_heals: 7
- retreats: 1
- server_warnings_by_tag: {'Ability': 1, 'Terrain': 1, 'ZoneMap': 2}
- spells_started: 10157
- teleports: 44
- time_combat_s: 1555
- time_dialog_s: 107
- time_housekeeping_s: 56
- time_loot_s: 240
- time_overhead_s: 343
- time_pump_s: 14254
- time_recover_s: 264
- time_side_s: 115
- time_stuck_s: 43
- time_travel_s: 10954
- time_using_s: 787
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 290
- xp_kill: 15570
- xp_kill_events: 320
- xp_other: 456
- xp_quest: 37437
- xp_rest_bonus: 0
- zone_changes: 281
