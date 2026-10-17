# Coverage sweep: quests played through the real server (levels 1-15)

Dynamic sweep, 2026-10-17 (schema `bezgelor.coverage_sweep.v1`), commit `9d54c352`. For each quest in scope that the
static audit does not already mark impossible, a fresh headless character (levelled by GM command) accepts the
quest from its giver, does each objective's generic action beside the target (GM teleport for travel, GM kill for
kills), and turns it in. It checks that progress is credited, that the client is sent the objective update, that
activating the same unit twice does not count twice, that quest items with a use spell start their cast and are
used up or put on cooldown, and that the quest can be handed in. Scope: deradune.

**Packets checked by the client's parser:** no (SWEEP_ORACLE=1 turns it on). **Per-quest time budget:** 240 s.

## Result

| Runs | Pass | Fail | Skipped | Wall time |
|---|---|---|---|---|
| 153 | 105 | 34 | 14 | 2932.3 s |

## Failure reasons

| Step | Quests | Example |
|---|---|---|
| `accept` | 20 | no ServerQuestStateChange Accepted from Settlement Authority Representative (34974); the quest log's own check says :prerequisites (level 5, prerequisite quests [], prerequisite 2968); the server logg |
| `achieved` | 14 | quest still in state 1 after the objectives (progress 1, 0) |
| `objective activate: progress` | 10 | 0 of 3 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| `item_use N consumed` | 1 | the item was neither used up nor put on cooldown ({1, nil}, second press not refused) |
| `objective location: progress` | 1 | 0 of 1 after going to the map marker |
| `objective spell: progress` | 1 | 8 of 9 after 23 casts of quest ability spell 23229; casts refused: 0xFx15 |

## Skipped

| Reason | Runs |
|---|---|
| no live quest giver and not a communicator quest | 6 |
| statically blocked by the audit: giver_no_spawn | 2 |
| statically blocked by the audit: no_giver | 2 |
| statically blocked by the audit: no_giver, no_rule | 1 |
| statically blocked by the audit: no_giver, target_no_spawn | 1 |
| statically blocked by the audit: no_rule | 1 |
| statically blocked by the audit: target_no_spawn | 1 |

## Per zone

| Zone | Runs | Pass | Fail | Skipped |
|---|---|---|---|---|
| deradune | 153 | 105 | 34 | 14 |

## Per quest

