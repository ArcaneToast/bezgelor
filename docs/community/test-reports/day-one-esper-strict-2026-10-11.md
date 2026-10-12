# Day one: esper (Exile), strict mode, 2026-10-11

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `fa3f1d9` |
| Start | veteran |
| Result | stopped, level 6 of 15 |
| Runtime | 1502.1 s (budget 1500 s) |
| Quests | 30 completed of 39 attempted |
| Deaths | 3 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=esper DAY_ONE_MODES=strict DAY_ONE_TIME_BUDGET=1500 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 3.1 |
| 4 | 152.3 |
| 5 | 253.8 |
| 6 | 1241.3 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 5.7 | 55.4 | 49.7 |
| 3667 | The Tower | 3 | completed | 55.9 | 57.9 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 58.4 | 86.5 | 28.0 |
| 8961 | Wreckage Refuge | 3 | completed | 87.3 | 87.9 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 88.7 | 89.2 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 90.1 | 90.7 | 0.6 |
| 3671 | Setting Up Camp | 4 | completed | 91.6 | 92.1 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | accepted | 92.7 |  |  |
| 3712 | Final Farewell | 4 | completed | 132.7 | 152.3 | 19.6 |
| 4526 | Spatial Anomaly | 4 | completed | 153.3 | 156.1 | 2.9 |
| 3741 | Scattered Supplies | 4 | completed | 156.7 | 177.3 | 20.6 |
| 3797 | Securing the Area | 4 | completed | 177.8 | 209.9 | 32.1 |
| 3886 | Fiery Distraction | 4 | completed | 210.6 | 224.9 | 14.3 |
| 3673 | Contact with Thayd | 4 | accepted | 225.7 |  |  |
| 8960 | Finding the Primal Disruptor | 4 | completed | 226.6 | 227.1 | 0.6 |
| 3781 | Captives of the Dominion | 5 | completed | 228.5 | 234.0 | 5.6 |
| 8962 | A Banner Day | 5 | completed | 234.6 | 235.2 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 571.5 | 572.1 | 0.6 |
| 4949 | Tree Hugger | 6 | completed | 573.6 | 582.1 | 8.5 |
| 4948 | Release the Hounds  | 6 | completed | 583.1 | 593.9 | 10.7 |
| 4544 | Sweep and Clear | 6 | completed | 594.6 | 604.9 | 10.3 |
| 4609 | The Loftite Hunt Begins | 6 | completed | 605.6 | 606.2 | 0.7 |
| 4541 | Troublesome Tremors | 6 | completed | 606.8 | 617.9 | 11.1 |
| 3777 | By Leaps and Bounds | 6 | accepted | 618.5 |  |  |
| 8953 | The Algoroc Accord | 6 | accepted | 1163.2 |  |  |
| 4523 | Local Loftite Discoveries | 6 | completed | 1167.2 | 1171.5 | 4.3 |
| 4520 | Tremor Ridge Kidnappings | 6 | accepted | 1172.1 |  |  |
| 9164 | Touring Tremor Ridge | 6 | completed | 1179.5 | 1184.3 | 4.8 |
| 3780 | Deadstar Annihilation | 6 | completed | 1185.0 | 1208.3 | 23.3 |
| 5317 | An Eye for the Color | 6 | completed | 1209.2 | 1210.0 | 0.8 |
| 6678 | Dear to My Heart | 6 | completed | 1211.4 | 1214.2 | 2.8 |
| 6674 | Catch and Release | 6 | accepted | 1214.9 |  |  |
| 6675 | From the Ashes of Greenbough | 6 | completed | 1224.4 | 1241.3 | 16.8 |
| 6671 | A Fiery Escape | 6 | accepted | 1241.9 |  |  |
| 6670 | Reclaiming Greenbough | 6 | completed | 1242.8 | 1266.1 | 23.2 |
| 10072 | Support Training: Healing | 6 | accepted | 1266.7 |  |  |
| 6677 | Restoring the Balance | 6 | completed | 1267.4 | 1290.0 | 22.7 |
| 6679 | Flower Brigade | 6 | completed | 1291.1 | 1328.8 | 37.7 |
| 8860 | The Protectors of Celestion | 6 | accepted | 1329.4 |  |  |

## Blockers

