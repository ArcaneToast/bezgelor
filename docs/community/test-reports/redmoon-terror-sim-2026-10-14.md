# Encounter simulator: Redmoon Terror (normal) (2026-10-15)

The raw numbers are in the JSON file of the same name (schema
`bezgelor.encounter_sim.v1`). All data is synthetic: in-process bot players (a tank,
a healer and damage dealers; groups of 20) fighting each boss in a real
zone instance on a test server. Commit `7d770218`.

Reproduce:

```bash
cd apps/bezgelor_world && SIM_ENCOUNTERS=<boss> SIM_ATTEMPTS=1 SIM_LIMIT_S=600 SIM_REPORT=<path> ../../scripts/limited.sh mix test test/encounter_sim/redmoon_terror_sim_test.exs --include encounter_sim (one boss is up to ten minutes; SIM_PREVIOUS=<a.json>,<b.json> merges invocations into one document)
```

## Summary

| Encounter | Boss health | Runs | Kills | Time to kill (median, range) | Wipes | Deaths | Retail reference |
|---|---|---|---|---|---|---|---|
| Chief Engineer Wilbargh and Head Engineer Orvulgh | 10000000 | 1 | 1 | 6:03 (6:03-6:03) | 0 | 0 | Liquidate 12 s then 22 s, Electroshock 11 s then 18 s, cores at 30 %, Engine Heat (RaidCore); no published kill time |
| Laveka the Dark-Hearted | 7000000 | 1 | 1 | 5:35 (5:35-5:35) | 0 | 0 | barriers at 75/50/25 % (RaidCore), 25 Apparitions within 15 s (challenge 5354); no published kill time |
| Mordechai Redmoon | 5000000 | 1 | 1 | 5:55 (5:55-5:55) | 0 | 0 | airlocks at 85/60/35/10 %, Shatter Shock 11 s then 22 s, Vicious Barrage 19 s then 44 s, orbs 22 s then 27 s (RaidCore); the challenge asks for under 4 minutes; no published kill time |
| Robomination | 6000000 | 1 | 1 | 5:35 (5:35-5:35) | 0 | 0 | Crush 7.5 s then 17.5 s, laser 18.5 s then 42.5 s, belch 15.6 s then 31.75 s, arms every 45 s, mazes at 75 and 50 % (RaidCore); no published kill time |
| Star-Eater the Voracious | 11000000 | 1 | 1 | 7:47 (7:47-7:47) | 0 | 0 | Chaos Orbs at 85 % then 80 s and 85 s, the Supernova at 65/35/5 % with a 25 s wipe (RaidCore); no published kill time |
| Starmap (Navigation Core) | 8000000 | 1 | 1 | 6:36 (6:36-6:36) | 0 | 0 | an asteroid every 26 s, a World Ender from 52 s every 78 s, Catastrophic Solar Event at 75/45/12 % (RaidCore); no published kill time |
| Swabbie Ski'Li (the Shredder) | 15000000 | 1 | 1 | 6:58 (6:58-6:58) | 0 | 0 | the saws at the end of each leg, waves at 11/45/66 % of a leg, lanes W/M/E (RaidCore); no published kill time |

- Bots: a 20-player raid (EncounterSim.Raid.composition(20, healers: 5)): 2 tanks, 5 healers (Medic, Esper, Spellslinger), 13 damage dealers of every class; level 50 in dungeon gear, unlimited resources.
- Each boss is pulled fresh in its own instance (EncounterSim.Strategies.RedmoonTerror): the raid follows the Shredder along the bridge and stands in the safe lane for each saw; spreads out round the Robomination, keeps out of its laser and steps out of every Crush; stands at the airlock anchors for Mordechai; the Starmap is started by a bot at the Navigation Core.
- Boss numbers are the encounter tuning in redmoon-terror.json, set by this simulation (the client-table formula x 0.45 left Mordechai at 65 % after 9 minutes: the bots deal 20,000 to 60,000 damage a second to a boss that can be hurt); damage scale 0.1; cadences are RaidCore's where it gives them (docs/raids/redmoon-terror.md). The Robomination's arms and Scanning Eye take the boss's ratio to the formula.

## Runs

