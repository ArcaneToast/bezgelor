# Dominion lane scan missions: the eight stuck, by cause

Round 20261105T225957-ae7695dc (dominion-medic-scientist@25-30) after the per-creature rotation fix
(`ae7695dcb`): 17 tried, 7 completed, 2 unsupported, 8 stuck. The same numbers as the pre-fix round
20261105T171827-f28fd9d7 for this lane. The Exile lane did improve (9 completed, 6 stuck), so the fix works where
the derived list holds a scannable creature.

The eight stuck missions and their causes (all Scan 2 unless marked; target lists are name guesses, `guess (name
holds 'X')`, from `path_mission_targets.json`):

| Mission | Type | Targets (guess) | What the bot did | Cause | Class | Done by this branch |
|---|---|---|---|---|---|---|
| 873 | 2 | 22606, 22607, 61867, 61868 ('Silversnout') | 22607 once, 61867 three times (dropped), 61868 once; 22606 never; out of time at 216 s | the budget (90 s) ended it with a candidate untried | bot | yes: budget scales with the candidates |
| 877 | 2 | 22611 ('Territorial') | 22611 three times, no credit; the list had one creature | the one derived creature is not a scan target | data | no (option 1 or 2) |
| 1033 | 2 | 23883, 23884, 26974 ('Augmented') | 4 of 5 scans credited; out of time at the last | the budget was one scan short | bot | yes |
| 1103 | 2 | 15 creatures ('Lopp') | 25364, 25369 three times each (dropped), 25403, 24353; out of time | the budget; eleven candidates untried | bot | yes, if the untried ones are right |
| 1107 | 2 | 24068 ('Icecrackers') | three scans, no credit; one creature | the derived creature is not a scan target | data | no |
| 1303 | 14 | 26472, 26522, 41279, 41280 ('Ikthian') | all four tried, no credit | none of the derived creatures is a scan target | data | no |
| 1334 | 14 | 18 creatures ('Calmwater') | 26127 three times (dropped), five others once; out of time at 11 scans | the budget; seven candidates untried | bot | yes, if the untried ones are right |
| 3058 | 2 | 35441, 46098 ('Terros') | both three times, no credit | neither derived creature is a scan target | data | no |

## What changed

* `ae7695dcb` (rotation, per-creature drop after three misses) applied to all eight: the notes show it on 877,
  1107, 1303 and 3058 ("no derived target creature gave credit"), and the rotation on 873, 1103 and 1334.
* This branch (`fix-dominion-scans`): the scan budget is one attempt (40 s) per scan still needed plus three per
  candidate, when that exceeds the objective budget, capped at ten minutes (`scan_budget_ms/3`). It is the cause
  of 873, 1033, 1103 and 1334. Tests: `test/bezgelor_world/day_one/scan_budget_test.exs` (3 tests).

## The data ones (877, 1107, 1303, 3058)

Each derived list holds creatures the server does not count, and no other creature of the mission is derived.
The tables link no creature to a scan mission (`tools/tbl_extractor/path_mission_targets.py`). Options:

1. **Mark them unsupported**, as 778 and 779 are: the drill names the gap and the lane goes on. Cheapest; honest.
2. **Hand-tag the scannable creatures** from a recording or a retail capture of each mission, into
   `path_mission_targets.json` with basis "reference (recording)". Accurate; needs a client session per mission.
3. **Derive from the mission's area** (creatures near its WorldLocation2 markers that are not players or vendors).
   Wider, more candidates, longer scans; it would move these four from "data" to "budget" only if the right
   creature is in the area.

One open question, not decided: creature 61867 was credited for Exile mission 777 but gave no credit for Dominion
mission 873, which lists it too. So the same creature is a target of one mission and not the other, which the name
rule cannot express. Checking it needs the server's per-mission scan list in a live session.

## Rerun

The Dominion lane (medic, 25 to 30) on this branch: 873, 1033, 1103 and 1334 should complete or get further; 877,
1107, 1303 and 3058 stay stuck until the data option is chosen. Worth a lease: yes, one lane, since the budget
change is the only one that could move the count.
