# Coverage sweep: quests played through the real server (levels 1-15)

Dynamic sweep, 2026-10-17 (schema `bezgelor.coverage_sweep.v1`), commit `e239e0a0`. For each quest in scope that the
static audit does not already mark impossible, a fresh headless character (levelled by GM command) accepts the
quest from its giver, does each objective's generic action beside the target (GM teleport for travel, GM kill for
kills), and turns it in. It checks that progress is credited, that the client is sent the objective update, that
activating the same unit twice does not count twice, that quest items with a use spell start their cast and are
used up or put on cooldown, and that the quest can be handed in. Scope: algoroc.

**Packets checked by the client's parser:** no (SWEEP_ORACLE=1 turns it on). **Per-quest time budget:** 240 s.

## Result

| Runs | Pass | Fail | Skipped | Wall time |
|---|---|---|---|---|
| 119 | 104 | 4 | 11 | 2751.3 s |

## Failure reasons

| Step | Quests | Example |
|---|---|---|
| `accept` | 3 | no ServerQuestStateChange Accepted from Freight Supervisor Lola (68637); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 30122); the server logged: [Quest] |
| `achieved` | 1 | quest still in state 1 after the objectives (progress 0, 0, 0, 0) |
| `objective activate: progress` | 1 | 0 of 3 after 18 activates (ran out of targets: 3 spawn places; each unit once) |

## Skipped

| Reason | Runs |
|---|---|
| no place in zone N (no marker, exit or live spawn there) | 6 |
| statically blocked by the audit: no_giver | 3 |
| Combat Training Room N: covered by training_room_session_test | 2 |
| no live quest giver and not a communicator quest | 2 |
| statically blocked by the audit: no_rule | 2 |

## Per zone

| Zone | Runs | Pass | Fail | Skipped |
|---|---|---|---|---|
| algoroc | 119 | 104 | 4 | 11 |

## Per quest

