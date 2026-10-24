# Day one: stalker (Dominion), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `973098ef` |
| Race | human |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 14411.0 s (budget 14400 s) |
| Quests | 126 completed of 129 attempted |
| Deaths | 8 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.8 |
| 4 | 903.1 |
| 5 | 2579.8 |
| 6 | 3723.3 |
| 7 | 4637.3 |
| 8 | 5765.0 |
| 9 | 7611.9 |
| 10 | 8758.0 |
| 11 | 9860.8 |
| 12 | 12677.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 13.1 | 147.3 | 134.2 |
| 5856 | Find Artemis Zin | 3 | completed | 147.8 | 309.2 | 161.4 |
| 5857 | Eldan Insecurity | 3 | completed | 309.8 | 414.1 | 104.3 |
| 5867 | Rerouting Power | 3 | completed | 414.6 | 555.1 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 555.7 | 612.8 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 613.4 | 614.8 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 616.0 | 646.8 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 672.9 | 697.9 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 734.0 | 734.6 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 782.1 | 782.7 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 800.2 | 903.0 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 904.5 | 905.0 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 906.2 | 1184.2 | 278.0 |
| 5860 | Automated Repairs | 4 | completed | 1184.9 | 1338.4 | 153.5 |
| 5959 | The Key to Power | 4 | completed | 1339.0 | 1667.0 | 328.0 |
| 5861 | Unlocking Knowledge | 4 | completed | 1667.9 | 1668.7 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1669.3 | 1671.0 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1672.0 | 1884.0 | 212.0 |
| 5865 | Lost in the Fog | 5 | accepted | 1885.3 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 2122.7 | 2346.2 | 223.5 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2363.7 | 2413.8 | 50.1 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2889.1 | 3023.2 | 134.1 |
| 6602 | First Impressions | 6 | completed | 3031.1 | 3050.4 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3051.0 | 3519.4 | 468.5 |
| 6607 | Heightened Security | 6 | completed | 3065.6 | 3199.5 | 134.0 |
| 6608 | Building Up the Mission | 6 | completed | 3211.3 | 3450.4 | 239.2 |
| 6609 | Mysteries from the Lake | 6 | completed | 3463.0 | 3509.2 | 46.2 |
| 6604 | Vigilance | 6 | completed | 3524.4 | 3612.8 | 88.4 |
| 6605 | Against All Odds | 6 | completed | 3613.4 | 3723.3 | 109.9 |
| 6606 | Recognition of Faith | 6 | completed | 3738.1 | 3848.4 | 110.3 |
| 10069 | Support Training: Tanking | 6 | completed | 3894.1 | 3922.7 | 28.7 |
| 6785 | Boon of Hydris | 6 | completed | 3949.5 | 3971.8 | 22.3 |
| 6610 | Glitterfur Assistance | 6 | completed | 3973.0 | 4129.5 | 156.4 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 4148.6 | 4209.2 | 60.7 |
| 9453 | Venture into Deradune! | 6 | completed | 4210.4 | 4211.7 | 1.3 |
| 3165 | Bloodrush | 6 | completed | 4212.3 | 4365.4 | 153.1 |
| 3167 | Scent of Blood | 6 | completed | 4387.5 | 4498.1 | 110.6 |
| 3170 | Blood for Blood | 6 | completed | 4498.7 | 4535.1 | 36.3 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4561.6 | 4619.5 | 57.9 |
| 3395 | A Skull Without a Home | 6 | completed | 4623.5 | 4631.5 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 4632.1 | 4637.3 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 4644.6 | 4652.4 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 4668.0 | 4693.1 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4711.9 | 4714.5 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 4737.8 | 4769.5 | 31.6 |
| 5420 | Fights of Passage | 6 | completed | 4799.7 | 4802.5 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 4820.8 | 4971.1 | 150.3 |
| 3297 | Eaten! | 7 | completed | 4977.8 | 5052.0 | 74.2 |
| 3316 | Blasphemous Moodies | 7 | completed | 5077.9 | 5120.3 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 5120.9 | 5322.0 | 201.1 |
| 3304 | Tamolo's Necromojo | 7 | completed | 5322.6 | 5433.0 | 110.4 |
| 5799 | The Staff and the Shaman | 7 | completed | 5433.8 | 5476.5 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 5520.9 | 5585.6 | 64.6 |
| 3179 | Totem Raider | 7 | completed | 5594.6 | 5640.8 | 46.2 |
| 6334 | Surface-to-Air | 7 | completed | 5698.3 | 5750.9 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 5825.1 | 5895.4 | 70.2 |
| 6593 | Spirits To Tend | 7 | completed | 5931.8 | 5984.5 | 52.7 |
| 6592 | Mouths To Feed  | 7 | completed | 5990.1 | 6137.1 | 146.9 |
| 6594 | Hearts To Grow | 7 | completed | 6150.7 | 6183.1 | 32.5 |
| 6779 | No Refunds | 7 | completed | 6217.9 | 6232.1 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 6232.7 | 6277.9 | 45.2 |
| 6807 | Before the Storm | 7 | completed | 6328.6 | 6340.9 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 6341.6 | 6434.3 | 92.7 |
| 6588 | Fair Trade | 7 | completed | 6435.0 | 6607.8 | 172.8 |
| 6589 | Treacherous Territory | 7 | completed | 6663.6 | 6665.5 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6666.2 | 6764.8 | 98.7 |
| 6591 | The Face of Justice | 7 | accepted | 6765.5 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 6806.8 | 6807.4 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 6824.0 | 6905.3 | 81.3 |
| 6582 | Dangerous Highlands | 8 | completed | 6906.1 | 7180.4 | 274.4 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 7182.0 | 7254.6 | 72.6 |
| 6581 | Better Than This | 8 | completed | 7256.6 | 7333.7 | 77.0 |
| 6599 | Shrine of the Masters | 8 | completed | 7365.5 | 7366.1 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 7367.3 | 7374.9 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 7385.9 | 7404.0 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 7404.6 | 7467.9 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 7468.5 | 7648.0 | 179.5 |
| 5607 | Capture the Mercenary | 8 | completed | 7648.6 | 7698.0 | 49.3 |
| 5608 | What's Mine is Mine | 8 | completed | 7724.0 | 7803.4 | 79.4 |
| 3163 | A Captive Audience | 8 | completed | 7829.4 | 7834.4 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 7835.1 | 7846.3 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 7857.4 | 7861.1 | 3.7 |
| 3160 | Cornered Prey | 8 | completed | 7861.7 | 7931.5 | 69.8 |
| 3507 | Chua Troubles | 9 | completed | 7966.4 | 7967.6 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 7970.9 | 7999.0 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 7999.6 | 8227.7 | 228.0 |
| 5758 | Mitey Infestation | 9 | completed | 8229.0 | 8434.7 | 205.6 |
| 5752 | Breaking Eggs | 9 | completed | 8437.2 | 8514.0 | 76.9 |
| 5751 | Venom Sacs | 9 | completed | 8514.6 | 8753.7 | 239.0 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 8768.6 | 8824.3 | 55.7 |
| 5693 | Into the Lab Below | 9 | completed | 8850.0 | 8903.6 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 8904.3 | 9067.3 | 163.0 |
| 5694 | Fragments of the Past | 9 | completed | 9093.8 | 9166.3 | 72.5 |
| 5695 | Powering the Fail-Safe | 9 | completed | 9166.9 | 9253.1 | 86.2 |
| 5696 | Terminated! | 9 | completed | 9253.7 | 9324.5 | 70.8 |
| 5625 | Small Modifications | 9 | completed | 9326.0 | 9465.5 | 139.4 |
| 5626 | The Carnivorizor | 9 | completed | 9466.1 | 9511.4 | 45.3 |
| 5627 | Rogue Razortails | 9 | completed | 9512.2 | 9546.8 | 34.6 |
| 5628 | Huge Success! | 9 | completed | 9547.4 | 9627.3 | 80.0 |
| 7016 |  | 9 | completed | 9684.5 | 9721.0 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 9722.2 | 9800.2 | 78.0 |
| 6887 | Out For Lunch | 9 | completed | 9800.8 | 9852.3 | 51.4 |
| 6888 | Kill Them All... for Science | 9 | completed | 9861.8 | 10205.4 | 343.5 |
| 6891 | Bug Zapper | 9 | completed | 10206.1 | 10226.4 | 20.3 |
| 6892 | Pincer Business | 9 | completed | 10227.2 | 10250.4 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 10251.1 | 10352.2 | 101.1 |
| 6597 | Raving Ravenok | 9 | completed | 10365.3 | 10448.1 | 82.7 |
| 6598 | A Bad Snog | 9 | completed | 10468.3 | 10918.4 | 450.2 |
| 6893 | Egg-Septional Coordination | 9 | completed | 10960.8 | 11030.4 | 69.6 |
| 6908 | Exciting Discoveries | 10 | completed | 11060.4 | 11107.0 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 11107.6 | 11349.9 | 242.3 |
| 6911 | Creepy Origins | 10 | completed | 11350.5 | 11434.8 | 84.2 |
| 6912 | Lost in Translation | 10 | completed | 11435.4 | 11589.5 | 154.1 |
| 6913 | Seeing is Believing | 10 | completed | 11590.1 | 11791.8 | 201.7 |
| 6916 | Ultrasonic Barriers | 10 | completed | 11797.6 | 12042.0 | 244.4 |
| 6914 | Security Protocol | 10 | completed | 12042.6 | 12368.8 | 326.2 |
| 6915 | Antiquities Below the Soil | 10 | completed | 12370.8 | 12551.4 | 180.6 |
| 6917 | Power It Up | 10 | completed | 12552.3 | 12677.3 | 125.0 |
| 6918 | Unnatural Selection | 10 | completed | 12735.6 | 13187.2 | 451.6 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 13188.5 | 13189.0 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 13204.4 | 13206.2 | 1.8 |
| 5510 | Diplomatic Preparations | 10 | completed | 13206.8 | 13492.4 | 285.6 |
| 5511 | Hostile Negotiations | 10 | completed | 13493.0 | 13567.7 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 13568.5 | 13587.9 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 13588.5 | 13878.4 | 289.8 |
| 5519 | Picking up the Pieces  | 10 | completed | 13879.0 | 13981.0 | 102.0 |
| 5513 | Challenge the Strongest | 10 | completed | 13999.8 | 14226.9 | 227.1 |
| 5514 | Innovative Methods | 10 | completed | 14228.0 | 14359.0 | 131.0 |
| 5515 | Secrets of the Falkrin | 10 | accepted | 14360.1 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 1/3 after 3 attempts (0 s last) |  |
| event_not_started | 1 |  | a public event didn't start on arrival | public event 163 (The Iron Sentry (Levian Bay, Greyshore)) didn't start on arrival: its units alive within the radius [25992] (of [25992]); events in the zone %{} |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| equip_refused | 1 |  | an equipment move was refused | item 16572 (bag 1) to equipped slot 17: ServerItemError 670000000000000023000000 |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_updates: 7
- activations: 260
- amps_taken: 9
- bags_equipped: 2
- bags_full: 44
- cast_refused_0x35: 220
- cast_refused_0xB6: 128
- cast_refused_0xD: 24
- casts: 3422
- client_packets_received: 196938
- combat_log_entries: 9407
- csi_answered: 31
- deaths: 8
- doors: 42
- equipped_upgrades: 18
- events_not_started: 1
- fight_notes: 11
- fight_seconds: 2107
- fight_secs_died: 2
- fight_secs_futile: 135
- fight_secs_goal: 12
- fight_secs_killed: 1958
- fights_died: 1
- fights_futile: 10
- fights_goal: 2
- fights_killed: 291
- fights_unfinished: 13
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 4
- items_discarded: 199
- items_sold: 55
- junk_deleted: 146
- kills: 291
- loot_granted: 618
- loot_offered: 618
- objective_attempts: 218
- path_missions_completed: 2
- path_missions_tried: 3
- position_resyncs: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 126
- repairs: 1
- retreats: 2
- server_warnings_by_tag: {'MoveCheck': 1, 'Terrain': 2, 'ZoneMap': 2}
- spells_started: 9121
- teleports: 36
- time_combat_s: 2278
- time_dialog_s: 80
- time_housekeeping_s: 52
- time_loot_s: 239
- time_overhead_s: 344
- time_pump_s: 14244
- time_recover_s: 502
- time_side_s: 132
- time_stuck_s: 50
- time_travel_s: 10098
- time_using_s: 685
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 286
- xp_kill: 14448
- xp_kill_events: 298
- xp_other: 76
- xp_quest: 34988
- xp_rest_bonus: 0
- zone_changes: 257