### Swabbie Ski'Li (the Shredder) (normal): killed in 6:58, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 6:58 | 0.0% | 0 | 40 | scrubber_bubbles 0_launched @14.0s, scrubber_bubbles 0_launched @38.0s, scrubber_bubbles 0_launched @61.8s, scrubber_bubbles 0_launched @86.1s, scrubber_bubbles 0_launched @109.9s, scrubber_bubbles 0_launched @134.2s, shredder started @150.7s, saw 0_caught @157.0s, scrubber_bubbles 0_launched @158.2s, saw 0_caught @163.7s, scrubber_bubbles 0_launched @182.2s, scrubber_bubbles 0_launched @206.1s, scrubber_bubbles 0_launched @230.2s, scrubber_bubbles 6_launched @254.1s, scrubber_bubbles 0_launched @278.1s, scrubber_bubbles 0_launched @302.2s, shredder started @315.1s, saw 0_caught @321.7s, scrubber_bubbles 0_launched @326.2s, saw 0_caught @328.3s, scrubber_bubbles 3_launched @350.0s, scrubber_bubbles 0_launched @374.0s, scrubber_bubbles 0_launched @398.2s, boss_down swabbie_skili @418.4s, ENCOUNTER defeated @418.4s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 5042 | 2109445 | 11826 | 11826 | 0 |
| tank x1 | Warrior | 4707 | 1969459 | 11330 | 11330 | 0 |
| healer x2 | Esper | 7176 | 6004698 | 3843 | 3843 | 0 |
| healer x2 | Medic | 26959 | 22559610 | 121953 | 121064 | 0 |
| healer x1 | Spellslinger | 3903 | 1632969 | 346 | 346 | 0 |
| dps x3 | Engineer | 5152 | 6466632 | 45930 | 45124 | 0 |
| dps x2 | Esper | 7631 | 6385899 | 7856 | 7509 | 0 |
| dps x3 | Spellslinger | 4350 | 5460914 | 7792 | 6212 | 0 |
| dps x3 | Stalker | 4977 | 6246980 | 35244 | 33666 | 0 |
| dps x2 | Warrior | 4572 | 3826178 | 20964 | 20964 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 93.6% | 6.0 m |
| 1:00 | 20 / 20 | 87.5% | 7.7 m |
| 1:30 | 20 / 20 | 80.8% | 34.2 m |
| 2:00 | 20 / 20 | 73.4% | 49.0 m |
| 2:30 | 20 / 20 | 65.5% | 57.4 m |
| 3:00 | 20 / 20 | 57.2% | 57.2 m |
| 3:30 | 20 / 20 | 48.5% | 55.3 m |
| 4:00 | 20 / 20 | 40.9% | 52.9 m |
| 4:30 | 20 / 20 | 32.9% | 60.6 m |
| 5:00 | 20 / 20 | 25.3% | 44.3 m |
| 5:30 | 20 / 20 | 17.7% | 41.8 m |
| 6:00 | 20 / 20 | 11.6% | 35.9 m |
| 6:30 | 20 / 20 | 5.5% | 34.1 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 2605 | [AUTO-ATTACK](ct) Humanoid Shared Claws - Auto-Attack #1 - Tier 1 | 75 | 228 | 14 |
| 2607 | [AUTO-ATTACK](ct) Humanoid Shared Claws - Auto-Attack #2 - Tier 1 | 74 | 221 | 14 |
| 85649 | [RMT] e4558 - Shredder - Boss - Knock Back AOE - Players - Tier 1 | 11 | 219 | 20 |
| 85462 | [RMT] e4558 - Shredder - Razortail - Pounce - Base - Tier 1 | 37 | 118 | 15 |
| 32773 | [AUTO-ATTACK](ct) Razortail - Auto-Attack #1 - Tier 1 | 78 | 108 | 15 |
| 32774 | [AUTO-ATTACK](ct) Razortail - Auto-Attack #2 - Tier 1 | 72 | 101 | 14 |
| 83944 | [RMT] e4558 - Shredder - Boss - Poke 3 - GTAE - Tier 1 | 34 | 93 | 17 |
| 84321 | [RMT] e4558 - Shredder - Grund - Stacking Debuff - Tier 1 | 25 | 18 | 9 |
| 84327 | [RMT] e4558 - Shredder - Grund - Necrotic Napalm AOE - Tier 1 | 9 | 18 | 9 |
| 85738 | [RMT] e4558 - Shredder - Boss - Junk Trap Line AE - Tier 1 | 7 | 14 | 11 |
| 84326 | [RMT] e4558 - Shredder - Grund - Projectile Proxy - Tier 1 | 9 | 9 | 6 |
| 77715 | [RMT] e4558 - Shredder - Floating - Lift Up - Tier 1 | 12 | 8 | 8 |


