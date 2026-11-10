# Instances of levels 25 to 30: Rage Logic and the Siege of Tempest Refuge

Milestone 16-30, third chunk. The instances whose entry level is 25 to 30: Rage Logic (shiphand expedition, world 1627, finder map 75
needs 27, InstancePortal 24 admits 26 to 32) and the Siege of Tempest Refuge (adventure, world 1233, finder map 52 needs 30,
InstancePortal 89 needs 30). Dated 2026-11-05. Method and the previous bands: [instances-15-20.md](instances-15-20.md),
[instances-20-25.md](instances-20-25.md).

Each instance now has a five-character run over the wire (`apps/bezgelor_world/test/e2e/*_group_session_test.exs`, shared pieces in
`test/support/group_run.ex`): Warrior, Medic, Esper, Stalker and Spellslinger log in through the real protocol, group up, and enter
once by `!instance enter` and once through the group finder (party queue, role check with one tank, one healer and three damage,
ready check, MatchJoined, ChangeWorld, MatchEntered). A single character one level below the finder's level is refused with the
finder's Level result. The clients' packets are checked by the client oracle, sampled (the first 3 distinct of each message, then one
in 25).

## Which instances the client data puts in 25 to 30

From `InstancePortal` (levels and names), `MatchingGameMap` and `MatchingGameType` (finder levels):

| Instance | Kind | World | Finder map (game type minimum) | Portal row (levels) | In this chunk |
|---|---|---|---|---|---|
| Rage Logic | shiphand expedition | 1627 | 75 (27); veteran 82 (50) | 24 (26 to 32) | yes |
| The Siege of Tempest Refuge | adventure | 1233 | 52 (30); veteran 53 (50) | 89 (30 and up); row 88 is a generic "Instance Portal" nobody spawns | yes |
| War of the Wilds | adventure | 1393 | 55 (25) | none | done in [instances-20-25.md](instances-20-25.md) |
| Ruins of Kel Voreth | dungeon | 1336 | 11 (25) | 26 (22 to 25) | done in [instances-20-25.md](instances-20-25.md) |
| Skullcano | dungeon | 1263 | 8 (35) | 60, 61 (30 to 36) | above the band by the finder (35); not examined |
| Space Madness | shiphand expedition | 2149 | 76 (31) | 80, 81 (28 and up) | above the band by the finder (31); not examined |
| The Slaughterdome | PvP arenas | 1535 | 46, 47, 48 (30) | none | PvP; not in scope |

Rage Logic and the Siege are the only instances with a dungeon, adventure or expedition entry between 25 and 30 that was not covered
by the previous chunks. Skullcano (finder 35, portal 32 to 36) and Space Madness (finder 31, portal 28+) are the next chunk's.

## Rage Logic

Entry: the door "Transport to the Positron" (creature 32244, InstancePortal 24, type 1) in Galeras (world 51) at 3579.5, -944.8, 648.0;
or the group finder, map 75 (match type 8, game type 61 "Expeditions - 27+", team size 5). Both arrive on the bridge of the Positron
(WorldLocation2 24958). There is no exit portal in the instance (none of the shiphands has one); a player leaves by the finder's Leave
button, `!instance leave`, or by logging out.

Encounters and objectives (script `scripts/rage_logic.ex`, shared shiphand engine `scripts/shiphand.ex`, data
`instances/rage-logic.json`):

* **Event 213, the bridge.** One objective: choose a speeder (781). Its end starts event 214 and the script sends each client down to
  asteroid DU-23 (ChangeWorld into the same instance).
* **Event 214, the assault.** Obliterate the Ragebots (783, 50 kills), the three thrusters (784), walk to the factory door (786, opens
  phase 2), disable the factory (six machines, 787), kill its defenders (789, 20) and restore the infected Freebots (788), hack the signal
  relay (1529), take the teleporter (790; the server takes the group to Axiom's control room: a second ChangeWorld), reach the console
  (5107) and destroy Axiom (791). Optional objectives (the medal): 1493 (the 43,827 Ragebots), 1496 (three Rage Drillers hacked), 1499
  (the Overseerbots killed) and the 25 minute timer 4704.

Completion: the end of 214 returns `{:match, :finish, :success}`; the end of 213 deliberately does not (tested). Every member is told
(ServerPublicEventEnd) and paid (ServerExperienceGained), the medal is bronze for finishing, silver for at least half of the optionals,
gold for all (designed, `PublicEvent.medal_tier/2`). No lockout (instance data: period none, reference).

Rewards: experience through the public event, a medal per member. Since 2026-11-10 the by-command run asserts the event's credits
and gear and Axiom's loot (drops, rolls, winner, credits shares) under a test-only loot seed ([instances-15-20.md](instances-15-20.md),
"Wire gaps pass").

