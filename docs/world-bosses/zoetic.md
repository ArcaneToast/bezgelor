# Zoetic

World boss. Labels: **derived** = client tables, **reference** = public record (URL), **guess** = extrapolation. See [the raids README](../raids/README.md). Data: `apps/bezgelor_data/priv/data/instances/world-bosses.json` (slug `zoetic`).

## Summary

| | | Label |
|---|---|---|
| Public event | **491** "Forgotten Trial of Tresayne [GROUP 20+]" (min level 47, flags 256, reward rotation 29) | derived (PublicEvent 491) |
| World | 22 `Map\Western` | derived |
| Zone | The Silent Clearing (2787) < Northern Wilderrun (1406) < Wilderrun (1402) | derived (WorldZone) |
| Boss location | WorldLocation2 40639 (1092.6, -699.0, -3605.4), radius 130.3 | derived |
| Location (public record) | Northern Wilderrun, The Silent Clearing, next to the Sanctuary of the Swordmaiden entrance. | reference: http://dulfy.net/2014/07/24/wildstar-world-boss-raid-attunement-guide/ (archive 20140727195600); https://wildstar.fandom.com/wiki/Patch_09/29/2015 |
| Boss creature | 43506 "Zoetic" (Raid Prime (20 Man), tier 6, level 50) | derived (Creature2) |
| Est. health | 16,781,287 | derived (the creature formula: BaseHealth' + 14 x Stamina', level 50, Creature2 43506) |
| Respawn controller | 71843 "Zoetic's Presence" ([WB] Wilderrun - Zoetic - Zoetic's Presence - Invisible Respawn Unit) | derived |
| Progenitor Data Cache | creature 71753 at (1171.6, -700.0, -3538.2); **75 Progenitor Access Particles** (item 81325) force-spawn the boss; resets for **3600000 ms** (1 h) after a kill | derived (PublicEventObjective type 7/13) |
| Arrival countdown | 120000 ms ("Zoetic is coming…") | derived; the 2-minute value was normalized on 12/09/2015, reference: https://wildstar.fandom.com/wiki/Patch_12/09/2015 |
| Natural respawn | 1-2 days after a kill (post-Reloaded) | reference: http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ (via web.archive.org) |
| Group | balanced for 20: 1-2 tanks, 2-3 healers, the rest DPS; no hard limit | reference: http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ (via web.archive.org) |
| Contract / achievement | Olyssia Obliteration / - | reference: https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html |

## History

- Pre-Reloaded: level 40, 5,760,045 HP. No map icon; players killed a ring of 12 stone "Primal Sacrifices" to summon him (nf-worlddb has those 12 spawns around Zoetic's Essence 51100 at (1090.1, -694.2, -3595.4)). (reference)
- https://wildstar.fandom.com/wiki/Patch_09/29/2015: "Primal Sacrifices are no longer required"; always level 50. (reference)

## Strategy (reference)

Called the hardest world boss and often skipped (https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html).

## Abilities (derived)

Spell4 rows whose internal description names this boss. Telegraph params follow NF `Telegraph.cs`: circle [radius]; cone [inner, radius, angle]; rect/square [half-width, height, length]; ring [inner, outer].

| Ability | Spell4 | Telegraph | Timing | Internal / effects |
|---|---|---|---|---|
| Flash Flood | 48120 | cone[9.0, 12.0, 75.0] | channel 10s | [WB] Wilderrun - Zoetic - Flash Flood (0d dmg) - Wave Proxy — CCStateSet, Damage, Fluff, ForcedMove, Proxy; CC Knockback |
| Flash Flood | 48124 | cone[9.0, 12.0, 75.0] | channel 10s | [WB] Wilderrun - Zoetic - Flash Flood (120d dmg) - Wave Proxy — CCStateSet, Damage, Fluff, ForcedMove, Proxy; CC Knockback |
| Flash Flood | 48125 | cone[9.0, 12.0, 75.0] | channel 10s | [WB] Wilderrun - Zoetic - Flash Flood (240d dmg) - Wave Proxy — CCStateSet, Damage, Fluff, ForcedMove, Proxy; CC Knockback |
| Flash Flood | 48128 | circle[12.0]; ring[50.0, 65.0] | cast 3.0s | [WB] Wilderrun - Zoetic - Flash Flood - Base — Proxy, SpellForceRemove |
| Flash Flood | 48133 | cone[9.0, 12.0, 75.0] | channel 10s | [WB] Wilderrun - Zoetic - Flash Flood (60d dmg) - Wave Proxy — CCStateSet, Damage, Fluff, ForcedMove, Proxy; CC Knockback |
| Flash Flood | 48137 | cone[9.0, 12.0, 75.0] | channel 10s | [WB] Wilderrun - Zoetic - Flash Flood (180d dmg) - Wave Proxy — CCStateSet, Damage, Fluff, ForcedMove, Proxy; CC Knockback |
| Flash Flood | 48138 | cone[9.0, 12.0, 75.0] | channel 10s | [WB] Wilderrun - Zoetic - Flash Flood (300d dmg) - Wave Proxy — CCStateSet, Damage, Fluff, ForcedMove, Proxy; CC Knockback |
| Tornado | 48317 | - | - | [DEP][WB] Wilderrun - Zoetic - Tornado —  |
| Natural Might | 69490 | - | cast 6.5s, channel 120s | [WB] Wilderrun - Zoetic - Mossy Guardian - Natural Might — UnitPropertyModifier |
| Waterlogged | 69608 | - | channel 6s | [WB] Wilderrun - Zoetic - Waterlogged — Fluff |
| Raging Storms | 69713 | circle[100.0] | cast 3.0s, channel 30s | [WB] Wilderrun - Zoetic - Raging Storms — Damage, Fluff, Proxy |
| Knockback | 69740 | - | channel 6s | [WB] Wilderrun - Zoetic - Knockback Buffer — Fluff |
| Conduction | 82429 | - | - | [WB] Wilderrun - Zoetic - Nature's Fury - Conduction - Trigger Proxy — Proxy, RavelSignal |
| Rampant Growth | 82430 | - | - | [WB] Wilderrun - Zoetic - Nature's Fury - Rampant Growth Trigger Proxy — Proxy, RavelSignal |
| Flash Flood | 82468 | - | - | [WB] Wilderrun - Zoetic - Flash Flood - 0d Visual — Fluff |
| Flash Flood | 82470 | - | - | [WB] Wilderrun - Zoetic - Flash Flood - 60d Visual — Fluff |
| Flash Flood | 82471 | - | - | [WB] Wilderrun - Zoetic - Flash Flood - 120d Visual — Fluff |
| Flash Flood | 82472 | - | - | [WB] Wilderrun - Zoetic - Flash Flood - 180d Visual — Fluff |
| Flash Flood | 82473 | - | - | [WB] Wilderrun - Zoetic - Flash Flood - 240d Visual — Fluff |
| Flash Flood | 82474 | - | - | [WB] Wilderrun - Zoetic - Flash Flood - 300d Visual — Fluff |
| Flash Flood | 82476 | cone[9.0, 12.0, 75.0] | channel 10s | [WB] Wilderrun - Zoetic - Flash Flood (30d dmg) - Wave Proxy — CCStateSet, Damage, Fluff, ForcedMove, Proxy; CC Knockback |
| Flash Flood | 82477 | cone[9.0, 12.0, 75.0] | channel 10s | [WB] Wilderrun - Zoetic - Flash Flood (150d dmg) - Wave Proxy — CCStateSet, Damage, Fluff, ForcedMove, Proxy; CC Knockback |
| Flash Flood | 82478 | cone[9.0, 12.0, 75.0] | channel 10s | [WB] Wilderrun - Zoetic - Flash Flood (270d dmg) - Wave Proxy — CCStateSet, Damage, Fluff, ForcedMove, Proxy; CC Knockback |
| Flash Flood | 82484 | - | - | [WB] Wilderrun - Zoetic - Flash Flood - 30d Visual — Fluff |
| Flash Flood | 82486 | - | - | [WB] Wilderrun - Zoetic - Flash Flood - 150d Visual — Fluff |
| Flash Flood | 82487 | - | - | [WB] Wilderrun - Zoetic - Flash Flood - 270d Visual — Fluff |
| Flash Flood | 82496 | circle[12.0] | - | [WB] Wilderrun - Zoetic - Flash Flood - Center Aura — Fluff, ForcedMove |
| Flash Flood | 82497 | ring[50.0, 65.0] | - | [WB] Wilderrun - Zoetic - Flash Flood - Donut Aura — Fluff, ForcedMove |
| Thunderclap | 82518 | - | cast 3.5s | [WB] Wilderrun - Zoetic - Thunderclap - Base — Damage, Fluff |
| Conduction | 82551 | circle[4.0] | cast 4.0s, channel 6s | [WB] Wilderrun - Zoetic - Nature's Fury - Conduction - TAE Proxy — Damage, Proxy |
| Nature's Fury | 82552 | - | channel 6s | [WB] Wilderrun - Zoetic - Nature's Fury - AE Proxy — Fluff |
| Storm Shield | 82555 | circle[12.0] | - | [WB] Wilderrun - Zoetic - Storm Shield - Base — ForcedMove, UnitStateSet |
| Shock Wave | 82567 | - | - | [WB] Wilderrun - Zoetic - Shock Wave - Base — CCStateSet, Damage; CC Disorient/Knockback |
| Rampant Growth | 82583 | square[5.5, 15.0, 5.5]; square[5.5, 15.0, 5.5] (+1) | channel 180s | [WB] Wilderrun - Zoetic - Nature's Fury - Rampant Growth AE Proxy — Damage, Fluff |
| Rampant Growth | 82684 | square[5.5, 15.0, 5.5]; square[5.5, 15.0, 5.5] (+1) | cast 4.0s | [WB] Wilderrun - Zoetic - Nature's Fury - Rampant Growth Cast Proxy — Proxy |
| Hungering Seeds | 82697 | - | - | [WB] Wilderrun - Zoetic - Hungering Seeds — Damage |
| Hungering Roots | 82698 | square[5.5, 15.0, 5.5]; square[5.5, 15.0, 5.5] (+1) | channel 180s | [WB] Wilderrun - Zoetic - Nature's Fury - Hungering Roots Aura Proxy — Damage, Fluff, Proxy |
| Conductive Basin | 82700 | circle[4.0] | channel 180s | [WB] Wilderrun - Zoetic - Nature's Fury - Conductive Basin — CCStateSet, Damage, Fluff; CC Stun |
| Tornado | 82739 | circle[4.0] | - | [WB] Wilderrun - Zoetic - Tornado - Aura — Damage, DespawnUnit, Fluff, ForcedMove |
| Tornado | 82741 | - | - | [WB] Wilderrun - Zoetic - Tornado - Find Guardian — Proxy |
| Tornado | 82742 | - | - | [WB] Wilderrun - Zoetic - Tornado - Find Player Near Guardian — RavelSignal |
| Guardian of the Forest | 82749 | - | cast 3.0s | [WB] Wilderrun - Zoetic - Tornado - Guardian of the Forest — Proxy, RavelSignal |
| Grounded | 82750 | - | channel 6s | [WB] Wilderrun - Zoetic - Grounded — Fluff |
| Moment of Opportunity | 82753 | - | - | [WB] Wilderrun - Zoetic - MOO — CCStateSet, Proc; CC Vulnerability |
| Nature's Fury | 82755 | - | - | [WB] Wilderrun - Zoetic - Nature's Fury - Base — Proxy |
| Nature's Fury | 82765 | - | - | [WB] Wilderrun - Zoetic - Nature's Fury - Buffer Proxy — Fluff |

## Mapping public-record mechanics to spells

| Mechanic | Spell4 / creature | Public description | Label |
|---|---|---|---|
| Flash Flood | 48128 base (circle r12 + ring 50-65) → 12 directional wave proxies (30° steps, 48120-48138/82476-82478) | water waves | derived |

## Adds and helpers (derived)

- 50090 "Flash Flood": [WB] Wilderrun - Zoetic - Flash Flood - Invisible Unit (None)
- 51091 "Primal Sacrifice": [WB] Wilderrun - Zoetic - Primal Sacrifice - PE 491 - Forgotten Trial of Tresayne [WBT] (Group Prime)
- 51100 "Zoetic's Essence": [WB] Wilderrun - Zoetic - Essence (None)
- 58944 "Swarm": [WB] Wilderrun - Zoetic - Swarm Invis Unit (Raid Prime (20 Man))
- 59000 "Tornado": [WB] Wilderrun - Zoetic - Tornado - Invisible Unit (Raid Prime (20 Man))
- 59029 "Mossy Guardian": [WB] Wilderrun - Zoetic - Mossy Guardian (Raid Fodder (20 Man))
- 59100 "Infested Root": [WB] Wilderrun - Zoetic - Infested Root (Raid Grunt (20 Man))
- 59268 "Infused Rootbrute": [WB] Wilderrun - Zoetic - Infused Rootbrute (Raid Minion (20 Man))
- 59376 "Defiled Ground": [WB] Wilderrun - Zoetic - Defiled Ground (None)

## Implementation notes

- Drive it with public event 491. Objectives: 2174 type 7 "Place $m(item=81325) into the $(creature=71753) or wait for "; 2175 type 13 "The Primal Life gathers while the $(creature=71753) is reset" 3600000ms; 2176 type 0 "Kill $(creature=43506), if you are worthy"; 5036 type 13 "$(creature=43506) is reforming..." 120000ms.
- State machine (**guess**, built from the objective types): `idle (respawn timer 24-48h)` or `cache filled (75 PAP)` → `arrival countdown` → `active (kill objective)` → `defeated` → `cache reset 1h` → idle. Pick the natural respawn uniformly in 24-48h, from the official "1-2 days".
- Spawn the boss at the boss location above and the Data Cache at its location. Open tagging and reward bags for all participants (https://wildstar.fandom.com/wiki/Patch_10/21/2015).
- Ability cadences aren't published. Start with the cast times above and **guess** cooldowns of 15-30s for single-target abilities and 45-60s for raid-wide ones.

## Open questions

- Ability cooldowns and phase thresholds.
- Exact natural respawn distribution.
- Loot tables (not in client data).
