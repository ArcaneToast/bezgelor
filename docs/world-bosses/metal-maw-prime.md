# Metal Maw Prime

World boss. Labels: **derived** = client tables, **reference** = public record (URL), **guess** = extrapolation. See [the raids README](../raids/README.md). Data: `apps/bezgelor_data/priv/data/instances/world-bosses.json` (slug `metal-maw-prime`).

## Summary

| | | Label |
|---|---|---|
| Public event | **177** "Metal Maw Prime [GROUP 20+]" (min level 47, flags 256, reward rotation 32) | derived (PublicEvent 177) |
| World | 51 `Map\Eastern` | derived |
| Zone | Deepfreeze Containment (1335) < Augment Facility X426 (1315) < Southern Whitevale (203) < Whitevale (137) | derived (WorldZone) |
| Boss location | WorldLocation2 19382 (1967.8, -971.2, 363.1), radius 50.0 | derived |
| Location (public record) | Deepfreeze Containment, Augment Facility X426, southern Whitevale ("Heavy Metal Maw" achievement). | reference: https://wildstar.fandom.com/wiki/Metal_Maw; jabbithole.com (archived 2014-15 NPC pages) |
| Boss creature | 26190 "Metal Maw Prime" (Raid Prime (20 Man), tier 6, level 50) | derived (Creature2) |
| Est. health | 16,781,287 | derived (the creature formula: BaseHealth' + 14 x Stamina', level 50, Creature2 26190) |
| Respawn controller | 71791 "Metal Maw Prime" ([WB] Whitevale - Metal Maw Prime - Invisible Respawn Unit) | derived |
| Progenitor Data Cache | creature 71753 at (2007.6, -969.8, 412.7); **75 Progenitor Access Particles** (item 81325) force-spawn the boss; resets for **3600000 ms** (1 h) after a kill | derived (PublicEventObjective type 7/13) |
| Arrival countdown | 120000 ms ("Metal Maw Prime is coming…") | derived; the 2-minute value was normalized on 12/09/2015, reference: https://wildstar.fandom.com/wiki/Patch_12/09/2015 |
| Natural respawn | 1-2 days after a kill (post-Reloaded) | reference: http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ (via web.archive.org) |
| Group | balanced for 20: 1-2 tanks, 2-3 healers, the rest DPS; no hard limit | reference: http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ (via web.archive.org) |
| Contract / achievement | Alizar Annihilations / "Heavy Metal Maw" (25 points) | reference: https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html |

## History

- Pre-Reloaded: level 30, 4,158,051 HP (jabbithole.com (archived 2014-15 NPC pages)). (reference)
- Spawn device: a dome and cage (Metal Maw Dome 27292, Dome Controls 27293 "Event Activator", BossCage Walls 34819, Dome Exit 58298). Jabbithole recorded "Activate the console to release Metal Maw". The client objective 578 reads "$(creature=26190) has broken free! Defeat him." (reference)

## Strategy (reference)

He becomes untargetable when he flies up to fire lasers (https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html).

## Abilities (derived)

Spell4 rows whose internal description names this boss. Telegraph params follow NF `Telegraph.cs`: circle [radius]; cone [inner, radius, angle]; rect/square [half-width, height, length]; ring [inner, outer].

