# Quest 8843 (Journey to Wilderrun): EnterZone 1405, Fool's Hope

Drill 20261106T025739-a6ba1af1 d02 (Exile warrior, overkill, level 32). Objective 15873 is EnterZone (type 17),
`data` 1405, text "Access a Ship in Spaceport Horizon to secure transport to Fool's Hope", marker WorldLocation2
45565 (world 51, zone 2548, Spaceport Horizon). The run stayed at 0/1 after three attempts.

## Where zone 1405 is

* WorldZone 1405 is "Southern Wilderrun" (name text 238645), a child of 1402 (Wilderrun, world 22).
* It has no WorldLocation2 marker of its own, and none in world 51. Its markers are inside it: WorldLocation2
  39308 (zone 1403, world 22, the quest's receiver; zone 1403's parent is 1405) and a marker in zone 1492 (world 22,
  at 1965.7, -779.8, -2344.7). `Knowledge.place_in_zone(22, 1405)` gives 1492; world 51 gives nothing.
* The way there is the Wilderrun ship from Thayd (world 51, Spaceport Horizon): Pilot Livingston (creature 47451,
  4.7 m from the marker, "Transport Terminal to Wilderrun"). The quest's text says so.

## What the server does

* It credits an EnterZone for the zone the player is in and for its parents (`zone_and_parents`), so arriving in
  zone 1403 or 1492 credits 1405. The client's report is taken only when the server's map agrees: a subzone, a
  parent, or a zone marker at the spot (`BezgelorProtocol.WorldZone.compare/2`).
* At the spaceport marker the client reports zone 1405 and the server has 2548: the report is ignored. That is
  correct (the spaceport is not in Southern Wilderrun), and it is what the drill's `objective_stuck` records.
* Whether the server's zone map (terrain data, not in the repository) puts world 22's 1403 and 1492 inside 1405 is
  not checked here. The credit depends on it.

## What the bot did

It looked for a place for 1405 in world 51 only, found none, and fell back to the objective's marker in world 51,
the spaceport. It never went to world 22. The taxi-walk lines of the report are the bot searching for flight
vendors, not the ship.

## Classification

**Bot (cheap, fixed here).** The zone had a place in another world of the run, and the bot did not look there.
`zone_place/5` now tries the other worlds of the run after its own (`elsewhere_zone_place/3`) and travels there
(`do_objective`, clause `{:elsewhere, ...}`). Tests: `test/bezgelor_world/day_one/zone_elsewhere_test.exs`
(3 tests, one on the data).

**Design, left open.** The bot's cross-world travel is a GM teleport ("travel isn't content"), so it stands in for
the ship. Options if the ship itself should be exercised: (1) keep the GM stand-in: the zone and its credit are what
the quest checks, and the drill tests the rest; (2) add Pilot Livingston's transport as a use, as the Blue Sparrow
portal is (`test/quest/blue_sparrow_transport_test.exs`), once the server's flight to world 22 is known to put the
player in 1403 or 1492.

**Compared with 5398.** 5398 was a teleporter pad with no pair: the data had no way into zone 1288. Here the data is
complete: a marker in a child zone of 1405, and a ship in the same world. The gap was the bot's search, not the data.

## Drill to rerun

8843 (exile warrior, overkill, start world 51) on this branch. Expect the bot to travel to world 22 (GM teleport),
and the zone report 1405 to be taken and the objective to complete. If the report is ignored in world 22, the server's
zone map does not put 1403 or 1492 inside 1405: that is a data question for the zone map.

## Second pass (drill 20261106T043925-f3af803a still failed)

The drill started in Thayd, so its run's worlds were [51, 426] and the first fix never looked in world 22. The
worlds a zone is in now come from the data: `Knowledge.zone_worlds/1` lists every world with a marker in the zone
or in a zone inside it (for 1405: world 22, through 1403 and 1492). `zone_place` uses that list, not the run's
worlds. Tests: `test/bezgelor_world/day_one/zone_worlds_test.exs` (3 tests). If the next drill still fails, the
cause is in the server or the zone map (see "What the server does" above), not the bot's search.
