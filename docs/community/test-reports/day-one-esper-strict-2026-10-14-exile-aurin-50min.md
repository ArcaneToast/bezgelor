# Day one: esper (Exile, aurin), strict mode, 2026-10-14

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `194fb8c8` |
| Race | aurin |
| Start | veteran |
| Result | stopped, level 8 of 15 |
| Runtime | 3060.4 s (budget 3000 s) |
| Quests | 52 completed of 59 attempted |
| Deaths | 6 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_RACE=aurin DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=3000 DAY_ONE_ORACLE=0 mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 2.9 |
| 4 | 844.0 |
| 5 | 1634.1 |
| 6 | 1853.5 |
| 7 | 2345.6 |
| 8 | 2935.8 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 6296 | Nature's Uprising | 3 | completed | 5.2 | 108.4 | 103.2 |
| 8804 | The Arboretum | 3 | accepted | 108.9 |  |  |
| 8978 | Trampled Under Hoof | 3 | completed | 516.2 | 516.8 | 0.6 |
| 10137 | Crazy Experiments | 3 | completed | 517.6 | 518.2 | 0.6 |
| 8970 | Perils of Alchemy | 3 | completed | 519.0 | 519.6 | 0.6 |
| 8977 | For the Glory of the Dominion | 5 | completed | 520.9 | 521.5 | 0.6 |
| 6680 | Nature's Nightlight | 6 | completed | 839.5 | 843.9 | 4.4 |
| 9087 | Touring Woodhaven | 6 | completed | 845.1 | 850.8 | 5.6 |
| 8860 | The Protectors of Celestion | 6 | completed | 851.6 | 2345.6 | 1494.0 |
| 6679 | Flower Brigade | 6 | completed | 855.1 | 1372.1 | 517.0 |
| 6674 | Catch and Release | 6 | completed | 1373.1 | 1395.6 | 22.5 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1396.4 | 1413.1 | 16.7 |
| 6671 | A Fiery Escape | 6 | accepted | 1413.6 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1418.2 | 1421.0 | 2.8 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1422.0 | 1611.0 | 189.0 |
| 6677 | Restoring the Balance | 6 | completed | 1611.5 | 1634.1 | 22.6 |
| 4949 | Tree Hugger | 6 | completed | 1635.6 | 1656.4 | 20.8 |
| 4948 | Release the Hounds  | 6 | completed | 1657.4 | 1668.1 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 1668.8 | 1679.0 | 10.2 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1679.7 | 1680.3 | 0.6 |
| 4541 | Troublesome Tremors | 6 | completed | 1680.9 | 1691.8 | 11.0 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1692.4 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 1707.1 | 1707.7 | 0.6 |
| 3780 | Deadstar Annihilation | 6 | completed | 1708.3 | 1776.3 | 68.0 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1776.8 | 1828.4 | 51.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1829.0 | 1833.2 | 4.2 |
| 5317 | An Eye for the Color | 6 | completed | 1834.0 | 1834.9 | 0.8 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1835.5 | 1840.2 | 4.7 |
| 4519 | Protostar SOS | 7 | completed | 1840.8 | 1841.9 | 1.0 |
| 4525 | Repairing the Core | 7 | completed | 1842.5 | 1853.5 | 11.1 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 1854.6 | 1859.1 | 4.5 |
| 10072 | Support Training: Healing | 6 | accepted | 1861.8 |  |  |
| 9452 | Venture into Algoroc! | 6 | completed | 1870.6 | 1871.9 | 1.3 |
| 4528 | Bots Can't Swim | 7 | completed | 1873.2 | 1880.7 | 7.5 |
| 4527 | Irradiated Creatures | 7 | completed | 1881.3 | 1963.3 | 82.0 |
| 4530 | Protostar Pure Loftite Survey | 7 | completed | 1964.1 | 2016.7 | 52.6 |
| 4536 | Yeti Extermination | 7 | accepted | 2036.3 |  |  |
| 4946 | Dragged Off.... | 7 | completed | 2129.6 | 2143.4 | 13.8 |
| 4951 | Weapons of War | 7 | completed | 2144.8 | 2152.9 | 8.1 |
| 6619 | The Watcher's Way | 7 | completed | 2154.2 | 2157.8 | 3.5 |
| 6618 | Sanctuary Enshrined | 7 | completed | 2158.4 | 2170.7 | 12.4 |
| 6620 | Predators and Prey | 7 | completed | 2171.3 | 2344.9 | 173.5 |
| 6621 | Tools of the Trade | 7 | completed | 2346.4 | 2361.6 | 15.2 |
| 6623 | Stitched Together | 7 | completed | 2362.4 | 2374.8 | 12.4 |
| 6628 | A Heralded Horn | 7 | completed | 2375.7 | 2411.2 | 35.6 |
| 6629 | Watcher's Warning | 7 | completed | 2411.8 | 2530.0 | 118.1 |
| 9025 | An Explorer's Delicacy | 7 | completed | 2530.9 | 2531.4 | 0.6 |
| 6626 | End of the Elders | 8 | completed | 2532.8 | 2558.3 | 25.5 |
| 6797 | Tampered Signals | 8 | completed | 2558.9 | 2571.6 | 12.8 |
| 6622 | Preyfinder's Demise | 8 | completed | 2572.2 | 2592.8 | 20.6 |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | accepted | 2593.7 |  |  |
| 6660 | Information Extraction | 8 | completed | 2864.9 | 2876.2 | 11.3 |
| 6661 | Moodie Necropsy | 8 | completed | 2876.8 | 2886.7 | 10.0 |
| 6662 | Grave Robbery | 8 | completed | 2887.3 | 2895.8 | 8.5 |
| 6663 | Relic Calling | 8 | completed | 2896.4 | 2922.1 | 25.7 |
| 6668 | Science Lesson | 8 | completed | 2922.7 | 2928.1 | 5.5 |
| 6666 | Bad Vibes | 8 | completed | 2928.8 | 2935.8 | 7.0 |
| 6669 | Dance, Moodie, Dance | 8 | completed | 2936.6 | 2939.3 | 2.6 |
| 6667 | Moodoo Voodoo | 8 | accepted | 2939.9 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_place | 3 | 8804  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 1477 of world 990 | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 8804 The Arboretum | the objective didn't advance in three tries | {:zone, 1477}; objective text: "Gain access to Exo-Lab 71"; progress 0/1 after 3 attempts (0 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| objective_stuck | 1 | 8804 The Arboretum | the objective didn't advance in three tries | activate [36254, 36173]; objective text: "Gather $m(vitem=383)"; progress 0/8 after 3 attempts (136 s last) | [#342](https://github.com/jrimmer/bezgelor/issues/342) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1513 (type 0, object 245) not completed |  |
| holdout_not_finished | 1 |  | a holdout didn't end | holdout at {-518, -946, -3646} didn't end |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 1514 (type 0, object 246) not completed |  |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 188/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) |  |
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (0 s last) |  |
| no_heal | 3 |  |  | no healing ability in the action set [19102, 19019, 19022, 28756, 19136] |  |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (1 s last) |  |
| objective_stuck | 1 | 4536 Yeti Extermination | the objective didn't advance in three tries | kill [16040, 16041, 16042]; objective text: "Kill Yeti in Icemaw Cavern"; progress 0/1000 after 3 attempts (0 s last) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| quest_not_achieved | 1 | 4536 Yeti Extermination | only blocked or optional objectives were left | objectives left: #0 6176 (type 8) | [#178](https://github.com/jrimmer/bezgelor/issues/178) |
| objective_stuck | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | the objective didn't advance in three tries | kill [37213]; objective text: "Kill $(creature=37213)"; progress 0/1 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 7613 WANTED: Grevitch the Gruesome [GROUP 2+] | only blocked or optional objectives were left | objectives left: #0 13866 (type 2) |  |

