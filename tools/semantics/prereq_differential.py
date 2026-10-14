#!/usr/bin/env python3
"""Client differential for prerequisites: sample real Prerequisite.tbl rows and character states,
evaluate each with the WildStar client's own evaluator (tools/semantics/prereq_oracle.py), and
record the client's verdicts in a fixture our test suite replays against our evaluator
(apps/bezgelor_world/test/semantics/prereq_differential_test.exs).

The fixture holds only prerequisite ids, character states and the client's true/false: no client
code. Regenerating needs the client binary and unicorn (see docs/community/oracle/README.md):

    $XDG_DATA_HOME/bezgelor/re/ghidra/venv/bin/python -I tools/semantics/prereq_differential.py \\
        $XDG_DATA_HOME/bezgelor/client/Client64/WildStar64.exe

Sampling (deterministic): every prerequisite whose conditions, followed through
OtherPrerequisite (11), use only the types the oracle models, minus rows with an empty slot
before a used one (how the client lays those out is not settled). Up to --rows rows, spread
over the types, and --states character states per row, built around the values the row tests
(levels next to its thresholds, its quest ids in every state, its world, path, race, class,
faction and spells) so that both outcomes occur.
"""
import argparse
import json
import os
import random
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, HERE)
import prereq_oracle  # noqa: E402

DATA = os.path.join(ROOT, "apps/bezgelor_data/priv/data")
OUT = os.path.join(ROOT, "apps/bezgelor_world/test/fixtures/semantics/prereq_differential.json")


def load(name, key):
    with open(os.path.join(DATA, name)) as f:
        return json.load(f)[key]


def conditions(row):
    return [[row["prerequisiteTypeId%d" % i], row["prerequisiteComparisonId%d" % i], row["objectId%d" % i], row["value%d" % i]]
            for i in range(3)]


def closure(pid, rows, seen=None):
    seen = set() if seen is None else seen
    if pid in seen or pid not in rows:
        return seen
    seen.add(pid)
    for t, _c, obj, _v in conditions(rows[pid]):
        if t == 11:
            closure(obj, rows, seen)
    return seen


def has_gap(row):
    types = [c[0] for c in conditions(row)]
    return any(types[i] == 0 and any(types[i + 1:]) for i in range(3))


def eligible(pid, rows):
    ids = closure(pid, rows)
    if any(i not in rows for i in ids) or any(has_gap(rows[i]) for i in ids):
        return None
    types = {c[0] for i in ids for c in conditions(rows[i]) if c[0]}
    return ids if types <= prereq_oracle.COVERED_TYPES else None


def states_for(ids, rows, quests, rng, n):
    conds = [c for i in ids for c in conditions(rows[i]) if c[0]]
    levels, races, classes, factions, paths, worlds, spells, quest_ids = set(), set(), set(), {166, 167}, {0, 1, 2, 3}, {426}, set(), set()
    events = {}
    for t, _cmp, obj, val in conds:
        if t == 1:
            levels |= {max(1, val - 1), max(1, val), min(50, val + 1)}
        elif t == 2:
            races.add(val)
        elif t == 3:
            classes.add(val)
        elif t == 6:
            quest_ids.add(obj)
        elif t == 15:
            spells.add(val)
        elif t == 52:
            paths.add(val)
        elif t == 109:
            worlds.add(obj)
        elif t in (243, 250):
            factions.add(val)
        elif t == 120:
            events.setdefault(obj, set()).add(val)
    levels = sorted(levels | {1, 50})
    races = sorted(races | {1, 4})
    classes = sorted(classes | {1, 2})
    out = []
    for _ in range(n):
        unit = {
            "level": rng.choice(levels),
            "race": rng.choice(races),
            "class": rng.choice(classes),
            "faction": rng.choice(sorted(factions)),
            "path": rng.choice(sorted(paths)),
            "world_id": rng.choice(sorted(worlds)),
            "in_combat": rng.random() < 0.5,
            "stealthed": rng.random() < 0.3,
            "auras": sorted(s for s in spells if rng.random() < 0.5),
            # quests our quest log can hold (a Quest2 row exists); missing ones are absent
            "quests": {str(q): rng.choice([1, 2, 3, 4, 5, 6, 7])
                       for q in sorted(quest_ids) if q in quests and rng.random() < 0.75},
        }
        # public events the client knows (type 120 rows only): active or not, joined on the tested team or another
        known = {str(e): {"active": rng.random() < 0.8, "team": rng.choice(sorted(teams | {0, 1, max(teams) + 1}))}
                 for e, teams in sorted(events.items()) if rng.random() < 0.75}
        if events:
            unit["events"] = known
        out.append(unit)
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("exe")
    ap.add_argument("--rows", type=int, default=1500)
    ap.add_argument("--states", type=int, default=4)
    ap.add_argument("--seed", type=int, default=20261012)
    ap.add_argument("--out", default=OUT)
    args = ap.parse_args()

    rows = {r["ID"]: r for r in load("prerequisites.json", "prerequisite")}
    quests = {q["ID"] for q in load("quests.json", "quest2")}
    candidates = {pid: ids for pid in sorted(rows) if (ids := eligible(pid, rows))}

    # spread over types: round-robin over the primary type of each row
    by_type = {}
    for pid, ids in candidates.items():
        t = next((c[0] for c in conditions(rows[pid]) if c[0]), 0)
        by_type.setdefault(t, []).append(pid)
    rng = random.Random(args.seed)
    for lst in by_type.values():
        rng.shuffle(lst)
    picked = []
    while len(picked) < args.rows and any(by_type.values()):
        for t in sorted(by_type):
            if by_type[t] and len(picked) < args.rows:
                picked.append(by_type[t].pop())
    picked.sort()

    emu = prereq_oracle.Emulator(args.exe)
    cases, errors = [], 0
    for pid in picked:
        ids = candidates[pid]
        sub = {i: {"flags": rows[i]["flags"], "conditions": conditions(rows[i])} for i in ids}
        for unit in states_for(ids, rows, quests, random.Random(args.seed * 100003 + pid), args.states):
            try:
                verdict = emu.evaluate(sub, pid, unit)
            except Exception as e:  # recorded, not fatal
                errors += 1
                print("row %d: %s" % (pid, e), file=sys.stderr)
                continue
            cases.append({"id": pid, "unit": unit, "client": verdict})

    doc = {
        "_comment": "Client verdicts for the prerequisite differential (docs/design/semantic-registry.md). "
                    "Generated by tools/semantics/prereq_differential.py with the WildStar client 1.7.8.16042 "
                    "evaluator under Unicorn; replayed by apps/bezgelor_world/test/semantics/prereq_differential_test.exs.",
        "client_build": "1.7.8.16042",
        "seed": args.seed,
        "covered_types": sorted(prereq_oracle.COVERED_TYPES),
        "eligible_rows": len(candidates),
        "sampled_rows": len(picked),
        "errors": errors,
        "cases": cases,
    }
    os.makedirs(os.path.dirname(args.out), exist_ok=True)
    # one case per line, so a regeneration diffs readably
    cases_json = ",\n".join(json.dumps(c, sort_keys=True, separators=(",", ":")) for c in doc.pop("cases"))
    head = json.dumps(doc, sort_keys=True, indent=1)[:-2]
    with open(args.out, "w") as f:
        f.write(head + ',\n "cases": [\n' + cases_json + "\n ]\n}\n")
    print("eligible %d rows, sampled %d, %d cases, %d errors -> %s" % (len(candidates), len(picked), len(cases), errors, args.out))


if __name__ == "__main__":
    main()