| Ability | Spell4 | Telegraph | Timing | Internal / effects |
|---|---|---|---|---|
| Thrust Blitz | 30953 | - | cast 1.0s | [WB] Whitevale - Metal Maw Prime - Thrust Blitz  (Invis Unit Move) — Fluff, ForcedMove, NpcExecutionDelay, Proxy |
| Yes/No | 32440 | - | cd 0s | [WB] Whitevale - Metal Maw Prime - Public Event Start - Yes/No - CSI — Activate, RavelSignal, SetBusy |
| Tri-Plasma Beam | 66458 | - | cast 1.0s | [WB] Whitevale - Metal Maw Prime - Tri-Plasma Beam — NpcExecutionDelay, Proxy |
| Tri-Plasma Beam | 66459 | rect[8.0, 10.0, 105.0]; rect[8.0, 10.0, 10.0] 0-30000ms (+34) | cast 2.0s | [WB] Whitevale - Metal Maw Prime - Tri-Plasma Beam (dmg) — Damage, Fluff |
| Tri-Plasma Beam | 66460 | - | cast 1.0s | [WB] Whitevale - Metal Maw Prime - Tri-Plasma Beam (forcedmove1) — Fluff, ForcedMove |
| Tri-Plasma Beam | 66467 | - | cast 1.0s | [WB] Whitevale - Metal Maw Prime - Tri-Plasma Beam (forcedmove2) — Fluff, ForcedMove |
| Tri-Plasma Beam | 66468 | - | cast 1.0s | [WB] Whitevale - Metal Maw Prime - Tri-Plasma Beam (forcedmove3) — Fluff, ForcedMove |
| Point Blank Plasma Beam | 66604 | cone[0.0, 20.0, 270.0] 0-1900ms; circle[20.0, 20.0] 1400-2800ms (+1) | cast 2.8s | [WB] Whitevale - Metal Maw Prime - Point Blank Plasma Beam — CCStateSet, Damage, ForcedMove, NpcExecutionDelay, SummonCreature; CC Knockback/Knockdown; summons 58649 |
| Reckless Plasma Barrage | 66606 | - | cast 2.3s | [WB] Whitevale - Metal Maw Prime - Reckless Plasma Barrage — Fluff, NpcExecutionDelay, Proxy |
| Reckless Plasma Barrage | 66607 | - | channel 15s | [WB] Whitevale - Metal Maw Prime - Reckless Plasma Barrage (proxy lh) — Proxy |
| Reckless Plasma Barrage | 66608 | circle[4.0] 0-500ms | - | [WB] Whitevale - Metal Maw Prime - Reckless Plasma Barrage (missile lh) — Fluff |
| Reckless Plasma Barrage | 66609 | - | channel 15s | [WB] Whitevale - Metal Maw Prime - Reckless Plasma Barrage (proxy rh) — Proxy |
| Reckless Plasma Barrage | 66610 | - | - | [WB] Whitevale - Metal Maw Prime - Reckless Plasma Barrage (missile rh) — Fluff |
| Astro Drop | 66611 | circle[16.0] | cast 3.0s | [WB] Whitevale - Metal Maw Prime - Reckless Plasma Barrage - Crash — CCStateSet, Damage, ForcedMove, SpellForceRemove; CC Knockback |
| Reckless Plasma Barrage | 66651 | circle[4.0, 14.0, 90.0] | cast 1.0s | [WB] Whitevale - Metal Maw Prime - Reckless Plasma Barrage - Aura Cast — Proxy |
| Reckless Plasma Barrage | 66652 | circle[4.0, 14.0, 90.0] | - | [WB] Whitevale - Metal Maw Prime - Reckless Plasma Barrage - Aura — Damage, Fluff |
| Reckless Plasma Barrage | 66653 | - | cd 30s | [WB] Whitevale - Metal Maw Prime - Reckless Plasma Barrage (nameplate) — ModifyCreatureFlags, UnitStateSet |
| Deploy Repair Drones | 66703 | - | - | [WB] Whitevale - Metal Maw Prime - Deploy Repair Drones (summon1) — Fluff, SummonCreature; summons 58695 |
| Deploy Repair Drones | 66704 | - | - | [WB] Whitevale - Metal Maw Prime - Deploy Repair Drones (summon2) — Fluff, SummonCreature; summons 58695 |
| Deploy Repair Drones | 66705 | - | - | [WB] Whitevale - Metal Maw Prime - Deploy Repair Drones (summon3) — Fluff, SummonCreature; summons 58695 |
| Deploy Repair Drones | 68529 | - | - | [WB] Whitevale - Metal Maw Prime - Deploy Repair Drones (proxy) — Proxy |
| Thrust Blitz | 69615 | circle[12.0] | cast 3.5s | [WB] Whitevale - Metal Maw Prime - Thrust Blitz — CCStateSet, Damage, ForcedMove, NpcExecutionDelay; CC Knockback |
| Genetic Transfiguration | 82983 | rect[6.0, 15.0, 70.0] | cast 4.0s | [WB] Whitevale - Metal Maw Prime - Genetic Transfiguration - Base — Damage, Fluff, RavelSignal |
| Genetic Deconstruction | 82984 | - | - | [WB] Whitevale - Metal Maw Prime - Genetic Transfiguration - Debuff Proxy — UnitPropertyModifier |
| Genetic Reconstruction | 82985 | - | - | [WB] Whitevale - Metal Maw Prime - Genetic Transfiguration - Buff Proxy — UnitPropertyModifier |
| Discombobulate | 82997 | - | cast 4.0s | [WB] Whitevale - Metal Maw Prime - Discombobulate - Base — Proxy |
| Discombobulate | 82998 | - | - | [WB] Whitevale - Metal Maw Prime - Discombobulate - Damage — Damage |
| Discombobulate | 83002 | ring[15.0, 70.0, 40.0] | - | [WB] Whitevale - Metal Maw Prime - Discombobulate - AE Pull — ForcedMove |
| System Upgrade | 83006 | - | cast 2.0s | [WB] Whitevale - Metal Maw Prime - System Upgrade - Base — Scale, UnitPropertyModifier |

