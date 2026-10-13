#!/usr/bin/env python3
"""Record the WildStar client's own effect values for sampled Spell4Effects rows and unit states.

    $XDG_DATA_HOME/bezgelor/re/ghidra/venv/bin/python -I tools/semantics/effect_differential.py <WildStar64.exe>

Writes apps/bezgelor_world/test/fixtures/semantics/effect_differential.json, which
apps/bezgelor_world/test/semantics/effect_differential_test.exs replays against
`BezgelorWorld.Spell.DamageCalculator.base_value/3` and `level_budget/1` on any machine.

The client's formula (tools/semantics/effect_oracle.py) covers the effect types whose value
comes from the damage formula: Transference 5, Damage 8, Heal 10, DistanceDependentDamage 12,
Absorption 29, DistributedDamage 33, HealShields 118 and DamageShields 138. Every row of the
rarer types is sampled; Damage and Heal rows up to ROWS_PER_TYPE each. Each row runs against
CASES_PER_ROW (caster, target) pairs from a fixed pool of unit states: players at levels 1 to
50 with random stats, and non-player casters (the GameFormula 712 normalisation). Deterministic
for a seed: the same client gives the same file.
"""
import json
import os
import random
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DATA = os.path.join(ROOT, "apps/bezgelor_data/priv/data")
OUT = os.path.join(ROOT, "apps/bezgelor_world/test/fixtures/semantics/effect_differential.json")
ORACLE = os.path.join(ROOT, "tools/semantics/effect_oracle.py")

TYPES = [5, 8, 10, 12, 29, 33, 118, 138]
ROWS_PER_TYPE = 2500
CASES_PER_ROW = 2
SEED = 20261012
FORMULAS = [65, 253, 991, 712, 1266]
CLIENT_BUILD = "1.7.8.16042"


def load(name, key):
    with open(os.path.join(DATA, name)) as f:
        return json.load(f)[key]


def caster_pool(rng):
    pool = []
    levels = [1, 2, 3, 5, 6, 8, 10, 12, 15, 18, 20, 25, 30, 35, 40, 45, 49, 50, 50, 50]
    for i, level in enumerate(levels):
        scale = level / 50.0
        props = {
            "0": round(rng.uniform(0, 600) * scale), "1": round(rng.uniform(0, 600) * scale),
            "2": round(rng.uniform(0, 600) * scale), "3": round(rng.uniform(0, 600) * scale),
            "4": round(rng.uniform(0, 600) * scale), "40": round(rng.uniform(0, 800) * scale),
            "35": round(rng.uniform(0, 4000) * scale + 5, 1), "36": round(rng.uniform(0, 4000) * scale + 5, 1),
            "140": rng.choice([1.0, 1.0, 1.0, 0.7]), "141": rng.choice([1.0, 1.0, 1.1, 0.8]),
            "142": rng.choice([1.0, 1.0, 1.2, 0.9]), "143": rng.choice([1.0, 1.0, 1.05, 0.6]),
        }
        max_health = round(rng.uniform(500, 40000) * max(scale, 0.05))
        max_shield = round(rng.uniform(0, 8000) * scale)
        pool.append({"type": 20, "level": level, "max_health": max_health, "health": rng.randint(1, max_health),
                     "max_shield": max_shield, "shield": rng.randint(0, max_shield), "props": props})
    # non-player casters (creatures): stats large enough to cross the GameFormula 712 cap
    for level in [5, 10, 20, 35, 50, 50]:
        props = {"0": rng.randint(0, 3000), "3": rng.randint(0, 3000), "35": rng.uniform(0, 60000),
                 "36": rng.uniform(0, 60000), "141": 1.0, "142": 1.0, "143": rng.choice([1.0, 1.5])}
        max_health = rng.randint(1000, 500000)
        pool.append({"type": 0, "level": level, "max_health": max_health, "health": rng.randint(1, max_health),
                     "max_shield": 0, "shield": 0, "props": props})
    return pool


def target_pool(rng):
    pool = []
    for _ in range(8):
        max_health = rng.randint(100, 200000)
        max_shield = rng.choice([0, rng.randint(0, 20000)])
        pool.append({"type": rng.choice([0, 20]), "level": rng.randint(1, 50), "max_health": max_health,
                     "health": rng.randint(1, max_health), "max_shield": max_shield,
                     "shield": rng.randint(0, max_shield), "props": {}})
    return pool


def main():
    exe = sys.argv[1]
    python = sys.executable
    rng = random.Random(SEED)
    rows = load("Spell4Effects.json", "spell4effects")
    formulas = {str(r["ID"]): r for r in load("GameFormula.json", "gameformula") if r["ID"] in FORMULAS}
    casters, targets = caster_pool(rng), target_pool(rng)

    by_type = {t: sorted((r for r in rows if r.get("effectType", 0) == t), key=lambda r: r["ID"]) for t in TYPES}
    sampled = []
    for t in TYPES:
        rs = by_type[t]
        sampled += rs if len(rs) <= ROWS_PER_TYPE else sorted(rng.sample(rs, ROWS_PER_TYPE), key=lambda r: r["ID"])

    requests, cases = [], []
    for r in sampled:
        for _ in range(CASES_PER_ROW):
            ci, ti = rng.randrange(len(casters)), rng.randrange(len(targets))
            # the level budget the client's tooltip passes: its own function at the caster's level
            requests.append({"formulas": formulas, "budget_level": casters[ci]["level"]})
            requests.append({"formulas": formulas, "effect": r, "caster": casters[ci], "target": targets[ti],
                             "budget_from": len(requests) - 1})
            cases.append([r["ID"], ci, ti])
    budget_levels = list(range(1, 61)) + [100, 129, 130, 131, 150]
    for level in budget_levels:
        requests.append({"formulas": formulas, "budget_level": level})

    proc = subprocess.Popen([python, "-I", ORACLE, exe], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)
    results = []
    budgets = {}
    for req in requests:
        if "budget_from" in req:
            req = dict(req, budget=results[req.pop("budget_from")]["budget"])
        proc.stdin.write(json.dumps(req) + "\n")
        proc.stdin.flush()
        out = json.loads(proc.stdout.readline())
        if "error" in out:
            raise SystemExit("oracle error on %s: %s" % (json.dumps(req)[:200], out["error"]))
        results.append(out)
    proc.stdin.close()
    proc.wait()

    values = [res["value"] for res in results if "value" in res]
    tail = results[len(results) - len(budget_levels):]
    budgets = [[level, res["budget"]] for level, res in zip(budget_levels, tail)]
    doc = {
        "_comment": "Generated by tools/semantics/effect_differential.py (needs the WildStar client); "
                    "replayed by apps/bezgelor_world/test/semantics/effect_differential_test.exs. "
                    "cases: [Spell4Effects id, caster index, target index, client value].",
        "client_build": CLIENT_BUILD,
        "seed": SEED,
        "types": TYPES,
        "eligible_rows": sum(len(v) for v in by_type.values()),
        "sampled_rows": len(sampled),
        "casters": casters,
        "targets": targets,
        "cases": [c + [round(v, 4)] for c, v in zip(cases, values)],
        "level_budget": [[level, round(b, 5)] for level, b in budgets],
    }
    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    with open(OUT, "w") as f:
        json.dump(doc, f, separators=(",", ":"))
        f.write("\n")
    print("wrote %s: %d cases over %d rows" % (os.path.relpath(OUT, ROOT), len(doc["cases"]), len(sampled)))


if __name__ == "__main__":
    main()
