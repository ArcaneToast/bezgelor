# Day one levelling: round 6 against round 7 (2026-10-25)

Round 6 (reports dated 2026-10-23) and round 7 (reports dated 2026-10-24) are the two strict 4-hour
rounds of the levelling wave. Round 6 put 8 of 12 lanes at level 15. Round 7 put no lane at 15: every lane
stopped at levels 10 to 12. This note records where the time went in each round, which changes between the
two rounds could have caused the difference, and what the data cannot settle. It is read-only: no code, no
tracker, and no deployment were changed.

## Summary

* **The regression is in travel time.** Travel rose from 3.8 % of the mean run to 60.1 % of it. Per completed
  quest, the mean cost rose from 62 s to 129 s (+67 s). Travel accounts for +74 s of that. Non-travel time per
  quest changed by -7 s on average and, lane by lane, between -47 s and +14 s.
* **The same quests took 3.2 to 4.8 times as long in every lane** (paired by quest id within each lane).
  Levels 4 to 11 took 2.3 to 3.0 times as long in round 7, from the first level-up onward. A cause that
  applied only to a few quests or a few levels would not produce that shape.
* **The cause is in the bot, not the server.** Bot revision 8 (commit efce1c69d, bez-xrl9) replaced the
  60 m teleport-like steps of revisions 6 and 7 with stepped walking at the server's base run speed (9.6 m/s).
  The commit message says runs take longer because walking is real time. The walking time is what a player
  on foot would also spend on the same routes, but the bot's routes, its lack of mounts and sprint, and its
  number of trips are not yet measured.
* **No server change between the rounds shows a cost in these counters.** The movement checks ran in log
  mode, the combat and hostile-target changes show no change in combat time per quest, and the accept refusal
  adds only a few refused accepts. Details are in the candidate table below.
* **The regeneration stall is real but is not the round-to-round drop.** Round 7 has 44 rests that ran to the
  90 s cap, in four lanes; the tracker records no health gained in the warrior rests. The fix for the stall
  (commit bd9b9b8e) is not in the round-7 commit. Recovery time fell on average from 4,073 s to 1,635 s between the rounds.
* **The host stall of 2026-10-25 does not explain the drop.** The travel increase appears in lanes that
  finished before the stall window.

## Method and comparability

| | Round 6 | Round 7 |
|---|---|---|
| Report dates | 2026-10-23 | 2026-10-24 |
| Server commit | 33a035f8 | 973098ef |
| Bot revision (report `config.bot_revision`) | 6 | 9 |
| Runs | 12 strict, 4 h budget (14,400 s), target level 15 | 12 strict, same budget and target |
| Start | Veteran, Human; Exile at world 426, Dominion at world 1387 | same |
| Oracle | on | on |
| Lease | sb leases | persistent sb leases, 3 at a time |

Excluded: the stalker Dominion run on commit 2ef338b2 (bot revision 9, follow-up) and the warrior Exile run
on commit f604e9be (follow-up); both are reruns after round 7 and are not round-7 results. Round 6 and round 7
are compared lane by lane (same class, same faction).

Sources: the twelve round-6 and twelve round-7 report JSON files under `docs/community/test-reports/`
(`counters`, `levels`, `quests`, `blockers`, `notes`), the tracker comments on the levelling wave, and the
bot and server history between the two commits.

Measurement notes:

* The clock categories (`time_combat_s`, `time_recover_s`, `time_travel_s`, `time_using_s`, `time_loot_s`,
  `time_dialog_s`, `time_side_s`, `time_housekeeping_s`, `time_overhead_s`) are exclusive and add up to the
  runtime. `time_pump_s` (time spent waiting on purpose) and `time_stuck_s` (time of objective attempts that
  made no progress) overlap the others. They are not added to the totals.
* Eight round-6 lanes reached 15 before the budget ended and so have shorter runtimes. Totals are not
  comparable across the rounds. The comparison below uses per-quest costs, per-level times and paired quests.
