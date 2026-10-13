# Metal Maw, Metal Maw Prime, Scorchwing and Dreamspore to Level 2 (2026-10-13)

Wave E, master plan section 11: four open-world bosses of the "[GROUP 20+]" public events built from
**playable** (Level 1: the spawn place, the summon and respawn rules, real abilities, phases, enrage, loot and
event credit) to **faithful** (Level 2: every documented mechanic, with timers from the guides). Their template is
Kraggar (`docs/research/2026-10-12-kraggar.md`): the `WorldBoss` map script for the lifecycle, the generic
encounter runner plus an encounter module for the mechanics, the public event tracker and its rewards, the
summon, arrival and countdown flow. The target is the **final live game** (the Reloaded build of 2015-09-29 and
what followed, to the 2018 shutdown); sources of an older era are labelled with it.

Labels as everywhere (docs/design/provenance.md): **derived** (the client's tables), **reference** (the public
record), **guess**, **designed** (our choice, listed in `docs/design/designed-values.md`, "World bosses: Level 2").

## Evidence

| Source | Era | What it gave |
|---|---|---|
| Client tables (`world-bosses.json`, the final build) | final | Every Spell4 row of the four kits with cast times, channels, telegraphs and coefficients; the Creature2 rows of the bosses and their adds; PublicEvent 150 / 177 / 855 / 590 and their objectives; the anchors; the Data Cache |
| Reloaded patch notes, 2015-09-29 (archived Fandom) | final | Metal Maw: "removed Afterburner", "no longer uses breath attacks", "laser field now lasts longer, casts twice in a row, and is more frequent", "leap attack now triggers an additional damage AE that can be avoided by jumping", "foot stomps now targets 5 players with a grenade that spawns an add", level 50; Dreamspore: renamed, "major update"; Scorchwing: Scorchlings five-player; "most of the large scale 20-man bosses ... can be force spawned"; "won't reappear for a day or two" |
| Patch notes 2014-09-11 (archived Fandom) | launch era | Scorchwing: health reduced, damageable "during the Molten Phase", no regeneration "during the Hatching Phase" |
| Patch notes 2015-10-21 and 2015-12-09 | final | No closed tagging, reward bags for everyone who takes part; the spawn delay is two minutes for all world bosses |
| Official post 2015-11-12 (via the Wayback Machine) | final | Balanced for 20 (1 to 2 tanks, 2 to 3 healers, the rest damage), no hard limit; back after one to two days; Progenitor Access Particles |
| Archived Jabbithole NPC pages (cache outside the repository) | mostly Drop 4 to 5 (older) | Scorchwing: abilities Wind Buffet, Wind Buffet (Flames), Peck, Tear, Flame and Ash, Flame Paths, Flame Arcs, Fiery Crash; 12,500,000 health; the event "Scorched Wings [GROUP 20+]", 315 Guardians of the Grove reputation. Metal Maw (Deradune, level 10, 1,270,800): Caustic Belch, Thrust Blitz, Afterburner, Plasma Beam, Reckless Bombardment, Release Drones, Burning, Chomp; Metal Maw Prime (level 30, 4,158,051): Deploy Defender Drones, Chomp, Afterburner, Thrust Blitz, Plasma Beam, Tri-Plasma Beam, Point Blank Plasma Beam, Reckless Plasma Barrage; Defender Drone's Spin Slice, Destructo Drone's Air Burst, Spore Pod's Poisonous Spores |
| Dulfy, world boss attunement guide 2014-07-24 (archived) | Drop 1 | Scorchwing respawns about every 90 minutes; Metal Maw Prime has about 4.1 million health and a long respawn; Kraggar's attacks kill a level 50 quickly |
| Gaiscioch world boss thread | final | Metal Maw: kill the adds, jump before the leap lands; Metal Maw Prime: untargetable when he flies up to fire lasers; Dreamspore: avoid the carrot hallucinations; contracts and achievements |
| The ground truth fact store (`tools/ground_truth/query.py`) | | `guide Metal Maw` / `Scorchwing`: the level 50 of the Reloaded patch, Dulfy's 90 minutes and 4.1 million; nothing for these Creature2 ids (`creature 24740 / 26190 / 53918 / 30921`: no fact) |

