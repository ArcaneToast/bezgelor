#!/usr/bin/env python3
"""The display infos of housing's usable decor (active props).

HousingDecorInfo.creature2IdActiveProp names the creature a usable decor spawns;
the server's creature table has only each creature's display *group*. This tool
resolves a display info for each (the first Creature2DisplayGroupEntry of the
group, as tools/designed_spawns does) and writes
`apps/bezgelor_data/priv/data/housing_props.json`:

    {"props": {"<creature2 id>": {"display_info": n, "name_text_id": n}}}

Usage (from the repository root):

    python3 tools/housing/generate_props.py [--client-db $XDG_DATA_HOME/bezgelor/client-data/DB]
"""
import argparse
import collections
import json
import os
DATA_HOME = os.path.join(os.environ.get('XDG_DATA_HOME') or os.path.expanduser('~/.local/share'), 'bezgelor')  # external inputs live here by default
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'tools', 'tbl_extractor'))
DATA = os.path.join(ROOT, 'apps', 'bezgelor_data', 'priv', 'data') + os.sep


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--client-db', default=os.path.join(DATA_HOME, 'client-data', 'DB'))
    ap.add_argument('--out', default=DATA + 'housing_props.json')
    args = ap.parse_args()

    from tbl_extractor import TblExtractor

    entries = collections.defaultdict(list)
    for r in TblExtractor(os.path.join(args.client_db, 'Creature2DisplayGroupEntry.tbl')).extract():
        entries[r['creature2DisplayGroupId']].append(r)
    creatures = {c['ID']: c for c in TblExtractor(os.path.join(args.client_db, 'Creature2.tbl')).extract()}

    with open(DATA + 'HousingDecorInfo.json') as f:
        decor = json.load(f)['housingdecorinfo']
    wanted = sorted({d['creature2IdActiveProp'] for d in decor if d['creature2IdActiveProp']})

    props = {}
    for cid in wanted:
        c = creatures.get(cid)
        if not c:
            continue
        es = sorted(entries.get(c['creature2DisplayGroupId'], []), key=lambda e: e['id'])
        props[str(cid)] = {
            'display_info': es[0]['creature2DisplayInfoId'] if es else 0,
            'name_text_id': c.get('localizedTextIdName', 0),
        }

    with open(args.out, 'w') as f:
        json.dump({'source': 'client tables Creature2, Creature2DisplayGroupEntry', 'props': props}, f, indent=1, sort_keys=True)
    print('%d active props -> %s' % (len(props), args.out))


if __name__ == '__main__':
    main()