* The `deaths` counter is known to disagree with `fights_died` (bez-s63). The death totals are indicative only.
* Round 6 has no rest notes. Rest analysis is possible for round 7 only.
* The blocker columns in the per-lane table sum each blocker record's `count` field. The per-kind table
  counts records.

## Table 1. Per-lane comparison, round 6 and round 7

Each cell shows round 6 / round 7.

| Lane | Final level | Runtime s | Deaths | Quests completed | Travel s | Combat s | Recover s | Using s | Stuck s (overlay) | Pump s (overlay) | Bags full | Accepted, not completed | Blockers |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Engineer Dominion | 15 / 12 | 8309 / 14443 | 12 / 15 | 185 / 110 | 397 / 9136 | 4529 / 3116 | 737 / 725 | 1362 / 683 | 10 / 93 | 8174 / 14258 | 197 / 34 | 4 / 4 | 5 / 8 |
| Engineer Exile | 13 / 10 | 14460 / 14407 | 32 / 32 | 169 / 98 | 350 / 7637 | 3677 / 2149 | 8344 / 2697 | 1226 / 937 | 280 / 515 | 14254 / 14226 | 117 / 17 | 8 / 9 | 14 / 18 |
| Esper Dominion | 15 / 12 | 10790 / 14452 | 13 / 16 | 184 / 114 | 398 / 8997 | 5994 / 3193 | 1273 / 1040 | 1169 / 612 | 87 / 242 | 10639 / 14258 | 740 / 31 | 22 / 4 | 29 / 11 |
| Esper Exile | 15 / 11 | 9612 / 14408 | 13 / 26 | 195 / 112 | 380 / 7920 | 5019 / 2422 | 1944 / 2232 | 1349 / 933 | 57 / 187 | 9480 / 14237 | 214 / 17 | 8 / 9 | 20 / 24 |
| Medic Dominion | 15 / 12 | 6288 / 14420 | 3 / 3 | 187 / 131 | 406 / 10954 | 2343 / 1555 | 330 / 264 | 1190 / 787 | 21 / 43 | 6152 / 14254 | 601 / 49 | 20 / 4 | 24 / 9 |
| Medic Exile | 15 / 12 | 6094 / 14460 | 4 / 22 | 200 / 138 | 381 / 10012 | 2365 / 1093 | 677 / 893 | 1604 / 1072 | 61 / 346 | 5960 / 14285 | 299 / 38 | 16 / 11 | 40 / 24 |
| Spellslinger Dominion | 15 / 10 | 12224 / 14428 | 39 / 28 | 186 / 93 | 475 / 7313 | 6441 / 3210 | 1856 / 2906 | 1458 / 472 | 342 / 333 | 12070 / 14251 | 461 / 25 | 20 / 5 | 26 / 14 |
| Spellslinger Exile | 15 / 10 | 10366 / 14460 | 21 / 48 | 189 / 103 | 384 / 7661 | 5358 / 2744 | 2316 / 1944 | 1350 / 952 | 107 / 1342 | 10220 / 14293 | 231 / 12 | 11 / 9 | 29 / 24 |
| Stalker Dominion | 14 / 12 | 14413 / 14411 | 15 / 8 | 172 / 126 | 370 / 10098 | 3046 / 2278 | 8557 / 502 | 1187 / 685 | 30 / 50 | 14201 / 14244 | 279 / 44 | 7 / 3 | 9 / 5 |
| Stalker Exile | 15 / 11 | 13426 / 14460 | 22 / 24 | 195 / 116 | 378 / 8724 | 2696 / 1512 | 7897 / 1128 | 1436 / 985 | 161 / 797 | 13226 / 14238 | 161 / 18 | 8 / 8 | 15 / 17 |
| Warrior Dominion | 14 / 11 | 14460 / 14422 | 15 / 20 | 164 / 99 | 374 / 7240 | 4319 / 2699 | 7516 / 3460 | 1132 / 483 | 50 / 362 | 14259 / 14263 | 356 / 25 | 9 / 3 | 8 / 5 |
| Warrior Exile | 14 / 11 | 14460 / 14451 | 22 / 22 | 189 / 121 | 393 / 8431 | 3308 / 2262 | 7429 / 1830 | 1627 / 950 | 106 / 147 | 14238 / 14302 | 460 / 14 | 21 / 5 | 37 / 11 |

