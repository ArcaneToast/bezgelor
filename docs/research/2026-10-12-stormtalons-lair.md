# Stormtalon's Lair to Level 3, and the encounter simulator (2026-10-12)

Wave E's flagship dungeon (master plan section 11): Stormtalon's Lair (world
382) **playable** (Level 1), **faithful** (Level 2) and **tuned** (Level 3),
with the tooling the other instances reuse: encounter modules on top of the
data-driven runner, per-difficulty tuning, and the **encounter simulator**.
The research behind every number is `docs/dungeons/stormtalons-lair.md`
(labels derived / reference / guess); its "Build status" section lists what was
built from it.

## Evidence

| Source | What it gave |
|---|---|
| Client tables (`stormtalons-lair.json`, research pass 2026-10-10) | Creatures, Spell4 kits with telegraphs and cast times, public event 145 and its 27 objectives (counts, failure timers, medal points), WorldLocation2 anchors, doors, portals |
| Client tables, read again | `TelegraphDamage.targetTypeFlags` (1 around the caster, 2 on the target), `phaseFlags` of telegraphs, Creature2 `factionId`, Thunder Call 39633 proxying Static Wave 39681 |
| Guides and wiki (`[SL] [BW] [AE] [ST] [DU] [RL] [WF] [JH]`, cited in the dungeon doc) | Phases, thresholds, interrupt armor, Gust count, the Channeler mechanic, medals, health values, the one-miniboss rule |
| NexusForever | Telegraph shapes (square, cone, pie; no ring or cross), map scripts per instance; no dungeon spawns or scripts exist (the dungeons were never captured) |
| The encounter simulator | Every tuning value, and four engine bugs (below) |

## What was built

### The dungeon (`BezgelorWorld.Scripts.StormtalonsLair`, map 382)

* Public event 145 starts for every player of the instance; its order (intro
  rush 539, Blade-Wind 312, Aethros 313, the arena 540, Stormtalon 314), the
  optionals active from the start, the challenges that hold unless failed and
  the medal by points (bronze 1500, silver 6000, gold 7600) are in
  `public_event_dungeons.json` (new file, loaded with the other definitions).
* One miniboss per run (Breeze-Binder or Drift-Catcher, random); its objective
  opens when Blade-Wind dies; Breeze-Binder's death opens the Data Altar.
* Doors: each boss's opens on its death; Aethros's entrance closes while he
  fights.
* Stormtalon is summoned when a player enters the arena volume (WorldLocation2
  12736, r25: `StormtalonsLair.ArenaTrigger` on the facility unit 36707) after
  Aethros is dead.
* Challenges: Deathless (842), Tornado Chasing (844), Stormchaser (2380),
  Swift Sweeper (2381 and its 15 s objective 2487), Lightning Reflexes (2382),
  the 40-minute timer bonus (3201), the base kills (5343).
* The end: objective 314, the event's success and medal, the exit portal
  (40770, InstancePortal 41) at WorldLocation2 50168, `instance.completed`
  per player.

### The bosses (encounter modules, `script.module` in the JSON)

| Boss | Module | Mechanics built |
|---|---|---|
| Blade-Wind the Invoker | `StormtalonsLair.BladeWind`, `.Channeler`, `.StaticWisp` | Lightning Strike placed on its target; Thunder Cross (interrupt armor 2 in phases 1 and 3); at 60% Static Discharge, Sonic Barrier, invulnerable; a strike within 6 m of a Channeler breaks its barrier for 8.5 s; each Channeler death adds Static Wisps (2/5/1/1) patrolling rings, a touch casts Jolt; the fourth death: phase 3, a threat reset, Electrostatic Pulse; a wipe brings the Channelers back |
| Aethros | `StormtalonsLair.Aethros`, `.Gust`, `.Twister` | Thunderbolt, Torrent; Air Shift at 75% and 25% (invulnerable, 3 Gusts); the Gusts dead: the group pushed to WorldLocation2 28443, Tempest (30 s normal / 15 s veteran) with interrupt armor 2 / 3; interrupted: Moment of Opportunity and the fight goes on; completed: the group dies; after the second Tempest, two Twisters sweep the side lanes and he teleports around |
| Stormtalon | `StormtalonsLair.Stormtalon` | Swipe and Chomp, Lightning Strike on a non-tank; Static Charge stacks, Lightning Storm at 5; Static Wave at 87% and 61% (Thunder Call proxies it; interrupt armor 2 / 4; completed: the explosion kills the group); Eye of the Storm at 50% (no swings, Lightning Rod) |
| Breeze-Binder, Drift-Catcher | the generic `Script.Encounter` | their kits on timers, interrupt armor 1, tuning |

Every placement, ability, timing and number carries its label in the JSON
(`label`, `basis`) and in the dungeon doc.

### Reusable pieces (for the next instances)

