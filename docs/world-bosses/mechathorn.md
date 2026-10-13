# Mechathorn

World boss. Labels: **derived** = client tables, **reference** = public record (URL), **guess** = extrapolation. See [the raids README](../raids/README.md). Data: `apps/bezgelor_data/priv/data/instances/world-bosses.json` (slug `mechathorn`).

## Summary

| | | Label |
|---|---|---|
| Public event | **586** "Mechathorn [GROUP 20+]" (min level 47, flags 256, reward rotation 34) | derived (PublicEvent 586) |
| World | 1421 `Map\Farsidesque` | derived |
| Zone | Fatalis Fields (4944) < Fatalis Fields (1476) < Farside (1475) < Farside Surface (1412) < Farside (936) | derived (WorldZone) |
| Boss location | WorldLocation2 45734 (3755.6, -717.8, -5817.5), radius 63.7 | derived |
| Location (public record) | Fatalis Fields, Farside, near Touchdown Site Bravo and the crashed meteoroid in the centre of the map. | reference: https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html; jabbithole.com (archived 2014-15 NPC pages) |
| Boss creature | 44195 "Mechathorn" (Raid Prime (20 Man), tier 6, level 50) | derived (Creature2) |
| Est. health | 16,781,287 | derived (the creature formula: BaseHealth' + 14 x Stamina', level 50, Creature2 44195) |
| Progenitor Data Cache | creature 71753 at (3770.9, -718.0, -5806.5); **75 Progenitor Access Particles** (item 81325) force-spawn the boss; resets for **3600000 ms** (1 h) after a kill | derived (PublicEventObjective type 7/13) |
| Arrival countdown | None ms ("Mechathorn is coming…") | derived; the 2-minute value was normalized on 12/09/2015, reference: https://wildstar.fandom.com/wiki/Patch_12/09/2015 |
| Natural respawn | 1-2 days after a kill (post-Reloaded) | reference: http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ (via web.archive.org) |
| Group | balanced for 20: 1-2 tanks, 2-3 healers, the rest DPS; no hard limit | reference: http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ (via web.archive.org) |
| Contract / achievement | Lunar Liquidation / (DPU) "There is No Moon…" | reference: https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html |

## History

- Formerly the **Defensive Protocol Unit**: level 35, 4,749,947 HP. Public event 586 required standing on 6 points (client objective 2654 "Stand on all 6 pressure plates"). Achievement "There is No Moon…", title "The Defiant". (reference)
- https://wildstar.fandom.com/wiki/Patch_09/11/2014: no longer despawns one minute after spawning. https://wildstar.fandom.com/wiki/Patch_11/01/2017: fixed Mechathorn not spawning. (reference)

## Strategy (reference)

"An Augmented stemdragon" (https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html).

## Abilities (derived)

Spell4 rows whose internal description names this boss. Telegraph params follow NF `Telegraph.cs`: circle [radius]; cone [inner, radius, angle]; rect/square [half-width, height, length]; ring [inner, outer].

| Ability | Spell4 | Telegraph | Timing | Internal / effects |
|---|---|---|---|---|
| Inversion Field | 59225 | aura?[15.0, 30.0, 15.0] | channel 60s | [WB] Farside - Mechathorn - Inversion Field Aura Proxy — CCStateSet, Fluff, Proxy, UnitPropertyModifier; CC Snare |
| Deploy Field Generator | 65457 | circle[15.0] | cast 1.0s | [WB] Farside - Mechathorn - Deploy Field Generator — Damage, ForcedMove, NpcExecutionDelay, SummonCreature; summons 54017 |
| Asteroids | 66443 | longcone[0.0, 100.0, 0.0] | - | [WB] Farside - Mechathorn - Summon Asteroids — Proxy |
| Accelerite Dust | 66446 | - | - | [WB] Farside - Mechathorn - Crystal Buff — UnitPropertyModifier |
| Float | 66485 | - | - | [WB] Farside - Mechathorn - Inversion Field Float — ForcedMove |
| Emergency Beacon | 66640 | - | cast 16.0s | [WB] Farside - Mechathorn - Emergency Beacon I — NpcExecutionDelay, RavelSignal, SummonCreature, Teleport; summons 58574 |
| Explosion | 66645 | circle[7.0] 2000-3000ms | cast 3.0s | [WB] Farside - Mechathorn - Emergency Beacon (dmg) — Damage, ForcedMove |
| Singularity | 66731 | circle[100.0] | cast 10.0s | [WB] Farside - Mechathorn - Singularity — Damage, Fluff, RavelSignal |
| Reverse Polarity | 66733 | circle[70.0] | cast 5.0s | [WB] Farside - Mechathorn - Singularity — Damage, ForcedMove |
| Compression Field | 68798 | circle[15.0] | channel 60s | [WB] Farside - Mechathorn - Compression Field - Aura Proxy — CCStateSet, Damage, Fluff, UnitPropertyModifier; CC Grounded/Snare |
| Compression Field | 69066 | - | cast 30.0s | [WB] Farside - Mechathorn - Compression Field - Base — Proxy |
| Inversion Field | 82951 | - | cast 30.0s | [WB] Farside - Mechathorn -  Inversion Field - Base — Proxy |
| Seismic Disturbance | 82962 | longcone[0.0, 100.0, 0.0] | cast 11.2s | [WB] Farside - Mechathorn - Raid Ground AE — Damage, ForcedMove |
| Asteroid Smash | 83112 | square[8.0, 8.0, 8.0]; square[8.0, 8.0, 8.0] (+1) | cast 3.3s | [WB] Farside - Mechathorn - Asteroid Impact — CCStateSet, Damage; CC Knockdown |

