# Day one: esper (Exile, aurin), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `ace437ff` |
| Race | aurin |
| Start | veteran |
| Result | stopped, level 11 of 15 |
| Runtime | 7260.4 s (budget 7200 s) |
| Quests | 104 completed of 117 attempted |
| Deaths | 19 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=7200 LIMIT_HEAVY=1 LIMIT_TIMEOUT=300m DAY_ONE_CLASSES=esper DAY_ONE_RACE=aurin ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.9 |
| 4 | 984.2 |
| 5 | 1717.7 |
| 6 | 2052.4 |
| 7 | 2379.7 |
| 8 | 3316.4 |
| 9 | 4457.4 |
| 10 | 5204.6 |
| 11 | 6338.1 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6296 | Nature's Uprising | 3 | completed | 6.6 | 127.6 | 121.0 |
| 8804 | The Arboretum | 3 | accepted | 128.1 |  |  |
| 8978 | Trampled Under Hoof | 3 | completed | 524.8 | 525.3 | 0.6 |
| 10137 | Crazy Experiments | 3 | completed | 526.4 | 526.9 | 0.6 |
| 8970 | Perils of Alchemy | 3 | completed | 527.8 | 528.3 | 0.6 |
| 8977 | For the Glory of the Dominion | 5 | completed | 529.7 | 530.2 | 0.6 |
| 6680 | Nature's Nightlight | 6 | completed | 979.8 | 984.2 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 985.3 | 990.9 | 5.6 |
| 8860 | The Protectors of Celestion | 6 | completed | 991.8 | 2738.4 | 1746.7 |
| 6679 | Flower Brigade | 6 | completed | 995.3 | 1473.2 | 477.9 |
| 6674 | Catch and Release | 6 | completed | 1474.2 | 1496.7 | 22.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1497.4 | 1514.1 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 1514.7 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1519.2 | 1522.0 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1522.9 | 1717.7 | 194.8 |
| 6677 | Restoring the Balance | 6 | completed | 1718.4 | 1741.0 | 22.6 |
| 4949 | Tree Hugger | 6 | completed | 1742.4 | 1764.6 | 22.2 |
| 4948 | Release the Hounds  | 6 | completed | 1765.6 | 1776.3 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 1777.0 | 1787.2 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1787.8 | 1788.5 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1789.0 | 1800.0 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | completed | 1800.6 | 1913.7 | 113.1 |
| 8953 | The Algoroc Accord | 6 | completed | 1914.4 | 1915.0 | 0.6 |
| 3780 | Deadstar Annihilation | 6 | completed | 1915.6 | 1990.6 | 75.1 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1991.2 | 2047.6 | 56.4 |
| 4523 | Local Loftite Discoveries | 6 | completed | 2048.1 | 2052.4 | 4.2 |
| 10043 | Support Training: Healing | 6 | accepted | 2052.9 |  |  |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 2116.1 | 2120.7 | 4.6 |
| 9452 | Venture into Algoroc! | 6 | completed | 2123.4 | 2124.7 | 1.3 |
| 9164 | Touring Tremor Ridge | 6 | completed | 2125.3 | 2130.0 | 4.7 |
| 5317 | An Eye for the Color | 6 | completed | 2130.9 | 2131.8 | 0.8 |
| 4519 | Protostar SOS | 7 | completed | 2132.3 | 2133.4 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 2134.0 | 2145.0 | 11.1 |
| 4528 | Bots Can't Swim | 7 | completed | 2145.6 | 2153.1 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 2153.7 | 2242.1 | 88.4 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 2242.9 | 2257.5 | 14.6 |
| 4536 | Yeti Extermination | 7 | completed | 2258.1 | 2337.7 | 79.6 |
| 4946 | Dragged Off.... | 7 | completed | 2338.3 | 2352.4 | 14.1 |
| 4951 | Weapons of War | 7 | completed | 2353.7 | 2361.9 | 8.2 |
| 6619 | The Watcher's Way | 7 | completed | 2363.2 | 2366.7 | 3.5 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2367.3 | 2379.7 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 2380.4 | 2737.8 | 357.4 |
| 6621 | Tools of the Trade | 7 | completed | 2739.0 | 2754.3 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 2755.1 | 2767.5 | 12.4 |
| 6628 | A Heralded Horn | 7 | completed | 2768.4 | 2805.5 | 37.1 |
| 6629 | Watcher's Warning | 7 | completed | 2806.1 | 2934.2 | 128.1 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2935.1 | 2935.6 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2936.9 | 2967.7 | 30.8 |
| 6797 | Tampered Signals | 8 | completed | 2968.3 | 2981.1 | 12.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 2981.7 | 3010.3 | 28.6 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | completed | 3011.1 | 3316.4 | 305.2 |
| 6659 | A Visit to the Doctor | 8 | completed | 3317.2 | 3318.5 | 1.3 |
| 6660 | Information Extraction | 8 | completed | 3319.2 | 3330.5 | 11.3 |
| 6661 | Moodie Necropsy | 8 | completed | 3331.1 | 3341.0 | 9.9 |
| 6662 | Grave Robbery | 8 | completed | 3341.6 | 3350.2 | 8.5 |
| 6663 | Relic Calling | 8 | completed | 3350.7 | 3373.2 | 22.4 |
| 6668 | Science Lesson | 8 | completed | 3373.8 | 3379.2 | 5.4 |
| 6666 | Bad Vibes | 8 | completed | 3379.8 | 3386.8 | 7.0 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 3387.6 | 3390.3 | 2.6 |
| 6667 | Moodoo Voodoo | 8 | accepted | 3390.9 |  |  |
| 6665 | Vegging Out | 8 | completed | 3693.1 | 3733.3 | 40.2 |
| 4971 | Marooned | 8 | completed | 3734.7 | 3739.5 | 4.8 |
| 5284 | Mining Opportunity | 8 | completed | 3740.3 | 3740.8 | 0.6 |
| 3786 | Technical Difficulties | 8 | completed | 3741.9 | 3756.8 | 14.9 |
| 4952 | DRED Reckoning | 8 | accepted | 3757.4 |  |  |
| 3771 | Disturbing Data | 8 | completed | 3790.3 | 3804.5 | 14.2 |
| 3785 | Unwelcome Guests | 8 | completed | 3805.1 | 3888.6 | 83.5 |
| 3765 | He's the Brains | 8 | accepted | 3889.2 |  |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | accepted | 3984.3 |  |  |
| 4538 | Expensive Diet | 8 | completed | 4217.6 | 4366.9 | 149.3 |
| 3782 | Dead Silence | 8 | completed | 4367.9 | 4369.8 | 1.9 |
| 4714 | Miner Savior | 9 | completed | 4370.7 | 4457.4 | 86.7 |
| 5024 | Rotten Roan | 9 | completed | 4458.2 | 4469.1 | 10.9 |
| 3912 | Roan Killers | 9 | completed | 4469.7 | 4657.1 | 187.4 |
| 4764 | A Noble Deed | 9 | completed | 4657.7 | 4661.5 | 3.8 |
| 4780 | Sizing Up the Situation | 9 | completed | 4662.1 | 4662.6 | 0.6 |
| 5234 | Alerting the Judge | 9 | completed | 4663.2 | 4663.8 | 0.6 |
| 4109 | Stop the Drilling | 9 | completed | 4664.8 | 4678.6 | 13.8 |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | accepted | 4680.0 |  |  |
| 6998 | Gargantuan Tale | 9 | completed | 4960.4 | 4982.5 | 22.2 |
| 6999 | Hijunga Defenses | 9 | completed | 4983.1 | 5119.1 | 135.9 |
| 7000 | Rowsdower at Stake | 9 | completed | 5119.7 | 5129.6 | 9.9 |
| 7002 | Breaking Free | 9 | completed | 5130.2 | 5139.4 | 9.2 |
| 7055 | Wayfarer's Passage | 9 | completed | 5140.4 | 5142.6 | 2.2 |
| 7022 | Herbal Remedy | 9 | completed | 5144.0 | 5150.7 | 6.7 |
| 7357 | Trials of a Matria | 9 | completed | 5151.3 | 5152.6 | 1.3 |
| 7023 | Sylvan Test of Spirit | 9 | completed | 5153.1 | 5172.2 | 19.1 |
| 7024 | Sylvan Test of Courage | 9 | completed | 5172.8 | 5204.6 | 31.7 |
| 7025 | Sylvan Test of Heart | 9 | accepted | 5205.3 |  |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | completed | 5537.5 | 5538.1 | 0.6 |
| 6968 | Gather the Crew | 10 | completed | 5538.8 | 5557.3 | 18.4 |
| 6969 | Making Contact | 10 | completed | 5557.8 | 5573.2 | 15.3 |
| 6974 | Of Augmentation and Aggression | 10 | completed | 5573.8 | 5644.2 | 70.4 |
| 6970 | Follow the Data | 10 | completed | 5644.8 | 5662.5 | 17.6 |
| 6971 | A Taste of Augmentation | 10 | completed | 5663.1 | 5688.8 | 25.7 |
| 6972 | Caretaker Showdown | 10 | accepted | 5689.4 |  |  |
| 6975 | GOOPed! | 10 | completed | 5694.2 | 5856.3 | 162.1 |
| 6973 | Careful Pickings | 10 | completed | 5858.5 | 5870.6 | 12.1 |
| 5034 | The Lurking Terror | 10 | completed | 5872.8 | 5911.5 | 38.7 |
| 4723 | Thieving Skeech | 10 | completed | 5913.0 | 5926.5 | 13.5 |
| 3915 | A Freebot Puzzle | 10 | completed | 5927.4 | 5979.2 | 51.9 |
| 4711 | Prohibition | 10 | completed | 6000.5 | 6052.3 | 51.8 |
| 3927 | The War On Slush | 10 | completed | 6071.9 | 6218.8 | 146.9 |
| 3925 | Slushed Away | 10 | completed | 6219.4 | 6370.2 | 150.8 |
| 8857 | Crushing the Crowes | 10 | completed | 6370.8 | 6371.4 | 0.6 |
| 4718 | Rummage for Clues | 10 | completed | 6372.2 | 6403.0 | 30.8 |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | completed | 6422.9 | 6598.0 | 175.1 |
| 5408 | A Grim Inquisition | 11 | completed | 6599.4 | 6751.3 | 151.9 |
| 4737 | Freedom at Any Cost | 11 | completed | 6751.9 | 6782.4 | 30.5 |
| 4741 | Breakout | 11 | completed | 6802.0 | 6807.7 | 5.7 |
| 4029 | Choppin' Down Stumpkins | 11 | completed | 6808.4 | 6934.6 | 126.2 |
| 4743 | Fiery Vengeance | 11 | accepted | 6935.3 |  |  |
| 7616 | Corrupted Reconnaissance | 11 | accepted | 7030.3 |  |  |
| 7617 | Rockridge Rascals | 11 | completed | 7111.4 | 7156.6 | 45.1 |
| 7618 | Small But Effective | 11 | completed | 7157.2 | 7160.3 | 3.2 |
| 7627 | Cat Burglary | 11 | completed | 7160.9 | 7178.0 | 17.0 |
| 8842 | Invading Arachnids | 11 | accepted | 7179.3 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_place | 3 | 8804  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 1477 of world 990 | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 8804 The Arboretum | the objective didn't advance in three tries | {:zone, 1477}; objective text: "Gain access to Exo-Lab 71"; progress 0/1 after 3 attempts (0 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 8804 The Arboretum | the objective didn't advance in three tries | activate [36254, 36173]; objective text: "Gather $m(vitem=383)"; progress 0/8 after 3 attempts (129 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1513 (type 0, object 245) not completed |  |
| holdout_not_finished | 1 |  | a holdout didn't end | holdout at {-518, -946, -3646} didn't end |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1514 (type 0, object 246) not completed |  |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 188/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| teleport_failed | 3 | 10043  | a GM teleport was refused | interacting with teleporter 71123 gave no ServerChangeWorld | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | {:training_room, 4821}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (20 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10043  | a creature the quest needs has no spawn in the world data | no spawn of [70967] ("M.A.C.") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| spell_not_known | 3 | 6667  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 46291 (base 30283): not on the quest tracker, not in the ability list | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 6667 Moodoo Voodoo | the objective didn't advance in three tries | {:spell, 46291, [30233, 30242, 30252, 30262, 30925, 31680, 45586, 61457, 61425]}; objective text: "Use the Fear Fetish to scare Moodies"; progress 0/5 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 4952  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [18957] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18957]; objective text: "Kill $(creature=18957)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 4952  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [18958] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 4952 DRED Reckoning | the objective didn't advance in three tries | kill [18958]; objective text: "Kill $(creature=18958)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 4952 DRED Reckoning | only blocked or optional objectives were left | objectives left: #0 7010 (type 2), #1 7011 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| no_live_target | 3 | 3765  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [13081] near their spawns in world 51 | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3765 He's the Brains | the objective didn't advance in three tries | kill [13081]; objective text: "Kill $(creature=13081)"; progress 0/1 after 3 attempts (5 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 3765 He's the Brains | only blocked or optional objectives were left | objectives left: #0 4848 (type 2) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 3889 WANTED: Demonclaw [GROUP 2+] | the objective didn't advance in three tries | kill [13639]; objective text: "Find and kill $(creature=13639)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 3889 WANTED: Demonclaw [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 5057 (type 2) |  |
| objective_stuck | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | the objective didn't advance in three tries | kill [32894]; objective text: "Kill $(creature=32894)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7001 WANTED: Gormash the Lopp-Crusher [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 12705 (type 2) |  |
| objective_stuck | 1 | 7025 Sylvan Test of Heart | the objective didn't advance in three tries | activate [32586, 32587, 32588, 32589, 33608, 33609, 33133]; objective text: ""; progress 0/5 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 7025 Sylvan Test of Heart | the objective didn't advance in three tries | activate [32581]; objective text: ""; progress 0/5 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7025 Sylvan Test of Heart | only blocked or optional objectives were left | objectives left: #3 12833 (type 5), #4 12834 (type 5) |  |
| objective_stuck | 1 | 6972 Caretaker Showdown | the objective didn't advance in three tries | activate []; objective text: "Destroy the $m(creature=33721)"; progress 0/2 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 4743 Fiery Vengeance | the objective didn't advance in three tries | activate [17397, 17398, 17399]; objective text: "Burn the Cartel's Slaver Shacks"; progress 0/3 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 4743 Fiery Vengeance | only blocked or optional objectives were left | objectives left: #0 6553 (type 14), #1 7616 (type 12), #2 7617 (type 12), #3 7618 (type 12) |  |
| unsupported_objective | 1 | 7616 Corrupted Reconnaissance | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: "Find $(creature=37320)"; progress 0/1 after 1 attempts (0 s last) |  |
| no_live_target | 3 | 7616  | no live creature of the objective near its spawns (dead, despawned or never spawned) | no live [37320] near their spawns in world 51 |  |
| objective_stuck | 1 | 7616 Corrupted Reconnaissance | the objective didn't advance in three tries | kill [37320]; objective text: "Kill $(creature=37320)"; progress 0/1 after 3 attempts (5 s last) |  |

## Counters

- action_set_updates: 6
- activations: 316
- amps_taken: 8
- bags_full: 145
- cast_refused_0x33: 189
- cast_refused_0xB6: 253
- casts: 3926
- client_packets_received: 143968
- combat_log_entries: 6349
- csi_answered: 31
- deaths: 19
- equipped_upgrades: 7
- events_finished: 1
- events_joined: 1
- fight_notes: 40
- fight_seconds: 4343
- fight_secs_died: 36
- fight_secs_futile: 371
- fight_secs_killed: 3156
- fight_secs_timeout: 780
- fights_died: 2
- fights_futile: 28
- fights_killed: 200
- fights_timeout: 13
- fights_unfinished: 43
- heals_cast: 605
- holdouts_ended: 2
- junk_deleted: 28
- kills: 200
- loot_granted: 424
- loot_offered: 442
- objective_attempts: 275
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 48
- quest_abilities_removed: 10
- quest_ability_casts: 24
- quests_completed: 104
- repairs: 3
- rest_heals: 92
- retreats: 10
- server_warnings_by_tag: {'Challenge': 6, 'Instance': 3}
- shields_cast: 36
- spells_started: 9757
- teleports: 69
- time_combat_s: 4446
- time_dialog_s: 68
- time_housekeeping_s: 9
- time_loot_s: 177
- time_overhead_s: 272
- time_pump_s: 7157
- time_recover_s: 1127
- time_side_s: 164
- time_stuck_s: 1421
- time_travel_s: 223
- time_using_s: 776
- vacuums: 194
- xp_kill: 10401
- xp_kill_events: 228
- xp_other: 841
- xp_quest: 28153
- xp_rest_bonus: 0
- zone_changes: 212
