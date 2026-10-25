# Day one: esper (Dominion), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `973098ef` |
| Race | human |
| Start | veteran |
| Result | stopped, level 12 of 15 |
| Runtime | 14451.5 s (budget 14400 s) |
| Quests | 114 completed of 118 attempted |
| Deaths | 16 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=dominion DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 8.6 |
| 4 | 980.7 |
| 5 | 2892.5 |
| 6 | 3889.5 |
| 7 | 4898.1 |
| 8 | 6243.7 |
| 9 | 8199.3 |
| 10 | 9794.8 |
| 11 | 11033.9 |
| 12 | 14164.7 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6780 | Lighting the Way | 3 | completed | 12.8 | 183.2 | 170.4 |
| 5856 | Find Artemis Zin | 3 | completed | 183.7 | 386.8 | 203.0 |
| 5857 | Eldan Insecurity | 3 | completed | 387.5 | 491.7 | 104.2 |
| 5867 | Rerouting Power | 3 | completed | 492.2 | 632.7 | 140.5 |
| 5868 | Enter the Station | 3 | completed | 633.3 | 690.4 | 57.1 |
| 6789 | Introduction to the Caretaker | 3 | completed | 691.0 | 692.4 | 1.4 |
| 6142 | What Is Dead May Never Spy | 3 | completed | 693.5 | 724.3 | 30.8 |
| 6171 | Stand and Deliver | 3 | completed | 750.5 | 775.5 | 25.0 |
| 8963 | Eldan Transmitter  | 3 | completed | 811.6 | 812.1 | 0.6 |
| 10140 | The Cube of Knowledge | 3 | completed | 859.6 | 860.2 | 0.6 |
| 5858 | Eldan Excavation | 3 | completed | 877.7 | 980.5 | 102.8 |
| 8967 | The Wealthy Bones | 3 | completed | 982.0 | 982.5 | 0.6 |
| 5859 | Seizing Control | 4 | accepted | 983.7 |  |  |
| 5860 | Automated Repairs | 4 | completed | 1602.9 | 1756.4 | 153.5 |
| 8964 | Girrok Ate My Status Report | 5 | completed | 1795.1 | 1795.7 | 0.6 |
| 9165 | The Amenities of Lightreach | 5 | completed | 2277.8 | 2412.0 | 134.2 |
| 3395 | A Skull Without a Home | 6 | completed | 2413.6 | 2432.8 | 19.2 |
| 3320 | The Bloodfeast | 6 | completed | 2433.4 | 2438.5 | 5.1 |
| 5796 | Enhanced Interrogation | 6 | completed | 2445.7 | 2453.5 | 7.8 |
| 9875 | Bloodfire Village Amenities | 6 | completed | 2460.5 | 2518.2 | 57.6 |
| 3165 | Bloodrush | 6 | completed | 2523.7 | 2870.9 | 347.2 |
| 6489 | Sanguine Sanctity | 6 | completed | 2893.3 | 2909.0 | 15.7 |
| 5420 | Fights of Passage | 6 | completed | 2909.6 | 2912.6 | 2.9 |
| 3295 | Survival of the Fittest | 6 | completed | 2927.2 | 2972.2 | 45.0 |
| 3167 | Scent of Blood | 6 | completed | 2989.1 | 3107.7 | 118.6 |
| 3170 | Blood for Blood | 6 | completed | 3108.3 | 3140.2 | 32.0 |
| 5600 | The Watchers of Deradune | 6 | completed | 3167.0 | 3192.1 | 25.1 |
| 3177 | Garr Wrestler | 6 | completed | 3220.4 | 3606.3 | 385.9 |
| 6785 | Boon of Hydris | 6 | completed | 3607.5 | 3629.9 | 22.3 |
| 6602 | First Impressions | 6 | completed | 3677.5 | 3697.0 | 19.5 |
| 6603 | Lightreach Mission | 6 | completed | 3697.6 | 4222.8 | 525.2 |
| 6607 | Heightened Security | 6 | completed | 3712.2 | 3884.2 | 172.0 |
| 6608 | Building Up the Mission | 6 | completed | 3895.8 | 4153.8 | 258.0 |
| 6609 | Mysteries from the Lake | 6 | completed | 4166.3 | 4212.5 | 46.2 |
| 6604 | Vigilance | 6 | completed | 4227.8 | 4316.2 | 88.4 |
| 6605 | Against All Odds | 6 | completed | 4316.8 | 4426.7 | 109.9 |
| 6606 | Recognition of Faith | 6 | completed | 4441.5 | 4551.8 | 110.3 |
| 10074 | Support Training: Healing | 6 | accepted | 4597.4 |  |  |
| 6610 | Glitterfur Assistance | 6 | completed | 4610.9 | 4817.9 | 207.0 |
| 6611 | Hunter and Shiny Gatherer | 6 | completed | 4837.4 | 4898.1 | 60.7 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4899.5 | 4902.2 | 2.7 |
| 3297 | Eaten! | 7 | completed | 4912.2 | 4985.8 | 73.5 |
| 3316 | Blasphemous Moodies | 7 | completed | 5011.4 | 5053.8 | 42.4 |
| 3302 | Mojo Moodies | 7 | completed | 5054.4 | 5305.5 | 251.1 |
| 3304 | Tamolo's Necromojo | 7 | completed | 5306.1 | 5489.1 | 183.0 |
| 5799 | The Staff and the Shaman | 7 | completed | 5490.0 | 5532.7 | 42.7 |
| 5444 | Explosive Mammodin | 7 | completed | 5577.2 | 5639.6 | 62.5 |
| 3179 | Totem Raider | 7 | completed | 5648.8 | 5695.0 | 46.2 |
| 6334 | Surface-to-Air | 7 | completed | 5752.5 | 5805.1 | 52.6 |
| 6485 | Unstable Accelerite | 7 | completed | 5879.2 | 5949.4 | 70.2 |
| 6593 | Spirits To Tend | 7 | completed | 5985.8 | 6038.5 | 52.8 |
| 6592 | Mouths To Feed  | 7 | completed | 6044.2 | 6243.6 | 199.4 |
| 6594 | Hearts To Grow | 7 | completed | 6257.3 | 6289.8 | 32.5 |
| 6779 | No Refunds | 7 | completed | 6324.5 | 6338.7 | 14.2 |
| 6601 | Veggie Launcher | 7 | completed | 6339.3 | 6384.6 | 45.3 |
| 6807 | Before the Storm | 7 | completed | 6435.4 | 6447.7 | 12.3 |
| 6587 | All In Good Faith | 7 | completed | 6448.3 | 6541.1 | 92.8 |
| 6588 | Fair Trade | 7 | completed | 6542.0 | 6714.8 | 172.8 |
| 6589 | Treacherous Territory | 7 | completed | 6770.5 | 6772.5 | 1.9 |
| 6590 | The Cruel and the Credulous | 7 | completed | 6773.1 | 6871.8 | 98.7 |
| 6591 | The Face of Justice | 7 | completed | 6872.4 | 6947.0 | 74.6 |
| 6600 | The Weight of Victory | 7 | completed | 6971.2 | 6971.8 | 0.6 |
| 6584 | Tracking Mistclaw | 8 | completed | 6988.2 | 7070.5 | 82.3 |
| 6582 | Dangerous Highlands | 8 | completed | 7071.3 | 7361.4 | 290.1 |
| 6583 | The Tooth that Bites Last  | 8 | completed | 7363.0 | 7444.6 | 81.6 |
| 6581 | Better Than This | 8 | completed | 7446.6 | 7523.7 | 77.1 |
| 6599 | Shrine of the Masters | 8 | completed | 7555.6 | 7556.2 | 0.6 |
| 6575 | A Healing Hand | 8 | completed | 7557.5 | 7679.3 | 121.8 |
| 6577 | Unfortunate Force | 8 | accepted | 7679.9 |  |  |
| 6576 | The Storm's Power | 8 | completed | 7680.6 | 7869.2 | 188.6 |
| 6580 | More than Clay Jars | 8 | completed | 7871.3 | 7985.9 | 114.6 |
| 6579 | Fragments are Better than Nothing | 8 | completed | 7988.3 | 8160.0 | 171.7 |
| 5501 | Dark Moodie Magic | 8 | completed | 8161.8 | 8169.6 | 7.8 |
| 3369 | Clanlord Makaza | 8 | completed | 8180.9 | 8199.3 | 18.3 |
| 5943 | Scout Jagged Rock | 8 | completed | 8200.5 | 8264.0 | 63.5 |
| 5606 | Soften Them Up | 8 | completed | 8264.7 | 8478.9 | 214.2 |
| 5607 | Capture the Mercenary | 8 | completed | 8479.7 | 8528.8 | 49.1 |
| 5608 | What's Mine is Mine | 8 | completed | 8554.9 | 8679.0 | 124.1 |
| 3163 | A Captive Audience | 8 | completed | 8705.1 | 8710.2 | 5.1 |
| 3347 | Arrival of the Luminai | 8 | completed | 8710.9 | 8722.1 | 11.3 |
| 3162 | Communications Blackout | 8 | completed | 8733.3 | 8737.1 | 3.8 |
| 3160 | Cornered Prey | 8 | completed | 8737.7 | 8807.8 | 70.1 |
| 3507 | Chua Troubles | 9 | completed | 8843.0 | 8844.2 | 1.2 |
| 5692 | Terminite Containment | 9 | completed | 8847.5 | 8875.8 | 28.3 |
| 5714 | Turn Up the Heat | 9 | completed | 8876.6 | 9186.2 | 309.6 |
| 5758 | Mitey Infestation | 9 | completed | 9187.6 | 9444.3 | 256.7 |
| 5752 | Breaking Eggs | 9 | completed | 9446.9 | 9523.8 | 76.9 |
| 5751 | Venom Sacs | 9 | completed | 9524.4 | 9807.9 | 283.5 |
| 5697 | When the Gooing Gets Tough | 9 | completed | 9822.8 | 9878.5 | 55.7 |
| 5693 | Into the Lab Below | 9 | completed | 9904.2 | 9957.8 | 53.6 |
| 5698 | Terminite Tissue Trial | 9 | completed | 9958.5 | 10181.6 | 223.1 |
| 5694 | Fragments of the Past | 9 | completed | 10208.2 | 10280.7 | 72.5 |
| 5695 | Powering the Fail-Safe | 9 | completed | 10281.3 | 10367.4 | 86.1 |
| 5696 | Terminated! | 9 | completed | 10368.0 | 10438.8 | 70.8 |
| 5625 | Small Modifications | 9 | completed | 10440.2 | 10629.3 | 189.1 |
| 5626 | The Carnivorizor | 9 | completed | 10629.9 | 10675.2 | 45.3 |
| 5627 | Rogue Razortails | 9 | completed | 10676.0 | 10710.6 | 34.6 |
| 5628 | Huge Success! | 9 | completed | 10711.2 | 10800.2 | 89.0 |
| 7016 |  | 9 | completed | 10857.4 | 10893.9 | 36.4 |
| 6890 | Lost In The Woods | 9 | completed | 10895.1 | 10973.1 | 78.0 |
| 6887 | Out For Lunch | 9 | completed | 10973.7 | 11025.2 | 51.4 |
| 6888 | Kill Them All... for Science | 9 | completed | 11034.9 | 11442.4 | 407.5 |
| 6891 | Bug Zapper | 9 | completed | 11443.2 | 11463.0 | 19.8 |
| 6892 | Pincer Business | 9 | completed | 11463.8 | 11487.1 | 23.3 |
| 6889 | Better, Faster, Stronger | 9 | completed | 11487.8 | 11589.0 | 101.2 |
| 6597 | Raving Ravenok | 9 | completed | 11602.3 | 11685.0 | 82.7 |
| 6598 | A Bad Snog | 9 | completed | 11705.2 | 12184.2 | 478.9 |
| 6893 | Egg-Septional Coordination | 9 | completed | 12226.7 | 12296.5 | 69.8 |
| 6908 | Exciting Discoveries | 10 | completed | 12326.7 | 12373.2 | 46.5 |
| 6910 | The Datacube Tells All | 10 | completed | 12373.8 | 12665.7 | 291.9 |
| 6911 | Creepy Origins | 10 | completed | 12666.3 | 12750.7 | 84.3 |
| 6912 | Lost in Translation | 10 | completed | 12751.3 | 12905.6 | 154.3 |
| 6913 | Seeing is Believing | 10 | completed | 12925.3 | 13233.4 | 308.1 |
| 6916 | Ultrasonic Barriers | 10 | completed | 13239.1 | 13502.6 | 263.5 |
| 6914 | Security Protocol | 10 | completed | 13522.3 | 13738.4 | 216.1 |
| 6915 | Antiquities Below the Soil | 10 | completed | 13759.8 | 13979.3 | 219.5 |
| 6917 | Power It Up | 10 | completed | 13999.2 | 14164.7 | 165.4 |
| 6918 | Unnatural Selection | 10 | accepted | 14242.0 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 5859 Seizing Control | the objective didn't advance in three tries | {:mixed, [], [25986, 25988, 28883, 50920]}; objective text: "Collect $m(vitem=22) from Eldan Constructs"; progress 2/5 after 3 attempts (0 s last) |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1261 (type 0, object 183) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1356 (type 0, object 207) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1361 (type 0, object 208) not completed |  |
| no_heal | 4 |  |  | no healing ability in the action set [19102, 19019, 19022, 28756, 19136] |  |
| objective_stuck | 1 | 10074 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 6577 Unfortunate Force | the objective didn't advance in three tries | kill []; objective text: "Kill Stormseeker Pell"; progress 0/1000 after 3 attempts (0 s last) |  |
| server_alert | 1 |  | the server raised an alert | [Alert] zone 22/1: no tick for 9 s |  |

