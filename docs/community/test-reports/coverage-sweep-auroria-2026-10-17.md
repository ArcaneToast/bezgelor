# Coverage sweep: quests played through the real server (levels 1-15)

Dynamic sweep, 2026-10-17 (schema `bezgelor.coverage_sweep.v1`), commit `9d54c352`. For each quest in scope that the
static audit does not already mark impossible, a fresh headless character (levelled by GM command) accepts the
quest from its giver, does each objective's generic action beside the target (GM teleport for travel, GM kill for
kills), and turns it in. It checks that progress is credited, that the client is sent the objective update, that
activating the same unit twice does not count twice, that quest items with a use spell start their cast and are
used up or put on cooldown, and that the quest can be handed in. Scope: auroria.

**Packets checked by the client's parser:** no (SWEEP_ORACLE=1 turns it on). **Per-quest time budget:** 240 s.

## Result

| Runs | Pass | Fail | Skipped | Wall time |
|---|---|---|---|---|
| 48 | 34 | 9 | 5 | 1100.9 s |

## Failure reasons

| Step | Quests | Example |
|---|---|---|
| `achieved` | 7 | quest still in state 1 after the objectives (progress 1, 1, 1) |
| `objective activate: progress` | 6 | 1 of 9 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| `accept` | 2 | no ServerQuestStateChange Accepted from Hermit Bilvus (13366); the quest log's own check says :prerequisites (level 15, prerequisite quests [], prerequisite 8226); the server logged: [Quest] Character |
| `objective activate: progress_update` | 1 | progress moved to 1 but the client got no ServerQuestObjectiveUpdate for it |
| `objective zone: progress` | 1 | 0 of 1 after entering zone 38 |

## Skipped

| Reason | Runs |
|---|---|
| no live quest giver and not a communicator quest | 2 |
| statically blocked by the audit: giver_no_spawn | 1 |
| statically blocked by the audit: giver_no_spawn, receiver_no_spawn | 1 |
| statically blocked by the audit: no_rule | 1 |

## Per zone

| Zone | Runs | Pass | Fail | Skipped |
|---|---|---|---|---|
| auroria | 48 | 34 | 9 | 5 |

## Per quest

