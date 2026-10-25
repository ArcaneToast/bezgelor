# Day one: esper (Exile), strict mode, 2026-10-24

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `973098ef` |
| Race | human |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 14407.5 s (budget 14400 s) |
| Quests | 112 completed of 121 attempted |
| Deaths | 26 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_FACTION=exile DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=14400 DAY_ONE_TARGET_LEVEL=15 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 5.8 |
| 4 | 857.5 |
| 5 | 2413.7 |
| 6 | 4021.6 |
| 7 | 4949.6 |
| 8 | 7249.6 |
| 9 | 9031.6 |
| 10 | 11143.7 |
| 11 | 13969.0 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 18.8 | 211.3 | 192.5 |
| 3667 | The Tower | 3 | completed | 212.0 | 219.3 | 7.3 |
| 3486 | Empowered Tower | 3 | completed | 219.8 | 358.9 | 139.1 |
| 8961 | Wreckage Refuge | 3 | completed | 375.4 | 375.9 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 392.7 | 393.3 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 427.7 | 428.2 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 448.6 | 449.2 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 449.8 | 857.5 | 407.7 |
| 3741 | Scattered Supplies | 4 | completed | 860.0 | 947.4 | 87.5 |
| 3886 | Fiery Distraction | 4 | achieved | 948.2 |  |  |
| 3797 | Securing the Area | 4 | completed | 1136.0 | 1312.3 | 176.3 |
| 4526 | Spatial Anomaly | 4 | completed | 1317.3 | 1426.3 | 109.0 |
| 3712 | Final Farewell | 4 | completed | 1445.6 | 1446.2 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 1446.9 | 1447.4 | 0.6 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 1497.1 | 1497.7 | 0.6 |
| 3487 | Shellshock! | 5 | accepted | 1498.8 |  |  |
| 3781 | Captives of the Dominion | 5 | completed | 2223.0 | 2278.9 | 55.8 |
| 8962 | A Banner Day | 5 | completed | 2303.1 | 2303.6 | 0.6 |
| 6680 | Nature's Nightlight | 6 | completed | 2752.0 | 2854.7 | 102.7 |
| 9087 | Touring Woodhaven | 6 | completed | 2899.8 | 2936.8 | 37.0 |
| 8860 | The Protectors of Celestion | 6 | completed | 2955.0 | 4876.0 | 1921.0 |
| 6679 | Flower Brigade | 6 | completed | 3050.6 | 3449.9 | 399.4 |
| 6674 | Catch and Release | 6 | completed | 3496.6 | 3557.2 | 60.6 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 3572.1 | 3633.9 | 61.8 |
| 6671 | A Fiery Escape | 6 | completed | 3638.5 | 3858.6 | 220.1 |
| 6670 | Reclaiming Greenbough | 6 | completed | 3859.2 | 4021.6 | 162.3 |
| 6672 | Greenbough Guardian | 6 | completed | 4022.2 | 4178.1 | 155.9 |
| 6673 | Firefighting | 6 | completed | 4178.7 | 4326.4 | 147.7 |
| 6805 | Journey to Woodhaven | 6 | completed | 4338.4 | 4489.0 | 150.6 |
| 10072 | Support Training: Healing | 6 | accepted | 4490.2 |  |  |
| 6677 | Restoring the Balance | 6 | completed | 4503.7 | 4629.4 | 125.7 |
| 6678 | Dear to My Heart | 6 | completed | 4670.1 | 4678.4 | 8.4 |
| 4949 | Tree Hugger | 6 | completed | 4679.6 | 4697.0 | 17.4 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 4702.9 | 4717.1 | 14.2 |
| 4541 | Troublesome Tremors | 6 | completed | 4717.7 | 4774.1 | 56.4 |
| 3777 | By Leaps and Bounds | 6 | completed | 4774.7 | 4801.4 | 26.7 |
| 4544 | Sweep and Clear | 6 | completed | 4806.6 | 4844.9 | 38.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 4852.6 | 4858.5 | 5.9 |
| 10073 | Support Training: Healing | 6 | accepted | 4862.5 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 4877.2 | 4878.4 | 1.2 |
| 5410 | Serve and Protect | 6 | completed | 4879.0 | 4894.0 | 15.0 |
| 3780 | Deadstar Annihilation | 6 | completed | 4894.6 | 5102.8 | 208.2 |
| 4520 | Tremor Ridge Kidnappings | 6 | accepted | 5126.1 |  |  |
| 4948 | Release the Hounds  | 6 | completed | 5472.9 | 5566.1 | 93.2 |
| 8953 | The Algoroc Accord | 6 | completed | 5592.0 | 5601.3 | 9.3 |
| 9164 | Touring Tremor Ridge | 6 | completed | 5609.1 | 5666.7 | 57.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 5682.4 | 5709.9 | 27.5 |
| 5317 | An Eye for the Color | 6 | completed | 5724.7 | 5739.4 | 14.6 |
| 4519 | Protostar SOS | 7 | completed | 5745.0 | 5802.9 | 57.9 |
| 4525 | Repairing the Core | 7 | completed | 5803.5 | 5858.9 | 55.3 |
| 4528 | Bots Can't Swim | 7 | completed | 5859.8 | 5941.4 | 81.6 |
| 4527 | Irradiated Creatures | 7 | completed | 5942.0 | 6049.7 | 107.7 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 6053.3 | 6169.8 | 116.4 |
| 4536 | Yeti Extermination | 7 | completed | 6170.7 | 6285.9 | 115.2 |
| 4946 | Dragged Off.... | 7 | completed | 6294.7 | 6377.1 | 82.4 |
| 3792 | Trapped | 7 | completed | 6378.3 | 6558.1 | 179.8 |
| 4951 | Weapons of War | 7 | completed | 6563.9 | 6664.3 | 100.3 |
| 6619 | The Watcher's Way | 7 | completed | 6665.5 | 6754.6 | 89.1 |
| 6618 | Sanctuary Enshrined | 7 | completed | 6755.2 | 6844.5 | 89.3 |
| 6620 | Predators and Prey | 7 | completed | 6845.1 | 7245.6 | 400.5 |
| 6621 | Tools of the Trade | 7 | completed | 7250.2 | 7303.1 | 52.9 |
| 6625 | Flush the Ambush | 7 | completed | 7325.4 | 7513.8 | 188.5 |
| 6624 | Composing a Toxoid | 7 | completed | 7514.5 | 7703.3 | 188.8 |
| 6623 | Stitched Together | 7 | completed | 7706.4 | 7741.1 | 34.8 |
| 6628 | A Heralded Horn | 7 | completed | 7803.7 | 7950.1 | 146.5 |
| 6629 | Watcher's Warning | 7 | completed | 7950.8 | 8125.0 | 174.2 |
| 9025 | An Explorer's Delicacy | 7 | completed | 8153.4 | 8154.0 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 8155.2 | 8206.4 | 51.2 |
| 6797 | Tampered Signals | 8 | completed | 8210.7 | 8233.3 | 22.6 |
| 6622 | Preyfinder's Demise | 8 | completed | 8233.9 | 8256.2 | 22.3 |
| 6659 | A Visit to the Doctor | 8 | completed | 8282.5 | 8283.7 | 1.2 |
| 6660 | Information Extraction | 8 | completed | 8284.3 | 8298.5 | 14.1 |
| 6661 | Moodie Necropsy | 8 | completed | 8299.1 | 8377.7 | 78.6 |
| 6662 | Grave Robbery | 8 | completed | 8378.4 | 8497.2 | 118.8 |
| 6663 | Relic Calling | 8 | completed | 8498.0 | 8624.7 | 126.7 |
| 6668 | Science Lesson | 8 | completed | 8631.6 | 8642.0 | 10.5 |
| 6666 | Bad Vibes | 8 | completed | 8644.7 | 8773.2 | 128.5 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 8787.4 | 8828.8 | 41.4 |
| 6667 | Moodoo Voodoo | 8 | completed | 8829.4 | 9121.4 | 291.9 |
| 4971 | Marooned | 8 | completed | 9173.2 | 9186.2 | 13.0 |
| 3786 | Technical Difficulties | 8 | completed | 9305.1 | 9393.2 | 88.1 |
| 4952 | DRED Reckoning | 8 | completed | 9393.8 | 9579.7 | 185.8 |
| 3785 | Unwelcome Guests | 8 | completed | 9580.3 | 9680.0 | 99.7 |
| 3765 | He's the Brains | 8 | completed | 9680.6 | 9874.1 | 193.4 |
| 3766 | They're Back! | 8 | completed | 9874.8 | 9938.4 | 63.5 |
| 3782 | Dead Silence | 8 | completed | 9939.0 | 10007.9 | 68.9 |
| 3769 | Up, Up, and Away | 8 | completed | 10028.6 | 10106.2 | 77.6 |
| 4538 | Expensive Diet | 8 | completed | 10154.2 | 10297.1 | 142.9 |
| 3770 | Finish Him! | 8 | accepted | 10336.6 |  |  |
| 3771 | Disturbing Data | 8 | completed | 10425.0 | 10518.7 | 93.7 |
| 4714 | Miner Savior | 9 | completed | 10548.2 | 10666.3 | 118.1 |
| 5024 | Rotten Roan | 9 | completed | 10702.0 | 10798.6 | 96.7 |
| 3912 | Roan Killers | 9 | accepted | 10818.3 |  |  |
| 4764 | A Noble Deed | 9 | completed | 11093.0 | 11098.9 | 6.0 |
| 4780 | Sizing Up the Situation | 9 | completed | 11099.6 | 11105.8 | 6.3 |
| 5234 | Alerting the Judge | 9 | completed | 11106.5 | 11110.8 | 4.3 |
| 4784 | The Justice Assembly | 9 | completed | 11111.7 | 11143.5 | 31.9 |
| 4789 | The Next Steps | 9 | completed | 11144.5 | 11173.3 | 28.8 |
| 4786 | An Explosive Disruption | 9 | completed | 11174.1 | 11216.5 | 42.4 |
| 4705 | Vigilante Justice | 9 | completed | 11217.4 | 11256.2 | 38.8 |
| 4707 | An Emergency of Granok Proportions | 9 | completed | 11259.5 | 11260.2 | 0.7 |
| 4713 | Medical Mishap | 9 | completed | 11261.0 | 11437.4 | 176.4 |
| 5021 | Fire and Forget | 9 | completed | 11455.8 | 11513.7 | 57.9 |
| 4109 | Stop the Drilling | 9 | completed | 11520.3 | 11588.5 | 68.1 |
| 7022 | Herbal Remedy | 9 | completed | 11590.0 | 11738.4 | 148.4 |
| 7357 | Trials of a Matria | 9 | completed | 11752.5 | 11764.9 | 12.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 11765.7 | 11879.0 | 113.3 |
| 7024 | Sylvan Test of Courage | 9 | accepted | 11879.8 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 12007.0 | 12133.3 | 126.3 |
| 6999 | Hijunga Defenses | 9 | completed | 12153.1 | 12458.7 | 305.6 |
| 7000 | Rowsdower at Stake | 9 | completed | 12459.5 | 12577.4 | 117.9 |
| 7002 | Breaking Free | 9 | completed | 12590.5 | 12715.3 | 124.8 |
| 7055 | Wayfarer's Passage | 9 | completed | 12778.3 | 12883.0 | 104.7 |
| 7003 | Swapping Troubles | 9 | completed | 12958.5 | 13091.5 | 133.0 |
| 7004 | Biting Back | 9 | completed | 13112.2 | 13371.2 | 259.0 |
| 7005 | Risky Riches | 9 | completed | 13415.5 | 13888.7 | 473.2 |
| 7006 | On to Sylvan Glade | 9 | completed | 13890.0 | 13898.3 | 8.2 |
| 6968 | Gather the Crew | 10 | completed | 13911.6 | 13969.0 | 57.3 |
| 6969 | Making Contact | 10 | completed | 13988.9 | 14178.2 | 189.2 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 14198.0 | 14371.9 | 173.9 |
| 6970 | Follow the Data | 10 | accepted | 14372.7 |  |  |
| 6665 | Vegging Out | 8 | offered |  |  |  |
| 5284 | Mining Opportunity | 8 | offered |  |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| turn_in_refused | 1 | 3886 Fiery Distraction | the server didn't complete the quest | no ServerQuestStateChange Completed |  |
| objective_stuck | 1 | 3487 Shellshock! | the objective didn't advance in three tries | activate [11251]; objective text: "Overload $m(creature=11251)"; progress 3/4 after 3 attempts (13 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 34 (type 0, object 13) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| no_heal | 8 |  |  | no healing ability in the action set [19102, 19019, 19022, 28756, 19136] |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#158](https://github.com/jrimmer/bezgelor/issues/158) |
| objective_stuck | 1 | 4520 Tremor Ridge Kidnappings | the objective didn't advance in three tries | activate [20263]; objective text: "Rescue $(creature=20264)"; progress 0/1 after 3 attempts (0 s last) | [#96](https://github.com/jrimmer/bezgelor/issues/96) |
| accept_refused | 1 | 6665 Vegging Out | the server didn't accept the quest | no ServerQuestStateChange Accepted from Ashrynn Strongstem (30524) |  |
| accept_refused | 1 | 5284 Mining Opportunity | the server didn't accept the quest | no ServerQuestStateChange Accepted from "Loftite" Pike (21146) |  |
| no_live_target | 3 | 3770  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13147] near their spawns in world 930 |  |
| objective_stuck | 1 | 3770 Finish Him! | the objective didn't advance in three tries | kill [13147]; objective text: "Kill $(creature=13147)"; progress 0/1 after 3 attempts (5 s last) |  |
| objective_stuck | 1 | 3912 Roan Killers | the objective didn't advance in three tries | kill [20992]; objective text: "Kill $m(creature=20992)"; progress 0/4 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 7024 Sylvan Test of Courage | the objective didn't advance in three tries | kill [33560]; objective text: "Kill $(creature=33560)"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_in_combat: 100
- action_set_updates: 4
- activations: 240
- amps_taken: 0
- bags_equipped: 1
- bags_full: 17
- cast_refused_0x33: 95
- cast_refused_0xB6: 191
- cast_refused_0xD: 4
- cast_refused_0xF: 9
- casts: 2182
- client_packets_received: 160448
- combat_log_entries: 4833
- csi_answered: 30
- deaths: 26
- equipped_upgrades: 18
- events_finished: 1
- events_joined: 1
- fight_notes: 13
- fight_seconds: 2319
- fight_secs_died: 27
- fight_secs_futile: 142
- fight_secs_killed: 2150
- fights_died: 4
- fights_futile: 9
- fights_killed: 186
- fights_unfinished: 13
- group_quests_skipped: 7
- heals_cast: 103
- holdouts_ended: 3
- holocrypt_wakes: 13
- item_uses: 9
- items_discarded: 96
- items_sold: 55
- junk_deleted: 71
- kills: 186
- loot_granted: 379
- loot_offered: 387
- move_corrections: 3
- objective_attempts: 227
- path_missions_tried: 3
- position_resyncs: 19
- quest_abilities_granted: 12
- quest_abilities_removed: 12
- quest_ability_casts: 36
- quests_completed: 112
- repairs: 3
- rest_heals: 118
- retreats: 9
- server_warnings_by_tag: {'Ability': 100, 'Challenge': 5, 'MoveCheck': 11, 'Quest': 2, 'Terrain': 2, 'ZoneMap': 4}
- shields_cast: 15
- spells_started: 6858
- teleports: 57
- time_combat_s: 2422
- time_dialog_s: 140
- time_housekeeping_s: 49
- time_loot_s: 157
- time_overhead_s: 514
- time_pump_s: 14237
- time_recover_s: 2232
- time_side_s: 41
- time_stuck_s: 187
- time_travel_s: 7920
- time_using_s: 933
- training_room_entries: 2
- turn_in_room_made: 0
- vacuums: 184
- xp_kill: 6484
- xp_kill_events: 201
- xp_other: 532
- xp_quest: 25372
- xp_rest_bonus: 0
- zone_changes: 228
