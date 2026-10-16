# Coverage sweep: quests played through the real server (levels 1-15)

Dynamic sweep, 2026-10-16 (schema `bezgelor.coverage_sweep.v1`), commit `67db9674`. For each quest in scope that the
static audit does not already mark impossible, a fresh headless character (levelled by GM command) accepts the
quest from its giver, does each objective's generic action beside the target (GM teleport for travel, GM kill for
kills), and turns it in. It checks that progress is credited, that the client is sent the objective update, that
activating the same unit twice does not count twice, that quest items with a use spell start their cast and are
used up or put on cooldown, and that the quest can be handed in. Scope: northern_wilds.

**Packets checked by the client's parser:** no (SWEEP_ORACLE=1 turns it on). **Per-quest time budget:** 240 s.

## Result

| Runs | Pass | Fail | Skipped | Wall time |
|---|---|---|---|---|
| 36 | 17 | 5 | 14 | 381.3 s |

## Failure reasons

| Step | Quests | Example |
|---|---|---|
| `objective activate: no_double_count` | 4 | activating the same unit (11070) twice counted twice: 1 -> 2 of 3 |
| `achieved` | 1 | quest still in state 1 after the objectives (progress 1, 2, 1000) |
| `objective activate: progress` | 1 | 2 of 5 after 2 activates (ran out of targets: 2 spawn places, 2 had a live unit to use; each unit once) |

## Skipped

| Reason | Runs |
|---|---|
| statically blocked by the audit: accept_prereq_unsatisfiable | 5 |
| statically blocked by the audit: giver_no_spawn, receiver_no_spawn, accept_prereq_unhandled | 3 |
| statically blocked by the audit: item_start_unhandled | 2 |
| statically blocked by the audit: accept_prereq_unhandled | 1 |
| statically blocked by the audit: giver_no_spawn, accept_prereq_unsatisfiable, target_no_spawn | 1 |
| statically blocked by the audit: giver_no_spawn, receiver_no_spawn, accept_prereq_unsatisfiable | 1 |
| statically blocked by the audit: giver_no_spawn, target_no_spawn | 1 |

## Per zone

| Zone | Runs | Pass | Fail | Skipped |
|---|---|---|---|---|
| northern_wilds | 36 | 17 | 5 | 14 |

## Per quest

| Quest | Title | Lvl | Zone | Faction | Result | Time | What happened |
|---|---|---|---|---|---|---|---|
| 3479 | From the Wreckage | 3 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: accept_prereq_unsatisfiable |
| 3480 | Reporting for Duty | 3 | northern_wilds | e | fail | 39.9 s | activate 4470: no_double_count: activating the same unit (11070) twice counted twice: 1 -> 2 of 3 |
| 3486 | Empowered Tower | 3 | northern_wilds | e | pass | 23.7 s |  |
| 3667 | The Tower | 3 | northern_wilds | e | pass | 10.0 s |  |
| 3689 | Body in the Snow | 3 | northern_wilds | e | pass | 6.2 s |  |
| 3895 | Frozen Trophy | 3 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: item_start_unhandled |
| 6759 | Base Drop | 3 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn, accept_prereq_unsatisfiable, target_no_spawn |
| 6760 | Nexus, Ho! | 3 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn, target_no_spawn |
| 8961 | Wreckage Refuge | 3 | northern_wilds | e | pass | 6.2 s |  |
| 9071 | Welcome to Northern Wilds | 3 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: accept_prereq_unsatisfiable |
| 9112 | Welcome to Northern Wilds | 3 | northern_wilds | e | pass | 6.0 s |  |
| 9116 | Welcome to Northern Wilds | 3 | northern_wilds | e | pass | 8.0 s |  |
| 9125 | Welcome to Northern Wilds | 3 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: accept_prereq_unsatisfiable |
| 10065 | Explorers Union | 3 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn, receiver_no_spawn, accept_prereq_unhandled |
| 10066 | Exile Academy of Science | 3 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn, receiver_no_spawn, accept_prereq_unhandled |
| 10067 | The Pioneering League | 3 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn, receiver_no_spawn, accept_prereq_unhandled |
| 10068 | Free Companies of Nexus | 3 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: accept_prereq_unhandled |
| 10100 | Treasures within Treasures | 3 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: accept_prereq_unsatisfiable |
| 10101 | Treasures within Treasures | 3 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: accept_prereq_unsatisfiable |
| 10138 | Stormy Weather | 3 | northern_wilds | e | pass | 6.2 s |  |
| 3668 | Indigenous Intelligence | 4 | northern_wilds | e | fail | 34.2 s | achieved: quest still in state 1 after the objectives (progress 1, 2, 1000); activate 4745: progress: 2 of 5 after 2 activates (ran out of targets: 2 spawn places, 2 had a live unit to use; each unit  |
| 3671 | Setting Up Camp | 4 | northern_wilds | e | pass | 6.2 s |  |
| 3673 | Contact with Thayd | 4 | northern_wilds | e | fail | 19.0 s | activate 4748: no_double_count: activating the same unit (13151) twice counted twice: 1 -> 2 of 3 |
| 3712 | Final Farewell | 4 | northern_wilds | e | pass | 6.1 s |  |
| 3741 | Scattered Supplies | 4 | northern_wilds | e | fail | 37.7 s | activate 4813: no_double_count: activating the same unit (12919) twice counted twice: 1 -> 2 of 6 |
| 3783 | Off with Her Head! | 4 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: item_start_unhandled |
| 3797 | Securing the Area | 4 | northern_wilds | e | pass | 29.3 s |  |
| 3886 | Fiery Distraction | 4 | northern_wilds | e | fail | 28.2 s | activate 5052: no_double_count: activating the same unit (13623) twice counted twice: 1 -> 2 of 3 |
| 4526 | Spatial Anomaly | 4 | northern_wilds | e | pass | 11.2 s |  |
| 8944 | Ability Training 101 | 4 | northern_wilds | e | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn, receiver_no_spawn, accept_prereq_unsatisfiable |
| 8960 | Finding the Primal Disruptor | 4 | northern_wilds | e | pass | 6.1 s |  |
| 3487 | Shellshock! | 5 | northern_wilds | e | pass | 45.4 s |  |
| 3670 | Calm Before the Storm | 5 | northern_wilds | e | pass | 8.2 s |  |
| 3781 | Captives of the Dominion | 5 | northern_wilds | e | pass | 25.2 s |  |
| 3963 | More Important Than Revenge | 5 | northern_wilds | e | pass | 12.1 s |  |
| 8962 | A Banner Day | 5 | northern_wilds | e | pass | 6.2 s |  |

To reproduce: `cd apps/bezgelor_world && SWEEP_ZONE=northern_wilds LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/coverage_sweep_test.exs --include sweep`
