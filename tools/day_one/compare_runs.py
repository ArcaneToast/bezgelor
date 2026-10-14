#!/usr/bin/env python3
"""Compare day-one runs: a set of published reports against an earlier set.

The inputs are published run reports (`bezgelor.day_one.v1`, written by
tools/day_one/publish_report.py). Output: a markdown page and a JSON file with, per run,
the level reached, the time of each level, deaths, quests completed and the quests that
were taken but never finished, and for runs of the same class the change against the
earlier report.

Usage:
  python3 -I tools/day_one/compare_runs.py --title "..." --before A.json B.json --after C.json D.json \\
      --out docs/community/test-reports/NAME   (writes NAME.md and NAME.json)

`--before` runs are matched to `--after` runs by class, faction and race.
"""
import argparse
import json
import os

SCHEMA = "bezgelor.day_one.comparison.v1"
OPEN_STATES = ("accepted", "achieved", "offered")


def load(path):
    with open(path, encoding="utf8") as f:
        r = json.load(f)
    r["_file"] = os.path.basename(path)
    return r


def key(r):
    return (r.get("class"), r.get("faction"), r.get("race") or "human")


def level_times(r):
    """{level: seconds at which it was reached}, the first time."""
    out = {}
    for lv in r.get("levels", []):
        out.setdefault(lv["level"], lv["at_s"])
    return out


def per_level(times):
    """{level: seconds spent at the level before the next}."""
    ls = sorted(times)
    return {a: round(times[b] - times[a], 1) for a, b in zip(ls, ls[1:])}


def open_quests(r):
    return [q for q in r.get("quests", []) if q.get("state") in OPEN_STATES]


def summary(r):
    t = level_times(r)
    return {
        "file": r["_file"],
        "class": r.get("class"),
        "faction": r.get("faction"),
        "race": r.get("race") or "human",
        "commit": r.get("commit"),
        "result": r.get("result"),
        "final_level": r.get("final_level"),
        "runtime_s": r.get("runtime_s"),
        "deaths": r.get("deaths"),
        "quests_completed": r.get("quests_completed"),
        "quests_attempted": r.get("quests_attempted"),
        "level_at_s": {str(k): v for k, v in sorted(t.items())},
        "seconds_per_level": {str(k): v for k, v in per_level(t).items()},
        "open_quests": [{"id": q["id"], "title": q.get("title"), "level": q.get("level"), "state": q.get("state")} for q in open_quests(r)],
        "blocker_kinds": count_kinds(r),
        "counters": {k: r.get("counters", {}).get(k) for k in ("kills", "fights_died", "fights_killed", "csi_answered", "casts", "repairs")},
    }


def count_kinds(r):
    out = {}
    for b in r.get("blockers", []):
        out[b["kind"]] = out.get(b["kind"], 0) + b.get("count", 1)
    return dict(sorted(out.items()))


def fmt(v, nd=0):
    if v is None:
        return ""
    return f"{v:.{nd}f}" if isinstance(v, float) else str(v)