### Robomination (normal): killed in 5:35, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 5:35 | 0.0% | 0 | 19 | maze started_1 @45.1s, maze over_eye_dead @90.9s, maze started_2 @151.5s, maze over_eye_dead @178.6s, challenge 5349 failed @256.8s, boss_down robomination @335.4s, ENCOUNTER defeated @335.4s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 1039 | 348584 | 3291 | 3291 | 0 |
| tank x1 | Warrior | 734 | 246310 | 3207 | 3207 | 0 |
| healer x2 | Esper | 1020 | 684014 | 7999 | 7999 | 0 |
| healer x2 | Medic | 2206 | 1480254 | 8174 | 8174 | 0 |
| healer x1 | Spellslinger | 941 | 315579 | 0 | 0 | 0 |
| dps x3 | Engineer | 848 | 853235 | 23386 | 20278 | 0 |
| dps x2 | Esper | 1055 | 708076 | 23611 | 23611 | 0 |
| dps x3 | Spellslinger | 1071 | 1078033 | 77742 | 72673 | 0 |
| dps x3 | Stalker | 1195 | 1202431 | 25892 | 25892 | 0 |
| dps x2 | Warrior | 982 | 658567 | 1254 | 1254 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 82.8% | 0.0 m |
| 1:00 | 20 / 20 | 75.0% | 0.0 m |
| 1:30 | 20 / 20 | 75.0% | 0.0 m |
| 2:00 | 20 / 20 | 68.7% | 0.0 m |
| 2:30 | 20 / 20 | 50.9% | 0.0 m |
| 3:00 | 20 / 20 | 50.0% | 0.0 m |
| 3:30 | 20 / 20 | 40.4% | 0.0 m |
| 4:00 | 20 / 20 | 32.1% | 21.4 m |
| 4:30 | 20 / 20 | 24.8% | 21.4 m |
| 5:00 | 20 / 20 | 16.1% | 43.8 m |
| 5:30 | 20 / 20 | 0.6% | 43.8 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 84119 | [RMT] Robomination - Cannon Arm DoT Aura - Tier 1 | 35 | 47 | 5 |
| 87283 | [RMT] Trash - Bilge Slank - Rush - Tier 1 | 9 | 9 | 3 |
| 83825 | [RMT] Robomination - Cannon Arm - Cannon Fire - Tier 1 | 4 | 8 | 6 |
| 83941 | [RMT] Robomination - Player Vomit - Tier 1 | 6 | 8 | 7 |
| 87316 | [RMT] Trash - Slimesucker - Sticky Slime - Tier 1 | 10 | 8 | 8 |
| 75618 | [RMT] Robomination - Laser - Base - Tier 1 | 6 | 6 | 5 |
| 87315 | [RMT] Trash - Slimesucker - GTAE - Tier 1 | 4 | 4 | 2 |
| 84118 | [RMT] Robomination - Cannon Arm DoT - Tier 1 | 3 | 3 | 3 |
| 75666 | [RMT] Robomination - Flail Arm - Seismic Smash - Tier 1 | 1 | 1 | 1 |


