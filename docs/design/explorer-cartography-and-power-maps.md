# Explorer cartography and power maps: subzones the client reports, orbs nothing models (design note, server gaps)

Status: **not changed**. The day-one bot plays the Cartography (ExploreZone 16) missions that can be walked and reports
the others, and every power map (18), as `path_mission_unsupported` with "server gap" in the detail. Evidence: the
first path-interleave run of the Exile Medic Explorer lane, levels 15 to 22 (episodes 49 and 120): cartography 1783
and 1266, power maps 1097, 1124 and 1317, all unsupported.

## Cartography (16): 8 of 20 missions can be walked

The server completes the mission when 75% of the episode zone's subzones have been entered: `PathHooks.zone_entered/4`
(on ClientZoneChange) hands the reported WorldZone to `Explorer.explore_step/3`, which looks it up in the **direct children**
of the episode's zone. The client reports the innermost zone it stands in (the bot's `Knowledge.place_in_zone/2` does the same).
Where a subzone holds deeper zones, a client standing in it reports the deeper one and the lookup finds nothing.

* Galeras (1783, episode 49, zone 29): subzones 121, 126, 993, 1011, 2126, 2388, 5 needed. The places in the data report 979, 945,
  1101, 1146 (zones inside 121, 126, 993, 1011), 2126 itself, and 2388 has no place: 1 of 6 can be set.
* 12 of the 20 cartography missions are in that position (too few subzones have a place that reports the subzone); 8 can be walked,
  and mission 1674 (world 990, 8 of 10) completes over the wire.
* What would decide it: a rule that a reported zone inside a subzone counts for that subzone (the parent chain the quest and
  progress feeds already walk, `Progress`'s `[world_zone_id | parents]`). It is a one-function change in `Explorer.explore_step/3`
  or `PathHooks.zone_entered/4`, but it is a change of the designed rule, so it is left to a decision. The server also completes the
  mission on any ClientPathExplorerProgressReport for it ("the client computes its percent"), which the bot does not send: it
  would complete the mission without exploring.

## Power maps (18): the orbs are not modelled

`PathHooks.power_map_progress/4` adds one to the mission for every ClientPathExplorerPowerMapProgress of an open power map, with
no check of any orb ("no server check of the orb", designed-values.md). Nothing in the server or the data says where an orb is:

* `PathExplorerPowerMap` has `collectQuantity` (0 in 6 of 27 rows, among them row 15 of mission 1317), `distanceThreshold`, a text, an
  inactive effect and `worldLocation2IdVisual` (a place, 0 in 12 of 27 rows and in the three of this run). No orb creatures, no orb places.
* The client's power map UI runs on ServerPathExplorerPowerMapStarted / Waiting / Exited / Failed (the Lua `PathExplorerContent`
  events); the server sends none of them, so a client has no power map to play.
* A bot that sent N progress messages would finish the mission with nothing in the world behind it, so it sends none.

What a real implementation needs: where the orbs spawn (the row's visual place and threshold are the only candidates) and the
Started / Waiting messages that make the client show and race them. Both need the client data to say; neither is invented here.