| Quest | Title | Lvl | Zone | Faction | Result | Time | What happened |
|---|---|---|---|---|---|---|---|
| 3777 | By Leaps and Bounds | 6 | algoroc | e | pass | 37.9 s |  |
| 3780 | Deadstar Annihilation | 6 | algoroc | e | pass | 30.0 s |  |
| 4520 | Tremor Ridge Kidnappings | 6 | algoroc | e | pass | 55.2 s |  |
| 4523 | Local Loftite Discoveries | 6 | algoroc | e | pass | 40.0 s |  |
| 4541 | Troublesome Tremors | 6 | algoroc | e | pass | 26.6 s |  |
| 4544 | Sweep and Clear | 6 | algoroc | e | pass | 41.3 s |  |
| 4609 | The Loftite Hunt Begins | 6 | algoroc | e | pass | 9.6 s |  |
| 4948 | Release the Hounds  | 6 | algoroc | e | pass | 26.7 s |  |
| 4949 | Tree Hugger | 6 | algoroc | e | pass | 11.9 s |  |
| 4968 | A Heart of Stone  | 6 | algoroc | e | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |
| 4969 | A Hidden Threat | 6 | algoroc | e | pass | 23.1 s |  |
| 5317 | An Eye for the Color | 6 | algoroc | e | pass | 9.8 s |  |
| 5410 | Serve and Protect | 6 | algoroc | e | pass | 9.6 s |  |
| 7361 | SETTLER: Building Infrastructure | 6 | algoroc | e | pass | 16.7 s |  |
| 7620 | The Soul of Gloomstone | 6 | algoroc | e | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 8953 | The Algoroc Accord | 6 | algoroc | e | pass | 10.4 s |  |
| 9164 | Touring Tremor Ridge | 6 | algoroc | e | pass | 24.2 s |  |
| 9452 | Venture into Algoroc! | 6 | algoroc | e | pass | 9.8 s |  |
| 9838 | Expedition: Lost in the Ring | 6 | algoroc | e | fail | 22.3 s | accept: no ServerQuestStateChange Accepted from Freight Supervisor Lola (68637); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 30122); the server logged: |
| 10043 | Support Training: Healing | 6 | algoroc | e | skipped | 0.0 s | setup: Combat Training Room 4821: covered by training_room_session_test |
| 10070 | Support Training: Tanking | 6 | algoroc | e | skipped | 0.0 s | setup: Combat Training Room 4819: covered by training_room_session_test |
| 3792 | Trapped | 7 | algoroc | e | pass | 18.3 s |  |
| 4519 | Protostar SOS | 7 | algoroc | e | pass | 9.8 s |  |
| 4525 | Repairing the Core | 7 | algoroc | e | pass | 25.0 s |  |
| 4527 | Irradiated Creatures | 7 | algoroc | e | pass | 23.0 s |  |
| 4528 | Bots Can't Swim | 7 | algoroc | e | pass | 54.7 s |  |
| 4530 | Protostar Pure Loftite Survey | 7 | algoroc | e | pass | 33.4 s |  |
| 4536 | Yeti Extermination | 7 | algoroc | e | pass | 24.0 s |  |
| 4946 | Dragged Off.... | 7 | algoroc | e | pass | 33.0 s |  |
| 4951 | Weapons of War | 7 | algoroc | e | pass | 86.2 s |  |
| 3765 | He's the Brains | 8 | algoroc | e | pass | 26.1 s |  |
| 3766 | They're Back! | 8 | algoroc | e | skipped | 0.0 s | setup: statically blocked by the audit: no_rule |
| 3769 | Up, Up, and Away | 8 | algoroc | e | pass | 36.5 s |  |
| 3770 | Finish Him! | 8 | algoroc | e | pass | 24.1 s |  |
| 3771 | Disturbing Data | 8 | algoroc | e | pass | 31.6 s |  |
| 3782 | Dead Silence | 8 | algoroc | e | pass | 10.7 s |  |
| 3785 | Unwelcome Guests | 8 | algoroc | e | pass | 24.1 s |  |
| 3786 | Technical Difficulties | 8 | algoroc | e | pass | 31.6 s |  |
| 3889 | WANTED: Demonclaw [GROUP 2+] | 8 | algoroc | e | pass | 11.9 s |  |
| 4538 | Expensive Diet | 8 | algoroc | e | pass | 23.6 s |  |
| 4539 | Carcass Discovery | 8 | algoroc | e | pass | 27.6 s |  |
| 4540 | Trouble in Tremor Ridge | 8 | algoroc | e | pass | 6.4 s |  |
| 4952 | DRED Reckoning | 8 | algoroc | e | pass | 15.5 s |  |
| 4970 | A Miner's Trophy | 8 | algoroc | e | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 4971 | Marooned | 8 | algoroc | e | pass | 15.1 s |  |
| 5284 | Mining Opportunity | 8 | algoroc | e | fail | 19.2 s | accept: no ServerQuestStateChange Accepted from "Loftite" Pike (21146); the quest log's own check passes with the giver in view; the zone refused; the server logged: [Quest] Character 216 accept 5284  |
| 3912 | Roan Killers | 9 | algoroc | e | pass | 36.8 s |  |
| 4023 | Gallow's Departed | 9 | algoroc | e | pass | 12.5 s |  |
| 4109 | Stop the Drilling | 9 | algoroc | e | pass | 26.0 s |  |
| 4703 | Gallow's Strife | 9 | algoroc | e | pass | 9.8 s |  |
| 4705 | Vigilante Justice | 9 | algoroc | e | pass | 19.2 s |  |
| 4707 | An Emergency of Granok Proportions | 9 | algoroc | e | pass | 9.8 s |  |
| 4713 | Medical Mishap | 9 | algoroc | e | pass | 28.4 s |  |
| 4714 | Miner Savior | 9 | algoroc | e | pass | 23.6 s |  |
| 4764 | A Noble Deed | 9 | algoroc | e | pass | 15.1 s |  |
| 4780 | Sizing Up the Situation | 9 | algoroc | e | pass | 9.6 s |  |
| 4784 | The Justice Assembly | 9 | algoroc | e | pass | 17.8 s |  |
| 4786 | An Explosive Disruption | 9 | algoroc | e | pass | 29.2 s |  |
| 4789 | The Next Steps | 9 | algoroc | e | pass | 9.8 s |  |
| 5021 | Fire and Forget | 9 | algoroc | e | pass | 26.7 s |  |
| 5024 | Rotten Roan | 9 | algoroc | e | pass | 26.9 s |  |
| 5234 | Alerting the Judge | 9 | algoroc | e | pass | 9.8 s |  |
| 3915 | A Freebot Puzzle | 10 | algoroc | e | pass | 26.9 s |  |
| 3925 | Slushed Away | 10 | algoroc | e | skipped | 27.8 s | coverage: no place in zone 129 (no marker, exit or live spawn there); achieved: no place in zone 129 (no marker, exit or live spawn there); turn_in: no place in zone 129 (no marker, exit or live spawn |
| 3927 | The War On Slush | 10 | algoroc | e | pass | 41.5 s |  |
| 4711 | Prohibition | 10 | algoroc | e | pass | 31.6 s |  |
| 4718 | Rummage for Clues | 10 | algoroc | e | pass | 31.6 s |  |
| 4719 | Beyond the Realm of Medicine | 10 | algoroc | e | pass | 13.9 s |  |
| 4723 | Thieving Skeech | 10 | algoroc | e | pass | 36.4 s |  |
| 4785 | Emergency Extraction | 10 | algoroc | e | pass | 30.0 s |  |
| 5034 | The Lurking Terror | 10 | algoroc | e | pass | 11.9 s |  |
| 8857 | Crushing the Crowes | 10 | algoroc | e | pass | 7.5 s |  |
| 9798 | [Dungeon] Academic Excellence | 10 | algoroc | e | pass | 11.9 s |  |
| 3913 | WANTED: Blackpaw [GROUP 2+] | 11 | algoroc | e | pass | 13.6 s |  |
| 3918 | Too Many Girrok! | 11 | algoroc | e | pass | 23.6 s |  |
| 3930 | The Final Showdown | 11 | algoroc | e | pass | 24.3 s |  |
| 3939 | Alpha Strike | 11 | algoroc | e | pass | 36.5 s |  |
| 4029 | Choppin' Down Stumpkins | 11 | algoroc | e | pass | 20.1 s |  |
| 4294 | A Call to Arm | 11 | algoroc | e | pass | 15.5 s |  |
| 4727 | Seeking Forster | 11 | algoroc | e | pass | 14.8 s |  |
| 4737 | Freedom at Any Cost | 11 | algoroc | e | pass | 31.4 s |  |
| 4741 | Breakout | 11 | algoroc | e | pass | 31.1 s |  |
| 4743 | Fiery Vengeance | 11 | algoroc | e | fail | 95.3 s | achieved: quest still in state 1 after the objectives (progress 0, 0, 0, 0); activate 6553: progress: 0 of 3 after 18 activates (ran out of targets: 3 spawn places; each unit once) |
| 4771 | Automated Demolition | 11 | algoroc | e | pass | 24.2 s |  |
| 5407 | Tracking the Trapper | 11 | algoroc | e | skipped | 9.4 s | coverage: no place in zone 20 (no marker, exit or live spawn there); achieved: no place in zone 20 (no marker, exit or live spawn there); turn_in: no place in zone 20 (no marker, exit or live spawn th |
| 5408 | A Grim Inquisition | 11 | algoroc | e | pass | 30.6 s |  |
| 5425 | Gallow's Savior | 11 | algoroc | e | pass | 9.8 s |  |
| 7616 | Corrupted Reconnaissance | 11 | algoroc | e | pass | 31.3 s |  |
| 7617 | Rockridge Rascals | 11 | algoroc | e | pass | 13.2 s |  |
| 7618 | Small But Effective | 11 | algoroc | e | pass | 9.6 s |  |
| 7627 | Cat Burglary | 11 | algoroc | e | pass | 35.7 s |  |
| 4825 | Closing the Circuit | 12 | algoroc | e | pass | 29.7 s |  |
| 4826 | Power Struggle  | 12 | algoroc | e | pass | 9.8 s |  |
| 4830 | Dangerous Science | 12 | algoroc | e | pass | 9.8 s |  |
| 4832 | Unconventional Technology | 12 | algoroc | e | skipped | 0.0 s | setup: statically blocked by the audit: no_rule |
| 4842 | Power Surge | 12 | algoroc | e | pass | 17.3 s |  |
| 4856 | The Best Offense | 12 | algoroc | e | pass | 34.9 s |  |
| 4973 | WANTED: The Dredger [GROUP 2+] | 12 | algoroc | e | pass | 13.6 s |  |
| 4978 | Coming in Hot! | 12 | algoroc | e | pass | 11.3 s |  |
| 4982 | Following Orders | 12 | algoroc | e | pass | 29.5 s |  |
| 4983 | Stone Compatriot Rescue | 12 | algoroc | e | pass | 26.7 s |  |
| 4984 | Death from Above | 12 | algoroc | e | pass | 40.9 s |  |
| 4987 | Spawned Out | 12 | algoroc | e | pass | 40.0 s |  |
| 4989 | Clear a Path to Belle | 12 | algoroc | e | pass | 22.5 s |  |
| 5318 | Grafted Gronyx | 12 | algoroc | e | pass | 52.2 s |  |
| 5465 | Shields Up | 12 | algoroc | e | pass | 53.0 s |  |
| 5469 | Scientific Sampling | 12 | algoroc | e | pass | 36.7 s |  |
| 7635 | Augmentation Case Study | 12 | algoroc | e | pass | 33.9 s |  |
| 4828 | Breaching Security | 13 | algoroc | e | pass | 22.6 s |  |
| 4829 | Precision Strike | 13 | algoroc | e | pass | 22.6 s |  |
| 4834 | Trouble at the Excavation | 13 | algoroc | e | pass | 7.6 s |  |
| 4853 | Last One In, Shut the Door  | 13 | algoroc | e | pass | 26.8 s |  |
| 4899 | Confronting the Caretaker | 13 | algoroc | e | pass | 9.6 s |  |
| 4988 | The Core of Stonemore | 13 | algoroc | e | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |
| 5261 | Caged Science | 13 | algoroc | e | pass | 29.2 s |  |
| 7574 | Expedition: The Steady Traveler | 13 | algoroc | e | fail | 6.6 s | accept: giver 23532 (Captain Milo) is not live near {-402, -488, 117} in world 1319 |
| 8986 | A Dangerous Discovery | 13 | algoroc | e | pass | 73.6 s |  |
| 9136 | Loftite Crystal Skull | 13 | algoroc | e | pass | 15.4 s |  |
| 5272 | Travel to Thayd | 14 | algoroc | e | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |

To reproduce: `cd apps/bezgelor_world && SWEEP_ZONE=algoroc LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/coverage_sweep_test.exs --include sweep`