### Chief Engineer Wilbargh and Head Engineer Orvulgh (normal): killed in 6:03, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 6:03 | 0.0% | 0 | 0 | rocket_jump platform_2 @40.2s, rocket_jump platform_3 @80.1s, rocket_jump platform_4 @119.9s, rocket_jump platform_1 @160.1s, rocket_jump platform_2 @199.9s, rocket_jump platform_3 @240.1s, rocket_jump platform_4 @280.3s, rocket_jump platform_1 @320.0s, rocket_jump platform_2 @360.2s, ENCOUNTER defeated @363.9s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 1656 | 602551 | 44347 | 44347 | 0 |
| tank x1 | Warrior | 1157 | 420936 | 44293 | 44293 | 0 |
| healer x2 | Esper | 1394 | 1015126 | 11886 | 11886 | 0 |
| healer x2 | Medic | 4152 | 3022387 | 75084 | 75084 | 0 |
| healer x1 | Spellslinger | 1087 | 395728 | 7194 | 7194 | 0 |
| dps x3 | Engineer | 836 | 912914 | 13365 | 13365 | 0 |
| dps x2 | Esper | 1767 | 1286339 | 14777 | 14777 | 0 |
| dps x3 | Spellslinger | 1318 | 1439290 | 47601 | 46738 | 0 |
| dps x3 | Stalker | 1512 | 1650889 | 119198 | 119198 | 0 |
| dps x2 | Warrior | 993 | 722544 | 91488 | 91488 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 90.6% | 29.0 m |
| 1:00 | 20 / 20 | 81.7% | 31.7 m |
| 1:30 | 20 / 20 | 70.6% | 39.0 m |
| 2:00 | 20 / 20 | 60.7% | 48.6 m |
| 2:30 | 20 / 20 | 53.0% | 55.6 m |
| 3:00 | 20 / 20 | 44.6% | 58.9 m |
| 3:30 | 20 / 20 | 35.7% | 61.7 m |
| 4:00 | 20 / 20 | 28.3% | 75.4 m |
| 4:30 | 20 / 20 | 20.7% | 83.2 m |
| 5:00 | 20 / 20 | 14.0% | 97.4 m |
| 5:30 | 20 / 20 | 7.1% | 87.8 m |
| 6:00 | 20 / 20 | 0.8% | 106.6 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 83812 | [RMT] e4550 - Engineers - Hammer - Liquidate - Tier 1 | 48 | 230 | 20 |
| 75313 | [RMT] e4550 - Engineers - Hammer - Crush - AA 1 - Tier 1 | 36 | 164 | 20 |
| 75227 | [RMT] e4550 - Engineers - Vent - Fire - Tier 1 | 9 | 9 | 8 |


### Mordechai Redmoon (normal): killed in 5:55, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 5:55 | 0.0% | 0 | 3 | airlock opened_1 @38.6s, airlock closed_0_lost @58.7s, airlock opened_2 @134.5s, airlock closed_0_lost @154.6s, airlock opened_3 @228.3s, airlock closed_0_lost @248.4s, airlock opened_4 @309.4s, airlock closed_0_lost @329.4s, boss_down mordechai_redmoon @355.4s, ENCOUNTER defeated @355.4s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 971 | 345261 | 55827 | 55827 | 0 |
| tank x1 | Warrior | 667 | 236989 | 81178 | 81178 | 0 |
| healer x2 | Esper | 245 | 174266 | 122224 | 122224 | 0 |
| healer x2 | Medic | 312 | 222147 | 55221 | 54991 | 0 |
| healer x1 | Spellslinger | 674 | 239566 | 78501 | 78501 | 0 |
| dps x3 | Engineer | 519 | 553667 | 55938 | 55938 | 0 |
| dps x2 | Esper | 901 | 640124 | 52049 | 52049 | 0 |
| dps x3 | Spellslinger | 888 | 946921 | 135561 | 135561 | 0 |
| dps x3 | Stalker | 1078 | 1149575 | 231578 | 231578 | 0 |
| dps x2 | Warrior | 701 | 498098 | 74178 | 72955 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.6 m |
| 0:30 | 20 / 20 | 89.3% | 9.0 m |
| 1:00 | 20 / 20 | 84.7% | 17.1 m |
| 1:30 | 20 / 20 | 74.9% | 17.1 m |
| 2:00 | 20 / 20 | 63.4% | 25.0 m |
| 2:30 | 20 / 20 | 60.0% | 25.5 m |
| 3:00 | 20 / 20 | 52.0% | 17.0 m |
| 3:30 | 20 / 20 | 41.1% | 28.8 m |
| 4:00 | 20 / 20 | 35.0% | 21.5 m |
| 4:30 | 20 / 20 | 26.8% | 21.5 m |
| 5:00 | 20 / 20 | 14.7% | 7.4 m |
| 5:30 | 20 / 20 | 9.8% | 15.3 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 75361 | [RMT] Mordechai - Auto Attack #2 - Left/Right - Tier 1 | 20 | 320 | 20 |
| 75359 | [RMT] Mordechai - Auto Attack #1 - Front/Back - Tier 1 | 30 | 288 | 20 |
| 85623 | [RMT] Mordechai - Vicious Barrage - Proxy  - Tier 1 | 166 | 177 | 18 |
| 85622 | [RMT] Mordechai - Vicious Barrage - Base - Tier 1 | 67 | 146 | 18 |
| 78026 | [RMT] Mordechai - Triple Shot - Final Shot  - Tier 1 | 30 | 130 | 20 |
| 86749 | [RMT] Mordechai - Shatter Shock - Damage - Tier 1 | 60 | 66 | 9 |
| 87620 | [RMT] Mordechai - Shatter Shock - Damage - Tier 1 | 60 | 66 | 9 |
| 86762 | [RMT] Mordechai - Shatter Shock - Cast - Tier 1 | 60 | 60 | 7 |
| 86755 | [RMT] Mordechai - Shatter Shock - Stun - Tier 1 | 46 | 46 | 8 |
| 75463 | [RMT] Mordechai - Cross Shot - Triple Shot - Tier 1 | 40 | 40 | 4 |
| 85586 | [RMT] Mordechai - Airlock Junk - Proxy - Tier 1 | 12 | 12 | 10 |
| 85645 | [RMT] Mordechai - Turret - Kinetic Discharge - GTAE Proxy - Tier 1 | 3 | 1 | 1 |


