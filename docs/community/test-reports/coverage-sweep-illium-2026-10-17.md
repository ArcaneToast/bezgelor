# Coverage sweep: quests played through the real server (levels 1-15)

Dynamic sweep, 2026-10-17 (schema `bezgelor.coverage_sweep.v1`), commit `9d54c352`. For each quest in scope that the
static audit does not already mark impossible, a fresh headless character (levelled by GM command) accepts the
quest from its giver, does each objective's generic action beside the target (GM teleport for travel, GM kill for
kills), and turns it in. It checks that progress is credited, that the client is sent the objective update, that
activating the same unit twice does not count twice, that quest items with a use spell start their cast and are
used up or put on cooldown, and that the quest can be handed in. Scope: illium.

**Packets checked by the client's parser:** no (SWEEP_ORACLE=1 turns it on). **Per-quest time budget:** 240 s.

## Result

| Runs | Pass | Fail | Skipped | Wall time |
|---|---|---|---|---|
| 18 | 11 | 5 | 2 | 263.0 s |

## Failure reasons

| Step | Quests | Example |
|---|---|---|
| `achieved` | 3 | quest still in state 1 after the objectives (progress 0, 0, 0, 0) |
| `accept` | 2 | no ServerQuestStateChange Accepted from Effigy Engineer Barnard (66258); the quest log's own check says :prerequisites (level 10, prerequisite quests [], prerequisite 34169); the server logged: [Quest |
| `objective location: progress` | 2 | 0 of 1 after going to the map marker |
| `objective talk: progress` | 1 | 0 of 1 after 1 talks (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| `objective zone: progress` | 1 | 0 of 1 after entering zone 4250 |

## Skipped

| Reason | Runs |
|---|---|
| statically blocked by the audit: giver_no_spawn | 1 |
| statically blocked by the audit: target_no_spawn | 1 |

## Per zone

| Zone | Runs | Pass | Fail | Skipped |
|---|---|---|---|---|
| illium | 18 | 11 | 5 | 2 |

## Per quest

| Quest | Title | Lvl | Zone | Faction | Result | Time | What happened |
|---|---|---|---|---|---|---|---|
| 9439 | An Ancient Test | 1 | illium | d | fail | 18.5 s | achieved: quest still in state 1 after the objectives (progress 0, 0, 0, 0); zone 18028: progress: 0 of 1 after entering zone 4250; talk 18066: progress: 0 of 1 after 1 talks (ran out of targets: 1 sp |
| 9443 | Legend of Nexus | 1 | illium | d | pass | 11.1 s |  |
| 9737 | Pay Tribute! | 10 | illium | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Effigy Engineer Barnard (66258); the quest log's own check says :prerequisites (level 10, prerequisite quests [], prerequisite 34169); the server logged |
| 9970 | The Scattered Pyre | 10 | illium | d | fail | 19.4 s | accept: no ServerQuestStateChange Accepted from Flaming Gourd (67347); the quest log's own check says :prerequisites (level 10, prerequisite quests [], prerequisite 2967); the server logged: [Quest] C |
| 9876 | Traveling to Illium | 13 | illium | d | fail | 5.9 s | achieved: quest still in state 1 after the objectives (progress 0); turn_in: quest not achieved |
| 9877 | To the City of Illium | 13 | illium | d | pass | 12.3 s |  |
| 9102 | Chromatic Magnificence | 14 | illium | d | pass | 13.0 s |  |
| 9159 | Housing of the Future | 14 | illium | d | pass | 31.1 s |  |
| 9368 | Illium Tours | 14 | illium | d | skipped | 0.0 s | setup: statically blocked by the audit: target_no_spawn |
| 9878 | Illium Awaits | 14 | illium | d | pass | 12.2 s |  |
| 9902 | Illium Tour: Travel and Trade | 14 | illium | d | pass | 13.0 s |  |
| 9903 | Illium Tour: Equipment and Education | 14 | illium | d | pass | 13.0 s |  |
| 9904 | Illium Tour: Seat of the Empire | 14 | illium | d | pass | 13.0 s |  |
| 8833 | Sim Core: Marvelous Mimicry | 15 | illium | d | pass | 36.8 s |  |
| 9150 | Troubleshoot Sim Core A-01 [GROUP 5+] | 15 | illium | d | pass | 8.2 s |  |
| 10097 | Alpha Sanctum Expedition | 15 | illium | d | fail | 12.1 s | achieved: quest still in state 1 after the objectives (progress 1, 1, 1, 0); location 19318: progress: 0 of 1 after going to the map marker |
| 10612 | Off to the Races | 15 | illium | d | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn |
| 10613 | The Greatest Race | 15 | illium | d | pass | 24.5 s |  |

To reproduce: `cd apps/bezgelor_world && SWEEP_ZONE=illium LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/coverage_sweep_test.exs --include sweep`
