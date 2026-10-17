# Coverage sweep: quests played through the real server (levels 1-15)

Dynamic sweep, 2026-10-17 (schema `bezgelor.coverage_sweep.v1`), commit `9d54c352`. For each quest in scope that the
static audit does not already mark impossible, a fresh headless character (levelled by GM command) accepts the
quest from its giver, does each objective's generic action beside the target (GM teleport for travel, GM kill for
kills), and turns it in. It checks that progress is credited, that the client is sent the objective update, that
activating the same unit twice does not count twice, that quest items with a use spell start their cast and are
used up or put on cooldown, and that the quest can be handed in. Scope: celestion.

**Packets checked by the client's parser:** no (SWEEP_ORACLE=1 turns it on). **Per-quest time budget:** 240 s.

## Result

| Runs | Pass | Fail | Skipped | Wall time |
|---|---|---|---|---|
| 129 | 91 | 31 | 7 | 3060.4 s |

## Failure reasons

| Step | Quests | Example |
|---|---|---|
| `achieved` | 18 | quest still in state 1 after the objectives (progress 0) |
| `accept` | 13 | no ServerQuestStateChange Accepted from Pioneering League Representative (32222); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 2968); the server logged: |
| `objective activate: progress` | 13 | 0 of 3 after 7 activates (ran out of targets: 7 spawn places, 7 had a live unit to use; each unit once) |
| `objective location: progress` | 2 | 0 of 1 after going to the map marker |
| `objective kill: progress` | 1 | no live kill target of [32894] found near its spawn (1 places) |
| `objective location: progress_update` | 1 | progress moved to 8 but the client got no ServerQuestObjectiveUpdate |
| `objective talk: progress` | 1 | 0 of 1 after 1 talks (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| `objective zone: progress` | 1 | 0 of 1 after entering zone 1805 |

## Skipped

| Reason | Runs |
|---|---|
| no live quest giver and not a communicator quest | 4 |
| statically blocked by the audit: no_giver | 3 |

## Per zone

| Zone | Runs | Pass | Fail | Skipped |
|---|---|---|---|---|
| celestion | 129 | 91 | 31 | 7 |

## Per quest

| Quest | Title | Lvl | Zone | Faction | Result | Time | What happened |
|---|---|---|---|---|---|---|---|
| 6670 | Reclaiming Greenbough | 6 | celestion | e | pass | 26.9 s |  |
| 6671 | A Fiery Escape | 6 | celestion | e | pass | 20.1 s |  |
| 6672 | Greenbough Guardian | 6 | celestion | e | fail | 29.3 s | achieved: quest still in state 1 after the objectives (progress 0); activate 10392: progress: 0 of 3 after 7 activates (ran out of targets: 7 spawn places, 7 had a live unit to use; each unit once) |
| 6673 | Firefighting | 6 | celestion | e | pass | 18.0 s |  |
| 6674 | Catch and Release | 6 | celestion | e | pass | 43.9 s |  |
| 6675 | From the Ashes of Greenbough | 6 | celestion | e | pass | 39.1 s |  |
| 6677 | Restoring the Balance | 6 | celestion | e | fail | 41.5 s | achieved: quest still in state 1 after the objectives (progress 1, 1, 1, 0, 0, 0); activate 10390: progress: 0 of 1 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; eac |
| 6678 | Dear to My Heart | 6 | celestion | e | pass | 13.8 s |  |
| 6679 | Flower Brigade | 6 | celestion | e | pass | 26.4 s |  |
| 6680 | Nature's Nightlight | 6 | celestion | e | pass | 12.3 s |  |
| 6805 | Journey to Woodhaven | 6 | celestion | e | pass | 23.2 s |  |
| 6834 | SETTLER: Project Tutorial- Woodhaven | 6 | celestion | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Pioneering League Representative (32222); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 2968); the server |
| 6840 | SETTLER: Pioneering League | 6 | celestion | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Pioneering League Representative (32222); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 2968); the server |
| 8860 | The Protectors of Celestion | 6 | celestion | e | fail | 9.8 s | achieved: quest still in state 1 after the objectives (progress 1, 0); turn_in: quest not achieved |
| 9087 | Touring Woodhaven | 6 | celestion | e | pass | 23.2 s |  |
| 9422 | Venture into Celestion | 6 | celestion | e | pass | 9.4 s |  |
| 9873 | Expedition: Lost in the Ring | 6 | celestion | e | fail | 19.4 s | accept: no ServerQuestStateChange Accepted from Freight Supervisor Lola (68637); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 799); the server logged: [ |
| 10071 | Support Training: Tanking | 6 | celestion | e | fail | 13.2 s | achieved: quest still in state 1 after the objectives (progress 1, 0, 0); activate 19172: progress: no live activate target of [70975] found near its spawn (2 places); activate 19308: progress: no liv |
| 10072 | Support Training: Healing | 6 | celestion | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from M.A.C. (71109); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 37982); the server logged: [Quest] Characte |
| 6618 | Sanctuary Enshrined | 7 | celestion | e | pass | 28.1 s |  |
| 6619 | The Watcher's Way | 7 | celestion | e | pass | 14.8 s |  |
| 6620 | Predators and Prey | 7 | celestion | e | pass | 53.4 s |  |
| 6621 | Tools of the Trade | 7 | celestion | e | pass | 33.7 s |  |
| 6623 | Stitched Together | 7 | celestion | e | pass | 28.4 s |  |
| 6624 | Composing a Toxoid | 7 | celestion | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Viralist Katoff (30544); the quest log's own check says :prerequisites (level 7, prerequisite quests [], prerequisite 13632); the server logged: [Quest] |
| 6625 | Flush the Ambush | 7 | celestion | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Viralist Katoff (30544); the quest log's own check says :prerequisites (level 7, prerequisite quests [], prerequisite 13632); the server logged: [Quest] |
| 6628 | A Heralded Horn | 7 | celestion | e | pass | 45.9 s |  |
| 6629 | Watcher's Warning | 7 | celestion | e | pass | 44.9 s |  |
| 6630 | Doom's Sting | 7 | celestion | e | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 6676 | A Failed Experiment | 7 | celestion | e | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |
| 6819 | Making Amends | 7 | celestion | e | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |
| 9025 | An Explorer's Delicacy | 7 | celestion | e | pass | 7.3 s |  |
| 6622 | Preyfinder's Demise | 8 | celestion | e | pass | 13.0 s |  |
| 6626 | End of the Elders | 8 | celestion | e | pass | 16.3 s |  |
| 6627 | Back to Woodhaven | 8 | celestion | e | pass | 7.3 s |  |
| 6659 | A Visit to the Doctor | 8 | celestion | e | fail | 19.0 s | accept: no ServerQuestStateChange Accepted from Apprentice Brekowski (31166); the quest log's own check says :prerequisites (level 8, prerequisite quests [], prerequisite 10809); the server logged: [Q |
| 6660 | Information Extraction | 8 | celestion | e | pass | 15.8 s |  |
| 6661 | Moodie Necropsy | 8 | celestion | e | pass | 31.4 s |  |
| 6662 | Grave Robbery | 8 | celestion | e | pass | 28.4 s |  |
| 6663 | Relic Calling | 8 | celestion | e | pass | 13.0 s |  |
| 6665 | Vegging Out | 8 | celestion | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Ashrynn Strongstem (30524); the quest log's own check says :prerequisites (level 8, prerequisite quests [], prerequisite 11815); the server logged: [Que |
| 6666 | Bad Vibes | 8 | celestion | e | fail | 21.9 s | achieved: quest still in state 1 after the objectives (progress 0, 0, 0, 0); activate 10473: progress: 0 of 1 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit |
| 6667 | Moodoo Voodoo | 8 | celestion | e | pass | 118.9 s |  |
| 6668 | Science Lesson | 8 | celestion | e | pass | 14.6 s |  |
| 6669 | Dance, Moodie, Dance | 8 | celestion | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Apprentice Laveka (30526); the quest log's own check says :prerequisites (level 8, prerequisite quests [], prerequisite 11815); the server logged: [Ques |
| 6797 | Tampered Signals | 8 | celestion | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Arwick Redleaf (30542); the quest log's own check says :prerequisites (level 8, prerequisite quests [], prerequisite 11331); the server logged: [Quest]  |
| 7613 | WANTED: Grevitch the Gruesome [GROUP 2+] | 8 | celestion | e | pass | 13.0 s |  |
| 6997 | Wayfarer's Passage | 9 | celestion | e | pass | 14.9 s |  |
| 6998 | Gargantuan Tale | 9 | celestion | e | pass | 19.3 s |  |
| 6999 | Hijunga Defenses | 9 | celestion | e | pass | 40.0 s |  |
| 7000 | Rowsdower at Stake | 9 | celestion | e | pass | 27.7 s |  |
| 7001 | WANTED: Gormash the Lopp-Crusher [GROUP 2+] | 9 | celestion | e | fail | 9.7 s | achieved: quest still in state 1 after the objectives (progress 0); kill 12705: progress: no live kill target of [32894] found near its spawn (1 places) |
| 7002 | Breaking Free | 9 | celestion | e | fail | 20.0 s | achieved: quest still in state 1 after the objectives (progress 1, 3, 0); activate 12801: progress: 3 of 5 after 3 activates (ran out of targets: 3 spawn places, 3 had a live unit to use; each unit on |
| 7003 | Swapping Troubles | 9 | celestion | e | fail | 18.9 s | achieved: quest still in state 1 after the objectives (progress 1, 1); activate 12729: progress: 1 of 5 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| 7004 | Biting Back | 9 | celestion | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Trader Lukadat (33093); the quest log's own check says :prerequisites (level 9, prerequisite quests [], prerequisite 23601); the server logged: [Quest]  |
| 7005 | Risky Riches | 9 | celestion | e | fail | 42.0 s | achieved: quest still in state 1 after the objectives (progress 6); activate 12793: progress: 6 of 8 after 6 activates (ran out of targets: 6 spawn places, 6 had a live unit to use; each unit once) |
| 7006 | On to Sylvan Glade | 9 | celestion | e | pass | 12.3 s |  |
| 7022 | Herbal Remedy | 9 | celestion | e | pass | 25.7 s |  |
| 7023 | Sylvan Test of Spirit | 9 | celestion | e | pass | 34.3 s |  |
| 7024 | Sylvan Test of Courage | 9 | celestion | e | pass | 20.4 s |  |
| 7025 | Sylvan Test of Heart | 9 | celestion | e | pass | 96.8 s |  |
| 7055 | Wayfarer's Passage | 9 | celestion | e | pass | 13.0 s |  |
| 7357 | Trials of a Matria | 9 | celestion | e | pass | 10.9 s |  |
| 8759 | Crowning Ceremony | 9 | celestion | e | pass | 10.3 s |  |
| 6968 | Gather the Crew | 10 | celestion | e | pass | 42.8 s |  |
| 6969 | Making Contact | 10 | celestion | e | pass | 30.0 s |  |
| 6970 | Follow the Data | 10 | celestion | e | pass | 39.9 s |  |
| 6971 | A Taste of Augmentation | 10 | celestion | e | pass | 48.0 s |  |
| 6972 | Caretaker Showdown | 10 | celestion | e | fail | 24.6 s | achieved: quest still in state 1 after the objectives (progress 1, 1, 1, 0, 0, 0); activate 12919: progress: 0 of 2 after 2 activates (ran out of targets: 2 spawn places, 2 had a live unit to use; eac |
| 6973 | Careful Pickings | 10 | celestion | e | pass | 32.3 s |  |
| 6974 | Of Augmentation and Aggression | 10 | celestion | e | pass | 17.6 s |  |
| 6975 | GOOPed! | 10 | celestion | e | pass | 52.6 s |  |
| 7590 | Meet the Explorers Union | 10 | celestion | e | pass | 9.4 s |  |
| 8813 | In Memory | 10 | celestion | e | pass | 22.7 s |  |
| 9763 | [Dungeon] Protogames Preparations | 10 | celestion | e | pass | 7.3 s |  |
| 6981 | Ghost Intel | 11 | celestion | e | pass | 16.2 s |  |
| 6982 | Reprogramming Interrogation | 11 | celestion | e | pass | 9.1 s |  |
| 6983 | Sum Zero Aggressor | 11 | celestion | e | pass | 38.7 s |  |
| 6984 | Divert Attention | 11 | celestion | e | fail | 19.0 s | accept: no ServerQuestStateChange Accepted from Director Romavek (32759); the quest log's own check says :prerequisites (level 11, prerequisite quests [], prerequisite 29876); the server logged: [Ques |
| 6985 | Going Out with a Blast | 11 | celestion | e | pass | 21.3 s |  |
| 6986 | Shoot for the Stars | 11 | celestion | e | pass | 13.3 s |  |
| 6987 | Invasive Intelligence | 11 | celestion | e | fail | 27.4 s | achieved: quest still in state 1 after the objectives (progress 4, 1, 0, 0); activate 12777: progress: 0 of 1 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit |
| 6989 | Listen Like Shadows | 11 | celestion | e | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Operative Viktovich (32761); the quest log's own check says :prerequisites (level 11, prerequisite quests [6982], prerequisite 12506); the server logged |
| 6990 | Research and Development | 11 | celestion | e | pass | 54.4 s |  |
| 7051 | Covert Communications | 11 | celestion | e | pass | 7.3 s |  |
| 7108 | WANTED: Darkbite [GROUP 2+] | 11 | celestion | e | pass | 13.0 s |  |
| 7385 | Mechanisms of War | 11 | celestion | e | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 8816 | Unwinding Webs | 11 | celestion | e | pass | 18.1 s |  |
| 8825 | Popping Spiders | 11 | celestion | e | pass | 25.1 s |  |
| 8842 | Invading Arachnids | 11 | celestion | e | pass | 22.8 s |  |
| 8853 | Silk Prison | 11 | celestion | e | pass | 23.0 s |  |
| 6909 | Botched Negotiations | 12 | celestion | e | pass | 36.3 s |  |
| 6952 | Primal Blades | 12 | celestion | e | pass | 41.6 s |  |
| 6953 | Trespasser | 12 | celestion | e | pass | 10.3 s |  |
| 6954 | Alchemy Hunt | 12 | celestion | e | pass | 50.8 s |  |
| 6955 | Seeking the Source | 12 | celestion | e | pass | 23.1 s |  |
| 6956 | The Lifeblood Pool | 12 | celestion | e | pass | 12.4 s |  |
| 6957 | Further Analysis | 12 | celestion | e | pass | 32.0 s |  |
| 6958 | An Ancient Sword | 12 | celestion | e | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 6959 | Horizon | 12 | celestion | e | pass | 20.4 s |  |
| 6960 | Revealing the Source | 12 | celestion | e | pass | 10.2 s |  |
| 6961 | A Meeting of Minds | 12 | celestion | e | pass | 10.9 s |  |
| 6962 | A Caring Nurturer | 12 | celestion | e | pass | 37.3 s |  |
| 6963 | Indigenous Mapping | 12 | celestion | e | pass | 16.2 s |  |
| 6964 | Spilling Lifeblood | 12 | celestion | e | pass | 20.7 s |  |
| 6966 | Sapwork | 12 | celestion | e | pass | 31.8 s |  |
| 6978 | Auger Enhancements | 12 | celestion | e | pass | 33.7 s |  |
| 6979 | Godwood Ascension | 12 | celestion | e | fail | 40.7 s | achieved: quest still in state 1 after the objectives (progress 1, 8, 1, 0); activate 16354: progress: 1 of 2 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit |
| 6995 | Primal Extraction | 12 | celestion | e | fail | 7.0 s | achieved: quest still in state 1 after the objectives (progress 0, 0, 0, 0, 0, 0); turn_in: quest not achieved |
| 7027 | Data Mining | 12 | celestion | e | fail | 10.7 s | achieved: quest still in state 1 after the objectives (progress 0, 0, 8); activate 12851: progress: 0 of 1 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit on |
| 7028 | Surf's Way Up | 12 | celestion | e | pass | 20.6 s |  |
| 9073 | Protective Weaves | 12 | celestion | e | fail | 20.5 s | achieved: quest still in state 1 after the objectives (progress 0); activate 16365: progress: 0 of 3 after 4 activates (ran out of targets: 4 spawn places, 4 had a live unit to use; each unit once) |
| 6897 | Decontamination | 13 | celestion | e | fail | 17.4 s | achieved: quest still in state 1 after the objectives (progress 0, 1); activate 12618: progress: 0 of 5 after 5 activates (ran out of targets: 5 spawn places, 5 had a live unit to use; each unit once) |
| 6898 | On Chernobog's Trail | 13 | celestion | e | pass | 15.2 s |  |
| 6899 | Ring of Fire | 13 | celestion | e | pass | 40.3 s |  |
| 6900 | Ravenous Dusk | 13 | celestion | e | pass | 8.2 s |  |
| 6901 | The Reaper's Harvest | 13 | celestion | e | pass | 18.7 s |  |
| 6902 | Ravenous Reaping | 13 | celestion | e | pass | 23.1 s |  |
| 6903 | Sparks | 13 | celestion | e | pass | 58.0 s |  |
| 6904 | Tinder | 13 | celestion | e | pass | 39.0 s |  |
| 6905 | Vital Recovery | 13 | celestion | e | pass | 68.4 s |  |
| 6906 | WANTED: Drugaur the Rotted [GROUP 2+] | 13 | celestion | e | pass | 13.0 s |  |
| 6907 | Grim Reality | 13 | celestion | e | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 7064 | Desperate Times | 13 | celestion | e | pass | 39.1 s |  |
| 7065 | The Reaper Beckons | 13 | celestion | e | pass | 7.3 s |  |
| 7118 | Helping Hamhorn | 13 | celestion | e | fail | 9.7 s | achieved: quest still in state 1 after the objectives (progress 0); zone 13110: progress: 0 of 1 after entering zone 1805 |
| 8991 | Expedition: The Steady Traveler | 13 | celestion | e | fail | 7.0 s | achieved: quest still in state 1 after the objectives (progress 0); turn_in: quest not achieved |
| 9033 | A Captain in Need | 13 | celestion | e | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |
| 9137 | Eldan Prismatic Lens | 13 | celestion | e | pass | 15.1 s |  |

To reproduce: `cd apps/bezgelor_world && SWEEP_ZONE=celestion LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/coverage_sweep_test.exs --include sweep`
