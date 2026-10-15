# Encounter simulator: Genetic Archives (normal) (2026-10-15)

The raw numbers are in the JSON file of the same name (schema
`bezgelor.encounter_sim.v1`). All data is synthetic: in-process bot players (a tank,
a healer and damage dealers; groups of 20) fighting each boss in a real
zone instance on a test server. Commit `7d770218`.

Reproduce:

```bash
cd apps/bezgelor_world && SIM_ENCOUNTERS=<boss> SIM_ATTEMPTS=1 SIM_LIMIT_S=540 SIM_REPORT=<path> ../../scripts/limited.sh mix test test/encounter_sim/genetic_archives_sim_test.exs --include encounter_sim (one invocation per boss, each under 10 minutes; SIM_PREVIOUS=<a.json>,<b.json> merges them into one document)
```

## Summary

| Encounter | Boss health | Runs | Kills | Time to kill (median, range) | Wipes | Deaths | Retail reference |
|---|---|---|---|---|---|---|---|
| Dreadphage Ohmna | 5000000 | 2 | 0 | no kill | 1 | 39 | Torrent every 60 s (40 s with the Maws); leech every ~25 s (RaidCore) |
| Experiment X-89 | 5792504 | 1 | 1 | 3:18 (3:18-3:18) | 0 | 11 | no enrage (running out of floor); no published kill time |
| Kuralak the Defiler | 10150603 | 1 | 1 | 6:21 (6:21-6:21) | 0 | 1 | 16-egg enrage: the fifth Cultivate, 73 + 4 x 66 = 337 s into phase 2 (RaidCore) |
| Phage Maw | 8258275 | 1 | 1 | 6:02 (6:02-6:02) | 0 | 0 | bomb waves 20/49/78 s, timeout 104 s, air phase 45 s (RaidCore) |
| Phageborn Convergence | 12671577 | 1 | 1 | 6:13 (6:13-6:13) | 0 | 0 | midphase at 87 s then every 60 s, 29.5 s each; Equalize 31.5 s then 37 s (RaidCore) |
| Phagetech Prototypes | 3825775 | 1 | 1 | 6:02 (6:02-6:02) | 0 | 0 | berserk at 585 s (RaidCore) |

- Bots: a 20-player raid (EncounterSim.Raid.composition(20, healers: 5)): 2 tanks, 5 healers (Medic, Esper, Spellslinger), 13 damage dealers of every class; level 50 in dungeon gear (attunement runs through the veteran dungeons), unlimited resources.
- Each boss is pulled fresh in its own instance (for Ohmna the four Malfunctioning minibosses are killed first: the seal).
- Boss numbers are the encounter tuning in genetic-archives.json; cadences are guesses where RaidCore gives none (docs/raids/genetic-archives.md).
- The Phageborn Convergence ran with its four bosses at 2,500,000 each (SIM_MEMBER_HEALTH; the data has it now) and the raid stepping out of the Leader's channelled cones; Dreadphage Ohmna at 5,000,000 and 3,000,000 (SIM_HEALTHS) and was not killed at either (nor at 7,000,000); the other four bosses' runs are those of the 2026-10-12 report (commits 6408e7cc and cb28f428).

## Runs

