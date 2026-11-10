# Instances of levels 20 to 25: Ruins of Kel Voreth, War of the Wilds, Evil from the Ether

Milestone 16-30, second chunk. The instances whose entry level is 20 to 25: the Ruins of Kel Voreth (dungeon, world 1336,
portal levels 22 to 25, finder map 11 needs 25), War of the Wilds (adventure, world 1393, finder map 55 needs 25) and Evil from the
Ether (expedition, world 3404, portal levels 20 to 26, finder map 107 needs 22). Dated 2026-11-04. Method and the
previous band: [instances-15-20.md](instances-15-20.md).

Each instance now has a five-character run over the wire (`apps/bezgelor_world/test/e2e/*_group_session_test.exs`, shared pieces in
`test/support/group_run.ex`): Warrior, Medic, Esper, Stalker and Spellslinger log in through the real protocol, group up, and enter
once by `!instance enter` and once through the group finder (party queue, role check with one tank, one healer and three damage,
ready check, MatchJoined, ChangeWorld, MatchEntered). A single character below the finder's level is refused with the finder's
Level result. The clients' packets are checked by the client oracle, sampled (the first 3 distinct of each message, then one in 25).

## Ruins of Kel Voreth

Status: **a five-character clear of all four bosses over the wire exists and passes, by command and by the finder.** The fights are
not fought over the wire.

| Test | What it covers |
|---|---|
| `e2e/kel_voreth_group_session_test.exs`, by command | five level 25 clients enter world 1336; the three packs of the Blood Pit (objective 445), Grond (cages, phase 1, frenzy, objective 444), the optional Darkwitch Gurka, Slavemaster Drokk, the credited trash kits, Forgemaster Trogun (invulnerable through the 17.6 s Exanite Weapon opening, then killed); event 161 ends in success; every client gets ServerPublicEventEnd and ServerExperienceGained; five medals; zero deaths; no lockout; leave by command |
| the same file, by the finder | map 11 (type 1 dungeon), the same clear, then MatchFinished for all five and the Leave button |
| the same file, level gate | a level 24 character queueing for map 11 gets the finder's Level result and is not queued |
| `e2e/kel_voreth_session_test.exs` (earlier) | one client: Blood Pit, Grond through his phases, loot, no lockout |
| `bezgelor_world/script/kel_voreth_test.exs` (26 tests) | data, the four bosses' abilities through the spell pipeline, the map script (cages, doors, challenges, timer bonus, medals) in a zone |
| `encounter_sim/` | none: [instance-testing.md](../community/instance-testing.md) lists all four bosses as "not simulated yet" (fidelity level 2) |
| `bezgelor_world/zone/portal_pads_test.exs` | the portal pads, in a zone |

Result of the run: the Blood Pit, Grond, Gurka, Drokk and Trogun fall, the timer bonus (3202) is earned, and every member holds a
silver medal (2). The trash objectives 447, 448, 450 and 453 succeed; 451, 456, 459, 461 and 869 stay active (see gaps).

Gaps found and fixed:

* **No MatchFinished.** Like Stormtalon's Lair, the dungeon's `on_public_event_finish/3` returned `[{:cancel_timers}]` and never told the
  group finder; a group that came in by the finder stayed "in progress". It now returns `{:match, :finish, result}`.
* **The timer bonus was lost on a full clear.** The script advanced the bonus objective after Trogun's own objective; with the other
  bosses already down, Trogun's is the last required one and ends the event by itself, after which nothing can be advanced. The
  run was bronze instead of silver. The bonus is now advanced first. The zone test that already existed (Trogun first, nothing else
  done) could not show this; the over-the-wire clear asserts the bonus and silver for all five.

Not covered:

* The bosses are brought down with the GM damage command on the selected unit; the packs and the trash by creature damage. Thrash,
  Deadly Defilement, Homing Barrage, the Forgemaster's Call spheres and the cages are tested in a zone, not cast against clients.
  There is no encounter simulator strategy for any boss, so no kill time exists.
* Objectives 451, 456, 459 (the Eldan Phase Monitors) and 461 are not reached; they are clicks or other activations, not kills. The
  gold medal (all optionals, the bonus and the four challenges) is not earned over the wire.
* Entry by walking into the portal in Auroria (InstancePortal 26, levels 22 to 25) is not done over the wire, nor the portal's level
  gate; `!instance enter` has no level check. The finder's gate (25) is exercised.
* Veteran and Prime modes, wipes and resurrection are not run. Boss loot and credits: since 2026-11-10 the by-command clear asserts
  Trogun's drops, the five's rolls and the winner, the credits shares and the event's reward under a test-only loot seed
  ([instances-15-20.md](instances-15-20.md), "Wire gaps pass"); the other bosses' loot is not asserted.
* Run length: a few minutes of wall time at most, against a retail 40 to 60 minutes (bosses fall to GM damage).

## War of the Wilds

Status: **a five-character run to the adventure's win over the wire exists and passes, by command and by the finder; the war itself
(armies, capture, champions) is not played.**

