# Scientist datacubes and experimentation (design note)

Status: datacubes **played** by the day-one bot (`DayOne.ScientistPlan.datacube_plan/3`); experimentation
**reported as a server gap**, not played. Evidence: the first Scientist path-interleave run, missions 2167, 3103
(Exile, episodes 50 and 121), 2375, 1877 (Dominion), and experiments 3107, 3208, 1878.

## Datacube discovery (24)

* The server counts each distinct datacube (`Datacube` type 0 of the mission's zone) held by a creature
  (`Creature2.datacubeId`) that the player activates; `needed_for/1` is the number of such cubes in the zone.
* Mission 2167 (Galeras, 20 cubes) has a live holder for every cube in world 51; the holders are spread over about
  2.5 km, more than the default 300 s slice covers, so a run reports it stuck, not unsupported. The bot found cube
  33 in its e2e (one minute slice).
* **Gap:** mission 3103 (Whitevale zone 137) counts 31 cubes but only 23 have a holder that spawns in world 51
  (8 held by creatures with no spawn in the data), so the mission cannot be completed. Reported with both numbers.
* Odd, left alone: `PathHooks.datacube/5` records a cube as found for the session even when no discovery mission
  of the zone is open, so a mission accepted afterwards cannot count it until a relog.

## Experimentation (22)

* The table holds the number of attempts (`PathScientistExperimentation.numAttempts`, 5 to 7) and a pattern table
  (`PathScientistExperimentationPattern`); the client plays a pattern game. The server **completes the mission on
  the first `ClientPathMissionAttemptScientistExperimentation`** whatever the choices are (a designed placeholder,
  `docs/design/designed-values.md`, "Experimentation completes on the first attempt").
* The bot does not play it: driving a placeholder would report a pass the real rules might not give, and the rules
  (what the 16 choice bytes mean, how a pattern is scored, what a failed attempt costs) are not known. It reports
  `path_mission_unsupported` with the server gap and the experiment's unit (for example 58274 "XAS Microscope"
  for experiment 37, one spawn in world 51).
* What would close it: the pattern rules from the client (`PathScientistExperimentationPattern` columns and the
  Lua of the experiment window), then a server model with attempts and a score.
