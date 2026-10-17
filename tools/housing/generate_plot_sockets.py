#!/usr/bin/env python3
"""Where each housing plot lies in its world: WorldSocket.tbl read as a grid rectangle.

A HousingPlotInfo row names its plot's WorldSocket (`worldSocketId`). The
WorldSocket row has four bounds and an average height:

    bounds0, bounds1, bounds2, bounds3, averageHeight

Read as a rectangle on the world's 32 m cell grid (x0, z0, x1, z1; cell 0 is at
-32768, half of NexusForever's 512 x 128 map), plot 0 of the residence sky plot
(socket 1159: 1069, 1068, 1071, 1070) covers x 1440..1504 and z 1408..1472,
whose centre is (1472, 1440), the origin the decor placement bounds use
(`Housing.Rules`); the small plots are one cell (32 m) and the large ones two.
The average height is in eighths of a metre above -2048: socket 1163's 10666 is
-714.75 m, and the ground WorldLocation2 rows of the sky plot are at -714.709.

Writes `apps/bezgelor_data/priv/data/housing_plot_sockets.json`:

    {"sockets": [{"socket_id", "world_id", "x_min", "z_min", "x_max", "z_max", "y",
                  "provenance", "basis"}]}

Usage (from the repository root):

    python3 -I tools/housing/generate_plot_sockets.py [--client-db $XDG_DATA_HOME/bezgelor/client-data/DB]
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

CELL = 32.0
ORIGIN = -32768.0


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--client-db', default=os.path.join(DATA_HOME, 'client-data', 'DB'))
    ap.add_argument('--out', default=DATA + 'housing_plot_sockets.json')
    args = ap.parse_args()

    from tbl_extractor import TblExtractor

    sockets = {r['ID']: r for r in TblExtractor(os.path.join(args.client_db, 'WorldSocket.tbl')).extract()}
    with open(DATA + 'HousingPlotInfo.json') as f:
        plots = list(json.load(f).values())[0]

    records = []
    for socket_id in sorted({p['worldSocketId'] for p in plots}):
        s = sockets.get(socket_id)
        if not s:
            continue
        records.append({
            'socket_id': socket_id,
            'world_id': s['worldId'],
            'x_min': s['bounds0'] * CELL + ORIGIN,
            'z_min': s['bounds1'] * CELL + ORIGIN,
            'x_max': s['bounds2'] * CELL + ORIGIN,
            'z_max': s['bounds3'] * CELL + ORIGIN,
            'y': s['averageHeight'] / 8.0 - 2048.0,
            'provenance': 'derived',
            'basis': 'WorldSocket %d bounds %d,%d,%d,%d as a rectangle of 32 m cells from -32768; '
                     'plot 0 of world 1229 (socket 1159) comes out centred on (1472, 1440), the decor '
                     'placement origin; height in eighths of a metre above -2048 (the sky plot ground is -714.7)'
                     % (socket_id, s['bounds0'], s['bounds1'], s['bounds2'], s['bounds3']),
        })

    with open(args.out, 'w') as f:
        json.dump({'source': 'client tables WorldSocket, HousingPlotInfo (tools/housing/generate_plot_sockets.py)',
                   'sockets': records}, f, indent=1)
        f.write('\n')
    print('%d plot sockets -> %s' % (len(records), args.out))
    for r in records:
        if r['world_id'] == 1229:
            print('  %4d x %7.1f..%7.1f z %7.1f..%7.1f y %.2f' % (r['socket_id'], r['x_min'], r['x_max'], r['z_min'], r['z_max'], r['y']))


if __name__ == '__main__':
    main()
