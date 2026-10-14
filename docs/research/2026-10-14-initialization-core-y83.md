# Initialization Core Y-83 to Level 2 (2026-10-14)

Wave E's third 20-player raid (master plan section 11): the Initialization Core Y-83 (world 3040, Invasion: Nexus,
2015) **playable** (Level 1) throughout and **faithful** (Level 2) for its one encounter, the three Prime
Evolutionary Operants, which was also **tuned** (Level 3) by the encounter simulator. The research behind every
number is `docs/raids/initialization-core-y83.md` (labels derived / reference / guess); its "Build status" section
lists what was built from it. Every value chosen here is in `docs/design/designed-values.md` ("Initialization Core
Y-83 (raid, Levels 1-3)").

The template is the Redmoon Terror (`docs/research/2026-10-13-redmoon-terror.md`), the Genetic Archives and the
Datascape: the same weekly raid lockout, event flow, `script.module` / `tuning` encounter blocks, `units`, the
map script that holds the challenges, `instance.completed`, and the encounter simulator with a strategy of its own.
This raid is the smallest of them: one map script, one boss module, one controller module.

## Is the raid in our client build?

Yes, all of it. The client tables hold World 3040 `Map\AugmentorsRaid` (type 9, a raid), PublicEvent 595 with its
objectives (2681-2684, 4633, 4636, 4637), InstancePortal 202/203, Creature2 70314 (the Defile's teleporter), 70392
(the exit panel), the Operants, the God unit, the links, the panels, the door and the trash, about 360 `[IC]`
Spell4 rows with their telegraphs and effects (every effect of Compromised Circuitry, Nanostrain Infusion,
Strain Incubation, Radiation Bath, Transmission and Fallout is readable) and eight WorldLocation2 anchors. What is
**not** in the client data and therefore ours:

* loot tables (decor, gear and runes are known from patch notes, not their rates), and the optional prologue quests;
* any retail kill time or enrage (nothing we can read gives one);
* the places of the trash, the Control Panels and the links, and the Defile portal's exact position
  (Creature2 70314 stands in the NexusForever capture our creature spawns come from);
* the shape of the fight between the 60 % and 20 % switches (per-Operant or shared health, what moves the compromise),
  what a corrupted Prime Purifier does, and the hard mode's beam (the Disintegrate / Degeneration interplay).

## Ground truth used

* **Client tables** (`derived`), as above. Health is the retail value: the archived Jabbithole page of the Operant
  gives 14,963,560 to 23,941,696 at level 50 (the lower is the formula, the upper the hard mode's +60 %), which the
  patch notes confirm ("each Operant ~24m health in hard mode").
* **Fact store** (`tools/ground_truth/query.py guide "Y-83"`, `... creature 50472`): the archived wiki article (a stub:
  20-man raid in the Defile, level 50, one boss) and the 2015-2016 patch notes (05/05, 06/02, 06/23, 10/21/2015, 11/09/2016),
  added in this change; the pages are cached outside the repository. The Jabbithole pages of the Operants,
  the Sternum Buster, the Freebot and the Drillbot list their abilities, which assign the kit to the unit.
* **RaidCore** (`Encounters/Y83/PrimeEvolutionaryOperant.lua`, commit 48173d4, read in full for this build): the three
  Operants' header ("at any moment, one of them is compromised ... switch boss occur at 60% and 20% of health"),
  the Radiation Bath timers (27 s, then 26 s, 40 s after a Transmission), the datachron lines, the 15-stack threshold of
  Nanostrain Infusion, the regroup points of Strain Incubation. LUI-BossMods supplied the Operants' positions
  (the earlier research pass). Quoted lines are RaidCore's locale strings.
* **Not found**: any capture of the raid (the places of trash are guesses), any retail kill time or enrage, the
  unit-by-unit health rule behind "60 % and 20 %", the retail Fallout rotation speed. Dulfy's and the wiki's pages
  have no guide for this raid (the archive's Dulfy coverage ends in 2014).

## Level reached

| Part | Level | What stops it there |
|---|---|---|
| Entry (the Defile's teleporter 70314, `!instance enter 3040`), start in the External Access Chamber (45914), exit panel 70392, weekly raid lockout, event 595, trash (Freebots, Drillbots, Infested Corpses), six Control Panels and the Quarantine Door | 1 | The places of trash, panels and the exit are guesses; no loot tables (#349) |
| Prime Evolutionary Operants | 3 | A 20-bot raid kills them in the time in the Tuning section; the shape of the fight between the switches is ours; the hard mode's beam (Disintegrate, Degeneration) and the Disguise are not built; no video to check the timings against |

## What was built

### The raid (`BezgelorWorld.Scripts.InitializationCoreY83`, map 3040)

* Public event 595 "Corrupted WiFi" for every player of the instance. The sequence is the Freebots (4633) and the
  Control Panels (2681), the Quarantine Door (2682), the Operants (2683); Immortal (2684) and Evolutionary
  Revolutions (4636) are bonus objectives held here; "Challenge 2" (4637) has no text or mechanic in the tables and
  is never advanced. The objective ids are in the data (`objectives` of the encounter, #242).
* Six Control Panels (68824) along the corridor, a player activates each once; six unlock the Quarantine Door (66047, a
  door entity) and the door opens when activated; a saved instance has the door open and its objectives done.
* The Organic Incinerator panel (65932) armed before the pull is the hard mode: Disintegration Resistant Coating
  (health x 1.6, damage x 1.2) on the Operants and Evolutionary Revolutions on the kill.
* The end: the **third** Operant's death advances 2683 (the event's kill credit counts each unit, so the map
  script counts), ends the event, opens an exit panel in the boss room and emits `instance.completed` per player.

### The Operants (`InitializationCoreY83.Operants`, `.Controller`)

| Mechanic | Source | Built as |
|---|---|---|
| Three Operants, one compromised | RaidCore header; Spell4 48735 (Disguise, damage taken x 1.25) | the controller names one (north first); it takes a quarter more damage (a second hit from the same player); the Disguise is not built |
| Switches at 60 and 20 % | RaidCore header; per-unit handling | each Operant's phases send `threshold`; the compromised one starts a Transmission, the compromise moves north, west, east; at the last 20 % the burn (x 1.5 damage) |
| Transmission, the Fallout maze | Spells 71356, 75194, 75195, 71335-71349, 75182; patch 05/05/2015 | the Operant can't be hurt for 12 s, the raid is pulled in, rings of three cones (the client's rows) turn and burn, Expulsion (r40) hits whoever is left within 40 m, Strain Incubation and Nanostrain are cleared |
| Radiation Bath | Spells 71164, 71188; RaidCore timers | "X is being irradiated!", never a tank; a bath for 10 s that hurts in the circle and clears Strain Incubation in the circle and the cones |
| Strain Injection / Incubation | Spells 48599, 71280, 49303, 77674, 48608 | the hit players burst after 40 s (20 % health, a Sternum Buster); a bath or a Transmission removes it first and the Buster comes out |
| Digitize and the links | Spell 48699; "tanks aim the beam into the links" | the beam (rect) breaks the Operant's own link (61597) and clears its Nanostrain stacks; the link returns after 20 s |
| Nanostrain Infusion | Spell 50075; RaidCore: 15 stacks | a stack every 6 s, +3 % damage a stack; 15 stacks: "A Prime Purifier has been corrupted!", a System Reboot (80412, 20 s) that wipes the raid unless the stacks are gone |
| Corruption Spike | Spell 71282 | the JSON's ability |
| Enrage | none found | System Reboot at 15 minutes (guess) |
| Sternum Buster | Spells 48832, 48691 | swells 30 s, then Gut Reaction |

### Data and tooling

* `tools/research/initialization_core_y83.py` writes the encounter block, units, trash kits, packs, entrances,
  doors and event 595; every record carries `provenance` and `basis`. Health is read, never written.
* The fact store gained `initialization-core-y83`, `patch-2015-05-05/06-02/06-23/10-21` and `patch-2016-11-09`
  (`tools/ground_truth/pages.json`, `guide_facts.py`).
* `EncounterSim` lists every unit of a council (`snap.bosses`) and takes the lowest as "the boss";
  `EncounterSim.Strategies.InitializationCoreY83` plays the fight (damage on the compromised Operant, tanks in line with their
  links, a run out of the maze along a bearing that stays in the gaps).

## Tuning

Retail health is 14,963,560 per Operant (archived Jabbithole; 23.9M in hard mode); the Genetic Archives' factor 0.45 would give
6,733,602 each. **The Operants were simulated** (a 20-bot raid: 2 tanks, 5 healers, 13 damage dealers, level 50, dungeon gear, the strategy of
`EncounterSim.Strategies.InitializationCoreY83`): the raid deals about 19,000 to 22,000 damage a second, so the formula x 0.45 would take about
15 minutes of damage alone, plus the five Transmissions (12 s each and the walk back). At **2,400,000 each** (damage scale 0.1) the bots
killed all three in **8:13 with no death and no wipe** (`docs/community/test-reports/initialization-core-y83-sim-2026-10-14.md`; an earlier
run at the same health 8:17). The first runs showed what the fight needs: with Nanostrain Infusion running on through the Transmissions the
bots were wiped by a corrupted Purifier's System Reboot (the stacks are now cleared by a Transmission, as the patch notes say, and by the start
of the burn); at 1,500,000 they lost the burn by seconds. That health is what the bot raid needs for an eight-minute kill, not a retail number.
Trash and the Sternum Buster, which nobody simulated, keep the same ratio to the formula x 0.45 (0.356). The hard enrage is a guess, 15 minutes.

## Tests

* `apps/bezgelor_world/test/bezgelor_world/script/initialization_core_y83_test.exs`: the data (every script labelled and
  bound, spells, creatures and telegraph rows exist, Level 1 facts, event 595, the objectives from the data, tuning), the
  pure rules (the maze and the bath against the client's own rows, Nanostrain's damage), and zone tests in a real raid
  instance with the client oracle on every packet: the spawns, the panels and the door, a saved instance, the pull and
  the quarter more damage, a Transmission with the maze, Expulsion and the switch, the whole lap of switches, Strain
  Incubation and the bath, the links, Nanostrain and System Reboot, the enrage, a wipe, the end and the hard mode.
* `apps/bezgelor_world/test/encounter_sim/initialization_core_y83_sim_test.exs` (on demand, `--include encounter_sim`): the 20-bot raid
  against the Operants in real time, report in `docs/community/test-reports/`.
* `apps/bezgelor_world/test/e2e/initialization_core_y83_session_test.exs`: six headless clients form a group, convert
  it to a raid, enter world 3040, kill the Freebots, use the six panels and the door, pull the Operants, take the first Transmission
  live (the maze runs its twelve seconds) and kill the three; objectives 4633, 2681, 2682, 2683 and Immortal succeed, the
  event completes and every member's weekly lockout holds "prime_evolutionary_operants". Packets checked by the
  oracle, sampled.

## Admin and observability

* `/admin/scripts` shows the map script, the controller's `fight` (compromised Operant, goal, transmissions, maze,
  incubating players, baths, reboot) and each Operant's state (stacks, compromised) per instance; Trigger hook drives any of them.
  `/admin/instances` lists raid instances and lockouts.
* GM: `!instance enter 3040`, `!script damage <percent>` on the selected unit.
* Logs `[Raid]` (map script), `[Script]` (the Operants and the controller).
* Events (`Bezgelor.Events.emit/2`): `encounter.engaged / phase / enrage / reset / defeated` (the runner),
  `encounter.mechanic` (fight, link, strain_incubation, radiation_bath, transmission, fallout, expulsion, system_reboot,
  control_panel, hard_mode, boss_down, challenge N), `instance.completed`.

## Open questions (need the client or footage)

1. Are the 60 % and 20 % thresholds per Operant (as built) or on a shared health pool? How many Transmissions did a kill take?
2. What does a corrupted Prime Purifier do, and what does "INITIATING DECONTAMINATION SEQUENCE" start (built: a System Reboot wipe)?
3. Where do the links stand and how do the tanks reach them (built: 28 m towards the middle of the room)?
4. How fast does the Fallout maze turn, and is it centred on the transmitting Operant (built: 15 degrees a second)?
5. The Defile teleporter's place, the exit panel's, and the panels' and trash packs' places.
6. The hard mode's Disintegrate beam and the interrupt that gives the raid Pain Suppressors.

## Client test checklist

Tester: Exile Warrior; GM commands on; solo (the Operants are tuned for twenty: use `!script damage` to move along).
The checklist is the client-test issue.

- [ ] 1. `!character level 50`, `!instance enter 3040`, accept the veteran dialog: the tracker shows "Corrupted WiFi". **Do you stand on a floor?** The start is WorldLocation2 45914 (1269.3, -762.7, 1372.2). An Exit Panel stands beside you.
- [ ] 2. Walk down the corridor: packs of Phagetouched Freebots and Drillbots, Infested Corpses (they burst into a Sternum Buster when you come close). Kill four Freebots: the tracker line "Kill the Phagetouched Freebots" completes.
- [ ] 3. Six **Control Panels** stand along the corridor (alternating sides): activate each once; then the **Quarantine Door** (it is closed until then) opens when you activate it.
- [ ] 4. The boss room: three **Prime Evolutionary Operants** (west, north, east) facing the middle, and the Organic Incinerator panel at the centre. Attack one: all three come.
- [ ] 5. The north Operant carries the Compromised Circuitry buff: `!script damage 40` on it (the 60 % switch): "ENGAGING TECHNOPHAGE TRASMISSION" (the datachron has that spelling). **Is the maze visible?** You are pulled to the Operant for 12 s; the first Transmission draws rings at 6-10 and 19-24 m; run out past 40 m before Expulsion.
- [ ] 6. **Radiation Bath**: a chat line "<name> is being irradiated!" 27 s after the pull; a field with a circle and three cones appears under that player 5 s later.
- [ ] 7. **Strain Injection** (a circle under a player) gives Strain Incubation: stand in a bath to clear it or a Sternum Buster comes out.
- [ ] 8. **Digitize**: a long beam at the tank; with the tank between the Operant and the grey link (a Circuit Breaker) it breaks the link.
- [ ] 9. Leave the stacks (about 90 s without breaking a link): "A Prime Purifier has been corrupted!", a System Reboot cast.
- [ ] 10. Hard mode: use the Incinerator panel before the pull: the Operants have more health.
- [ ] 11. Kill all three (`!script damage 100` on each): the event completes, an exit panel stands in the boss room; `/raidinfo` shows the lockout until Wednesday.
- [ ] 12. Portal: `/admin/scripts`, world 3040: the map script, the controller and the Operants' states.

## Issues

Filed (`enhancement`): #347 unbuilt mechanics (the hard mode's beam, the Disguise, a damage-taken stat, a drawn turning maze); #348 places and geometry from
the map or a capture; #349 loot, the Defile prologue quests and achievements; #350 Level 3 follow-ups (footage, simulator limits). Client test: #352. Related:
#171 and #212 (simulator follow-ups), #242 (objective ids in data: kept in the data here), #331 (the formula x 0.45 is too strong for a bot raid: applied here).