Round-6 mean across the twelve lanes: travel 3.8 % of runtime, recovery 31.2 %, combat 38.5 %. Round-7 mean:
travel 60.1 %, recovery 11.3 %, combat 16.3 %.

## Table 2. Time to each level (seconds from the start)

Each row shows the lane and the round. A dash means the lane did not reach the level in that round.

| Lane | L4 | L5 | L6 | L8 | L10 | L12 | L14 | L15 |
|---|---|---|---|---|---|---|---|---|
| Engineer Dominion R6 | 198.6 | 1298.4 | 1897.1 | 2466.9 | 3706.2 | 5215.2 | 7250.3 | 8308.7 |
| Engineer Dominion R7 | 908.3 | 2802.7 | 4287.8 | 6608.2 | 9626.8 | 14442.3 | - | - |
| Engineer Exile R6 | 260.3 | 604.9 | 1247.5 | 2023.1 | 3909.2 | 8816.7 | - | - |
| Engineer Exile R7 | 663.8 | 3547.4 | 5235.5 | 8608.4 | 13247.5 | - | - | - |
| Esper Dominion R6 | 283.8 | 1522.3 | 2212.1 | 2831.3 | 4459.4 | 6043.6 | 8511.0 | 10788.9 |
| Esper Dominion R7 | 980.7 | 2892.5 | 3889.5 | 6243.7 | 9794.8 | 14164.7 | - | - |
| Esper Exile R6 | 609.6 | 1158.2 | 1826.9 | 2814.4 | 4308.5 | 5694.1 | 8415.7 | 9611.9 |
| Esper Exile R7 | 857.5 | 2413.7 | 4021.6 | 7249.6 | 11143.7 | - | - | - |
| Medic Dominion R6 | 195.1 | 638.7 | 1155.9 | 1547.2 | 2425.8 | 3320.1 | 4703.2 | 6287.1 |
| Medic Dominion R7 | 906.1 | 2061.8 | 3172.2 | 5164.7 | 8648.2 | 11725.4 | - | - |
| Medic Exile R6 | 349.4 | 612.5 | 1102.3 | 1735.4 | 2790.5 | 3584.5 | 5168.8 | 6093.1 |
| Medic Exile R7 | 663.2 | 1885.2 | 3071.4 | 5876.0 | 9332.9 | 12934.1 | - | - |
| Spellslinger Dominion R6 | 301.0 | 2422.0 | 3248.3 | 4332.8 | 5870.5 | 7283.7 | 9524.7 | 12223.7 |
| Spellslinger Dominion R7 | 959.4 | 2926.5 | 3960.1 | 7098.5 | 11678.0 | - | - | - |
| Spellslinger Exile R6 | 511.0 | 1215.3 | 2003.9 | 3300.9 | 4801.2 | 6011.4 | 9096.5 | 10365.4 |
| Spellslinger Exile R7 | 860.7 | 4550.8 | 5548.9 | 9468.0 | 13004.3 | - | - | - |
| Stalker Dominion R6 | 198.6 | 845.9 | 1463.9 | 2016.0 | 3008.3 | 4158.7 | 11939.6 | - |
| Stalker Dominion R7 | 903.1 | 2579.8 | 3723.3 | 5765.0 | 8758.0 | 12677.3 | - | - |
| Stalker Exile R6 | 363.9 | 688.4 | 1275.2 | 2128.6 | 3390.6 | 4399.2 | 11082.4 | 13425.9 |
| Stalker Exile R7 | 652.8 | 2263.3 | 3561.1 | 6299.9 | 10977.7 | - | - | - |
| Warrior Dominion R6 | 286.9 | 1572.4 | 2086.2 | 2562.4 | 3654.1 | 5198.0 | 12474.8 | - |
| Warrior Dominion R7 | 968.8 | 3155.4 | 4290.5 | 6536.1 | 10277.4 | - | - | - |
| Warrior Exile R6 | 541.0 | 977.8 | 1492.3 | 2191.9 | 3495.1 | 5047.5 | 11620.7 | - |
| Warrior Exile R7 | 800.2 | 2495.3 | 4464.9 | 7061.5 | 11294.0 | - | - | - |