* **Encounter modules**: `use BezgelorWorld.Script.Encounter` makes every hook
  of the generic runner the module's own (overridable, `super`), and
  `Encounter.chain/3` adds to the runner's result. A JSON `script.module`
  binds the module instead of the runner, with the parsed spec as its args.
* **Tuning** per difficulty in the JSON (`health`, `damage_scale`), applied when
  the boss spawns (`set_max_health` sends BaseHealth in
  ServerEntityPropertiesUpdate, already oracle-tested; `set_damage_scale`).
* `veteran_spell4_id` on an ability, `random_other` targets, interrupt armor
  -1 (cannot be interrupted).
* Hooks: `on_spell_hit(spell4_id, hit, ctx)` and `on_interrupted(spell4_ids,
  ctx)` on creature scripts, `on_creature_spell(caster, spell4_id, hit, ctx)`
  on map scripts, and the telemetry event `[:bezgelor, :script,
  :creature_spell]` (two one-line hooks in `zone/instance.ex`).
* Events: `encounter.engaged`, `encounter.mechanic`, `instance.completed`
  (with `encounter.phase/reset/defeated/enrage` from main).
* A wipe now puts any encounter boss back as it spawned (flags, leash,
  swings, interrupt armor).

### The encounter simulator (`BezgelorWorld.EncounterSim`)

Five bot players (Warrior tank, Medic healer, Stalker, Spellslinger, Engineer)
at the instance's level, in level-appropriate quest gear, fight one encounter
in a **real zone instance**: its own spawns, map script and encounter scripts,
the spell pipeline for every ability on both sides, the creature AI, threat,
interrupt armor and Moments of Opportunity. They act through the zone's public
API only. `EncounterSim.Bot` decides (pure): step out of telegraphs, interrupt,
take the strategy's spot, heal or attack. `EncounterSim.Strategy` says where
each role stands and what it attacks; `Strategies.StormtalonsLair` adds the
Channeler posts, the Thunder Cross diagonals, the Gusts and the Lightning Rod
stack. The report (`EncounterSim.Report`, schema `bezgelor.encounter_sim.v1`):
time to kill, wipes, deaths, damage dealt and taken, healing, phases, the
mechanics' outcomes and which spells hit how many players, refused casts.

```elixir
BezgelorWorld.EncounterSim.run(world_id: 382, encounter: "aethros", attempts: 2)
```

The published run: `docs/community/test-reports/stormtalons-lair-sim-2026-10-12.md`.

### Engine fixes the simulator found

1. **Research spawns were friendly**: no captured faction, so every dungeon
   creature fell back to faction 219 and could not be attacked. They (and
   script spawns without a faction) now take their Creature2 `factionId`.
2. **Research spawns respawned** (the 300 s placeholder): instanced content
   now stays dead.
3. **A creature "kept pace" with a target running at it**, so a tank closing
   in pushed the boss across the room.
4. **Telegraphs**: creature telegraphs with `targetTypeFlags` 0x2 are placed
   on the target (Lightning Strike landed at the boss's feet before); Ring and
   Cross shapes hit (Static Wave, Lightning Rod and Thunder Cross hit nobody);
   a multiphase spell's telegraphs follow its phases.
5. An instance start racing a stopping world supervisor now retries.

## Tuning (Level 3)

The client's creature formula at level 20 Group Prime (217,381 health for any
boss; damage from CreatureLevel x difficulty) does not match the documented
bosses: at its full damage every pull wiped within 20-90 s whatever the bots
did. The simulator set:

| Value | Normal | Basis |
|---|---|---|
| Boss health | Blade-Wind 117,600, Aethros 137,300, Stormtalon 170,500, minibosses 128,375 | reference ([WF], [JH]) |
| Boss damage scale | 0.08 | designed: the simulated group clears with few deaths |
| Channeler health | 30,000 (formula 59,493) | designed: the barrier phase took 3.5 min at full health |
| Thunder Cross | every 30 s (first 15 s) | guess, simulator |
| Veteran | untuned (1M-1.1M health, scale 1) | no veteran run (the veteran group is level 50) |

