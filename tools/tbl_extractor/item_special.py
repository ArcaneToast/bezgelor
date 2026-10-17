#!/usr/bin/env python3
"""
Extract ItemSpecial and the Item2 -> ItemSpecial link (writes
ItemSpecial.json and item_specials.json).

Usage: python3 -I tools/tbl_extractor/item_special.py <DB dir> [--out DIR]

ItemSpecial.tbl has five columns: ID, prerequisiteIdGeneric00, localizedTextIdName,
spell4IdOnEquip, spell4IdOnActivate (there is no cooldown or charge column; the
cast's own Spell4 cooldown applies). Item2.tbl names its row in itemSpecialId00.
items.json has 72k rows without that column, so the link is a compact file of
its own: only items whose ItemSpecial casts something when used (spell4IdOnActivate).

The default output directory is apps/bezgelor_data/priv/data; --out overrides it.
"""
import argparse
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from tbl_extractor import TblExtractor  # noqa: E402

DEFAULT_OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..",
                           "apps", "bezgelor_data", "priv", "data")


def main(db_dir, out_dir):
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
    os.makedirs(out_dir, exist_ok=True)
    for name, key, data in (("ItemSpecial.json", "itemspecial", rows), ("item_specials.json", "itemspecials", links)):
        with open(os.path.join(out_dir, name), "w", encoding="utf-8") as f:
            json.dump({key: data}, f, separators=(",", ":"))
            f.write("\n")
        print(f"{name}: {len(data)} rows")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("db_dir", help="directory holding the .tbl files")
    parser.add_argument("--out", default=DEFAULT_OUT, help="output directory (default: apps/bezgelor_data/priv/data)")
    args = parser.parse_args()
    main(args.db_dir, os.path.abspath(args.out))
