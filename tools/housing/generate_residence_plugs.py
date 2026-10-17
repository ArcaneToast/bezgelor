#!/usr/bin/env python3
"""Which HousingResidenceInfo row each house plug uses.

The client never links a house plug (HousingPlugItem on a house plot) to its
HousingResidenceInfo row: the server sends the row's id in
ServerHousingResidences (ResidenceInfoId), and the client reads the row's
default roof, entryway and door to pick the hook type of the Remodel lists
(0x140734ec0, 0x140734fc0, 0x1407355f0; hook type 63, which matches nothing,
without a row) and its inside/outside WorldLocation2 for the house's
entrances (0x1405af080). This tool rebuilds the link from the client tables:
a plug uses the row whose inside or outside WorldLocation2 lies in one of the
plug's worlds (`worldIdPlug00..03`), when exactly one row's does. Every house
plug with parts matches one row that way, and the names agree (Cozy Cassian
House -> row 22, whose default roof's model is PRP_Roof_CassianSmall_A).

Plugs without a match (the Starter Tent, the Construction Yard, the Large
Granok House and the unnamed plot-type-42 plugs) get no record: ResidenceInfoId 0, the plug's
model as it is. Writes `apps/bezgelor_data/priv/data/housing_residence_plugs.json`:

    {"plugs": [{"plug_item_id", "residence_info_id", "name_text_id", "provenance", "basis"}]}

The plug's name is the client's text (HousingPlugItem.localizedTextIdName): the
record keeps its id, and `BezgelorData.Names.name(:housing_plug, plug_item_id)`
resolves it from the extracted tables when the server loads.

Usage (from the repository root):

    python3 -I tools/housing/generate_residence_plugs.py [--client-db $XDG_DATA_HOME/bezgelor/client-data/DB]
"""
import argparse
import json
import os
DATA_HOME = os.path.join(os.environ.get('XDG_DATA_HOME') or os.path.expanduser('~/.local/share'), 'bezgelor')  # external inputs live here by default
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'tools', 'tbl_extractor'))
DATA = os.path.join(ROOT, 'apps', 'bezgelor_data', 'priv', 'data') + os.sep

# HousingPlotType of the house plugs: Cozy (43), Spacious (44), Large (45), and
# the house plot's own (42).
HOUSE_PLOT_TYPES = {42, 43, 44, 45}


def table(name):
    with open(DATA + name + '.json') as f:
        return list(json.load(f).values())[0]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--client-db', default=os.path.join(DATA_HOME, 'client-data', 'DB'))
    ap.add_argument('--out', default=DATA + 'housing_residence_plugs.json')
    args = ap.parse_args()

    from tbl_extractor import TblExtractor

    locations = {r['ID']: r for r in TblExtractor(os.path.join(args.client_db, 'WorldLocation2.tbl')).extract()}
    with open(DATA + 'texts.json') as f:
        texts = json.load(f)['texts']

    infos = sorted(table('HousingResidenceInfo'), key=lambda r: r['ID'])
    plugs = [p for p in table('HousingPlugItem') if p['housingPlotTypeId'] in HOUSE_PLOT_TYPES]

    def worlds_of_info(r):
        out = set()
        for side in ('Inside', 'Outside'):
            for i in range(4):
                loc = locations.get(r['worldLocation2Id%s%02d' % (side, i)])
                if loc and loc['worldId']:
                    out.add(loc['worldId'])
        return out

    records = []
    for p in sorted(plugs, key=lambda p: p['ID']):
        worlds = {p['worldIdPlug%02d' % i] for i in range(4)} - {0}
        linked = [r for r in infos if worlds & worlds_of_info(r)]
        if len(linked) != 1:
            continue
        r = linked[0]
        shared = ', '.join(str(w) for w in sorted(worlds & worlds_of_info(r)))
        records.append({
            'plug_item_id': p['ID'],
            'residence_info_id': r['ID'],
            # The plug's name is the client's text (HousingPlugItem.localizedTextIdName);
            # keep its id, not the string (BezgelorData.Names resolves it at load).
            'name_text_id': p['localizedTextIdName'],
            'provenance': 'derived',
            'basis': 'HousingResidenceInfo %d: its inside/outside WorldLocation2 is in world %s, '
                     'one of the plug\'s worldIdPlug.' % (r['ID'], shared),
        })

    with open(args.out, 'w') as f:
        json.dump({'source': 'client tables HousingPlugItem, HousingResidenceInfo, WorldLocation2, texts '
                             '(tools/housing/generate_residence_plugs.py)',
                   'plugs': records}, f, indent=1)
        f.write('\n')
    print('%d house plugs -> %s' % (len(records), args.out))
    for r in records:
        print('  %4d %-28s -> %d (%s)' % (r['plug_item_id'], texts.get(str(r['name_text_id']), ''),
                                         r['residence_info_id'], r['provenance']))


if __name__ == '__main__':
    main()
