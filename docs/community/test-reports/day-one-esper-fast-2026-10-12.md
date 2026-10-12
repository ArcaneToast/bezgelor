# Day one: esper (Exile), fast mode, 2026-10-12

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `fc3f10b` |
| Start | veteran |
| Result | stopped, level 7 of 15 |
| Runtime | 2430.9 s (budget 2400 s) |
| Quests | 46 completed of 55 attempted |
| Deaths | 21 |

## Reproduce

```bash
DAY_ONE_CLASSES=esper DAY_ONE_MODES=fast LIMIT_HEAVY=1 scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one (apps/bezgelor_world, default 40-minute budget)
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 2.6 |
| 4 | 90.9 |
| 5 | 235.2 |
| 6 | 627.6 |
| 7 | 1309.2 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 5.2 | 54.7 | 49.5 |
| 3667 | The Tower | 3 | completed | 55.3 | 57.2 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 57.8 | 85.7 | 28.0 |
| 8961 | Wreckage Refuge | 3 | completed | 86.6 | 87.1 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 87.9 | 88.5 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 89.4 | 91.6 | 2.2 |
| 3671 | Setting Up Camp | 4 | completed | 92.5 | 93.0 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | completed | 93.6 | 149.3 | 55.7 |
| 3741 | Scattered Supplies | 4 | completed | 149.9 | 170.5 | 20.6 |
| 3797 | Securing the Area | 4 | completed | 171.0 | 206.5 | 35.5 |
| 3886 | Fiery Distraction | 4 | completed | 207.2 | 221.5 | 14.3 |
| 4526 | Spatial Anomaly | 4 | completed | 222.0 | 224.9 | 2.9 |
| 3673 | Contact with Thayd | 4 | completed | 225.7 | 235.2 | 9.5 |
| 8960 | Finding the Primal Disruptor | 4 | completed | 236.2 | 236.8 | 0.6 |
| 3712 | Final Farewell | 4 | completed | 237.8 | 238.3 | 0.6 |
| 3670 | Calm Before the Storm | 5 | completed | 239.2 | 624.8 | 385.6 |
| 3781 | Captives of the Dominion | 5 | completed | 240.2 | 245.8 | 5.6 |
| 8962 | A Banner Day | 5 | completed | 246.4 | 247.0 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 626.1 | 628.2 | 2.1 |
| 4949 | Tree Hugger | 6 | completed | 629.6 | 636.1 | 6.6 |
| 4948 | Release the Hounds  | 6 | completed | 637.1 | 647.9 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 648.5 | 658.7 | 10.3 |
| 10126 | Expedition: They Came from Fragment Zero! | 6 | completed | 659.4 | 663.0 | 3.6 |
| 10073 | Support Training: Healing | 6 | accepted | 663.6 |  |  |
| 10074 | Support Training: Healing | 6 | accepted | 665.0 |  |  |
| 6680 | Nature's Nightlight | 6 | completed | 667.7 | 672.2 | 4.5 |
| 9087 | Touring Woodhaven | 6 | accepted | 673.2 |  |  |
| 8860 | The Protectors of Celestion | 6 | completed | 859.5 | 1913.7 | 1054.2 |
| 6679 | Flower Brigade | 6 | completed | 863.2 | 899.7 | 36.5 |
| 6674 | Catch and Release | 6 | completed | 900.7 | 923.4 | 22.7 |
| 6675 | From the Ashes of Greenbough | 6 | completed | 924.0 | 940.8 | 16.8 |
| 6671 | A Fiery Escape | 6 | accepted | 941.4 |  |  |
| 6678 | Dear to My Heart | 6 | completed | 1258.3 | 1261.1 | 2.9 |
| 6670 | Reclaiming Greenbough | 6 | completed | 1262.2 | 1309.2 | 47.1 |
| 10072 | Support Training: Healing | 6 | accepted | 1310.0 |  |  |
| 6677 | Restoring the Balance | 6 | completed | 1310.8 | 1333.7 | 22.8 |
| 9452 | Venture into Algoroc! | 6 | completed | 1335.0 | 1336.4 | 1.3 |
| 9164 | Touring Tremor Ridge | 6 | completed | 1337.0 | 1342.2 | 5.1 |
| 3780 | Deadstar Annihilation | 6 | completed | 1342.9 | 1365.6 | 22.7 |
| 4520 | Tremor Ridge Kidnappings | 6 | completed | 1366.2 | 1402.9 | 36.8 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 1403.5 | 1404.2 | 0.7 |
| 4541 | Troublesome Tremors | 6 | completed | 1404.8 | 1415.9 | 11.1 |
| 3777 | By Leaps and Bounds | 6 | accepted | 1416.5 |  |  |
| 10043 | Support Training: Healing | 6 | accepted | 1788.2 |  |  |
| 8953 | The Algoroc Accord | 6 | completed | 1789.0 | 1789.6 | 0.6 |
| 4523 | Local Loftite Discoveries | 6 | completed | 1790.3 | 1794.6 | 4.3 |
| 5317 | An Eye for the Color | 6 | completed | 1795.4 | 1796.3 | 0.9 |
| 9422 | Venture into Celestion | 6 | completed | 1797.7 | 1799.0 | 1.4 |
| 6619 | The Watcher's Way | 7 | completed | 1800.4 | 1804.0 | 3.6 |
| 6618 | Sanctuary Enshrined | 7 | completed | 1804.6 | 1817.2 | 12.6 |
| 6620 | Predators and Prey | 7 | completed | 1817.8 | 1913.1 | 95.3 |
| 6621 | Tools of the Trade | 7 | completed | 1914.3 | 1929.6 | 15.3 |
| 6623 | Stitched Together | 7 | accepted | 1930.5 |  |  |
| 6628 | A Heralded Horn | 7 | completed | 2300.4 | 2330.1 | 29.7 |
| 6629 | Watcher's Warning | 7 | achieved | 2330.7 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| no_place | 3 | 10073  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 4822 of world 22 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | {:zone, 4822}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10073  | a creature the quest needs has no spawn in the world data | no spawn of [70966] ("M.A.C.") in world 22 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10073 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_place | 3 | 10074  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 4822 of world 22 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10074 Support Training: Healing | the objective didn't advance in three tries | {:zone, 4822}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 10074  | a creature the quest needs has no spawn in the world data | no spawn of [70966] ("M.A.C.") in world 22 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 10074 Support Training: Healing | the objective didn't advance in three tries | activate [70966]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 9087 Touring Woodhaven | the objective didn't advance in three tries | activate [34676]; objective text: "Use the Woodhaven Taxi Stand"; progress 0/1 after 3 attempts (61 s last) |  |
| objective_stuck | 1 | 8860 The Protectors of Celestion | the objective didn't advance in three tries | {:reputation, 533}; objective text: "Earn Celestion Reputation"; progress 940/3500 after 3 attempts (0 s last) |  |
| quest_not_achieved | 1 | 8860 The Protectors of Celestion | only blocked or optional objectives were left | objectives left: #1 15915 (type 5) |  |
| no_spawn | 3 | 6671  | a creature the quest needs has no spawn in the world data | no spawn of [30923] ("Frazzle") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | talk [30923]; objective text: "Rescue Trapped Aurin"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 6671  | a creature the quest needs has no spawn in the world data | no spawn of [30924] ("Frizz") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | talk [30924]; objective text: "Rescue Trapped Aurin"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (100 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_place | 3 | 10072  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 4821 of world 51 | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | {:zone, 4821}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (0 s last) | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| no_spawn | 3 | 10072  | a creature the quest needs has no spawn in the world data | no spawn of [70967] ("M.A.C.") in world 51 | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (122 s last) |  |
| no_place | 3 | 10043  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 4821 of world 51 | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | {:zone, 4821}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (0 s last) | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| no_spawn | 3 | 10043  | a creature the quest needs has no spawn in the world data | no spawn of [70967] ("M.A.C.") in world 51 | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| objective_stuck | 1 | 10043 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| objective_stuck | 1 | 6623 Stitched Together | the objective didn't advance in three tries | kill [31009, 31010]; objective text: "Collect $m(vitem=152)"; progress 0/4 after 3 attempts (120 s last) |  |
| objective_stuck | 1 | 6623 Stitched Together | the objective didn't advance in three tries | location [{51, {1290.304199, -948.771729, -2337.799072}}]; objective text: "Return to Woodhaven"; progress 0/1 after 3 attempts (0 s last) |  |

## Counters

- action_set_updates: 3
- activations: 99
- amps_taken: 0
- bags_full: 51
- cast_refused_0x33: 83
- cast_refused_0xB6: 76
- casts: 1452
- client_packets_received: 47243
- combat_log_entries: 1091
- deaths: 21
- equipped_upgrades: 3
- events_finished: 1
- events_joined: 1
- fight_seconds: 1743
- fights_unfinished: 29
- gm_commands: 2
- holdouts_ended: 3
- junk_deleted: 8
- kills: 66
- loot_granted: 136
- loot_offered: 136
- objective_attempts: 123
- path_missions_completed: 1
- path_missions_tried: 3
- quest_abilities_granted: 1
- quest_abilities_removed: 1
- quest_ability_casts: 5
- quests_completed: 46
- server_warnings_by_tag: {'Challenge': 3, 'Harvest': 18}
- spells_started: 4054
- teleports: 22
- vacuums: 64
- zone_changes: 80