Status: **a five-character run from the finder (and from the door) to Axiom's death exists and passes.**

| Test | What it covers |
|---|---|
| `e2e/rage_logic_group_session_test.exs`, by the finder | five level 27 clients queue for map 75 (type 8), are matched into world 1627, play event 213 (vehicle choice), are sent down (ChangeWorld, reload, five members of event 214 again), kill the Ragebots (one by creature damage, the count advanced), the thrusters, walk to the factory door (ClientEntityCommand), machines, defenders, Freebots, drillers, Overseerbots, the relay, walk to the teleporter, are sent up to the control room (second ChangeWorld), walk to the console, kill Axiom; event 214 ends in success; ServerPublicEventEnd, ServerExperienceGained and MatchFinished for each; five gold medals; no lockout; Leave button |
| the same file, by command | the same play after `!instance enter 1627` |
| the same file, level gate | a level 26 character queueing for map 75 gets the finder's Level result and is not queued |
| `e2e/portal_25_30_session_test.exs` | the door in Galeras: a level 27 character clicks it (ClientEntityInteract) and arrives in world 1627 with no game mode dialog (portal type 1); a level 25 character gets the wrong-level error (0x85) and no ChangeWorld |
| `e2e/shiphand_session_test.exs` (earlier) | one client: the vehicle choice takes the client down to the asteroid, packets checked by the oracle |
| `shiphand/rage_logic_test.exs` | the whole mission in a zone (ScriptCase): both teleports, all phases, gold, the match finish, every packet accepted by the oracle |
| `encounter_sim/` | none: Axiom's kit is not simulated ("not simulated yet", fidelity level 2) |

Not covered:

* The kills are creature damage; the counts (49 Ragebots, six machines, 20 defenders, three thrusters, the relay) are advanced through
  the GM interface, as in the zone test. Axiom is killed, not fought; the Ragebots' and Axiom's abilities are not cast against clients.
* The timer (4704, 25 minutes) is satisfied by a run of about 30 s, against a retail 25 to 35 minutes.
* The veteran mode (map 82, level 50) and wipes, deaths and resurrection.
* Loot, credits and the gear reward: asserted since 2026-11-10 for Axiom and the event's reward in the by-command run (above); the
  run now raises the five's health again after each move into the same instance (the move gives them their normal health back, and a
  member the Ragebots killed left objective 786 unfinished now and then).
* A member who is loading (a ChangeWorld into the same instance) when the event ends misses the end packet and the payment, as in Evil from
  the Ether; the run waits for all five to be members again before it advances the last objectives.

Data points to check (not changed here):

