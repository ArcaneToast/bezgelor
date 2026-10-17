# Coverage sweep: quests played through the real server (levels 1-15)

Dynamic sweep, 2026-10-17 (schema `bezgelor.coverage_sweep.v1`), commit `8ef3b798`. For each quest in scope that the
static audit does not already mark impossible, a fresh headless character (levelled by GM command) accepts the
quest from its giver, does each objective's generic action beside the target (GM teleport for travel, GM kill for
kills), and turns it in. It checks that progress is credited, that the client is sent the objective update, that
activating the same unit twice does not count twice, that quest items with a use spell start their cast and are
used up or put on cooldown, and that the quest can be handed in. Scope: auroria.

**Packets checked by the client's parser:** no (SWEEP_ORACLE=1 turns it on). **Per-quest time budget:** 240 s.

## Result

| Runs | Pass | Fail | Skipped | Wall time |
|---|---|---|---|---|
| 48 | 41 | 2 | 5 | 1480.8 s |

## Failure reasons

| Step | Quests | Example |
|---|---|---|
| `achieved` | 2 | quest still in state 1 after the objectives (progress 1, 1, 1) |
| `objective mixed: progress` | 1 | 1 of 9 after 6 activates (ran out of targets: 1 spawn places; each unit once) |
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
| auroria | 48 | 41 | 2 | 5 |

## Per quest

| Quest | Title | Lvl | Zone | Faction | Result | Time | What happened |
|---|---|---|---|---|---|---|---|
| 3751 | Citizen Concerns | 14 | auroria | d | pass | 31.3 s |  |
| 3753 | The Truth Comes Out | 14 | auroria | d | fail | 36.5 s | achieved: quest still in state 1 after the objectives (progress 1, 1, 1); mixed 4822: progress: 1 of 9 after 6 activates (ran out of targets: 1 spawn places; each unit once) |
| 5622 | An Uninviting Situation | 14 | auroria | d | pass | 15.5 s |  |
| 5630 | Gruesome Secrets | 14 | auroria | d | pass | 8.6 s |  |
| 5640 | Deadly Samples | 14 | auroria | d | pass | 32.3 s |  |
| 5641 | Trial and Error | 14 | auroria | d | pass | 38.9 s |  |
| 5643 | The Savior of Hycrest | 14 | auroria | d | pass | 53.4 s |  |
| 5754 | Ashes to Ashes | 14 | auroria | d | pass | 33.2 s |  |
| 7597 | A Repugnant Position | 14 | auroria | d | pass | 15.4 s |  |
| 9143 | Warhammer of Ugreth Foe-Breaker | 14 | auroria | d | pass | 13.4 s |  |
| 9203 | Accidents Happen | 14 | auroria | d | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn, receiver_no_spawn |
| 9455 | Venture into Auroria! | 14 | auroria | d | pass | 9.8 s |  |
| 9905 | Auroria Deployment | 14 | auroria | d | fail | 10.1 s | achieved: quest still in state 1 after the objectives (progress 0); zone 18949: progress: 0 of 1 after entering zone 38 |
| 2581 | Bringing in the Harvest | 15 | auroria | d | pass | 91.2 s |  |
| 2599 | Emergency Broadcast | 15 | auroria | d | pass | 26.8 s |  |
| 5548 | Research, Interrupted | 15 | auroria | d | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn |
| 5549 | The Canimid Nuisance | 15 | auroria | d | pass | 32.8 s |  |
| 5550 | The Hermit's Rotgut | 15 | auroria | d | pass | 9.6 s |  |
| 5551 | Re-Salvage Operation | 15 | auroria | d | pass | 70.4 s |  |
| 5552 | An Equivar Named Lucy | 15 | auroria | d | pass | 16.1 s |  |
| 5553 | Seismic Instability | 15 | auroria | d | pass | 36.4 s |  |
| 5554 | Tools, Not Toys! | 15 | auroria | d | pass | 57.8 s |  |
| 5555 | The Alpha Assassination  | 15 | auroria | d | pass | 13.2 s |  |
| 5613 | Radio Silence | 15 | auroria | d | pass | 9.8 s |  |
| 5614 | Self-Reliance | 15 | auroria | d | pass | 34.4 s |  |
| 5615 | Search Party | 15 | auroria | d | pass | 21.1 s |  |
| 5616 | The Poxbrew Enclave | 15 | auroria | d | pass | 17.5 s |  |
| 5618 | The New Plague | 15 | auroria | d | skipped | 0.0 s | setup: statically blocked by the audit: no_rule |
| 5619 | Denial of Resources | 15 | auroria | d | pass | 42.1 s |  |
| 5620 | Taking Ehlsa Alive | 15 | auroria | d | pass | 12.0 s |  |
| 5621 | Forever Honored | 15 | auroria | d | pass | 12.5 s |  |
| 5646 | Quarantine | 15 | auroria | d | pass | 36.7 s |  |
| 5647 | Report to the Gates | 15 | auroria | d | pass | 9.6 s |  |
| 5648 | Carrier Eradication | 15 | auroria | d | pass | 38.9 s |  |
| 5649 | Stopping the Spread | 15 | auroria | d | pass | 34.5 s |  |
| 5651 | Redsnout the Ravenous | 15 | auroria | d | pass | 11.7 s |  |
| 5652 | Strangling Strangleweed | 15 | auroria | d | pass | 51.2 s |  |
| 5653 | Curing the Masses | 15 | auroria | d | pass | 26.3 s |  |
| 5658 | Consumer Beware | 15 | auroria | d | pass | 26.8 s |  |
| 5662 | Person of Interest | 15 | auroria | d | pass | 15.8 s |  |
| 5665 | From the Shadows | 15 | auroria | d | pass | 33.1 s |  |
| 5666 | Keeping an Eye Out | 15 | auroria | d | pass | 48.3 s |  |
| 5671 | The Mother of All Spiders | 15 | auroria | d | pass | 13.2 s |  |
| 5674 | The Evil Within | 15 | auroria | d | pass | 50.4 s |  |
| 5678 | Vandarin Infamy | 15 | auroria | d | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 5750 | WANTED: Spithra [GROUP 2+] | 15 | auroria | d | pass | 243.7 s |  |
| 5787 | The Rightful Owner | 15 | auroria | d | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 5973 | Top Tier Taste | 15 | auroria | d | pass | 31.5 s |  |

To reproduce: `cd apps/bezgelor_world && SWEEP_ZONE=auroria LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/coverage_sweep_test.exs --include sweep`