Mean ratio of the time to reach each level, round 7 over round 6, across the lanes that reached it in both:
L4 2.47 (n 12), L5 2.48 (12), L6 2.34 (12), L7 2.50 (12), L8 2.74 (12), L9 2.91 (12), L10 2.79 (12),
L11 2.99 (9), L12 2.95 (5).

## Table 3. Cost per completed quest, by activity (seconds, round 6 / round 7)

| Activity | Round 6 mean | Round 7 mean | Change |
|---|---|---|---|
| Travel | 2.1 | 76.5 | +74.4 |
| Recover | 22.8 | 15.5 | -7.3 |
| Combat | 22.3 | 21.5 | -0.8 |
| Using | 7.3 | 7.0 | -0.2 |
| Dialog | 0.7 | 1.7 | +1.0 |
| Loot, side, housekeeping, overhead | 6.6 | 6.9 | +0.3 |
| **Total per quest** | **61.7** | **129.0** | **+67.3** |

Mean of the per-lane values, each lane divided by its completed quests. Per lane, the travel increase is
68 to 81 s per quest in every lane. It accounts for 85 % to 255 % of each lane's total per-quest increase, and
at least 85 % in every lane. Non-travel cost per quest changed by -47 s (stalker Dominion) to +14 s (spellslinger
Exile).

## Table 4. Same quest, same lane: duration in each round

Quests completed in both rounds in the same lane, paired by quest id (n = 87 to 132 per lane).

| Lane | Median ratio, round 7 / round 6 |
|---|---|
| Engineer Dominion | 3.82 |
| Engineer Exile | 3.49 |
| Esper Dominion | 3.90 |
| Esper Exile | 3.20 |
| Medic Dominion | 4.37 |
| Medic Exile | 3.73 |
| Spellslinger Dominion | 4.34 |
| Spellslinger Exile | 3.27 |
| Stalker Dominion | 3.82 |
| Stalker Exile | 3.60 |
| Warrior Dominion | 4.77 |
| Warrior Exile | 3.60 |

By level of the quest: levels 3 to 5, 1.64 (n 204); levels 6 to 8, 3.80 (n 711); levels 9 to 11, 4.30 (n 396).
The lower ratio at the start is consistent with shorter walks in the starting zone, but this is not tested.

## Table 5. Counters that bear on the candidate causes

| Counter (sum or mean over 12 lanes) | Round 6 | Round 7 | Reading |
|---|---|---|---|
| Teleports (mean per lane) | 79 | 53 | fewer transitions |
| Zone changes (mean per lane) | 382 | 233 | fewer transitions, longer walks between them |
| Movement corrections (`move_corrections`, sum) | not recorded | 6 | the server rarely put the bot back |
| Position resyncs (`position_resyncs`, sum) | not recorded | 407 | bot re-read its position more than 5 m off; cause not established |
| Cast refusals, all codes (sum) | 5,926 | 3,119 | fewer refusals |
| Refusal code 0xA7 (sum) | 31 | 104 | rose; meaning not established (0xA6 is the line-of-sight code) |
| Futile fights (`fights_futile`, sum) | 83 | 79 | flat |
| Holdouts ended (sum) | 36 | 33 | flat |
| Bags full (mean per lane) | 343 | 27 | fell |
| Accept refused, blocker records (sum) | 4 | 10 | rose by 6 |
| Turn-in refused, blocker records (sum) | 57 | 10 | fell |
| Quests accepted but not completed (mean per lane) | 12.8 | 6.2 | fell |
| Deaths (mean per lane) | 17.6 | 22.0 | rose; counter caveat above |
| Rests stopped at the 90 s cap (sum) | not recorded | 44 | regeneration stall, see below |
| Stuck time (overlay, mean per lane, s) | 109 | 371 | rose; mostly two lanes |