def render(title, before, after, intro):
    bmap = {key(r): summary(r) for r in before}
    amap = [summary(r) for r in after]
    lines = [f"# {title}", ""]
    if intro:
        lines += [intro, ""]
    lines += [
        "## Result per run",
        "",
        "| Run | Class | Report | Level | Runtime (s) | Quests completed | Deaths | Taken, not finished | Earlier: level | Earlier: quests | Earlier: deaths |",
        "|---|---|---|---|---|---|---|---|---|---|---|",
    ]
    for a in amap:
        b = bmap.get((a["class"], a["faction"], a["race"]))
        name = f"{a['faction']}" + (f", {a['race']}" if a["race"] != "human" else "")
        lines.append(
            f"| {name} | {a['class']} | `{a['file'].replace('day-one-', '').replace('.json', '')}` | {a['final_level']} | {fmt(a['runtime_s'])} | {a['quests_completed']} of {a['quests_attempted']} | {a['deaths']} | {len(a['open_quests'])} | "
            + (f"{b['final_level']} | {b['quests_completed']} of {b['quests_attempted']} | {b['deaths']} |" if b else " | | |")
        )
    lines += ["", "## Seconds at which each level was reached", ""]
    levels = sorted({int(k) for a in amap for k in a["level_at_s"]} | {int(k) for b in bmap.values() for k in b["level_at_s"]})
    lines.append("| Run | " + " | ".join(str(l) for l in levels) + " |")
    lines.append("|---|" + "---|" * len(levels))
    for a in amap:
        b = bmap.get((a["class"], a["faction"], a["race"]))
        name = f"{a['class']} ({a['faction']}{', ' + a['race'] if a['race'] != 'human' else ''})"
        lines.append(f"| {name} | " + " | ".join(fmt(a["level_at_s"].get(str(l))) for l in levels) + " |")
        if b:
            lines.append(f"| {name}, earlier | " + " | ".join(fmt(b["level_at_s"].get(str(l))) for l in levels) + " |")
    lines += ["", "## Seconds spent at each level", ""]
    lines.append("| Run | " + " | ".join(str(l) for l in levels) + " |")
    lines.append("|---|" + "---|" * len(levels))
    for a in amap:
        b = bmap.get((a["class"], a["faction"], a["race"]))
        name = f"{a['class']} ({a['faction']}{', ' + a['race'] if a['race'] != 'human' else ''})"
        lines.append(f"| {name} | " + " | ".join(fmt(a["seconds_per_level"].get(str(l))) for l in levels) + " |")
        if b:
            lines.append(f"| {name}, earlier | " + " | ".join(fmt(b["seconds_per_level"].get(str(l))) for l in levels) + " |")
    lines += ["", "## Quests taken and not finished", ""]
    for a in amap:
        b = bmap.get((a["class"], a["faction"], a["race"]))
        name = f"{a['class']} ({a['faction']}{', ' + a['race'] if a['race'] != 'human' else ''})"
        before_ids = {q["id"] for q in b["open_quests"]} if b else set()
        lines.append(f"**{name}**: " + (", ".join(f"{q['id']} {q['title']} (level {q['level']}, {q['state']})" for q in a["open_quests"]) or "none"))
        lines.append("")
        if b:
            new = [q for q in a["open_quests"] if q["id"] not in before_ids]
            gone = [q for q in b["open_quests"] if q["id"] not in {x["id"] for x in a["open_quests"]}]
            lines.append(
                "Not open in the earlier run: " + (", ".join(f"{q['id']} {q['title']}" for q in new) or "none")
                + ". Open then, not now (finished, or not reached): " + (", ".join(f"{q['id']} {q['title']}" for q in gone) or "none") + "."
            )
            lines.append("")
    lines += ["## Blockers by kind", "", "| Run | " + " | ".join(sorted({k for a in amap for k in a["blocker_kinds"]})) + " |"]
    kinds = sorted({k for a in amap for k in a["blocker_kinds"]})
    lines.append("|---|" + "---|" * len(kinds))
    for a in amap:
        name = f"{a['class']} ({a['faction']}{', ' + a['race'] if a['race'] != 'human' else ''})"
        lines.append(f"| {name} | " + " | ".join(fmt(a["blocker_kinds"].get(k, 0)) for k in kinds) + " |")
    lines.append("")
    doc = {
        "schema": SCHEMA,
        "title": title,
        "runs": amap,
        "earlier": [bmap[k] for k in bmap],
    }
    return "\n".join(lines) + "\n", doc


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--title", required=True)
    ap.add_argument("--intro", default="")
    ap.add_argument("--before", nargs="*", default=[])
    ap.add_argument("--after", nargs="+", required=True)
    ap.add_argument("--out", required=True)
    args = ap.parse_args()
    md, doc = render(args.title, [load(p) for p in args.before], [load(p) for p in args.after], args.intro)
    with open(args.out + ".md", "w", encoding="utf8") as f:
        f.write(md)
    with open(args.out + ".json", "w", encoding="utf8") as f:
        json.dump(doc, f, indent=2, ensure_ascii=False)
    print(args.out + ".md", args.out + ".json")


if __name__ == "__main__":
    main()