| Kind | Times | Quest | Cause | Detail | Issue |
|---|---|---|---|---|---|
| no_spawn | 3 | 3668  | a creature the quest needs has no spawn in the world data | no spawn of [12484] ("Scientist Lusk") in world 426 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3668 Indigenous Intelligence | the objective didn't advance in three tries | talk [12484]; objective text: "Find $(creature=12484)"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3668 Indigenous Intelligence | the objective didn't advance in three tries | activate [14124]; objective text: "Rescue Exile Prisoners"; progress 0/5 after 3 attempts (6 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 3673  | a creature the quest needs has no spawn in the world data | no spawn of [12521, 13150, 13151] ("Signal Flare", "Signal Flare", "Signal Flare") in world 426 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3673 Contact with Thayd | the objective didn't advance in three tries | activate [12521, 13150, 13151]; objective text: "Light the $m(creature=12521)"; progress 0/3 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| unsupported_objective | 1 | 3673 Contact with Thayd | an objective type nothing drives | {:unsupported, "location objective without a map marker"}; objective text: nil; progress 0/1 after 1 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| quest_not_achieved | 1 | 3673 Contact with Thayd | only blocked or optional objectives were left | objectives left: #0 4748 (type 14), #1 4888 (type 12), #2 4889 (type 12), #3 4890 (type 12), #4 13391 (type 5) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 33 (type 0, object 12) not completed |  |
| path_mission_stuck | 1 |  | a path mission wasn't completed | path mission 156 (type 0, object 2) not completed |  |
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | kill [13120]; objective text: "Collect $m(item=6998)"; progress 0/8 after 3 attempts (180 s last) |  |
| objective_stuck | 1 | 8953 The Algoroc Accord | the objective didn't advance in three tries | location [{51, {3766.480469, -1018.84375, -4650.808594}}]; objective text: "Gain 1000 Algoroc Accord Reputation"; progress 1/1000 after 3 attempts (0 s last) | [#94](https://github.com/jrimmer/bezgelor/issues/94) |
| quest_not_achieved | 1 | 8953 The Algoroc Accord | only blocked or optional objectives were left | objectives left: #0 16083 (type 5) | [#94](https://github.com/jrimmer/bezgelor/issues/94) |
| unsupported_objective | 1 | 4520 Tremor Ridge Kidnappings | an objective type nothing drives | {:unsupported, "objective type 28, data 217, TargetGroup 4578"}; objective text: "Rescue Kidnapped Rustics"; progress 0/6 after 1 attempts (0 s last) | [#96](https://github.com/jrimmer/bezgelor/issues/96) |
| spell_not_known | 3 | 6674  | the quest ability the objective needs is never granted | SpellSuccess needs Spell4 34448 (base 20418), not in the ability list | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| objective_stuck | 1 | 6674 Catch and Release | the objective didn't advance in three tries | {:spell, 34448, []}; objective text: "Release Saved critters in a safe place"; progress 0/5 after 3 attempts (0 s last) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| quest_not_achieved | 1 | 6674 Catch and Release | only blocked or optional objectives were left | objectives left: #1 10349 (type 11), #2 10350 (type 32) | [#92](https://github.com/jrimmer/bezgelor/issues/92) |
| no_spawn | 3 | 6671  | a creature the quest needs has no spawn in the world data | no spawn of [30923] ("Frazzle") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | talk [30923]; objective text: "Rescue Trapped Aurin"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_spawn | 3 | 6671  | a creature the quest needs has no spawn in the world data | no spawn of [30924] ("Frizz") in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | talk [30924]; objective text: "Rescue Trapped Aurin"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| object_not_spawned | 3 | 6671  | the target exists only as an object type the zone doesn't spawn | [30799] ("Fallen Tree") are only object spawns of entity types [5] (5 HarvestUnit, 10 Simple, ...), which the zone doesn't make | [#91](https://github.com/jrimmer/bezgelor/issues/91) |
| objective_stuck | 1 | 6671 A Fiery Escape | the objective didn't advance in three tries | activate [30799]; objective text: "Destroy the Fallen Tree blocking the Northeastern Embertree"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| no_place | 3 | 10072  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 4821 of world 51 | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | {:zone, 4821}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (0 s last) | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| no_spawn | 3 | 10072  | a creature the quest needs has no spawn in the world data | no spawn of [70967] ("M.A.C.") in world 51 | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| objective_stuck | 1 | 10072 Support Training: Healing | the objective didn't advance in three tries | activate [70967]; objective text: "Heal $m(creature=70967) to full health"; progress 0/4 after 3 attempts (0 s last) | [#103](https://github.com/jrimmer/bezgelor/issues/103) |

## Counters

- action_set_updates: 2
- activations: 52
- amps_taken: 0
- bags_full: 28
- cast_refused_0x33: 68
- cast_refused_0xB6: 90
- casts: 879
- client_packets_received: 51083
- combat_log_entries: 453
- deaths: 3
- equipped_upgrades: 3
- events_finished: 1
- events_joined: 1
- fight_seconds: 926
- fights_unfinished: 11
- holdouts_ended: 3
- junk_deleted: 5
- kills: 43
- loot_granted: 86
- loot_offered: 86
- objective_attempts: 138
- path_missions_completed: 1
- path_missions_tried: 3
- quests_completed: 30
- server_warnings_by_tag: {'Challenge': 3}
- spells_started: 2409
- teleports: 7
- vacuums: 41
- zone_changes: 43
