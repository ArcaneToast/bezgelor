# Environment coverage: quests, zones, instances and paths for levels 1 to 30

Scoping pass, 2026-11-01. Owner direction (2026-11-01): the primary goal of testing is **environment coverage**
(quests, the four paths, instances and zones, across level-appropriate content). A character matters only for testing
its own AMPs and abilities. Coverage runs use **one Medic per faction** (Exile and Dominion). This document counts what
there is, counts what the published evidence shows, says how a coverage run is measured, proposes the first run for the
two Medics, and orders the work units for a deliberate path test design. It changes no code and no data.

It replaces nothing: `2026-10-31-milestone-2-bands.md` still orders the bands, and the class-based lane tally there
(12 lanes per band) is what this direction demotes. Where a number here disagrees with that plan or with the fidelity
map, the section "Things that do not agree" says so.

## Headline numbers

All counts are for a Human Medic of each faction (the lane the coverage matrix uses), quests by Quest2 `conLevel`, bands
1 to 15, 16 to 20, 21 to 25, 26 to 30. "Done" is a quest a strict day-one report (published, or in the run ledger
`tools/day_one/coverage_runs.json`) shows as completed by any class of that faction; "Medic done" is by the Medic lane.

| Band | Exile available | Exile done (Medic) | Dominion available | Dominion done (Medic) |
|---|---:|---:|---:|---:|
| 1 to 15 | 605 | 316 (281) | 605 | 276 (245) |
| 16 to 20 | 97 | 41 (39) | 126 | 79 (63) |
| 21 to 25 | 145 | 11 (9) | 143 | 5 (4) |
| 26 to 30 | 79 | 0 (0) | 80 | 0 (0) |
| **1 to 30** | **926** | **368 (329)** | **954** | **360 (312)** |

