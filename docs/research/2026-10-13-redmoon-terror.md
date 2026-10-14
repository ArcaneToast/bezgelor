# Redmoon Terror to Level 2 (2026-10-13)

Wave E's second 20-player raid of the day (master plan section 11): the Redmoon Terror (world 3032,
Reloaded-era, the final raid) **playable** (Level 1) throughout and **faithful** (Level 2) for four of
its seven bosses (Mordechai Redmoon also **tuned**, Level 3, by the encounter simulator), with the other three at Level 1 plus their headline mechanics. The research behind
every number is `docs/raids/redmoon-terror.md` (labels derived / reference / guess); its "Build status"
section lists what was built from it. Every value chosen here is in `docs/design/designed-values.md`
("Redmoon Terror (raid, Levels 1-2)").

The template is the Genetic Archives and the Datascape (`docs/research/2026-10-12-genetic-archives.md`,
`docs/research/2026-10-13-datascape.md`): the same weekly raid lockout, event flow, `units` binding and
`defeated_by`, the same `script.module` / `tuning` / `hazard` / `while_casting` engine, challenges
held by the map script, `instance.completed`. Redmoon adds a hub-and-spoke ship (a console and return
panels), a Starmap that a player starts, and eight bosses' worth of bespoke modules.

## Is the raid in our client build?

Yes, and almost all of it. The client tables hold World 3032 `Map\RedMoonTerror` (type 9, a raid) and 3519
`Map\MordechaiReturns` (Palaver Point), PublicEvent 705 with 57 objectives, InstancePortal 267/268, every
creature (bosses, 15 minibosses, 22 trash, props, the console and panels), about 700 `[RMT]` Spell4 rows
with their telegraphs and effects, and the WorldLocation2 anchors of every room (including the
destinations of the progression teleporters, Spell4 87891-87896, and of the developers' "PTR ONLY"
console, 84240-84289). Parts that are **not** in the client data and are therefore ours:

