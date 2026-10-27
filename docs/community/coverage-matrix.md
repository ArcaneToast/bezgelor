# Coverage matrix: the 1 to 15 quest path

This page is detailed, informational evidence. It is not the release bar. The bar for 1.0 is that every class of both factions can level from the start level to level 15, shown by evidence of every level transition, together with a confirming run per lane; see the [testing status](testing-status.md). This page lists every quest on the 1 to 15 path and shows, for each class and faction, whether a test run has completed it. Quests that are stuck and that no run has completed are counted as the bug budget below. The page is rebuilt from the published run reports by `tools/day_one/coverage_matrix.py`, so it shows what the runs have found and nothing else.

## How to read this page

**The path.** A quest is on the path of a class and faction when its level is 1 to 15, a character of that class and faction can accept it at level 15 or below (the same checks the server makes: faction, class, minimum level, the quests it needs first and its prerequisites), and a player can get it from a creature that exists in the game, a communicator call, an item or the task list. Contracts, repeatable quests, quests that need a tradeskill and developer test rows are not on the path. This gives 609 quests for Exile and 609 for Dominion (197 are for both). 61 further quests of level 1 to 15 that a character could otherwise take have no source in the game data (no creature that exists, call or item gives them); the [objective lint](../design/objective-lint.md) lists them.

**The cells.** Each row is a quest and each column a class.

| Cell | Status | Meaning |
|---|---|---|
| `C` and a number | COMPLETED | A run completed the quest as that class and faction. The number is the latest run that did, in the table of runs below. |
| `S` and a number | ATTEMPTED-STUCK | A run reported a blocker on the quest (an objective that would not count, a turn-in that was refused and so on) and no run has completed it. The number is the latest run that was blocked. |
| `-` | NOT-REACHED | No run has completed it and none has reported a blocker. Either no run has got there yet or the run ended first. |
| `alt` | NOT-NEEDED | The server lets a character take only one quest of an exclusive pair, and the other quest of the pair is completed. This cell does not count in the totals. |
| (empty) | | The quest is not on the path of that faction. |

As a check on the derivation, 3065 of the 3087 quests the runs completed (counted once per class and faction) are on the path of their class and faction.

**The gear.** A run is made with one of two gear modes, shown in the table of runs. A cell completed by a run with `levelling` gear (the character plays with the gear the game gives it) means the quest is doable at its level. A cell completed by a run with `overkill` gear (the character cannot be stopped by the creatures, and nothing the quest asks of the player is skipped) means only that the mechanic works; it says nothing about the level. Runs that predate the mode are `levelling`. The totals count both alike; the levelling pages count only `levelling` runs.

**The evidence.** Only strict-mode runs count: a new character played from its starting zone through the real protocol. A completed quest is one the server reported as completed. Reports of single-quest drills are not read yet. The runs behind a cell are listed in the last table before the quests, with their commit, bot revision and date.

## Totals

The share is how much of the path the test runs have completed so far. It is not a measure of how much of the game works: a cell stays empty until a run reaches that quest, a stuck cell stays marked until a later run completes it (including after the problem was fixed), and runs of earlier versions of the test player count. New runs and single-quest drills move the numbers.

| | Completed | Stuck | Not reached | Cells | Completed share |
|---|---:|---:|---:|---:|---:|
| **All** | 3065 | 117 | 3900 | 7082 | 43.3% |
| **Exile** | 1634 | 44 | 1869 | 3547 | 46.1% |
| **Dominion** | 1431 | 73 | 2031 | 3535 | 40.5% |
| Warrior | 507 | 23 | 648 | 1178 | 43.0% |
| Engineer | 505 | 24 | 648 | 1177 | 42.9% |
| Esper | 528 | 16 | 636 | 1180 | 44.7% |
| Medic | 511 | 16 | 651 | 1178 | 43.4% |
| Stalker | 512 | 16 | 656 | 1184 | 43.2% |
| Spellslinger | 502 | 22 | 661 | 1185 | 42.4% |

By class and faction:

| Faction | Class | Completed | Stuck | Not reached | Cells | Completed share |
|---|---|---:|---:|---:|---:|---:|
| Exile | Warrior | 255 | 6 | 329 | 590 | 43.2% |
| Exile | Engineer | 281 | 8 | 301 | 590 | 47.6% |
| Exile | Esper | 291 | 7 | 293 | 591 | 49.2% |
| Exile | Medic | 276 | 6 | 308 | 590 | 46.8% |
| Exile | Stalker | 278 | 7 | 307 | 592 | 47.0% |
| Exile | Spellslinger | 253 | 10 | 331 | 594 | 42.6% |
| Dominion | Warrior | 252 | 17 | 319 | 588 | 42.9% |
| Dominion | Engineer | 224 | 16 | 347 | 587 | 38.2% |
| Dominion | Esper | 237 | 9 | 343 | 589 | 40.2% |
| Dominion | Medic | 235 | 10 | 343 | 588 | 40.0% |
| Dominion | Stalker | 234 | 9 | 349 | 592 | 39.5% |
| Dominion | Spellslinger | 249 | 12 | 330 | 591 | 42.1% |

## Known broken quests (bug budget)

The quests of the path that are ATTEMPTED-STUCK for a class and faction and that no run has completed, counted per faction. A quest that a run of another class of the same faction has completed is not counted. The number is information about the state of the quest content; it is not a condition of the release bar.

| Faction | Known broken quests |
|---|---:|
| Exile | 8 |
| Dominion | 12 |

### Exile

| Quest | Level | Zone | Title | Classes stuck | Blockers |
|---:|---:|---|---|---|---|
| 10037 | 6 | Deradune | Support Training: Tanking | Warrior, Engineer, Stalker | no_receiver |
| 10073 | 6 | Deradune | Support Training: Healing | Esper, Medic, Spellslinger | objective_stuck |
| 9798 | 10 | - | [Dungeon] Academic Excellence | Warrior, Engineer, Esper, Medic, Stalker, Spellslinger | objective_stuck |
| 6995 | 12 | Northeastern Celestion | Primal Extraction | Warrior, Engineer, Esper, Medic, Stalker, Spellslinger | objective_stuck, quest_not_achieved |
| 4762 | 14 | Southwestern Galeras | This Little Land of Mines | Warrior, Engineer, Esper, Medic, Stalker, Spellslinger | no_spawn |
| 4944 | 14 | Southwestern Galeras | Unlikely Heroes | Spellslinger | accept_refused |
| 4961 | 15 | Southwestern Galeras | Double Trouble | Engineer, Esper, Stalker | turn_in_refused |
| 4985 | 15 | Southwestern Galeras | WANTED: The Canimid Problem [GROUP 2+] | Engineer, Esper, Medic, Stalker | no_live_target, objective_stuck, quest_not_achieved |

### Dominion

| Quest | Level | Zone | Title | Classes stuck | Blockers |
|---:|---:|---|---|---|---|
| 10524 | 1 | Nexus Virtuality | The Face of the Enemy | Warrior, Engineer, Stalker | no_live_target, objective_stuck |
| 5474 | 8 | Western Deradune | WANTED: Chompy the Devourer [GROUP 2+] | Warrior, Engineer, Esper, Medic, Stalker, Spellslinger | objective_stuck |
| 6577 | 8 | Western Ellevar | Unfortunate Force | Warrior, Engineer, Esper, Medic, Stalker, Spellslinger | objective_stuck |
| 6882 | 11 | Southern Ellevar | Blinding Light | Warrior, Engineer, Esper, Medic, Stalker, Spellslinger | unsupported_objective |
| 5907 | 13 | Southern Deradune | The Icing on the Cake | Esper, Medic | objective_stuck |
| 8858 | 13 | Eastern Ellevar | The Leviathan [GROUP 2+] | Warrior | objective_stuck |
| 3753 | 14 | Northwestern Auroria | The Truth Comes Out | Warrior, Engineer, Esper, Medic, Spellslinger | turn_in_refused |
| 9102 | 14 | Illium | Chromatic Magnificence | Warrior, Engineer, Esper, Medic, Spellslinger | objective_stuck |
| 9159 | 14 | Illium | Housing of the Future | Warrior, Engineer, Esper, Medic, Spellslinger | turn_in_refused |
| 9904 | 14 | Illium | Illium Tour: Seat of the Empire | Warrior, Engineer, Esper, Medic, Spellslinger | turn_in_refused |
| 2581 | 15 | Northwestern Auroria | Bringing in the Harvest | Warrior | objective_stuck |
| 5671 | 15 | Northwestern Auroria | The Mother of All Spiders | Warrior | turn_in_refused |

## Runs behind the cells

Only runs that completed a quest of the path, or were blocked on one, are listed. A run that is not published yet is marked; its report will be published with the next round.

| Run | Date | Commit | Bot revision | Class | Faction | Gear | Result | Report |
|---:|---|---|---:|---|---|---|---|---|
| 1 | 2026-10-13 | `316a4a4d` | - | Engineer | Exile | levelling | stopped | [report](test-reports/day-one-engineer-strict-2026-10-13-waveb-strict-2h.md) |
| 2 | 2026-10-13 | `316a4a4d` | - | Esper | Exile | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-13-waveb-strict-2h.md) |
| 3 | 2026-10-13 | `316a4a4d` | - | Medic | Exile | levelling | reached_target | [report](test-reports/day-one-medic-strict-2026-10-13-waveb-strict-2h.md) |
| 4 | 2026-10-13 | `316a4a4d` | - | Spellslinger | Exile | levelling | stopped | [report](test-reports/day-one-spellslinger-strict-2026-10-13-waveb-strict-2h.md) |
| 5 | 2026-10-13 | `316a4a4d` | - | Stalker | Exile | levelling | reached_target | [report](test-reports/day-one-stalker-strict-2026-10-13-waveb-strict-2h.md) |
| 6 | 2026-10-13 | `316a4a4d` | - | Warrior | Exile | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-13-waveb-strict-2h.md) |
| 7 | 2026-10-14 | `c6c33b79` | - | Engineer | Dominion | levelling | stopped | [report](test-reports/day-one-engineer-strict-2026-10-14-dominion-mechari-2h-npe-stalled.md) |
| 8 | 2026-10-14 | `bf570185` | - | Engineer | Exile | levelling | stopped | [report](test-reports/day-one-engineer-strict-2026-10-14-exile-rerun-2h.md) |
| 9 | 2026-10-14 | `482a3a49` | - | Esper | Exile | levelling | stopped | [report](test-reports/day-one-esper-strict-2026-10-14-aurin-2h-head.md) |
| 10 | 2026-10-14 | `ace437ff` | - | Esper | Exile | levelling | stopped | [report](test-reports/day-one-esper-strict-2026-10-14-exile-rerun-2h-main.md) |
| 11 | 2026-10-14 | `11203e63` | - | Medic | Exile | levelling | stopped | [report](test-reports/day-one-medic-strict-2026-10-14-exile-rerun-2h-main.md) |
| 12 | 2026-10-14 | `11203e63` | - | Stalker | Exile | levelling | stopped | [report](test-reports/day-one-stalker-strict-2026-10-14-exile-rerun-2h-main.md) |
| 13 | 2026-10-14 | `c6c33b79` | - | Warrior | Dominion | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-14-dominion-mechari-2h-npe-stalled.md) |
| 14 | 2026-10-14 | `bf570185` | - | Warrior | Exile | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-14-exile-rerun-2h.md) |
| 15 | 2026-10-15 | `0246e730` | - | Warrior | Dominion | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-15-dominion-mechari-4h-main.md) |
| 16 | 2026-10-16 | `001bed21` | - | Engineer | Dominion | levelling | stopped | [report](test-reports/day-one-engineer-strict-2026-10-16-dominion-mechari-4h-main.md) |
| 17 | 2026-10-16 | `001bed21` | - | Engineer | Exile | levelling | reached_target | [report](test-reports/day-one-engineer-strict-2026-10-16-exile-4h-main.md) |
| 18 | 2026-10-17 | `ef304ed4` | - | Esper | Dominion | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-17-dominion-mechari-4h-main.md) |
| 19 | 2026-10-17 | `27912f63` | - | Esper | Exile | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-17-exile-4h-main.md) |
| 20 | 2026-10-17 | `514d61e1` | - | Medic | Dominion | levelling | reached_target | [report](test-reports/day-one-medic-strict-2026-10-17-dominion-mechari-4h-main.md) |
| 21 | 2026-10-17 | `4e15f7c8` | - | Stalker | Dominion | levelling | reached_target | [report](test-reports/day-one-stalker-strict-2026-10-17-dominion-human-4h-main.md) |
| 22 | 2026-10-19 | `cfbf50ec` | - | Engineer | Dominion | levelling | reached_target | [report](test-reports/day-one-engineer-strict-2026-10-19-dominion-human-4h-main.md) |
| 23 | 2026-10-19 | `cfbf50ec` | 1 | Engineer | Exile | levelling | stopped | [report](test-reports/day-one-engineer-strict-2026-10-19-exile-human-4h-main.md) |
| 24 | 2026-10-19 | `cfbf50ec` | 1 | Esper | Dominion | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-19-dominion-human-4h-main.md) |
| 25 | 2026-10-19 | `cfbf50ec` | 1 | Esper | Exile | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-19-exile-human-4h-main.md) |
| 26 | 2026-10-19 | `cfbf50ec` | 1 | Medic | Dominion | levelling | reached_target | [report](test-reports/day-one-medic-strict-2026-10-19-dominion-human-4h-main.md) |
| 27 | 2026-10-19 | `cfbf50ec` | 1 | Medic | Exile | levelling | reached_target | [report](test-reports/day-one-medic-strict-2026-10-19-exile-human-4h-main.md) |
| 28 | 2026-10-19 | `cfbf50ec` | 1 | Spellslinger | Dominion | levelling | reached_target | [report](test-reports/day-one-spellslinger-strict-2026-10-19-dominion-human-4h-main.md) |
| 29 | 2026-10-19 | `cfbf50ec` | 1 | Spellslinger | Exile | levelling | reached_target | [report](test-reports/day-one-spellslinger-strict-2026-10-19-exile-human-4h-main.md) |
| 30 | 2026-10-19 | `cfbf50ec` | 1 | Stalker | Dominion | levelling | stopped | [report](test-reports/day-one-stalker-strict-2026-10-19-dominion-human-4h-main.md) |
| 31 | 2026-10-19 | `cfbf50ec` | 1 | Stalker | Exile | levelling | reached_target | [report](test-reports/day-one-stalker-strict-2026-10-19-exile-human-4h-main.md) |
| 32 | 2026-10-19 | `cfbf50ec` | 1 | Warrior | Dominion | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-19-dominion-human-4h-main.md) |
| 33 | 2026-10-19 | `cfbf50ec` | 1 | Warrior | Exile | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-19-exile-human-4h-main.md) |
| 34 | 2026-10-19 | `eb46f339` | 2 | Engineer | Dominion | levelling | reached_target | [report](test-reports/day-one-engineer-strict-2026-10-19-dominion-human-4h-bot2.md) |
| 35 | 2026-10-19 | `eb46f339` | 2 | Esper | Dominion | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-19-dominion-human-4h-bot2.md) |
| 36 | 2026-10-19 | `eb46f339` | 2 | Esper | Exile | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-19-exile-human-4h-bot2.md) |
| 37 | 2026-10-19 | `eb46f339` | 2 | Medic | Dominion | levelling | reached_target | [report](test-reports/day-one-medic-strict-2026-10-19-dominion-human-4h-bot2.md) |
| 38 | 2026-10-19 | `eb46f339` | 2 | Spellslinger | Dominion | levelling | reached_target | [report](test-reports/day-one-spellslinger-strict-2026-10-19-dominion-human-4h-bot2.md) |
| 39 | 2026-10-19 | `eb46f339` | 2 | Stalker | Exile | levelling | reached_target | [report](test-reports/day-one-stalker-strict-2026-10-19-exile-human-4h-bot2.md) |
| 40 | 2026-10-19 | `eb46f339` | 2 | Warrior | Exile | levelling | reached_target | [report](test-reports/day-one-warrior-strict-2026-10-19-exile-human-4h-bot2.md) |
| 41 | 2026-10-20 | `9aae214e` | 2 | Engineer | Exile | levelling | stopped | [report](test-reports/day-one-engineer-strict-2026-10-20-exile-human-4h-bot2b.md) |
| 42 | 2026-10-20 | `9aae214e` | 2 | Esper | Dominion | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-20-dominion-human-4h-bot2b.md) |
| 43 | 2026-10-20 | `9aae214e` | 2 | Esper | Exile | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-20-exile-human-4h-bot2b.md) |
| 44 | 2026-10-20 | `9aae214e` | 2 | Medic | Dominion | levelling | reached_target | [report](test-reports/day-one-medic-strict-2026-10-20-dominion-human-4h-bot2b.md) |
| 45 | 2026-10-20 | `9aae214e` | 2 | Medic | Exile | levelling | reached_target | [report](test-reports/day-one-medic-strict-2026-10-20-exile-human-4h-bot2b.md) |
| 46 | 2026-10-20 | `9aae214e` | 2 | Spellslinger | Dominion | levelling | stopped | [report](test-reports/day-one-spellslinger-strict-2026-10-20-dominion-human-4h-bot2b.md) |
| 47 | 2026-10-20 | `9aae214e` | 2 | Spellslinger | Exile | levelling | reached_target | [report](test-reports/day-one-spellslinger-strict-2026-10-20-exile-human-4h-bot2b.md) |
| 48 | 2026-10-20 | `c6d8bd51` | 2 | Spellslinger | Exile | levelling | reached_target | [report](test-reports/day-one-spellslinger-strict-2026-10-20-exile-human-4h-bot2c.md) |
| 49 | 2026-10-20 | `9aae214e` | 2 | Stalker | Dominion | levelling | reached_target | [report](test-reports/day-one-stalker-strict-2026-10-20-dominion-human-4h-bot2b.md) |
| 50 | 2026-10-20 | `9aae214e` | 2 | Stalker | Exile | levelling | reached_target | [report](test-reports/day-one-stalker-strict-2026-10-20-exile-human-4h-bot2b.md) |
| 51 | 2026-10-20 | `c6d8bd51` | 2 | Warrior | Dominion | levelling | reached_target | [report](test-reports/day-one-warrior-strict-2026-10-20-dominion-human-4h-bot2c.md) |
| 52 | 2026-10-20 | `c6d8bd51` | 2 | Warrior | Exile | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-20-exile-human-4h-bot2c.md) |
| 53 | 2026-10-20 | `c6d8bd51` | 3 | Spellslinger | Dominion | levelling | reached_target | [report](test-reports/day-one-spellslinger-strict-2026-10-20-dominion-human-4h-bot2c.md) |
| 54 | 2026-10-20 | `c6d8bd51` | 3 | Stalker | Exile | levelling | reached_target | [report](test-reports/day-one-stalker-strict-2026-10-20-exile-human-4h-bot2c.md) |
| 55 | 2026-10-21 | `25273619` | 3 | Medic | Dominion | levelling | stopped | [report](test-reports/day-one-medic-strict-2026-10-21-dominion-human-4h-bot3.md) |
| 56 | 2026-10-22 | `57a78aa2` | 5 | Engineer | Dominion | levelling | reached_target | [report](test-reports/day-one-engineer-strict-2026-10-22-dominion-human-4h-bot5.md) |
| 57 | 2026-10-22 | `827d6e66` | 5 | Engineer | Exile | levelling | stopped | [report](test-reports/day-one-engineer-strict-2026-10-22-exile-human-4h-bot5.md) |
| 58 | 2026-10-22 | `57a78aa2` | 5 | Esper | Dominion | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-22-dominion-human-4h-bot5.md) |
| 59 | 2026-10-22 | `827d6e66` | 5 | Esper | Exile | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-22-exile-human-4h-bot5.md) |
| 60 | 2026-10-22 | `827d6e66` | 5 | Medic | Exile | levelling | reached_target | [report](test-reports/day-one-medic-strict-2026-10-22-exile-human-4h-bot5.md) |
| 61 | 2026-10-22 | `57a78aa2` | 5 | Spellslinger | Dominion | levelling | reached_target | [report](test-reports/day-one-spellslinger-strict-2026-10-22-dominion-human-4h-bot5.md) |
| 62 | 2026-10-22 | `827d6e66` | 5 | Spellslinger | Exile | levelling | reached_target | [report](test-reports/day-one-spellslinger-strict-2026-10-22-exile-human-4h-bot5.md) |
| 63 | 2026-10-22 | `57a78aa2` | 5 | Stalker | Dominion | levelling | reached_target | [report](test-reports/day-one-stalker-strict-2026-10-22-dominion-human-4h-bot5.md) |
| 64 | 2026-10-22 | `827d6e66` | 5 | Stalker | Exile | levelling | stopped | [report](test-reports/day-one-stalker-strict-2026-10-22-exile-human-4h-bot5.md) |
| 65 | 2026-10-22 | `827d6e66` | 5 | Warrior | Dominion | levelling | reached_target | [report](test-reports/day-one-warrior-strict-2026-10-22-dominion-human-4h-bot5.md) |
| 66 | 2026-10-22 | `827d6e66` | 5 | Warrior | Exile | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-22-exile-human-4h-bot5.md) |
| 67 | 2026-10-23 | `33a035f8` | 6 | Engineer | Dominion | levelling | reached_target | [report](test-reports/day-one-engineer-strict-2026-10-23-dominion-human-4h-bot6.md) |
| 68 | 2026-10-23 | `33a035f8` | 6 | Engineer | Exile | levelling | stopped | [report](test-reports/day-one-engineer-strict-2026-10-23-exile-human-4h-bot6.md) |
| 69 | 2026-10-23 | `33a035f8` | 6 | Esper | Dominion | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-23-dominion-human-4h-bot6.md) |
| 70 | 2026-10-23 | `33a035f8` | 6 | Esper | Exile | levelling | reached_target | [report](test-reports/day-one-esper-strict-2026-10-23-exile-human-4h-bot6.md) |
| 71 | 2026-10-23 | `33a035f8` | 6 | Medic | Dominion | levelling | reached_target | [report](test-reports/day-one-medic-strict-2026-10-23-dominion-human-4h-bot6.md) |
| 72 | 2026-10-23 | `33a035f8` | 6 | Medic | Exile | levelling | reached_target | [report](test-reports/day-one-medic-strict-2026-10-23-exile-human-4h-bot6.md) |
| 73 | 2026-10-23 | `33a035f8` | 6 | Spellslinger | Dominion | levelling | reached_target | [report](test-reports/day-one-spellslinger-strict-2026-10-23-dominion-human-4h-bot6.md) |
| 74 | 2026-10-23 | `33a035f8` | 6 | Spellslinger | Exile | levelling | reached_target | [report](test-reports/day-one-spellslinger-strict-2026-10-23-exile-human-4h-bot6.md) |
| 75 | 2026-10-23 | `33a035f8` | 6 | Stalker | Dominion | levelling | stopped | [report](test-reports/day-one-stalker-strict-2026-10-23-dominion-human-4h-bot6.md) |
| 76 | 2026-10-23 | `33a035f8` | 6 | Stalker | Exile | levelling | reached_target | [report](test-reports/day-one-stalker-strict-2026-10-23-exile-human-4h-bot6.md) |
| 77 | 2026-10-23 | `33a035f8` | 6 | Warrior | Dominion | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-23-dominion-human-4h-bot6.md) |
| 78 | 2026-10-23 | `33a035f8` | 6 | Warrior | Exile | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-23-exile-human-4h-bot6.md) |
| 79 | 2026-10-24 | `fd69f22f` | 9 | Engineer | Exile | levelling | stopped | [report](test-reports/day-one-engineer-strict-2026-10-24-exile-human-4h-bot9b.md) |
| 80 | 2026-10-24 | `973098ef` | 9 | Esper | Exile | levelling | stopped | [report](test-reports/day-one-esper-strict-2026-10-24-exile-human-4h-bot9.md) |
| 81 | 2026-10-24 | `fd69f22f` | 9 | Medic | Exile | levelling | stopped | [report](test-reports/day-one-medic-strict-2026-10-24-exile-human-4h-bot9b.md) |
| 82 | 2026-10-24 | `973098ef` | 9 | Spellslinger | Dominion | levelling | stopped | [report](test-reports/day-one-spellslinger-strict-2026-10-24-dominion-human-4h-bot9.md) |
| 83 | 2026-10-24 | `fd69f22f` | 9 | Spellslinger | Dominion | levelling | stopped | [report](test-reports/day-one-spellslinger-strict-2026-10-24-dominion-human-4h-bot9b.md) |
| 84 | 2026-10-24 | `973098ef` | 9 | Spellslinger | Exile | levelling | stopped | [report](test-reports/day-one-spellslinger-strict-2026-10-24-exile-human-4h-bot9.md) |
| 85 | 2026-10-24 | `973098ef` | 9 | Stalker | Exile | levelling | stopped | [report](test-reports/day-one-stalker-strict-2026-10-24-exile-human-4h-bot9.md) |
| 86 | 2026-10-24 | `973098ef` | 9 | Warrior | Dominion | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-24-dominion-human-4h-bot9.md) |
| 87 | 2026-10-24 | `973098ef` | 9 | Warrior | Exile | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-24-exile-human-4h-bot9.md) |
| 88 | 2026-10-24 | `fd69f22f` | 9 | Warrior | Exile | levelling | stopped | [report](test-reports/day-one-warrior-strict-2026-10-24-exile-human-4h-bot9b.md) |
| 89 | 2026-10-25 | `faa6bcee` | 11 | Engineer | Exile | levelling | reached_target | not yet published |
| 90 | 2026-10-25 | `faa6bcee` | 11 | Esper | Exile | levelling | reached_target | not yet published |
| 91 | 2026-10-25 | `faa6bcee` | 11 | Medic | Exile | levelling | reached_target | not yet published |
| 92 | 2026-10-25 | `faa6bcee` | 11 | Stalker | Exile | levelling | reached_target | not yet published |
| 93 | 2026-10-25 | `faa6bcee` | 11 | Esper | Dominion | levelling | reached_target | not yet published |
| 94 | 2026-10-25 | `faa6bcee` | 11 | Medic | Dominion | levelling | reached_target | not yet published |
| 95 | 2026-10-25 | `faa6bcee` | 11 | Stalker | Dominion | levelling | reached_target | not yet published |
| 96 | 2026-10-26 | `e7d733a4` | 13 | Warrior | Dominion | levelling | reached_target | not yet published |
| 97 | 2026-10-26 | `8c8d6927` | 13 | Engineer | Dominion | levelling | reached_target | not yet published |
| 98 | 2026-10-26 | `8c8d6927` | 13 | Spellslinger | Dominion | levelling | reached_target | not yet published |
| 99 | 2026-10-26 | `8c8d6927` | 13 | Spellslinger | Exile | levelling | stopped | not yet published |
| 100 | 2026-10-26 | `8c8d6927` | 13 | Warrior | Exile | levelling | reached_target | not yet published |
| 101 | 2026-10-26 | `0efc6045` | 13 | Esper | Exile | levelling | reached_target | not yet published |
| 102 | 2026-10-26 | `0efc6045` | 13 | Stalker | Dominion | levelling | reached_target | not yet published |
| 103 | 2026-10-26 | `0efc6045` | 13 | Engineer | Exile | levelling | reached_target | not yet published |
| 104 | 2026-10-26 | `fff1e4c8` | 13 | Medic | Exile | levelling | reached_target | not yet published |
| 105 | 2026-10-26 | `fff1e4c8` | 13 | Esper | Dominion | levelling | reached_target | not yet published |
| 106 | 2026-10-26 | `fff1e4c8` | 13 | Stalker | Exile | levelling | reached_target | not yet published |
| 107 | 2026-10-26 | `28e69070` | 14 | Spellslinger | Exile | levelling | stopped | not yet published |
| 108 | 2026-10-26 | `5aad6896` | 14 | Warrior | Dominion | levelling | reached_target | not yet published |
| 109 | 2026-10-26 | `5aad6896` | 14 | Warrior | Exile | levelling | reached_target | not yet published |
| 110 | 2026-10-26 | `5aad6896` | 14 | Engineer | Dominion | levelling | reached_target | not yet published |
| 111 | 2026-10-26 | `5aad6896` | 14 | Esper | Dominion | levelling | reached_target | not yet published |
| 112 | 2026-10-26 | `5aad6896` | 14 | Medic | Dominion | levelling | reached_target | not yet published |
| 113 | 2026-10-26 | `5aad6896` | 14 | Spellslinger | Dominion | levelling | reached_target | not yet published |
| 114 | 2026-10-26 | `5aad6896` | 14 | Stalker | Dominion | levelling | reached_target | not yet published |
| 115 | 2026-10-26 | `5aad6896` | 14 | Engineer | Exile | levelling | reached_target | not yet published |
| 116 | 2026-10-26 | `5aad6896` | 14 | Esper | Exile | levelling | reached_target | not yet published |
| 117 | 2026-10-26 | `5aad6896` | 14 | Medic | Exile | levelling | reached_target | not yet published |
| 118 | 2026-10-26 | `5aad6896` | 14 | Stalker | Exile | levelling | reached_target | not yet published |
| 119 | 2026-10-26 | `aaf61185` | 14 | Stalker | Dominion | levelling | reached_target | not yet published |
| 120 | 2026-10-27 | `cbdb5331` | 14 | Esper | Exile | levelling | stopped | not yet published |
| 121 | 2026-10-27 | `b3095e60` | 14 | Esper | Dominion | levelling | reached_target | not yet published |
| 122 | 2026-10-27 | `b3095e60` | 14 | Warrior | Dominion | levelling | reached_target | not yet published |
| 123 | 2026-10-27 | `b3095e60` | 14 | Engineer | Exile | levelling | reached_target | not yet published |
| 124 | 2026-10-27 | `b3095e60` | 14 | Spellslinger | Exile | levelling | stopped | not yet published |
| 125 | 2026-10-27 | `b3095e60` | 14 | Engineer | Dominion | levelling | reached_target | not yet published |
| 126 | 2026-10-27 | `b3095e60` | 14 | Spellslinger | Dominion | levelling | reached_target | not yet published |
| 127 | 2026-10-27 | `b3095e60` | 14 | Medic | Exile | levelling | reached_target | not yet published |
| 128 | 2026-10-27 | `b3095e60` | 14 | Warrior | Exile | levelling | reached_target | not yet published |
| 129 | 2026-10-27 | `b3095e60` | 14 | Medic | Dominion | levelling | reached_target | not yet published |
| 130 | 2026-10-27 | `b3095e60` | 14 | Stalker | Dominion | levelling | reached_target | not yet published |
| 131 | 2026-10-27 | `b3095e60` | 14 | Stalker | Exile | levelling | reached_target | not yet published |

