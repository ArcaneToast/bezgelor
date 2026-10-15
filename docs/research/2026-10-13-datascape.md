# Datascape to Level 2 (2026-10-13)

Wave E's 20-player raid (master plan section 11): the Datascape (world 1333;
40 players at launch, 20 since patch 1.2.0 / Drop 4) **playable** (Level 1) for
the whole raid and **faithful** (Level 2) for six of its seven boss rooms. The
research behind every number is `docs/raids/datascape.md` (labels derived /
reference / guess); its "Build status" section lists what was built from it.
Every value chosen here is in `docs/design/designed-values.md` ("Datascape (raid,
Levels 1-3)").

The template is the Genetic Archives (`docs/research/2026-10-12-genetic-archives.md`):
the same weekly raid lockout, event flow, `units` binding and `defeated_by`, the
same `script.module` / `tuning` / `hazard` / `while_casting` engine, medals-less
challenges, `instance.completed`. Datascape adds a hub with teleporters, a weekly
roster of elemental pairs, rooms that are saved by the map script and two bosses
that are rooms (Limbo, the Lattice).

## Ground truth used

* **Client tables** (`derived`): Spell4 / Spell4Telegraph / Spell4Effects for every
  kit (the developer text names the encounter: "[DS] e385 - Eldan Sentinels -
  Purge", "[DS] Trash - Water Room - Yeti - Breath"); Creature2 for ids, tiers and
  the `Teleporter`, `Teleportation Console` and `Leave the Datascape` units;
  PublicEvent 157 and PublicEventObjective for the objectives (the Immortal and
  challenge ids, the meters 1465, 1557, 1572, 1619, 1817, 2609); WorldLocation2
  for anchors, including the destinations of the progression teleporters (Spell4
  75061-75090, Teleport effect), one of which (47472) is the start.
* **Fact store** (`tools/ground_truth/query.py`): archived Jabbithole health for
  the creatures (Maelstrom Authority 28,350,000, Gloomclaw 21,000,014, the
  minibosses and Avatus's 72,000,016, which the corrected creature formula (main, #229/#230) now
  matches; applied to the data by `tools/ground_truth/apply_facts.py`, kept).
* **RaidCore** (`Encounters/DS`, archived on GitHub): the timers (Disconnect 41 /
  60 / 85 s, the pillar sequences at 70 and 30 %, Gloomclaw's Rupture 35 s then 39-43,
  shield thresholds 100/85/65/45/25/16, the Lattice's 576 s, Avatus's 26 s / 37 s and
  the grids' 21 s / 112 / 81, the pairs' Avatus-incoming times), cited in each
  `basis`.
* **Origination Jabbit** guides (archived Nov 2017) and the wiki: mechanics and
  compositions, the weekly pairs.
* Not found: any capture of the raid (places of trash and rooms are guesses) and any
  retail kill time.

## Level reached

| Part | Level | What stops it there |
|---|---|---|
| Entry (access panel 59189, `!instance enter 1333`), start (47472), exit portal 65316, weekly raid lockout (bosses, minibosses, Limbo and the pairs), event 157, the Oculus, teleporters and console, challenges | 1 | The start, the Oculus arrival and the vortices' arrival are guesses; the client's menu is an action bar (#258) |
| Trash (31 kits, 13 packs) | 1 | No capture of the raid: places are guesses; no pack behaviours (#257) |
| Minibosses (13) | 1 | Kits and phases as data; their bespoke mechanics are not built (#257) |
| System Daemons | 2 | The holdout minibosses and adds of the generator room (#259) |
| Maelstrom Authority | 2, tuned (3) | Sky Hook / Grapply Hook, Ice and Lightning mechanics beyond the spells; platforms are a guess (#259, #258) |
| Limbo Infomatrix | 2 | Wormquake! eruptions, water nodes, the matrix (#259) |
| Gloomclaw | 2, tuned (3) | Manifest Corruption's eggs, Concentrated Essence pools (#259) |
| Volatility Lattice | 2 | Mark of Enmity's circle, the jump-pad lasers, line of sight to a wall (#259) |
| Elemental Pairs (3 rooms, 6 guardians) | 1+ | The nine pairings' own mechanics (#256) |
| Avatus | 2 | The maze, the color rooms as arenas, the data chunks (#259) |

Gloomclaw and the Maelstrom Authority are tuned (3) by the encounter simulator (#331); the System Daemons, the Volatility Lattice and Avatus were run and not killed by the bot raid (the Daemons took no deaths and left 93 % after ten minutes, the Lattice wipes at 41 s, Avatus at 3:36), so they are not tuned; the Limbo Infomatrix and the pairs were not simulated (#260).

## What was built

### The raid (`BezgelorWorld.Scripts.Datascape`, map 1333)

* Public event 157 "Reconstructive Memory Dive" for every player of the instance:
  the sequence is the System Daemons (385), the three pairs (395-397), the datacores
  placed (398), Avatus (399); every other boss, miniboss and challenge is a bonus
  objective (`public_event_dungeons.json`).
* The Daemons' death brings a Teleporter (65631) to their room (it leads to the
  Oculus) and a Teleportation Console (65632) to the Oculus. The console sends the
  one who activates it to the next destination of the progression teleporters
  (Spell4 75061-75090: the nine WorldLocation2, then the three vortices once a branch
  room is cleared); a Teleporter at each destination brings the player back.
* The weekly roster: a seeded permutation of Air, Fire and Logic over the vortices
  from the lockout week (`Datascape.roster/1`), so every instance of a week agrees.
  The six guardians are spawned by the script, except for pairs already defeated
  in a saved instance.
* Avatus is sealed until the third pair is dead (the datacores are retrieved with
  each pair and placed with the third: objectives 386, 2048, 2049, 398).
* Challenges are held by the script and advanced when their boss dies: Immortal
  (2579-2589, 2651, 2652), the bosses' and the pairs' own, Cool Running, Defy
  Perspective, Firewalker, Havok in Limbo (antlion kills) and The Best Defense.
* Avatus's death completes the event, spawns the exit (65316) and emits
  `instance.completed` per player.
* Limbo (when the last Keeper is dead) and the pairs (both guardians dead) are saved
  to the lockout by the script; the System Daemons by `defeated_by` (both).

### The bosses (encounter modules, `script.module` in the JSON)

| Boss | Module | Mechanics built |
|---|---|---|
| System Daemons | `Datascape.SystemDaemons` (both Daemons) | pull together; Synchronized damage under 65 m and System Restore at 5 %; Disconnect (tank to the lower generator room, add waves, return, Memory Wipe); Power Surge (interrupt window, Firewall +10 %, Overload); Black ICs raising the Firewall; the enhancement sequences at 70 and 30 % (invulnerable Daemons, 3 then 4 pillars a side, stacks, Meltdown, Laser, Upload/Download); Firewall at 100 % |
| Maelstrom Authority | `Datascape.MaelstromAuthority`, `.WeatherStation` | six platforms and Shatter with the raid moved on (Sky Hook emulated); the weather cycle (Air, Ice, Lightning, never repeating) as the JSON's phases with their kits; Typhoon at 30/60/90 %; stations casting Accelerate Weather; the seventh Shatter |
| Limbo Infomatrix | `Datascape.LimboInfomatrix`, `.IntestinalWall`, `.InfomatrixAntlion` | three Keepers, the lowest runs the room; Exhaust and Desiccate (interrupt or die); antlion waves; the worm swallowing five, the wall; Dehydration to 640; the last Keeper clears the room |
| Gloomclaw | `Datascape.Gloomclaw` | the shield thresholds as burrows with add waves; the six sections; Rupture with armor 8 and its penalty; the corruption clock; essences |
| Volatility Lattice | `Datascape.VolatilityLattice`, `.CircuitBreaker` | Exit Power; Null and Void with four breakers; Data Devourers eating cubes; Format C:\ and Obliterate with Logic Walls; Omega Laser; the 576 s enrage; escape |
| Elemental Guardians | `Datascape.ElementalGuardian` | pairing at the pull, the pairing's kit as a phase, 90 % less damage when close, Life pairs' shared pool, Avatus incoming and the wipe |
| Avatus | `Datascape.Avatus`, `.ColorRoom` | grids by main phase, Hands or Cannons, the portals at 75 and 50 % with the color-room bosses, the Final Showdown at 25 % |

Also static creature scripts: `Datascape.Teleporter`, `.EnhancementModule`.

### Data and tooling

* `tools/research/datascape.py` writes the encounter blocks, units, trash kits,
  packs, entrances, teleports and event 157; every record carries `provenance` and
  `basis`. Health is read, never written (except Avatus's by-hand review).
* Event objective ids named by the scripts are registered in
  `apps/bezgelor_data/priv/semantics/public_event_objectives.json` (#242); the
  `public_event_test` world list includes 1333.

## Tuning

Health is the retail value where the archive gave one, else the client-table
formula, times 0.45 (the Genetic Archives' factor for a 20-bot raid); the damage
scale is 0.1; both are marked "to tune". The encounter simulator (20 bots, #331,
`docs/community/test-reports/datascape-sim-2026-10-14.md`) tuned two bosses: Gloomclaw 7,000,000 (the formula x 0.45
is 9,450,006; killed in 7:53, no deaths; his burrows pace the fight) and the Maelstrom Authority 4,500,000 (12,757,500;
5:27, 6 deaths; her leash had to be 700 m for the platforms). The other bosses were run and not killed at any health:
see `docs/design/designed-values.md` "Datascape"; #260 stays the way to Level 3 for them.

## Tests

* `apps/bezgelor_world/test/bezgelor_world/script/datascape_test.exs` (29): the data
  (every script labelled and bound, spells and creatures exist, Level 1 facts, event
  157, tuning), the pure rules (roster, enrage times, pillar sets, platforms,
  sections, dehydration), and zone tests in a real raid instance with the client
  oracle on every packet: the spawns, each boss's mechanics, the pairs and the
  Avatus seal, the map script (teleporter, console, Immortal, saved instance).
* `apps/bezgelor_world/test/e2e/datascape_session_test.exs`: six headless clients
  form a group, convert it to a raid, enter world 1333, pull the System Daemons and
  take them through a Power Surge, a Disconnect, the 70 % pillars and the kill;
  objective 385 and Immortal succeed, "Avatus's Wi-Fi Password" is lost, and every
  member's weekly lockout holds "system_daemons". Packets checked by the oracle,
  sampled.

## Admin and observability

* `/admin/scripts` shows the raid's map script and every encounter's state per
  instance (the roster, the Firewall, the pillars, the platform, the weather, the
  shield, Exit Power, the portals); Trigger hook drives any of them.
  `/admin/instances` lists raid instances and lockouts.
* GM: `!instance enter 1333`, `!script damage <percent>` on the selected unit.
* Logs `[Raid]` (map script), `[Script]` (bosses).
* Events (`Bezgelor.Events.emit/2`): `encounter.engaged / phase / enrage / reset /
  defeated` (the runner), `encounter.mechanic` (Firewall, pillars, Disconnect,
  Power Surge, Shatter, weather, accelerate, desiccate, consume, burrow, rupture,
  corruption, Exit Power, null and void, data devour, format, pair, avatus incoming,
  portals, showdown, console), `instance.completed`.

## Open questions (need the client)

1. The start (47472) and the Oculus arrival (618, -205, -330): are they floors of the
   right rooms? The vortices' arrival is 35 m south of their anchors.
2. The Maelstrom's platforms (100 m along +x) and Gloomclaw's sections (105 m along z).
3. The Lattice's cubes and the Avatus color rooms as bosses around him.
4. Does the client read a full pool objective (The Best Defense 2516, Havok in Limbo
   2521) as won? Both are advanced by the script to their count.
5. Is the first Teleporter the Daemons' only way into the Oculus, or does a door
   open? No table says.

## Client test checklist

Tester: Exile Warrior; GM commands on; solo (bosses are tuned for twenty: use
`!script damage` to move along). The checklist is the client-test issue (#261).

## Issues

Filed (`enhancement`): #256 the pairs' own mechanics; #257 minibosses and trash to
Level 2; #258 geometry from the map and the action-bar menu; #259 unbuilt boss
mechanics; #260 Level 3 (simulator strategy and tuning). Client test: #261. Related:
#169 (tuning kept per encounter), #171, #212 (simulator follow-ups), #230 (retail
health against the formula: fixed on main; Avatus matches now), #209 (action bars).