* loot tables (Cursed Coins and The Bloodied reputation are known from patch notes, not their rates);
* any retail health, kill time or enrage (the archived Jabbithole index holds no page for the raid's
  creatures: its NPC listing of 74,644 URLs has the Skullcano Laveka and Mordechai, not the raid's);
* the boss-to-spell assignment (Creature2 links to no spell: a kit is the Spell4 rows whose developer
  text names it) and every cadence the addons do not publish;
* Star-Eater's arena (no objective anchor) and the places of trash;
* the two realms' rules (a ChangePhase effect), the hard mode "Shade of Laveka" (objective 5268) and the
  planned third phase.

## Ground truth used

* **Client tables** (`derived`), as above. Health is the corrected creature formula (main, #229/#230) at
  level 50; there is no retail value to apply.
* **Fact store** (`tools/ground_truth/query.py guide Redmoon`): the archived wiki article (Redmoon Terror
  is a stub: seven encounters in the order of the table, level 50, 20 players, end boss Laveka) and the
  2016-17 patch notes (08/31 and 09/14/2016, 11/16/2016, 03/08/2017). Added in this change; the pages are
  cached outside the repository.
* **RaidCore** (`Encounters/RMT`, commit 48173d4, read in full for this build): the airlock phases and
  anchor positions, the timers of every boss (Mordechai 11/22, 19/44, 22/27 s; Star-Eater 10/30, 40, 80/85 s,
  Supernova wipe 25 s, midphases 85/65/35/5; Robomination 7.5/17.5, 18.5/42.5, 15.6/31.75, arms 45 s,
  midphases 75/50; Starmap asteroids 26 s, World Ender 52 s then 78 s, midphases 75/45/12; Laveka adds
  35/75/90 s, Soul Eaters 76/61 s, midphases 75/50/25; Engineers 11/18, 12/22 s), the Shredder's legs
  (START and END of the bridge, add waves at 11/45/66 %, the saws' lanes), the compactor grid, the room
  centres. Quoted lines of the NPCs (Mordechai's airlock, Star-Eater's orbs and Supernova) are RaidCore's locale
  strings. LUI-BossMods was not re-read.
* Not found: any capture of the raid (places of trash and the Star-Eater arena are guesses), any retail
  kill time (no simulation was run for this raid), the maze and orb rules.

## Level reached

| Part | Level | What stops it there |
|---|---|---|
| Entry (console 75506 on Palaver Point, `!instance enter 3032`), start on the deck (52907), exit ship 75507, weekly raid lockout (bosses, minibosses), event 705, the console and return panels, challenges | 1 | The start, the deck's console and the destinations of the PTR-only teleports (Shredder, Crew Quarters, Medbay, Laveka) are guesses (#330) |
| Trash (22 kits, 15 packs) | 1 | No capture of the raid: places are guesses; the assignment of kits to creatures is by role name; no pack behaviours |
| Minibosses (15) | 1 | Kits and timers as data; their bespoke mechanics are not built |
| Swabbie Ski'Li | 2 | The Shredder's pull to the fan, Oozing Bile stacks, the champion's interrupts as a mechanic, the real saws (units in the lanes) |
| Robomination | 2 | The maze is designed from three facts (Scanning Eye, crushing compactors, "sinks into the trash"); its real rows and columns are not built |
| Redmoon Engineers | 1+ | Platforms, cores, Engine Heat, Rev Up, Rocket Jump and the Supercharger are built; Electroshock's platform swap, the fire orb, Ion Clash, Insulation are not |
| Mordechai Redmoon | 3 | The four airlocks with anchors, junk, the clock; simulated with a 20-bot raid (below); Decompression's pull, the orb link/fixation/nullify, Shocking Attraction are not built; no video to check the timings against |
| Star-Eater the Voracious | 2 | Orbs and the Supernova behind the Astral Shield; the shield rule (shards) is a guess; Tether Bombs, jetpacks, Oxygen are not built |
| Navigation Core (the Starmap) | 1+ | Asteroids, World Enders, Deep Impact, the sun killing planets are built; orbits, resurrections, wormholes, black holes, Solar Winds stacks are not |
| Laveka | 1+ | Barriers with 25 Apparitions and the first adds; the two realms, Echoes of the Afterlife, Soul Eater's orbits, the Shade are not built |

Mordechai is Level 3 on the encounter simulator's terms (a bot raid, no video); the other six bosses were not simulated (#331).

## What was built

### The raid (`BezgelorWorld.Scripts.RedmoonTerror`, map 3032)

* Public event 705 "Redmoon Terror" for every player of the instance. The sequence is Lockjaw, Swabbie, the
  Robomination, the Engineers, Mordechai, the seven turrets, Star-Eater, the Starmap, Laveka; every
  miniboss, progress step (a 5 m trigger volume: find a way in, investigate the Shredder, break back in)
  and challenge is a bonus objective (`public_event_dungeons.json`). Laveka's objective carries the
  completes-the-event flag; the event definition lists it under `no_complete` so the map script ends the
  event itself, after the challenges are paid.
* **The Brig**: Chief Warden Lockjaw (his own spell "Shielded" says it) cannot be hurt until ten creatures of
  the Brig are dead ("Fight your way through the Brig", 10 kills).
* **Getting around**: a Teleportation Console (75655, "Progression Initializer") at the start and in the hub
  sends whoever activates it to the next destination he has unlocked; a Teleport Panel (75656, "Return
  to Hub") at each destination brings him back. Destinations open with the boss before them.
* **The Starmap**: the Navigation Core (a holo panel, 73622) starts the simulation when a player activates
  it: Alpha Cassus and the three planets appear.
* Challenges: Immortal (5280-5286); held (the arms 5349, Engine Heat 5350, four minutes 5351, Supernova
  5352, impacts 5353) and earned (20 Risen 5348, 25 Apparitions 5354) ones. The bosses' scripts fail or
  earn them by signal. The objective ids are in the data (`objectives` of each boss, #242).
* The end: Laveka's death completes the event, opens a Getaway Ship by her room and emits
  `instance.completed` per player. A saved instance reopens its bosses' objectives in the event's order.

### The bosses (encounter modules, `script.module` in the JSON)

| Boss | Module | Mechanics built |
|---|---|---|
| Swabbie Ski'Li | `RedmoonTerror.Swabbie` | the walk along the bridge, in legs of 150 s; add waves at 11/45/66 % of a leg; the Shredder at the end of a leg: two saws, the raid in the safe lane or dead; Scrubber Bubbles launching the Risen around their target |
| Robomination | `RedmoonTerror.Robomination` | Crush from compactor units on players, the laser, the belch, Cannon and Flailing Arms every 45 s; the maze at 75 and 50 % (Scanning Eye, crushes, invulnerable boss) |
| Engineers | `RedmoonTerror.Engineers` (both) | four cores at 30 %, Engine Heat from the cores' health, Rev Up, Rocket Jump platform moves, the Supercharger when one dies |
| Mordechai | `RedmoonTerror.Mordechai` | the four airlocks at 85/60/35/10 % (anchors, junk, the void takes whoever no anchor holds), the orb discharge, Shatter Shock, Vicious Barrage |
| Star-Eater | `RedmoonTerror.StarEater` | Chaos Orbs at 85 % and every 80-85 s (k orbs the k-th time), the Supernova at 65/35/5 % (Astral Shield and shards, the interrupt window, the 25 s wipe) |
| Starmap | `RedmoonTerror.Starmap` | asteroids every 26 s and World Enders from 52 s flying at the sun, Deep Impact, Catastrophic Solar Event taking a planet |
| Laveka | `RedmoonTerror.Laveka` | barriers at 75/50/25 % with 25 Apparitions each, the adds, Soul Eater, Expulsion, Essence Void |

### Data and tooling

* `tools/research/redmoon_terror.py` writes the encounter blocks, units, trash kits, packs, entrances,
  teleports and event 705; every record carries `provenance` and `basis`. Health is read, never written.
* The fact store gained `redmoon-terror`, `patch-2016-08-31/09-14/11-16` and `patch-2017-03-08` pages
  (`tools/ground_truth/pages.json`, `guide_facts.py`).

## Tuning

Health is the client-table formula times 0.45 (the Genetic Archives' factor for a 20-bot raid); the damage
scale is 0.1; both are marked "to tune". **One boss was simulated**, Mordechai Redmoon, with twenty bots (2
tanks, 5 healers, 13 damage dealers, level 50, dungeon gear; strategy: at an airlock every bot stands at an
anchor): at 33,750,000 (formula x 0.45) the raid did about 22,800 damage a second and had taken him to 65 %
after 9 minutes (a kill would take about 25); at **4,500,000** it killed him in 4:58 with no death and no wipe,
all four airlocks survived (`docs/community/test-reports/redmoon-terror-sim-2026-10-14.md`). That health is what
the bot raid needs for a five-minute kill, not a retail number. The same run says the formula x 0.45 leaves
**every other boss several times too strong for a bot raid** (Genetic Archives' bosses are 4 to 11 million); the
other six keep it until they are simulated (#331).

## Tests

* `apps/bezgelor_world/test/bezgelor_world/script/redmoon_terror_test.exs` (30): the data (every script
  labelled and bound, spells and creatures exist, Level 1 facts, event 705, tuning), the pure rules, and zone
  tests in a real raid instance with the client oracle on every packet: the spawns, the Brig seal, the
  console, the challenges, each boss's mechanics (Swabbie's legs/lanes/bubbles, the maze, cores and heat, the
  airlock, orbs and Supernova, asteroids, barriers) and the end.
* `apps/bezgelor_world/test/encounter_sim/redmoon_terror_sim_test.exs` (on demand, `--include encounter_sim`): the 20-bot
  raid against Mordechai, real time, report in `docs/community/test-reports/`.
* `apps/bezgelor_world/test/e2e/redmoon_terror_session_test.exs`: six headless clients form a group,
  convert it to a raid, enter world 3032, break out of the Brig (ten kills, Lockjaw), pull Swabbie Ski'Li
  and take him through a wave, the saws and the kill; objectives 4591, 4590, 4558 and Immortal succeed
  and every member's weekly lockout holds "swabbie_skili" and "chief_warden_lockjaw". Packets checked by
  the oracle, sampled.

## Admin and observability

* `/admin/scripts` shows the map script and every encounter's state per instance (the legs, the airlock,
  the Supernova, the flights, the barrier, the heat); Trigger hook drives any of them.
  `/admin/instances` lists raid instances and lockouts.
* GM: `!instance enter 3032`, `!script damage <percent>` on the selected unit.
* Logs `[Raid]` (map script), `[Script]` (bosses).
* Events (`Bezgelor.Events.emit/2`): `encounter.engaged / phase / enrage / reset / defeated` (the runner),
  `encounter.mechanic` (brig, console, shredder, saw, scrubber_bubbles, maze, meltdown, rocket_jump,
  supercharger, airlock, supernova, astral_shield, chaos_orbs, chaos_nova, flight, impact, solar_event,
  barrier, challenge N), `instance.completed`.

## Open questions (need the client or footage)

1. The start on the deck (52907), the console's place and the arrival points of the PTR-only teleports.
2. The Shredder's saw lanes (-42..-28, -28..-14, -14..0) and the 150 s legs (the speed is ours).
3. Is Star-Eater at (-4, 351, 493)? Do the Astral Shards break the shield, or something else?
4. Does the maze exist as a maze (rows and columns of the compactor grid, Spell4 84169-84285) or as a
   single Scanning Eye fight? Which of the 56 compactor spells is which?
5. What closes Mordechai's airlock (a timer, the anchors' health, a datachron)?
6. How many orbs does Star-Eater bring each time, and what do the Chaos Tethers do?
7. Did a third phase (a hard mode) ever ship (objective 5268 "Spirit Form" exists in the tables)?

## Client test checklist

Tester: Exile Warrior; GM commands on; solo (the bosses are tuned for twenty: use `!script damage` to
move along). The checklist is the client-test issue.

- [ ] 1. `!character level 50`, `!instance enter 3032`, accept the veteran dialog: the tracker shows "Redmoon Terror". **Do you stand on a floor?** The start is WorldLocation2 52907 (52, 732, -299), the destination of "Back to the Deck".
- [ ] 2. A **Teleportation Console** and a **Getaway Ship** stand beside you. Activate the console: you arrive in the hub (-36, 626, -269) and the next use sends you on; a Teleport Panel there brings you back.
- [ ] 3. **The Brig** (`!tele coordinates 17 640 -390 3032`): packs of Wardens and Brawlers; kill ten (`!script damage 100` on each); **Chief Warden Lockjaw** at (-36, 624, -580) cannot be hurt until then; kill him: the console now offers the Shredder.
- [ ] 4. **Swabbie Ski'Li** (`!tele coordinates -20 598 -815 3032`): he walks south along the bridge; `!script damage 12`: a wave of Risen; at the end of the leg the saws (a chat line names the safe lane: west, middle or east). **Are the lanes where the bridge's rails are?** Kill him: Immortal succeeds if nobody died.
- [ ] 5. **Robomination** (console to the Bowels): `!script damage 26`: he sinks, a Scanning Eye stands at the grid's north edge, compactors crush where you stand; kill the Eye. Arms come every 45 s.
- [ ] 6. **Engineers** (Engineering): two bosses on platforms and four cores at 30 % (`/admin/scripts`: `heat`). They jump platform every 40 s.
- [ ] 7. **Mordechai**: `!script damage 16`: the airlock (four anchors on the deck); stand within 4 m of one when it closes, or die. His yell is RaidCore's.
- [ ] 8. **Star-Eater** (the Bridge): `!script damage 16`: orbs; `!script damage 20`: the Supernova, four shards around him; touch each; interrupt the cast.
- [ ] 9. **Navigation Core**: activate the holo panel: Alpha Cassus and three planets; asteroids fly at the sun from the ring; kill them or lose the challenge.
- [ ] 10. **Laveka** (Laveka's Lair): `!script damage 26`: a barrier and 25 Apparitions; kill them all. Kill her: the event completes and a Getaway Ship stands by her room.
- [ ] 11. `/raidinfo`: the kills are saved until Wednesday.
- [ ] 12. Portal: `/admin/scripts`, world 3032: the map script and the bosses' states.

## Issues

Filed (`enhancement`): #328 minibosses and trash to Level 2; #329 unbuilt boss mechanics; #330 places from the
map or a capture; #331 Level 3 (simulator strategy and tuning); #332 loot, the Triploon vendor and the intro
quests. Client test: #333. Related: #171 and #212 (simulator follow-ups), #242 (objective ids in data: kept in
the data here), #229 and #230 (the creature health formula the tuning starts from).