## What blocked the quests

The blockers behind the `S` cells, by kind: the number of quests on which a run saw one.

| Blocker | Quests |
|---|---:|
| objective_stuck | 24 |
| turn_in_refused | 12 |
| no_live_target | 3 |
| quest_not_achieved | 2 |
| accept_refused | 1 |
| no_receiver | 1 |
| no_spawn | 1 |
| unsupported_objective | 1 |

## Exile

609 quests. Ordered by level, then quest id.

| Quest | Level | Zone | Title | Warrior | Engineer | Esper | Medic | Stalker | Spellslinger |
|---:|---:|---|---|:---:|:---:|:---:|:---:|:---:|:---:|
| 2520 | 1 | - | Take Me Away! | - | - | - | - | - | - |
| 3142 | 1 | - | [Discovery Prototype] Broken Weapon | - | - | - | - | - | - |
| 5466 | 1 | - | Alvin's Item Quest | - | - | - | - | - | - |
| 6735 | 1 | The Gambler's Ruin | Cryo Crisis | - | - | - | - | - | - |
| 6832 | 1 | The Gambler's Ruin | Medbay Mayhem | - | - | - | - | - | - |
| 7543 | 1 | - | Delayed Phase Change | - | - | - | - | - | - |
| 8475 | 1 | - | Level 15 | - | - | - | - | - | - |
| 8476 | 1 | - | Level 20 | - | - | - | - | - | - |
| 8477 | 1 | - | Level 30 | - | - | - | - | - | - |
| 8478 | 1 | - | Level 40 | - | - | - | - | - | - |
| 8479 | 1 | - | Level 50 | - | - | - | - | - | - |
| 8689 | 1 | - | Demo a Barrel Roll! | - | - | - | - | - | - |
| 8862 | 1 | - | Transport Your Character to the Core Test Hub | - | - | - | - | - | - |
| 9167 | 1 | - | Level 25 | - | - | - | - | - | - |
| 9168 | 1 | - | Level 35 | - | - | - | - | - | - |
| 9169 | 1 | - | Level 45 | - | - | - | - | - | - |
| 9267 | 1 | - | Perpetual Emotion | - | - | - | - | - | - |
| 9271 | 1 | - | Guarded Gifts | - | - | - | - | - | - |
| 9276 | 1 | - | Incongruous Implications | - | - | - | - | - | - |
| 9279 | 1 | - | Tall Drink of Water | - | - | - | - | - | - |
| 9281 | 1 | - | Waste Not, Want Not | - | - | - | - | - | - |
| 9284 | 1 | - | Firewalker with Me | - | - | - | - | - | - |
| 9285 | 1 | - | Tails of Interest | - | - | - | - | - | - |
| 9298 | 1 | - | Preventative Medicine | - | - | - | - | - | - |
| 9300 | 1 | - | Milk Steak | - | - | - | - | - | - |
| 9309 | 1 | - | On the Rocks | - | - | - | - | - | - |
| 9310 | 1 | - | Coming Up Roses | - | - | - | - | - | - |
| 9311 | 1 | - | The Windswept Precipice of Galeras | - | - | - | - | - | - |
| 9313 | 1 | - | Sticks and Moonstones | - | - | - | - | - | - |
| 9314 | 1 | - | Egg-sterminator | - | - | - | - | - | - |
| 9315 | 1 | - | A Hop, Skip, and Jump | - | - | - | - | - | - |
| 9316 | 1 | - | Executor Executer | - | - | - | - | - | - |
| 9327 | 1 | - | Rebel Yell | - | - | - | - | - | - |
| 9328 | 1 | - | Defiant We Stand | - | - | - | - | - | - |
| 9330 | 1 | - | Metal Health | - | - | - | - | - | - |
| 9331 | 1 | - | All-Star Defender | - | - | - | - | - | - |
| 9332 | 1 | - | League Legend | - | - | - | - | - | - |
| 9333 | 1 | - | Hell Is Empty | - | - | - | - | - | - |
| 9334 | 1 | - | The Devils Are Here | - | - | - | - | - | - |
| 9335 | 1 | - | Head of the Family | - | - | - | - | - | - |
| 9336 | 1 | - | Don't Stop Believing | - | - | - | - | - | - |
| 9337 | 1 | - | I Am a Pioneer | - | - | - | - | - | - |
| 9338 | 1 | - | Brave Stars | - | - | - | - | - | - |
| 9339 | 1 | - | Not Osun Around | - | - | - | - | - | - |
| 9340 | 1 | - | Here Come the Osun | - | - | - | - | - | - |
| 9341 | 1 | - | Heart of the Storm | - | - | - | - | - | - |
| 9342 | 1 | - | Skydivers | - | - | - | - | - | - |
| 9343 | 1 | - | You Versus the Skullcano | - | - | - | - | - | - |
| 9344 | 1 | - | The Golden Touch | - | - | - | - | - | - |
| 9345 | 1 | - | Vitara's Champion | - | - | - | - | - | - |
| 9346 | 1 | - | Twisted Sisters | - | - | - | - | - | - |
| 9347 | 1 | - | Severus Sniped | - | - | - | - | - | - |
| 9351 | 1 | - | Baron of the North | - | - | - | - | - | - |
| 9352 | 1 | - | Summoner's Smite | - | - | - | - | - | - |
| 9353 | 1 | - | A Plan Comes Together | - | - | - | - | - | - |
| 9354 | 1 | - | Meet the Elite | - | - | - | - | - | - |
| 9355 | 1 | - | All in the Family | - | - | - | - | - | - |
| 9356 | 1 | - | Keeping Friends Close | - | - | - | - | - | - |
| 9357 | 1 | - | Necessary Supplies | - | - | - | - | - | - |
| 9358 | 1 | - | Dangerously Well-Prepared | - | - | - | - | - | - |
| 9359 | 1 | - | Slave for You | - | - | - | - | - | - |
| 9360 | 1 | - | Emancipation | - | - | - | - | - | - |
| 9361 | 1 | - | Howling Mad | - | - | - | - | - | - |
| 9362 | 1 | - | Tempest Breaker | - | - | - | - | - | - |
| 9363 | 1 | - | Fish Fry | - | - | - | - | - | - |
| 9364 | 1 | - | Who's the Bosun? | - | - | - | - | - | - |
| 9365 | 1 | - | Corrupted Cleaver | - | - | - | - | - | - |
| 9366 | 1 | - | Moonslayer | - | - | - | - | - | - |
| 9379 | 1 | - | The Blood of My Enemies | - | - | - | - | - | - |
| 9380 | 1 | - | Lamentations of the Losers | - | - | - | - | - | - |
| 9381 | 1 | - | Hall Monitor | - | - | - | - | - | - |
| 9382 | 1 | - | Point Protector | - | - | - | - | - | - |
| 9383 | 1 | - | And I Helped | - | - | - | - | - | - |
| 9384 | 1 | - | Tiki Warrior | - | - | - | - | - | - |
| 9385 | 1 | - | Tiki Triumphant | - | - | - | - | - | - |
| 9386 | 1 | - | No Respect for Tradition | - | - | - | - | - | - |
| 9388 | 1 | - | It Belongs in a Museum! | - | - | - | - | - | - |
| 9389 | 1 | - | All You Can Carry | - | - | - | - | - | - |
| 9400 | 1 | - | By Eldan Design | - | - | - | - | - | - |
| 9401 | 1 | - | Breaking Ground (And Heads) | - | - | - | - | - | - |
| 9402 | 1 | - | Block Party | - | - | - | - | - | - |
| 9403 | 1 | - | Manifest Destiny | - | - | - | - | - | - |
| 9516 | 1 | - | Bobbing for Bob | - | - | - | - | - | - |
| 9525 | 1 | - | Corrupted Within | - | - | - | - | - | - |
| 9526 | 1 | - | Ruthless | - | - | - | - | - | - |
| 9527 | 1 | - | Pillar Hop | - | - | - | - | - | - |
| 9528 | 1 | - | Reconstructive Surgery | - | - | - | - | - | - |
| 9529 | 1 | - | Grazer Blazer | - | - | - | - | - | - |
| 9530 | 1 | - | Death to the Defiler | - | - | - | - | - | - |
| 9531 | 1 | - | How Hard Can It Bee? | - | - | - | - | - | - |
| 9533 | 1 | - | Into the Maw of Blackness | - | - | - | - | - | - |
| 9534 | 1 | - | Black Fangs | - | - | - | - | - | - |
| 9535 | 1 | - | Orb of Power | - | - | - | - | - | - |
| 9536 | 1 | - | Keepin' It Arboreal | - | - | - | - | - | - |
| 9537 | 1 | - | Elemental Extraction | - | - | - | - | - | - |
| 9538 | 1 | - | Bloodthirsty | - | - | - | - | - | - |
| 9539 | 1 | - | Fiendish Flier | - | - | - | - | - | - |
| 9540 | 1 | - | Perfect Pitch | - | - | - | - | - | - |
| 9541 | 1 | - | Dreadwatcher Beater | - | - | - | - | - | - |
| 9542 | 1 | - | The Distributor of Justice | - | - | - | - | - | - |
| 9543 | 1 | - | Scrappin' and Survivin' | - | - | - | - | - | - |
| 9544 | 1 | - | Malevolent Marbles | - | - | - | - | - | - |
| 9554 | 1 | - | A Planet Divided | - | - | - | - | - | - |
| 9622 | 1 | - | Heading Them Off | - | - | - | - | - | - |
| 9623 | 1 | - | A Bit of a Torrent | - | - | - | - | - | - |
| 9624 | 1 | - | It's the Bomb | - | - | - | - | - | - |
| 9625 | 1 | - | Dropping a Bombshell | - | - | - | - | - | - |
| 9626 | 1 | - | Smart Bomber | - | - | - | - | - | - |
| 9643 | 1 | Thayd | What's Cookin'? | - | - | - | - | - | - |
| 9793 | 1 | - | Need Batteries | - | - | - | - | - | - |
| 9794 | 1 | - | Give Batteries | - | - | - | - | - | - |
| 9820 | 1 | - | Need Remote Control | - | - | - | - | - | - |
| 9821 | 1 | - | Need Cell Phone Plan | - | - | - | - | - | - |
| 9822 | 1 | - | Need Component D | - | - | - | - | - | - |
| 9823 | 1 | - | Need Component E | - | - | - | - | - | - |
| 9824 | 1 | - | Need Component F | - | - | - | - | - | - |
| 9825 | 1 | - | Need Component F | - | - | - | - | - | - |
| 9826 | 1 | - | Need Component H | - | - | - | - | - | - |
| 9827 | 1 | - | Need Component I | - | - | - | - | - | - |
| 10045 | 1 | Cryo Awakening Protocol | Cryo Awakening Protocol | - | - | - | - | - | - |
| 10141 | 1 | - | Maskerade | - | - | - | - | - | - |
| 10142 | 1 | - | Happy Hunting Grond | - | - | - | - | - | - |
| 10143 | 1 | - | Between Drokk and a Hard Place | - | - | - | - | - | - |
| 10144 | 1 | - | Forging Ahead | - | - | - | - | - | - |
| 10145 | 1 | - | Time to Duel | - | - | - | - | - | - |
| 10405 | 1 | - | The Gladiator's Weapon | - | - | - | - | - | - |
| 10406 | 1 | - | The Gladiator's Chest | - | - | - | - | - | - |
| 10407 | 1 | - | The Gladiator's Legs | - | - | - | - | - | - |
| 10408 | 1 | - | The Gladiator's Helm | - | - | - | - | - | - |
| 10409 | 1 | - | The Gladiator's Shoulders | - | - | - | - | - | - |
| 10410 | 1 | - | The Gladiator's Gloves | - | - | - | - | - | - |
| 10411 | 1 | - | The Gladiator's Boots | - | - | - | - | - | - |
| 10464 | 1 | - | Dungeon Crawler | - | - | - | - | - | - |
| 10465 | 1 | - | Allusion of Grandeur | - | - | - | - | - | - |
| 10466 | 1 | - | Strained Effort | - | - | - | - | - | - |
| 10467 | 1 | - | X Marks the Spot | - | - | - | - | - | - |
| 10468 | 1 | - | Blame the Controller | - | - | - | - | - | - |
| 10469 | 1 | - | Daemon Hunter | - | - | - | - | - | - |
| 10472 | 1 | - | Wreaking Havik | - | - | - | - | - | - |
| 10513 | 1 | Nexus Virtuality | Navigating Nexus | - | - | - | - | - | - |
| 10518 | 1 | Nexus Virtuality | The Face of the Enemy | - | - | - | - | - | - |
| 10527 | 1 | Nexus Virtuality | Navigating Nexus | - | - | - | - | - | - |
| 10568 | 1 | - | Curse of the Scorned | - | - | - | - | - | - |
| 10569 | 1 | - | Curse of the Fearful | - | - | - | - | - | - |
| 10570 | 1 | - | Curse of the Thinker | - | - | - | - | - | - |
| 10571 | 1 | - | Curse of the Heavy Burden | - | - | - | - | - | - |
| 10572 | 1 | - | Curse of the Thief | - | - | - | - | - | - |
| 10573 | 1 | - | Curse of the Lame | - | - | - | - | - | - |
| 10580 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10581 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10582 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10583 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10584 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10585 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10586 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10595 | 1 | - | Scavenging Booty | - | - | - | - | - | - |
| 10596 | 1 | - | Lay Waste to Laveka | - | - | - | - | - | - |
| 10597 | 1 | - | Best of the Bloodied | - | - | - | - | - | - |
| 10598 | 1 | - | Break her Dark-Heart | - | - | - | - | - | - |
| 6742 | 2 | The Gambler's Ruin | Green Thumb | - | - | - | - | - | - |
| 6758 | 2 | The Gambler's Ruin | Deck Sweeper | - | - | - | - | - | - |
| 8913 | 2 | The Gambler's Ruin | Warbot Worries | - | - | - | - | - | - |
| 10519 | 2 | Nexus Virtuality | Servicing Circuitry | C109 | C115 | C116 | C117 | C118 | - |
| 10520 | 2 | Nexus Virtuality | Deconstruct the Construct | C109 | C115 | C116 | C117 | C118 | - |
| 10525 | 2 | Nexus Virtuality | A Claim to Stake | C109 | C115 | C116 | C117 | C118 | - |
| 10540 | 2 | Nexus Virtuality | Lots in Store! | C109 | C115 | C116 | C117 | C118 | - |
| 3480 | 3 | Northern Wilds | Reporting for Duty | C128 | C89 | C90 | C104 | C131 | C124 |
| 3486 | 3 | Northern Wilds | Empowered Tower | C128 | C89 | C90 | C104 | C131 | C124 |
| 3667 | 3 | Northern Wilds | The Tower | C128 | C89 | C90 | C104 | C131 | C124 |
| 3689 | 3 | Northern Wilds | Body in the Snow | C128 | C89 | C90 | C104 | C131 | C124 |
| 3895 | 3 | - | Frozen Trophy | - | - | - | - | - | - |
| 6296 | 3 | Everstar Grove | Nature's Uprising | - | C123 | C120 | C127 | C106 | - |
| 6298 | 3 | Everstar Grove | Living Batteries | - | - | C9 | - | - | - |
| 6301 | 3 | Everstar Grove | Root Resuscitation | - | - | C9 | - | - | - |
| 6302 | 3 | Everstar Grove | Waking Elderoot | - | - | C9 | - | - | - |
| 6438 | 3 | Everstar Grove | The Serum is the Life | - | - | - | - | - | - |
| 6760 | 3 | The Gambler's Ruin | Nexus, Ho! | - | - | - | - | - | - |
| 7232 | 3 | - | Items and Levels for Skullcano! | - | - | - | - | - | - |
| 7234 | 3 | - | Ready Your Character for the Malgrave Trail | - | - | - | - | - | - |
| 8634 | 3 | - | Ready Your Character for Crimelords of Whitevale | - | - | - | - | - | - |
| 8804 | 3 | Everstar Grove | The Arboretum | - | S123 | C9 | - | - | - |
| 8820 | 3 | - | This Quest Has What Raiders Crave | - | - | - | - | - | - |
| 8854 | 3 | - | Ready Your Character for The Siege of Tempest Refuge | - | - | - | - | - | - |
| 8961 | 3 | Northern Wilds | Wreckage Refuge | C128 | C89 | C90 | C104 | C131 | C124 |
| 8970 | 3 | Everstar Grove | Perils of Alchemy | - | C123 | C120 | C127 | C106 | - |
| 8978 | 3 | Everstar Grove | Trampled Under Hoof | - | C123 | C120 | C127 | C106 | - |
| 9112 | 3 | Northern Wilds | Welcome to Northern Wilds | - | - | - | - | - | - |
| 9113 | 3 | Everstar Grove | Welcome to Everstar Grove | - | - | - | - | - | - |
| 10065 | 3 | Northern Wilds | Explorers Union | - | - | - | - | - | - |
| 10066 | 3 | Northern Wilds | Exile Academy of Science | - | - | - | - | - | - |
| 10067 | 3 | Northern Wilds | The Pioneering League | - | - | - | - | - | - |
| 10068 | 3 | Northern Wilds | Free Companies of Nexus | - | - | - | - | - | - |
| 10075 | 3 | Everstar Grove | Explorers Union | - | - | - | - | - | - |
| 10076 | 3 | Everstar Grove | Exile Academy of Science | - | - | - | - | - | - |
| 10077 | 3 | Everstar Grove | The Pioneering League | - | - | - | - | - | - |
| 10078 | 3 | Everstar Grove | Free Companies of Nexus | - | - | - | - | - | - |
| 10137 | 3 | Everstar Grove | Crazy Experiments | - | C123 | C120 | C127 | C106 | - |
| 10138 | 3 | Northern Wilds | Stormy Weather | C128 | C89 | C90 | C104 | C131 | C124 |
| 10510 | 3 | - | Learning to Shop | - | - | - | - | - | - |
| 10528 | 3 | Nexus Virtuality | Bon Voyage | - | - | - | - | - | - |
| 3521 | 4 | - | The Road Just Traveled | - | - | - | - | - | - |
| 3668 | 4 | Northern Wilds | Indigenous Intelligence | C128 | C89 | C90 | C104 | C131 | C124 |
| 3671 | 4 | Northern Wilds | Setting Up Camp | C128 | C89 | C90 | C104 | C131 | C124 |
| 3673 | 4 | Northern Wilds | Contact with Thayd | C128 | C68 | C70 | C72 | C131 | C107 |
| 3712 | 4 | Northern Wilds | Final Farewell | C128 | C89 | C90 | C104 | C131 | C124 |
| 3741 | 4 | Northern Wilds | Scattered Supplies | C128 | C89 | C90 | C104 | C131 | C124 |
| 3783 | 4 | Northern Wilds | Off with Her Head! | - | - | - | - | - | - |
| 3797 | 4 | Northern Wilds | Securing the Area | C128 | C89 | C90 | C104 | C131 | C124 |
| 3886 | 4 | Northern Wilds | Fiery Distraction | C128 | C68 | C70 | C72 | C131 | C107 |
| 4526 | 4 | Northern Wilds | Spatial Anomaly | C128 | C89 | C90 | C104 | C131 | C124 |
| 6303 | 4 | Everstar Grove | A Plagued Forest | - | - | C9 | - | - | - |
| 6304 | 4 | Everstar Grove | Save the Keepers | - | - | C9 | - | - | - |
| 6305 | 4 | Everstar Grove | Queen of the Blight | - | - | C9 | - | - | - |
| 6306 | 4 | Everstar Grove | Mender Bender | - | - | C9 | - | - | - |
| 6308 | 4 | Everstar Grove | Replanting Campaign | - | - | - | - | - | - |
| 6309 | 4 | Everstar Grove | A Lurking Threat | - | - | - | - | - | - |
| 7540 | 4 | Everstar Grove | Elderoot's Request | - | - | C9 | - | - | - |
| 8784 | 4 | Everstar Grove | Everything You Ever Wanted to Know | - | - | C9 | - | - | - |
| 8960 | 4 | Northern Wilds | Finding the Primal Disruptor | C128 | C89 | C90 | C104 | C131 | C124 |
| 9153 | 4 | Thayd | A Widow's Closure | C128 | C89 | C90 | C104 | C131 | C124 |
| 9430 | 4 | Quest Test Island | [TEST] Quest Test Island | - | - | - | - | - | - |
| 3121 | 5 | - | Soldier Background | - | - | - | - | - | - |
| 3123 | 5 | - | Scientist Background | - | - | - | - | - | - |
| 3124 | 5 | - | Explorer Background | - | - | - | - | - | - |
| 3125 | 5 | - | Settler Background | - | - | - | - | - | - |
| 3487 | 5 | Northern Wilds | Shellshock! | C128 | C68 | C70 | C104 | C131 | C74 |
| 3670 | 5 | Northern Wilds | Calm Before the Storm | C128 | C68 | C70 | C72 | C131 | C107 |
| 3781 | 5 | Northern Wilds | Captives of the Dominion | C128 | C89 | C90 | C104 | C131 | C107 |
| 3963 | 5 | Northern Wilds | More Important Than Revenge | C128 | C68 | C70 | C104 | C131 | C74 |
| 4881 | 5 | - | Ravenok Rumble | - | - | - | - | - | - |
| 4882 | 5 | - | A Royal Buzz | - | - | - | - | - | - |
| 4892 | 5 | - | Medusa Combat | - | - | - | - | - | - |
| 4893 | 5 | - | Sunfish Combat | - | - | - | - | - | - |
| 4894 | 5 | - | Wild Garr | - | - | - | - | - | - |
| 4895 | 5 | - | Spider Safety | - | - | - | - | - | - |
| 4896 | 5 | - | Dracus Fracas | - | - | - | - | - | - |
| 4897 | 5 | - | Moodie tooty fresh 'n' fruity | - | - | - | - | - | - |
| 4903 | 5 | - | Stand Against Stumpkin | - | - | - | - | - | - |
| 4904 | 5 | - | Garr Boss Disposal | - | - | - | - | - | - |
| 4922 | 5 | - | A Fistful of Lettuce | - | - | - | - | - | - |
| 6310 | 5 | Everstar Grove | Arwick's Revenge | - | - | C9 | - | - | - |
| 6311 | 5 | Everstar Grove | No Escape | - | - | C9 | - | - | - |
| 6312 | 5 | Everstar Grove | Dominion's Demise | - | - | C9 | - | - | - |
| 6335 | 5 | Everstar Grove | Taking the Offensive | - | - | C9 | - | - | - |
| 7539 | 5 | Everstar Grove | By the Throat | - | - | - | - | - | - |
| 8962 | 5 | Northern Wilds | A Banner Day | C128 | C89 | C90 | C104 | C131 | C124 |
| 8977 | 5 | Everstar Grove | For the Glory of the Dominion | - | C123 | C120 | C127 | C106 | - |
| 10162 | 5 | - | Rune Rundown | - | - | - | - | - | - |
| 1177 | 6 | - | Home on the Range | - | - | - | - | - | - |
| 3777 | 6 | Western Algoroc | By Leaps and Bounds | C128 | C123 | C120 | C127 | C131 | C124 |
| 3780 | 6 | Western Algoroc | Deadstar Annihilation | C128 | C123 | C120 | C127 | C131 | C124 |
| 4520 | 6 | Western Algoroc | Tremor Ridge Kidnappings | C128 | C123 | C120 | C127 | C131 | C124 |
| 4523 | 6 | Western Algoroc | Local Loftite Discoveries | C128 | C123 | C120 | C127 | C131 | C124 |
| 4541 | 6 | Western Algoroc | Troublesome Tremors | C128 | C123 | C120 | C127 | C131 | C124 |
| 4544 | 6 | Western Algoroc | Sweep and Clear | C128 | C123 | C120 | C127 | C131 | C124 |
| 4609 | 6 | Western Algoroc | The Loftite Hunt Begins | C128 | C123 | C120 | C127 | C131 | C124 |
| 4948 | 6 | Western Algoroc | Release the Hounds | C128 | C123 | C120 | C127 | C131 | C124 |
| 4949 | 6 | Western Algoroc | Tree Hugger | C128 | C123 | C120 | C127 | C131 | C124 |
| 4968 | 6 | Western Algoroc | A Heart of Stone | - | - | - | - | - | - |
| 4969 | 6 | Western Algoroc | A Hidden Threat | - | - | - | - | - | - |
| 5317 | 6 | Western Algoroc | An Eye for the Color | C128 | C123 | C120 | C127 | C131 | C124 |
| 5410 | 6 | Western Algoroc | Serve and Protect | C88 | C123 | C80 | C127 | C92 | C124 |
| 6670 | 6 | Western Celestion | Reclaiming Greenbough | C128 | C123 | C120 | C127 | C131 | C124 |
| 6671 | 6 | Western Celestion | A Fiery Escape | C128 | C123 | C101 | C127 | C131 | C124 |
| 6672 | 6 | Western Celestion | Greenbough Guardian | C128 | C123 | C101 | C127 | C131 | C124 |
| 6673 | 6 | Western Celestion | Firefighting | C128 | C123 | C101 | C127 | C131 | C124 |
| 6674 | 6 | Western Celestion | Catch and Release | C128 | C123 | C120 | C127 | C131 | C124 |
| 6675 | 6 | Western Celestion | From the Ashes of Greenbough | C128 | C123 | C120 | C127 | C131 | C124 |
| 6677 | 6 | Western Celestion | Restoring the Balance | C128 | C123 | C120 | C127 | C131 | C124 |
| 6678 | 6 | Western Celestion | Dear to My Heart | C128 | C123 | C120 | C127 | C131 | C124 |
| 6679 | 6 | Western Celestion | Flower Brigade | C128 | C123 | C120 | C127 | C131 | C124 |
| 6680 | 6 | Western Celestion | Nature's Nightlight | C128 | C123 | C120 | C127 | C131 | C124 |
| 6805 | 6 | Western Celestion | Journey to Woodhaven | C128 | C123 | C101 | C127 | C131 | C124 |
| 6834 | 6 | Western Celestion | SETTLER: Project Tutorial- Woodhaven | - | - | - | - | - | - |
| 6840 | 6 | Western Celestion | SETTLER: Pioneering League | - | - | - | - | - | - |
| 6844 | 6 | Everstar Grove | The Path to Celestion | - | - | C9 | - | - | - |
| 7109 | 6 | - | Unburied Remains | - | - | - | - | - | - |
| 7115 | 6 | Housing | Landscaping the Sky | - | - | - | - | - | - |
| 7361 | 6 | Western Algoroc | SETTLER: Building Infrastructure | - | - | - | - | - | - |
| 7620 | 6 | Western Algoroc | The Soul of Gloomstone | - | - | - | - | - | - |
| 8860 | 6 | Western Celestion | The Protectors of Celestion | C128 | C123 | C120 | C127 | C131 | C124 |
| 8953 | 6 | Western Algoroc | The Algoroc Accord | C128 | C123 | C120 | C127 | C131 | C124 |
| 9087 | 6 | Western Celestion | Touring Woodhaven | C128 | C123 | C120 | C127 | C131 | C124 |
| 9145 | 6 | Farside | Cryogenically Frozen Squirg | - | - | - | - | - | - |
| 9147 | 6 | Grimvault | Genesis Prime Figurine | - | - | - | - | - | - |
| 9164 | 6 | Algoroc | Touring Tremor Ridge | C128 | C123 | C120 | C127 | C131 | C124 |
| 9258 | 6 | - | The Old Ultrabot Violence | - | - | - | - | - | - |
| 9260 | 6 | - | Warbot, What is it Good for? | - | - | - | - | - | - |
| 9261 | 6 | - | Everstar Tank Police | - | - | - | - | - | - |
| 9262 | 6 | - | Megatech Assault | - | - | - | - | - | - |
| 9422 | 6 | Celestion | Venture into Celestion | alt | alt | alt | alt | alt | alt |
| 9452 | 6 | Algoroc | Venture into Algoroc! | C128 | C123 | C120 | C127 | C131 | C124 |
| 9838 | 6 | Algoroc | Expedition: Lost in the Ring | alt | alt | alt | alt | alt | alt |
| 9873 | 6 | Celestion | Expedition: Lost in the Ring | alt | alt | alt | alt | alt | alt |
| 9879 | 6 | - | Combat Training | - | - | - | - | - | - |
| 10037 | 6 | Deradune | Support Training: Tanking | S128 | S123 |  |  | S131 |  |
| 10043 | 6 | Algoroc | Support Training: Healing |  |  | C120 | C127 |  | C99 |
| 10069 | 6 | Deradune | Support Training: Tanking | - | - |  |  | - |  |
| 10070 | 6 | Algoroc | Support Training: Tanking | alt | C123 |  |  | C106 |  |
| 10071 | 6 | Celestion | Support Training: Tanking | C128 | C89 |  |  | C131 |  |
| 10072 | 6 | Celestion | Support Training: Healing |  |  | C90 | C104 |  | C124 |
| 10073 | 6 | Deradune | Support Training: Healing |  |  | S120 | S127 |  | S124 |
| 10074 | 6 | Ellevar | Support Training: Healing |  |  | - | - |  | - |
| 10126 | 6 | Fragment Zero | Expedition: They Came from Fragment Zero! | C128 | C123 | C120 | C127 | C131 | C124 |
| 3792 | 7 | Western Algoroc | Trapped | C128 | C123 | C120 | C127 | C131 | C124 |
| 4519 | 7 | Western Algoroc | Protostar SOS | C128 | C123 | C120 | C127 | C131 | C124 |
| 4525 | 7 | Western Algoroc | Repairing the Core | C128 | C123 | C120 | C127 | C131 | C124 |
| 4527 | 7 | Western Algoroc | Irradiated Creatures | C128 | C123 | C120 | C127 | C131 | C124 |
| 4528 | 7 | Western Algoroc | Bots Can't Swim | C128 | C123 | C120 | C127 | C131 | C124 |
| 4530 | 7 | Western Algoroc | Protostar Pure Loftite Survey | C128 | C123 | C120 | C127 | C131 | C124 |
| 4536 | 7 | Western Algoroc | Yeti Extermination | C128 | C123 | C120 | C127 | C131 | C124 |
| 4946 | 7 | Western Algoroc | Dragged Off.... | C128 | C123 | C120 | C127 | C131 | C124 |
| 4951 | 7 | Western Algoroc | Weapons of War | C128 | C123 | C120 | C127 | C131 | C124 |
| 6618 | 7 | Western Celestion | Sanctuary Enshrined | C128 | C123 | C120 | C127 | C131 | C124 |
| 6619 | 7 | Western Celestion | The Watcher's Way | C128 | C123 | C120 | C127 | C131 | C124 |
| 6620 | 7 | Western Celestion | Predators and Prey | C128 | C123 | C120 | C127 | C131 | C124 |
| 6621 | 7 | Western Celestion | Tools of the Trade | C100 | C123 | C120 | C127 | C131 | C107 |
| 6623 | 7 | Western Celestion | Stitched Together | C128 | C123 | C120 | C127 | C131 | C124 |
| 6624 | 7 | Western Celestion | Composing a Toxoid | C128 | C123 | C101 | C127 | C131 | C124 |
| 6625 | 7 | Western Celestion | Flush the Ambush | C128 | C123 | C120 | C127 | C131 | C124 |
| 6628 | 7 | Western Celestion | A Heralded Horn | C128 | C123 | C120 | C127 | C131 | C124 |
| 6629 | 7 | Western Celestion | Watcher's Warning | C128 | C123 | C120 | C127 | C131 | C124 |
| 6630 | 7 | Western Celestion | Doom's Sting | - | - | - | - | - | - |
| 6676 | 7 | Western Celestion | A Failed Experiment | - | - | - | - | - | - |
| 6819 | 7 | Western Celestion | Making Amends | - | - | - | - | - | - |
| 9025 | 7 | Western Celestion | An Explorer's Delicacy | C128 | C123 | C120 | C127 | C131 | C124 |
| 9155 | 7 | - | [Beta] Weekly Costume Piece! | - | - | - | - | - | - |
| 9156 | 7 | - | [Beta] Weekly Costume Piece! | - | - | - | - | - | - |
| 9157 | 7 | - | [Beta] Weekly Costume Piece! | - | - | - | - | - | - |
| 9158 | 7 | - | [Beta] Weekly Costume Piece! | - | - | - | - | - | - |
| 9272 | 7 | - | Highland Beef | - | - | - | - | - | - |
| 9273 | 7 | - | Cowards! | - | - | - | - | - | - |
| 3765 | 8 | Western Algoroc | He's the Brains | C128 | C123 | C120 | C127 | C131 | C124 |
| 3766 | 8 | Western Algoroc | They're Back! | C128 | C123 | C120 | C127 | C131 | C124 |
| 3769 | 8 | Western Algoroc | Up, Up, and Away | C128 | C123 | C101 | C127 | C131 | C124 |
| 3770 | 8 | Western Algoroc | Finish Him! | S128 | C103 | C101 | C104 | C131 | C107 |
| 3771 | 8 | Western Algoroc | Disturbing Data | C128 | C123 | C101 | C127 | C131 | C124 |
| 3782 | 8 | Western Algoroc | Dead Silence | C128 | C123 | C120 | C127 | C131 | C124 |
| 3785 | 8 | Western Algoroc | Unwelcome Guests | C128 | C123 | C120 | C127 | C131 | C124 |
| 3786 | 8 | Western Algoroc | Technical Difficulties | C128 | C123 | C120 | C127 | C131 | C124 |
| 3889 | 8 | Western Algoroc | WANTED: Demonclaw [GROUP 2+] | C6 | C1 | C25 | C27 | C5 | C4 |
| 4538 | 8 | Western Algoroc | Expensive Diet | C128 | C123 | C101 | C127 | C131 | C124 |
| 4539 | 8 | Western Algoroc | Carcass Discovery | - | - | - | - | - | - |
| 4540 | 8 | Western Algoroc | Trouble in Tremor Ridge | alt | alt | alt | alt | alt | alt |
| 4952 | 8 | Western Algoroc | DRED Reckoning | C128 | C123 | C120 | C127 | C131 | C124 |
| 4970 | 8 | Western Algoroc | A Miner's Trophy | - | - | - | - | - | - |
| 4971 | 8 | Western Algoroc | Marooned | C128 | C123 | C120 | C127 | C131 | C124 |
| 5284 | 8 | Western Algoroc | Mining Opportunity | C66 | C68 | C70 | C60 | C64 | C48 |
| 6622 | 8 | Western Celestion | Preyfinder's Demise | C100 | C123 | C120 | C127 | C131 | C107 |
| 6626 | 8 | Western Celestion | End of the Elders | C100 | C123 | C120 | C127 | C131 | C107 |
| 6627 | 8 | Western Celestion | Back to Woodhaven | - | - | - | - | - | - |
| 6659 | 8 | Western Celestion | A Visit to the Doctor | C100 | C123 | C120 | C127 | C131 | C107 |
| 6660 | 8 | Western Celestion | Information Extraction | C128 | C123 | C120 | C127 | C131 | C124 |
| 6661 | 8 | Western Celestion | Moodie Necropsy | C128 | C123 | C120 | C127 | C131 | C124 |
| 6662 | 8 | Western Celestion | Grave Robbery | C128 | C123 | C120 | C127 | C131 | C124 |
| 6663 | 8 | Western Celestion | Relic Calling | C128 | C123 | C120 | C127 | C131 | C124 |
| 6665 | 8 | Western Celestion | Vegging Out | C128 | C123 | C120 | C91 | C131 | C124 |
| 6666 | 8 | Western Celestion | Bad Vibes | C128 | C123 | C120 | C127 | C131 | C124 |
| 6667 | 8 | Western Celestion | Moodoo Voodoo | C128 | C123 | C120 | C127 | C131 | C124 |
| 6668 | 8 | Western Celestion | Science Lesson | C128 | C123 | C120 | C127 | C131 | C124 |
| 6669 | 8 | Western Celestion | Dance, Moodie, Dance | C128 | C123 | C120 | C127 | C131 | C124 |
| 6797 | 8 | Western Celestion | Tampered Signals | C100 | C123 | C120 | C127 | C131 | C107 |
| 7613 | 8 | Western Celestion | WANTED: Grevitch the Gruesome [GROUP 2+] | C6 | C1 | C25 | C27 | C5 | C4 |
| 9263 | 8 | - | Boulder Got Back | - | - | - | - | - | - |
| 3912 | 9 | Central Algoroc | Roan Killers | C128 | C123 | C101 | C127 | C131 | C124 |
| 4023 | 9 | Central Algoroc | Gallow's Departed | C78 | C89 | C90 | C91 | C92 | C74 |
| 4109 | 9 | Central Algoroc | Stop the Drilling | C128 | C123 | C101 | C127 | C131 | C124 |
| 4703 | 9 | Central Algoroc | Gallow's Strife | alt | alt | alt | alt | alt | alt |
| 4705 | 9 | Central Algoroc | Vigilante Justice | C88 | C89 | C90 | C91 | C92 | C84 |
| 4707 | 9 | Central Algoroc | An Emergency of Granok Proportions | C88 | C89 | C90 | C91 | C92 | C84 |
| 4713 | 9 | Central Algoroc | Medical Mishap | C88 | C89 | C90 | C91 | C92 | C84 |
| 4714 | 9 | Central Algoroc | Miner Savior | C128 | C123 | C101 | C127 | C131 | C124 |
| 4764 | 9 | Central Algoroc | A Noble Deed | C128 | C123 | C101 | C127 | C131 | C124 |
| 4780 | 9 | Central Algoroc | Sizing Up the Situation | C128 | C123 | C101 | C127 | C131 | C124 |
| 4784 | 9 | Central Algoroc | The Justice Assembly | C88 | C89 | C90 | C91 | C92 | C84 |
| 4786 | 9 | Central Algoroc | An Explosive Disruption | C88 | C89 | C90 | C91 | C92 | C84 |
| 4789 | 9 | Central Algoroc | The Next Steps | C88 | C89 | C90 | C91 | C92 | C84 |
| 5021 | 9 | Central Algoroc | Fire and Forget | C88 | C89 | C90 | C91 | C92 | C84 |
| 5024 | 9 | Central Algoroc | Rotten Roan | C128 | C123 | C101 | C127 | C131 | C124 |
| 5234 | 9 | Central Algoroc | Alerting the Judge | C128 | C123 | C101 | C127 | C131 | C124 |
| 6997 | 9 | Central Celestion | Wayfarer's Passage | alt | alt | alt | alt | alt | alt |
| 6998 | 9 | Central Celestion | Gargantuan Tale | C128 | C123 | C101 | C127 | C131 | C124 |
| 6999 | 9 | Central Celestion | Hijunga Defenses | C128 | C123 | C101 | C127 | C131 | C124 |
| 7000 | 9 | Central Celestion | Rowsdower at Stake | C128 | C123 | C101 | C127 | C131 | C124 |
| 7001 | 9 | Central Celestion | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | C6 | C1 | C10 | C27 | C5 | C4 |
| 7002 | 9 | Central Celestion | Breaking Free | C128 | C123 | C101 | C127 | C131 | C124 |
| 7003 | 9 | Central Celestion | Swapping Troubles | C128 | C123 | C101 | C127 | C131 | C124 |
| 7004 | 9 | Central Celestion | Biting Back | C128 | C123 | C101 | C127 | C131 | C124 |
| 7005 | 9 | Central Celestion | Risky Riches | C128 | C123 | C101 | C127 | C131 | C124 |
| 7006 | 9 | Central Celestion | On to Sylvan Glade | C128 | C123 | C101 | C127 | C131 | C124 |
| 7022 | 9 | Central Celestion | Herbal Remedy | C128 | C123 | C101 | C127 | C131 | C124 |
| 7023 | 9 | Central Celestion | Sylvan Test of Spirit | C128 | C123 | C101 | C127 | C131 | C124 |
| 7024 | 9 | Central Celestion | Sylvan Test of Courage | C128 | C123 | C101 | C127 | C131 | C124 |
| 7025 | 9 | Central Celestion | Sylvan Test of Heart | C128 | C123 | C101 | C127 | C131 | C84 |
| 7055 | 9 | Central Celestion | Wayfarer's Passage | C100 | C123 | C80 | C127 | C131 | C107 |
| 7357 | 9 | Central Celestion | Trials of a Matria | C128 | C123 | C101 | C127 | C131 | C124 |
| 8759 | 9 | Central Celestion | Crowning Ceremony | C128 | C123 | C101 | C127 | C131 | C84 |
| 3915 | 10 | Central Algoroc | A Freebot Puzzle | C66 | C68 | C70 | C72 | C76 | C74 |
| 3925 | 10 | Central Algoroc | Slushed Away | C128 | C123 | C101 | C127 | C131 | C124 |
| 3927 | 10 | Central Algoroc | The War On Slush | C128 | C103 | C101 | C127 | C131 | C124 |
| 4711 | 10 | Central Algoroc | Prohibition | C128 | C123 | C101 | C127 | C131 | C124 |
| 4718 | 10 | Central Algoroc | Rummage for Clues | C128 | C123 | C101 | C127 | C131 | C124 |
| 4719 | 10 | Central Algoroc | Beyond the Realm of Medicine | C78 | C89 | C90 | C91 | C92 | C74 |
| 4723 | 10 | Central Algoroc | Thieving Skeech | C128 | C123 | C101 | C127 | C131 | C124 |
| 4785 | 10 | Central Algoroc | Emergency Extraction | C78 | C89 | C90 | C91 | C92 | C74 |
| 5034 | 10 | Central Algoroc | The Lurking Terror | C128 | C123 | C101 | C127 | C131 | C124 |
| 5424 | 10 | Algoroc | Crafting for the Exiles in Algoroc | - | - | - | - | - | - |
| 6968 | 10 | Central Celestion | Gather the Crew | C128 | C123 | C101 | C127 | C131 | C124 |
| 6969 | 10 | Central Celestion | Making Contact | C87 | C79 | C80 | C81 | C85 | C74 |
| 6970 | 10 | Central Celestion | Follow the Data | C78 | C68 | C70 | C81 | C85 | C74 |
| 6971 | 10 | Central Celestion | A Taste of Augmentation | C78 | C68 | C70 | C81 | C85 | C74 |
| 6972 | 10 | Central Celestion | Caretaker Showdown | C78 | C68 | C70 | C81 | C85 | C74 |
| 6973 | 10 | Central Celestion | Careful Pickings | C78 | C68 | C70 | C81 | C85 | C74 |
| 6974 | 10 | Central Celestion | Of Augmentation and Aggression | C78 | C79 | C80 | C81 | C85 | C74 |
| 6975 | 10 | Central Celestion | GOOPed! | C52 | C41 | C43 | C81 | C54 | C48 |
| 7502 | 10 | Celestion | Crafting for the Exiles in Celestion | - | - | - | - | - | - |
| 7590 | 10 | Central Celestion | Meet the Explorers Union | C128 | C123 | C101 | C127 | C131 | C74 |
| 8813 | 10 | Central Celestion | In Memory | C128 | C123 | C101 | C127 | C131 | C124 |
| 8857 | 10 | Central Algoroc | Crushing the Crowes | C128 | C123 | C101 | C127 | C131 | C124 |
| 9022 | 10 | Celestion | Learning Your Trades | - | - | - | - | - | - |
| 9023 | 10 | Algoroc | Learning Your Trades | - | - | - | - | - | - |
| 9036 | 10 | Celestion | A Salvageable Situation | - | - | - | - | - | - |
| 9043 | 10 | Algoroc | A Salvageable Situation | - | - | - | - | - | - |
| 9717 | 10 | Thayd | Pay Tribute! | - | - | - | - | - | - |
| 9744 | 10 | Thayd | The Scattered Pyre | - | - | - | - | - | - |
| 9760 | 10 | - | Jack Shade's Comin' | - | - | - | - | - | - |
| 9763 | 10 | - | [Dungeon] Protogames Preparations | C128 | C123 | C101 | C127 | C131 | C124 |
| 9777 | 10 | - | Academy Award | - | - | - | - | - | - |
| 9798 | 10 | - | [Dungeon] Academic Excellence | S33 | S23 | S25 | S27 | S31 | S29 |
| 10457 | 10 | Thayd | Crafting for the Exiles in Thayd | - | - | - | - | - | - |
| 3913 | 11 | Central Algoroc | WANTED: Blackpaw [GROUP 2+] | C6 | C1 | C25 | C27 | C5 | C4 |
| 3918 | 11 | Central Algoroc | Too Many Girrok! | C78 | C89 | C90 | C91 | C92 | C74 |
| 3930 | 11 | Central Algoroc | The Final Showdown | C78 | C89 | C90 | C91 | C92 | C62 |
| 3939 | 11 | Central Algoroc | Alpha Strike | C78 | C89 | C90 | C91 | C92 | C62 |
| 4029 | 11 | Central Algoroc | Choppin' Down Stumpkins | C128 | C123 | C101 | C127 | C131 | C124 |
| 4294 | 11 | Central Algoroc | A Call to Arm | C78 | C89 | C90 | C91 | C92 | C74 |
| 4727 | 11 | Central Algoroc | Seeking Forster | C78 | C89 | C90 | C91 | C92 | C62 |
| 4737 | 11 | Central Algoroc | Freedom at Any Cost | C128 | C123 | C101 | C127 | C131 | C124 |
| 4741 | 11 | Central Algoroc | Breakout | C128 | C123 | C70 | C127 | C131 | C124 |
| 4743 | 11 | Central Algoroc | Fiery Vengeance | C128 | C123 | C101 | C127 | C131 | C124 |
| 4771 | 11 | Central Algoroc | Automated Demolition | C78 | C89 | C90 | C91 | C92 | C74 |
| 5407 | 11 | Central Algoroc | Tracking the Trapper | C78 | C89 | C90 | C91 | C92 | C62 |
| 5408 | 11 | Central Algoroc | A Grim Inquisition | C128 | C123 | C101 | C127 | C106 | C124 |
| 5425 | 11 | Central Algoroc | Gallow's Savior | C78 | C89 | C90 | C91 | C92 | C62 |
| 6981 | 11 | Central Celestion | Ghost Intel | C78 | C68 | C70 | C72 | C76 | C74 |
| 6982 | 11 | Central Celestion | Reprogramming Interrogation | C78 | C68 | C70 | C72 | C76 | C74 |
| 6983 | 11 | Central Celestion | Sum Zero Aggressor | C78 | C68 | C70 | C72 | C76 | C74 |
| 6984 | 11 | Central Celestion | Divert Attention | C78 | C68 | C70 | C72 | C76 | C74 |
| 6985 | 11 | Central Celestion | Going Out with a Blast | C78 | C68 | C70 | C72 | C50 | C74 |
| 6986 | 11 | Central Celestion | Shoot for the Stars | C66 | C68 | C70 | C72 | C50 | C74 |
| 6987 | 11 | Central Celestion | Invasive Intelligence | C66 | C68 | C70 | C72 | C76 | C74 |
| 6989 | 11 | Central Celestion | Listen Like Shadows | C78 | C68 | C70 | C72 | C76 | C74 |
| 6990 | 11 | Central Celestion | Research and Development | C66 | C68 | C70 | C72 | C76 | C74 |
| 7051 | 11 | Central Celestion | Covert Communications | C78 | C68 | C70 | C72 | C76 | C74 |
| 7108 | 11 | Central Celestion | WANTED: Darkbite [GROUP 2+] | C6 | C1 | C25 | C27 | C5 | C4 |
| 7385 | 11 | Central Celestion | Mechanisms of War | - | - | - | - | - | - |
| 7616 | 11 | Central Algoroc | Corrupted Reconnaissance | C128 | C123 | C101 | C127 | C131 | C124 |
| 7617 | 11 | Central Algoroc | Rockridge Rascals | C128 | C123 | C101 | C127 | C131 | C124 |
| 7618 | 11 | Central Algoroc | Small But Effective | C128 | C123 | C101 | C127 | C131 | C124 |
| 7627 | 11 | Central Algoroc | Cat Burglary | C128 | C123 | C101 | C127 | C131 | C124 |
| 8816 | 11 | Central Celestion | Unwinding Webs | C128 | C123 | C101 | C127 | C131 | C124 |
| 8825 | 11 | Central Celestion | Popping Spiders | C128 | C123 | C101 | C127 | C131 | C124 |
| 8842 | 11 | Central Celestion | Invading Arachnids | C128 | C123 | C101 | C127 | C131 | C124 |
| 8853 | 11 | Central Celestion | Silk Prison | C128 | C123 | C101 | C127 | C131 | C124 |
| 9035 | 11 | Celestion | Breaking it Down | - | - | - | - | - | - |
| 9044 | 11 | Algoroc | Breaking It Down | - | - | - | - | - | - |
| 9264 | 11 | - | Yes, Sir, That's My Yeti | - | - | - | - | - | - |
| 4825 | 12 | Eastern Algoroc | Closing the Circuit | - | C103 | C43 | C45 | C76 | C47 |
| 4826 | 12 | Eastern Algoroc | Power Struggle | C128 | C123 | C101 | C127 | C131 | C124 |
| 4830 | 12 | Eastern Algoroc | Dangerous Science | C78 | C89 | C90 | C91 | C92 | C62 |
| 4832 | 12 | Eastern Algoroc | Unconventional Technology | - | - | - | - | - | - |
| 4842 | 12 | Eastern Algoroc | Power Surge | C128 | C123 | C101 | C127 | C131 | C124 |
| 4856 | 12 | Eastern Algoroc | The Best Offense | C128 | C123 | C101 | C127 | C131 | C124 |
| 4973 | 12 | Eastern Algoroc | WANTED: The Dredger [GROUP 2+] | C6 | C1 | C19 | C3 | C5 | C4 |
| 4978 | 12 | Eastern Algoroc | Coming in Hot! | C128 | C123 | C101 | C127 | C131 | C124 |
| 4982 | 12 | Eastern Algoroc | Following Orders | C128 | C103 | C90 | C127 | C131 | C107 |
| 4983 | 12 | Eastern Algoroc | Stone Compatriot Rescue | C128 | C123 | C101 | C127 | C131 | C124 |
| 4984 | 12 | Eastern Algoroc | Death from Above | C128 | C103 | C101 | C127 | C131 | C124 |
| 4987 | 12 | Eastern Algoroc | Spawned Out | S128 | C123 | C59 | C45 | C106 | C74 |
| 4989 | 12 | Eastern Algoroc | Clear a Path to Belle | C128 | C123 | C101 | C127 | C131 | C124 |
| 5318 | 12 | Eastern Algoroc | Grafted Gronyx | C128 | C103 | C101 | C127 | C131 | C107 |
| 5465 | 12 | Eastern Algoroc | Shields Up | C128 | C123 | C101 | C127 | C131 | C124 |
| 5469 | 12 | Eastern Algoroc | Scientific Sampling | C128 | C123 | C101 | C127 | C131 | C124 |
| 6909 | 12 | Northeastern Celestion | Botched Negotiations | C66 | C23 | C70 | C72 | C50 | C74 |
| 6952 | 12 | Northeastern Celestion | Primal Blades | C40 | C23 | C70 | C72 | C50 | C74 |
| 6953 | 12 | Northeastern Celestion | Trespasser | C66 | C68 | C70 | C72 | C50 | C74 |
| 6954 | 12 | Northeastern Celestion | Alchemy Hunt | C40 | C23 | C70 | C72 | C39 | C74 |
| 6955 | 12 | Northeastern Celestion | Seeking the Source | C66 | C57 | C70 | C72 | C50 | C74 |
| 6956 | 12 | Northeastern Celestion | The Lifeblood Pool | C66 | C57 | C70 | C72 | C50 | C74 |
| 6957 | 12 | Northeastern Celestion | Further Analysis | C66 | C57 | C70 | C72 | C50 | C74 |
| 6958 | 12 | Northeastern Celestion | An Ancient Sword | - | - | - | - | - | - |
| 6959 | 12 | Northeastern Celestion | Horizon | C66 | C23 | C70 | C72 | C50 | C74 |
| 6960 | 12 | Northeastern Celestion | Revealing the Source | C66 | C23 | C70 | C72 | C50 | C74 |
| 6961 | 12 | Northeastern Celestion | A Meeting of Minds | C66 | C68 | C70 | C72 | C50 | C74 |
| 6962 | 12 | Northeastern Celestion | A Caring Nurturer | C128 | C123 | C101 | C127 | C131 | C124 |
| 6963 | 12 | Northeastern Celestion | Indigenous Mapping | C128 | C123 | C101 | C127 | C131 | C124 |
| 6964 | 12 | Northeastern Celestion | Spilling Lifeblood | C66 | C57 | C70 | C72 | C50 | C74 |
| 6966 | 12 | Northeastern Celestion | Sapwork | C40 | C23 | C70 | C72 | C39 | C74 |
| 6978 | 12 | Northeastern Celestion | Auger Enhancements | C40 | S23 | C70 | C72 | C50 | C74 |
| 6979 | 12 | Northeastern Celestion | Godwood Ascension | C40 | - | C70 | C72 | C50 | C74 |
| 6995 | 12 | Northeastern Celestion | Primal Extraction | S14 | S8 | S2 | S11 | S12 | S4 |
| 7027 | 12 | Northeastern Celestion | Data Mining | C66 | C23 | C25 | C27 | C31 | C29 |
| 7028 | 12 | Northeastern Celestion | Surf's Way Up | C128 | C123 | C101 | C127 | C131 | C124 |
| 7635 | 12 | Eastern Algoroc | Augmentation Case Study | C128 | C123 | C101 | C127 | C131 | C124 |
| 9073 | 12 | Northeastern Celestion | Protective Weaves | C40 | - | C70 | C72 | - | C74 |
| 9269 | 12 | - | Steamed Gliders | - | - | - | - | - | - |
| 9304 | 12 | - | Eager Egg Hunt | - | - | - | - | - | - |
| 4828 | 13 | Eastern Algoroc | Breaching Security | - | C17 | - | - | - | - |
| 4829 | 13 | Eastern Algoroc | Precision Strike | - | C17 | - | - | - | - |
| 4834 | 13 | Eastern Algoroc | Trouble at the Excavation | alt | alt | alt | alt | alt | alt |
| 4853 | 13 | Eastern Algoroc | Last One In, Shut the Door | - | C103 | - | - | - | - |
| 4899 | 13 | Eastern Algoroc | Confronting the Caretaker | - | C103 | - | - | - | - |
| 4988 | 13 | Eastern Algoroc | The Core of Stonemore | - | - | - | - | - | - |
| 5261 | 13 | Eastern Algoroc | Caged Science | - | C17 | - | - | - | - |
| 5270 | 13 | Thayd | Travelin' to Thayd | - | C17 | - | - | - | - |
| 6897 | 13 | Northeastern Celestion | Decontamination | C128 | C103 | C90 | C127 | C131 | C107 |
| 6898 | 13 | Northeastern Celestion | On Chernobog's Trail | C128 | C103 | C90 | C127 | C131 | C107 |
| 6899 | 13 | Northeastern Celestion | Ring of Fire | C128 | C103 | C90 | C127 | C131 | C107 |
| 6900 | 13 | Northeastern Celestion | Ravenous Dusk | C128 | C103 | C90 | C127 | C131 | C107 |
| 6901 | 13 | Northeastern Celestion | The Reaper's Harvest | C128 | C103 | C90 | C127 | C131 | C107 |
| 6902 | 13 | Northeastern Celestion | Ravenous Reaping | C128 | C103 | C90 | C127 | C131 | C107 |
| 6903 | 13 | Northeastern Celestion | Sparks | C128 | C123 | C101 | C127 | C131 | C107 |
| 6904 | 13 | Northeastern Celestion | Tinder | C128 | C89 | C90 | C104 | C131 | C107 |
| 6905 | 13 | Northeastern Celestion | Vital Recovery | C128 | C123 | C101 | C127 | C131 | C107 |
| 6906 | 13 | Northeastern Celestion | WANTED: Drugaur the Rotted [GROUP 2+] | C6 | C17 | C2 | C11 | C12 | - |
| 6907 | 13 | Northeastern Celestion | Grim Reality | - | - | - | - | - | - |
| 7064 | 13 | Northeastern Celestion | Desperate Times | C128 | C123 | C101 | C127 | C131 | C107 |
| 7065 | 13 | Northeastern Celestion | The Reaper Beckons | alt | alt | alt | alt | alt | alt |
| 7118 | 13 | Northeastern Celestion | Helping Hamhorn | C128 | C123 | C101 | C127 | C131 | C107 |
| 7574 | 13 | Eastern Algoroc | Expedition: The Steady Traveler | alt | alt | alt | alt | alt | alt |
| 8750 | 13 | Thayd | To the City of Thayd | C128 | C103 | C90 | C127 | C131 | C107 |
| 8986 | 13 | Eastern Algoroc | A Dangerous Discovery | C128 | C123 | C101 | C127 | C131 | C107 |
| 8991 | 13 | Northeastern Celestion | Expedition: The Steady Traveler | C40 | alt | C36 | alt | C54 | C48 |
| 9136 | 13 | Algoroc | Loftite Crystal Skull | C128 | C123 | C101 | C127 | C131 | C107 |
| 9137 | 13 | Celestion | Eldan Prismatic Lens | C128 | C123 | C101 | C127 | C131 | C107 |
| 9265 | 13 | - | The Eldan Giant | - | - | - | - | - | - |
| 9275 | 13 | - | Go. Hunt. Kill Skulls. | - | - | - | - | - | - |
| 10118 | 13 | - | Race Quest 4 | - | - | - | - | - | - |
| 10125 | 13 | Outpost M-13 | Expedition: Outpost M-13 | C128 | C103 | C90 | C127 | C131 | C107 |
| 4759 | 14 | Southwestern Galeras | Last-Second Support | - | - | - | - | - | - |
| 4760 | 14 | Southwestern Galeras | The Medical Station | C128 | C123 | C101 | C127 | C131 | C62 |
| 4761 | 14 | Southwestern Galeras | Anti-Air Support | - | - | - | - | - | - |
| 4762 | 14 | Southwestern Galeras | This Little Land of Mines | S128 | S123 | S101 | S127 | S131 | S62 |
| 4765 | 14 | Southwestern Galeras | Helping Hand | - | - | - | - | - | - |
| 4766 | 14 | Southwestern Galeras | Show and Tell | - | - | - | - | - | - |
| 4767 | 14 | Southwestern Galeras | Pack Your Bags | - | - | - | - | - | - |
| 4814 | 14 | Southwestern Galeras | Keeping the Lights On | C128 | C123 | C101 | C127 | C131 | C62 |
| 4876 | 14 | Southwestern Galeras | Migrant Mootation | C128 | C123 | C101 | C127 | C131 | C62 |
| 4925 | 14 | Southwestern Galeras | Capturing Intel | - | - | - | - | - | - |
| 4944 | 14 | Southwestern Galeras | Unlikely Heroes | alt | alt | alt | alt | alt | S107 |
| 4945 | 14 | Southwestern Galeras | Thorn in Our Side | - | - | - | - | - | - |
| 4947 | 14 | Southwestern Galeras | Crash Site Chaos | - | - | - | - | - | - |
| 4950 | 14 | Southwestern Galeras | Change of Plans | - | - | - | - | - | - |
| 4954 | 14 | Southwestern Galeras | Defend the Gate | - | - | - | - | - | - |
| 4955 | 14 | Southwestern Galeras | Power Restoration | - | - | - | - | - | - |
| 4964 | 14 | Southwestern Galeras | Galeras Deployment | alt | alt | alt | alt | alt | - |
| 4967 | 14 | Southwestern Galeras | Battlefield Promotion | - | - | - | - | - | - |
| 4998 | 14 | Southwestern Galeras | Cornered! | - | - | - | - | - | - |
| 5014 | 14 | Southwestern Galeras | The Focus of Air | C128 | C123 | C101 | C127 | C106 | C62 |
| 5101 | 14 | Southwestern Galeras | A Sticky Situation | C100 | C123 | C101 | C104 | C131 | C62 |
| 5133 | 14 | Southwestern Galeras | Next of Kin | - | - | - | - | - | - |
| 5181 | 14 | Thayd | Exile Express | C128 | C123 | C101 | C127 | C106 | C62 |
| 5182 | 14 | Southwestern Galeras | Dominion Crash Data | C128 | C123 | C101 | C127 | C131 | C62 |
| 5183 | 14 | Southwestern Galeras | Out on a Whim | C128 | C123 | C101 | C127 | C106 | C62 |
| 5187 | 14 | Southwestern Galeras | Ammunition Reloaded! | C100 | C123 | C101 | C104 | C131 | C62 |
| 5204 | 14 | Southwestern Galeras | Secret Plans: Taking Command | C128 | C123 | C101 | C127 | C131 | C62 |
| 5306 | 14 | Southwestern Galeras | Breathing Room | - | - | - | - | - | - |
| 5312 | 14 | Thayd | Thayd Awaits | alt | alt | alt | alt | C54 | alt |
| 9083 | 14 | Thayd | Chromatic Magnificence | C100 | C89 | C90 | S127 | S106 | S62 |
| 9093 | 14 | Galeras | Talon of Osiric | C6 | C123 | C101 | C11 | C106 | C62 |
| 9160 | 14 | Thayd | Housing of the Future | C100 | C89 | C90 | C104 | C131 | S107 |
| 9367 | 14 | Thayd | Thayd Tours | alt | alt | alt | alt | alt | alt |
| 9459 | 14 | Galeras | Venture into Galeras! | C128 | C123 | C101 | C127 | C106 | - |
| 9898 | 14 | Thayd | Thayd Tour: Spaceships and Science | C128 | C123 | C101 | C127 | C106 | C62 |
| 9899 | 14 | Thayd | Thayd Tour: Justice and Jungles | C128 | C123 | C101 | C127 | C106 | C62 |
| 9900 | 14 | Thayd | Thayd Tour: Gate to Galeras | C6 | C1 | C90 | C11 | C54 | S62 |
| 4744 | 15 | Southwestern Galeras | Trouble at Nibben's Ranch | alt | alt | alt | alt | alt | - |
| 4745 | 15 | Southwestern Galeras | Chemical Warfare | C6 | C1 | C90 | C11 | C54 | S62 |
| 4746 | 15 | Southwestern Galeras | Buzzbing Beatdown | - | - | - | - | - | - |
| 4747 | 15 | Southwestern Galeras | Honey Haulin' | - | C1 | C2 | C11 | C54 | - |
| 4748 | 15 | Southwestern Galeras | Roan, Roan on the Range | - | C1 | C90 | C11 | C5 | - |
| 4749 | 15 | Southwestern Galeras | Deliver the Supplies | - | C1 | C2 | C11 | C5 | - |
| 4753 | 15 | Southwestern Galeras | Defense Breach | - | C123 | C101 | C11 | C106 | C62 |
| 4755 | 15 | Southwestern Galeras | Aggressive Reconnaissance | - | C1 | - | C11 | C5 | - |
| 4756 | 15 | Southwestern Galeras | Sabotage | - | C123 | C101 | - | C92 | C62 |
| 4757 | 15 | Southwestern Galeras | Fire Brigade | - | C1 | - | C11 | C5 | - |
| 4758 | 15 | Southwestern Galeras | Target This | - | C1 | C2 | C11 | C5 | - |
| 4816 | 15 | Southwestern Galeras | Last Moments | - | C123 | C101 | C11 | C106 | C62 |
| 4877 | 15 | Southwestern Galeras | The Lost Bauble | - | - | - | - | - | - |
| 4926 | 15 | Southwestern Galeras | Calling the Arkship | - | C1 | S101 | C11 | C5 | S62 |
| 4961 | 15 | Southwestern Galeras | Double Trouble | - | S123 | S101 | - | S106 | - |
| 4980 | 15 | Southwestern Galeras | In Memoriam | - | C123 | C101 | C11 | C106 | - |
| 4985 | 15 | Southwestern Galeras | WANTED: The Canimid Problem [GROUP 2+] | - | S1 | S2 | S11 | S5 | - |
| 4990 | 15 | Southwestern Galeras | Kill Stickypaw [GROUP 2+] | - | - | - | - | - | - |
| 5124 | 15 | Southwestern Galeras | Beyond the Barricades | - | C123 | C101 | C11 | C106 | C62 |
| 5136 | 15 | Southwestern Galeras | Check on Windward Notch | - | C1 | - | C11 | C5 | - |
| 5159 | 15 | Southwestern Galeras | Ravenous Ravenok | - | C1 | C90 | C11 | C54 | - |
| 5205 | 15 | Southwestern Galeras | Secret Plans: Project Groundswell | - | C123 | C101 | C11 | C106 | - |
| 5206 | 15 | Southwestern Galeras | Secret Plans: Potent Pesticide | C6 | C123 | C101 | C11 | C106 | C62 |
| 5207 | 15 | Southwestern Galeras | Evacuate Tempest Refuge | - | C123 | C101 | C11 | C106 | C62 |
| 5259 | 15 | Southwestern Galeras | Onward! | - | - | - | - | - | - |
| 5307 | 15 | Southwestern Galeras | Delectable Drumsticks | - | - | - | - | - | - |
| 7120 | 15 | Southwestern Galeras | WANTED: Stickypaw [GROUP 2+] | C6 | - | C2 | - | - | - |
| 8834 | 15 | Thayd | Sim Core: A Remarkable Discovery | - | - | - | - | - | - |
| 9151 | 15 | Thayd | Troubleshoot Sim Core H-01 [GROUP 5+] | - | - | - | - | - | - |
| 10096 | 15 | Thayd | Alpha Sanctum Expedition | - | - | - | - | - | - |
| 10609 | 15 | - | An Underground Invitation | - | - | - | - | - | - |
| 10610 | 15 | Thayd | Off to the Races | - | - | - | - | - | - |
| 10611 | 15 | Thayd | The Greatest Race | - | - | - | - | - | - |

