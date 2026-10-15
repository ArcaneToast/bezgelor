#!/usr/bin/env python3
"""
Add NexusForever's `ActivePropId` to creature_spawns.json, and drop captures
that are the same unit twice.

Retail binds some units to a prop of the client's own world file: the Field
Assignment Terminal in Thayd, Transmat Terminals, mailboxes, doors. The capture
(NexusForever.WorldDatabase `entity.ActivePropId`) records which prop. The
server tells the client with ServerEntityCreate's WorldPlacement
(`BezgelorProtocol.Packets.World.ServerEntityCreate`); without it the client
draws the prop and the unit's model on top of each other.

creature_spawns.json was written before the importer carried the column, and a
full re-import would lose the later hand edits to its object spawns, so this
patches the file in place: each spawn gets `active_prop_id` (only when the
capture had one) from the SQL entity with the same world, creature, entity type
and position. Idempotent.

Duplicates: two captures of the same creature, same entity type, at the same
spot (within 5 cm) are one unit captured twice (NexusForever's tutorial worlds
have four such pairs); the later one is removed.

Usage:
    python3 add_active_props.py [--check]
"""

import argparse
import collections
import json
import math
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from nexusforever_converter import SQLParser  # noqa: E402

SQL_DIR = HERE / "nexusforever_sql"
DATA = HERE.parent.parent / "apps/bezgelor_data/priv/data/creature_spawns.json"

DUPLICATE_RADIUS = 0.05


def spawn_key(world_id, creature_id, entity_type, position):
    return (world_id, creature_id, entity_type, tuple(round(float(c), 3) for c in position))


def sql_props():
    """{key: [active_prop_id, ...]} in file order (0 where the capture had none)."""
    props = collections.defaultdict(list)
    for sql in sorted(SQL_DIR.rglob("*.sql")):
        entities, _, _ = SQLParser.parse_sql_file(sql)
        for e in entities:
            props[spawn_key(e.world_id, e.creature_id, e.entity_type, e.position)].append(e.active_prop_id or 0)
    return props


def patch(data, props):
    """Set `active_prop_id`; returns (set, unmatched)."""
    seen = collections.Counter()
    set_count = 0
    unmatched = 0
    for zone in data["zone_spawns"]:
        for list_name in ("creature_spawns", "object_spawns"):
            for s in zone[list_name]:
                if "entity_type" not in s or "creature_id" not in s:
                    continue
                key = spawn_key(zone["world_id"], s["creature_id"], s["entity_type"], s["position"])
                candidates = props.get(key)
                if not candidates:
                    unmatched += 1
                    continue
                i = seen[key]
                seen[key] += 1
                prop = candidates[i] if i < len(candidates) else candidates[-1]
                if prop:
                    s["active_prop_id"] = prop
                    set_count += 1
                else:
                    s.pop("active_prop_id", None)
    return set_count, unmatched


def drop_duplicates(data):
    """Remove a later capture of the same creature and entity type within 5 cm of an earlier one."""
    removed = []
    for zone in data["zone_spawns"]:
        kept = []
        by_creature = collections.defaultdict(list)
        for s in zone["creature_spawns"]:
            twin = next(
                (
                    k
                    for k in by_creature[(s["creature_id"], s.get("entity_type"))]
                    if math.dist(k["position"], s["position"]) < DUPLICATE_RADIUS
                ),
                None,
            )
            if twin is not None:
                removed.append((zone["world_id"], s["id"], twin["id"], s["creature_id"]))
                continue
            by_creature[(s["creature_id"], s.get("entity_type"))].append(s)
            kept.append(s)
        zone["creature_spawns"] = kept
    return removed


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true", help="report only; do not write")
    args = ap.parse_args()

    data = json.loads(DATA.read_text())
    set_count, unmatched = patch(data, sql_props())
    removed = drop_duplicates(data)

    print(f"active_prop_id set on {set_count} spawns; {unmatched} spawns without a matching capture")
    for world, sid, twin, creature in removed:
        print(f"  removed duplicate capture: world {world}, creature {creature}, id {sid} (same unit as id {twin})")

    if not args.check:
        DATA.write_text(json.dumps(data, indent=2))
        print(f"wrote {DATA}")


if __name__ == "__main__":
    main()