### Experiment X-89 (normal): killed in 3:18, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 3:18 | 0.0% | 11 | 36 | platform_destroyed corruption_globule @19.8s, platform_destroyed shockwave @24.0s, platform_destroyed corruption_globule @35.0s, platform_destroyed shockwave @35.8s, platform_fall player_fell @35.8s, challenge 2572 failed @35.8s, platform_destroyed strain_bomb @40.0s, platform_destroyed corruption_globule @49.8s, platform_fall player_fell @51.0s, platform_destroyed corruption_globule @64.9s, platform_fall player_fell @66.2s, platform_destroyed shockwave @72.2s, platform_destroyed corruption_globule @80.1s, platform_fall player_fell @80.9s, platform_destroyed corruption_globule @95.1s, platform_fall player_fell @95.9s, platform_destroyed shockwave @98.4s, platform_destroyed corruption_globule @110.0s, platform_fall player_fell @111.3s, platform_destroyed shockwave @122.5s, platform_destroyed corruption_globule @125.0s, platform_destroyed corruption_globule @139.8s, platform_destroyed corruption_globule @154.7s, platform_destroyed shockwave @159.7s, platform_destroyed corruption_globule @170.0s, platform_destroyed shockwave @182.4s, platform_destroyed corruption_globule @184.9s, platform_fall player_fell @186.1s, platform_fall player_fell @186.1s, platform_fall player_fell @186.1s, platform_fall player_fell @186.1s, platform_fall player_fell @186.1s, platform_destroyed shockwave @194.4s, ENCOUNTER defeated @198.1s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 0 | 0 | 0 | 0 | 0 |
| tank x1 | Warrior | 0 | 0 | 0 | 0 | 0 |
| healer x2 | Esper | 1958 | 775783 | 84531 | 38531 | 1 |
| healer x2 | Medic | 3054 | 1210194 | 90596 | 44596 | 1 |
| healer x1 | Spellslinger | 1056 | 209171 | 93301 | 47301 | 1 |
| dps x3 | Engineer | 1549 | 920590 | 169269 | 77269 | 2 |
| dps x2 | Esper | 3018 | 1196086 | 177988 | 131988 | 1 |
| dps x3 | Spellslinger | 1239 | 736412 | 255155 | 209155 | 1 |
| dps x3 | Stalker | 864 | 513764 | 226484 | 88484 | 3 |
| dps x2 | Warrior | 570 | 226148 | 133641 | 87641 | 1 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.1 m |
| 0:30 | 20 / 20 | 80.3% | 8.0 m |
| 1:00 | 18 / 20 | 60.4% | 21.6 m |
| 1:30 | 16 / 20 | 42.3% | 37.0 m |
| 2:00 | 14 / 20 | 27.2% | 47.0 m |
| 2:30 | 14 / 20 | 14.9% | 55.8 m |
| 3:00 | 14 / 20 | 4.1% | 70.6 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 47271 | [GA] e410 - Strain Mauler - Shattering Shockwave - Base - Tier 1 | 49 | 183 | 15 |
| 60837 | [GA] e410 - Strain Mauler - Corruption Globule - Highlighter - Channel - Tier 1 | 45 | 120 | 18 |
| 60859 | [GA] e410 - Strain Mauler - Corruption Globule - Highlighter - 1000ms - Tier 1 | 102 | 100 | 18 |
| 47469 | [GA] e410 - Strain Mauler - Platform AE - Tier 1 | 9 | 85 | 18 |
| 47285 | [GA] e410 - Strain Mauler - Strain Bomb - Base - Tier 1 | 5 | 80 | 18 |
| 47316 | [GA] e410 - Strain Mauler - Corruption Globule - Proxy  - Tier 1 | 14 | 47 | 18 |
| 47332 | [GA] e410 - Strain Mauler - Repugnant Spew - Debuff Proxy - Tier 1 | 43 | 43 | 10 |
| 47350 | [GA] e410 - Strain Mauler - Repugnant Spew - Channeled Proxy - Tier 1 | 15 | 43 | 10 |
| 47277 | [GA] e410 - Strain Mauler - Shattering Shockwave - Proxy - Tier 1 | 4 | 7 | 7 |
| 60903 | [GA] e410 - Strain Mauler - Shattering Shockwave - Highlighter - Proxies - Tier 1 | 7 | 7 | 7 |
| 47351 | [GA] e410 - Strain Mauler - Repugnant Spew - Base - Tier 1 | 2 | 6 | 5 |
| 47286 | [GA] e410 - Strain Mauler - Strain Bomb - Proxy - Tier 1 | 4 | 4 | 4 |