## Table 6. Blocker records by kind (sum over twelve lanes)

| Kind | Round 6 | Round 7 |
|---|---|---|
| objective_stuck | 67 | 54 |
| turn_in_refused | 57 | 10 |
| path_mission_stuck | 23 | 28 |
| unsupported_objective | 18 | 0 |
| accept_refused | 4 | 10 |
| spell_not_known | 14 | 0 |
| no_heal | 8 | 6 |
| no_live_target | 0 | 5 |
| no_spawn | 1 | 3 |
| quest_item_missing | 4 | 0 |
| server_alert | 0 | 4 |
| equip_refused | 0 | 3 |
| event_not_finished | 0 | 2 |
| event_not_started | 0 | 2 |
| holdout_not_started | 0 | 1 |

The per-lane blocker records by kind are in Table 7.

## Table 7. Blocker records by kind, per lane

| Lane | objective_stuck | turn_in_refused | path_mission_stuck | unsupported | accept_refused | spell_not_known | no_heal | no_live_target | no_spawn | quest_item_missing | server_alert | equip_refused | event_not_finished | event_not_started | holdout_not_started |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Engineer Dominion R6 | 1 | 0 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Engineer Dominion R7 | 2 | 1 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 1 | 0 |
| Engineer Exile R6 | 5 | 0 | 2 | 1 | 0 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Engineer Exile R7 | 6 | 2 | 3 | 0 | 1 | 0 | 0 | 1 | 1 | 0 | 0 | 0 | 1 | 0 | 1 |
| Esper Dominion R6 | 5 | 15 | 3 | 2 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Esper Dominion R7 | 3 | 0 | 3 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 | 0 | 0 |
| Esper Exile R6 | 6 | 0 | 3 | 1 | 0 | 2 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Esper Exile R7 | 7 | 1 | 3 | 0 | 2 | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Medic Dominion R6 | 4 | 14 | 0 | 2 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Medic Dominion R7 | 3 | 0 | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| Medic Exile R6 | 9 | 5 | 1 | 1 | 1 | 3 | 2 | 0 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| Medic Exile R7 | 7 | 3 | 1 | 0 | 2 | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Spellslinger Dominion R6 | 6 | 11 | 3 | 2 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Spellslinger Dominion R7 | 4 | 0 | 3 | 0 | 0 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| Spellslinger Exile R6 | 9 | 1 | 3 | 1 | 1 | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Spellslinger Exile R7 | 7 | 2 | 3 | 0 | 2 | 0 | 1 | 0 | 1 | 0 | 0 | 0 | 1 | 0 | 0 |
| Stalker Dominion R6 | 3 | 1 | 3 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Stalker Dominion R7 | 2 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 1 | 0 | 1 | 0 |
| Stalker Exile R6 | 5 | 0 | 2 | 1 | 1 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Stalker Exile R7 | 7 | 1 | 2 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 3 | 0 | 0 | 0 | 0 |
| Warrior Dominion R6 | 3 | 3 | 0 | 2 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Warrior Dominion R7 | 2 | 0 | 3 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| Warrior Exile R6 | 11 | 7 | 1 | 1 | 1 | 3 | 0 | 0 | 1 | 2 | 0 | 0 | 0 | 0 | 0 |
| Warrior Exile R7 | 4 | 0 | 3 | 0 | 1 | 0 | 0 | 1 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

## Table 8. Flagged lanes

