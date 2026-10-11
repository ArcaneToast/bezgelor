#!/usr/bin/env python3
"""Import NexusForever world-database vendor data into entity_vendors.json.

NexusForever keeps NPC vendors in its world database (entity_vendor,
entity_vendor_category, entity_vendor_item, keyed by entity id). The only
published rows are in NexusForever's obsolete base dump
(Obsolete/Database/Base/World.sql): one vendor, entity 263029 (creature 24491,
"Supply Officer Mazzu", world 870). The NexusForever.WorldDatabase repository
used for the spawn import has no vendor rows.

bezgelor's spawns don't carry NexusForever entity ids, so vendors are keyed by
creature id (every spawn of the creature sells the same items).

Usage:
    python3 tools/spawn_importer/nf_vendor_import.py \
        ../nexusforever/Obsolete/Database/Base/World.sql \
        apps/bezgelor_data/priv/data/entity_vendors.json
"""
import json
import re
import sys


def rows(sql: str, table: str):
    """Value tuples of every `INSERT INTO `table` (...) VALUES ...;` statement."""
    out = []
    for m in re.finditer(r"INSERT INTO `%s` \(([^)]*)\) VALUES(.*?);\n" % re.escape(table), sql, re.S):
        cols = [c.strip(" `") for c in m.group(1).split(",")]
        for tup in re.finditer(r"\(([^()]*)\)", m.group(2)):
            values = [v.strip().strip("'") for v in tup.group(1).split(",")]
            out.append(dict(zip(cols, values)))
    return out


def num(v):
    return float(v) if "." in v else int(v)


def main(sql_path, out_path):
    sql = open(sql_path, encoding="utf-8", errors="replace").read()
    entities = {int(r["id"]): r for r in rows(sql, "entity")}
    vendors = []
    for v in rows(sql, "entity_vendor"):
        eid = int(v["id"])
        entity = entities[eid]
        cats = [{"index": int(c["index"]), "localised_text_id": int(c["localisedTextId"])}
                for c in rows(sql, "entity_vendor_category") if int(c["id"]) == eid]
        items = []
        for i in rows(sql, "entity_vendor_item"):
            if int(i["id"]) != eid:
                continue
            item = {"index": int(i["index"]), "category_index": int(i["categoryIndex"]),
                    "item_id": int(i["itemId"])}
            # Later NexusForever schemas add ExtraCost1/2 (type, quantity, id).
            for n in (1, 2):
                item["extra_cost%d" % n] = {
                    "type": int(i.get("extraCost%dType" % n, 0)),
                    "quantity": int(i.get("extraCost%dQuantity" % n, 0)),
                    "item_or_currency_id": int(i.get("extraCost%dItemOrCurrencyId" % n, 0)),
                }
            items.append(item)
        vendors.append({
            "ID": int(entity["creature"]),
            "entity_id": eid,
            "world_id": int(entity["world"]),
            "position": [num(entity["x"]), num(entity["y"]), num(entity["z"])],
            "buy_price_multiplier": float(v["buyPriceMultiplier"]),
            "sell_price_multiplier": float(v["sellPriceMultiplier"]),
            "categories": sorted(cats, key=lambda c: c["index"]),
            "items": sorted(items, key=lambda i: i["index"]),
        })
    with open(out_path, "w") as f:
        json.dump({"source": "NexusForever Obsolete/Database/Base/World.sql (entity_vendor*)",
                   "entity_vendors": vendors}, f, indent=1)
    print("wrote %d vendors (%d items)" % (len(vendors), sum(len(v["items"]) for v in vendors)))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