### Kuralak the Defiler (normal): killed in 6:21, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 6:21 | 0.0% | 1 | 16 | vanish hidden @4.5s, vanish interrupted @7.4s, challenge 2498 failed @11.2s, vanish hidden @51.7s, vanish interrupted @54.6s, phase_two started @55.4s, dna_siphon interrupted @92.5s, cultivate 1_eggs @128.3s, cocoon freed @138.5s, dna_siphon interrupted @180.6s, cultivate 2_eggs @194.2s, cocoon freed @198.8s, cocoon freed @201.3s, cultivate 4_eggs @260.2s, cocoon freed @270.7s, cocoon freed @270.7s, cocoon freed @270.7s, dna_siphon interrupted @271.1s, cocoon freed @272.7s, cultivate 8_eggs @326.3s, cocoon freed @332.2s, cocoon freed @332.2s, cocoon freed @334.2s, cocoon freed @336.7s, cocoon freed @336.7s, cocoon freed @337.1s, cocoon freed @337.5s, cocoon burst @342.5s, challenge 2573 failed @342.5s, dna_siphon interrupted @357.4s, ENCOUNTER defeated @381.4s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 2072 | 790437 | 28915 | 28915 | 0 |
| tank x1 | Warrior | 1090 | 415616 | 70850 | 70204 | 0 |
| healer x2 | Esper | 662 | 505361 | 64372 | 64372 | 0 |
| healer x2 | Medic | 948 | 723044 | 94551 | 48551 | 1 |
| healer x1 | Spellslinger | 270 | 102999 | 57911 | 57911 | 0 |
| dps x3 | Engineer | 1847 | 2113110 | 120180 | 120180 | 0 |
| dps x2 | Esper | 2661 | 2030468 | 143350 | 139613 | 0 |
| dps x3 | Spellslinger | 1196 | 1369197 | 115159 | 115159 | 0 |
| dps x3 | Stalker | 1955 | 2237449 | 57766 | 57766 | 0 |
| dps x2 | Warrior | 935 | 713473 | 47877 | 44795 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 82.8% | 14.5 m |
| 1:00 | 20 / 20 | 67.6% | 5.3 m |
| 1:30 | 20 / 20 | 59.0% | 35.2 m |
| 2:00 | 20 / 20 | 49.8% | 35.2 m |
| 2:30 | 20 / 20 | 46.1% | 63.2 m |
| 3:00 | 20 / 20 | 40.5% | 76.0 m |
| 3:30 | 20 / 20 | 34.2% | 88.7 m |
| 4:00 | 20 / 20 | 28.0% | 83.8 m |
| 4:30 | 20 / 20 | 23.3% | 83.8 m |
| 5:00 | 20 / 20 | 15.6% | 88.5 m |
| 5:30 | 20 / 20 | 10.3% | 95.8 m |
| 6:00 | 19 / 20 | 7.3% | 78.0 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 60623 | [GA] e412 - Genetic Architect - Outbreak - Tier 1 | 14 | 180 | 20 |
| 57729 | [GA] e412 - Vileness GTAE - Genetic Architect - Tier 1 | 68 | 92 | 18 |
| 56649 | [GA] e412 - Genetic Architect - Chromosome Corruption - Base - Tier 1 | 22 | 22 | 8 |
| 56589 | [GA] e412 - Genetic Architect - DNA Siphon (Tank) Base - Tier 1 | 13 | 13 | 2 |
| 56650 | [GA] e412 - Genetic Architect - Chromosome Corruption - Target Proxy - Tier 1 | 11 | 11 | 8 |
| 56652 | [GA] e412 - Genetic Architect - Chromosome Corruption - Buff Proxy - Tier 1 | 11 | 11 | 8 |
| 60366 | [GA] e412 - Genetic Architect - Tainted Ventilation - Tier 1 | 10 | 4 | 3 |
| 71952 | [GA] e412 - Genetic Architect - Challenge Fail (2498) - Tier 1 | 11 | 4 | 3 |


