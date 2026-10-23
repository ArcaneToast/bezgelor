#!/usr/bin/env python3
"""The player help page of the release notes (docs/players/release-notes.md).

    python3 -I tools/release_notes.py            # write docs/players/release-notes.md
    python3 -I tools/release_notes.py --check    # fail when the committed page is stale

The source is apps/bezgelor_world/priv/release_notes.json, the same file the server reads for the
Field Kit's News tab and `/c news` (BezgelorWorld.BugReport.ReleaseNotes). Keep the file current with
every release (AGENTS.md, "Release notes"), then run this script and commit both.

Standard library only. The page is Markdown: one level-2 heading per release, then "Server" and
"Field Kit x.y.z" level-3 headings with their items as bullets. The HTML comment at the top is stripped
by the portal's renderer and marks the page as generated.
"""
import argparse
import json
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SOURCE = os.path.join(ROOT, "apps", "bezgelor_world", "priv", "release_notes.json")
OUTPUT = os.path.join(ROOT, "docs", "players", "release-notes.md")

INTRO = """<!-- Generated from apps/bezgelor_world/priv/release_notes.json by tools/release_notes.py. Do not edit by hand. -->

# Release notes

What changed in Bezgelor and in the Field Kit add-on, release by release, newest first. A release's
server changes and its Field Kit changes are listed separately. The Field Kit's News tab and the
`/c news` command in the game show the latest of these.
"""


def load(path):
    with open(path, encoding="utf-8") as f:
        entries = json.load(f)
    if not isinstance(entries, list):
        raise SystemExit(f"{path}: the file must hold a JSON array of entries")
    for i, e in enumerate(entries, 1):
        if not isinstance(e, dict) or not e.get("date") or not e.get("title"):
            raise SystemExit(f"{path}: entry {i} needs a date and a title")
        if not e.get("server") and not (e.get("field_kit") or {}).get("items"):
            raise SystemExit(f"{path}: entry {i} has no server or Field Kit items")
    return entries


def render(entries):
    out = [INTRO]
    for e in entries:
        out.append(f"## {e['date']}: {e['title']}\n")
        if e.get("server"):
            out.append("### Server\n")
            out.append("\n".join(f"- {item}" for item in e["server"]) + "\n")
        fk = e.get("field_kit") or {}
        if fk.get("items"):
            version = fk.get("version")
            heading = f"Field Kit {version}" if version else "Field Kit"
            out.append(f"### {heading}\n")
            out.append("\n".join(f"- {item}" for item in fk["items"]) + "\n")
    return "\n".join(out).rstrip("\n") + "\n"


def main(argv):
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--check", action="store_true", help="fail when the page is stale")
    args = parser.parse_args(argv)

    text = render(load(SOURCE))
    if args.check:
        try:
            with open(OUTPUT, encoding="utf-8") as f:
                current = f.read()
        except FileNotFoundError:
            current = ""
        if current != text:
            print(f"{OUTPUT} is stale: run python3 -I tools/release_notes.py", file=sys.stderr)
            return 1
        print(f"{OUTPUT} is current")
        return 0

    with open(OUTPUT, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    print(f"wrote {OUTPUT}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