## Mapping public-record mechanics to spells

| Mechanic | Spell4 / creature | Public description | Label |
|---|---|---|---|
| Reckless Plasma Barrage → Astro Drop | 66606-66611/66651-66653 | airborne laser phase (untargetable) | guess, from the strategy text and the ModifyCreatureFlags/UnitStateSet effects on 66653 |

## Adds and helpers (derived)

- 58649 "Destructo Drone": [WB] Whitevale - Metal Maw Prime - Destructo Drone (Raid Fodder (20 Man))
- 58686 "Defender Drone": [WB] Whitevale - Metal Maw Prime - Defender Drone - Summon - 66695 (Raid Fodder (20 Man))
- 58695 "Repair Drone": [WB] Whitevale - Metal Maw Prime - Repair Drone (ct) - s66701 (Raid Fodder (20 Man))
- 58621 "Metal Maw Prime": [WB] Whitevale - Metal Maw Prime - Plasma Beam Unit - Reckless Plasma Bombardment (Raid Prime (20 Man))
- 58634 "Metal Maw Prime": [WB] Whitevale - Metal Maw Prime - Plasma Beam Unit - Reckless Plasma Bombardment (Raid Prime (20 Man))
- 27292 "Metal Maw Dome": [WB] Whitevale - Metal Maw Prime - Dome Top - Whitevale Tract 4 Ep4 - KLW (None)
- 27293 "Dome Controls": [WB] Whitevale - Metal Maw Prime - Dome Controls - Event Activator - Whitevale Tract 4 Ep4 - KLW (None)
- 34819 "Metal Maw Cage": [WB] Whitevale - Metal Maw Prime - BossCage Walls (None)
- 58298 "Dome Exit": [WB] Whitevale - Metal Maw Prime - Cage Exit Panel (None)

## Implementation notes

- Drive it with public event 177. Objectives: 578 type 0 "$(creature=26190) has broken free! Defeat him."; 2685 type 13 "$p(creature=26190) shield is failing..." 120000ms; 5004 type 13 "The $(creature=71753) is resetting. Once this timer is compl" 3600000ms; 5005 type 7 "Place $m(item=81325) into the $(creature=71753) or wait for ".
- State machine (**guess**, built from the objective types): `idle (respawn timer 24-48h)` or `cache filled (75 PAP)` → `arrival countdown` → `active (kill objective)` → `defeated` → `cache reset 1h` → idle. Pick the natural respawn uniformly in 24-48h, from the official "1-2 days".
- Spawn the boss at the boss location above and the Data Cache at its location. Open tagging and reward bags for all participants (https://wildstar.fandom.com/wiki/Patch_10/21/2015).
- Ability cadences aren't published. Start with the cast times above and **guess** cooldowns of 15-30s for single-target abilities and 45-60s for raid-wide ones.

## Open questions

- Ability cooldowns and phase thresholds.
- Exact natural respawn distribution.
- Loot tables (not in client data).
