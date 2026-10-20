# Day one: spellslinger (Exile), strict mode, 2026-10-19

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `eb46f339` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 14460.4 s (budget 14400 s) |
| Quests | 126 completed of 135 attempted |
| Deaths | 43 |

## Reproduce

```bash
DAY_ONE_CLASSES=spellslinger DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.9 |
| 4 | 727.8 |
| 5 | 1319.9 |
| 6 | 1625.1 |
| 7 | 2711.0 |
| 8 | 3709.0 |
| 9 | 6015.3 |
| 10 | 8805.2 |
| 11 | 10841.2 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 6.8 | 243.0 | 236.2 |
| 8961 | Wreckage Refuge | 3 | completed | 243.9 | 244.4 | 0.6 |
| 3667 | The Tower | 3 | completed | 245.2 | 247.2 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 247.8 | 345.2 | 97.4 |
| 10138 | Stormy Weather | 3 | completed | 346.0 | 346.5 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 347.4 | 348.0 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 348.9 | 349.4 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 350.0 | 727.8 | 377.8 |
| 3741 | Scattered Supplies | 4 | completed | 728.5 | 737.1 | 8.6 |
| 3886 | Fiery Distraction | 4 | completed | 737.7 | 744.0 | 6.3 |
| 3797 | Securing the Area | 4 | completed | 744.5 | 947.3 | 202.7 |
| 4526 | Spatial Anomaly | 4 | completed | 948.0 | 950.0 | 2.0 |
| 3673 | Contact with Thayd | 4 | completed | 950.8 | 955.8 | 5.0 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 956.7 | 957.2 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 958.2 | 958.8 | 0.6 |
| 3487 | Shellshock! | 5 | completed | 959.5 | 1418.0 | 458.5 |
| 3963 | More Important Than Revenge | 5 | completed | 1418.6 | 1421.3 | 2.8 |
| 3781 | Captives of the Dominion | 5 | completed | 1422.1 | 1426.5 | 4.4 |
| 8962 | A Banner Day | 5 | completed | 1427.4 | 1428.0 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 1429.0 | 1430.0 | 1.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 1430.5 | 1565.6 | 135.1 |
| 9153 | A Widow's Closure | 4 | completed | 1566.8 | 1567.4 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 1568.6 | 1618.2 | 49.7 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1618.8 | 1619.5 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1620.1 | 1625.1 | 5.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1625.7 |  |  |
| 5317 | An Eye for the Color | 6 | completed | 2196.4 | 2197.2 | 0.8 |
| 8953 | The Algoroc Accord | 6 | completed | 2197.8 | 2198.4 | 0.6 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 2199.0 | 2233.8 | 34.8 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2234.4 | 2247.6 | 13.2 |
| 10043 | Support Training: Healing | 6 | accepted | 2248.2 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2269.7 | 2275.1 | 5.4 |
| 6680 | Nature's Nightlight | 6 | completed | 2277.8 | 2282.3 | 4.5 |
| 9087 | Touring Woodhaven | 6 | completed | 2283.3 | 2289.0 | 5.7 |
| 8860 | The Protectors of Celestion | 6 | completed | 2289.9 | 2852.6 | 562.7 |
| 6679 | Flower Brigade | 6 | completed | 2293.4 | 2682.3 | 388.9 |
| 6674 | Catch and Release | 6 | completed | 2683.4 | 2703.5 | 20.2 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 2704.2 | 2711.0 | 6.9 |
| 6671 | A Fiery Escape | 6 | completed | 2711.8 | 2742.8 | 31.0 |
| 6670 | Reclaiming Greenbough | 6 | completed | 2743.6 | 2838.7 | 95.1 |
| 6672 | Greenbough Guardian | 6 | completed | 2839.4 | 2844.8 | 5.4 |
| 6673 | Firefighting | 6 | completed | 2845.4 | 2851.4 | 6.0 |
| 6805 | Journey to Woodhaven | 6 | completed | 2853.8 | 2861.5 | 7.7 |
| 6677 | Restoring the Balance | 6 | completed | 2862.7 | 2891.5 | 28.8 |
| 6678 | Dear to My Heart | 6 | completed | 2892.7 | 2894.5 | 1.8 |
| 4948 | Release the Hounds  | 6 | completed | 2895.8 | 2900.5 | 4.8 |
| 4544 | Sweep and Clear | 6 | completed | 2901.2 | 2909.2 | 8.0 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2909.9 | 2914.8 | 4.9 |
| 9452 | Venture into Algoroc! | 6 | completed | 2916.1 | 2917.3 | 1.2 |
| 4519 | Protostar SOS | 7 | completed | 2918.0 | 2919.1 | 1.1 |
| 4525 | Repairing the Core | 7 | completed | 2919.7 | 2924.9 | 5.2 |
| 4528 | Bots Can't Swim | 7 | completed | 2925.5 | 2948.2 | 22.7 |
| 4527 | Irradiated Creatures | 7 | completed | 2948.9 | 3246.0 | 297.1 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 3265.8 | 3311.0 | 45.2 |
| 4536 | Yeti Extermination | 7 | completed | 3311.6 | 3365.3 | 53.7 |
| 4946 | Dragged Off.... | 7 | completed | 3385.0 | 3429.3 | 44.3 |
| 3792 | Trapped | 7 | completed | 3449.6 | 3710.3 | 260.7 |
| 4951 | Weapons of War | 7 | completed | 3711.5 | 7441.1 | 3729.6 |
| 6619 | The Watcher's Way | 7 | completed | 3712.7 | 3716.3 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 3716.9 | 3729.4 | 12.5 |
| 6620 | Predators and Prey | 7 | completed | 3730.0 | 4224.8 | 494.8 |
| 6621 | Tools of the Trade | 7 | completed | 4225.4 | 4232.3 | 7.0 |
| 6625 | Flush the Ambush | 7 | accepted | 4233.2 |  |  |
| 6624 | Composing a Toxoid | 7 | completed | 4379.5 | 4883.4 | 503.9 |
| 6623 | Stitched Together | 7 | completed | 4884.9 | 4896.2 | 11.4 |
| 6628 | A Heralded Horn | 7 | completed | 4897.9 | 4927.7 | 29.8 |
| 6629 | Watcher's Warning | 7 | completed | 4928.3 | 5718.5 | 790.1 |
| 9025 | An Explorer's Delicacy | 7 | completed | 5738.4 | 5758.0 | 19.6 |
| 6626 | End of the Elders | 8 | completed | 5778.2 | 5872.4 | 94.1 |
| 6797 | Tampered Signals | 8 | completed | 5892.0 | 5955.5 | 63.5 |
| 6622 | Preyfinder's Demise | 8 | completed | 5956.1 | 5980.9 | 24.8 |
| 6659 | A Visit to the Doctor | 8 | completed | 5981.8 | 5983.0 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 5983.6 | 5994.7 | 11.1 |
| 6661 | Moodie Necropsy | 8 | completed | 5995.3 | 6005.5 | 10.2 |
| 6662 | Grave Robbery | 8 | completed | 6006.1 | 6015.3 | 9.2 |
| 6663 | Relic Calling | 8 | completed | 6016.0 | 6044.0 | 27.9 |
| 6668 | Science Lesson | 8 | completed | 6044.7 | 6051.1 | 6.4 |
| 6666 | Bad Vibes | 8 | completed | 6051.9 | 6075.8 | 23.9 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 6076.9 | 6080.0 | 3.1 |
| 6667 | Moodoo Voodoo | 8 | accepted | 6080.7 |  |  |
| 6665 | Vegging Out | 8 | completed | 6728.1 | 6765.7 | 37.6 |
| 4971 | Marooned | 8 | completed | 6767.1 | 6769.2 | 2.1 |
| 5284 | Mining Opportunity | 8 | completed | 6770.2 | 6771.1 | 0.9 |
| 3786 | Technical Difficulties | 8 | completed | 6772.4 | 6779.2 | 6.9 |
| 4952 | DRED Reckoning | 8 | completed | 6780.0 | 6943.2 | 163.2 |
| 3785 | Unwelcome Guests | 8 | completed | 6963.0 | 7440.4 | 477.4 |
| 3765 | He's the Brains | 8 | completed | 7441.9 | 7855.3 | 413.4 |
| 3766 | They're Back! | 8 | accepted | 7856.0 |  |  |
| 3769 | Up, Up, and Away | 8 | accepted | 7857.2 |  |  |
| 4538 | Expensive Diet | 8 | completed | 7858.7 | 8458.1 | 599.4 |
| 3782 | Dead Silence | 8 | completed | 8478.4 | 8518.6 | 40.3 |
| 3771 | Disturbing Data | 8 | accepted | 8538.9 |  |  |
| 4714 | Miner Savior | 9 | completed | 8598.0 | 8742.1 | 144.1 |
| 5024 | Rotten Roan | 9 | completed | 8761.9 | 8805.2 | 43.3 |
| 3912 | Roan Killers | 9 | completed | 8825.0 | 9819.6 | 994.6 |
| 4764 | A Noble Deed | 9 | completed | 9820.4 | 9822.5 | 2.1 |
| 4780 | Sizing Up the Situation | 9 | completed | 9823.2 | 9824.0 | 0.7 |
| 5234 | Alerting the Judge | 9 | completed | 9824.7 | 9825.7 | 0.9 |
| 4784 | The Justice Assembly | 9 | completed | 9826.4 | 9830.8 | 4.3 |
| 4789 | The Next Steps | 9 | completed | 9831.6 | 9832.6 | 1.1 |
| 4786 | An Explosive Disruption | 9 | completed | 9833.4 | 9839.3 | 5.9 |
| 4705 | Vigilante Justice | 9 | completed | 9840.1 | 9969.9 | 129.8 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 9989.9 | 10009.6 | 19.7 |
| 4713 | Medical Mishap | 9 | completed | 10029.4 | 10255.6 | 226.1 |
| 5021 | Fire and Forget | 9 | completed | 10275.4 | 10318.3 | 42.9 |
| 4109 | Stop the Drilling | 9 | completed | 10319.7 | 10363.2 | 43.5 |
| 7022 | Herbal Remedy | 9 | completed | 10384.5 | 10442.0 | 57.5 |
| 7357 | Trials of a Matria | 9 | completed | 10442.7 | 10444.4 | 1.7 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 10445.2 | 10459.5 | 14.4 |
| 7024 | Sylvan Test of Courage | 9 | completed | 10460.4 | 10490.1 | 29.8 |
| 7025 | Sylvan Test of Heart | 9 | completed | 10490.9 | 10574.9 | 84.0 |
| 8759 | Crowning Ceremony | 9 | completed | 10575.7 | 10577.7 | 2.0 |
| 6998 | Gargantuan Tale | 9 | completed | 10579.2 | 10583.0 | 3.8 |
| 6999 | Hijunga Defenses | 9 | completed | 10583.8 | 11107.5 | 523.7 |
| 7000 | Rowsdower at Stake | 9 | completed | 11127.4 | 11191.1 | 63.7 |
| 7002 | Breaking Free | 9 | completed | 11211.0 | 11259.9 | 48.9 |
| 7055 | Wayfarer's Passage | 9 | completed | 11261.1 | 11263.7 | 2.5 |
| 7003 | Swapping Troubles | 9 | completed | 11265.0 | 11274.3 | 9.4 |
| 7004 | Biting Back | 9 | completed | 11275.2 | 11743.7 | 468.5 |
| 7005 | Risky Riches | 9 | completed | 11763.8 | 11813.8 | 50.0 |
| 7006 | On to Sylvan Glade | 9 | completed | 11834.3 | 11874.6 | 40.4 |
| 7590 | Meet the Explorers Union | 10 | completed | 11894.4 | 11914.2 | 19.8 |
| 6968 | Gather the Crew | 10 | completed | 11934.1 | 12043.0 | 109.0 |
| 6969 | Making Contact | 10 | completed | 12062.8 | 12207.1 | 144.2 |
| 6974 | Of Augmentation and Aggression | 10 | accepted | 12226.9 |  |  |
| 6975 | GOOPed! | 10 | completed | 12865.5 | 13465.7 | 600.3 |
| 6970 | Follow the Data | 10 | completed | 13485.6 | 13613.2 | 127.7 |
| 6971 | A Taste of Augmentation | 10 | completed | 13633.1 | 13699.5 | 66.4 |
| 6972 | Caretaker Showdown | 10 | completed | 13719.5 | 13754.6 | 35.2 |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 13755.5 | 13756.3 | 0.7 |
| 6973 | Careful Pickings | 10 | completed | 13757.7 | 13765.2 | 7.5 |
| 8813 | In Memory | 10 | completed | 13766.5 | 13772.8 | 6.3 |
| 5034 | The Lurking Terror | 10 | completed | 13774.2 | 13843.6 | 69.4 |
| 4719 | Beyond the Realm of Medicine | 10 | completed | 13863.4 | 13924.0 | 60.5 |
| 4785 | Emergency Extraction | 10 | accepted | 13943.8 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (189 s last) |  |
| teleport_failed | 1 | 10043  | a GM teleport was refused | interacting with teleporter 71123 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10043  | a creature the quest needs has no spawn in the world data | no spawn of [70967] ("M.A.C.") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| quest_item_missing | 3 | 4951  |  | the quest's item 12635 is not in the bags |  |
| objective_stuck | 1 | 4951 Weapons of War | the objective didn't advance in three tries | {:use_item, 12635, [20794, 20795, 20796, 20797, 20798, 21278, 13081, 18957, 18958, 13636, 61548, 30637, 30638, 30639, 37281, 37282, 37283]}; objective text: "Test loftite grenades on Dominion forces"; progress 0/6 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6625 Flush the Ambush | the objective didn't advance in three tries | kill [30600]; objective text: "Kill $m(creature=30600)"; progress 2/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:mixed, [], [30300]}; objective text: "Collect $(vitem=145)"; progress 0/3 after 3 attempts (228 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 34608 (base 20578): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 34608, []}; objective text: "Construct the Moodie Fear Fetish"; progress 0/1 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| unsupported_objective | 1 | 3766 They're Back! | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Look to the sky"; progress 0/1 after 1 attempts (0 s last) |  |
| quest_item_missing | 3 | 3769  |  | the quest's item 6938 is not in the bags |  |
| objective_stuck | 1 | 3769 Up, Up, and Away | the objective didn't advance in three tries | {:use_item, 6938, [20794, 20795, 20798]}; objective text: "Use the railgun on Dominion Analysts, Researchers, and Scientists"; progress 0/5 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3771 Disturbing Data | the objective didn't advance in three tries | activate [13096]; objective text: "Recover designs from $m(creature=13096)"; progress 0/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 6974 Of Augmentation and Aggression | the objective didn't advance in three tries | kill [32789, 32790, 32791, 32792, 33785, 33786]; objective text: "Kill Augmented Aurin and Mordesh"; progress 0/1000 after 3 attempts (184 s last) |  |

## Counters

- action_set_dead_retry: 7
- action_set_in_combat: 254
- action_set_updates: 3
- activations: 297
- amps_taken: 0
- bags_full: 218
- cast_refused_0xD: 1
- cast_refused_0xF: 15
- casts: 3714
- client_packets_received: 240946
- combat_log_entries: 13351
- creatures_avoided: 8
- csi_answered: 31
- deaths: 43
- equipped_upgrades: 1
- fight_notes: 34
- fight_seconds: 4155
- fight_secs_died: 297
- fight_secs_futile: 189
- fight_secs_killed: 3669
- fights_died: 25
- fights_futile: 9
- fights_killed: 240
- fights_unfinished: 34
- group_quests_skipped: 8
- holocrypt_wakes: 35
- junk_deleted: 7
- kills: 240
- loot_granted: 470
- loot_offered: 483
- objective_attempts: 279
- quest_abilities_granted: 35
- quest_abilities_removed: 9
- quest_ability_casts: 43
- quests_completed: 126
- repairs: 8
- repairs_refused: 3
- retreats: 29
- server_warnings_by_tag: {'Ability': 261, 'Challenge': 5, 'Instance': 1, 'Repair': 3, 'Terrain': 1}
- shields_cast: 181
- spells_started: 17630
- teleports: 111
- time_combat_s: 4323
- time_dialog_s: 82
- time_housekeeping_s: 46
- time_loot_s: 221
- time_overhead_s: 230
- time_pump_s: 14225
- time_recover_s: 8555
- time_stuck_s: 1987
- time_travel_s: 477
- time_using_s: 525
- vacuums: 212
- xp_kill: 9930
- xp_kill_events: 274
- xp_other: 578
- xp_quest: 30915
- xp_rest_bonus: 0
- zone_changes: 292