### Star-Eater the Voracious (normal): killed in 7:47, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 7:47 | 0.0% | 0 | 54 | chaos_orbs 1_spawned @76.5s, chaos_nova 11_hit @106.5s, chaos_orbs 2_spawned @156.6s, supernova started_1 @164.5s, supernova interrupted @164.9s, chaos_nova 12_hit @186.3s, chaos_orbs 3_spawned @241.2s, chaos_nova 11_hit @271.2s, supernova started_2 @299.9s, supernova interrupted @300.3s, chaos_orbs 4_spawned @326.6s, chaos_nova 11_hit @356.6s, chaos_orbs 5_spawned @411.6s, supernova started_3 @439.6s, chaos_nova 10_hit @441.6s, supernova interrupted @444.5s, boss_down star_eater @467.9s, ENCOUNTER defeated @467.9s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 2473 | 1157096 | 5755 | 4778 | 0 |
| tank x1 | Warrior | 1776 | 830962 | 4873 | 2862 | 0 |
| healer x2 | Esper | 683 | 639032 | 152186 | 150855 | 0 |
| healer x2 | Medic | 2203 | 2061996 | 166131 | 165211 | 0 |
| healer x1 | Spellslinger | 619 | 289858 | 70971 | 69789 | 0 |
| dps x3 | Engineer | 1463 | 2053155 | 193232 | 189129 | 0 |
| dps x2 | Esper | 1975 | 1848647 | 99089 | 97479 | 0 |
| dps x3 | Spellslinger | 1663 | 2335107 | 147175 | 142406 | 0 |
| dps x3 | Stalker | 2461 | 3454979 | 42276 | 32456 | 0 |
| dps x2 | Warrior | 1715 | 1605323 | 11700 | 8922 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 94.7% | 0.0 m |
| 1:00 | 20 / 20 | 88.2% | 0.0 m |
| 1:30 | 20 / 20 | 81.4% | 0.0 m |
| 2:00 | 20 / 20 | 74.8% | 0.0 m |
| 2:30 | 20 / 20 | 68.3% | 0.0 m |
| 3:00 | 20 / 20 | 61.2% | 0.0 m |
| 3:30 | 20 / 20 | 54.4% | 0.0 m |
| 4:00 | 20 / 20 | 48.8% | 0.0 m |
| 4:30 | 20 / 20 | 41.7% | 0.0 m |
| 5:00 | 20 / 20 | 35.0% | 0.0 m |
| 5:30 | 20 / 20 | 28.4% | 0.0 m |
| 6:00 | 20 / 20 | 22.1% | 0.0 m |
| 6:30 | 20 / 20 | 15.7% | 0.0 m |
| 7:00 | 20 / 20 | 9.6% | 0.0 m |
| 7:30 | 20 / 20 | 3.8% | 0.0 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 85445 | [RMT] e4556 - Bosun Octog - Shred - BEAX - Tier 1 | 44 | 246 | 11 |
| 87871 | [RMT] Trash - Deck - Rocket Aura - Tier 1 | 92 | 211 | 20 |
| 85447 | [RMT] e4556 - Bosun Octog - Hookshot - BEAX - Tier 1 | 17 | 17 | 8 |
| 86791 | [RMT] e4556 - Bosun Octog - Noxious Ink - Aura - Scaling - Tier 1 | 11 | 9 | 7 |
| 2605 | [AUTO-ATTACK](ct) Humanoid Shared Claws - Auto-Attack #1 - Tier 1 | 6 | 6 | 5 |
| 85544 | [RMT] e4556 - Bosun Octog - Flamethrower - Aura - Tier 1 | 1 | 2 | 2 |
| 87159 | [RMT] e4556 - Bosun Octog - Flamethrower DOT - Tier 1 | 2 | 1 | 1 |


