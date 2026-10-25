# Day one: stalker (Dominion), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `2ef338b2` |
| Race | human |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 14455.0 s (budget 14400 s) |
| Quests | 124 completed of 127 attempted |
| Deaths | 7 |

## Reproduce

```bash
DAY_ONE_CLASSES=stalker DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 9.0 |
| 4 | 899.4 |
| 5 | 2636.6 |
| 6 | 3839.2 |
| 7 | 4778.4 |
| 8 | 5875.8 |
| 9 | 7934.2 |
| 10 | 9138.5 |
| 11 | 10255.7 |
| 12 | 12985.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 13.2 | 148.2 | 134.9 |
| 5856 | Find Artemis Zin | 3 | completed | 148.7 | 305.6 | 156.9 |
| 5857 | Eldan Insecurity | 3 | completed | 306.2 | 410.4 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 410.9 | 551.4 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 552.0 | 609.1 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 609.7 | 611.1 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 612.2 | 643.0 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 669.2 | 694.2 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 730.3 | 730.8 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 778.4 | 778.9 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 796.4 | 899.2 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 900.7 | 901.2 | 0.6 |
| 5859 | Seizing Control | 4 | completed | 902.4 | 1185.7 | 283.2 |
| 5860 | Automated Repairs | 4 | completed | 1186.4 | 1339.9 | 153.5 |
| 5959 | The Key to Power | 4 | completed | 1340.4 | 1677.5 | 337.0 |
| 5861 | Unlocking Knowledge | 4 | completed | 1678.2 | 1679.0 | 0.8 |
| 8826 | The Elder Cube | 4 | completed | 1679.5 | 1681.2 | 1.7 |
| 5960 | Skeech Incursion  | 4 | completed | 1682.3 | 1945.4 | 263.1 |
| 5865 | Lost in the Fog | 5 | accepted | 1946.6 |  |  |
| 5864 | Unwelcome Guests | 5 | completed | 2153.5 | 2399.3 | 245.8 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 2416.7 | 2467.0 | 50.2 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2979.0 | 3113.1 | 134.2 |
| 6602 | First Impressions | 6 | completed | 3121.1 | 3140.3 | 19.2 |
| 6603 | Lightreach Mission | 6 | completed | 3140.9 | 3635.3 | 494.4 |
| 6607 | Heightened Security | 6 | completed | 3155.5 | 3286.1 | 130.6 |
| 6608 | Building Up the Mission | 6 | completed | 3298.0 | 3566.2 | 268.2 |
| 6609 | Mysteries from the Lake | 6 | completed | 3578.8 | 3625.0 | 46.2 |
| 6604 | Vigilance | 6 | completed | 3640.2 | 3728.7 | 88.4 |
| 6605 | Against All Odds | 6 | completed | 3729.3 | 3839.2 | 109.9 |
| 6606 | Recognition of Faith | 6 | completed | 3853.9 | 3964.3 | 110.4 |
| 10069 | Support Training: Tanking | 6 | completed | 4009.9 | 4038.5 | 28.6 |
| 6785 | Boon of Hydris | 6 | completed | 4065.3 | 4087.7 | 22.4 |
| 6610 | Glitterfur Assistance | 6 | completed | 4089.0 | 4271.6 | 182.5 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 4290.7 | 4351.4 | 60.7 |
| 9453 | Venture into Deradune! | 6 | completed | 4352.7 | 4354.1 | 1.5 |
| 3165 | Bloodrush | 6 | completed | 4354.8 | 4506.7 | 152.0 |
| 3167 | Scent of Blood | 6 | completed | 4528.9 | 4639.3 | 110.4 |
| 3170 | Blood for Blood | 6 | completed | 4639.9 | 4676.1 | 36.2 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 4702.7 | 4760.6 | 58.0 |
| 3395 | A Skull Without a Home | 6 | completed | 4764.7 | 4772.7 | 8.0 |
| 3320 | The Bloodfeast | 6 | completed | 4773.3 | 4778.4 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 4785.8 | 4793.7 | 7.9 |
| 5600 | The Watchers of Deradune | 6 | completed | 4809.2 | 4834.4 | 25.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4853.2 | 4855.8 | 2.6 |
| 3295 | Survival of the Fittest | 6 | completed | 4879.2 | 4910.9 | 31.7 |
| 5420 | Fights of Passage | 6 | completed | 4941.1 | 4943.9 | 2.8 |
| 3177 | Garr Wrestler | 6 | completed | 4962.3 | 5135.7 | 173.4 |
| 3297 | Eaten! | 7 | completed | 5142.4 | 5217.1 | 74.7 |
| 3316 | Blasphemous Moodies | 7 | completed | 5243.4 | 5286.1 | 42.7 |
| 3302 | Mojo Moodies | 7 | completed | 5286.9 | 5517.8 | 230.8 |
| 3304 | Tamolo's Necromojo | 7 | completed | 5518.5 | 5667.1 | 148.5 |
| 5799 | The Staff and the Shaman | 7 | completed | 5667.9 | 5710.7 | 42.8 |
| 5444 | Explosive Mammodin | 7 | completed | 5755.2 | 5820.0 | 64.9 |
| 3179 | Totem Raider | 7 | completed | 5829.2 | 5875.8 | 46.6 |
| 6334 | Surface-to-Air | 7 | completed | 5933.6 | 5986.3 | 52.7 |
| 6485 | Unstable Accelerite | 7 | completed | 6060.6 | 6130.9 | 70.3 |
| 6593 | Spirits To Tend | 7 | completed | 6167.3 | 6220.1 | 52.8 |
| 6592 | Mouths To Feed  | 7 | completed | 6225.8 | 6421.3 | 195.5 |
| 6594 | Hearts To Grow | 7 | completed | 6434.9 | 6467.4 | 32.5 |
| 6779 | No Refunds | 7 | completed | 6502.2 | 6516.4 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 6517.0 | 6562.3 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 6613.0 | 6625.3 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 6626.0 | 6718.7 | 92.7 |
| 6588 | Fair Trade | 7 | completed | 6719.5 | 6893.2 | 173.7 |
| 6589 | Treacherous Territory | 7 | completed | 6949.0 | 6950.9 | 2.0 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6951.5 | 7050.3 | 98.7 |
| 6591 | The Face of Justice | 7 | accepted | 7050.9 |  |  |
| 6600 | The Weight of Victory | 7 | completed | 7092.2 | 7092.8 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 7109.4 | 7189.9 | 80.5 |
| 6582 | Dangerous Highlands | 8 | completed | 7190.6 | 7458.7 | 268.0 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 7460.2 | 7533.0 | 72.8 |
| 6581 | Better Than This | 8 | completed | 7535.0 | 7612.0 | 77.0 |
| 6599 | Shrine of the Masters | 8 | completed | 7643.9 | 7644.5 | 0.6 |
| 5501 | Dark Moodie Magic | 8 | completed | 7645.7 | 7653.3 | 7.6 |
| 3369 | Clanlord Makaza | 8 | completed | 7664.3 | 7682.4 | 18.1 |
| 5943 | Scout Jagged Rock | 8 | completed | 7683.0 | 7746.2 | 63.3 |
| 5606 | Soften Them Up | 8 | completed | 7746.8 | 7999.7 | 252.8 |
| 5607 | Capture the Mercenary | 8 | completed | 8000.3 | 8049.1 | 48.8 |
| 5608 | What's Mine is Mine | 8 | completed | 8075.2 | 8191.8 | 116.6 |
| 3163 | A Captive Audience | 8 | completed | 8217.8 | 8222.9 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 8223.5 | 8234.7 | 11.2 |
| 3162 | Communications Blackout | 8 | completed | 8245.9 | 8249.6 | 3.7 |
| 3160 | Cornered Prey | 8 | completed | 8250.2 | 8320.0 | 69.8 |
| 3507 | Chua Troubles | 9 | completed | 8355.0 | 8356.2 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 8359.5 | 8387.6 | 28.1 |
| 5714 | Turn Up the Heat | 9 | completed | 8388.3 | 8649.4 | 261.1 |
| 5758 | Mitey Infestation | 9 | completed | 8650.7 | 8881.6 | 230.8 |
| 5752 | Breaking Eggs | 9 | completed | 8884.1 | 8961.0 | 76.9 |
| 5751 | Venom Sacs | 9 | completed | 8961.7 | 9151.6 | 189.9 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 9166.6 | 9222.3 | 55.7 |
| 5693 | Into the Lab Below | 9 | completed | 9248.0 | 9301.8 | 53.8 |
| 5698 | Terminite Tissue Trial | 9 | completed | 9302.6 | 9462.1 | 159.4 |
| 5694 | Fragments of the Past | 9 | completed | 9488.6 | 9561.2 | 72.6 |
| 5695 | Powering the Fail-Safe | 9 | completed | 9561.8 | 9648.0 | 86.2 |
| 5696 | Terminated! | 9 | completed | 9648.7 | 9719.5 | 70.8 |
| 5625 | Small Modifications | 9 | completed | 9721.1 | 9861.2 | 140.2 |
| 5626 | The Carnivorizor | 9 | completed | 9861.9 | 9907.2 | 45.4 |
| 5627 | Rogue Razortails | 9 | completed | 9908.1 | 9942.8 | 34.7 |
| 5628 | Huge Success! | 9 | completed | 9943.5 | 10022.1 | 78.6 |
| 7016 |  | 9 | completed | 10079.3 | 10115.7 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 10117.0 | 10195.0 | 78.1 |
| 6887 | Out For Lunch | 9 | completed | 10195.7 | 10247.1 | 51.5 |
| 6888 | Kill Them All... for Science | 9 | completed | 10256.7 | 10590.2 | 333.4 |
| 6891 | Bug Zapper | 9 | completed | 10591.0 | 10611.0 | 19.9 |
| 6892 | Pincer Business | 9 | completed | 10611.8 | 10635.1 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 10635.7 | 10736.9 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 10750.1 | 10833.0 | 82.8 |
| 6598 | A Bad Snog | 9 | completed | 10853.2 | 11265.2 | 412.0 |
| 6893 | Egg-Septional Coordination | 9 | completed | 11307.1 | 11376.8 | 69.6 |
| 6908 | Exciting Discoveries | 10 | completed | 11406.9 | 11453.4 | 46.6 |
| 6910 | The Datacube Tells All | 10 | completed | 11454.1 | 11797.7 | 343.6 |
| 6911 | Creepy Origins | 10 | completed | 11798.3 | 11882.6 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 11883.2 | 12037.3 | 154.1 |
| 6913 | Seeing is Believing | 10 | completed | 12037.9 | 12239.2 | 201.3 |
| 6916 | Ultrasonic Barriers | 10 | completed | 12245.0 | 12489.4 | 244.4 |
| 6914 | Security Protocol | 10 | completed | 12490.0 | 12802.4 | 312.4 |
| 6915 | Antiquities Below the Soil | 10 | completed | 12804.5 | 12985.1 | 180.6 |
| 6917 | Power It Up | 10 | completed | 12986.2 | 13111.3 | 125.1 |
| 6918 | Unnatural Selection | 10 | completed | 13169.5 | 13618.7 | 449.2 |
| 9764 | [Dungeon] Protogames Preparations | 10 | completed | 13620.0 | 13620.6 | 0.6 |
| 5509 | Hearts and Minds and Wings | 10 | completed | 13635.9 | 13637.8 | 1.8 |
| 5510 | Diplomatic Preparations | 10 | completed | 13638.4 | 13927.2 | 288.8 |
| 5511 | Hostile Negotiations | 10 | completed | 13927.9 | 14002.6 | 74.7 |
| 5512 | Rescue the Emissaries | 10 | completed | 14003.5 | 14022.9 | 19.4 |
| 5517 | Autarka's Response | 10 | completed | 14023.5 | 14206.1 | 182.5 |
| 5519 | Picking up the Pieces  | 10 | completed | 14206.8 | 14309.4 | 102.6 |
| 5513 | Challenge the Strongest | 10 | accepted | 14328.4 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5865 Lost in the Fog | the objective didn't advance in three tries | activate [26417]; objective text: "Sabotage Exile Drop Pod Landing Beacons"; progress 1/3 after 3 attempts (0 s last) |  |
| event_not_started | 1 |  | a public event didn't start on arrival | public event 163 (The Iron Sentry (Levian Bay, Greyshore)) didn't start on arrival: its units alive within the radius [25992] (of [25992]); events in the zone %{} |  |
| equip_refused | 1 |  | an equipment move was refused | item 16572 (bag 2) to equipped slot 17: ServerItemError 6B0000000000000023000000 |  |
| objective_stuck | 1 | 6591 The Face of Justice | the objective didn't advance in three tries | kill [51440]; objective text: "Bring $(creature=30256) to justice"; progress 0/1 after 3 attempts (0 s last) |  |
| server_alert | 1 |  | the server raised an alert | [Alert] zone 1387/1: no tick for 22 s |  |
| server_alert | 1 |  | the server raised an alert | [Alert] zone 22/1: no tick for 22 s |  |

## Counters

- action_set_updates: 7
- activations: 256
- amps_taken: 9
- bags_equipped: 2
- bags_full: 38
- cast_refused_0x35: 175
- cast_refused_0xB6: 105
- cast_refused_0xD: 15
- casts: 3331
- client_packets_received: 196742
- combat_log_entries: 9225
- csi_answered: 31
- deaths: 7
- doors: 45
- equipped_upgrades: 16
- events_not_started: 1
- fight_notes: 7
- fight_seconds: 2047
- fight_secs_died: 0
- fight_secs_futile: 64
- fight_secs_goal: 12
- fight_secs_killed: 1971
- fights_died: 1
- fights_futile: 6
- fights_goal: 2
- fights_killed: 292
- fights_unfinished: 9
- group_quests_skipped: 9
- holdouts_ended: 3
- holocrypt_wakes: 5
- items_discarded: 186
- items_sold: 63
- junk_deleted: 139
- kills: 292
- loot_granted: 610
- loot_offered: 610
- objective_attempts: 214
- path_missions_completed: 3
- path_missions_tried: 3
- position_resyncs: 1
- quest_abilities_granted: 6
- quest_abilities_removed: 6
- quest_ability_casts: 11
- quests_completed: 124
- repairs: 1
- retreats: 3
- server_warnings_by_tag: {'Alert': 2, 'Terrain': 2, 'ZoneMap': 2}
- spells_started: 8939
- teleports: 37
- time_combat_s: 2223
- time_dialog_s: 80
- time_housekeeping_s: 52
- time_loot_s: 240
- time_overhead_s: 352
- time_pump_s: 14242
- time_recover_s: 629
- time_side_s: 138
- time_stuck_s: 50
- time_travel_s: 10061
- time_using_s: 680
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 288
- xp_kill: 14464
- xp_kill_events: 303
- xp_other: 76
- xp_quest: 33914
- xp_rest_bonus: 0
- zone_changes: 260

## Follow-up findings (bot revision 9 follow-up, commit 9)

- Rests stopped at cap_90_s: 0; of them under 5% health gained: 0. "rest stalled:" notes: 0.
- Quests watched for this batch: 3777 not taken, 4982 not taken, 4944 not taken, 4743 not taken, 4951 not taken, 3769 not taken.
- Holdouts (attempt results, in order): 1261: success; 1356: success; 1361: success.
- Final level 12, deaths 7, time_recover_s 629.
- Blockers: objective_stuck q5865 o8995; event_not_started qNone oNone; equip_refused qNone oNone; objective_stuck q6591 o10256; server_alert qNone oNone; server_alert qNone oNone.
