#!/usr/bin/env python3
"""Client differential for public event objectives: run the WildStar client's own display functions
(tools/semantics/objective_oracle.py) on sampled real PublicEventObjective rows and on a synthetic grid of
every type, flag and status shape, and record what the client answers in a fixture our test suite replays
against our model of the client's display (apps/bezgelor_world/test/support/client_objective_display.ex,
apps/bezgelor_world/test/semantics/objective_differential_test.exs).

The fixture holds only the table columns the display reads, the status we would send and the client's
answers: no client code. Regenerating needs the client binary and unicorn (see
docs/community/oracle/README.md):

    $XDG_DATA_HOME/bezgelor/re/ghidra/venv/bin/python -I tools/semantics/objective_differential.py \\
        $XDG_DATA_HOME/bezgelor/client/Client64/WildStar64.exe

Sampling (deterministic):
  * real rows: spread round-robin over the objective types, four statuses each (nothing done, half done,
    done, and a bitmask of entries with a dynamic maximum while busy); a row with a live event counter gets
    a counter value of 7;
  * the grid: every type 0-34, flags 0x80 / 0x4000 / type flag 0x2 on and off, with and without a dynamic
    max and a live counter, two statuses, and a Turnstile team of three.
"""
import argparse
import itertools
import json
import os
import random
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, HERE)
import objective_oracle  # noqa: E402

DATA = os.path.join(ROOT, "apps/bezgelor_data/priv/data")
OUT = os.path.join(ROOT, "apps/bezgelor_world/test/fixtures/semantics/objective_differential.json")

COLUMNS = [("type", "publicEventObjectiveTypeEnum"), ("flags", "publicEventObjectiveFlags"),
           ("tflags", "publicEventObjectiveTypeSpecificFlags"), ("count", "count"), ("fail", "failureTimeMs"),
           ("live", "liveEventIdCounter"), ("medal", "medalPointValue")]


def compact(row):
    return {short: row.get(col, 0) for short, col in COLUMNS}


def statuses(row):
    count = row.get("count", 0)
    fail = row.get("failureTimeMs", 0)
    return [
        {"count": 0, "dynamic_max": 0, "ratio": 0.0, "busy": False, "elapsed_ms": 0},
        {"count": max(count // 2, 1), "dynamic_max": 0, "ratio": 0.5, "busy": False, "elapsed_ms": 3000},
        {"count": max(count, 5), "dynamic_max": count + 4, "ratio": 1.0, "busy": False, "elapsed_ms": fail // 2 if fail else 7000},
        {"count": 3, "dynamic_max": 12, "ratio": 0.25, "busy": True, "elapsed_ms": 9000},
    ]


def run(emu, row, status, team):
    status = dict(status, status=1, live_value=7)
    return emu.evaluate(row, status, team)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("exe")
    ap.add_argument("--rows", type=int, default=600)
    ap.add_argument("--seed", type=int, default=20261012)
    ap.add_argument("--out", default=OUT)
    args = ap.parse_args()

    with open(os.path.join(DATA, "public_event_objectives.json")) as f:
        rows = {r["ID"]: r for r in json.load(f)["publiceventobjective"]}
    by_type = {}
    for rid, r in rows.items():
        by_type.setdefault(r.get("publicEventObjectiveTypeEnum", 0), []).append(rid)
    rng = random.Random(args.seed)
    for lst in by_type.values():
        rng.shuffle(lst)
    picked = []
    while len(picked) < args.rows and any(by_type.values()):
        for t in sorted(by_type):
            if by_type[t] and len(picked) < args.rows:
                picked.append(by_type[t].pop())
    picked.sort()

    emu = objective_oracle.Emulator(args.exe)
    errors = 0
    cases = []
    for rid in picked:
        row = rows[rid]
        team = 3 if row.get("publicEventObjectiveTypeEnum", 0) == 19 else 0
        for status in statuses(row):
            try:
                client = run(emu, row, status, team)
            except Exception as e:  # recorded, not fatal (a TimedWin with a percent flag and no time divides by zero)
                errors += 1
                print("row %d: %s" % (rid, e), file=sys.stderr)
                continue
            cases.append({"id": rid, "row": compact(row), "status": status, "team": team, "client": client})

    grid = []
    for t in range(0, 35):
        for f80, f4000, tf2, dyn, live in itertools.product([0, 1], [0, 1], [0, 1], [0, 12], [0, 1]):
            row = {"ID": 1, "publicEventObjectiveTypeEnum": t,
                   "publicEventObjectiveFlags": (0x80 if f80 else 0) | (0x4000 if f4000 else 0) | 0x400,
                   "publicEventObjectiveTypeSpecificFlags": 2 if tf2 else 0, "count": 5, "failureTimeMs": 20000,
                   "liveEventIdCounter": 9 if live else 0, "medalPointValue": 4}
            for status in ({"count": 3, "dynamic_max": dyn, "ratio": 0.4, "busy": False, "elapsed_ms": 9000},
                           {"count": 0b10110, "dynamic_max": dyn, "ratio": 0.0, "busy": True, "elapsed_ms": 0}):
                for team in ([0, 3] if t == 19 else [0]):
                    client = run(emu, row, status, team)
                    grid.append({"id": None, "row": compact(row), "status": status, "team": team, "client": client})
    # hidden flags: 0x200 always, 0x800 while busy, and the minimap flags
    for t in (5, 13, 25):
        for flags in (0x200, 0x800, 0x200 | 0x800, 0x400, 0x10000, 0):
            for busy in (False, True):
                row = {"ID": 1, "publicEventObjectiveTypeEnum": t, "publicEventObjectiveFlags": flags,
                       "publicEventObjectiveTypeSpecificFlags": 0, "count": 5, "failureTimeMs": 20000, "medalPointValue": 0}
                status = {"count": 1, "dynamic_max": 0, "ratio": 0.0, "busy": busy, "elapsed_ms": 0}
                grid.append({"id": None, "row": compact(row), "status": status, "team": 0, "client": run(emu, row, status, 0)})

    doc = {
        "_comment": "What the client's PublicEventObjective Lua methods answer for sampled rows, statuses and a synthetic grid "
                    "(docs/design/semantic-registry.md). Generated by tools/semantics/objective_differential.py with the "
                    "WildStar client 1.7.8.16042 under Unicorn; replayed by apps/bezgelor_world/test/semantics/objective_differential_test.exs.",
        "client_build": "1.7.8.16042",
        "seed": args.seed,
        "eligible_rows": len(rows),
        "sampled_rows": len(picked),
        "errors": errors,
        "cases": cases,
        "grid": grid,
    }
    os.makedirs(os.path.dirname(args.out), exist_ok=True)
    cases_json = ",\n".join(json.dumps(c, sort_keys=True, separators=(",", ":")) for c in doc.pop("cases"))
    grid_json = ",\n".join(json.dumps(c, sort_keys=True, separators=(",", ":")) for c in doc.pop("grid"))
    head = json.dumps(doc, sort_keys=True, indent=1)[:-2]
    with open(args.out, "w") as f:
        f.write(head + ',\n "cases": [\n' + cases_json + '\n ],\n "grid": [\n' + grid_json + "\n ]\n}\n")
    print("rows %d, sampled %d, %d row cases, %d grid cases, %d errors -> %s" % (len(rows), len(picked), len(cases), len(grid), errors, args.out))


if __name__ == "__main__":
    main()