| Quest | Title | Lvl | Zone | Faction | Result | Time | What happened |
|---|---|---|---|---|---|---|---|
| 7226 | SETTLER: Settlement Authority | 5 | deradune | d | fail | 20.1 s | accept: no ServerQuestStateChange Accepted from Settlement Authority Representative (34974); the quest log's own check says :prerequisites (level 5, prerequisite quests [], prerequisite 2968); the ser |
| 3165 | Bloodrush | 6 | deradune | d | pass | 20.5 s |  |
| 3167 | Scent of Blood | 6 | deradune | d | pass | 34.3 s |  |
| 3170 | Blood for Blood | 6 | deradune | d | pass | 23.5 s |  |
| 3177 | Garr Wrestler | 6 | deradune | d | pass | 24.6 s |  |
| 3295 | Survival of the Fittest | 6 | deradune | d | pass | 11.2 s |  |
| 3300 | Artificial Selection | 6 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Elder Torvak (9881); the quest log's own check says :prerequisites (level 6, prerequisite quests [3295], prerequisite 7455); the server logged: [Quest]  |
| 3301 | Natural Selection | 6 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Elder Torvak (9881); the quest log's own check says :prerequisites (level 6, prerequisite quests [3295], prerequisite 7454); the server logged: [Quest]  |
| 3320 | The Bloodfeast | 6 | deradune | d | pass | 9.1 s |  |
| 3395 | A Skull Without a Home | 6 | deradune | d | pass | 9.2 s |  |
| 5417 |  | 6 | deradune | d | skipped | 0.0 s | setup: statically blocked by the audit: no_giver, no_rule |
| 5420 | Fights of Passage | 6 | deradune | d | pass | 9.1 s |  |
| 5504 | Vezaar's Sword | 6 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Lost Sword (23896); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 8984); the server logged: [Quest] Chara |
| 5505 | Vezaar's Shield | 6 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Lost Shield (23897); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 8984); the server logged: [Quest] Char |
| 5506 | Vezaar's Datachron | 6 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Lost Datachron (23898); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 8984); the server logged: [Quest] C |
| 5507 | Vezaar's Fate | 6 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Vezaar the Feral (23904); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 8984); the server logged: [Quest] |
| 5600 | The Watchers of Deradune | 6 | deradune | d | fail | 10.7 s | achieved: quest still in state 1 after the objectives (progress 1, 0); turn_in: quest not achieved |
| 5601 | Tracking Genetic Performance | 6 | deradune | d | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 5796 | Enhanced Interrogation | 6 | deradune | d | pass | 10.1 s |  |
| 6489 | Sanguine Sanctity | 6 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Acolyte Kiari (29546); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 36808); the server logged: [Quest] C |
| 6549 | Prelude to the Hunt | 6 | deradune | d | pass | 9.2 s |  |
| 7227 | SETTLER: Project Tutorial - Bloodfire Village | 6 | deradune | d | fail | 19.0 s | accept: no ServerQuestStateChange Accepted from Settlement Authority Representative (34974); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 2968); the ser |
| 9170 | Touring Bloodfire Village | 6 | deradune | d | skipped | 0.0 s | setup: statically blocked by the audit: no_giver, target_no_spawn |
| 9453 | Venture into Deradune! | 6 | deradune | d | pass | 9.4 s |  |
| 9837 | Expedition: Lost in the Ring | 6 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Freight Supervisor Lola (68637); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 30124); the server logged: |
| 9875 | Bloodfire Village Amenities | 6 | deradune | d | pass | 23.2 s |  |
| 10037 | Support Training: Tanking | 6 | deradune | d | fail | 10.6 s | achieved: quest still in state 1 after the objectives (progress 0, 0, 0); activate 19138: progress: 0 of 3 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit on |
| 10069 | Support Training: Tanking | 6 | deradune | d | fail | 12.7 s | achieved: quest still in state 1 after the objectives (progress 0, 0, 0); activate 19168: progress: 0 of 3 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit on |
| 10073 | Support Training: Healing | 6 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from M.A.C. (70963); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 37982); the server logged: [Quest] Characte |
| 3171 | The Aurin Enclave | 7 | deradune | d | pass | 11.5 s |  |
| 3179 | Totem Raider | 7 | deradune | d | pass | 26.7 s |  |
| 3297 | Eaten! | 7 | deradune | d | pass | 13.3 s |  |
| 3302 | Mojo Moodies | 7 | deradune | d | pass | 25.8 s |  |
| 3304 | Tamolo's Necromojo | 7 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Apprentice Laveka (9977); the quest log's own check says :prerequisites (level 7, prerequisite quests [], prerequisite 10659); the server logged: [Quest |
| 3316 | Blasphemous Moodies | 7 | deradune | d | pass | 9.4 s |  |
| 5421 | Yihwa's Demise | 7 | deradune | d | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 5444 | Explosive Mammodin | 7 | deradune | d | pass | 34.4 s |  |
| 5799 | The Staff and the Shaman | 7 | deradune | d | pass | 9.4 s |  |
| 6334 | Surface-to-Air | 7 | deradune | d | pass | 13.5 s |  |
| 6485 | Unstable Accelerite | 7 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Unstable Accelerite (29576); the quest log's own check says :prerequisites (level 7, prerequisite quests [], prerequisite 10316); the server logged: [Qu |
| 6572 | Ability Training 101 [DEPRECATED] | 7 | deradune | d | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |
| 3160 | Cornered Prey | 8 | deradune | d | fail | 45.5 s | achieved: quest still in state 1 after the objectives (progress 3, 1, 1, 1, 0, 0); activate 4114: progress: 1 of 2 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each |
| 3162 | Communications Blackout | 8 | deradune | d | pass | 13.3 s |  |
| 3163 | A Captive Audience | 8 | deradune | d | pass | 10.0 s |  |
| 3166 | Maintaining One's Honor | 8 | deradune | d | skipped | 0.0 s | setup: statically blocked by the audit: target_no_spawn |
| 3347 | Arrival of the Luminai | 8 | deradune | d | pass | 9.4 s |  |
| 3369 | Clanlord Makaza | 8 | deradune | d | pass | 9.2 s |  |
| 3370 | Clanlord Makaza | 8 | deradune | d | pass | 9.2 s |  |
| 5422 | Fuzzy Beheaded Ook | 8 | deradune | d | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 5423 | Fine Kelfa Rug | 8 | deradune | d | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 5474 | WANTED: Chompy the Devourer [GROUP 2+] | 8 | deradune | d | fail | 10.9 s | achieved: quest still in state 1 after the objectives (progress 0); activate 8080: progress: 0 of 1 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| 5477 | Chompy the Devourer | 8 | deradune | d | pass | 8.0 s |  |
| 5501 | Dark Moodie Magic | 8 | deradune | d | pass | 12.1 s |  |
| 5606 | Soften Them Up | 8 | deradune | d | pass | 25.9 s |  |
| 5607 | Capture the Mercenary | 8 | deradune | d | pass | 18.9 s |  |
| 5608 | What's Mine is Mine | 8 | deradune | d | pass | 23.1 s |  |
| 5943 | Scout Jagged Rock | 8 | deradune | d | pass | 9.4 s |  |
| 6519 | Polished Mursu Tusks | 8 | deradune | d | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 3506 | Feralplain Collective | 9 | deradune | d | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn |
| 3507 | Chua Troubles | 9 | deradune | d | pass | 9.4 s |  |
| 5625 | Small Modifications | 9 | deradune | d | pass | 37.9 s |  |
| 5626 | The Carnivorizor | 9 | deradune | d | pass | 46.3 s |  |
| 5627 | Rogue Razortails | 9 | deradune | d | pass | 24.2 s |  |
| 5628 | Huge Success! | 9 | deradune | d | pass | 14.1 s |  |
| 5692 | Terminite Containment | 9 | deradune | d | pass | 9.4 s |  |
| 5693 | Into the Lab Below | 9 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Professor Ontus (24992); the quest log's own check says :prerequisites (level 9, prerequisite quests [], prerequisite 8302); the server logged: [Quest]  |
| 5694 | Fragments of the Past | 9 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Researcher Martinus (24797); the quest log's own check says :prerequisites (level 9, prerequisite quests [], prerequisite 36797); the server logged: [Qu |
| 5695 | Powering the Fail-Safe | 9 | deradune | d | pass | 20.2 s |  |
| 5696 | Terminated! | 9 | deradune | d | pass | 20.9 s |  |
| 5697 | When the Gooing Gets Tough | 9 | deradune | d | pass | 34.6 s |  |
| 5698 | Terminite Tissue Trial | 9 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Analyst Bungo (24799); the quest log's own check says :prerequisites (level 9, prerequisite quests [], prerequisite 8302); the server logged: [Quest] Ch |
| 5714 | Turn Up the Heat | 9 | deradune | d | pass | 41.2 s |  |
| 5751 | Venom Sacs | 9 | deradune | d | pass | 34.6 s |  |
| 5752 | Breaking Eggs | 9 | deradune | d | pass | 43.8 s |  |
| 5758 | Mitey Infestation | 9 | deradune | d | pass | 36.6 s |  |
| 5766 | Caught in a Web | 9 | deradune | d | pass | 43.3 s |  |
| 7016 |  | 9 | deradune | d | pass | 9.4 s |  |
| 5509 | Hearts and Minds and Wings | 10 | deradune | d | pass | 8.8 s |  |
| 5510 | Diplomatic Preparations | 10 | deradune | d | pass | 89.8 s |  |
| 5511 | Hostile Negotiations | 10 | deradune | d | pass | 16.2 s |  |
| 5512 | Rescue the Emissaries | 10 | deradune | d | pass | 9.4 s |  |
| 5513 | Challenge the Strongest | 10 | deradune | d | pass | 19.7 s |  |
| 5514 | Innovative Methods | 10 | deradune | d | pass | 24.9 s |  |
| 5515 | Secrets of the Falkrin | 10 | deradune | d | pass | 15.9 s |  |
| 5517 | Autarka's Response | 10 | deradune | d | pass | 32.3 s |  |
| 5519 | Picking up the Pieces  | 10 | deradune | d | pass | 26.2 s |  |
| 5632 | Cause and Defect | 10 | deradune | d | pass | 41.7 s |  |
| 5688 | Zamm in a Jam | 10 | deradune | d | pass | 43.3 s |  |
| 5765 | WANTED: The Hillscourge Horror [GROUP 2+] | 10 | deradune | d | pass | 13.0 s |  |
| 5822 | Calling All Testers | 10 | deradune | d | skipped | 0.0 s | setup: statically blocked by the audit: giver_no_spawn |
| 7026 | The Hillscourge Horror | 10 | deradune | d | pass | 8.0 s |  |
| 3509 | An Aurin Infestation | 11 | deradune | d | pass | 22.6 s |  |
| 3616 |  | 11 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Agent Lex (11921); the quest log's own check says :prerequisites (level 11, prerequisite quests [], prerequisite 3123); the server logged: [Quest] Chara |
| 3617 |  | 11 | deradune | d | fail | 13.7 s | achieved: quest still in state 1 after the objectives (progress 0); item_use 6819 consumed: the item was neither used up nor put on cooldown ({1, nil}, second press not refused); activate 4668: progre |
| 3618 |  | 11 | deradune | d | pass | 11.9 s |  |
| 3641 |  | 11 | deradune | d | pass | 7.3 s |  |
| 3642 |  | 11 | deradune | d | pass | 12.5 s |  |
| 3644 |  | 11 | deradune | d | pass | 18.5 s |  |
| 3645 |  | 11 | deradune | d | skipped | 0.0 s | setup: statically blocked by the audit: no_rule |
| 3646 |  | 11 | deradune | d | pass | 11.2 s |  |
| 3664 |  | 11 | deradune | d | pass | 7.3 s |  |
| 3665 |  | 11 | deradune | d | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |
| 5520 | Demoralize Them | 11 | deradune | d | pass | 35.5 s |  |
| 5521 | Primal Air Energies | 11 | deradune | d | pass | 33.7 s |  |
| 5633 | Into the Wild | 11 | deradune | d | pass | 25.4 s |  |
| 5634 | Wildwood Terraformer | 11 | deradune | d | fail | 52.9 s | achieved: quest still in state 1 after the objectives (progress 1, 3, 3, 0); activate 8475: progress: 0 of 1 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit  |
| 5650 | The Guardian of the Grove | 11 | deradune | d | fail | 19.0 s | accept: no ServerQuestStateChange Accepted from Agent Lex (24627); the quest log's own check says :prerequisites (level 11, prerequisite quests [], prerequisite 22741); the server logged: [Quest] Char |
| 7015 | Your Service is Required | 11 | deradune | d | pass | 9.4 s |  |
| 3620 |  | 12 | deradune | d | pass | 23.2 s |  |
| 3624 |  | 12 | deradune | d | pass | 13.9 s |  |
| 3626 |  | 12 | deradune | d | fail | 7.0 s | achieved: quest still in state 1 after the objectives (progress 0, 0, 0); turn_in: quest not achieved |
| 5881 | Conservation Efforts | 12 | deradune | d | pass | 46.0 s |  |
| 5911 | Lost Mammodin | 12 | deradune | d | pass | 16.2 s |  |
| 5914 | Delivering the Bad News | 12 | deradune | d | pass | 29.9 s |  |
| 5915 | Poacher Hunt | 12 | deradune | d | pass | 12.2 s |  |
| 5921 | Hunters Become Hunted | 12 | deradune | d | pass | 39.8 s |  |
| 5922 | What Must Be Done | 12 | deradune | d | pass | 13.0 s |  |
| 5924 | A Shocking Solution | 12 | deradune | d | pass | 31.5 s |  |
| 5937 | WANTED: Razorhorn [GROUP 2+]  | 12 | deradune | d | pass | 12.9 s |  |
| 5939 | Razorhorn's Demise | 12 | deradune | d | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 6037 | Firewalker SOS | 12 | deradune | d | fail | 14.9 s | achieved: quest still in state 1 after the objectives (progress 1, 1); activate 9195: progress: 1 of 7 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| 6045 | Hunting the Mercenary | 12 | deradune | d | pass | 25.8 s |  |
| 6047 | The Root of Treachery | 12 | deradune | d | fail | 10.7 s | achieved: quest still in state 1 after the objectives (progress 0, 0); activate 9252: progress: 0 of 1 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| 6052 | Up in Flames | 12 | deradune | d | pass | 33.0 s |  |
| 6072 | Leave No Leaf Unturned | 12 | deradune | d | pass | 19.8 s |  |
| 6146 | The Wildvine Chronicle | 12 | deradune | d | pass | 8.0 s |  |
| 9067 | Conservation in the Basin | 12 | deradune | d | pass | 7.3 s |  |
| 3622 | A Grave Threat | 13 | deradune | d | pass | 9.4 s |  |
| 3651 | Stick It to Them! | 13 | deradune | d | fail | 110.8 s | achieved: quest still in state 1 after the objectives (progress 8); spell 4718: progress: 8 of 9 after 23 casts of quest ability spell 23229; casts refused: 0xFx15 |
| 3655 | Collecting Bones | 13 | deradune | d | pass | 41.2 s |  |
| 5883 | Honor the Dead | 13 | deradune | d | pass | 29.1 s |  |
| 5905 | Organic Dismemberment | 13 | deradune | d | pass | 13.1 s |  |
| 5907 | The Icing on the Cake | 13 | deradune | d | fail | 12.1 s | achieved: quest still in state 1 after the objectives (progress 0); activate 8884: progress: 0 of 1 after 2 activates (ran out of targets: 2 spawn places, 2 had a live unit to use; each unit once) |
| 5908 | Cleaning Up the Lab | 13 | deradune | d | pass | 16.2 s |  |
| 5916 | Emergency Support | 13 | deradune | d | pass | 10.3 s |  |
| 5917 | Getting the Band Back Together | 13 | deradune | d | pass | 27.0 s |  |
| 5918 | Eldan Decryption | 13 | deradune | d | pass | 17.0 s |  |
| 5919 | Hostile Acquisitions | 13 | deradune | d | pass | 26.5 s |  |
| 5920 | Unlocking the Gate | 13 | deradune | d | pass | 20.6 s |  |
| 5925 | A Meeting in Darkness | 13 | deradune | d | fail | 17.6 s | achieved: quest still in state 1 after the objectives (progress 1, 0, 0, 0); activate 8923: progress: 0 of 1 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit  |
| 5926 | Righteous Fury | 13 | deradune | d | pass | 44.6 s |  |
| 5927 | A Violent End | 13 | deradune | d | pass | 15.8 s |  |
| 5940 | Trespassers Will Be Violated | 13 | deradune | d | pass | 46.9 s |  |
| 5941 | No Good Deed... | 13 | deradune | d | pass | 7.3 s |  |
| 5952 | Lost to the Tar Pits | 13 | deradune | d | pass | 7.3 s |  |
| 5958 | Ticket to Ride | 13 | deradune | d | pass | 9.4 s |  |
| 5972 | Find Lady Zin | 13 | deradune | d | pass | 9.4 s |  |
| 5988 | Swallowed Supplies | 13 | deradune | d | pass | 32.3 s |  |
| 5992 | Security Sync | 13 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from The Caretaker (26203); the quest log's own check says :prerequisites (level 13, prerequisite quests [], prerequisite 9221); the server logged: [Quest] C |
| 5993 | Fragmented Memory | 13 | deradune | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from The Caretaker (26203); the quest log's own check says :prerequisites (level 13, prerequisite quests [], prerequisite 9221); the server logged: [Quest] C |
| 6033 | Meet Me Inside | 13 | deradune | d | pass | 9.4 s |  |
| 6426 | Expedition: The Steady Traveler | 13 | deradune | d | fail | 7.0 s | achieved: quest still in state 1 after the objectives (progress 0); turn_in: quest not achieved |
| 9129 | The Leg Bone of Shala-Boog | 13 | deradune | d | pass | 13.2 s |  |

To reproduce: `cd apps/bezgelor_world && SWEEP_ZONE=deradune LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/coverage_sweep_test.exs --include sweep`
