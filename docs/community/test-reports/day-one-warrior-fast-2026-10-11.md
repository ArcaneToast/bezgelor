# Day one: warrior (Exile), fast mode, 2026-10-11

A headless client created a new character through the real protocol and played it from its starting zone towards level 15: quests, combat with the class's abilities, loot, equipment, public events and path missions. Every server packet was checked by the game client's own message parser. Synthetic data from a test run; see `docs/research/2026-10-11-day-one.md` for the method.

| | |
|---|---|
| Commit | `41297cb` |
| Start | veteran |
| Result | stopped, level 7 of 15 |
| Runtime | 1501.7 s (budget 1500 s) |
| Quests | 30 completed of 40 attempted |
| Deaths | 0 |

## Reproduce

```bash
cd apps/bezgelor_world && DAY_ONE_CLASSES=warrior DAY_ONE_MODES=fast DAY_ONE_TIME_BUDGET=1500 LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/day_one_test.exs --include day_one
```

## Levels over time

| Level | At (s) |
|---|---|
| 3 | 2.7 |
| 4 | 169.2 |
| 5 | 368.9 |
| 6 | 762.8 |
| 7 | 1045.6 |

## Quests

| Quest | Title | Level | State | Accepted (s) | Completed (s) | Took (s) |
|---|---|---|---|---|---|---|
| 3480 | Reporting for Duty | 3 | completed | 5.1 | 101.5 | 96.4 |
| 3667 | The Tower | 3 | completed | 102.1 | 104.0 | 2.0 |
| 3486 | Empowered Tower | 3 | completed | 104.6 | 163.9 | 59.3 |
| 8961 | Wreckage Refuge | 3 | completed | 164.9 | 165.4 | 0.6 |
| 10138 | Stormy Weather | 3 | completed | 166.2 | 166.8 | 0.6 |
| 3689 | Body in the Snow | 3 | completed | 167.7 | 169.9 | 2.2 |
| 3671 | Setting Up Camp | 4 | completed | 170.8 | 171.3 | 0.6 |
| 3668 | Indigenous Intelligence | 4 | accepted | 171.9 |  |  |
| 3712 | Final Farewell | 4 | completed | 192.9 | 193.5 | 0.6 |
| 4526 | Spatial Anomaly | 4 | completed | 194.3 | 197.2 | 2.9 |
| 3741 | Scattered Supplies | 4 | completed | 197.7 | 218.3 | 20.6 |
| 3797 | Securing the Area | 4 | completed | 218.9 | 350.5 | 131.6 |
| 3886 | Fiery Distraction | 4 | completed | 351.2 | 365.5 | 14.3 |
| 3673 | Contact with Thayd | 4 | accepted | 366.5 |  |  |
| 8960 | Finding the Primal Disruptor | 4 | completed | 367.4 | 369.6 | 2.2 |
| 3781 | Captives of the Dominion | 5 | completed | 371.0 | 376.8 | 5.7 |
| 8962 | A Banner Day | 5 | completed | 377.4 | 377.9 | 0.6 |
| 9153 | A Widow's Closure | 4 | completed | 761.3 | 763.4 | 2.1 |
| 4949 | Tree Hugger | 6 | completed | 764.7 | 777.9 | 13.2 |
| 4948 | Release the Hounds  | 6 | completed | 779.0 | 789.7 | 10.8 |
| 4544 | Sweep and Clear | 6 | completed | 790.4 | 800.7 | 10.4 |
| 10070 | Support Training: Tanking | 6 | accepted | 801.4 |  |  |
| 4609 | The Loftite Hunt Begins | 6 | completed | 802.2 | 802.9 | 0.7 |
| 4541 | Troublesome Tremors | 6 | completed | 803.5 | 814.6 | 11.2 |
| 3777 | By Leaps and Bounds | 6 | accepted | 815.2 |  |  |
| 8953 | The Algoroc Accord | 6 | accepted | 817.6 |  |  |
| 4523 | Local Loftite Discoveries | 6 | completed | 821.7 | 826.0 | 4.3 |
| 4520 | Tremor Ridge Kidnappings | 6 | accepted | 826.6 |  |  |
| 9164 | Touring Tremor Ridge | 6 | completed | 834.4 | 839.4 | 4.9 |
| 3780 | Deadstar Annihilation | 6 | completed | 840.0 | 875.2 | 35.2 |
| 5317 | An Eye for the Color | 6 | completed | 876.1 | 876.9 | 0.9 |
| 6678 | Dear to My Heart | 6 | completed | 878.3 | 881.2 | 2.9 |
| 6674 | Catch and Release | 6 | accepted | 881.9 |  |  |
| 6675 | From the Ashes of Greenbough | 6 | completed | 891.6 | 908.4 | 16.9 |
| 6671 | A Fiery Escape | 6 | accepted | 909.1 |  |  |
| 6670 | Reclaiming Greenbough | 6 | completed | 910.1 | 949.6 | 39.5 |
| 10071 | Support Training: Tanking | 6 | accepted | 950.3 |  |  |
| 6677 | Restoring the Balance | 6 | completed | 951.1 | 974.0 | 22.9 |
| 6679 | Flower Brigade | 6 | completed | 975.1 | 1046.4 | 71.3 |
| 8860 | The Protectors of Celestion | 6 | accepted | 1047.0 |  |  |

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
| no_place | 3 | 10070  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 4819 of world 51 | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | {:zone, 4819}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (0 s last) | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| no_spawn | 3 | 10070  | a creature the quest needs has no spawn in the world data | no spawn of [70975] ("Holo-Assailant") in world 51 | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| objective_stuck | 1 | 10070 Support Training: Tanking | the objective didn't advance in three tries | activate [70975]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| no_spawn | 3 | 3777  | a creature the quest needs has no spawn in the world data | no spawn of [6952] (nil) in world 51 | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
| objective_stuck | 1 | 3777 By Leaps and Bounds | the objective didn't advance in three tries | activate [6952]; objective text: "Jump through a $(item=6998)"; progress 0/1 after 3 attempts (0 s last) | [#102](https://github.com/jrimmer/bezgelor/issues/102) |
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
| no_place | 3 | 10071  | no map marker or spawn in the WorldZone to enter | no marker or spawn in WorldZone 4819 of world 51 | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| objective_stuck | 1 | 10071 Support Training: Tanking | the objective didn't advance in three tries | {:zone, 4819}; objective text: "Use the teleporter to enter the Combat Training Room"; progress 0/1 after 3 attempts (0 s last) | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| no_spawn | 3 | 10071  | a creature the quest needs has no spawn in the world data | no spawn of [70975] ("Holo-Assailant") in world 51 | [#103](https://github.com/jrimmer/bezgelor/issues/103) |
| objective_stuck | 1 | 10071 Support Training: Tanking | the objective didn't advance in three tries | activate [70975]; objective text: "Taunt blue $m(creature=70968)"; progress 0/3 after 3 attempts (0 s last) | [#103](https://github.com/jrimmer/bezgelor/issues/103) |

## Counters

- action_set_in_combat: 2
- action_set_updates: 3
- activations: 51
- amps_taken: 0
- bags_full: 24
- cast_refused_0x33: 20
- cast_refused_0xF: 44
- casts: 1483
- client_packets_received: 94758
- combat_log_entries: 689
- equipped_upgrades: 5
- events_finished: 1
- events_joined: 1
- fight_seconds: 659
- fights_unfinished: 2
- gm_commands: 3
- holdouts_ended: 3
- junk_deleted: 11
- kills: 47
- loot_granted: 92
- loot_offered: 99
- objective_attempts: 240
- path_missions_completed: 1
- path_missions_tried: 3
- quests_completed: 30
- server_warnings_by_tag: {'Ability': 2, 'Challenge': 4}
- spells_started: 3174
- teleports: 7
- vacuums: 45
- zone_changes: 43
