# Coverage sweep: quests played through the real server (levels 1-15)

Dynamic sweep, 2026-10-17 (schema `bezgelor.coverage_sweep.v1`), commit `9d54c352`. For each quest in scope that the
static audit does not already mark impossible, a fresh headless character (levelled by GM command) accepts the
quest from its giver, does each objective's generic action beside the target (GM teleport for travel, GM kill for
kills), and turns it in. It checks that progress is credited, that the client is sent the objective update, that
activating the same unit twice does not count twice, that quest items with a use spell start their cast and are
used up or put on cooldown, and that the quest can be handed in. Scope: ellevar.

**Packets checked by the client's parser:** no (SWEEP_ORACLE=1 turns it on). **Per-quest time budget:** 240 s.

## Result

| Runs | Pass | Fail | Skipped | Wall time |
|---|---|---|---|---|
| 116 | 85 | 25 | 6 | 2531.7 s |

## Failure reasons

| Step | Quests | Example |
|---|---|---|
| `achieved` | 15 | quest still in state 1 after the objectives (progress 0, 0, 0) |
| `accept` | 10 | no ServerQuestStateChange Accepted from Toric Antevian (30238); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 10968); the server logged: [Quest] Characte |
| `objective activate: progress` | 8 | 1 of 3 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| `objective spell: progress` | 2 | 0 of 1 after 1 casts of quest ability spell 38224 |
| `objective kill: progress` | 1 | no live kill target of [47027] found near its spawn (1 places) |
| `objective location: progress` | 1 | 0 of 1 after going to the map marker |
| `objective talk: progress` | 1 | 0 of 1 after 1 talks (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |

## Skipped

| Reason | Runs |
|---|---|
| no live quest giver and not a communicator quest | 2 |
| statically blocked by the audit: no_giver | 2 |
| statically blocked by the audit: activate_prereq_unhandled | 1 |
| statically blocked by the audit: no_rule | 1 |

## Per zone

| Zone | Runs | Pass | Fail | Skipped |
|---|---|---|---|---|
| ellevar | 116 | 85 | 25 | 6 |

## Per quest

| Quest | Title | Lvl | Zone | Faction | Result | Time | What happened |
|---|---|---|---|---|---|---|---|
| 9165 | The Amenities of Lightreach | 5 | ellevar | d | pass | 27.3 s |  |
| 6602 | First Impressions | 6 | ellevar | d | pass | 9.4 s |  |
| 6603 | Lightreach Mission | 6 | ellevar | d | fail | 7.0 s | achieved: quest still in state 1 after the objectives (progress 0, 0, 0); turn_in: quest not achieved |
| 6604 | Vigilance | 6 | ellevar | d | pass | 25.1 s |  |
| 6605 | Against All Odds | 6 | ellevar | d | pass | 16.2 s |  |
| 6606 | Recognition of Faith | 6 | ellevar | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Toric Antevian (30238); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 10968); the server logged: [Quest]  |
| 6607 | Heightened Security | 6 | ellevar | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Guardian Villos (30343); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 10914); the server logged: [Quest] |
| 6608 | Building Up the Mission | 6 | ellevar | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Woodworker Lucus (30457); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 10914); the server logged: [Quest |
| 6609 | Mysteries from the Lake | 6 | ellevar | d | fail | 17.8 s | accept: no ServerQuestStateChange Accepted from Artemis Zin (30240); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 10914); the server logged: [Quest] Cha |
| 6610 | Glitterfur Assistance | 6 | ellevar | d | pass | 33.6 s |  |
| 6611 | Hunter and Shiny Gatherer | 6 | ellevar | d | pass | 36.8 s |  |
| 6785 | Boon of Hydris | 6 | ellevar | d | pass | 15.0 s |  |
| 6798 | Forgotten History | 6 | ellevar | d | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 6811 | First Impressions | 6 | ellevar | d | pass | 9.4 s |  |
| 8824 | SETTLER: Project TUTORIAL- Lightreach | 6 | ellevar | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Settlement Authority Representative (46943); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 2968); the ser |
| 9454 | Venture into Ellevar! | 6 | ellevar | d | pass | 9.4 s |  |
| 9874 | Expedition: Lost in the Ring | 6 | ellevar | d | fail | 7.0 s | achieved: quest still in state 1 after the objectives (progress 0); turn_in: quest not achieved |
| 10074 | Support Training: Healing | 6 | ellevar | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from M.A.C. (71110); the quest log's own check says :prerequisites (level 6, prerequisite quests [], prerequisite 37982); the server logged: [Quest] Characte |
| 6587 | All In Good Faith | 7 | ellevar | d | fail | 19.7 s | achieved: quest still in state 1 after the objectives (progress 1, 0, 0, 0, 0, 1); activate 11564: progress: 1 of 3 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; eac |
| 6588 | Fair Trade | 7 | ellevar | d | pass | 13.1 s |  |
| 6589 | Treacherous Territory | 7 | ellevar | d | pass | 8.2 s |  |
| 6590 | The Cruel and the Credulous | 7 | ellevar | d | pass | 33.0 s |  |
| 6591 | The Face of Justice | 7 | ellevar | d | pass | 15.7 s |  |
| 6592 | Mouths To Feed  | 7 | ellevar | d | pass | 23.1 s |  |
| 6593 | Spirits To Tend | 7 | ellevar | d | pass | 36.9 s |  |
| 6594 | Hearts To Grow | 7 | ellevar | d | pass | 21.6 s |  |
| 6600 | The Weight of Victory | 7 | ellevar | d | pass | 7.3 s |  |
| 6601 | Veggie Launcher | 7 | ellevar | d | pass | 21.5 s |  |
| 6779 | No Refunds | 7 | ellevar | d | pass | 13.9 s |  |
| 6807 | Before the Storm | 7 | ellevar | d | pass | 9.4 s |  |
| 6575 | A Healing Hand | 8 | ellevar | d | fail | 16.3 s | achieved: quest still in state 1 after the objectives (progress 1, 2); activate 10358: progress: 2 of 6 after 2 activates (ran out of targets: 2 spawn places, 2 had a live unit to use; each unit once) |
| 6576 | The Storm's Power | 8 | ellevar | d | fail | 46.9 s | achieved: quest still in state 1 after the objectives (progress 10); activate 10373: progress: 10 of 13 after 10 activates (ran out of targets: 10 spawn places, 10 had a live unit to use; each unit on |
| 6577 | Unfortunate Force | 8 | ellevar | d | skipped | 0.0 s | setup: statically blocked by the audit: no_rule |
| 6578 | The Wrath of the High Priest | 8 | ellevar | d | pass | 13.0 s |  |
| 6579 | Fragments are Better than Nothing | 8 | ellevar | d | pass | 22.6 s |  |
| 6580 | More than Clay Jars | 8 | ellevar | d | pass | 33.0 s |  |
| 6581 | Better Than This | 8 | ellevar | d | pass | 53.9 s |  |
| 6582 | Dangerous Highlands | 8 | ellevar | d | pass | 43.4 s |  |
| 6583 | The Tooth that Bites Last  | 8 | ellevar | d | pass | 26.8 s |  |
| 6584 | Tracking Mistclaw | 8 | ellevar | d | pass | 13.9 s |  |
| 6599 | Shrine of the Masters | 8 | ellevar | d | pass | 7.3 s |  |
| 8830 | WANTED: Unbound Hydroguard [GROUP 2+] | 8 | ellevar | d | pass | 13.0 s |  |
| 6597 | Raving Ravenok | 9 | ellevar | d | pass | 28.7 s |  |
| 6598 | A Bad Snog | 9 | ellevar | d | pass | 40.1 s |  |
| 6794 | The Sunken Temple [GROUP 2+] | 9 | ellevar | d | fail | 27.2 s | achieved: quest still in state 1 after the objectives (progress 1, 1, 1, 1, 0, 0); location 18471: progress: 0 of 1 after going to the map marker |
| 6887 | Out For Lunch | 9 | ellevar | d | pass | 27.9 s |  |
| 6888 | Kill Them All... for Science | 9 | ellevar | d | fail | 19.0 s | accept: no ServerQuestStateChange Accepted from Ringo Hax (32517); the quest log's own check says :prerequisites (level 9, prerequisite quests [], prerequisite 12852); the server logged: [Quest] Chara |
| 6889 | Better, Faster, Stronger | 9 | ellevar | d | pass | 17.1 s |  |
| 6890 | Lost In The Woods | 9 | ellevar | d | pass | 23.7 s |  |
| 6891 | Bug Zapper | 9 | ellevar | d | pass | 18.9 s |  |
| 6892 | Pincer Business | 9 | ellevar | d | fail | 19.0 s | accept: no ServerQuestStateChange Accepted from Ringo Hax (32517); the quest log's own check says :prerequisites (level 9, prerequisite quests [], prerequisite 12021); the server logged: [Quest] Chara |
| 6893 | Egg-Septional Coordination | 9 | ellevar | d | fail | 16.1 s | achieved: quest still in state 1 after the objectives (progress 1, 0); activate 12589: progress: 1 of 7 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| 6894 | All Hail the Queen [GROUP 2+] | 9 | ellevar | d | pass | 13.0 s |  |
| 7110 | Priority One Distress Call | 9 | ellevar | d | pass | 10.2 s |  |
| 6908 | Exciting Discoveries | 10 | ellevar | d | pass | 9.4 s |  |
| 6910 | The Datacube Tells All | 10 | ellevar | d | pass | 25.9 s |  |
| 6911 | Creepy Origins | 10 | ellevar | d | pass | 14.1 s |  |
| 6912 | Lost in Translation | 10 | ellevar | d | pass | 32.5 s |  |
| 6913 | Seeing is Believing | 10 | ellevar | d | pass | 47.1 s |  |
| 6914 | Security Protocol | 10 | ellevar | d | pass | 25.9 s |  |
| 6915 | Antiquities Below the Soil | 10 | ellevar | d | fail | 21.2 s | achieved: quest still in state 1 after the objectives (progress 2); activate 12741: progress: 2 of 7 after 2 activates (ran out of targets: 2 spawn places, 2 had a live unit to use; each unit once) |
| 6916 | Ultrasonic Barriers | 10 | ellevar | d | pass | 28.1 s |  |
| 6917 | Power It Up | 10 | ellevar | d | pass | 43.8 s |  |
| 6918 | Unnatural Selection | 10 | ellevar | d | fail | 65.3 s | achieved: quest still in state 1 after the objectives (progress 10, 3, 1, 0, 0, 0); activate 13074: progress: 3 of 10 after 3 activates (ran out of targets: 3 spawn places, 3 had a live unit to use; e |
| 7037 | Logical Conclusion | 10 | ellevar | d | skipped | 3.5 s | accept: no live quest giver and not a communicator quest |
| 9764 | [Dungeon] Protogames Preparations | 10 | ellevar | d | pass | 7.3 s |  |
| 6878 | Deciphering the Unknown | 11 | ellevar | d | pass | 14.1 s |  |
| 6879 | Blackout | 11 | ellevar | d | pass | 47.7 s |  |
| 6880 | Fade from Black | 11 | ellevar | d | pass | 31.1 s |  |
| 6881 | An Eerie Eldan Glow | 11 | ellevar | d | pass | 23.2 s |  |
| 6882 | Blinding Light | 11 | ellevar | d | fail | 19.4 s | achieved: quest still in state 1 after the objectives (progress 1, 1, 1, 0); turn_in: quest not achieved |
| 6883 | Shimmer of Hope | 11 | ellevar | d | pass | 7.3 s |  |
| 6884 | Keep Them Separated | 11 | ellevar | d | pass | 34.0 s |  |
| 6885 | Language of the Gods | 11 | ellevar | d | pass | 30.3 s |  |
| 6886 | Original Survivor | 11 | ellevar | d | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |
| 7031 | Augmentations for Analysis | 11 | ellevar | d | pass | 34.7 s |  |
| 7047 | Mine Control | 11 | ellevar | d | skipped | 0.0 s | setup: statically blocked by the audit: activate_prereq_unhandled |
| 7066 | Path to Ascension | 11 | ellevar | d | pass | 7.3 s |  |
| 8832 | WANTED: Larallen Sentinel [GROUP 2+] | 11 | ellevar | d | fail | 9.7 s | achieved: quest still in state 1 after the objectives (progress 0); kill 15861: progress: no live kill target of [47027] found near its spawn (1 places) |
| 6612 | Sobering Up | 12 | ellevar | d | pass | 27.0 s |  |
| 6613 | Locating the Crash Site | 12 | ellevar | d | pass | 29.5 s |  |
| 6615 | Ravenok Menace | 12 | ellevar | d | pass | 27.0 s |  |
| 6616 | Scaring the Scavengers | 12 | ellevar | d | pass | 31.4 s |  |
| 6617 | Identifying the Deceased | 12 | ellevar | d | pass | 48.4 s |  |
| 6632 | Tall Tales | 12 | ellevar | d | pass | 9.4 s |  |
| 6634 | Unidentified Flying Object | 12 | ellevar | d | pass | 19.2 s |  |
| 6635 | Dead End | 12 | ellevar | d | pass | 31.8 s |  |
| 6636 | Ikthian Insights | 12 | ellevar | d | pass | 30.3 s |  |
| 6644 | Copperworth Village | 12 | ellevar | d | pass | 29.1 s |  |
| 6648 | A Vigilant Defense | 12 | ellevar | d | pass | 18.3 s |  |
| 6649 | Into the Woods | 12 | ellevar | d | pass | 25.2 s |  |
| 6650 | Scientific Method | 12 | ellevar | d | pass | 74.8 s |  |
| 6652 | Planned Fallout | 12 | ellevar | d | fail | 58.4 s | achieved: quest still in state 1 after the objectives (progress 6, 2); activate 10451: progress: 2 of 3 after 4 activates (ran out of targets: 4 spawn places, 4 had a live unit to use; each unit once) |
| 6653 | The Antidote | 12 | ellevar | d | pass | 17.8 s |  |
| 6654 | Blown Up with Darkfangs | 12 | ellevar | d | pass | 28.6 s |  |
| 6656 | Baiting the Giant | 12 | ellevar | d | fail | 6.7 s | accept: giver 30319 (Farmer Horato) is not live near {-2290, -741, -2985} in world 22 |
| 6664 | The Infamous Corrigan Doon | 12 | ellevar | d | pass | 9.2 s |  |
| 6681 | Rescue at Tideborn Station | 12 | ellevar | d | pass | 50.3 s |  |
| 6734 | Knock Knock | 12 | ellevar | d | pass | 9.7 s |  |
| 6737 | An Act of Aggression | 12 | ellevar | d | pass | 25.9 s |  |
| 6778 | Prisoner to the Mordesh | 12 | ellevar | d | pass | 15.1 s |  |
| 6806 | Quarantine Enforcement | 12 | ellevar | d | pass | 22.6 s |  |
| 6814 | Delayed Delivery | 12 | ellevar | d | pass | 9.4 s |  |
| 6637 | Out of Your Depth | 13 | ellevar | d | pass | 29.1 s |  |
| 6638 | Know Your Enemy | 13 | ellevar | d | fail | 18.9 s | accept: no ServerQuestStateChange Accepted from Agent Cognosa (30567); the quest log's own check says :prerequisites (level 13, prerequisite quests [6635], prerequisite 13192); the server logged: [Que |
| 6639 | The Collectors | 13 | ellevar | d | fail | 14.1 s | achieved: quest still in state 1 after the objectives (progress 1); activate 10436: progress: 1 of 8 after 1 activates (ran out of targets: 1 spawn places, 1 had a live unit to use; each unit once) |
| 6640 | Advanced Science | 13 | ellevar | d | pass | 29.5 s |  |
| 6641 | A Narrow Escape | 13 | ellevar | d | pass | 16.0 s |  |
| 6642 | The Leviathan | 13 | ellevar | d | pass | 8.0 s |  |
| 6647 | Restore Default Settings | 13 | ellevar | d | fail | 15.6 s | achieved: quest still in state 1 after the objectives (progress 1); spell 11555: progress: 1 of 4 after 2 casts of quest ability spell 35436; casts refused: 0xFx1 |
| 6658 | Warning Signs | 13 | ellevar | d | pass | 21.6 s |  |
| 8858 | The Leviathan [GROUP 2+] | 13 | ellevar | d | pass | 13.0 s |  |
| 8989 | Expedition: The Steady Traveler | 13 | ellevar | d | fail | 7.1 s | achieved: quest still in state 1 after the objectives (progress 0); turn_in: quest not achieved |
| 9032 | A Captain in Need | 13 | ellevar | d | skipped | 0.0 s | setup: statically blocked by the audit: no_giver |
| 9092 | Stormseeker Tech-Tome | 13 | ellevar | d | pass | 11.1 s |  |
| 8785 | Undermining Operation | 14 | ellevar | d | pass | 23.3 s |  |

To reproduce: `cd apps/bezgelor_world && SWEEP_ZONE=ellevar LIMIT_HEAVY=1 ../../scripts/limited.sh mix test test/e2e/coverage_sweep_test.exs --include sweep`
