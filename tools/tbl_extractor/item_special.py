#!/usr/bin/env python3
"""
Extract ItemSpecial and the Item2 -> ItemSpecial link (writes
apps/bezgelor_data/priv/data/ItemSpecial.json and item_specials.json).

Usage: python3 -I tools/tbl_extractor/item_special.py $XDG_DATA_HOME/bezgelor/client-data/DB

ItemSpecial.tbl has five columns: ID, prerequisiteIdGeneric00, localizedTextIdName,
spell4IdOnEquip, spell4IdOnActivate (there is no cooldown or charge column; the
cast's own Spell4 cooldown applies). Item2.tbl names its row in itemSpecialId00.
items.json has 72k rows without that column, so the link is a compact file of its
own: only items whose ItemSpecial casts something when used (spell4IdOnActivate).
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tbl_extractor import TblExtractor  # noqa: E402

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "apps", "bezgelor_data", "priv", "data")


def main(db_dir):
    specials = TblExtractor(os.path.join(db_dir, "ItemSpecial.tbl")).extract()
    items = TblExtractor(os.path.join(db_dir, "Item2.tbl")).extract()
    keep = ("ID", "prerequisiteIdGeneric00", "spell4IdOnEquip", "spell4IdOnActivate")
    rows = [{k: s[k] for k in keep} for s in specials]
    activating = {s["ID"] for s in specials if s["spell4IdOnActivate"]}
    links = [
        {"ID": i["ID"], "itemSpecialId00": i["itemSpecialId00"]}
        for i in items
        if i["itemSpecialId00"] in activating
    ]
    for name, key, data in (("ItemSpecial.json", "itemspecial", rows), ("item_specials.json", "itemspecials", links)):
        with open(os.path.join(OUT, name), "w", encoding="utf-8") as f:
            json.dump({key: data}, f, separators=(",", ":"))
            f.write("\n")
        print(f"{name}: {len(data)} rows")


if __name__ == "__main__":
    main(sys.argv[1])