## Counters

- action_set_in_combat: 3
- action_set_updates: 6
- activations: 232
- amps_taken: 8
- bags_equipped: 1
- bags_full: 31
- cast_refused_0x33: 148
- cast_refused_0xB6: 312
- cast_refused_0xD: 2
- casts: 2921
- client_packets_received: 168447
- combat_log_entries: 4680
- creatures_avoided: 5
- csi_answered: 31
- deaths: 16
- doors: 44
- equipped_upgrades: 18
- events_finished: 1
- events_joined: 1
- fight_notes: 17
- fight_seconds: 3063
- fight_secs_died: 223
- fight_secs_futile: 68
- fight_secs_killed: 2712
- fight_secs_timeout: 60
- fights_died: 11
- fights_futile: 5
- fights_killed: 232
- fights_timeout: 1
- fights_unfinished: 17
- group_quests_skipped: 9
- heals_cast: 39
- holdouts_ended: 3
- holocrypt_wakes: 12
- items_discarded: 168
- items_sold: 53
- junk_deleted: 122
- kills: 232
- loot_granted: 483
- loot_offered: 485
- objective_attempts: 193
- path_missions_tried: 3
- position_resyncs: 1
- quest_abilities_granted: 3
- quest_abilities_removed: 3
- quest_ability_casts: 8
- quests_completed: 114
- repairs: 2
- repairs_refused: 1
- rest_heals: 58
- retreats: 10
- server_warnings_by_tag: {'Ability': 3, 'Alert': 1, 'MoveCheck': 1, 'Repair': 1, 'Terrain': 1, 'ZoneMap': 2}
- shields_cast: 16
- spells_started: 7448
- teleports: 49
- time_combat_s: 3193
- time_dialog_s: 74
- time_housekeeping_s: 47
- time_loot_s: 196
- time_overhead_s: 210
- time_pump_s: 14258
- time_recover_s: 1040
- time_side_s: 82
- time_stuck_s: 242
- time_travel_s: 8997
- time_using_s: 612
- training_room_entries: 1
- turn_in_room_made: 0
- vacuums: 227
- xp_kill: 11036
- xp_kill_events: 237
- xp_other: 502
- xp_quest: 31326
- xp_rest_bonus: 0
- zone_changes: 243
