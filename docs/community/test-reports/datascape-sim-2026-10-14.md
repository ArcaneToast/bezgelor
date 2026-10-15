# Encounter simulator: Datascape (normal) (2026-10-15)

The raw numbers are in the JSON file of the same name (schema
`bezgelor.encounter_sim.v1`). All data is synthetic: in-process bot players (a tank,
a healer and damage dealers; groups of 20) fighting each boss in a real
zone instance on a test server. Commit `7d770218`.

Reproduce:

```bash
cd apps/bezgelor_world && SIM_ENCOUNTERS=<boss> SIM_ATTEMPTS=1 SIM_LIMIT_S=600 SIM_REPORT=<path> ../../scripts/limited.sh mix test test/encounter_sim/datascape_sim_test.exs --include encounter_sim (a boss takes up to ten minutes; SIM_PREVIOUS=<a.json>,<b.json> merges invocations into one document)
```

## Summary

| Encounter | Boss health | Runs | Kills | Time to kill (median, range) | Wipes | Deaths | Retail reference |
|---|---|---|---|---|---|---|---|
| Avatus | 12000000 | 1 | 0 | no kill | 1 | 20 | no published kill time |
| Gloomclaw | 7000000 | 1 | 1 | 7:53 (7:53-7:53) | 0 | 0 | no published kill time |
| Maelstrom Authority | 4500000 | 1 | 1 | 5:27 (5:27-5:27) | 0 | 6 | no published kill time |
| System Daemons | 5000000 | 1 | 0 | no kill | 0 | 0 | no published kill time |
| Volatility Lattice | 9939589 | 1 | 0 | no kill | 1 | 20 | no published kill time |