| Quest | Title | Lvl | Zone | Faction | Result | Time | What happened |
|---|---|---|---|---|---|---|---|
| 3751 | Citizen Concerns | 14 | auroria | d | pass | 31.3 s |  |
| 3753 | The Truth Comes Out | 14 | auroria | d | fail | 16.6 s | achieved: quest still in state 1 after the objectives (progress 1, 1, 1); activate 4822: progress: 1 of 9 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit onc |
| 5622 | An Uninviting Situation | 14 | auroria | d | pass | 14.7 s |  |
| 5630 | Gruesome Secrets | 14 | auroria | d | pass | 8.2 s |  |
| 5640 | Deadly Samples | 14 | auroria | d | pass | 32.1 s |  |
| 5641 | Trial and Error | 14 | auroria | d | pass | 24.2 s |  |
| 5643 | The Savior of Hycrest | 14 | auroria | d | fail | 30.0 s | achieved: quest still in state 1 after the objectives (progress 1, 0); activate 8363: progress: 0 of 6 after 16 activates (ran out of targets: 16 spawn places, 16 had a live unit to use; each unit onc |
| 5754 | Ashes to Ashes | 14 | auroria | d | pass | 37.4 s |  |
| 7597 | A Repugnant Position | 14 | auroria | d | pass | 14.7 s |  |
| 9143 | Warhammer of Ugreth Foe-Breaker | 14 | auroria | d | pass | 13.2 s |  |
| 9203 | Accidents Happen | 14 | auroria | d | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn, receiver_no_spawn |
| 9455 | Venture into Auroria! | 14 | auroria | d | pass | 9.4 s |  |
| 9905 | Auroria Deployment | 14 | auroria | d | fail | 9.7 s | achieved: quest still in state 1 after the objectives (progress 0); zone 18949: progress: 0 of 1 after entering zone 38 |
| 2581 | Bringing in the Harvest | 15 | auroria | d | fail | 79.5 s | achieved: quest still in state 1 after the objectives (progress 15, 1); activate 14706: progress: 1 of 15 after 24 activates (ran out of targets: 24 spawn places, 24 had a live unit to use; each unit  |
| 2599 | Emergency Broadcast | 15 | auroria | d | pass | 24.9 s |  |
| 5548 | Research, Interrupted | 15 | auroria | d | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn |
| 5549 | The Canimid Nuisance | 15 | auroria | d | pass | 30.1 s |  |
| 5550 | The Hermit's Rotgut | 15 | auroria | d | pass | 9.2 s |  |
| 5551 | Re-Salvage Operation | 15 | auroria | d | pass | 71.5 s |  |
| 5552 | An Equivar Named Lucy | 15 | auroria | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Hermit Bilvus (13366); the quest log's own check says :prerequisites (level 15, prerequisite quests [], prerequisite 8226); the server logged: [Quest] C |
| 5553 | Seismic Instability | 15 | auroria | d | pass | 50.3 s |  |
| 5554 | Tools, Not Toys! | 15 | auroria | d | pass | 41.1 s |  |
| 5555 | The Alpha Assassination  | 15 | auroria | d | pass | 12.6 s |  |
| 5613 | Radio Silence | 15 | auroria | d | pass | 9.4 s |  |
| 5614 | Self-Reliance | 15 | auroria | d | pass | 32.3 s |  |
| 5615 | Search Party | 15 | auroria | d | pass | 22.0 s |  |
| 5616 | The Poxbrew Enclave | 15 | auroria | d | pass | 19.6 s |  |
| 5618 | The New Plague | 15 | auroria | d | skipped | 0.0 s | setup: statically blocked by the audit: no_rule |
| 5619 | Denial of Resources | 15 | auroria | d | fail | 41.5 s | achieved: quest still in state 1 after the objectives (progress 5); activate 8381: progress: 5 of 6 after 6 activates (ran out of targets: 6 spawn places, 6 had a live unit to use; each unit once) |
| 5620 | Taking Ehlsa Alive | 15 | auroria | d | pass | 12.9 s |  |
| 5621 | Forever Honored | 15 | auroria | d | pass | 11.9 s |  |
| 5646 | Quarantine | 15 | auroria | d | pass | 31.5 s |  |
| 5647 | Report to the Gates | 15 | auroria | d | pass | 9.2 s |  |
| 5648 | Carrier Eradication | 15 | auroria | d | pass | 36.6 s |  |
| 5649 | Stopping the Spread | 15 | auroria | d | fail | 18.6 s | achieved: quest still in state 1 after the objectives (progress 0, 0, 0); activate 8375: progress: 0 of 1 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit onc |
| 5651 | Redsnout the Ravenous | 15 | auroria | d | pass | 12.5 s |  |
| 5652 | Strangling Strangleweed | 15 | auroria | d | pass | 34.3 s |  |
| 5653 | Curing the Masses | 15 | auroria | d | pass | 39.0 s |  |
| 5658 | Consumer Beware | 15 | auroria | d | pass | 26.8 s |  |
| 5662 | Person of Interest | 15 | auroria | d | pass | 16.6 s |  |
| 5665 | From the Shadows | 15 | auroria | d | pass | 30.1 s |  |
| 5666 | Keeping an Eye Out | 15 | auroria | d | fail | 10.7 s | achieved: quest still in state 1 after the objectives (progress 0); activate 8434: progress: 0 of 5 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| 5671 | The Mother of All Spiders | 15 | auroria | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Farmer Titus (24661); the quest log's own check says :prerequisites (level 15, prerequisite quests [], prerequisite 12827); the server logged: [Quest] C |
| 5674 | The Evil Within | 15 | auroria | d | pass | 43.9 s |  |
| 5678 | Vandarin Infamy | 15 | auroria | d | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 5750 | WANTED: Spithra [GROUP 2+] | 15 | auroria | d | pass | 12.9 s |  |
| 5787 | The Rightful Owner | 15 | auroria | d | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 5973 | Top Tier Taste | 15 | auroria | d | pass | 23.1 s |  |

To reproduce: `cd apps/bezgelor_world && SWEEP_ZONE=auroria LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/coverage_sweep_test.exs --include sweep`
