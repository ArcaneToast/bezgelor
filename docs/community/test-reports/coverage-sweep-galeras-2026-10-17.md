# Coverage sweep: quests played through the real server (levels 1-15)

Dynamic sweep, 2026-10-17 (schema `bezgelor.coverage_sweep.v1`), commit `9d54c352`. For each quest in scope that the
static audit does not already mark impossible, a fresh headless character (levelled by GM command) accepts the
quest from its giver, does each objective's generic action beside the target (GM teleport for travel, GM kill for
kills), and turns it in. It checks that progress is credited, that the client is sent the objective update, that
activating the same unit twice does not count twice, that quest items with a use spell start their cast and are
used up or put on cooldown, and that the quest can be handed in. Scope: galeras.

**Packets checked by the client's parser:** no (SWEEP_ORACLE=1 turns it on). **Per-quest time budget:** 240 s.

## Result

| Runs | Pass | Fail | Skipped | Wall time |
|---|---|---|---|---|
| 56 | 38 | 15 | 3 | 1338.5 s |

## Failure reasons

| Step | Quests | Example |
|---|---|---|
| `accept` | 9 | no ServerQuestStateChange Accepted from Daniel Bronson (19654); the quest log's own check says :prerequisites (level 14, prerequisite quests [], prerequisite 6256); the server logged: [Quest] Characte |
| `achieved` | 6 | quest still in state 1 after the objectives (progress 0, 0, 0, 0) |
| `objective activate: progress` | 5 | 1 of 5 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| `objective talk: progress` | 2 | 0 of 1 after 1 talks (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| `objective location: progress` | 1 | 0 of 1 after going to the map marker |

## Skipped

| Reason | Runs |
|---|---|
| no live quest giver and not a communicator quest | 3 |

## Per zone

| Zone | Runs | Pass | Fail | Skipped |
|---|---|---|---|---|
| galeras | 56 | 38 | 15 | 3 |

## Per quest

| Quest | Title | Lvl | Zone | Faction | Result | Time | What happened |
|---|---|---|---|---|---|---|---|
| 4759 | Last-Second Support | 14 | galeras | e | fail | 11.4 s | achieved: quest still in state 1 after the objectives (progress 0, 0, 0, 0); talk 6575: progress: 0 of 1 after 1 talks (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| 4760 | The Medical Station | 14 | galeras | e | pass | 15.2 s |  |
| 4761 | Anti-Air Support | 14 | galeras | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Daniel Bronson (19654); the quest log's own check says :prerequisites (level 14, prerequisite quests [], prerequisite 6256); the server logged: [Quest]  |
| 4762 | This Little Land of Mines | 14 | galeras | e | fail | 18.8 s | achieved: quest still in state 1 after the objectives (progress 1, 0, 0); activate 6611: progress: 1 of 5 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit onc |
| 4765 | Helping Hand | 14 | galeras | e | pass | 50.8 s |  |
| 4766 | Show and Tell | 14 | galeras | e | pass | 23.0 s |  |
| 4767 | Pack Your Bags | 14 | galeras | e | fail | 10.7 s | achieved: quest still in state 1 after the objectives (progress 0); activate 6972: progress: 0 of 1 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| 4814 | Keeping the Lights On | 14 | galeras | e | pass | 19.7 s |  |
| 4876 | Migrant Mootation | 14 | galeras | e | pass | 18.7 s |  |
| 4925 | Capturing Intel | 14 | galeras | e | pass | 13.0 s |  |
| 4944 | Unlikely Heroes | 14 | galeras | e | fail | 35.3 s | achieved: quest still in state 1 after the objectives (progress 3, 0, 1, 0, 0, 0); activate 7038: progress: 0 of 3 after 3 activates (ran out of targets: 3 spawn places, 3 had a live unit to use; each |
| 4945 | Thorn in Our Side | 14 | galeras | e | pass | 16.8 s |  |
| 4947 | Crash Site Chaos | 14 | galeras | e | pass | 46.8 s |  |
| 4950 | Change of Plans | 14 | galeras | e | pass | 25.5 s |  |
| 4954 | Defend the Gate | 14 | galeras | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Kit Brinny (19203); the quest log's own check says :prerequisites (level 14, prerequisite quests [], prerequisite 5320); the server logged: [Quest] Char |
| 4955 | Power Restoration | 14 | galeras | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Matthias Black (19102); the quest log's own check says :prerequisites (level 14, prerequisite quests [], prerequisite 5836); the server logged: [Quest]  |
| 4964 | Galeras Deployment | 14 | galeras | e | pass | 9.4 s |  |
| 4967 | Battlefield Promotion | 14 | galeras | e | pass | 10.9 s |  |
| 4998 | Cornered! | 14 | galeras | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Explorer Yorin Threeleaf (19536); the quest log's own check says :prerequisites (level 14, prerequisite quests [], prerequisite 6152); the server logged |
| 5014 | The Focus of Air | 14 | galeras | e | pass | 11.2 s |  |
| 5101 | A Sticky Situation | 14 | galeras | e | pass | 15.8 s |  |
| 5133 | Next of Kin | 14 | galeras | e | fail | 19.0 s | accept: no ServerQuestStateChange Accepted from Cordelia Bronson (20265); the quest log's own check says :prerequisites (level 14, prerequisite quests [], prerequisite 6495); the server logged: [Quest |
| 5182 | Dominion Crash Data | 14 | galeras | e | pass | 21.0 s |  |
| 5183 | Out on a Whim | 14 | galeras | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Sera Melfield (19728); the quest log's own check says :prerequisites (level 14, prerequisite quests [], prerequisite 35894); the server logged: [Quest]  |
| 5187 | Ammunition Reloaded! | 14 | galeras | e | fail | 169.2 s | achieved: quest still in state 1 after the objectives (progress 3); activate 7521: progress: 3 of 15 after 24 activates (ran out of targets: 24 spawn places, 24 had a live unit to use; each unit once) |
| 5204 | Secret Plans: Taking Command | 14 | galeras | e | pass | 7.3 s |  |
| 5306 | Breathing Room | 14 | galeras | e | pass | 21.2 s |  |
| 9093 | Talon of Osiric | 14 | galeras | e | pass | 13.2 s |  |
| 9459 | Venture into Galeras! | 14 | galeras | e | pass | 9.4 s |  |
| 4744 | Trouble at Nibben's Ranch | 15 | galeras | e | pass | 9.4 s |  |
| 4745 | Chemical Warfare | 15 | galeras | e | pass | 48.0 s |  |
| 4746 | Buzzbing Beatdown | 15 | galeras | e | pass | 22.2 s |  |
| 4747 | Honey Haulin' | 15 | galeras | e | pass | 132.7 s |  |
| 4748 | Roan, Roan on the Range | 15 | galeras | e | pass | 24.9 s |  |
| 4749 | Deliver the Supplies | 15 | galeras | e | pass | 13.2 s |  |
| 4753 | Defense Breach | 15 | galeras | e | pass | 36.7 s |  |
| 4755 | Aggressive Reconnaissance | 15 | galeras | e | pass | 34.6 s |  |
| 4756 | Sabotage | 15 | galeras | e | pass | 39.3 s |  |
| 4757 | Fire Brigade | 15 | galeras | e | fail | 13.1 s | achieved: quest still in state 1 after the objectives (progress 2); activate 6619: progress: 2 of 5 after 2 activates (ran out of targets: 2 spawn places, 2 had a live unit to use; each unit once) |
| 4758 | Target This | 15 | galeras | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Target Dummy (20228); the quest log's own check says :prerequisites (level 15, prerequisite quests [], prerequisite 6600); the server logged: [Quest] Ch |
| 4816 | Last Moments | 15 | galeras | e | pass | 9.4 s |  |
| 4877 | The Lost Bauble | 15 | galeras | e | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 4926 | Calling the Arkship | 15 | galeras | e | pass | 18.8 s |  |
| 4961 | Double Trouble | 15 | galeras | e | pass | 16.8 s |  |
| 4980 | In Memoriam | 15 | galeras | e | pass | 38.7 s |  |
| 4985 | WANTED: The Canimid Problem [GROUP 2+] | 15 | galeras | e | pass | 13.0 s |  |
| 4990 | Kill Stickypaw [GROUP 2+] | 15 | galeras | e | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 5124 | Beyond the Barricades | 15 | galeras | e | pass | 21.1 s |  |
| 5136 | Check on Windward Notch | 15 | galeras | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Mayor Crofton (17553); the quest log's own check says :prerequisites (level 15, prerequisite quests [], prerequisite 7228); the server logged: [Quest] C |
| 5159 | Ravenous Ravenok | 15 | galeras | e | pass | 23.1 s |  |
| 5205 | Secret Plans: Project Groundswell | 15 | galeras | e | pass | 7.3 s |  |
| 5206 | Secret Plans: Potent Pesticide | 15 | galeras | e | pass | 7.3 s |  |
| 5207 | Evacuate Tempest Refuge | 15 | galeras | e | pass | 24.5 s |  |
| 5259 | Onward! | 15 | galeras | e | pass | 9.4 s |  |
| 5307 | Delectable Drumsticks | 15 | galeras | e | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 7120 | WANTED: Stickypaw [GROUP 2+] | 15 | galeras | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Bounty Board (19438); the quest log's own check says :prerequisites (level 15, prerequisite quests [], prerequisite 30601); the server logged: [Quest] C |

To reproduce: `cd apps/bezgelor_world && SWEEP_ZONE=galeras LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/coverage_sweep_test.exs --include sweep`