| Test | What it covers |
|---|---|
| `e2e/wotw_group_session_test.exs`, by the finder | five level 25 Exile clients queue for map 55 (type 2 adventure), are matched into world 1393; event 158 and the intro 170 start; the intro is skipped by the GM signal; the war begins (13 control points, five champions); the group walks to the Frozen Corrupter at Icefury Canyon (ClientEntityCommand), kills it, its shrine opens; the Giant Moodie Totem is struck down; the adventure is won; event 158 ends in success; every client gets ServerPublicEventEnd, ServerExperienceGained and MatchFinished; five medals; no lockout; Leave button |
| the same file, by command | the same win after `!instance enter 1393` |
| the same file, level gate | a level 24 character queueing for map 55 gets the finder's Level result |
| `e2e/wotw_session_test.exs` (earlier) | one client: the intro skipped, the war, the spider to the loot and its shrine |
| `bezgelor_world/script/war_of_the_wilds_test.exs`, `war_of_the_wilds_zone_test.exs` | every boss and champion rotation through the spell pipeline, the fourteen-step intro chain, control points and guards, armies, champions, shrines, promotions, strategy objectives, Request Assistance, the medals by the rules (bronze, gold), the loss |
| `encounter_sim/` | none ("not simulated yet", fidelity level 2) |

Already correct: the script returns `{:match, :finish, ...}` when the main event ends, so MatchFinished needed no fix.

Not covered:

* The intro is skipped, not played over the wire (its chain is the zone test's); the control points are not captured and no army
  marches while the clients wait; the group does not fight the Giant Moodie Totem's guards. The win comes from damage to the Totem
  with the GM command on the selected unit. The medal tier asserted is "at least bronze"; silver and gold (kills, all 13 points, the
  two optionals) are zone tests only.
* Only one of the three shrine bosses is fought; Lord Hoarfrost, Glaciax and the Samu-Samu Chieftain are zone tests only.
* A Dominion group is not run over the wire (the zone test opens the Dominion side with Director Gigasta).
* Veteran (map 56, level 50), wipes, loot and rewards, and the loss path (the Giant Skeech Totem falling) over the wire.
* The walk from Auroria's adventure entrance is not done.

## Evil from the Ether

Status: **a five-character play of the whole expedition, from Captain Weir's first talk to the last, exists and passes, by the finder
and by command; the Katja Zarkhov fight is not fought.**

| Test | What it covers |
|---|---|
| `e2e/evil_from_the_ether_group_session_test.exs`, by the finder | five level 22 clients queue for map 107 (type 8 expedition), are matched into world 3404 and play event 781: the airlock, the bay, the crates and repaired control, the medbay, the corridor of lasers (22 beams), the power plant, the crew quarters, the teleport controls; the server takes the group to the upper deck (ChangeWorld into the same instance, reloaded by each client) and back; the bridge, Katja (killed), the drive schematics drop, the escape; all three bonus objectives (4944, 4942, 4947); event ends in success; ServerPublicEventEnd, ServerExperienceGained, MatchFinished for each; five gold medals; no lockout; Leave button |
| the same file, by command | the same play after `!instance enter 3404` |
| the same file, level gate | a level 21 character queueing for map 107 gets the finder's Level result |
| `e2e/matching_session_test.exs`, `e2e/instance_session_test.exs` (earlier) | a group and two solo players matched into one instance; sharing and leaving |
| `matching/expedition_zone_test.exs` | the whole event in a zone with one player, the medals, the match finished |
| `encounter_sim/` | none ("not simulated yet"; the bosses' kits are guesses, issue #146) |

Already correct: the map script returns `{:match, :finish, ...}`; no fix was needed.

Found while writing the run (a property of the test, not a server fault): the two teleports are ChangeWorld packets over a real
connection. A client that is still loading when the last objective is advanced is not yet a member of the event and misses
ServerPublicEventEnd and the experience; the run waits for all five to be members again before it advances the last objectives.
A real group that finished the last talk while a member was loading would miss its payment; this was not changed.

Not covered:

* The clicks (door control, crates, repaired control, logs, the final talk) and the waves are advanced through the GM interface, as in
  the zone test; the group does not shoot the crew, the laser corridor is not crossed, the organism is not fought. Hostile crew are
  put down by creature damage to keep the walk going.
* Security Chief Kondovich, the Insane Crew Chief and Katja Zarkhov are not fought; Katja is killed by creature damage.
* The portal entry (InstancePortal 228, levels 20 to 26) from the open world is not walked over the wire.
* Loot, credits and the schematics pickup are not asserted over the wire; the silver and bronze paths are zone tests only.
* Run length: under a minute, against a retail 20 to 30 minutes.

## What to do next

1. Encounter simulator strategies for the Kel Voreth bosses, the three War of the Wilds shrine bosses and the Evil from the Ether bosses
   (none exist; every kill time in the instance-testing page reads "not simulated yet").
2. Click the remaining Kel Voreth optionals over the wire (the Eldan Phase Monitors) to reach gold, and the War of the Wilds capture and
   promotion mechanics from a client.
3. Walk the portals of Auroria and the Northern Wilds over the wire to exercise the portal level gates (22 to 25 and 20 to 26).
4. Decide whether a member who is loading when an event ends should still be paid (Evil from the Ether's two teleports make it likely).

## Test results of this chunk

Run from `apps/bezgelor_world` with `MIX_ENV=test`:

* The existing tests of the three instances before any change (`kel_voreth_session`, `wotw_session`, `instance_session`, `matching_session`,
  the Kel Voreth and War of the Wilds script and zone tests, `matching/expedition_zone_test.exs`, `instances/instance_flow_test.exs`):
  123 tests, 0 failures.
* The new files, the earlier instance session tests, `test/bezgelor_world/script`, `test/shiphand`, `test/matching` and `test/instances`
  together, after the changes: 1117 tests, 0 failures. `mix compile --warnings-as-errors` is clean.
* The new session files alone: 3 tests each, 0 failures (about 55 s for Evil from the Ether).

The runs by command and by the finder leave a finished match in the finder; the session tests of this band, Stormtalon's Lair and
Infestation now reset the finder's state when they end, so `matching_session_test.exs` (which asserts that exactly one match exists)
does not see a stale one.