### Phagetech Prototypes (normal): killed in 6:02, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 6:02 | 0.0% | 0 | 51 | power_up augmentor @20.3s, challenge 2604 failed @21.1s, power_up protector @80.0s, power_up fabricator @140.1s, power_up commander @200.2s, power_up augmentor @260.2s, bot_destroyed augmentor @293.5s, power_up protector @293.5s, bot_destroyed protector @308.0s, power_up fabricator @308.0s, power_up commander @320.1s, bot_destroyed commander @335.1s, bot_destroyed fabricator @362.6s, ENCOUNTER defeated @362.6s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 2928 | 1061841 | 65950 | 65950 | 0 |
| tank x1 | Warrior | 1495 | 541974 | 72055 | 72055 | 0 |
| healer x2 | Esper | 2355 | 1707767 | 139805 | 139805 | 0 |
| healer x2 | Medic | 3211 | 2328986 | 207469 | 207469 | 0 |
| healer x1 | Spellslinger | 1333 | 483519 | 78573 | 78573 | 0 |
| dps x3 | Engineer | 2848 | 3098167 | 237321 | 235854 | 0 |
| dps x2 | Esper | 4307 | 3123594 | 167591 | 167414 | 0 |
| dps x3 | Spellslinger | 1911 | 2078747 | 242998 | 242998 | 0 |
| dps x3 | Stalker | 2744 | 2985084 | 196479 | 196479 | 0 |
| dps x2 | Warrior | 1473 | 1068334 | 133211 | 132306 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 64.0% | 30.1 m |
| 1:00 | 20 / 20 | 57.9% | 30.1 m |
| 1:30 | 20 / 20 | 50.1% | 28.9 m |
| 2:00 | 20 / 20 | 50.1% | 28.9 m |
| 2:30 | 20 / 20 | 50.1% | 39.9 m |
| 3:00 | 20 / 20 | 50.1% | 40.5 m |
| 3:30 | 20 / 20 | 48.5% | 45.2 m |
| 4:00 | 20 / 20 | 41.4% | 45.8 m |
| 4:30 | 20 / 20 | 28.6% | 41.8 m |
| 5:00 | 20 / 20 | 20.2% | 44.1 m |
| 5:30 | 20 / 20 | 7.5% | 50.0 m |
| 6:00 | 20 / 20 | 3.0% | 56.8 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 59723 | [GA] e413 - Protector Bot - Pulse Wave Knockback - Tier 1 | 32 | 480 | 19 |
| 59709 | [GA] e413 - Fabricator Bot - Destructo Bot - Self Destruct - Tier 1 | 6 | 90 | 20 |
| 2605 | [AUTO-ATTACK](ct) Humanoid Shared Claws - Auto-Attack #1 - Tier 1 | 49 | 74 | 13 |
| 2607 | [AUTO-ATTACK](ct) Humanoid Shared Claws - Auto-Attack #2 - Tier 1 | 48 | 66 | 12 |
| 64840 | [GA] e413 - Augmentor #1 - Drill Telegraph - DMG Proxy - Tier 1 | 14 | 56 | 17 |
| 64839 | [GA] e413 - Augmentor #1 - Drill Telegraph - Tier 1 | 24 | 24 | 8 |
| 59662 | [GA] e413 - 4Bots - Command Bot - Pound Tank - Tier 1 | 22 | 22 | 2 |
| 66475 | [GA] e413 - Ghobots - Protector - Black Hole - Tier 2 | 4 | 19 | 9 |
| 66487 | [GA] e413 - Ghobots - Fabricator Basketball Damage Proxy - Tier 1 | 16 | 3 | 3 |
| 66646 | [GA] e413 - Ghobots - Command Break the Chain - Tier 1 | 2 | 2 | 2 |
| 66635 | [GA] e413 - Phase Realm - Buff - Tier 1 | 2 | 1 | 1 |