- Bots: a 20-player raid (EncounterSim.Raid.composition(20, healers: 5)): 2 tanks, 5 healers (Medic, Esper, Spellslinger), 13 damage dealers of every class; level 50 in dungeon gear (attunement runs through the veteran dungeons), unlimited resources.
- Each boss is pulled fresh in its own instance (EncounterSim.Strategies.Datascape; Avatus after its sealing pairs are dead). The raid steps out of the channelled beams and stays out.
- Gloomclaw and the Maelstrom Authority were tuned by this simulation (datascape.json); the System Daemons, the Volatility Lattice and Avatus were not killed by the bot raid at any health tried, so their health is the formula x 0.45 or the retail value x 0.45, untuned (#331): the System Daemons ran at 5,000,000 each and Avatus at 12,000,000 (SIM_HEALTHS), the Lattice at its formula health. The Limbo Infomatrix and the elemental pairs were not simulated.
- Boss numbers are the encounter tuning in datascape.json; cadences are guesses where RaidCore gives none (docs/raids/datascape.md).

## Runs

### System Daemons (normal): timeout, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | timeout | 9:50 | 92.9% | 0 | 16 | system_restore healed @19.6s, power_surge interrupted @20.1s, system_restore healed @21.7s, system_restore healed @23.8s, system_restore healed @25.9s, system_restore healed @27.9s, system_restore healed @32.0s, power_surge completed @32.8s, firewall 10 @32.8s, challenge 2503 failed @32.8s, system_restore healed @35.7s, system_restore healed @39.8s, system_restore healed @41.9s, system_restore healed @46.0s, disconnect tank_sent_down @46.0s, system_restore healed @49.7s, system_restore healed @51.8s, system_restore healed @53.8s, firewall 13 @54.6s, system_restore healed @57.9s, power_surge interrupted @60.4s, system_restore healed @62.0s, system_restore healed @63.7s, system_restore healed @65.7s, system_restore healed @69.8s, power_surge completed @72.7s, firewall 23 @72.7s, system_restore healed @73.9s, system_restore healed @76.0s, system_restore healed @78.0s, system_restore healed @79.7s, system_restore healed @81.7s, system_restore healed @83.8s, firewall 26 @85.0s, system_restore healed @85.8s, system_restore healed @89.9s, system_restore healed @94.0s, system_restore healed @97.7s, system_restore healed @99.8s, power_surge interrupted @100.2s, system_restore healed @101.8s, system_restore healed @103.9s, system_restore healed @106.0s, system_restore healed @108.0s, system_restore healed @111.7s, firewall 29 @115.0s, system_restore healed @115.8s, disconnect returned @116.3s, system_restore healed @120.0s, system_restore healed @127.7s, power_surge completed @136.8s, firewall 39 @136.8s, power_surge interrupted @140.4s, system_restore healed @144.1s, firewall 42 @144.9s, system_restore healed @156.0s, system_restore healed @196.5s, system_restore healed @198.6s, system_restore healed @200.6s, system_restore healed @202.7s, system_restore healed @204.7s, system_restore healed @206.8s, power_surge interrupted @208.8s, system_restore healed @210.4s, system_restore healed @212.5s, system_restore healed @214.6s, system_restore healed @216.6s, system_restore healed @218.7s, system_restore healed @220.7s, power_surge completed @221.5s, firewall 10 @221.5s, system_restore healed @222.8s, system_restore healed @226.5s, system_restore healed @228.5s, system_restore healed @232.6s, disconnect tank_sent_down @235.1s, system_restore healed @236.8s, system_restore healed @238.8s, system_restore healed @240.5s, firewall 13 @243.8s, system_restore healed @244.6s, system_restore healed @246.6s, system_restore healed @248.7s, power_surge interrupted @249.1s, system_restore healed @250.7s, system_restore healed @254.8s, system_restore healed @258.6s, system_restore healed @260.6s, power_surge completed @261.4s, firewall 23 @261.4s, system_restore healed @262.6s, system_restore healed @266.7s, firewall 26 @273.7s, system_restore healed @280.7s, power_surge interrupted @288.9s, system_restore healed @290.5s, power_surge interrupted @291.8s, system_restore healed @338.4s, system_restore healed @340.4s, system_restore healed @342.5s, power_surge interrupted @342.9s, system_restore healed @344.6s, system_restore healed @346.6s, system_restore healed @348.7s, system_restore healed @350.7s, system_restore healed @352.4s, system_restore healed @354.5s, power_surge completed @355.7s, firewall 10 @355.7s, system_restore healed @356.6s, system_restore healed @358.6s, system_restore healed @360.7s, system_restore healed @362.7s, system_restore healed @364.8s, system_restore healed @366.4s, system_restore healed @368.5s, disconnect tank_sent_down @368.9s, system_restore healed @372.6s, system_restore healed @374.6s, system_restore healed @376.7s, firewall 13 @377.5s, system_restore healed @378.7s, system_restore healed @382.4s, power_surge interrupted @382.8s, system_restore healed @386.5s, system_restore healed @388.6s, system_restore healed @392.7s, power_surge completed @395.6s, firewall 23 @395.6s, system_restore healed @396.4s, system_restore healed @400.5s, system_restore healed @402.6s, system_restore healed @404.7s, firewall 26 @407.5s, system_restore healed @408.8s, system_restore healed @412.4s, system_restore healed @416.5s, system_restore healed @418.6s, system_restore healed @420.7s, system_restore healed @422.7s, power_surge interrupted @422.7s, system_restore healed @424.8s, system_restore healed @426.8s, system_restore healed @428.4s, system_restore healed @432.5s, system_restore healed @434.6s, power_surge completed @435.4s, firewall 36 @435.4s, system_restore healed @436.6s, firewall 39 @437.5s, system_restore healed @438.7s, disconnect returned @438.7s, system_restore healed @440.8s, system_restore healed @442.8s, system_restore healed @446.5s, system_restore healed @448.6s, system_restore healed @450.6s, system_restore healed @454.7s, system_restore healed @456.8s, system_restore healed @458.8s, system_restore healed @462.5s, power_surge interrupted @462.9s, system_restore healed @464.6s, system_restore healed @466.6s, firewall 42 @467.4s, system_restore healed @472.8s, system_restore healed @474.8s, power_surge completed @475.6s, firewall 52 @475.6s, system_restore healed @476.4s, system_restore healed @478.5s, system_restore healed @482.6s, system_restore healed @484.7s, system_restore healed @488.8s, system_restore healed @492.5s, system_restore healed @494.5s, system_restore healed @496.6s, firewall 55 @497.4s, system_restore healed @500.7s, power_surge interrupted @503.1s, disconnect tank_sent_down @504.0s, system_restore healed @504.8s, system_restore healed @506.9s, system_restore healed @510.5s, system_restore healed @512.6s, power_surge completed @515.5s, firewall 65 @515.5s, system_restore healed @516.7s, system_restore healed @520.8s, system_restore healed @522.5s, system_restore healed @526.6s, firewall 68 @527.4s, system_restore healed @528.6s, system_restore healed @532.7s, system_restore healed @534.8s, system_restore healed @538.5s, system_restore healed @540.5s, power_surge interrupted @543.0s, system_restore healed @544.6s, system_restore healed @548.7s, system_restore healed @554.9s, power_surge completed @555.7s, firewall 78 @555.7s, firewall 81 @557.7s, system_restore healed @558.6s, system_restore healed @560.7s, system_restore healed @564.8s, system_restore healed @566.8s, system_restore healed @570.5s, system_restore healed @572.6s, disconnect returned @574.2s, system_restore healed @576.7s, system_restore healed @580.8s, power_surge interrupted @582.8s, system_restore healed @584.9s, system_restore healed @586.5s, firewall 84 @587.8s, ENCOUNTER reset @166.6s, ENCOUNTER reset @300.7s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 1748 | 1031653 | 78604 | 75448 | 0 |
| tank x1 | Warrior | 1213 | 716201 | 85971 | 80795 | 0 |
| healer x2 | Esper | 1519 | 1793669 | 183774 | 180488 | 0 |
| healer x2 | Medic | 4734 | 5587905 | 176868 | 171090 | 0 |
| healer x1 | Spellslinger | 1179 | 695769 | 77082 | 76162 | 0 |
| dps x3 | Engineer | 1081 | 1914141 | 246483 | 210769 | 0 |
| dps x2 | Esper | 784 | 925884 | 144478 | 111482 | 0 |
| dps x3 | Spellslinger | 1115 | 1975755 | 237502 | 208348 | 0 |
| dps x3 | Stalker | 1357 | 2402933 | 255517 | 220232 | 0 |
| dps x2 | Warrior | 1270 | 1499492 | 166533 | 158478 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 68.3 m |
| 0:30 | 20 / 20 | 94.8% | 67.6 m |
| 1:00 | 20 / 20 | 94.5% | 67.6 m |
| 1:30 | 20 / 20 | 95.8% | 67.6 m |
| 2:00 | 20 / 20 | 96.0% | 75.6 m |
| 2:30 | 20 / 20 | 94.1% | 119.1 m |
| 3:00 | 20 / 20 | 93.4% | 96.7 m |
| 3:30 | 20 / 20 | 93.2% | 69.0 m |
| 4:00 | 20 / 20 | 94.4% | 69.0 m |
| 4:30 | 20 / 20 | 95.5% | 75.5 m |
| 5:00 | 20 / 20 | 95.1% | 188.4 m |
| 5:30 | 20 / 20 | 99.6% | 82.0 m |
| 6:00 | 20 / 20 | 95.0% | 82.0 m |
| 6:30 | 20 / 20 | 95.4% | 82.0 m |
| 7:00 | 20 / 20 | 94.3% | 82.0 m |
| 7:30 | 20 / 20 | 94.9% | 82.0 m |
| 8:00 | 20 / 20 | 95.2% | 90.9 m |
| 8:30 | 20 / 20 | 94.6% | 100.1 m |
| 9:00 | 20 / 20 | 95.1% | 100.1 m |
| 9:30 | 20 / 20 | 94.2% | 110.2 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 2605 | [AUTO-ATTACK](ct) Humanoid Shared Claws - Auto-Attack #1 - Tier 1 | 59 | 115 | 12 |
| 2607 | [AUTO-ATTACK](ct) Humanoid Shared Claws - Auto-Attack #2 - Tier 1 | 59 | 114 | 13 |
| 46855 | [DS] Trash - Oculus - Small Probe Firewall Defense Beam - x2 LAE - Tier 1 | 28 | 91 | 17 |
| 44006 | [DS] e385 - Eldan Sentinels - Purge - Base - Tier 1 | 30 | 46 | 13 |
| 44013 | [DS] e385 - Eldan Sentinels - Purge - AE Proxy - Tier 1 | 23 | 43 | 16 |
| 46951 | [DS] Trash - Oculus - Anti-Viral Firewall Protector - Projectile AE - Base - Tier 1 | 27 | 27 | 9 |
| 44015 | [DS] e385 - Eldan Sentinels - Purge - AE Proxy - Tier 2 | 25 | 24 | 9 |
| 43377 | [DS] e385 - Eldan Sentinels - Disconnect (Sentinel) - Base - Tier 1 | 10 | 10 | 4 |


### Maelstrom Authority (normal): killed in 5:27, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 5:27 | 0.0% | 6 | 1 | shatter cast_1 @3.2s, weather air @13.1s, typhoon 5_knocked @31.4s, accelerate_weather completed @37.6s, challenge 2504 failed @37.6s, typhoon 5_knocked @40.4s, accelerate_weather completed @49.5s, typhoon 5_knocked @52.3s, weather lightning @55.6s, accelerate_weather completed @61.3s, accelerate_weather completed @73.6s, shatter cast_2 @78.1s, accelerate_weather completed @79.8s, accelerate_weather completed @85.5s, weather ice @85.5s, accelerate_weather completed @91.6s, accelerate_weather completed @97.3s, accelerate_weather completed @103.8s, accelerate_weather completed @110.0s, weather lightning @112.8s, accelerate_weather completed @115.7s, accelerate_weather completed @121.4s, accelerate_weather completed @121.8s, accelerate_weather completed @127.6s, weather ice @131.3s, accelerate_weather completed @133.3s, accelerate_weather completed @133.7s, accelerate_weather completed @137.0s, accelerate_weather completed @139.9s, accelerate_weather completed @145.6s, accelerate_weather completed @146.0s, weather lightning @146.4s, accelerate_weather completed @149.3s, accelerate_weather completed @151.8s, shatter cast_3 @153.0s, accelerate_weather completed @157.5s, accelerate_weather completed @157.9s, accelerate_weather completed @161.2s, weather air @161.6s, accelerate_weather completed @163.6s, typhoon 5_knocked @167.7s, accelerate_weather completed @169.4s, accelerate_weather completed @169.8s, typhoon 5_knocked @170.6s, accelerate_weather completed @173.0s, typhoon 5_knocked @173.4s, accelerate_weather completed @175.9s, weather lightning @176.7s, accelerate_weather completed @181.6s, accelerate_weather completed @182.0s, accelerate_weather completed @185.2s, accelerate_weather completed @187.7s, weather ice @191.7s, accelerate_weather completed @193.4s, accelerate_weather completed @193.8s, accelerate_weather completed @197.0s, accelerate_weather completed @199.9s, accelerate_weather completed @205.6s, accelerate_weather completed @206.0s, weather lightning @207.2s, accelerate_weather completed @209.3s, accelerate_weather completed @211.7s, accelerate_weather completed @217.5s, accelerate_weather completed @217.9s, accelerate_weather completed @221.2s, weather ice @222.4s, accelerate_weather completed @223.6s, shatter cast_4 @228.1s, accelerate_weather completed @229.3s, accelerate_weather completed @229.7s, accelerate_weather completed @233.0s, accelerate_weather completed @235.9s, weather lightning @237.5s, accelerate_weather completed @241.6s, accelerate_weather completed @242.0s, accelerate_weather completed @245.2s, accelerate_weather completed @247.7s, weather air @252.5s, accelerate_weather completed @253.4s, accelerate_weather completed @253.8s, typhoon 5_knocked @255.8s, accelerate_weather completed @257.1s, typhoon 5_knocked @258.7s, accelerate_weather completed @259.5s, typhoon 5_knocked @261.6s, accelerate_weather completed @265.7s, accelerate_weather completed @266.1s, weather ice @268.1s, accelerate_weather completed @268.9s, accelerate_weather completed @271.8s, accelerate_weather completed @277.5s, accelerate_weather completed @277.9s, accelerate_weather completed @281.2s, weather air @283.2s, accelerate_weather completed @283.6s, typhoon 5_knocked @289.3s, accelerate_weather completed @289.3s, accelerate_weather completed @289.8s, typhoon 5_knocked @292.2s, accelerate_weather completed @293.0s, typhoon 5_knocked @295.1s, challenge 2580 failed @295.1s, accelerate_weather completed @295.5s, weather lightning @298.4s, accelerate_weather completed @301.6s, accelerate_weather completed @302.1s, shatter cast_5 @303.3s, accelerate_weather completed @305.3s, accelerate_weather completed @307.8s, accelerate_weather completed @313.5s, weather air @313.5s, accelerate_weather completed @313.9s, accelerate_weather completed @317.2s, typhoon 5_knocked @319.6s, accelerate_weather completed @319.6s, typhoon 5_knocked @322.5s, accelerate_weather completed @325.3s, typhoon 5_knocked @325.7s, accelerate_weather completed @325.7s, ENCOUNTER defeated @327.0s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 1136 | 371541 | 61140 | 25156 | 0 |
| tank x1 | Warrior | 889 | 290650 | 93305 | 59648 | 0 |
| healer x2 | Esper | 24 | 15558 | 158080 | 158080 | 0 |
| healer x2 | Medic | 6 | 4247 | 143305 | 143305 | 0 |
| healer x1 | Spellslinger | 56 | 18225 | 73618 | 73618 | 0 |
| dps x3 | Engineer | 662 | 649681 | 281772 | 195749 | 1 |
| dps x2 | Esper | 958 | 626500 | 244927 | 152927 | 2 |
| dps x3 | Spellslinger | 933 | 915442 | 304145 | 204829 | 1 |
| dps x3 | Stalker | 1174 | 1151573 | 223333 | 136103 | 0 |
| dps x2 | Warrior | 708 | 462928 | 239699 | 147699 | 2 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 91.0% | 57.8 m |
| 1:00 | 20 / 20 | 77.2% | 43.8 m |
| 1:30 | 20 / 20 | 64.2% | 57.3 m |
| 2:00 | 20 / 20 | 59.7% | 76.4 m |
| 2:30 | 20 / 20 | 47.1% | 81.9 m |
| 3:00 | 20 / 20 | 42.1% | 301.1 m |
| 3:30 | 20 / 20 | 38.5% | 255.9 m |
| 4:00 | 20 / 20 | 26.5% | 275.6 m |
| 4:30 | 20 / 20 | 19.4% | 280.8 m |
| 5:00 | 17 / 20 | 10.2% | 280.8 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 44325 | [DS] e390 - Air Boss - Lightning Rod - AE Damage Proxy - Tier 1 | 65 | 254 | 17 |
| 44525 | [DS] e390 - Air Boss - Typhoon - Base - Tier 1 | 14 | 190 | 20 |
| 45503 | [DS] e390 - Air Boss - Shatter - Tier 1 | 10 | 169 | 20 |
| 44362 | [DS] e390 - Air Boss - Lightning Rod - GTAE Proxy - Tier 1 | 135 | 163 | 15 |
| 44923 | [DS] e390 - Air Boss - Shifting Currents - Intro - Base (Cast) - Tier 1 | 7 | 91 | 20 |
| 44395 | [DS] e390 - Air Boss - Typhoon - AE Proxy - Tier 1 | 14 | 89 | 13 |
| 44510 | [DS] e390 - Air Boss - Ice Breath - Base - Tier 1 | 15 | 82 | 14 |
| 44527 | [DS] e390 - Air Boss - Typhoon - AE Proxy - Tier 3 | 14 | 51 | 12 |
| 44526 | [DS] e390 - Air Boss - Typhoon - AE Proxy - Tier 2 | 14 | 47 | 9 |
| 44416 | [DS] e390 - Air Boss - Wind Wall - Cast Proxy - Tier 1 | 6 | 39 | 15 |
| 44417 | [DS] e390 - Air Boss - Wind Wall - Aura Proxy - Tier 1 | 6 | 39 | 17 |
| 44392 | [DS] e390 - Air Boss - Static Bombshell - Base - Tier 1 | 2 | 30 | 15 |


### Gloomclaw (normal): killed in 7:53, 0 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | killed | 7:53 | 0.0% | 0 | 18 | burrow wave_1 @29.1s, resurface section_2 @67.3s, burrow wave_2 @101.7s, resurface section_3 @161.8s, rupture interrupted @200.7s, burrow wave_3 @202.3s, resurface section_4 @262.4s, rupture interrupted @303.5s, burrow wave_4 @306.8s, resurface section_5 @366.5s, burrow wave_5 @384.2s, resurface section_6 @443.9s, ENCOUNTER defeated @473.0s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 1196 | 565567 | 17959 | 17959 | 0 |
| tank x1 | Warrior | 992 | 469304 | 30436 | 30436 | 0 |
| healer x2 | Esper | 1334 | 1262247 | 23739 | 23739 | 0 |
| healer x2 | Medic | 3441 | 3255235 | 41264 | 40746 | 0 |
| healer x1 | Spellslinger | 814 | 385139 | 19667 | 19667 | 0 |
| dps x3 | Engineer | 681 | 966556 | 0 | 0 | 0 |
| dps x2 | Esper | 1330 | 1258085 | 12380 | 12380 | 0 |
| dps x3 | Spellslinger | 873 | 1239428 | 24124 | 24124 | 0 |
| dps x3 | Stalker | 1189 | 1687774 | 105777 | 105777 | 0 |
| dps x2 | Warrior | 904 | 854898 | 35842 | 35842 | 0 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 85.0% | 22.7 m |
| 1:00 | 20 / 20 | 85.0% | 27.2 m |
| 1:30 | 20 / 20 | 72.5% | 35.9 m |
| 2:00 | 20 / 20 | 65.0% | 38.5 m |
| 2:30 | 20 / 20 | 65.0% | 38.5 m |
| 3:00 | 20 / 20 | 56.6% | 37.1 m |
| 3:30 | 20 / 20 | 45.0% | 46.3 m |
| 4:00 | 20 / 20 | 45.0% | 46.3 m |
| 4:30 | 20 / 20 | 42.1% | 42.3 m |
| 5:00 | 20 / 20 | 27.4% | 44.0 m |
| 5:30 | 20 / 20 | 25.0% | 44.0 m |
| 6:00 | 20 / 20 | 25.0% | 44.0 m |
| 6:30 | 20 / 20 | 16.0% | 41.5 m |
| 7:00 | 20 / 20 | 16.0% | 41.5 m |
| 7:30 | 20 / 20 | 12.7% | 41.5 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 44322 | [DS] Boss - e393 - Gloomclaw - Corruption Pool Proxy - Tier 1 | 246 | 526 | 12 |
| 44043 | [DS] Boss - e393 - Gloomclaw - Line AE - Tier 1 | 6 | 21 | 6 |
| 2605 | [AUTO-ATTACK](ct) Humanoid Shared Claws - Auto-Attack #1 - Tier 1 | 5 | 5 | 3 |
| 2607 | [AUTO-ATTACK](ct) Humanoid Shared Claws - Auto-Attack #2 - Tier 1 | 4 | 4 | 4 |
| 5960 | [AUTO-ATTACK](ct) Humanoid Shared 1H Sword - Auto-Attack #1 - Tier 1 | 2 | 2 | 2 |
| 44375 | [DS] Boss - e393 - Gloomclaw - Fear Base - Tier 1 | 2 | 2 | 2 |
| 5961 | [AUTO-ATTACK](ct) Humanoid Shared 1H Sword - Auto-Attack #2 - Tier 1 | 1 | 1 | 1 |


### Volatility Lattice (normal): wiped, 1 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | wiped | 0:40 | 100.0% | 20 | 1 | null_and_void started @30.0s, null_and_void failed @40.2s, challenge 2588 failed @40.2s, ENCOUNTER reset @40.7s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 856 | 34842 | 46000 | 0 | 1 |
| tank x1 | Warrior | 498 | 20287 | 53571 | 7111 | 1 |
| healer x2 | Esper | 190 | 15518 | 93161 | 1161 | 2 |
| healer x2 | Medic | 1970 | 160386 | 100658 | 8658 | 2 |
| healer x1 | Spellslinger | 25 | 1029 | 46000 | 0 | 1 |
| dps x3 | Engineer | 252 | 30831 | 159129 | 14229 | 3 |
| dps x2 | Esper | 481 | 39135 | 122632 | 27642 | 2 |
| dps x3 | Spellslinger | 409 | 50020 | 168113 | 25973 | 3 |
| dps x3 | Stalker | 933 | 113971 | 163041 | 20671 | 3 |
| dps x2 | Warrior | 394 | 32053 | 106760 | 11770 | 2 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 20 / 20 | 100.0% | 0.0 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 69579 | [DS] e394 - Volatility Lattice - Spotlight - Disintegration Sector - Base - Tier 1 | 17 | 22 | 5 |
| 69485 | [DS] e394 - Volatility Lattice - Null and Void - Tier 1 | 1 | 20 | 20 |
| 46727 | [DS] e394 - Volatility Lattice - Spotlight Beam - Aura Proxy - Tier 1 | 1 | 11 | 11 |
| 46725 | [DS] e394 - Volatility Lattice - Spotlight Beam - Base - Tier 1 | 1 | 1 | 1 |


### Avatus (normal): wiped, 1 wipe(s)

| Pull | Result | Duration | Boss health left | Deaths | MoO | Mechanics |
|---|---|---|---|---|---|---|
| 1 | wiped | 3:35 | 85.2% | 20 | 1 | grid gun_grid @21.0s, holo_hands spawned @21.8s, challenge 2583 failed @28.9s, grid gun_grid @133.0s, ENCOUNTER reset @215.3s |

Last pull, per role and class (20 bots):

| Role | Class | DPS | Damage dealt | Damage taken | Healing received | Deaths |
|---|---|---|---|---|---|---|
| tank x1 | Stalker | 552 | 119221 | 75478 | 29478 | 1 |
| tank x1 | Warrior | 153 | 32920 | 46000 | 0 | 1 |
| healer x2 | Esper | 364 | 157248 | 143988 | 51988 | 2 |
| healer x2 | Medic | 1888 | 815030 | 224639 | 132639 | 2 |
| healer x1 | Spellslinger | 325 | 70176 | 84168 | 38168 | 1 |
| dps x3 | Engineer | 238 | 154430 | 168191 | 30191 | 3 |
| dps x2 | Esper | 240 | 103786 | 92000 | 0 | 2 |
| dps x3 | Spellslinger | 163 | 105568 | 151901 | 13901 | 3 |
| dps x3 | Stalker | 287 | 185626 | 190140 | 52140 | 3 |
| dps x2 | Warrior | 739 | 319078 | 268962 | 176962 | 2 |

The pull over time (every 30 s):

| Time | Players alive | Boss health | Boss from spawn |
|---|---|---|---|
| 0:00 | 20 / 20 | 100.0% | 0.0 m |
| 0:30 | 10 / 20 | 93.8% | 30.9 m |
| 1:00 | 10 / 20 | 89.9% | 41.4 m |
| 1:30 | 4 / 20 | 88.3% | 36.2 m |
| 2:00 | 3 / 20 | 87.3% | 28.7 m |
| 2:30 | 2 / 20 | 86.2% | 44.7 m |
| 3:00 | 1 / 20 | 86.0% | 57.6 m |
| 3:30 | 1 / 20 | 85.5% | 57.6 m |

Mechanics that hit the group (last pull):

| Spell4 | Name | Casts | Hits | Players hit |
|---|---|---|---|---|
| 45892 | [DS] e399 - Avatus - Obliteration Beam - Channeled Proxy - Tier 1 | 247 | 2519 | 20 |
| 44785 | [DS] e399 - Avatus - Annihilation - Double Cannon - Tank Spike - Base n - Tier 1 | 30 | 190 | 14 |
| 44726 | [DS] e399 - Avatus - Rear - Burning Exhaust - Rear Flame #1 - Tier 1 | 35 | 42 | 6 |
| 45321 | [DS] e399 - Avatus - Explorer Phase Laser Grid - Boss - Datascape - Tier 1 | 2 | 40 | 20 |
| 44515 | [DS] e399 - Avatus - Disruption Beam - Telegraph Fluff Proxy - Tier 1 | 7 | 33 | 18 |
| 44545 | [DS] e399 - Avatus - Roaming Disruption Beam - Random Direction Left Offset - Tier 1 | 7 | 31 | 16 |
| 45051 | [DS] e399 - Avatus - Binding Strike - Lateral Shot - Left - Tier 1 | 6 | 16 | 10 |
| 45055 | [DS] e399 - Avatus - Binding Strike - Lateral Shot - Proxy Stun - Tier 1 | 3 | 12 | 9 |
| 45371 | [DS] e399 - Avatus - Phase Punch - Base n - Tier 1 | 12 | 12 | 3 |
| 44452 | [DS] e399 - Avatus - Holo-Crush - 2H Cleave Telegraph - Boss Datascape - Tier 1 | 2 | 6 | 6 |
| 44519 | [DS] e399 - Avatus - Holo Hand - Strikethrough - Base - Tier 1 | 1 | 6 | 6 |
| 69863 | [DS] e399 - Avatus - Phase Punch Immunity - Tier 1 | 6 | 6 | 6 |