What no source gives for any of the four: an ability cadence, a phase threshold, an enrage, a health value or a kill
time for the final game, the loot table. **No guide, post or video description states a kill time**, so the kill time
of a 20-player group is a guess everywhere (Kraggar's simulator run is the only measurement; see Tuning).

## Level 1 for each boss

| | Metal Maw | Metal Maw Prime | Scorchwing | Dreamspore |
|---|---|---|---|---|
| Event, world | 150, 22 (Western) | 177, 51 (Eastern, with Kraggar) | 855, 1061 | 590, 22 (Western, with Metal Maw) |
| Anchor (WorldLocation2) | 18104 (-5148.4, -974.6, -839.9) | 19382 (1967.8, -971.2, 363.1) | 43606 (2311.9, -840.5, -6722.5) | 23850 (-2650.9, -819.3, -4537.4) |
| Level, health | 50, 16,781,287 | 50, 16,781,287 | 50, 15,633,211 | 50, 16,781,287 |
| Summon | GM `!script signal summon metal-maw`, portal trigger, natural timer 24 to 48 h (reference), Data Cache not built (#181) | `... metal-maw-prime` | `... scorchwing` | `... dreamspore` |
| Countdown, kill objective | 326 (120 s), 327 | 2685 (120 s), 578 | 5052 (120 s), 5053 | 5022 (120 s), 2658 |
| Abilities | 10 entries (5 on timers, 5 started by another cast) | 10 entries (7 on timers, 3 started by another cast) | 5 spells and the egg cycle | 5 spells |
| Phases | one | System Upgrade at 60% and 30% (guess) | Fixated 120 s / egg 60 s (timed) | one |
| Enrage | none documented | none documented (System Upgrade stacks) | none documented | none documented |
| Loot, credit | generic Raid Prime table; the event ends in success with the tracker, history rows and reward bags for everyone who took part, a late joiner too | same | same | same |

## What Level 2 added

The shared pieces (all new for these bosses, also usable by the other nine world bosses):

* **`Scripts.BossKit`**: damage a script deals itself (`power` x assault power x the boss's damage scale after the
  player's armor: the rule Kraggar's module used, moved here) and **timed zones** that outlast a cast: a TelegraphDamage
  shape placed with `BezgelorCore.Telegraph`, a duration, a tick, a damage coefficient or an aura (refreshed at most
  once per `aura_every_ms` per player, so a DoT does not stack), optional turning. Plus `trigger/3` (an ability that
  another cast starts), `strikes/2` (a timed hit under a hazard unit) and `cleanup_first/4` (see below).
* **Boss-addressed signals.** Two world bosses share Western (Metal Maw, Dreamspore) and Eastern (Kraggar, Metal Maw
  Prime). A `WorldBoss` signal is for one boss: `data.boss` names it (`!script signal summon metal-maw-prime`), a GM's
  command carries his position and goes to the boss whose anchor is nearest, any other signal (the portal's trigger)
  to the first by slug. A wipe signals `boss_reset` with its slug.
* **The arrival countdown is found by its timer**, not by `count == 1` (Scorchwing's and Dreamspore's countdown
  objectives have a count of 0 in the table, so their tracker showed no countdown); the activation passes a maximum of 1.
* **Clean-up runs before the reset's despawn.** A wipe despawns the boss, and a despawned boss's script can no longer
  reach what it spawned (the guardians, pods, drones); the modules' clean-up actions go first.
* Public event definitions for 150, 177, 855 and 590 (`public_event_definitions.json`).
* `tools/research/wb_scripts.py` writes the four script blocks (and the definitions); the data is derived, the
  cadences are guesses, every record carries `provenance` and `basis`.

### Metal Maw (`Scripts.MetalMaw`)

The Reloaded kit. Timers (cast times are the spells'; cadences are guesses):

| Ability | First | Every | Cast | What it does |
|---|---|---|---|---|
| Thrust Blitz 40797 | 25 s | 45 s | 3.5 s | circle 12 m round him + knockback, then Shockwave 80142 (ring 10 to 40 m), no jump (#274) |
| Foot Stomp 80143 / 80144 | 15 s | 40 s | 2.0 s + 3.8 s, 2.0 s | right hand, then left; then Drone Missile 80146 on up to five players |
| Drone Missile 80146 | after the stomps | | 3.0 s | 5 m circle follows a player; 80156 hurts (2.0 x assault power, tech); a Defender Drone comes out 3 s later |
| Plasma Beam 41304 | 30 s | 55 s | 1.5 s | line 105 m; burns 12 s from the cast (Plasma Burns 40793 on those inside); a second beam 3.2 s after the first |
| Release Drones 63374 | 45 s | 75 s | 5.8 s | three drones left at 1.0 s, three right at 4.8 s; 10 s |
| Reckless Bombardment 40907 | 70 s | 100 s | 2.3 s | untargetable; 15 s of missiles (40911 / 40992: 3 m circle, 1.0 x assault power, a second apart per hand); Crash 41024 (3.0 s, 16 m circle + ring 15 to 70 m); lands 3.1 s later |

While he is in the air nothing else is cast. Chomp (63334) is his auto-attack.

### Metal Maw Prime (`Scripts.MetalMawPrime`)

| Ability | First | Every | Cast | What it does |
|---|---|---|---|---|
| Thrust Blitz 69615 | 25 s | 45 s | 3.5 s | circle 12 m + knockback |
| Point Blank Plasma Beam 66604 | 18 s | 40 s | 2.8 s | 270 degree cone 20 m + ring, knockdown; two Destructo Drones for 3 s |
| Genetic Transfiguration 82983 | 32 s | 55 s | 4.0 s | 70 m line, 2.0 x assault power tech; hit players get Deconstruction 82984 (10 s), he gets Reconstruction 82985 (15 s) |
| Tri-Plasma Beam 66458 / 66459 | 40 s | 80 s | 1.0 + 2.0 s | three parallel lines for 27 s more, 4.0 x assault power a second, a quarter turn every 10 s |
| Discombobulate 82997 | 55 s | 90 s | 4.0 s | pull of 15 to 70 m to 8 m from him at once; 6.0 x assault power tech within 15 m when the cast ends |
| Deploy Repair Drones 68529 | 45 s | 100 s | | three drones for 120 s; each repairs him 1% every 5 s |
| Reckless Plasma Barrage 66606 | 75 s | 120 s | 2.3 s | untargetable; 15 s of missiles (4 m circle, 1.0 x assault power, every 1.5 s per hand); Astro Drop 66611 (3.0 s, 16 m, 8.25 x assault power); lands 3.1 s later |
| System Upgrade 83006 | 60% and 30% | | 2.0 s | +50% tech damage, stacking |

### Scorchwing (`Scripts.Scorchwing`)

Fixated 120 s (Flame and Ash 69922 at 8 s / 18 s, Flame Paths 69980 at 14 s / 35 s, Fiery Crash 69942 at 24 s / 50 s,
Flame Arcs 69880 at 38 s / 60 s, Wind Buffet 70073 at 55 s / 100 s), then the egg for 60 s, then Fixated again. In the
egg: no casts, the guardians (Shaman 59738 and Blazer 59744; the Shaman tends her 0.5% of her health per 2 s), four
Burning Cinders (6 m, 60 s) and, 25 s in, four Flickering Flames (4 m, 30 s). The Flaming Path (20 s) and the ring of
fire of Wind Buffet (50 to 75 m, 20 s after the 20 s cast) are zones. The reading of the spell chain (Hatching ->
Fixated -> Molten -> Interrupt -> Hatching) as "Fixated, then Hatching and Molten together" is the one guess the fight
rests on; the 120 s and 60 s are the spells' own.

### Dreamspore (`Scripts.Dreamspore`)

| Ability | First | Every | Cast | What it does |
|---|---|---|---|---|
| Pollinate 80065 | 10 s | 24 s | | three 100 degree cones in turn, knockback |
| Spore Pods 63554 | 20 s | 45 s | 2.0 s | six pods fall round a player (offsets of the six circles); a killed (or 20 s old) pod releases spores: 50% poison (10 m, 4 s build, 4.5 x support power per 0.5 s for 11 s), 50% medicine (+20% dealt, -20% taken) |
| Pollen Cloud 64815 | 32 s | 40 s | 0.3 s | impact 8 m under two players; a 5 m cloud 30 s; Allergic Reaction 63816 (+10% taken, 30 s) |
| Psychotropic Spores 63652 | 40 s | 60 s | 2.0 + 3.0 s | 3 m circle on a player, 30 s of magic damage; the vegetable comes at 5 s, dashes at 6 s, Carrot Crush at 12 s |
| Net of Thorns 63705 | 28 s | 55 s | 6.5 s | twelve spokes in turn, 5 s root |

## Tuning

Damage scale **0.4** for all four, health **untouched** (the creature formula's 16,781,287; Scorchwing's 15,633,211).
Basis: Kraggar is the same creature class (Raid Prime, level 50, tier 6; Scorchwing tier 5) and the encounter
simulator tuned him to 0.4 for a group of about 20 (`docs/community/test-reports/kraggar-sim-2026-10-12.md`: 6:32 with 6
deaths for 20 bots; at 1.0 they die in under 3 minutes); the official 2015 post says the bosses are balanced for 20.
**These four have not been simulated** (#278): the number is Kraggar's, labelled guess; their adds hit at 0.4 too. The
kill time of a 20-player group is therefore unknown (Kraggar's 5 to 7 minutes at the old health is the only
reference). The simulator's world boss options name Kraggar only; extending them is #278.

## Not built, with the reason

#273 (a warning before instant creature casts: the pipeline ignores NpcExecutionDelay), #274 (the jump that avoids
the Shockwave and the Wind Buffet's push: no airborne state, no player ForcedMove), #275 (Scorchwing's Disguise, egg
unit, Scorchlings, yetis), #276 (Dreamspore's heal, per-player hallucination, Carrot Crush's shape), #277 (Metal Maw
Prime's aura, dome, Repair Drones), #278 (the simulator), #181 (the Data Cache summon and a respawn that survives a
restart, for all world bosses). The stopping rule applies: the rest of what is missing is guesswork or needs the client.

## Tests

* `test/bezgelor_world/script/metal_maw_test.exs`, `metal_maw_prime_test.exs`, `scorchwing_test.exs`,
  `dreamspore_test.exs`: the data and the registry bindings; the lifecycle (summon, arrival at the anchor at level
  50, the kill and the event); every mechanic above through a zone instance with players (the Foot Stomp chain and its
  adds, the beam and the Plasma Burns aura, the drones, the flight and the crash; the three lines, the Transfiguration
  auras, Discombobulate's pull and blast, the barrage, the Repair Drones, the phases; the Flaming Path, the ring, the
  egg with its guardians and fields, the wipe; the clouds, the pods and both kinds of spores, the hallucination); the
  addressing of signals between Western's two bosses; and one test per boss that fires its telegraphed abilities
  and has the **client oracle** check every packet that reaches the players (spell starts and goes, creature spawns).
* `test/e2e/metal_maw_prime_session_test.exs`: five headless clients of different classes log in into Whitevale, group up,
  call him (`!script signal summon metal-maw-prime`), he arrives, the group pulls him and takes him to the second phase
  (System Upgrade), a sixth client logs in mid-fight and delivers the kill; all six get the event's end packet and a
  history row, the group the loot. Packets checked by the oracle (sampled). The Kraggar e2e now names its map script
  (`WorldBoss(kraggar)`), because two share the world.

## Admin and observability

`/admin/scripts` shows each boss's map script (lifecycle phase) and encounter state: the phase, `zones` (the lines,
clouds, fields and rings with their kind, position, end), `flight`, `egg`, `pods`. Trigger hook drives
`on_timer` / `on_signal` (for example `egg_start` for Scorchwing, or `{:ability, n}`). GM: `!script signal
summon | spawn_now | despawn [boss]`, `!script damage <percent>`. Logs `[Script]`; events through `Bezgelor.Events.emit/2`:
`encounter.engaged`, `.phase`, `.defeated`, `.reset` (the runner's) and `encounter.mechanic` for each
mechanic cast (outcome `cast`: thrust_blitz, laser_field, bombardment, tri_plasma_beam, discombobulate, flame_paths, wind_buffet,
spore_pods, pollen_cloud, ...), Metal Maw's `bombardment` and Prime's `barrage` (`landed`), Scorchwing's `egg` (started / hatched)
and Dreamspore's `spores` (poison / medicine); `public_event.*` per player.

## Open questions (need the client or footage)

1. Do the telegraphs and the red zones feel right: the burning line of Plasma Beam, the three turning lines, the
   rings, the clouds? Is a 3 m or 4 m missile circle that lands at once survivable at all (#273)?
2. Metal Maw Prime and Metal Maw while they fly: is "untargetable" what the client shows (the nameplate spell hides it)?
3. Scorchwing's cycle: is it Fixated 120 s then egg 60 s? What do Burning Cinders and the Flickering Flames look like?
4. Dreamspore: do the pods fall where the six circles were drawn, and does the vegetable appear for the victim?
5. Kill time for 20: none of the four has a published or simulated figure.
6. Interrupt armor: none of the four kits has a Moment of Opportunity spell of its own (the Spell4 descriptions were
   searched for "MoO" and "Ignore CC": Kraggar has two, these four none; the client has only generic
   `[SPELL](ct) MoO - 2s ... 4s` rows, 30332 to 30337 and 69876, that name no boss), so every cast has infinite armor
   here. Whether Wind Buffet's 20 s cast or Net of Thorns' 6.5 s can be interrupted needs the client or footage.

## Client test checklist

Tester: Exile Warrior "Tester"; GM commands on. `!character level 50` first. Each boss has its own place; use `!teleport
coordinates x y z world`. Solo is enough to see the mechanics; `!script damage <percent>` moves the fight along, and the
tracker, the countdown and the kill can be seen without a group. (Group the tester with a second account to see
what 20 would see.)

**Metal Maw** (Deradune, world 22): `!teleport coordinates -5140 -975 -840 22`.
1. `!script signal summon metal-maw`: the tracker "Metal Maw [GROUP 20+]" and the two minute countdown; `!script signal spawn_now`
   skips it. He appears at the anchor, level 50, health about 16.8 million.
2. Attack him: Thrust Blitz (a red circle round him for 3.5 s, a knockback, then a ring: it hurts at 20 m), Foot
   Stomp (a circle at each side in turn, then circles that follow up to five players for 3 s; a drone appears where each lands).
3. Plasma Beam: a long red rectangle toward a player, then a burning line for 12 s (Plasma Burns on you if you stand
   in it); it comes twice in a row. Release Drones: three drones on one side, three on the other.
4. Reckless Bombardment: he flies up and cannot be targeted; small circles land under you for 15 s; the Crash; he is
   targetable again.
5. Kill him (`!script damage 100`): the event ends in success with rewards and loot bags.

**Metal Maw Prime** (Whitevale, world 51): `!teleport coordinates 1968 -971 363 51`. `!script signal summon metal-maw-prime`
(in the world he shares with Kraggar the signal goes to the boss you stand nearest).
1. The tracker and countdown ("shield is failing"); he appears level 50.
2. Point Blank (cone round him, drones), Genetic Transfiguration (a long line, a debuff on you), Tri-Plasma Beam (three
   lines that turn every 10 s), Discombobulate (you are pulled to him; the blast after 4 s), the Repair Drones
   (kill them, or he heals).
3. `!script damage 45`: System Upgrade at 60% (he grows); again at 30%.
4. The barrage: he flies up (untargetable), circles under you, the Astro Drop.

**Scorchwing** (Blighthaven, world 1061): `!teleport coordinates 2300 -840 -6722 1061`. `!script signal summon scorchwing`.
1. Fixated: cone, line (and a burning path that stays 20 s), Fiery Crash, arcs, and the long Wind Buffet (a 20 s cast,
   then a ring of fire at the edge for 20 s).
2. The egg after 120 s (Trigger hook `egg_start` on her encounter in `/admin/scripts` skips the wait): she stands
   still and can be damaged; a Shaman and a Blazer appear; fire fields cover the floor (4 at once, 4 more after 25 s);
   after 60 s she hatches and they are gone.

**Dreamspore** (Glintrock Dale, Ellevar, world 22): `!teleport coordinates -2640 -819 -4537 22`.
`!script signal summon dreamspore`.
1. Pollinate, Net of Thorns (spokes in turn, a root), Pollen Cloud (a cloud at your feet; "Allergic Reaction" on your buff bar).
2. Spore Pods: six pods fall; kill one: poisonous spores (a circle that builds for 4 s, then hurts) or medicinal.
3. Psychotropic Spores: a circle on you, then a giant vegetable comes for you (30 s).

Issues: the client test #279, leftovers #273 to #278, #181, #219 (footage).