### Starmap (Navigation Core) (normal): killed in 6:36, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 6:36 | 0.0% | 0 | 0 | flight asteroid @25.5s, impact asteroid @38.6s, challenge 5353 failed @38.6s, flight ender @51.4s, flight asteroid @51.4s, impact asteroid @64.5s, flight asteroid @77.3s, impact asteroid @90.4s, flight asteroid @103.6s, solar_event planet_66166 @103.6s, flight ender @129.5s, flight asteroid @129.5s, impact ender @151.7s, flight asteroid @155.4s, flight asteroid @181.3s, flight ender @207.6s, flight asteroid @207.6s, solar_event planet_66165 @216.6s, impact asteroid @224.0s, flight asteroid @233.5s, flight asteroid @259.4s, impact asteroid @266.8s, impact asteroid @273.4s, flight ender @285.3s, flight asteroid @285.3s, impact asteroid @298.9s, flight asteroid @311.3s, flight asteroid @337.3s, impact ender @338.1s, solar_event planet_66155 @349.2s, impact asteroid @356.2s, impact asteroid @359.1s, flight ender @363.3s, flight asteroid @363.3s, flight asteroid @389.2s, impact ender @395.4s, boss_down starmap @396.2s, ENCOUNTER defeated @396.2s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 1978 | 783702 | 33173 | 31239 | 0 |
| tank x1 | Warrior | 1268 | 502328 | 31666 | 29676 | 0 |
| healer x2 | Esper | 974 | 772124 | 23500 | 22913 | 0 |
| healer x2 | Medic | 3091 | 2450058 | 38973 | 38973 | 0 |
| healer x1 | Spellslinger | 389 | 154268 | 6940 | 6940 | 0 |
| dps x3 | Engineer | 888 | 1056316 | 90757 | 81603 | 0 |
| dps x2 | Esper | 1384 | 1096979 | 78805 | 72363 | 0 |
| dps x3 | Spellslinger | 1265 | 1504509 | 103612 | 99980 | 0 |
| dps x3 | Stalker | 1882 | 2238422 | 146579 | 140204 | 0 |
| dps x2 | Warrior | 1264 | 1002062 | 68969 | 61548 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 93.5% | 0.0 m |
| 1:00 | 20 / 20 | 85.9% | 0.0 m |
| 1:30 | 20 / 20 | 78.2% | 0.0 m |
| 2:00 | 20 / 20 | 70.4% | 0.0 m |
| 2:30 | 20 / 20 | 62.5% | 0.0 m |
| 3:00 | 20 / 20 | 55.3% | 0.0 m |
| 3:30 | 20 / 20 | 46.8% | 0.0 m |
| 4:00 | 20 / 20 | 38.7% | 0.0 m |
| 4:30 | 20 / 20 | 31.6% | 0.0 m |
| 5:00 | 20 / 20 | 24.5% | 0.0 m |
| 5:30 | 20 / 20 | 16.6% | 0.0 m |
| 6:00 | 20 / 20 | 9.3% | 0.0 m |
| 6:30 | 20 / 20 | 1.4% | 0.0 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 84298 | [RMT] Starmap - Solar Winds - Cast - Tier 1 | 22 | 440 | 20 |
| 75728 | [RMT] Starmap - Deep Impact - Base - Tier 1 | 12 | 201 | 20 |
| 87546 | [RMT] Starmap - Sun - Kill Planet - Death Beam - Tier 1 | 100 | 100 | 5 |
| 84300 | [RMT] Starmap - Solar Flare - Tier 1 | 19 | 55 | 18 |
| 87136 | [RMT] Starmap - Debris Cluster - Tier 1 | 15 | 37 | 17 |
| 87541 | [RMT] Starmap - Pulsar - TAE Damage - Tier 1 | 13 | 26 | 19 |
| 87542 | [RMT] Starmap - Pulsar - Missile Proxy - Tier 1 | 13 | 26 | 19 |
| 84305 | [RMT] Starmap - Radiation Burn - Tier 1 | 18 | 10 | 6 |
| 87545 | [RMT] Starmap - Sun - Kill Planet - Planet Detector - Tier 1 | 3 | 5 | 5 |
| 87547 | [RMT] Starmap - Sun - Kill Planet - Base - Tier 1 | 3 | 5 | 5 |