### Phage Maw (normal): killed in 6:02, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 6:02 | 0.0% | 0 | 59 | augmented_shield destroyed @0.0s, air_phase started @104.0s, challenge 2499 failed @134.2s, crater all_shielded @156.6s, detonation_bombs 1_detonated @260.8s, air_phase started @260.8s, crater all_shielded @313.4s, ENCOUNTER defeated @362.8s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 1149 | 416849 | 11939 | 11939 | 0 |
| tank x1 | Warrior | 580 | 210428 | 7778 | 7778 | 0 |
| healer x2 | Esper | 2592 | 1880652 | 14138 | 14138 | 0 |
| healer x2 | Medic | 4163 | 3020624 | 63350 | 63350 | 0 |
| healer x1 | Spellslinger | 1161 | 421353 | 7020 | 7020 | 0 |
| dps x3 | Engineer | 1886 | 2053503 | 37074 | 37074 | 0 |
| dps x2 | Esper | 2968 | 2153409 | 35355 | 35355 | 0 |
| dps x3 | Spellslinger | 1165 | 1268536 | 40142 | 40142 | 0 |
| dps x3 | Stalker | 1174 | 1278312 | 32258 | 32258 | 0 |
| dps x2 | Warrior | 541 | 392596 | 22202 | 22202 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 84.6% | 13.8 m |
| 1:00 | 20 / 20 | 76.2% | 30.5 m |
| 1:30 | 20 / 20 | 67.7% | 34.3 m |
| 2:00 | 20 / 20 | 63.2% | 34.3 m |
| 2:30 | 20 / 20 | 63.2% | 34.3 m |
| 3:00 | 20 / 20 | 43.2% | 34.3 m |
| 3:30 | 20 / 20 | 37.9% | 35.8 m |
| 4:00 | 20 / 20 | 33.4% | 46.4 m |
| 4:30 | 20 / 20 | 27.7% | 42.1 m |
| 5:00 | 20 / 20 | 27.7% | 42.1 m |
| 5:30 | 20 / 20 | 10.7% | 42.1 m |
| 6:00 | 20 / 20 | 0.4% | 28.8 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 56532 | [GA] e411 - Metal Maw - Plasma Flower- Proxy - Tier 1 | 51 | 108 | 20 |
| 56517 | [GA] e411 - Metal Maw - Bombardment - Tier 1 | 3 | 44 | 20 |
| 2605 | [AUTO-ATTACK](ct) Humanoid Shared Claws - Auto-Attack #1 - Tier 1 | 25 | 25 | 4 |
| 2607 | [AUTO-ATTACK](ct) Humanoid Shared Claws - Auto-Attack #2 - Tier 1 | 25 | 25 | 7 |
| 56531 | [GA] e411 - Metal Maw - Plasma Flowers - Base - Tier 1 | 12 | 12 | 8 |
| 58702 | [GA] e411 - Metal Maw - Obliterate - Cast - Tier 1 | 10 | 10 | 3 |
| 60437 | [GA] e411 - Metal Maw - Laser Blast - Base - Tier 1 | 4 | 4 | 3 |
| 71071 | [GA] e411 - Metal Maw - Laser Blast - Missile Proxy - Tier 1 | 4 | 2 | 2 |


### Phageborn Convergence (normal): killed in 6:13, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 6:13 | 0.0% | 0 | 17 | midphase started_tank @87.4s, midphase megacast_completed_tank @116.8s, challenge 2501 failed @116.8s, midphase started_dps @147.1s, midphase solved_dps @156.2s, midphase moment_of_opportunity @176.7s, midphase started_healer @207.1s, midphase solved_healer @224.0s, midphase moment_of_opportunity @236.8s, midphase started_leader @267.1s, midphase megacast_completed_leader @296.8s, boss_defeated leader @318.1s, boss_defeated healer @321.5s, end_phase started @321.5s, midphase started_tank @327.2s, boss_defeated tank @335.5s, midphase moment_of_opportunity @356.8s, boss_defeated dps @373.9s, ENCOUNTER defeated @373.9s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 1246 | 465883 | 141514 | 141514 | 0 |
| tank x1 | Warrior | 978 | 365588 | 113573 | 113573 | 0 |
| healer x2 | Esper | 1123 | 839740 | 185633 | 185633 | 0 |
| healer x2 | Medic | 3530 | 2639770 | 240008 | 240008 | 0 |
| healer x1 | Spellslinger | 944 | 352906 | 37369 | 37369 | 0 |
| dps x3 | Engineer | 910 | 1020536 | 215324 | 215324 | 0 |
| dps x2 | Esper | 1474 | 1102930 | 143774 | 143774 | 0 |
| dps x3 | Spellslinger | 1203 | 1349809 | 242254 | 242254 | 0 |
| dps x3 | Stalker | 1397 | 1566660 | 390001 | 390001 | 0 |
| dps x2 | Warrior | 922 | 689733 | 240009 | 240009 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 100.0% | 0.0 m |
| 1:00 | 20 / 20 | 100.0% | 0.0 m |
| 1:30 | 20 / 20 | 100.0% | 0.0 m |
| 2:00 | 20 / 20 | 100.0% | 0.0 m |
| 2:30 | 20 / 20 | 100.0% | 0.0 m |
| 3:00 | 20 / 20 | 100.0% | 0.0 m |
| 3:30 | 20 / 20 | 100.0% | 0.0 m |
| 4:00 | 20 / 20 | 100.0% | 0.0 m |
| 4:30 | 20 / 20 | 100.0% | 0.0 m |
| 5:00 | 20 / 20 | 100.0% | 0.0 m |
| 5:30 | 20 / 20 | 100.0% | 0.0 m |
| 6:00 | 20 / 20 | 100.0% | 6.4 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 57743 | [GA] TMNS - DPS - AOE - Tier 1 | 110 | 561 | 20 |
| 57862 | [GA] TMNS - DPS - Leap - Tier 1 | 36 | 153 | 17 |
| 59720 | [GA] TMNS - Leader - Piercing Vision - Damage - Tier 1 | 493 | 135 | 15 |
| 58424 | [GA] TMNS - Leader - Essence Rot - PPAE 1 - Tier 1 | 847 | 110 | 9 |
| 59686 | [GA] TMNS - Leader - Essence Rot - Damage Proxy - Tier 1 | 475 | 110 | 9 |
| 56877 | [GA] TMNS - Tank - Distributed Damage - Base - BEAX - Tier 1 | 26 | 65 | 15 |
| 56634 | [GA] TMNS - Tank - Knock Away - Tier 1 | 24 | 63 | 16 |
| 76817 | [GA] TMNS - Tank - Distributed Damage - Proxy - BEAX - Tier 1 | 9 | 33 | 14 |
| 56602 | [GA] TMNS - Tank - Aura - Defense Buff - Reinforced Form - Tier 1 | 1 | 20 | 20 |
| 57630 | [GA] TMNS - Healer - DOT (Apply) - Tier 1 | 7 | 16 | 13 |
| 60399 | [GA] TMNS - Leader - Piercing Vision - Base - Tier 1 | 5 | 11 | 9 |
| 58423 | [GA] TMNS - Leader - Essence Rot - Target Ally - Base - Tier 1 | 9 | 9 | 7 |