* `instances/rage-logic.json` gives `portal_level_range` [27, 50] with the basis "guess" (the finder's game type). The client's own
  InstancePortal row 24 says 26 to 32. `ObjectiveRules.entry_level/1` reads the first number, so quests see 27 where the portal admits
  26. The portal test above exercises the real row (a 25 is refused, a 27 admitted).
* The creature 32247 "Transport to Nexus" shares InstancePortal 24 and is not spawned in the instance data; the instance has no exit portal.

## The Siege of Tempest Refuge

Entry: the "Simulation Entrance" (creature 51593, InstancePortal 89, level 30, type 0: the game mode dialog) at 2700.9, -1226.0, 928.5 in
Galeras, under Calmwater Lake; or the group finder, map 52 (match type 2 adventure, game type 45 "Adventures - 30+", team size 5).
Arrival is at Kit Brinny's place (WorldLocation2 49783). The two Exit Simulation portals (36869) are at the start and by the generator.

The first player's faction decides the side: Exile defend against the Dominion (event 173), Dominion defend against the Exile (event 174).

Encounters and objectives (script `scripts/siege_of_tempest_refuge.ex` and its helpers, data `instances/siege-of-tempest-refuge.json`
section `adventure`):

* **Position Your Troops (204).** Five Grunts, three flags, six turrets and the generator are spawned. Activating a Grunt and then a flag
  sends the Grunt to that lane; five deployed starts round one.
* **Five rounds** of ten possible divisions per side (five drawn at random; the Dominion's attack on Exile defenders uses events 57 to 66,
  the Exile's attack on Dominion defenders 67 to 76). Each division is a public event of four waves (rocket, artillery barrage window,
  rifle, land mine window; 30 s windows) and a boss that walks down the middle lane. The data has 26 encounters, 13 per side (the A-team
  division has four lieutenants at once; when one falls the others rage).
* **The regroup (78) between rounds.** The dead are replaced by Grunts; activating a Grunt (or casting a training spell on it) levels it up
  (Grunt, three level-2 classes, six level-3 classes); five ready and the next round begins.
* **The defence.** Troopers and turrets shoot the attackers in reach and are shot back; Assault Tanks shell the generator, Saboteurs plant
  bombs (a player defuses them; one that goes off costs 6 percent), a Bunker Buster that arrives destroys the generator. The generator's
  integrity is the medal: gold above 90 percent (95 on veteran), silver while the generator stands (above 1 percent), bronze for finishing. A fallen first generator opens the
  bridge event (83) to Skywatch, where the interrupted division begins again; a second fall loses the adventure. Morale drains with time
  and deaths (Weary at 60, Haggard at 30, Exhausted at 0).
* **The finale.** Fall back to the generator (1703 or 1704, 20 s), hold out against the airstrike (2204 or 2205, 25 s), then the
  debriefing (event 90 or 91): the scout (Kit Brinny or Lieutenant Feraakh), the commander, and a 34 s listening window.

Completion: the debriefing's end completes the main event; `finished_main/3` emits `instance_completed` per player and returns
`{:match, :finish, ...}`. Every member is told and paid; five medals; no lockout (reference: adventures had none).

Rewards: experience through the public event, the medal, loot from the group-tier bosses (the earlier single-client test sees it on the floor).

Status: **a five-character run from the finder (and from the door) through all five rounds, the regroups, the finale and the debriefing
to the win exists and passes, for both factions.**

| Test | What it covers |
|---|---|
| `e2e/siege_group_session_test.exs`, by the finder (Exile) | five level 30 Exile clients queue for map 52 (type 2), are matched into world 1233; event 173 and 204 begin; each client activates a Grunt and a flag (ClientActivateUnit): five deployed; divisions 57 to 61 are played step by step (waves killed, windows advanced, the first boss pulled and killed by a client with the GM damage command), a regroup answered by five client activations after each round; the finale and the debriefing are advanced; event 173 ends in success; ServerPublicEventEnd, ServerExperienceGained, MatchFinished for each; five gold medals; no lockout; Leave button |
| the same file, by command | the same win after `!instance enter 1233` |
| the same file, Dominion | five level 30 Dominion clients through the finder: event 174, divisions 67 to 71, the Dominion's Grunts and flags, the debriefing with Lieutenant Feraakh's objectives; the same checks |
| the same file, level gate | a level 29 character queueing for map 52 gets the finder's Level result and is not queued |
| `e2e/portal_25_30_session_test.exs` | the Simulation Entrance in Galeras: a level 30 character clicks it, gets the game mode dialog, answers with ClientSetInstanceSettings and arrives in world 1233; a level 29 character is refused with the wrong-level error |
| `e2e/siege_session_test.exs` (earlier) | one client: the first division's four waves and the Warbot through the spell pipeline, loot, no lockout |
| `script/siege_test.exs`, `script/siege_zone_test.exs` | the data, every boss's rotation through the spell pipeline (oracle-checked), the opening, the troopers, a round, the A-team, the regroup, the defence (tank, bomb, Bunker Buster), the bridge to Skywatch, morale, the finale and debriefing, the medals by the rules (gold, silver), the loss, the Dominion's siege |
| `encounter_sim/` | none: the 26 bosses are "not simulated yet" (fidelity level 2) |

Not covered:

* The waves and bosses are killed by creature damage (one boss by the GM damage command on the selected unit); no boss fight is fought by
  the clients, so no kill time exists. The five rounds are fixed (57 to 61, 67 to 71); the other five divisions per side and the second
  variant of each (at Skywatch) are zone tests or not exercised.
* The timed objectives (the barrage, the mines, fall back, hold out, the listening window) are advanced through the GM interface instead of
  waited out; the defence mechanics (tanks, bombs, Bunker Busters, the bridge, the loss, veteran mode) are zone tests only.
* Troopers are activated with ClientActivateUnit (the plain message); whether the retail client sends that or ClientActivateUnitCast for them
  is not known. The server reaches the script from both (`Instance.activate_unit/5`, kinds `:plain` and `:activate`); only the plain one is run.
* Loot, credits and the gear are not asserted over the wire; the veteran map 53 (level 50) is not run.
* Run length: about 30 s of wall time per run against a retail 35 to 45 minutes.

## Fixes

None. Both runs passed on first writing against the existing scripts: the scripts already return `{:match, :finish, ...}` on completion
(Rage Logic from the shiphand engine, `shiphand.ex` line 417; the Siege from `finished_main/3`), the finder levels and the portal levels are
enforced, and the Dominion side works. The test support grew two things: `GroupRun.player/6` takes `at: {world, zone, position}` to start
a character elsewhere, and Dominion characters are created with race 1 (Cassian), which the old `race: 3` did not allow for faction 166
(`{:error, :invalid_faction}`).

## The report for "Evacuate Tempest Refuge" (bez-sm6l)

Not the same content. Quest 5207 "Evacuate Tempest Refuge" is an open-world quest in Galeras (zone Kriton's Command Post, 1000), whose
objective 7562 wants the player to `/shout` at a Tempest Refuge Citizen (creature 20404) five times. It has nothing to do with the
Siege of Tempest Refuge adventure (world 1233) apart from the place name. The tracker's comment says it was fixed and awaits the owner's
in-client retest; the fix is commit 9c6116701 ("quests: an emote at a unit credits the emote objectives that name it") with
`test/quest/emote_objective_test.exs` (the test for quest 5207 and objective 7562 is in it and runs in the `test/quest` pass below).

## Owner decisions

1. **Rage Logic's level.** The data disagrees: the instance document says 27 (a guess from the finder), the client's InstancePortal 24 says
   26. Options: (a) leave it, the portal admits 26 and the finder 27 as in the client's tables (retail behaviour, quests see 27);
   (b) change the document's `portal_level_range` to [26, 32] with basis "derived: InstancePortal 24"; (c) make quests and the document read
   the portal row. Recommendation: (b).
2. **A member who is loading when the event ends** (Rage Logic's second teleport, Evil from the Ether's two): the member misses the end
   packet and the experience. Options: (a) leave it, as now; (b) pay every player who was a member of the event at any time; (c) hold the
   event's end until every member that is inside the instance has finished loading (bounded wait). Recommendation: (c).
3. **No exit portal in the shiphands** (Rage Logic, Infestation, Fragment Zero, Outpost M-13): a group that came by the door has only
   `/c instance leave` (permission `instances.enter`) or the finder's Leave button. Options: (a) leave it;
   (b) spawn the "Transport to Nexus" creature (32247, InstancePortal 24) on the Positron's bridge and its siblings in the other shiphands
   (derived from the creature name, no spawn evidence); (c) teleport the group out a minute after the event ends. Recommendation: (b), flagged
   as a guess.
4. **Encounter simulation.** There is no strategy for Axiom or any of the Siege's 26 bosses. Options: (a) leave "not simulated yet";
   (b) build Axiom first (one boss, a real kit); (c) build the Siege's two Warbots and the A-team (the rounds' hardest bosses).

## What to do next

1. The next chunk: Skullcano (finder 35, portal 32 to 36) and Space Madness (finder 31, portal 28+).
2. Encounter simulator strategies for Axiom and the Siege's bosses.
3. Play the Siege's other five divisions and the Skywatch variants from clients; wait out the timed objectives in one drill.

## Test results of this chunk

Run from `apps/bezgelor_world` with `MIX_ENV=test`, output to a file:

* The new files (`rage_logic_group_session`, `siege_group_session`, `portal_25_30_session`), the earlier instance session tests
  (`stormtalons_lair_session`, `infestation_session`, `kel_voreth_group_session`, `kel_voreth_session`, `wotw_group_session`,
  `wotw_session`, `evil_from_the_ether_group_session`, `instance_session`, `matching_session`, `siege_session`, `shiphand_session`),
  `script/siege_test.exs`, `script/siege_zone_test.exs`, `test/shiphand`, `test/matching` and `test/instances` together:
  303 tests, 0 failures (595 s).
* The whole `test/quest` directory: 5 properties, 550 tests, 0 failures (316 s). The known flakes did not fail in this run.
* Alone: `rage_logic_group_session` 3 tests (59 s), `siege_group_session` 4 tests, `portal_25_30_session` 4 tests; 0 failures each.

Teardown of the over-the-wire runs logs ownership errors from the friends service and the connection's position save after the test's
database owner has exited; they are noise from the sandbox and do not fail a test (the earlier session tests do the same).