### Laveka the Dark-Hearted (normal): killed in 5:35, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 5:35 | 0.0% | 0 | 61 | barrier started_1 @59.7s, barrier over_cleared @74.5s, barrier started_2 @120.8s, barrier over_timeout @165.8s, barrier started_3 @227.1s, barrier over_timeout @271.9s, boss_down laveka @335.2s, ENCOUNTER defeated @335.2s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 4760 | 1595455 | 76825 | 76825 | 0 |
| tank x1 | Warrior | 4060 | 1360888 | 22742 | 22742 | 0 |
| healer x2 | Esper | 3442 | 2307854 | 20031 | 20031 | 0 |
| healer x2 | Medic | 16298 | 10926417 | 69695 | 69695 | 0 |
| healer x1 | Spellslinger | 3355 | 1124602 | 7893 | 7893 | 0 |
| dps x3 | Engineer | 5044 | 5071994 | 64748 | 41516 | 0 |
| dps x2 | Esper | 6617 | 4436002 | 24459 | 24459 | 0 |
| dps x3 | Spellslinger | 4382 | 4407016 | 56070 | 56070 | 0 |
| dps x3 | Stalker | 5054 | 5082230 | 184858 | 184858 | 0 |
| dps x2 | Warrior | 4031 | 2703011 | 70734 | 70734 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 88.5% | 22.1 m |
| 1:00 | 20 / 20 | 75.0% | 21.2 m |
| 1:30 | 20 / 20 | 67.0% | 25.5 m |
| 2:00 | 20 / 20 | 50.2% | 25.5 m |
| 2:30 | 20 / 20 | 50.0% | 33.8 m |
| 3:00 | 20 / 20 | 44.9% | 39.3 m |
| 3:30 | 20 / 20 | 32.1% | 41.9 m |
| 4:00 | 20 / 20 | 25.0% | 41.9 m |
| 4:30 | 20 / 20 | 25.0% | 47.3 m |
| 5:00 | 20 / 20 | 13.4% | 46.8 m |
| 5:30 | 20 / 20 | 2.5% | 52.9 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 75577 | [RMT] Laveka - Ghost AOE - Tier 1 | 417 | 1810 | 20 |
| 75550 | [RMT] Laveka - Distributed Damage - GTAE Proxy - Tier 1 | 7 | 80 | 20 |
| 75600 | [RMT] Laveka - Gorg Skeleton - Breath - Tier 1 | 15 | 29 | 14 |
| 75524 | [RMT] Laveka - Essence Void - Tier 1 | 8 | 28 | 12 |
| 75608 | [RMT] Laveka - Absorb Healing Debuff - Tier 1 | 71 | 23 | 14 |
| 75610 | [RMT] Laveka - Absorb Healing End Bomb - Tier 1 | 71 | 23 | 14 |
| 87789 | [RMT] Laveka - Soul Eater - Final Phase - Tier 1 | 6 | 14 | 3 |
| 75574 | [RMT] Laveka - Soulfire DoT - Tier 1 | 10 | 10 | 6 |
| 75611 | [RMT] Laveka - Gorg Skeleton - Defense Aura - Tier 1 | 6 | 5 | 4 |
| 85609 | [RMT] Laveka - Boneclaw Gaze - Tier 1 | 4 | 4 | 4 |