## Mapping public-record mechanics to spells

| Mechanic | Spell4 / creature | Public description | Label |
|---|---|---|---|
| Pressure plates | objective 2654 (count 6) gates the kill objective 2655 | defence-system bypass before the fight | derived |

## Adds and helpers (derived)

- 44176 "Experimental Satellite Array": [WB] Farside - Mechathorn - Experimental Satellite Array (None)
- 44412 "Steam": [WB] Farside - Mechathorn - Steam (None)
- 54017 "Field Generator": [WB] Farside - Mechathorn - Field Generator (Raid Challenger (20 Man))
- 58574 "Protocol SubUnit Type I": [WB] Farside - Mechathorn - Probe Add (Raid Fodder (20 Man))
- 72018 "Emitter Focus Crystal": [WB] Farside - Mechathorn - Holographic Targeting - Friendly (None)

## Implementation notes

- Drive it with public event 586. Objectives: 2654 type 5 "The defense system is deteriorating. Stand on all 6 pressure"; 2655 type 0 "Kill $(creature=44195)"; 5014 type 13 "The $(creature=71753) is resetting. After this timer complet" 3600000ms; 5015 type 7 "Place $m(item=81325) into the $(creature=71753) or wait for ".
- State machine (**guess**, built from the objective types): `idle (respawn timer 24-48h)` or `cache filled (75 PAP)` → `arrival countdown` → `active (kill objective)` → `defeated` → `cache reset 1h` → idle. Pick the natural respawn uniformly in 24-48h, from the official "1-2 days".
- Spawn the boss at the boss location above and the Data Cache at its location. Open tagging and reward bags for all participants (https://wildstar.fandom.com/wiki/Patch_10/21/2015).
- Ability cadences aren't published. Start with the cast times above and **guess** cooldowns of 15-30s for single-target abilities and 45-60s for raid-wide ones.

## Level 2 (2026-10-13)

`BezgelorWorld.Scripts.Mechathorn` (an encounter module, `script.module` in `world-bosses.json`) on the
generic encounter runner, the `WorldBoss` map script for the lifecycle, and `Scripts.BossKit` for the
timed ground zones the modules share. Full account, sources and the client test checklist:
`docs/research/2026-10-13-world-bosses-level-2b.md`. Era: the target is the final live game (the
Reloaded build of 2015-09-29 and later); older facts are marked with their era.

**Level 1.** He spawns at his anchor (WorldLocation2 45734, Fatalis Fields) when public event 586 starts (summon, natural respawn 24 to 48 hours); the kill objective is 2655. **He has no countdown objective** (the table lists none): his arrival waits on objective 2654, "The defense system is deteriorating. Stand on all 6 pressure plates to bypass", for the usual two minutes, or ends at once when a player stands on each of six plates (see below). Level 50, health 16,781,287 (formula); as the Defensive Protocol Unit he was level 35 with 4,749,947 health (Jabbithole, Drop 5, archived: older era). The kill ends the event with rewards for everyone; loot is generic. Real abilities, no phases or enrage (none is documented).

Reference: "an augmented stemdragon" (Gaiscioch); the unit was bugged at launch and had the title The Defiant (Dulfy, 2014-07-24); the patch of 2014-09-11 stopped it despawning one minute after it spawned; the Reloaded patch opened a new Eldan facility near it; Jabbithole's page (Drop 5, archived): Lashing Jaw, Whipping Bite, Reverse Polarity.

| Mechanic | Spell4 | How | Label |
|---|---|---|---|
| Pressure plates | objective 2654 | six plates on a 25 m ring round the anchor (a guess: no capture of Farside survives); a player on each (2.5 m) ends the arrival wait at once; the objective stays in the data | derived objective; the reading and the places are guesses |
| Seismic Disturbance | 82962 | an 11.2 s cast of a 100 m line, physical damage and a push; the pipeline's | derived |
| Asteroid Smash | 83112 (Asteroids 66443) | three 8 m squares turned 120 degrees apart under a player (cast 3.3 s), knockdown 2 s (a hazard unit casts it) | derived |
| Reverse Polarity, Singularity | 66733, 66731 | a 5 s cast (70 m, pull and tech damage) and 5.5 s later a 10 s raid-wide cast (100 m); the pipeline's; the pull is #274 | derived; the gap is a guess |
| Deploy Field Generator | 65457, 54017 | a 15 m impact and a Field Generator; its field, 2 s later for 30 s, 15 m: Compression (68798: grounded, snared, physical damage every second) and Inversion (59225: snared, the gravity turned over) in turn; held on whoever stands in it | derived; which is which is designed |
| Emergency Beacon | 66640, 58574, 66645 | a 16 s cast; four Protocol SubUnits arrive, each starts Explosion (3 s, 7 m) on itself 5 s later | derived; the fuse is a guess |
| Cadences | | Seismic Disturbance 50 s, Asteroid Smash 28 s, Deploy Field Generator 45 s, Reverse Polarity 100 s, Emergency Beacon 90 s | guess |
| Damage scale 0.4, leash 100 | | Kraggar's, not simulated (#278) | guess |

Leftovers: #292. Not built: the Accelerite Dust crystal buff (66446, the Emitter Focus Crystal 72018 has no place), the ranged Electrowhip (83111), the pull and the float (ForcedMove, #274), a warning before instant casts (#273), the Data Cache summon (#181).

## Open questions

- Ability cooldowns and phase thresholds.
- Exact natural respawn distribution.
- Loot tables (not in client data).