### Dreadphage Ohmna (normal): wiped, 1 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | wiped | 8:48 | 27.2% | 20 | 30 | submerge started @33.2s, gene_splice 1_eaten @53.3s, gene_splice 1_eaten @55.3s, submerge started @130.6s, gene_splice 1_eaten @150.6s, challenge 2577 failed @242.2s, power_core drained @270.4s, challenge 2502 failed @270.4s, power_core drained @337.5s, power_core drained @424.5s, power_core drained @436.3s, ENCOUNTER reset @528.0s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 1138 | 601385 | 72273 | 26273 | 1 |
| tank x1 | Warrior | 765 | 404381 | 158406 | 112406 | 1 |
| healer x2 | Esper | 495 | 523829 | 225144 | 133144 | 2 |
| healer x2 | Medic | 1990 | 2103861 | 189118 | 97118 | 2 |
| healer x1 | Spellslinger | 536 | 283540 | 52309 | 6309 | 1 |
| dps x3 | Engineer | 504 | 799547 | 197871 | 59871 | 3 |
| dps x2 | Esper | 759 | 802055 | 128450 | 36450 | 2 |
| dps x3 | Spellslinger | 626 | 992907 | 227027 | 89027 | 3 |
| dps x3 | Stalker | 563 | 892833 | 203523 | 65523 | 3 |
| dps x2 | Warrior | 519 | 549041 | 180572 | 88572 | 2 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 88.2% | 21.9 m |
| 1:00 | 20 / 20 | 88.1% | 21.9 m |
| 1:30 | 20 / 20 | 77.7% | 26.4 m |
| 2:00 | 20 / 20 | 68.4% | 27.0 m |
| 2:30 | 20 / 20 | 65.0% | 27.0 m |
| 3:00 | 20 / 20 | 58.4% | 29.1 m |
| 3:30 | 20 / 20 | 48.1% | 29.1 m |
| 4:00 | 20 / 20 | 41.2% | 42.3 m |
| 4:30 | 16 / 20 | 39.8% | 19.7 m |
| 5:00 | 16 / 20 | 38.0% | 8.1 m |
| 5:30 | 16 / 20 | 35.7% | 21.4 m |
| 6:00 | 16 / 20 | 32.9% | 21.4 m |
| 6:30 | 6 / 20 | 32.3% | 43.2 m |
| 7:00 | 6 / 20 | 32.3% | 42.5 m |
| 7:30 | 4 / 20 | 31.7% | 38.7 m |
| 8:00 | 4 / 20 | 30.8% | 31.5 m |
| 8:30 | 1 / 20 | 27.8% | 47.4 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 47441 | [GA] e415 - Dreadphage Ohmna - Genetic Torrent - Damage AE - Tier 1 | 188 | 1729 | 19 |
| 58817 | [GA] e415 - Dreadphage Ohmna - Platform Tentacle - Genetic Spew - Base - Tier 1 | 583 | 765 | 20 |
| 47364 | [GA] e415 Dreadphage Ohmna - Genetic Torrent - Base - Tier 1 | 13 | 155 | 20 |
| 47359 | [GA] e415 - Dreadphage Ohmna - Body Slam - Base - Tier 1 | 74 | 111 | 15 |
| 47361 | [GA] e415 - Dreadphage Ohmna - Erupt - Base - Tier 1 | 14 | 79 | 17 |
| 60925 | [GA] e415 - Dreadphage Ohmna - Devour and Consume - Base - Tier 1 | 22 | 22 | 8 |