| Lane (round) | Flag | Evidence | Effect on the comparison |
|---|---|---|---|
| Warrior Dominion (R7) | Regeneration stall | 19 rests stopped at the 90 s cap, all with 0 % gained; 2,252 s of rest notes; recovery 3,460 s | Up to about 1,700 s of zero-gain rest. Still inside the R7 total. |
| Spellslinger Dominion (R7) | Regeneration stall | 15 rests at the cap; recovery 2,906 s | About 1,350 s of capped rest |
| Engineer Exile (R7) | Regeneration stall | 7 rests at the cap | About 630 s |
| Warrior Exile (R7) | Regeneration stall | 3 rests at the cap | About 270 s |
| Stalker Exile (R7) | Possible host or recovery gap | 678 s with no notes, from 13,460 s to 14,138 s, around a Holo-Crypt death | Not attributed. Under 5 % of the budget. |
| Esper Dominion (R7) | Named in the tracker as running during the 2026-10-25 04:35 to 04:53 UTC host stall | Largest gap 190 s | Not measurable from the report |
| Stalker Exile (R7) | Named in the same way | See above | See above |
| Round 6, five lanes (stalker Dominion, engineer Exile, stalker Exile, warrior Dominion, warrior Exile) | High recovery, 7,400 to 8,600 s each | Rest notes do not exist for round 6, so the split by cause is not possible | The tracker attributes this to the regeneration stall |
| Round 6 generally | No host or lease incident recorded in the tracker | | |

The reports do not record wall-clock start and end times or lease pauses, so the overlap with the host
stall cannot be verified for any round-7 lane. Round 7 ran in batches of three, and the lanes that finished
before the stall window (engineer Dominion, engineer Exile, esper Exile) show the same travel increase as the
rest.

## Ranked causes

Shares are of the per-quest increase (+67 s on average). Side: (a) server, (b) bot, (c) host or environment,
(d) noise or budget.

| Rank | Cause | Side | Share of the change | Confidence |
|---|---|---|---|---|
| 1 | Stepped walking at real run speed (bot revision 8, efce1c69d) | (b) | Travel +74 s per quest, about 110 % of the total | High that it is the travel increase; medium that all of it is necessary walking |
| 2 | Regeneration stall that the threat fix (bd9b9b8e) addresses | (a) | Not the round-to-round drop: recovery fell 7 s per quest. It costs round 7 about 330 s per lane on average (44 capped rests). | High that the stall exists in round 7; unknown how much of round 6's recovery it explains |
| 3 | Stuck objectives | (b) and (a) | +2 s per quest on average (stuck overlay +262 s per lane), mostly two lanes | High; small |
| 4 | Death and holdout behaviour (bot revision 9 holdout rest; 4 more deaths on average) | (b) | About 1 to 2 % of the budget per lane | Low; counter caveat |
| 5 | Accept refusal on full bags (2ed19305) | (a) | Six more refused accepts in twelve lanes; accepted-not-completed fell | Medium; small |
| 6 | Host stall, 2026-10-25 | (c) | Not supported: the travel increase appears in lanes that ended before the window | High that it is not the cause |
| 7 | Budget (14,400 s, unchanged) | (d) | Not a cause. It converts the per-quest increase into fewer levels. | Certain |
| 8 | Run-to-run variance | (d) | Within about one level (tracker, rounds 2 to 4); the observed drop is 2 to 5 levels | High |

Bot changes that improved round 7 and are not in the ranking: bag management and the refused turn-in retry
(turn-in refusals 57 to 10, bags full 343 to 27), and the support-training and healer changes (no-heal
blockers 8 to 6).

## Candidate changes between the two commits

The commit list comes from `git log 33a035f8..973098ef` restricted to the bot, the world, the protocol and the
configuration. The bot's diff between revisions 6 and 9 was read in full. The rest and death logic was
unchanged in revision 7 to 9 (only notes were added), and the holdout rest is new.