## Dominion

609 quests. Ordered by level, then quest id.

| Quest | Level | Zone | Title | Warrior | Engineer | Esper | Medic | Stalker | Spellslinger |
|---:|---:|---|---|:---:|:---:|:---:|:---:|:---:|:---:|
| 2520 | 1 | - | Take Me Away! | - | - | - | - | - | - |
| 3142 | 1 | - | [Discovery Prototype] Broken Weapon | - | - | - | - | - | - |
| 5466 | 1 | - | Alvin's Item Quest | - | - | - | - | - | - |
| 6992 | 1 | The Destiny | Rise and Shine | - | - | - | - | - | - |
| 6994 | 1 | The Destiny | Moving Targets | - | - | - | - | - | - |
| 7543 | 1 | - | Delayed Phase Change | - | - | - | - | - | - |
| 8475 | 1 | - | Level 15 | - | - | - | - | - | - |
| 8476 | 1 | - | Level 20 | - | - | - | - | - | - |
| 8477 | 1 | - | Level 30 | - | - | - | - | - | - |
| 8478 | 1 | - | Level 40 | - | - | - | - | - | - |
| 8479 | 1 | - | Level 50 | - | - | - | - | - | - |
| 8689 | 1 | - | Demo a Barrel Roll! | - | - | - | - | - | - |
| 8863 | 1 | - | Transport Your Character to the Core Test Hub | - | - | - | - | - | - |
| 9167 | 1 | - | Level 25 | - | - | - | - | - | - |
| 9168 | 1 | - | Level 35 | - | - | - | - | - | - |
| 9169 | 1 | - | Level 45 | - | - | - | - | - | - |
| 9267 | 1 | - | Perpetual Emotion | - | - | - | - | - | - |
| 9271 | 1 | - | Guarded Gifts | - | - | - | - | - | - |
| 9276 | 1 | - | Incongruous Implications | - | - | - | - | - | - |
| 9279 | 1 | - | Tall Drink of Water | - | - | - | - | - | - |
| 9281 | 1 | - | Waste Not, Want Not | - | - | - | - | - | - |
| 9284 | 1 | - | Firewalker with Me | - | - | - | - | - | - |
| 9285 | 1 | - | Tails of Interest | - | - | - | - | - | - |
| 9297 | 1 | - | The Core of the Matter | - | - | - | - | - | - |
| 9306 | 1 | - | An Earnest Request | - | - | - | - | - | - |
| 9308 | 1 | - | Insult to Injury | - | - | - | - | - | - |
| 9309 | 1 | - | On the Rocks | - | - | - | - | - | - |
| 9312 | 1 | - | The Secret of Kel | - | - | - | - | - | - |
| 9313 | 1 | - | Sticks and Moonstones | - | - | - | - | - | - |
| 9314 | 1 | - | Egg-sterminator | - | - | - | - | - | - |
| 9316 | 1 | - | Executor Executer | - | - | - | - | - | - |
| 9328 | 1 | - | Defiant We Stand | - | - | - | - | - | - |
| 9329 | 1 | - | Quiet Riot | - | - | - | - | - | - |
| 9330 | 1 | - | Metal Health | - | - | - | - | - | - |
| 9331 | 1 | - | All-Star Defender | - | - | - | - | - | - |
| 9332 | 1 | - | League Legend | - | - | - | - | - | - |
| 9333 | 1 | - | Hell Is Empty | - | - | - | - | - | - |
| 9334 | 1 | - | The Devils Are Here | - | - | - | - | - | - |
| 9335 | 1 | - | Head of the Family | - | - | - | - | - | - |
| 9336 | 1 | - | Don't Stop Believing | - | - | - | - | - | - |
| 9337 | 1 | - | I Am a Pioneer | - | - | - | - | - | - |
| 9338 | 1 | - | Brave Stars | - | - | - | - | - | - |
| 9339 | 1 | - | Not Osun Around | - | - | - | - | - | - |
| 9340 | 1 | - | Here Come the Osun | - | - | - | - | - | - |
| 9341 | 1 | - | Heart of the Storm | - | - | - | - | - | - |
| 9342 | 1 | - | Skydivers | - | - | - | - | - | - |
| 9343 | 1 | - | You Versus the Skullcano | - | - | - | - | - | - |
| 9344 | 1 | - | The Golden Touch | - | - | - | - | - | - |
| 9345 | 1 | - | Vitara's Champion | - | - | - | - | - | - |
| 9346 | 1 | - | Twisted Sisters | - | - | - | - | - | - |
| 9349 | 1 | - | Feel the Noise | - | - | - | - | - | - |
| 9351 | 1 | - | Baron of the North | - | - | - | - | - | - |
| 9352 | 1 | - | Summoner's Smite | - | - | - | - | - | - |
| 9353 | 1 | - | A Plan Comes Together | - | - | - | - | - | - |
| 9354 | 1 | - | Meet the Elite | - | - | - | - | - | - |
| 9355 | 1 | - | All in the Family | - | - | - | - | - | - |
| 9356 | 1 | - | Keeping Friends Close | - | - | - | - | - | - |
| 9357 | 1 | - | Necessary Supplies | - | - | - | - | - | - |
| 9358 | 1 | - | Dangerously Well-Prepared | - | - | - | - | - | - |
| 9359 | 1 | - | Slave for You | - | - | - | - | - | - |
| 9360 | 1 | - | Emancipation | - | - | - | - | - | - |
| 9361 | 1 | - | Howling Mad | - | - | - | - | - | - |
| 9362 | 1 | - | Tempest Breaker | - | - | - | - | - | - |
| 9363 | 1 | - | Fish Fry | - | - | - | - | - | - |
| 9364 | 1 | - | Who's the Bosun? | - | - | - | - | - | - |
| 9365 | 1 | - | Corrupted Cleaver | - | - | - | - | - | - |
| 9366 | 1 | - | Moonslayer | - | - | - | - | - | - |
| 9379 | 1 | - | The Blood of My Enemies | - | - | - | - | - | - |
| 9380 | 1 | - | Lamentations of the Losers | - | - | - | - | - | - |
| 9381 | 1 | - | Hall Monitor | - | - | - | - | - | - |
| 9382 | 1 | - | Point Protector | - | - | - | - | - | - |
| 9383 | 1 | - | And I Helped | - | - | - | - | - | - |
| 9384 | 1 | - | Tiki Warrior | - | - | - | - | - | - |
| 9385 | 1 | - | Tiki Triumphant | - | - | - | - | - | - |
| 9386 | 1 | - | No Respect for Tradition | - | - | - | - | - | - |
| 9388 | 1 | - | It Belongs in a Museum! | - | - | - | - | - | - |
| 9389 | 1 | - | All You Can Carry | - | - | - | - | - | - |
| 9400 | 1 | - | By Eldan Design | - | - | - | - | - | - |
| 9401 | 1 | - | Breaking Ground (And Heads) | - | - | - | - | - | - |
| 9402 | 1 | - | Block Party | - | - | - | - | - | - |
| 9403 | 1 | - | Manifest Destiny | - | - | - | - | - | - |
| 9516 | 1 | - | Bobbing for Bob | - | - | - | - | - | - |
| 9525 | 1 | - | Corrupted Within | - | - | - | - | - | - |
| 9526 | 1 | - | Ruthless | - | - | - | - | - | - |
| 9527 | 1 | - | Pillar Hop | - | - | - | - | - | - |
| 9528 | 1 | - | Reconstructive Surgery | - | - | - | - | - | - |
| 9529 | 1 | - | Grazer Blazer | - | - | - | - | - | - |
| 9530 | 1 | - | Death to the Defiler | - | - | - | - | - | - |
| 9531 | 1 | - | How Hard Can It Bee? | - | - | - | - | - | - |
| 9532 | 1 | - | A Planet Divided | - | - | - | - | - | - |
| 9533 | 1 | - | Into the Maw of Blackness | - | - | - | - | - | - |
| 9534 | 1 | - | Black Fangs | - | - | - | - | - | - |
| 9535 | 1 | - | Orb of Power | - | - | - | - | - | - |
| 9536 | 1 | - | Keepin' It Arboreal | - | - | - | - | - | - |
| 9537 | 1 | - | Elemental Extraction | - | - | - | - | - | - |
| 9538 | 1 | - | Bloodthirsty | - | - | - | - | - | - |
| 9539 | 1 | - | Fiendish Flier | - | - | - | - | - | - |
| 9540 | 1 | - | Perfect Pitch | - | - | - | - | - | - |
| 9541 | 1 | - | Dreadwatcher Beater | - | - | - | - | - | - |
| 9542 | 1 | - | The Distributor of Justice | - | - | - | - | - | - |
| 9543 | 1 | - | Scrappin' and Survivin' | - | - | - | - | - | - |
| 9544 | 1 | - | Malevolent Marbles | - | - | - | - | - | - |
| 9622 | 1 | - | Heading Them Off | - | - | - | - | - | - |
| 9623 | 1 | - | A Bit of a Torrent | - | - | - | - | - | - |
| 9624 | 1 | - | It's the Bomb | - | - | - | - | - | - |
| 9625 | 1 | - | Dropping a Bombshell | - | - | - | - | - | - |
| 9626 | 1 | - | Smart Bomber | - | - | - | - | - | - |
| 9644 | 1 | Illium | What's Cookin'? | - | - | - | - | - | - |
| 9793 | 1 | - | Need Batteries | - | - | - | - | - | - |
| 9794 | 1 | - | Give Batteries | - | - | - | - | - | - |
| 9820 | 1 | - | Need Remote Control | - | - | - | - | - | - |
| 9821 | 1 | - | Need Cell Phone Plan | - | - | - | - | - | - |
| 9822 | 1 | - | Need Component D | - | - | - | - | - | - |
| 9823 | 1 | - | Need Component E | - | - | - | - | - | - |
| 9824 | 1 | - | Need Component F | - | - | - | - | - | - |
| 9825 | 1 | - | Need Component F | - | - | - | - | - | - |
| 9826 | 1 | - | Need Component H | - | - | - | - | - | - |
| 9827 | 1 | - | Need Component I | - | - | - | - | - | - |
| 10108 | 1 | Cryo Awakening Protocol | Cryo Awakening Protocol | - | - | - | - | - | - |
| 10141 | 1 | - | Maskerade | - | - | - | - | - | - |
| 10142 | 1 | - | Happy Hunting Grond | - | - | - | - | - | - |
| 10143 | 1 | - | Between Drokk and a Hard Place | - | - | - | - | - | - |
| 10144 | 1 | - | Forging Ahead | - | - | - | - | - | - |
| 10145 | 1 | - | Time to Duel | - | - | - | - | - | - |
| 10405 | 1 | - | The Gladiator's Weapon | - | - | - | - | - | - |
| 10406 | 1 | - | The Gladiator's Chest | - | - | - | - | - | - |
| 10407 | 1 | - | The Gladiator's Legs | - | - | - | - | - | - |
| 10408 | 1 | - | The Gladiator's Helm | - | - | - | - | - | - |
| 10409 | 1 | - | The Gladiator's Shoulders | - | - | - | - | - | - |
| 10410 | 1 | - | The Gladiator's Gloves | - | - | - | - | - | - |
| 10411 | 1 | - | The Gladiator's Boots | - | - | - | - | - | - |
| 10464 | 1 | - | Dungeon Crawler | - | - | - | - | - | - |
| 10465 | 1 | - | Allusion of Grandeur | - | - | - | - | - | - |
| 10466 | 1 | - | Strained Effort | - | - | - | - | - | - |
| 10467 | 1 | - | X Marks the Spot | - | - | - | - | - | - |
| 10468 | 1 | - | Blame the Controller | - | - | - | - | - | - |
| 10469 | 1 | - | Daemon Hunter | - | - | - | - | - | - |
| 10472 | 1 | - | Wreaking Havik | - | - | - | - | - | - |
| 10521 | 1 | Nexus Virtuality | Navigating Nexus | - | - | - | - | - | - |
| 10524 | 1 | Nexus Virtuality | The Face of the Enemy | S13 | S7 | - | - | S114 | - |
| 10532 | 1 | Nexus Virtuality | Navigating Nexus | - | - | - | - | - | - |
| 10568 | 1 | - | Curse of the Scorned | - | - | - | - | - | - |
| 10569 | 1 | - | Curse of the Fearful | - | - | - | - | - | - |
| 10570 | 1 | - | Curse of the Thinker | - | - | - | - | - | - |
| 10571 | 1 | - | Curse of the Heavy Burden | - | - | - | - | - | - |
| 10572 | 1 | - | Curse of the Thief | - | - | - | - | - | - |
| 10573 | 1 | - | Curse of the Lame | - | - | - | - | - | - |
| 10580 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10581 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10582 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10583 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10584 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10585 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10586 | 1 | - | The Essence of Soulfrost | - | - | - | - | - | - |
| 10595 | 1 | - | Scavenging Booty | - | - | - | - | - | - |
| 10596 | 1 | - | Lay Waste to Laveka | - | - | - | - | - | - |
| 10597 | 1 | - | Best of the Bloodied | - | - | - | - | - | - |
| 10598 | 1 | - | Break her Dark-Heart | - | - | - | - | - | - |
| 7013 | 2 | The Destiny | Misplaced Mordesh | - | - | - | - | - | - |
| 7017 | 2 | The Destiny | Burning Trees, Busting Skulls | - | - | - | - | - | - |
| 7018 | 2 | The Destiny | Seizing the Saboteur | - | - | - | - | - | - |
| 10522 | 2 | Nexus Virtuality | Servicing Circuitry | C108 | C110 | C111 | C112 | C119 | C113 |
| 10523 | 2 | Nexus Virtuality | Deconstruct the Construct | C108 | C110 | C111 | C112 | C119 | C113 |
| 10526 | 2 | Nexus Virtuality | A Claim to Stake | C108 | C110 | C111 | C112 | C119 | C113 |
| 10541 | 2 | Nexus Virtuality | Lots in Store! | C108 | C110 | C111 | C112 | C119 | C113 |
| 5573 | 3 | Crimson Isle | Powering Down | C122 | - | - | - | C130 | C126 |
| 5584 | 3 | Crimson Isle | Venomous Intent | C122 | - | - | - | C130 | C126 |
| 5593 | 3 | Crimson Isle | Mind the Mines, Scrap the Scrab | C122 | - | - | - | C130 | C126 |
| 5596 | 3 | Crimson Isle | Ordnance Recovery | C122 | - | - | - | C130 | C126 |
| 5684 | 3 | Crimson Isle | Spatial Anomaly | C122 | - | - | - | C130 | C126 |
| 5814 | 3 | Crimson Isle | Forward March | C122 | - | - | - | C130 | C126 |
| 5856 | 3 | Levian Bay | Find Artemis Zin | C96 | C125 | C121 | C129 | C114 | C98 |
| 5857 | 3 | Levian Bay | Eldan Insecurity | C96 | C125 | C121 | C129 | C114 | C98 |
| 5858 | 3 | Levian Bay | Eldan Excavation | C96 | C125 | C121 | C129 | C114 | C98 |
| 5867 | 3 | Levian Bay | Rerouting Power | C96 | C125 | C121 | C129 | C114 | C98 |
| 5868 | 3 | Levian Bay | Enter the Station | C96 | C125 | C121 | C129 | C114 | C98 |
| 6142 | 3 | Levian Bay | What Is Dead May Never Spy | C96 | C125 | C121 | C129 | C114 | C98 |
| 6171 | 3 | Levian Bay | Stand and Deliver | C96 | C125 | C121 | C129 | C114 | C98 |
| 6780 | 3 | Levian Bay | Lighting the Way | C96 | C125 | C121 | C129 | C114 | C98 |
| 6789 | 3 | Levian Bay | Introduction to the Caretaker | C96 | C125 | C121 | C129 | C114 | C98 |
| 7057 | 3 | The Destiny | Ready for the Big Time | - | - | - | - | - | - |
| 7232 | 3 | - | Items and Levels for Skullcano! | - | - | - | - | - | - |
| 7234 | 3 | - | Ready Your Character for the Malgrave Trail | - | - | - | - | - | - |
| 8117 | 3 | Crimson Isle | Supply Drop | - | - | - | - | - | - |
| 8634 | 3 | - | Ready Your Character for Crimelords of Whitevale | - | - | - | - | - | - |
| 8820 | 3 | - | This Quest Has What Raiders Crave | - | - | - | - | - | - |
| 8854 | 3 | - | Ready Your Character for The Siege of Tempest Refuge | - | - | - | - | - | - |
| 8855 | 3 | Crimson Isle | Stasis, Interrupted | C122 | - | - | - | C130 | C126 |
| 8963 | 3 | Levian Bay | Eldan Transmitter | C96 | C125 | C121 | C129 | C114 | C98 |
| 8967 | 3 | Levian Bay | The Wealthy Bones | C96 | C125 | C121 | C129 | C114 | C98 |
| 8973 | 3 | Crimson Isle | Look What the Eldan Dregged In | C122 | - | - | - | C130 | C126 |
| 8976 | 3 | Crimson Isle | Death Before Dishonor | C122 | - | - | - | C130 | C126 |
| 8980 | 3 | Crimson Isle | Don't Anger the Zax | C122 | - | - | - | C130 | C126 |
| 9126 | 3 | Levian Bay | Welcome to Levian Bay | C15 | C16 | - | - | - | - |
| 9127 | 3 | Crimson Isle | Welcome to Crimson Isle | alt | alt | - | - | - | - |
| 10083 | 3 | Crimson Isle | The Dominion Legions | - | - | - | - | - | - |
| 10084 | 3 | Crimson Isle | The Royal Collegium | - | - | - | - | - | - |
| 10085 | 3 | Crimson Isle | The Exploration Society | - | - | - | - | - | - |
| 10086 | 3 | Crimson Isle | The Settlement Authority | - | - | - | - | - | - |
| 10087 | 3 | Levian Bay | The Dominion Legions | - | - | - | - | - | - |
| 10088 | 3 | Levian Bay | The Royal Collegium | - | - | - | - | - | - |
| 10089 | 3 | Levian Bay | The Exploration Society | - | - | - | - | - | - |
| 10090 | 3 | Levian Bay | The Settlement Authority | - | - | - | - | - | - |
| 10139 | 3 | Crimson Isle | The Eldan Enigma | C122 | - | - | - | C130 | C126 |
| 10140 | 3 | Levian Bay | The Cube of Knowledge | C96 | C125 | C121 | C129 | C114 | C98 |
| 10510 | 3 | - | Learning to Shop | - | - | - | - | - | - |
| 10530 | 3 | Nexus Virtuality | Bon Voyage | C15 | C16 | - | - | - | - |
| 5582 | 4 | Crimson Isle | Data Grab | C122 | - | - | - | C130 | C126 |
| 5597 | 4 | Crimson Isle | Dregs and Thieves | C122 | - | - | - | C130 | C126 |
| 5604 | 4 | Crimson Isle | Tactical Demolitions | C122 | - | - | - | C130 | C126 |
| 5609 | 4 | Crimson Isle | Fire and Brimstone | C122 | - | - | - | C130 | S126 |
| 5610 | 4 | Crimson Isle | Dreg Mutations | - | - | - | - | - | - |
| 5713 | 4 | Crimson Isle | Search and Seizure | C122 | - | - | - | C130 | C126 |
| 5728 | 4 | Crimson Isle | The Royal Maw | - | - | - | - | - | - |
| 5859 | 4 | Levian Bay | Seizing Control | C96 | C125 | C121 | C129 | C114 | C98 |
| 5860 | 4 | Levian Bay | Automated Repairs | C96 | C125 | C121 | C129 | C114 | C98 |
| 5861 | 4 | Levian Bay | Unlocking Knowledge | C96 | C125 | C121 | C129 | C95 | C98 |
| 5863 | 4 | Levian Bay | Getting a Head | - | - | - | - | - | - |
| 5959 | 4 | Levian Bay | The Key to Power | C96 | C125 | C121 | C129 | C114 | C98 |
| 5960 | 4 | Levian Bay | Skeech Incursion | C96 | C125 | C121 | C129 | C95 | C98 |
| 5967 | 4 | Levian Bay | The Mysterious Construct | - | - | - | - | - | - |
| 6232 | 4 | Crimson Isle | It Smells Worse on the Inside | C122 | - | - | - | C130 | C126 |
| 8826 | 4 | Levian Bay | The Elder Cube | C96 | C125 | C121 | C129 | C95 | C98 |
| 3121 | 5 | - | Soldier Background | - | - | - | - | - | - |
| 3123 | 5 | - | Scientist Background | - | - | - | - | - | - |
| 3124 | 5 | - | Explorer Background | - | - | - | - | - | - |
| 3125 | 5 | - | Settler Background | - | - | - | - | - | - |
| 4881 | 5 | - | Ravenok Rumble | - | - | - | - | - | - |
| 4882 | 5 | - | A Royal Buzz | - | - | - | - | - | - |
| 4892 | 5 | - | Medusa Combat | - | - | - | - | - | - |
| 4893 | 5 | - | Sunfish Combat | - | - | - | - | - | - |
| 4894 | 5 | - | Wild Garr | - | - | - | - | - | - |
| 4895 | 5 | - | Spider Safety | - | - | - | - | - | - |
| 4896 | 5 | - | Dracus Fracas | - | - | - | - | - | - |
| 4897 | 5 | - | Moodie tooty fresh 'n' fruity | - | - | - | - | - | - |
| 4903 | 5 | - | Stand Against Stumpkin | - | - | - | - | - | - |
| 4904 | 5 | - | Garr Boss Disposal | - | - | - | - | - | - |
| 4922 | 5 | - | A Fistful of Lettuce | - | - | - | - | - | - |
| 5580 | 5 | Crimson Isle | Enforced Radio Silence | C122 | - | - | - | C130 | C126 |
| 5583 | 5 | Crimson Isle | Heavy Armor | C122 | - | - | - | C130 | C126 |
| 5594 | 5 | Crimson Isle | Last Resistance | C122 | - | - | - | C130 | C126 |
| 5623 | 5 | Crimson Isle | Moving Up | C122 | - | - | - | C130 | C126 |
| 5864 | 5 | Levian Bay | Unwelcome Guests | C96 | C97 | C121 | C129 | C95 | C98 |
| 5865 | 5 | Levian Bay | Lost in the Fog | C77 | C67 | C69 | C129 | C75 | C73 |
| 5866 | 5 | Levian Bay | A Daring Escape | C77 | C67 | C69 | C129 | C75 | C73 |
| 7226 | 5 | Western Deradune | SETTLER: Settlement Authority | - | - | - | - | - | - |
| 8964 | 5 | Levian Bay | Girrok Ate My Status Report | C96 | C125 | C121 | C129 | C95 | C98 |
| 9165 | 5 | Western Ellevar | The Amenities of Lightreach | C122 | C125 | C121 | C129 | C130 | C126 |
| 10208 | 5 | - | Rune Rundown | - | - | - | - | - | - |
| 3165 | 6 | Western Deradune | Bloodrush | C122 | C125 | C121 | C129 | C130 | C126 |
| 3167 | 6 | Western Deradune | Scent of Blood | C122 | C125 | C121 | C129 | C130 | C126 |
| 3170 | 6 | Western Deradune | Blood for Blood | C122 | C125 | C121 | C129 | C130 | C126 |
| 3177 | 6 | Western Deradune | Garr Wrestler | C122 | C125 | C121 | C129 | C130 | C126 |
| 3295 | 6 | Western Deradune | Survival of the Fittest | C122 | C125 | C121 | C129 | C130 | C126 |
| 3300 | 6 | Western Deradune | Artificial Selection | - | - | - | - | - | - |
| 3301 | 6 | Western Deradune | Natural Selection | - | - | - | - | - | - |
| 3320 | 6 | Western Deradune | The Bloodfeast | C122 | C125 | C121 | C129 | C130 | C126 |
| 3395 | 6 | Western Deradune | A Skull Without a Home | C122 | C125 | C121 | C129 | C130 | C126 |
| 5420 | 6 | Western Deradune | Fights of Passage | C122 | C125 | C121 | C129 | C130 | C126 |
| 5504 | 6 | Western Deradune | Vezaar's Sword | - | - | - | - | - | - |
| 5505 | 6 | Western Deradune | Vezaar's Shield | - | - | - | - | - | - |
| 5506 | 6 | Western Deradune | Vezaar's Datachron | - | - | - | - | - | - |
| 5507 | 6 | Western Deradune | Vezaar's Fate | - | - | - | - | - | - |
| 5600 | 6 | Western Deradune | The Watchers of Deradune | C122 | C125 | C121 | C129 | C130 | C126 |
| 5601 | 6 | Western Deradune | Tracking Genetic Performance | - | - | - | - | - | - |
| 5796 | 6 | Western Deradune | Enhanced Interrogation | C122 | C125 | C121 | C129 | C130 | C126 |
| 6013 | 6 | - | Home on the Range | - | - | - | - | - | - |
| 6489 | 6 | Western Deradune | Sanguine Sanctity | C86 | C7 | C105 | alt | alt | C83 |
| 6549 | 6 | Western Deradune | Prelude to the Hunt | alt | alt | alt | alt | alt | alt |
| 6602 | 6 | Western Ellevar | First Impressions | C96 | C125 | C121 | C129 | C95 | C98 |
| 6603 | 6 | Western Ellevar | Lightreach Mission | C122 | C125 | C121 | C129 | C130 | C126 |
| 6604 | 6 | Western Ellevar | Vigilance | C122 | C125 | C121 | C129 | C130 | C126 |
| 6605 | 6 | Western Ellevar | Against All Odds | C122 | C125 | C121 | C129 | C130 | C126 |
| 6606 | 6 | Western Ellevar | Recognition of Faith | C122 | C125 | C121 | C129 | C130 | C126 |
| 6607 | 6 | Western Ellevar | Heightened Security | C122 | C125 | C121 | C129 | C130 | C126 |
| 6608 | 6 | Western Ellevar | Building Up the Mission | C122 | C125 | C121 | C129 | C130 | C126 |
| 6609 | 6 | Western Ellevar | Mysteries from the Lake | C122 | C125 | C121 | C129 | C130 | C126 |
| 6610 | 6 | Western Ellevar | Glitterfur Assistance | C122 | C125 | C121 | C129 | C130 | C126 |
| 6611 | 6 | Western Ellevar | Hunter and Shiny Gatherer | C122 | C125 | C121 | C129 | C130 | C126 |
| 6785 | 6 | Western Ellevar | Boon of Hydris | C122 | C125 | C121 | C129 | C130 | C126 |
| 6798 | 6 | Western Ellevar | Forgotten History | - | - | - | - | - | - |
| 6811 | 6 | Western Ellevar | First Impressions | C122 | alt | alt | alt | C130 | C126 |
| 7109 | 6 | - | Unburied Remains | - | - | - | - | - | - |
| 7115 | 6 | Housing | Landscaping the Sky | - | - | - | - | - | - |
| 7227 | 6 | Western Deradune | SETTLER: Project Tutorial - Bloodfire Village | - | - | - | - | - | - |
| 8824 | 6 | Western Ellevar | SETTLER: Project TUTORIAL- Lightreach | - | - | - | - | - | - |
| 9138 | 6 | Grimvault | Preserved Strain Embryo | - | - | - | - | - | - |
| 9144 | 6 | Farside | Primal Matrix Stabilizer | - | - | - | - | - | - |
| 9170 | 6 | Western Deradune | Touring Bloodfire Village | - | - | - | - | - | - |
| 9258 | 6 | - | The Old Ultrabot Violence | - | - | - | - | - | - |
| 9260 | 6 | - | Warbot, What is it Good for? | - | - | - | - | - | - |
| 9261 | 6 | - | Everstar Tank Police | - | - | - | - | - | - |
| 9262 | 6 | - | Megatech Assault | - | - | - | - | - | - |
| 9453 | 6 | Deradune | Venture into Deradune! | C122 | C125 | C121 | C129 | C130 | C126 |
| 9454 | 6 | Ellevar | Venture into Ellevar! | alt | alt | alt | alt | alt | C83 |
| 9837 | 6 | Deradune | Expedition: Lost in the Ring | alt | alt | alt | alt | alt | alt |
| 9874 | 6 | Ellevar | Expedition: Lost in the Ring | alt | alt | alt | alt | alt | alt |
| 9875 | 6 | Western Deradune | Bloodfire Village Amenities | C122 | C125 | C121 | C129 | C130 | C126 |
| 9879 | 6 | - | Combat Training | - | - | - | - | - | - |
| 10037 | 6 | Deradune | Support Training: Tanking | alt | alt |  |  | alt |  |
| 10043 | 6 | Algoroc | Support Training: Healing |  |  | - | - |  | - |
| 10069 | 6 | Deradune | Support Training: Tanking | C122 | C125 |  |  | C130 |  |
| 10070 | 6 | Algoroc | Support Training: Tanking | - | - |  |  | - |  |
| 10071 | 6 | Celestion | Support Training: Tanking | - | - |  |  | - |  |
| 10072 | 6 | Celestion | Support Training: Healing |  |  | - | - |  | - |
| 10073 | 6 | Deradune | Support Training: Healing |  |  | alt | alt |  | C83 |
| 10074 | 6 | Ellevar | Support Training: Healing |  |  | C121 | C129 |  | C126 |
| 10126 | 6 | Fragment Zero | Expedition: They Came from Fragment Zero! | C122 | C125 | C121 | C129 | C130 | C126 |
| 3171 | 7 | Western Deradune | The Aurin Enclave | - | - | - | - | - | - |
| 3179 | 7 | Western Deradune | Totem Raider | C122 | C125 | C121 | C129 | C130 | C126 |
| 3297 | 7 | Western Deradune | Eaten! | C122 | C125 | C121 | C129 | C130 | C126 |
| 3302 | 7 | Western Deradune | Mojo Moodies | C122 | C125 | C121 | C129 | C130 | C126 |
| 3304 | 7 | Western Deradune | Tamolo's Necromojo | C122 | C125 | C121 | C129 | C130 | C126 |
| 3316 | 7 | Western Deradune | Blasphemous Moodies | C122 | C125 | C121 | C129 | C130 | C126 |
| 5421 | 7 | Western Deradune | Yihwa's Demise | - | - | - | - | - | - |
| 5444 | 7 | Western Deradune | Explosive Mammodin | C122 | C125 | C121 | C129 | C130 | C126 |
| 5799 | 7 | Western Deradune | The Staff and the Shaman | C122 | C125 | C121 | C129 | C130 | C126 |
| 6334 | 7 | Western Deradune | Surface-to-Air | C122 | C125 | C121 | C129 | C130 | C126 |
| 6485 | 7 | Western Deradune | Unstable Accelerite | C122 | C125 | C121 | C129 | C130 | C126 |
| 6572 | 7 | Deradune | Ability Training 101 [DEPRECATED] | - | - | - | - | - | - |
| 6587 | 7 | Western Ellevar | All In Good Faith | C122 | C125 | C121 | C129 | C130 | C126 |
| 6588 | 7 | Western Ellevar | Fair Trade | C122 | C125 | C121 | C129 | C130 | C126 |
| 6589 | 7 | Western Ellevar | Treacherous Territory | C122 | C125 | C121 | C129 | C130 | C126 |
| 6590 | 7 | Western Ellevar | The Cruel and the Credulous | C122 | C125 | C121 | C129 | C130 | C126 |
| 6591 | 7 | Western Ellevar | The Face of Justice | C122 | C125 | C121 | C129 | C130 | C126 |
| 6592 | 7 | Western Ellevar | Mouths To Feed | C122 | C125 | C121 | C129 | C130 | C126 |
| 6593 | 7 | Western Ellevar | Spirits To Tend | C122 | C125 | C121 | C129 | C130 | C126 |
| 6594 | 7 | Western Ellevar | Hearts To Grow | C122 | C125 | C121 | C129 | C130 | C126 |
| 6600 | 7 | Western Ellevar | The Weight of Victory | C122 | C125 | C121 | C129 | C130 | C126 |
| 6601 | 7 | Western Ellevar | Veggie Launcher | C122 | C125 | C121 | C129 | C130 | C126 |
| 6779 | 7 | Western Ellevar | No Refunds | C122 | C125 | C121 | C129 | C130 | C126 |
| 6807 | 7 | Western Ellevar | Before the Storm | C122 | C125 | C121 | C129 | C130 | C126 |
| 9155 | 7 | - | [Beta] Weekly Costume Piece! | - | - | - | - | - | - |
| 9156 | 7 | - | [Beta] Weekly Costume Piece! | - | - | - | - | - | - |
| 9157 | 7 | - | [Beta] Weekly Costume Piece! | - | - | - | - | - | - |
| 9158 | 7 | - | [Beta] Weekly Costume Piece! | - | - | - | - | - | - |
| 9272 | 7 | - | Highland Beef | - | - | - | - | - | - |
| 9273 | 7 | - | Cowards! | - | - | - | - | - | - |
| 9301 | 7 | - | Veggie Might! | - | - | - | - | - | - |
| 9302 | 7 | - | Multi-Core Mods | - | - | - | - | - | - |
| 9303 | 7 | - | Plumage Pillaging | - | - | - | - | - | - |
| 3160 | 8 | Western Deradune | Cornered Prey | C122 | C125 | C121 | C129 | C130 | C126 |
| 3162 | 8 | Western Deradune | Communications Blackout | C122 | C125 | C121 | C129 | C130 | C126 |
| 3163 | 8 | Western Deradune | A Captive Audience | C122 | C125 | C105 | C129 | C130 | C83 |
| 3166 | 8 | Western Deradune | Maintaining One's Honor | - | - | - | - | - | - |
| 3347 | 8 | Western Deradune | Arrival of the Luminai | C122 | C125 | C105 | C129 | C130 | C83 |
| 3369 | 8 | Western Deradune | Clanlord Makaza | C122 | C125 | C121 | C129 | C130 | C126 |
| 3370 | 8 | Western Deradune | Clanlord Makaza | alt | alt | alt | alt | alt | alt |
| 5422 | 8 | Western Deradune | Fuzzy Beheaded Ook | - | - | - | - | - | - |
| 5423 | 8 | Western Deradune | Fine Kelfa Rug | - | - | - | - | - | - |
| 5474 | 8 | Western Deradune | WANTED: Chompy the Devourer [GROUP 2+] | S32 | S22 | S24 | S26 | S30 | S28 |
| 5477 | 8 | Western Deradune | Chompy the Devourer | - | - | - | - | - | - |
| 5501 | 8 | Western Deradune | Dark Moodie Magic | C122 | C125 | C121 | C129 | C130 | C126 |
| 5606 | 8 | Western Deradune | Soften Them Up | C122 | C125 | C121 | C129 | C130 | C126 |
| 5607 | 8 | Western Deradune | Capture the Mercenary | C122 | C125 | C105 | C129 | C130 | C83 |
| 5608 | 8 | Western Deradune | What's Mine is Mine | C122 | C125 | C121 | C129 | C130 | C126 |
| 5943 | 8 | Western Deradune | Scout Jagged Rock | C122 | C125 | C121 | C129 | C130 | C126 |
| 6519 | 8 | Western Deradune | Polished Mursu Tusks | - | - | - | - | - | - |
| 6575 | 8 | Western Ellevar | A Healing Hand | C122 | C125 | C121 | C129 | C130 | C126 |
| 6576 | 8 | Western Ellevar | The Storm's Power | C122 | C125 | C121 | C129 | C130 | C126 |
| 6577 | 8 | Western Ellevar | Unfortunate Force | S122 | S125 | S121 | S129 | S130 | S126 |
| 6578 | 8 | Western Ellevar | The Wrath of the High Priest | - | - | - | - | - | - |
| 6579 | 8 | Western Ellevar | Fragments are Better than Nothing | C122 | C125 | C121 | C129 | C130 | C126 |
| 6580 | 8 | Western Ellevar | More than Clay Jars | C122 | C125 | C121 | C129 | C130 | C126 |
| 6581 | 8 | Western Ellevar | Better Than This | C122 | C125 | C121 | C129 | C130 | C126 |
| 6582 | 8 | Western Ellevar | Dangerous Highlands | C122 | C125 | C121 | C129 | C130 | C126 |
| 6583 | 8 | Western Ellevar | The Tooth that Bites Last | C122 | C125 | C121 | C129 | C130 | C126 |
| 6584 | 8 | Western Ellevar | Tracking Mistclaw | C122 | C125 | C121 | C129 | C130 | C126 |
| 6599 | 8 | Western Ellevar | Shrine of the Masters | C122 | C125 | C121 | C129 | C130 | C126 |
| 8830 | 8 | Western Ellevar | WANTED: Unbound Hydroguard [GROUP 2+] | C13 | S22 | C18 | C26 | S30 | C28 |
| 9263 | 8 | - | Boulder Got Back | - | - | - | - | - | - |
| 3506 | 9 | Eastern Deradune | Feralplain Collective | alt | alt | alt | alt | alt | alt |
| 3507 | 9 | Eastern Deradune | Chua Troubles | C122 | C125 | C105 | C129 | C130 | C82 |
| 5625 | 9 | Eastern Deradune | Small Modifications | C122 | C125 | C121 | C129 | C130 | C126 |
| 5626 | 9 | Eastern Deradune | The Carnivorizor | C122 | C125 | C121 | C129 | C130 | C126 |
| 5627 | 9 | Eastern Deradune | Rogue Razortails | C122 | C125 | C121 | C129 | C130 | C126 |
| 5628 | 9 | Eastern Deradune | Huge Success! | C122 | C125 | C121 | C129 | C130 | C126 |
| 5692 | 9 | Eastern Deradune | Terminite Containment | C122 | C125 | C121 | C129 | C130 | C126 |
| 5693 | 9 | Eastern Deradune | Into the Lab Below | C122 | C125 | C121 | C129 | C130 | C126 |
| 5694 | 9 | Eastern Deradune | Fragments of the Past | C122 | C125 | C121 | C129 | C130 | C126 |
| 5695 | 9 | Eastern Deradune | Powering the Fail-Safe | C122 | C125 | C121 | C129 | C130 | C126 |
| 5696 | 9 | Eastern Deradune | Terminated! | C122 | C125 | C121 | C129 | C130 | C126 |
| 5697 | 9 | Eastern Deradune | When the Gooing Gets Tough | C122 | C125 | C121 | C129 | C130 | C126 |
| 5698 | 9 | Eastern Deradune | Terminite Tissue Trial | C122 | C125 | C121 | C129 | C130 | C126 |
| 5714 | 9 | Eastern Deradune | Turn Up the Heat | C122 | C125 | C121 | C129 | C130 | C126 |
| 5751 | 9 | Eastern Deradune | Venom Sacs | C122 | C125 | C121 | C129 | C130 | C126 |
| 5752 | 9 | Eastern Deradune | Breaking Eggs | C122 | C125 | C121 | C129 | C130 | C126 |
| 5758 | 9 | Eastern Deradune | Mitey Infestation | C122 | C125 | C121 | C129 | C130 | C126 |
| 5766 | 9 | Eastern Deradune | Caught in a Web | - | - | - | - | - | - |
| 6597 | 9 | Southern Ellevar | Raving Ravenok | C122 | C125 | C121 | C129 | C130 | C126 |
| 6598 | 9 | Southern Ellevar | A Bad Snog | C122 | C125 | C121 | C129 | C130 | C126 |
| 6794 | 9 | Southern Ellevar | The Sunken Temple [GROUP 2+] | alt | alt | alt | alt | alt | alt |
| 6887 | 9 | Southern Ellevar | Out For Lunch | C122 | C125 | C121 | C129 | C130 | C126 |
| 6888 | 9 | Southern Ellevar | Kill Them All... for Science | C122 | C125 | C121 | C129 | C130 | C126 |
| 6889 | 9 | Southern Ellevar | Better, Faster, Stronger | C122 | C125 | C121 | C129 | C130 | C126 |
| 6890 | 9 | Southern Ellevar | Lost In The Woods | C122 | C125 | C121 | C129 | C130 | C126 |
| 6891 | 9 | Southern Ellevar | Bug Zapper | C122 | C125 | C121 | C129 | C130 | C126 |
| 6892 | 9 | Southern Ellevar | Pincer Business | C122 | C125 | C121 | C129 | C130 | C126 |
| 6893 | 9 | Southern Ellevar | Egg-Septional Coordination | C122 | C125 | C121 | C129 | C130 | C126 |
| 6894 | 9 | Southern Ellevar | All Hail the Queen [GROUP 2+] | S32 | C22 | C24 | C26 | S30 | C28 |
| 7110 | 9 | Southern Ellevar | Priority One Distress Call | alt | alt | alt | alt | alt | alt |
| 5509 | 10 | Eastern Deradune | Hearts and Minds and Wings | C122 | C125 | C121 | C129 | C130 | C126 |
| 5510 | 10 | Eastern Deradune | Diplomatic Preparations | C122 | C125 | C121 | C129 | C130 | C126 |
| 5511 | 10 | Eastern Deradune | Hostile Negotiations | C122 | C125 | C121 | C129 | C130 | C126 |
| 5512 | 10 | Eastern Deradune | Rescue the Emissaries | C122 | C125 | C121 | C129 | C130 | C126 |
| 5513 | 10 | Eastern Deradune | Challenge the Strongest | C122 | C125 | C121 | C129 | C130 | C126 |
| 5514 | 10 | Eastern Deradune | Innovative Methods | C122 | C125 | C121 | C129 | C130 | C126 |
| 5515 | 10 | Eastern Deradune | Secrets of the Falkrin | C122 | C125 | C121 | C129 | C130 | C126 |
| 5517 | 10 | Eastern Deradune | Autarka's Response | C122 | C125 | C121 | C129 | C130 | C126 |
| 5519 | 10 | Eastern Deradune | Picking up the Pieces | C122 | C125 | C121 | C129 | C130 | C126 |
| 5632 | 10 | Eastern Deradune | Cause and Defect | C122 | C125 | C121 | C129 | C130 | C126 |
| 5688 | 10 | Eastern Deradune | Zamm in a Jam | C122 | C125 | C121 | C129 | C130 | C126 |
| 5765 | 10 | Eastern Deradune | WANTED: The Hillscourge Horror [GROUP 2+] | S32 | S22 | C24 | C26 | S30 | S28 |
| 5822 | 10 | Eastern Deradune | Calling All Testers | - | - | - | - | - | - |
| 6855 | 10 | Deradune | Crafting for the Dominion in Deradune | - | - | - | - | - | - |
| 6856 | 10 | Ellevar | Crafting for the Dominion in Ellevar | - | - | - | - | - | - |
| 6908 | 10 | Southern Ellevar | Exciting Discoveries | C122 | C125 | C121 | C129 | C130 | C126 |
| 6910 | 10 | Southern Ellevar | The Datacube Tells All | C122 | C125 | C121 | C129 | C130 | C126 |
| 6911 | 10 | Southern Ellevar | Creepy Origins | C122 | C125 | C121 | C129 | C130 | C126 |
| 6912 | 10 | Southern Ellevar | Lost in Translation | C122 | C125 | C121 | C129 | C130 | C126 |
| 6913 | 10 | Southern Ellevar | Seeing is Believing | C122 | C125 | C121 | C129 | C130 | C126 |
| 6914 | 10 | Southern Ellevar | Security Protocol | C122 | C125 | C121 | C129 | C130 | C126 |
| 6915 | 10 | Southern Ellevar | Antiquities Below the Soil | C122 | C125 | C121 | C129 | C130 | C126 |
| 6916 | 10 | Southern Ellevar | Ultrasonic Barriers | C122 | C125 | C121 | C129 | C130 | C126 |
| 6917 | 10 | Southern Ellevar | Power It Up | C122 | C125 | C121 | C129 | C130 | C126 |
| 6918 | 10 | Southern Ellevar | Unnatural Selection | C122 | C125 | C121 | C129 | C130 | C126 |
| 7026 | 10 | Eastern Deradune | The Hillscourge Horror | - | - | - | - | - | - |
| 7037 | 10 | Southern Ellevar | Logical Conclusion | - | - | - | - | - | - |
| 9019 | 10 | Deradune | Learning Your Trades | - | - | - | - | - | - |
| 9024 | 10 | Ellevar | Learning Your Trades | - | - | - | - | - | - |
| 9046 | 10 | Deradune | A Salvageable Situation | - | - | - | - | - | - |
| 9047 | 10 | Ellevar | A Salvageable Situation | - | - | - | - | - | - |
| 9737 | 10 | Illium | Pay Tribute! | - | - | - | - | - | - |
| 9761 | 10 | - | Jack Shade's Comin' | - | - | - | - | - | - |
| 9764 | 10 | - | [Dungeon] Protogames Preparations | C122 | C125 | C121 | C129 | C130 | C126 |
| 9777 | 10 | - | Academy Award | - | - | - | - | - | - |
| 9798 | 10 | - | [Dungeon] Academic Excellence | - | - | - | - | - | - |
| 9970 | 10 | Illium | The Scattered Pyre | - | - | - | - | - | - |
| 10458 | 10 | Illium | Crafting for the Dominion in Illium | - | - | - | - | - | - |
| 3509 | 11 | Eastern Deradune | An Aurin Infestation | C122 | C125 | C121 | C129 | C130 | C126 |
| 5520 | 11 | Eastern Deradune | Demoralize Them | C122 | C125 | C121 | C129 | C130 | C126 |
| 5521 | 11 | Eastern Deradune | Primal Air Energies | C122 | C125 | C121 | C129 | C130 | C126 |
| 5633 | 11 | Eastern Deradune | Into the Wild | C122 | C125 | C121 | C129 | C130 | C126 |
| 5634 | 11 | Eastern Deradune | Wildwood Terraformer | C122 | C125 | C121 | C129 | C130 | C126 |
| 5650 | 11 | Eastern Deradune | The Guardian of the Grove | C122 | C125 | C121 | C129 | C130 | C126 |
| 6878 | 11 | Southern Ellevar | Deciphering the Unknown | C77 | C67 | C69 | C71 | C75 | C73 |
| 6879 | 11 | Southern Ellevar | Blackout | C77 | C67 | C69 | C71 | C75 | C73 |
| 6880 | 11 | Southern Ellevar | Fade from Black | C77 | C67 | C69 | C71 | C75 | C73 |
| 6881 | 11 | Southern Ellevar | An Eerie Eldan Glow | C77 | C67 | C69 | C71 | C75 | C73 |
| 6882 | 11 | Southern Ellevar | Blinding Light | S77 | S67 | S69 | S71 | S75 | S73 |
| 6883 | 11 | Southern Ellevar | Shimmer of Hope | - | - | - | - | - | - |
| 6884 | 11 | Southern Ellevar | Keep Them Separated | C77 | C67 | C69 | C71 | C75 | C73 |
| 6885 | 11 | Southern Ellevar | Language of the Gods | C122 | C125 | C121 | C129 | C130 | C126 |
| 6886 | 11 | Southern Ellevar | Original Survivor | - | - | - | - | - | - |
| 7015 | 11 | Eastern Deradune | Your Service is Required | alt | alt | alt | alt | C21 | alt |
| 7031 | 11 | Southern Ellevar | Augmentations for Analysis | C122 | C125 | C121 | C129 | C130 | C126 |
| 7047 | 11 | Southern Ellevar | Mine Control | C122 | C125 | C121 | C129 | C130 | C126 |
| 7066 | 11 | Southern Ellevar | Path to Ascension | alt | alt | alt | alt | alt | alt |
| 8832 | 11 | Southern Ellevar | WANTED: Larallen Sentinel [GROUP 2+] | S32 | S22 | C24 | C26 | S30 | C28 |
| 9048 | 11 | Deradune | Breaking it Down | - | - | - | - | - | - |
| 9049 | 11 | Ellevar | Breaking It Down | - | - | - | - | - | - |
| 9264 | 11 | - | Yes, Sir, That's My Yeti | - | - | - | - | - | - |
| 5881 | 12 | Southern Deradune | Conservation Efforts | C122 | C125 | C121 | C129 | C130 | C126 |
| 5911 | 12 | Southern Deradune | Lost Mammodin | C122 | C125 | C121 | C129 | C130 | C126 |
| 5914 | 12 | Southern Deradune | Delivering the Bad News | C122 | C125 | C121 | C129 | C130 | C126 |
| 5915 | 12 | Southern Deradune | Poacher Hunt | C122 | C125 | C121 | C129 | C130 | C126 |
| 5921 | 12 | Southern Deradune | Hunters Become Hunted | C96 | C125 | C121 | C129 | C102 | C126 |
| 5922 | 12 | Southern Deradune | What Must Be Done | C96 | C97 | C121 | C94 | C95 | C126 |
| 5924 | 12 | Southern Deradune | A Shocking Solution | C122 | C125 | C121 | C129 | C130 | C126 |
| 5937 | 12 | Southern Deradune | WANTED: Razorhorn [GROUP 2+] | S15 | S22 | C24 | C26 | S21 | S28 |
| 5939 | 12 | Southern Deradune | Razorhorn's Demise | - | - | - | - | - | - |
| 6037 | 12 | Southern Deradune | Firewalker SOS | C122 | C125 | C121 | C129 | C130 | C126 |
| 6045 | 12 | Southern Deradune | Hunting the Mercenary | C122 | C125 | C121 | C129 | C130 | C126 |
| 6047 | 12 | Southern Deradune | The Root of Treachery | C122 | C125 | C121 | C129 | C130 | C126 |
| 6052 | 12 | Southern Deradune | Up in Flames | C122 | C125 | C121 | C129 | C130 | C126 |
| 6072 | 12 | Southern Deradune | Leave No Leaf Unturned | C122 | C125 | C121 | C129 | C130 | C126 |
| 6146 | 12 | Southern Deradune | The Wildvine Chronicle | - | - | - | - | - | - |
| 6612 | 12 | Eastern Ellevar | Sobering Up | C122 | C125 | C121 | C129 | C130 | C126 |
| 6613 | 12 | Eastern Ellevar | Locating the Crash Site | C122 | C125 | C121 | C129 | C130 | C126 |
| 6615 | 12 | Eastern Ellevar | Ravenok Menace | C122 | C125 | C121 | C129 | C130 | C126 |
| 6616 | 12 | Eastern Ellevar | Scaring the Scavengers | C122 | C125 | C121 | C129 | C130 | C126 |
| 6617 | 12 | Eastern Ellevar | Identifying the Deceased | C122 | C125 | C121 | C129 | C130 | C126 |
| 6632 | 12 | Eastern Ellevar | Tall Tales | C122 | C125 | C121 | C129 | C130 | C126 |
| 6634 | 12 | Eastern Ellevar | Unidentified Flying Object | C122 | C125 | C121 | C129 | C130 | C126 |
| 6635 | 12 | Eastern Ellevar | Dead End | C122 | C125 | C121 | C129 | C130 | C126 |
| 6636 | 12 | Eastern Ellevar | Ikthian Insights | C122 | C125 | C121 | C129 | C130 | C126 |
| 6644 | 12 | Eastern Ellevar | Copperworth Village | C122 | C125 | C121 | C129 | C130 | C126 |
| 6648 | 12 | Eastern Ellevar | A Vigilant Defense | C122 | C125 | C121 | C129 | C130 | C126 |
| 6649 | 12 | Eastern Ellevar | Into the Woods | C122 | C125 | C121 | C129 | C130 | C126 |
| 6650 | 12 | Eastern Ellevar | Scientific Method | C122 | C125 | C121 | C129 | C130 | C126 |
| 6652 | 12 | Eastern Ellevar | Planned Fallout | C122 | C125 | C121 | C129 | C130 | C126 |
| 6653 | 12 | Eastern Ellevar | The Antidote | C122 | C125 | C121 | C129 | C130 | C126 |
| 6654 | 12 | Eastern Ellevar | Blown Up with Darkfangs | C122 | C125 | C121 | C129 | C130 | C126 |
| 6656 | 12 | Eastern Ellevar | Baiting the Giant | C122 | C125 | C121 | C129 | C130 | C126 |
| 6664 | 12 | Eastern Ellevar | The Infamous Corrigan Doon | C122 | C125 | C121 | C129 | C130 | C126 |
| 6681 | 12 | Eastern Ellevar | Rescue at Tideborn Station | C122 | C125 | C121 | C129 | C130 | C126 |
| 6734 | 12 | Eastern Ellevar | Knock Knock | C122 | C125 | C121 | C129 | C130 | C126 |
| 6737 | 12 | Eastern Ellevar | An Act of Aggression | C122 | C125 | C121 | C129 | C130 | C126 |
| 6778 | 12 | Eastern Ellevar | Prisoner to the Mordesh | C122 | C125 | C121 | C129 | C130 | C126 |
| 6806 | 12 | Eastern Ellevar | Quarantine Enforcement | C122 | C125 | C121 | C129 | C130 | C126 |
| 6814 | 12 | Eastern Ellevar | Delayed Delivery | C122 | C125 | C121 | C129 | C130 | C126 |
| 9067 | 12 | Southern Deradune | Conservation in the Basin | C15 | C7 | C18 | C20 | alt | alt |
| 9269 | 12 | - | Steamed Gliders | - | - | - | - | - | - |
| 3622 | 13 | Southern Deradune | A Grave Threat | C65 | C67 | C105 | C94 | C95 | C126 |
| 3651 | 13 | Southern Deradune | Stick It to Them! | C51 | S56 | C35 | C94 | C95 | C53 |
| 3655 | 13 | Southern Deradune | Collecting Bones | C65 | C56 | C93 | C94 | C95 | C73 |
| 5883 | 13 | Southern Deradune | Honor the Dead | C65 | C67 | C105 | C94 | C95 | C126 |
| 5905 | 13 | Southern Deradune | Organic Dismemberment | - | - | C18 | C94 | C95 | - |
| 5907 | 13 | Southern Deradune | The Icing on the Cake | - | - | S18 | S94 | - | - |
| 5908 | 13 | Southern Deradune | Cleaning Up the Lab | - | - | C18 | - | - | - |
| 5916 | 13 | Southern Deradune | Emergency Support | C65 | C56 | C93 | C94 | C95 | C73 |
| 5917 | 13 | Southern Deradune | Getting the Band Back Together | C65 | C56 | C93 | C94 | C95 | C73 |
| 5918 | 13 | Southern Deradune | Eldan Decryption | C65 | C56 | C93 | C94 | C95 | C73 |
| 5919 | 13 | Southern Deradune | Hostile Acquisitions | C65 | C56 | C93 | C94 | C95 | C73 |
| 5920 | 13 | Southern Deradune | Unlocking the Gate | S65 | S56 | C93 | C94 | C95 | C38 |
| 5925 | 13 | Southern Deradune | A Meeting in Darkness | C51 | C67 | C42 | C44 | C49 | C53 |
| 5926 | 13 | Southern Deradune | Righteous Fury | C51 | C67 | C42 | C44 | C49 | C53 |
| 5927 | 13 | Southern Deradune | A Violent End | C51 | C34 | C42 | C44 | C49 | C53 |
| 5940 | 13 | Southern Deradune | Trespassers Will Be Violated | C65 | C56 | C69 | C71 | - | C73 |
| 5941 | 13 | Southern Deradune | No Good Deed... | C65 | C56 | C69 | C71 | C63 | C73 |
| 5952 | 13 | Southern Deradune | Lost to the Tar Pits | C65 | C56 | C69 | C71 | C63 | C73 |
| 5958 | 13 | Southern Deradune | Ticket to Ride | - | - | C93 | C94 | C95 | - |
| 5972 | 13 | Southern Deradune | Find Lady Zin | C65 | C56 | C93 | C94 | C95 | C73 |
| 5988 | 13 | Southern Deradune | Swallowed Supplies | C15 | S56 | C93 | S71 | - | S73 |
| 5992 | 13 | Southern Deradune | Security Sync | - | - | C93 | C94 | C95 | - |
| 5993 | 13 | Southern Deradune | Fragmented Memory | - | - | C93 | C94 | C95 | - |
| 6033 | 13 | Southern Deradune | Meet Me Inside | - | - | C93 | C94 | C95 | - |
| 6426 | 13 | Southern Deradune | Expedition: The Steady Traveler | C65 | C56 | C58 | C55 | C49 | C61 |
| 6637 | 13 | Eastern Ellevar | Out of Your Depth | - | - | - | - | - | - |
| 6638 | 13 | Eastern Ellevar | Know Your Enemy | - | - | - | - | - | - |
| 6639 | 13 | Eastern Ellevar | The Collectors | - | - | - | - | - | - |
| 6640 | 13 | Eastern Ellevar | Advanced Science | - | - | - | - | - | - |
| 6641 | 13 | Eastern Ellevar | A Narrow Escape | - | - | - | - | - | - |
| 6642 | 13 | Eastern Ellevar | The Leviathan | - | - | - | - | - | - |
| 6647 | 13 | Eastern Ellevar | Restore Default Settings | - | - | - | - | - | - |
| 6658 | 13 | Eastern Ellevar | Warning Signs | - | - | - | - | - | - |
| 8858 | 13 | Eastern Ellevar | The Leviathan [GROUP 2+] | S15 | - | - | - | - | - |
| 8989 | 13 | Eastern Ellevar | Expedition: The Steady Traveler | alt | alt | C69 | C71 | alt | C73 |
| 9092 | 13 | Ellevar | Stormseeker Tech-Tome | C65 | C56 | C69 | C71 | - | C73 |
| 9129 | 13 | Deradune | The Leg Bone of Shala-Boog | C65 | C56 | C69 | C71 | - | C73 |
| 9265 | 13 | - | The Eldan Giant | - | - | - | - | - | - |
| 9275 | 13 | - | Go. Hunt. Kill Skulls. | - | - | - | - | - | - |
| 9876 | 13 | Illium | Traveling to Illium | - | - | - | - | - | - |
| 9877 | 13 | Illium | To the City of Illium | - | - | - | - | - | - |
| 10118 | 13 | - | Race Quest 4 | - | - | - | - | - | - |
| 10125 | 13 | Outpost M-13 | Expedition: Outpost M-13 | C15 | C34 | C93 | C37 | C49 | C46 |
| 3751 | 14 | Northwestern Auroria | Citizen Concerns | C65 | C56 | C69 | C71 | - | C73 |
| 3753 | 14 | Northwestern Auroria | The Truth Comes Out | S65 | S56 | S69 | S71 | - | S73 |
| 5181 | 14 | Thayd | Exile Express | - | - | - | - | - | - |
| 5622 | 14 | Northwestern Auroria | An Uninviting Situation | alt | alt | alt | alt | - | alt |
| 5630 | 14 | Northwestern Auroria | Gruesome Secrets | C65 | C56 | C69 | C71 | - | C73 |
| 5640 | 14 | Northwestern Auroria | Deadly Samples | - | - | - | - | - | - |
| 5641 | 14 | Northwestern Auroria | Trial and Error | - | - | - | - | - | - |
| 5643 | 14 | Northwestern Auroria | The Savior of Hycrest | - | - | - | - | - | - |
| 5754 | 14 | Northwestern Auroria | Ashes to Ashes | C65 | C56 | C69 | C71 | - | C73 |
| 7597 | 14 | Northwestern Auroria | A Repugnant Position | alt | alt | alt | alt | - | alt |
| 8785 | 14 | Eastern Ellevar | Undermining Operation | C15 | S56 | S69 | S71 | - | S73 |
| 9102 | 14 | Illium | Chromatic Magnificence | S65 | S56 | S69 | S71 | - | S73 |
| 9143 | 14 | Auroria | Warhammer of Ugreth Foe-Breaker | C65 | C56 | C69 | C71 | - | C73 |
| 9159 | 14 | Illium | Housing of the Future | S65 | S56 | S69 | S71 | - | S73 |
| 9203 | 14 | ICI Cave | Accidents Happen | - | - | - | - | - | - |
| 9368 | 14 | Illium | Illium Tours | alt | alt | alt | alt | - | alt |
| 9455 | 14 | Auroria | Venture into Auroria! | C65 | C56 | C69 | C71 | - | C73 |
| 9878 | 14 | Illium | Illium Awaits | C65 | C56 | C69 | C71 | - | C73 |
| 9902 | 14 | Illium | Illium Tour: Travel and Trade | C65 | C56 | C69 | C71 | - | C73 |
| 9903 | 14 | Illium | Illium Tour: Equipment and Education | C65 | C56 | C69 | C71 | - | C73 |
| 9904 | 14 | Illium | Illium Tour: Seat of the Empire | S65 | S56 | S69 | S71 | - | S73 |
| 9905 | 14 | Auroria | Auroria Deployment | alt | alt | alt | alt | - | alt |
| 2581 | 15 | Northwestern Auroria | Bringing in the Harvest | S65 | - | - | - | - | - |
| 2599 | 15 | Northwestern Auroria | Emergency Broadcast | - | - | - | - | - | - |
| 5548 | 15 | Northwestern Auroria | Research, Interrupted | - | - | - | - | - | - |
| 5549 | 15 | Northwestern Auroria | The Canimid Nuisance | - | - | - | - | - | - |
| 5550 | 15 | Northwestern Auroria | The Hermit's Rotgut | - | - | - | - | - | - |
| 5551 | 15 | Northwestern Auroria | Re-Salvage Operation | C65 | C56 | C69 | C71 | - | C73 |
| 5552 | 15 | Northwestern Auroria | An Equivar Named Lucy | - | - | - | - | - | - |
| 5553 | 15 | Northwestern Auroria | Seismic Instability | - | - | - | - | - | - |
| 5554 | 15 | Northwestern Auroria | Tools, Not Toys! | - | - | - | - | - | - |
| 5555 | 15 | Northwestern Auroria | The Alpha Assassination | - | - | - | - | - | - |
| 5613 | 15 | Northwestern Auroria | Radio Silence | C65 | - | - | - | - | - |
| 5614 | 15 | Northwestern Auroria | Self-Reliance | - | - | - | - | - | - |
| 5615 | 15 | Northwestern Auroria | Search Party | - | - | - | - | - | - |
| 5616 | 15 | Northwestern Auroria | The Poxbrew Enclave | - | - | - | - | - | - |
| 5618 | 15 | Northwestern Auroria | The New Plague | - | - | - | - | - | - |
| 5619 | 15 | Northwestern Auroria | Denial of Resources | - | - | - | - | - | - |
| 5620 | 15 | Northwestern Auroria | Taking Ehlsa Alive | - | - | - | - | - | - |
| 5621 | 15 | Northwestern Auroria | Forever Honored | - | - | - | - | - | - |
| 5646 | 15 | Northwestern Auroria | Quarantine | - | - | - | - | - | - |
| 5647 | 15 | Northwestern Auroria | Report to the Gates | - | - | - | - | - | - |
| 5648 | 15 | Northwestern Auroria | Carrier Eradication | - | - | - | - | - | - |
| 5649 | 15 | Northwestern Auroria | Stopping the Spread | - | - | - | - | - | - |
| 5651 | 15 | Northwestern Auroria | Redsnout the Ravenous | C65 | C56 | C69 | C71 | - | C73 |
| 5652 | 15 | Northwestern Auroria | Strangling Strangleweed | C65 | C56 | C69 | C71 | - | C73 |
| 5653 | 15 | Northwestern Auroria | Curing the Masses | - | - | - | - | - | - |
| 5658 | 15 | Northwestern Auroria | Consumer Beware | - | - | - | - | - | - |
| 5662 | 15 | Northwestern Auroria | Person of Interest | - | - | - | - | - | - |
| 5665 | 15 | Northwestern Auroria | From the Shadows | C65 | - | - | - | - | - |
| 5666 | 15 | Northwestern Auroria | Keeping an Eye Out | C65 | - | - | C71 | - | - |
| 5671 | 15 | Northwestern Auroria | The Mother of All Spiders | S65 | - | - | - | - | - |
| 5674 | 15 | Northwestern Auroria | The Evil Within | S65 | - | C69 | C71 | - | - |
| 5678 | 15 | Northwestern Auroria | Vandarin Infamy | - | - | - | - | - | - |
| 5750 | 15 | Northwestern Auroria | WANTED: Spithra [GROUP 2+] | - | - | - | - | - | - |
| 5787 | 15 | Northwestern Auroria | The Rightful Owner | - | - | - | - | - | - |
| 5973 | 15 | Northeastern Auroria | Top Tier Taste | C65 | C56 | C69 | C71 | - | C73 |
| 8833 | 15 | Illium | Sim Core: Marvelous Mimicry | - | - | - | - | - | - |
| 9150 | 15 | Illium | Troubleshoot Sim Core A-01 [GROUP 5+] | - | - | - | - | - | - |
| 10097 | 15 | Illium | Alpha Sanctum Expedition | - | - | - | - | - | - |
| 10609 | 15 | - | An Underground Invitation | - | - | - | - | - | - |
| 10612 | 15 | Illium | Off to the Races | - | - | - | - | - | - |
| 10613 | 15 | Illium | The Greatest Race | - | - | - | - | - | - |