Results (2 runs each, published report): every boss killed on the first
pull, no wipes, 2 deaths in all; Blade-Wind 2:16-3:18, Aethros about 2:00
(retail range); Stormtalon 0:43-0:59 and the minibosses 0:35-0:46, 2-4 times
faster than the videos because the bots have unlimited resources (#171).
Health stays at the reference values until that is modelled. Retail evidence for
timings is thin (no guide gives cooldowns; normal-mode videos show 1.5-4
minute kills); every cadence stays labelled guess.

## Tests

* `test/bezgelor_world/script/stormtalons_lair_test.exs` (9): the data and
  bindings, an instance loading (event, miniboss, doors, no Stormtalon, tuned
  health), Blade-Wind's barrier, strikes, Channelers, wisps and phase 3,
  Stormchaser, Aethros's two cycles with real Kicks against his interrupt
  armor, a completed Tempest, Stormtalon's summoning, Static Wave interrupted
  by Kicks and completed, the Eye, the end and the exit portal, challenges.
* `test/encounter_sim/encounter_sim_test.exs` (8): kits and gear, the bots'
  decisions, the report, a short real fight.
* `test/encounter_sim/stormtalons_lair_sim_test.exs` (tag `encounter_sim`, on
  demand): the published run; asserts a kill within the targets.
* `test/e2e/stormtalons_lair_session_test.exs`: five headless clients log in,
  group up, enter the group's instance, clear the dungeon (GM damage on the
  selected unit; strikes and interrupts triggered on the scripts), the event
  ends in success for all, the leader leaves by the exit portal. Packets
  checked by the oracle, sampled (first 3 per message, then 1 in 25).
* Core: ring and cross telegraphs (`apps/bezgelor_core/test/telegraph_test.exs`).
* No new packets: everything the dungeon sends was oracle-tested before
  (ServerEntityPropertiesUpdate, stand states, public events, chat).

## Admin and observability

* `/admin/scripts` shows the map script and each boss's encounter state
  (phase, stage, wave, Channelers down) per instance; Trigger hook drives any
  of them (`on_signal`, `on_timer`, `on_interrupted`). `/admin/instances`
  lists the dungeon's instances with their owner and players.
* GM: `!instance enter 382`, `!script damage <percent>` on the selected unit.
* Logs `[Dungeon]` (map script), `[Script]` (bosses), `[EncounterSim]`.
* Events: `encounter.engaged`, `encounter.mechanic` (barrier down, Channeler
  down, Air Shift, Tempest and Static Wave interrupted or completed, Eye of the
  Storm, challenges lost), `instance.completed`.

## Open questions (need the client)

1. Do target-placed telegraphs (Lightning Strike, Torrent, Lightning Rod) draw
   under the player? We attach them to the boss with the target's position.
2. Ring and cross sizes: is Thunder Cross's arm 10 m wide (our reading) or 20 m
   (NexusForever's square reading doubles widths)?
3. Is the boss's max health shown right after the tuning (BaseHealth sent
   after the entity was created)?
4. Static Wave's ring, the Eye's ring, the X: do they look like the videos?
5. Does the exit portal (entity type 14) take you out on right-click?
6. Doors: do the stone walls block and open?

## Client test checklist

Tester: Exile Warrior; GM commands on. Solo is enough (bosses scaled for five:
use `!script damage` to move along).

1. `!character level 20`, `!instance enter 382`. Expected: loading screen,
   the lair's entrance; the event tracker "The Birth of a Corrupted God" with
   "Survive the Thundercall Pell Zealots" and the timer bonus.
2. Walk north to Blade-Wind (`!tele coordinates -80 -11 123 382`). Expected:
   four Channelers around him; they can't be hurt. Attack him: red X telegraph
   (Thunder Cross) and a circle under you (Lightning Strike). Report where the
   circle is drawn (under you, or under him).
3. Select him, `!script damage 41`. Expected: he shields (can't be damaged).
   Stand next to a Channeler until a Lightning Strike lands on you there: the
   Channeler becomes attackable for 8 s. Kill all four (`!script damage 100`
   on each while attackable): rings of Static Wisps appear; touching one
   stuns you. Then he can be killed; the door east opens; a miniboss objective
   appears.
4. Aethros (`!tele coordinates -60 -48 220 382`): `!script damage 26`:
   "Aethros starts to dissipate!", three Gusts. Kill them: you are pulled to
   the west entrance, he casts Tempest (30 s bar, 2 interrupt armor pips).
   Interrupt it three times (Kick): purple bar, he is stunned. Let it finish
   once (another instance): everybody dies.
5. Stormtalon: kill Aethros, walk into the incubator arena
   (`!tele coordinates 75 -11 257 382`, then walk to the centre). Expected: he
   appears; `!script damage 14`: Thunder Call (knockback), then the Static
   Wave ring closing in; interrupt it (3 Kicks). `!script damage 40`: he stops
   swinging; a ring around a player (Lightning Rod).
6. Kill him: the event ends with a medal window; an exit portal appears to
   the north-east; right-click it: back to where you entered from.
7. Portal: `/admin/scripts`, world 382: the map script and the bosses' states.

## Issues

Left for later: #168 (dungeon leftovers: intro rush, Tempest bolts, veteran
mechanics and tuning, miniboss adds, placement), #169 (creature damage formula
at Group Prime), #170 (telegraph square sizes; Thunder Cross targeting), #171
(simulator follow-ups). Partly done here: #149 (telegraphs placed at the
target, for creature casts whose TelegraphDamage targets the target).
