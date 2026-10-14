# Encounter simulator: Redmoon Terror (normal) (2026-10-14)

The raw numbers are in the JSON file of the same name (schema
`bezgelor.encounter_sim.v1`). All data is synthetic: in-process bot players (a tank,
a healer and damage dealers; groups of 20) fighting each boss in a real
zone instance on a test server. Commit `dc62e76a`.

Reproduce:

```bash
cd apps/bezgelor_world && SIM_ATTEMPTS=1 SIM_LIMIT_S=540 SIM_REPORT=<path> ../../scripts/limited.sh mix test test/encounter_sim/redmoon_terror_sim_test.exs --include encounter_sim
```

## Summary

| Encounter | Boss health | Runs | Kills | Time to kill (median, range) | Wipes | Deaths | Retail reference |
|---|---|---|---|---|---|---|---|
| Mordechai Redmoon | 4500000 | 1 | 1 | 4:58 (4:58-4:58) | 0 | 0 | airlocks at 85/60/35/10 %, Shatter Shock 11 s then 22 s, Vicious Barrage 19 s then 44 s, orbs 22 s then 27 s (RaidCore); the challenge asks for under 4 minutes; no published kill time |

- Bots: a 20-player raid (EncounterSim.Raid.composition(20, healers: 5)): 2 tanks, 5 healers (Medic, Esper, Spellslinger), 13 damage dealers of every class; level 50 in dungeon gear, unlimited resources.
- Mordechai is pulled fresh in its own instance; in an airlock every bot stands at one of the four anchors (EncounterSim.Strategies.RedmoonTerror).
- Boss numbers are the encounter tuning in redmoon-terror.json: Mordechai's health (4,500,000) was set by this simulation (a first run at the client-table formula x 0.45, 33,750,000, left him at 65 % after 9 minutes: the bots deal about 22,000 damage a second), damage scale 0.1; cadences are RaidCore's where it gives them (docs/raids/redmoon-terror.md).

## Runs

### Mordechai Redmoon (normal): killed in 4:58, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 4:58 | 0.0% | 0 | 2 | airlock opened_1 @37.4s, airlock closed_0_lost @57.4s, airlock opened_2 @112.9s, airlock closed_0_lost @132.9s, airlock opened_3 @187.6s, airlock closed_0_lost @207.6s, airlock opened_4 @256.5s, airlock closed_0_lost @276.5s, boss_down mordechai_redmoon @298.7s, ENCOUNTER defeated @298.7s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 987 | 294855 | 87434 | 86118 | 0 |
| tank x1 | Warrior | 597 | 178301 | 85391 | 84156 | 0 |
| healer x2 | Esper | 474 | 283455 | 110405 | 110405 | 0 |
| healer x2 | Medic | 1192 | 712581 | 103027 | 101784 | 0 |
| healer x1 | Spellslinger | 204 | 60812 | 13092 | 13092 | 0 |
| dps x3 | Engineer | 526 | 471826 | 175365 | 174179 | 0 |
| dps x2 | Esper | 1093 | 653227 | 163754 | 163754 | 0 |
| dps x3 | Spellslinger | 806 | 722710 | 174624 | 174624 | 0 |
| dps x3 | Stalker | 888 | 796648 | 331372 | 331372 | 0 |
| dps x2 | Warrior | 556 | 332398 | 153292 | 153292 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 88.1% | 21.9 m |
| 1:00 | 20 / 20 | 84.1% | 19.7 m |
| 1:30 | 20 / 20 | 71.0% | 27.8 m |
| 2:00 | 20 / 20 | 60.0% | 24.7 m |
| 2:30 | 20 / 20 | 51.9% | 24.7 m |
| 3:00 | 20 / 20 | 39.8% | 39.0 m |
| 3:30 | 20 / 20 | 34.3% | 27.7 m |
| 4:00 | 20 / 20 | 21.1% | 19.4 m |
| 4:30 | 20 / 20 | 10.0% | 15.8 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 85623 | [RMT] Mordechai - Vicious Barrage - Proxy  - Tier 1 | 106 | 521 | 19 |
| 75361 | [RMT] Mordechai - Auto Attack #2 - Left/Right - Tier 1 | 16 | 270 | 20 |
| 75359 | [RMT] Mordechai - Auto Attack #1 - Front/Back - Tier 1 | 24 | 237 | 20 |
| 85622 | [RMT] Mordechai - Vicious Barrage - Base - Tier 1 | 43 | 237 | 19 |
| 78026 | [RMT] Mordechai - Triple Shot - Final Shot  - Tier 1 | 24 | 150 | 20 |
| 86755 | [RMT] Mordechai - Shatter Shock - Stun - Tier 1 | 98 | 92 | 15 |
| 86749 | [RMT] Mordechai - Shatter Shock - Damage - Tier 1 | 50 | 75 | 16 |
| 87620 | [RMT] Mordechai - Shatter Shock - Damage - Tier 1 | 50 | 75 | 16 |
| 86762 | [RMT] Mordechai - Shatter Shock - Cast - Tier 1 | 50 | 50 | 9 |
| 75463 | [RMT] Mordechai - Cross Shot - Triple Shot - Tier 1 | 32 | 32 | 5 |
| 85586 | [RMT] Mordechai - Airlock Junk - Proxy - Tier 1 | 12 | 12 | 9 |
| 85645 | [RMT] Mordechai - Turret - Kinetic Discharge - GTAE Proxy - Tier 1 | 2 | 4 | 3 |