* Of the band 1 to 15 rows, 342 (Exile) and 347 (Dominion) are zone tasks (Quest2 type 11, the client's task list);
  of the 16 to 20 rows 30 and 41; of 21 to 25 53 and 49; of 26 to 30 28 and 29. Tasks are completed by the bot (117 of 342
  in band 1 to 15 for Exile), so they stay in the totals; the zone tables below include them.
* **Band 21 to 25 and 26 to 30 are unplayed.** Whitevale (22 to 28 in the quest data) has 109 Exile and 101 Dominion
  available quests in 21 to 25 and 36 and 37 in 26 to 30, with no completion by any class. The 11 and 5 "done" in 21 to 25
  are the tails of Galeras (Exile) and Auroria (Dominion), reached at level 20 to 21 by the 15 to 20 segment runs.
* **Wilderrun has no quest below level 34** (its 159 titled quests have `conLevel` 34 to 40 and a minimum level of 31 to
  38), and Malgrave none below 41. Neither belongs to the 25 to 30 band, although the fidelity map and the milestone plan
  label Wilderrun "25 to 40". Farside has 80 quests of level 26 to 30 but no creature spawns (below).
* **Band 15 to 20 has been played**: the 2026-11-01 segment runs (24 published reports, `seg15-20`) reached level 20 in 11
  of 12 lanes (Dominion Spellslinger stopped at 19, 4.0 h). The two Medic runs completed 45 (Exile, 2.2 h) and 74 (Dominion,
  3.1 h) quests. None of them tried a path mission (counter `path_missions_tried` is 0 in all 12 reports).
* **Instances up to level 30**: 12 are listed below (levels 6 to 30). Of the eight at level 15 or above, four have an
  end-to-end headless run at their level (Stormtalon's Lair, Ruins of Kel Voreth, War of the Wilds, Siege of Tempest Refuge)
  plus Hycrest and Evil from the Ether at the edges; only Stormtalon's Lair has a simulator; Infestation and the Dust
  Stalker, the two on the 15 to 20 quest route, have no end-to-end test and no simulation. Day-one characters entered
  exactly those two (Exile, via quests) and no other instance of the band.
* **Paths**: 1,064 path missions in 115 episodes (Soldier 279, Scientist 275, Explorer 264, Settler 246) in 23 mission
  types. 4 types have an over-the-wire test (one per path). The day-one bot drives 6 types, all Soldier or the Explorer
  activate-checklist. In the 200 published strict reports it tried 530 missions and completed 181; 347 blockers are
  `path_mission_stuck` (285 of them holdouts). Only 11 of 200 reports record a path in their config (Soldier).

## How the numbers were made

Nothing below was typed in from another document unless it says "from" a named file. The commands:

* **Quests per band, zone and faction.** A 60-line script run with `python3 -I`, importing `tools/day_one/quest_path.py`
  (`Game`, the same eligibility rules the 1 to 15 coverage matrix uses: `QuestLog.suits?/2`, prerequisites, giver that
  spawns or call or item or task, no contract, no repeatable, no internal row) with `qp.MAX_LEVEL` set to 30, for the lane
  (`medic`, `Exile`) and (`medic`, `Dominion`), human. Zone is the top of the `parent_zone_id` chain of Quest2
  `worldZoneId` (`zones.json`); a quest without one is grouped by the world its giver spawns in, else "task" or "call".
  The script is not committed (this pass writes no code); work unit 1 makes it a tool. Run on the data in
  `apps/bezgelor_data/priv/data` (no `BEZGELOR_DATA_DIR` was set).
* **Done, stuck.** The same script, through `tools/day_one/coverage_matrix.py` `load_runs()` and `evidence()`: 261 strict
  runs (200 published `docs/community/test-reports/day-one-*-strict-*.json` plus the ledger), 16 of them segments.
  For the 1 to 15 band this agrees with the published matrix: 605 path quests per faction is the figure on
  `docs/community/coverage-matrix.md`.
* **Zone level ranges.** The same script over every titled, non-contract Quest2 row with a zone: minimum, median, 90th
  percentile and maximum of `conLevel`, and the minimum `preq_level`.
* **Instances.** `apps/bezgelor_data/priv/data/instances/*.json` (`level`), `docs/community/fidelity-map.md` (instance
  ratings, from `tools/community/instance_results.py`), and `grep` over `apps/bezgelor_world/test` for each world id and
  slug. "Entered" is the `worlds` list of the published day-one reports (`worlds[].world_id`), counted over the 200 strict
  reports with a small script.
* **Paths.** `path_missions.json`, `path_episodes.json` (counts by `pathTypeEnum`, `pathMissionTypeEnum`, episode zone);
  `grep -cE "^\s*test "` over the path test files; the day-one counters `path_missions_tried`, `path_missions_completed`
  and the blocker kinds in the 200 reports.
* **Start points.** `tools/levelling/round.sh start --commit HEAD --lanes exile-medic,dominion-medic --segments
  15-20,20-25,25-30 --dry-run` (prints the plan, creates nothing).

## Quests by band, zone and faction

Columns: available / done by any class of the faction / done by the Medic lane / stuck (blocker reported, never completed).
Ranges are the `conLevel` of the quests counted in the row. Rows with fewer than 5 quests are merged into "Other".

### Band 1 to 15 (the 1.0 content; evidence from the day-one runs and the coverage sweep)

| Zone | Exile | Dominion | Notes |
|---|---|---|---|
| Starting zones | Northern Wilds 26 / 24 / 24 / 0; Everstar Grove 29 / 20 / 5 / 0 | Levian Bay 29 / 27 / 26 / 0; Crimson Isle 29 / 21 / 0 / 0 | The Medic lane is Human: Everstar Grove (Aurin) and Crimson Isle (Draken) were played by other races, so the Medic column is low there by choice of race, not by failure |
| Levelling zones, 6 to 13 | Algoroc 120 / 103 / 98 / 0; Celestion 130 / 113 / 112 / 1 | Deradune 140 / 107 / 103 / 2; Ellevar 118 / 95 / 92 / 4 | Fidelity map: rating 1+ and 1 |
| Zone tail, 14 to 15 | Galeras 56 / 39 / 28 / 3 | Auroria 48 / 15 / 14 / 3 | The rest of both zones is in the next band |
| Capitals | Thayd 20 / 10 / 7 / 0 | Illium 18 / 3 / 3 / 3 | |
| Tutorial and arkship | Nexus Virtuality 8 / 4 / 4 / 0; The Gambler's Ruin 7 / 0 / 0 / 0 | Nexus Virtuality 8 / 5 / 4 / 1; The Destiny 7 / 0 / 0 / 0 | Arkship quests not played by the bot (it starts at level 3) |
| Zone-less | tasks without a zone 155 / 0; calls without a zone 8 / 0; "Level N" milestone rows (zone 12) 32 / 0 | tasks 151 / 0; calls 10 / 0; zone 12 32 / 0 | None has evidence. Whether the bot ignores them or the reports do not record them: not determined |
| **Total** | **605 / 316 / 281 / 6** | **605 / 276 / 245 / 13** | |

The static audit (`docs/community/test-reports/coverage-audit-2026-10-24.md`, 13 zones, quests up to level 15) found 50
of 817 quests blocked, 10 at risk. The sweep (`coverage-sweep-*`, 2026-10-16/17) played the quests of 13 zones one by
one; Galeras (to level 15, 56 quests) passed 50, failed 2, skipped 4. **Neither the audit nor the sweep covers any
quest above level 15** (`Sweep.Scope` has `@max_level 15`).

### Band 16 to 20

| Zone | Exile | Dominion |
|---|---|---|
| Galeras (Exile) 16 to 20 | 87 / 40 / 38 / 3 | |
| Auroria (Dominion) 16 to 20 | | 115 / 78 / 62 / 0 |
| Capital (Thayd, Illium), 18 | 4 / 0 / 0 / 0 | 4 / 0 / 0 / 0 |
| Tasks without a zone, 20 | 4 / 0 / 0 / 0 | 4 / 0 / 0 / 0 |
| Instance quests (Stormtalon's Lair, Infestation; Dominion also Kel Voreth) | 2 / 1 / 1 / 0 | 3 / 1 / 1 / 0 |
| **Total** | **97 / 41 / 39 / 3** | **126 / 79 / 63 / 0** |

Evidence is the 12 seg15-20 runs. The
quests those runs stopped on are named in their reports: Exile "Clearing the Canyon" (4531, the dialog does not start, on
every Exile lane), "Boss Xagg's Due" (4516, no spawn of the Dust Stalker's Access Panel in world 1138), "Expedition:
Salvage Rights" (5346, no spawn of Transport to Blue Sparrow in world 1232), "Broodlord of the Stormwing" (5332, the kill
does not count); Dominion "Citizens Under Siege" (6313, same dialog fault), "Detonator Duplicates" (6346, turn-in
refused), "Megadroid Positronic Chip" (9139, no spawn in world 51).

### Band 21 to 25

| Zone | Exile | Dominion |
|---|---|---|
| Whitevale 22 to 25 (Exile: Eastern and Central; Dominion: Western and Central) | 109 / 0 / 0 / 1 | 101 / 0 / 0 / 1 |
| Galeras tail, 21 to 22 (Exile) | 19 / 11 / 9 / 0 | |
| Auroria tail, 21 to 24 (Dominion) | | 30 / 5 / 4 / 0 |
| Tasks without a zone, calls, capitals, Ruins of Kel Voreth (25), Northern Wilds (25) | 17 / 0 / 0 / 0 | 12 / 0 / 0 / 0 |
| **Total** | **145 / 11 / 9 / 1** | **143 / 5 / 4 / 1** |

### Band 26 to 30

| Zone | Exile | Dominion |
|---|---|---|
| Whitevale 26 to 28 | 36 / 0 / 0 / 0 | 37 / 0 / 0 / 0 |
| Farside 29 to 30 | 34 / 0 / 0 / 0 | 33 / 0 / 0 / 0 |
| Tasks without a zone 28 to 30 | 5 / 0 / 0 / 0 | 6 / 0 / 0 / 0 |
| Other (Galeras 30, Thayd or Illium 28) | 4 / 0 / 0 / 0 | 4 / 0 / 0 / 0 |
| **Total** | **79 / 0 / 0 / 0** | **80 / 0 / 0 / 0** |

**Farside is not playable for coverage.** The fidelity map has 0 creatures in Farside (only the Mechathorn world boss).
For the Exile Medic's 39 zoned quests of level 29 to 30, the way a player would get them is: 23 by communicator call, 11
are tasks, 4 have a giver spawned in world 51, 1 is item-started. The call and task quests are counted "available" by the
rules of `quest_path.py` (a call or a task needs no spawn) but their objectives need creatures that do not exist. Treat
Farside as 0 playable until spawns exist (tracker issue #309). The honest playable total of band 26 to 30 is the
Whitevale rows, 36 and 37.

**Not found by this count**: whether the quest and kill XP of Galeras/Auroria 16 to 22 and Whitevale 22 to 28 is
enough to reach level 30 (the XP table needs 239,420 for 15 to 20, 595,360 for 20 to 25, 1,267,980 for 25 to 30). The
Exile Medic got 136,485 of its 242,208 non-GM XP for 15 to 20 from quests and the rest from kills. The first run answers it.

## Zones and level ranges

Quest level (`conLevel`) of every titled non-contract Quest2 row with the zone, from the same data:

| Zone | Quests | conLevel min / median / 90th pct / max | Quests per band 1-15 / 16-20 / 21-25 / 26-30 / 31+ | Creatures (designed) | Day-one rating (fidelity map) |
|---|---:|---|---|---|---|
| Galeras (Exile) | 164 | 14 / 17 / 21 / 30 | 56 / 87 / 19 / 2 / 0 | 5134 (57) | 0+ |
| Auroria (Dominion) | 194 | 14 / 17 / 21 / 50 | 48 / 115 / 30 / 0 / 1 | 5502 (27) | 0+ |
| Whitevale (both) | 247 | 22 / 23 / 28 / 40 | 0 / 0 / 191 / 53 / 3 | 7262 (0) | 0+ |
| Farside (both) | 208 | 6 / 31 / 34 / 34 | 2 / 0 / 0 / 80 / 126 | 0 (0) | 0 |
| Wilderrun (both) | 159 | 34 / 37 / 40 / 40 | 0 / 0 / 0 / 0 / 159 | 4861 (0) | 0+ |
| Thayd, Illium (capitals) | 48, 46 | 1 / 15 / 50 / 50 | 28, 26 / 4 / 1 / 1 / 14 | 1768, 1211 | 0+ |

Public events in the zones (fidelity map, "Events" column): Galeras 2 of 6, Auroria 4 of 7, Whitevale 4 of 7, Wilderrun
4 of 4. Event quests (an objective that completes an event): Galeras 0 of 5, Auroria 0 of 6, Whitevale 1 of 7. None
of these is exercised by a coverage run today.

## Instances up to level 30

Level from `instances/*.json`; rating from the fidelity map (0 Unbuilt, 1 Working, 2 Complete, 3 Checked).

| Instance | Kind, level | Rating | Tests that exist | Day-one evidence |
|---|---|---:|---|---|
| They Came from Fragment Zero! | expedition, 6+ | 2 | `e2e/shiphand_session_test.exs` (first search to Captain Hugo's last word) | entered in 6 reports |
| Protogames Academy | dungeon, 10 | 2 | `e2e/protogames_session_test.exs` (Invulnotron, four phases) | none |
| Outpost M-13 | expedition, 12+ | 1 to 2 | `e2e/expedition_boss_session_test.exs` (Rorgh), `matching/expedition_zone_test.exs` | entered in 1 report |
| The Hycrest Insurrection | adventure, 15, Exile | 2 | `e2e/hycrest_insurrection_session_test.exs` (to the second vote), script test | none |
| The Dust Stalker | micro, 19 | not rated | none (no test names it) | entered in 6 reports (Exile Galeras quests) |
| Infestation | expedition, 19 | 2 | `shiphand/shiphand_data_test.exs` only: no end-to-end, no simulation | entered in 6 reports; "Expedition: Salvage Rights" blocked (no spawn of the transport) |
| Stormtalon's Lair | dungeon, 17 to 20 | 3 | `e2e/stormtalons_lair_session_test.exs` (five headless clients clear it), `encounter_sim/stormtalons_lair_sim_test.exs` (3 runs published), script test | none |
| Evil from the Ether | expedition, 20 to 26 | 1 to 2 | `e2e/matching_session_test.exs` (a group and two solos matched, play a phase, leave; level 23), `e2e/instance_session_test.exs`, `matching/expedition_zone_test.exs` | none |
| Ruins of Kel Voreth | dungeon, 22 to 25 | 2 | `e2e/kel_voreth_session_test.exs` (level 25: Blood Pit, Grond to the loot) | none |
| War of the Wilds | adventure, 25 | 2 | `e2e/wotw_session_test.exs` (level 25, to the spider and the shrine) | none |
| Rage Logic | expedition, 27 | 1 | `e2e/shiphand_session_test.exs` (vehicle choice and the start of the assault only) | none |
| The Siege of Tempest Refuge | adventure, 30 | 2 | `e2e/siege_session_test.exs` (level 30: first division, the Warbot to the loot) | none |

The Combat Training Room (world 3406, level 6 and up) was entered in 107 reports; the New Player Experience (3460) in
19. Battlegrounds (Walatiki Temple 6 to 29, Halls of the Bloodsworn 15 to 29) have end-to-end tests but belong to PvP
(M6, M7) and are outside this scope.

What the tests prove (`docs/community/instance-testing.md`): a group can get in over the real protocol and finish the
content with GM help for the bosses; only Stormtalon's Lair has a fight simulated with bots. **No band 21 to 30
instance is simulated.** The portal and queue level gates (`portal_level_range` in the instance data) are not
exercised by a day-one character: the e2e tests enter with `!instance enter <world>`, and the two instances the bots
entered came through quest steps.

## Paths

**Data.** 1,064 missions in 115 episodes. By path: Soldier 279 (31 episodes), Scientist 275 (29), Explorer 264 (27),
Settler 246 (28). By type: Soldier Holdout 98, Assassinate 71, Demolition 33, Rescue 26, SWAT 51; Explorer Area 23, Door
36, Scavenger hunt 56, Vista 82, Cartography 20, ActivateChecklist 22, Power map 25; Scientist Scan 163, ScanChecklist 57,
FieldStudy 9, Experimentation 13, SpecimenSurvey 16, Datacube 17; Settler Hub 68, Infrastructure 42, Mayor 47, Sheriff 44,
Scout 45. By zone of the episode (all four paths, rows for both factions together): Galeras 79, Auroria 79, Whitevale
109, Wilderrun 83, Farside 90, Algoroc 60, Celestion 59, Deradune 59, Ellevar 59, the starting zones 13 to 14 each.

**What the server implements** (`docs/research/2026-10-11-path-missions.md`, `apps/bezgelor_world/lib/bezgelor_world/path/`):
every mission type advances server-side. Soldier holdouts run waves from a beacon (97 placed; wave contents are guesses);
Assassinate, SWAT, Demolition, Rescue count kills and activations; Scientist scans through the scanbot and datacubes;
Explorer nodes, hunts, power maps and doors; Settler builds at a depot, projects, civil service, public safety and caches.
The path mission target table has 523 records: reference 86, derived 157, guess 280 (`wildstar-delta.md`). Known gap: the
"Common Settler Resource" creatures have no spawns in the data (the research note).

**Tests that exist.** 61 `test` entries in five files (`grep -cE "^\s*test "`): `path/mission_rules_test.exs` 19,
`zone/path_missions_zone_test.exs` 18, `zone/player_paths_test.exs` 17, `zone/path_settler_zone_test.exs` 3,
`e2e/path_missions_session_test.exs` 4. The over-the-wire tests are one per path: a Soldier holdout won, an Explorer vista,
a Scientist scan, a Settler resource gathered and an improvement built. Packet layouts are checked by the client oracle
(`client_oracle/path_packets_test.exs`, `path_mission_packets_test.exs`). Of 23 mission types, **4 have an over-the-wire
test, 19 do not.**

**What the day-one bot does.** Its default path is Soldier (`path: 0`). On leaving a world it takes the next open mission of
the path episode for the zone (`next_path_mission/1`) and drives types 0, 4, 5, 6, 7 (Soldier) and 17 (Explorer
activate-checklist); every other type is given up with a `path_mission_unsupported` blocker. Totals over the 200 strict
reports: 530 tried, 181 completed (34%), 347 `path_mission_stuck` blockers by type (0 Holdout 285, 4 Assassinate 20, 7 SWAT
18, 5 Demolition 14, 6 Rescue 10). The 12 reports of the 15 to 20 segments tried none: not investigated why (the call sits
in the code that runs when the bot leaves a world; a segment starts in the zone and may never do so).

**What is missing.**

* Any evidence for Scientist, Settler and 5 of 7 Explorer types above level 15, and for any path at level 16 or higher.
* A bot that can drive the other 17 types, and a way to choose the path per run (`config.path` is in the report of 11 of
  200 reports).
* Holdout wave contents (guess), Settler resource spawns, the holdout failure causes behind the 285 stuck blockers.
* Path coverage numbers per zone: the reports carry counts, not mission ids.

## How a coverage run is measured

The unit is **a zone in a band for one faction**, because that is what the owner asked to cover. Each run report would
state, for its Medic:

1. **Quests.** Per (zone, band): available *A* (the path rules above), completed *C*, stuck *S*, not reached *N*
   (*A = C + S + N*), counted from the report's `quests` and `blockers`. Tasks, calls and quests that a creature gives are
   shown on separate lines because their failure causes differ. Coverage is *C / A*. A suggested pass line for a zone,
   taken from the fidelity map's definition of zone level 2 ("at least 80% of the quests it took"): *C / (C + S) >= 80%*
   and every *S* named with its cause; plus *C / A* reported without a threshold until the bands have been played once.
2. **Zones.** The zone-by-band cell is "entered" when a quest in it was completed or the run reports the character's
   WorldZone in it (`ClientZoneChange`); a zone with a creature, vendor and event count from the fidelity map gives the
   denominators for events (`Events x of y`, completed events).
3. **Instances.** Entered (the world id is in `worlds`) and *cleared* (the instance's completion event or the quest
   that needs it). Today only "entered" can be read from a report. Per band the denominator is the instance list above.
4. **Paths.** For the run's path: missions tried and completed per mission type and per zone, with the mission ids and the
   blocker kinds, against the mission rows of the zone's episode (Galeras 79, Auroria 79, Whitevale 109 across all four
   paths; roughly a quarter per path). One run exercises one path, so a path is "exercised" when a lane of that path
   completed at least one mission of each type its episodes hold, by band.
5. **Attribution.** A cell that is not complete carries a cause: bot, server (ticket), data (no spawn, no giver) or budget.
   This is the miss attribution `round.sh collect` already does for levels.

The existing generator `tools/day_one/coverage_matrix.py` covers (1) for level 1 to 15 only and has no zone, instance or
path dimension. Work unit 1 below extends it.

## First coverage run: Exile Medic and Dominion Medic

**Lanes.** `exile-medic` and `dominion-medic`, Human (Dominion Human is the Cassian, start Levian Bay), strict mode,
levelling gear, path Soldier (the bot's default).

**Start.** Level 15, placed at the giver of the first quest the lane gives at that level, as the 11-01 segments were
(`round.sh start ... --segments`, `--dry-run` output of 2026-11-01):

| Segment | Exile Medic start | Dominion Medic start |
|---|---|---|
| 15 to 20 | world 51, level 15; quest 4531 "Clearing the Canyon", Central Galeras | world 22, level 15; quest 6313 "Citizens Under Siege", Central Auroria |
| 20 to 25 | world 51, level 20; quest 5026 "Last Man Standing", Eastern Whitevale | world 51, level 20; quest 5343 "Hazmat Training Course", Western Whitevale |
| 25 to 30 | world 51, level 25; quest 5823 "Into Augment Facility X426", Southern Whitevale | the same quest and place |

Levels 1 to 15 are not repeated: the 1.0 evidence stands (guard from the milestone plan).

**Level range and zones.** 15 to 30, three segments per lane, six bots in one pack (the dry run planned one pack of six,
8192 MB). Exile: Galeras (16 to 22), Whitevale Eastern and Central (22 to 28), the Thayd quests (6), instances reached by
quest (Dust Stalker, Infestation, Stormtalon's Lair at 20, Kel Voreth at 25). Dominion: Auroria (16 to 24), Whitevale
Western and Central, Illium (6), the same instances. Farside is excluded (no spawns). Wilderrun is excluded (no quest below 34).

**Known hole in segment starts.** The 20 to 25 segment starts in Whitevale, so the Galeras tail (19 Exile quests of 21 to
22) and the Auroria tail (30 Dominion quests of 21 to 24) are reached only if the bot walks back. A continuous 15 to 25
run of each Medic avoids this. Decision 1 below.

**Budget.** The 15 to 20 Medic runs took 2.2 h (Exile) and 3.1 h (Dominion); the higher bands need more XP and have
longer fights, so I would set 6 h for 20 to 25 and 8 h for 25 to 30 (an assumption, not a measurement), and use the first
run to measure. `--timeout` must hold the budget plus the stagger of the last bot.

**What the run is for.** To produce the cells in the table above for 16 to 28, with the first instances and path
counters as a by-product. It is not a leaderboard run and does not move `validated_through_level`.

### Decisions for the owner

1. Segment shape: (a) three segments 15-20, 20-25, 25-30 as the dry run planned; (b) one continuous 15 to 25 segment per
   Medic then 25-30, so the Galeras and Auroria tails are played; (c) type your own. I recommend (b).
2. Paths in the same run: (a) Soldier only, the default, and add the other paths later; (b) one Medic lane per path per
   faction, 8 lanes, after the quest run; (c) type your own. A character has one path, so two Medics cannot exercise four.
   I recommend (a) for run 1 and (b) after work units 5 to 8.
3. Pass line for a zone: (a) 80% of the quests taken, as the fidelity map has it; (b) 80% of the available quests; (c) report
   only until two runs exist. I recommend (c) for the first run, then (a).

## Work units, in order

| # | Unit | What it produces | Depends on | Done when |
|---|---|---|---|---|
| 1 | Matrix to level 30 | `tools/day_one/quest_path.py` and `coverage_matrix.py` take a maximum level (default 15) and add zone and band columns; page `coverage-matrix.md` and `coverage.json` v2 | none | The 1 to 15 figures are unchanged byte for byte (605 per faction, 3170 completed, guard), and 16 to 30 appear as in this document |
| 2 | Static audit above 15 | `Sweep.Scope` `@max_level` raised, zone roots for Galeras and Auroria in full, Whitevale (137), Farside (936; expected blocked); a `coverage-audit` report for 16 to 30 | 1 | A worklist of blocked and at-risk quests for both factions, no server needed |
| 3 | Report: instances and paths | Day-one report gets `instances` (entered, cleared) and `paths` (per type, per zone, mission ids); find why `path_missions_tried` is 0 in segments | none | A segment run of a Medic shows non-zero path rows where its zone has an episode |
| 4 | Dynamic sweep above 15 | Quest-by-quest sweep of Galeras and Auroria 16 to 22 and Whitevale 22 to 28 per faction | 2 | Pass, fail and skipped per quest, as for the 13 zones |
| 5 | First coverage run | The run above (after decision 1 and 2); collect and publish | 1, 3 | Cells filled for both Medics, causes attributed, this plan updated |
| 6 | Path inventory | A generated table: path x mission type x zone-in-band, with the target provenance (reference, derived, guess), the test that covers it and the bot support | 1 | 1,064 missions listed once; the 4 tested and 19 untested types are visible |
| 7 | Soldier path | Holdouts in Galeras, Auroria, Whitevale played by the Medic; the 285 stuck holdout blockers classified; wave guesses listed | 3, 6 | Every holdout of the three zones tried at least once with its result; failures have a cause |
| 8 | Explorer, Scientist, Settler paths | Bot support for the other 17 types (client reports, scanbot, depot builds), one over-the-wire test per type, then a Medic lane per path | 6, 7 | Each of the 23 types has an end-to-end test; each path has a Medic run with missions completed in the zone |
| 9 | Instance coverage for the route | Infestation and Dust Stalker end-to-end tests; headless group for Kel Voreth, War of the Wilds, Evil from the Ether; queue and portal gates exercised by a character | 5 | Each instance of the band entered through its real entrance and cleared, or the miss attributed |
| 10 | Band 25 to 30 data | Farside spawns (#309) or a decision to drop Farside from the band; check that Whitevale alone can carry a Medic to 28 or 30 | 5 | A decision recorded and the XP gap measured |

Units 1, 2 and 3 can run in parallel; 6 can start after 1.

## Where I could not count, and what does not agree

* **Tasks and "Level N" rows** (type 11, zone 12): counted as available, but I did not determine whether the bot
  completes them by design or only by side effect, nor whether reports record them. The tables include them.
* **Path missions completed per mission id or zone**: the reports hold counters, not ids; only stuck missions carry ids.
  No per-zone path count exists.
* **Public events and instance outcomes**: only world entry is recorded by the day-one reports; clears are not counted.
* **XP sufficiency to level 30**: not computed (quest XP needs the server formula for each quest).
* **Farside giver spawns**: derived from the quest tables and the fidelity map, not from a run.
* **Internal sources**: the internal tracker and maintainer-only docs were not read for this pass; the master plan
  was not consulted.
* The milestone plan says Auroria, Whitevale and Galeras (14 to 21) were "never levelled" and band A "none run"; the
  fidelity map (generated 2026-10-28) agrees. Both predate the 2026-11-01 segment reports, which reached 20 in 11 of 12
  lanes. The fidelity map should be regenerated.
* The milestone plan and the fidelity map label Wilderrun "25 to 40" and put its first part in band C. The quest data starts
  at level 34. If the labels come from the zone-tree (WorldZone) rather than the quests, the band composition in
  `2026-10-31-milestone-2-bands.md` should drop Wilderrun from 25 to 30.
* The same two documents say Whitevale spans 15 to 28; its quests start at 22 and 53 are in 26 to 30, 3 above 30.
* A quest counted "done" on the Dominion 16 to 20 row by "any class" includes the run that stopped at 19; the Medic
  columns are the safer evidence for the first run.