## Counters

- action_set_updates: 3
- activations: 190
- amps_taken: 0
- bags_full: 35
- cast_refused_0x33: 50
- cast_refused_0xB6: 59
- casts: 1327
- client_packets_received: 56235
- combat_log_entries: 2006
- csi_answered: 11
- deaths: 6
- equipped_upgrades: 5
- events_finished: 1
- events_joined: 1
- fight_notes: 10
- fight_seconds: 1573
- fight_secs_died: 41
- fight_secs_futile: 50
- fight_secs_killed: 1302
- fight_secs_timeout: 180
- fights_died: 2
- fights_futile: 5
- fights_killed: 95
- fights_timeout: 3
- fights_unfinished: 10
- heals_cast: 87
- holdouts_ended: 2
- junk_deleted: 32
- kills: 95
- loot_granted: 172
- loot_offered: 172
- objective_attempts: 129
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 5
- quest_abilities_removed: 5
- quest_ability_casts: 9
- quests_completed: 52
- repairs: 1
- rest_heals: 9
- retreats: 5
- server_warnings_by_tag: {'Challenge': 3}
- spells_started: 3255
- teleports: 36
- time_combat_s: 1614
- time_dialog_s: 34
- time_housekeeping_s: 8
- time_loot_s: 88
- time_overhead_s: 49
- time_pump_s: 3034
- time_recover_s: 521
- time_side_s: 164
- time_stuck_s: 712
- time_travel_s: 110
- time_using_s: 472
- training_room_entries: 1
- vacuums: 87
- xp_kill: 2097
- xp_kill_events: 98
- xp_other: 304
- xp_quest: 8860
- xp_rest_bonus: 0
- zone_changes: 108