| Change | Side | Where it could cost time | Evidence in the reports | Verdict |
|---|---|---|---|---|
| efce1c69d stepped walk, bot revision 8 (bez-xrl9) | (b) | Travel | Travel 3.8 % to 60.1 % of runtime; same-quest durations 3.2 to 4.8 times; level times 2.3 to 3.0 times | Explains the regression |
| 098ccffc8, a334f00f7 interrupts kept for casts, immune casters waited out (revision 7) | (b) | Combat, using | Combat per quest flat (-0.8 s); cast refusals fell | No measurable cost |
| 973098ef revision 9: holdout rest between waves | (b) | Recovery | Holdouts ended 36 to 33; recovery fell | Cannot be separated; small |
| 973098ef revision 9: bag priorities and refused turn-in retry; make room before accept | (b) | Housekeeping, dialog | Housekeeping -0.1 s per quest; dialog +1.0 s per quest; bags full fell | Neutral to positive |
| 973098ef revision 9: heal first on the bar from level 6 | (b) | Using | No-heal blockers 8 to 6 | Neutral to positive |
| 8635384a7, ba01fbd37 notes only | (b) | None | Notes only | Not a cause |
| 2ed193051 accept refused when pushed or supplied items do not fit | (a) | Quest flow | Accept-refused blockers 4 to 10; accepted-not-completed 12.8 to 6.2 per lane | Minor |
| 8fb0a78f8 abandon takes quest items back; 4d2d4ff2d starter item only for those who can take the quest | (a) | Quest items | Quest item blockers 4 to 0 | No cost seen |
| 08f8e51a5 hostile kill targets; 17822d7be quest foes decided once per faction; e497f4ae7 stand-in quests | (a) | Combat, quest flow | Combat per quest flat; quests attempted similar | No measurable cost |
| 221e6f59a melee swing needs the attacker level with its target (3 m band); flyers come down to the target | (a) | Combat, threat holds | Not separable in the counters. The fix comment (bd9b9b8e) describes creatures that cannot reach a player on a ledge and never swing or leash | Possible contributor to round 7's stall; unverified |
| 55cb300c9 targeted hits blocked by terrain as they land | (a) | Combat | No line-of-sight refusals counted; cast refusals fell | No cost seen |
| 0267965fc hit radius; fdc6cd847, 439638736 portal pads; 79cbd2562 ActivateEntity by direction | (a) | Travel, teleports | Teleports 79 to 53 per lane | No cost seen |
| 9877c452f, dd31bf0d4, 0515b5614, 21ae9d841, 4e5fdc4cd, 80b083111, 150d14eac movement, rate and zone checks; abd6d3992 config | (a) | Movement corrections, rejected messages | Test configuration stays in log mode (the defaults were already log); corrections 6 in total | No time cost in these runs. Would matter if the checks ran in reject mode. |
| bd9b9b8e threat timeout (regeneration fix) | (a) | Recovery | Not in the round-7 commit | Not a cause of round 7; its absence keeps the stall |
| aded4920e, 7f6e1cf66 | (a) | None | Tests only | Not a cause |
| 2fd36e6ce, 395d8f2d8, a3d05e368, 36786ef1f, e3a9e8988, 7badc014b realm, instance and role changes | (a) | None expected | Not measured | Not a cause expected |

## What the data establish and what they do not

Established:

* Per completed quest, travel accounts for the increase. The same quest took 3.2 to 4.8 times as long in every
  lane. Levels 4 to 11 are slower by a similar factor, so the increase does not sit in one level or one quest.
* The per-quest cost of non-travel activities did not rise on average. Combat per quest is flat.
* Transitions fell (teleports and zone changes) while travel rose, so the walks between transitions got longer.
* Round 7 contains a regeneration stall, present at 973098ef, that is absent from the round-7 commit's fix.
* No round-7 lane can be attributed to the host stall on the counters alone.

Not established:

* How many metres the bot walks per quest, and whether the routes are direct. An estimate from the walking
  speed is about 700 m per completed quest if all travel time is walking. That is plausible for on-foot questing
  but has not been measured.
* Whether a player on foot would take the same time on the same routes. The bot runs at the base speed with no
  mount and no sprint, by design. A mount or a sprint would shorten the travel time. The client's mount speeds
  are not in this analysis.
* Whether the walking change explains all of the regression. The ratio at level 4 is already 2.5, which is
  consistent with walking alone but also with other causes that act from the start.
* How much of round 6's recovery time (7,400 to 8,600 s in five lanes) came from the regeneration stall. Round
  6 has no rest notes. Round 7's recovery fell without an obvious bot cause.
* Whether the 2026-10-25 host stall affected any round-7 lane. The reports carry no wall-clock times.
* Whether the 221e6f59a swing rule created the threat holds that stall round 7's rests.
* What causes the 407 position resyncs in round 7, and whether a server-side move (knockback, blink or teleport)
  or the bot trailing the server explains them.
* The meaning of refusal code 0xA7, which rose from 31 to 104.
* The true death count. The deaths counter and the fights-died counter disagree.

## Recommended experiments, cheapest first

1. **Record walked metres and walk time per quest (no run needed to decide; one bot-side counter).** Add a
   counter for metres walked and for time spent in `walk_steps` to the bot's report. The next run then gives
   the distance per quest, which decides whether the lever is the rule (walking) or the routes (distance).
2. **Walking ablation (settles whether the walking rule explains the regression).** Two 4-hour runs at 973098ef
   for medic Exile and warrior Exile, with a test-only switch that makes `move_to` one step (the revision-6
   behaviour). Expected result if walking is the whole cause: levels near the round-6 times (medic Exile reached 15
   at 6,094 s in round 6). If the lanes still stop at 10 to 12, look for other causes in the non-travel categories.
3. **Route check (settles whether routes are direct).** For one lane's run, compare the metres walked per quest
   with the straight-line distance between the waypoints the bot visited. A ratio near 1 means the routes are
   direct and the cost is the rule. A ratio well above 1 means the bot loops or backtracks, which is a bot fix.
4. **Regeneration fix check (settles the stall's share).** Run warrior Dominion on a commit that includes bd9b9b8e
   with bot revision 9. Expected: no rests at the 90 s cap with no health gained, and recovery down by about
   1,700 s. The follow-up lanes on fd69f22f already show zero cap rests, but they also carry later bot changes.
5. **Swing-rule check (settles whether the level rule feeds the stall).** Run warrior Dominion at 973098ef with
   221e6f59a reverted in a test branch. If the cap rests disappear, the swing rule is a contributor. If they
   remain, the stall has another cause.
6. **Accept refusal (small).** Revert 2ed193051 for one lane pair (spellslinger Exile, warrior Exile). Expected:
   accept refusals fall to zero. The time effect is expected to be small.
7. **Host attribution (settles host involvement for future rounds).** Record wall-clock start and end, and lease
   pauses, in each report's config. Then any lane that overlaps a host incident can be flagged from the report.

## Decision for the owner (the 1.0 bar)

Under the current walking model, the round-7 per-quest cost (129 s) would need about 190 quests in 14,400 s, so a
15 at four hours needs travel to fall from about 74 s per quest to about 20 s per quest, with non-travel time
unchanged. The options are:

1. Keep real-speed walking and reduce the bot's travel (fewer trips, the teleports a player would use, shorter
   routes), once experiment 3 says whether the routes are the lever.
2. Allow mounts in the bot, which needs the client's mount speeds from client data.
3. Raise the budget for the 1.0 measurement, for example to 6 to 8 hours.
4. Redefine the bar in terms of cost per quest or per walked metre, and report the four-hour level as a
   secondary figure.

Options 1 and 2 keep the four-hour budget. Options 3 and 4 change the budget or the metric. Any combination
of these, or another choice, can be recorded with the bar.