### Dreadphage Ohmna (normal): timeout, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | timeout | 9:58 | 21.5% | 19 | 32 | challenge 2577 failed @34.1s, submerge started @129.7s, power_core drained @133.8s, challenge 2502 failed @133.8s, gene_splice 1_eaten @149.8s, submerge started @208.5s, gene_splice 1_eaten @227.4s, gene_splice 1_eaten @230.3s, power_core drained @238.9s, power_core drained @263.9s, power_core drained @388.1s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 97 | 57824 | 52806 | 6806 | 1 |
| tank x1 | Warrior | 168 | 100746 | 64428 | 18428 | 1 |
| healer x2 | Esper | 460 | 550641 | 263846 | 171846 | 2 |
| healer x2 | Medic | 650 | 778275 | 141061 | 49061 | 2 |
| healer x1 | Spellslinger | 330 | 197258 | 129372 | 83372 | 1 |
| dps x3 | Engineer | 705 | 1265680 | 238797 | 100797 | 3 |
| dps x2 | Esper | 1139 | 1363473 | 142601 | 50601 | 2 |
| dps x3 | Spellslinger | 635 | 1140093 | 189850 | 51850 | 3 |
| dps x3 | Stalker | 809 | 1452555 | 143371 | 30059 | 2 |
| dps x2 | Warrior | 483 | 578373 | 138725 | 46725 | 2 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.9 m |
| 0:30 | 20 / 20 | 91.7% | 2.4 m |
| 1:00 | 19 / 20 | 89.3% | 15.5 m |
| 1:30 | 19 / 20 | 88.3% | 17.4 m |
| 2:00 | 18 / 20 | 88.1% | 6.5 m |
| 2:30 | 18 / 20 | 87.0% | 35.4 m |
| 3:00 | 18 / 20 | 76.0% | 44.8 m |
| 3:30 | 18 / 20 | 65.0% | 38.5 m |
| 4:00 | 18 / 20 | 69.0% | 29.8 m |
| 4:30 | 18 / 20 | 68.5% | 40.1 m |
| 5:00 | 18 / 20 | 64.6% | 54.4 m |
| 5:30 | 18 / 20 | 52.0% | 58.5 m |
| 6:00 | 18 / 20 | 42.4% | 62.2 m |
| 6:30 | 13 / 20 | 40.6% | 54.4 m |
| 7:00 | 12 / 20 | 36.9% | 56.0 m |
| 7:30 | 9 / 20 | 33.7% | 68.0 m |
| 8:00 | 9 / 20 | 28.3% | 65.7 m |
| 8:30 | 6 / 20 | 26.9% | 64.3 m |
| 9:00 | 5 / 20 | 25.5% | 59.8 m |
| 9:30 | 2 / 20 | 23.5% | 67.0 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 47441 | [GA] e415 - Dreadphage Ohmna - Genetic Torrent - Damage AE - Tier 1 | 220 | 1104 | 14 |
| 58817 | [GA] e415 - Dreadphage Ohmna - Platform Tentacle - Genetic Spew - Base - Tier 1 | 242 | 422 | 16 |
| 47359 | [GA] e415 - Dreadphage Ohmna - Body Slam - Base - Tier 1 | 97 | 165 | 17 |
| 47364 | [GA] e415 Dreadphage Ohmna - Genetic Torrent - Base - Tier 1 | 14 | 107 | 20 |
| 47361 | [GA] e415 - Dreadphage Ohmna - Erupt - Base - Tier 1 | 17 | 73 | 19 |
| 60925 | [GA] e415 - Dreadphage Ohmna - Devour and Consume - Base - Tier 1 | 25 | 25 | 11 |

