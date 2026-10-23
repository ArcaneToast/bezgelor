#!/usr/bin/env python3
"""Check the zone files (`<Map>.bzz`, tools/terrain/extract_terrain.py) against the
captured creature spawns: the WorldZone the file gives at each spawn's position against
the spawn's own `area_id` (NexusForever's world database, captured on retail).

Usage:
    python3 -I tools/terrain/check_zones.py [--maps NewPlayerExperience] [--dir DIR] [--show 10]

Without --maps: every map that has a zone file in DIR. Prints, per map, how many spawns
the file places in their recorded zone, in a parent or child of it (WorldZone
parentZoneId, zones.json), in another zone, or nowhere, and the commonest disagreements
({recorded -> file: count}).
"""
import argparse
import collections
import json
import math
import os
import struct
import sys

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DATA = os.path.join(REPO, 'apps', 'bezgelor_data', 'priv', 'data')
DEFAULT_DIR = os.environ.get('BEZGELOR_TERRAIN_DIR', os.path.join(
    os.environ.get('XDG_DATA_HOME') or os.path.join(os.path.expanduser('~'), '.local', 'share'), 'bezgelor', 'terrain'))
GRIDS = 128
ORIGIN = 64 * 512


class ZoneFile:
    def __init__(self, path):
        with open(path, 'rb') as f:
            self.data = f.read()
        if self.data[:4] != b'BZZN' or struct.unpack_from('<I', self.data, 4)[0] != 1:
            raise ValueError(f'{path}: not a version 1 zone file')

    def zone(self, x, z):
        tx, tz = x + ORIGIN, z + ORIGIN
        gx, gz = math.floor(tx / 512), math.floor(tz / 512)
        if not (0 <= gx < GRIDS and 0 <= gz < GRIDS):
            return None
        grid, = struct.unpack_from('<I', self.data, 8 + (gz * GRIDS + gx) * 4)
        if not grid:
            return None
        cx, cz = math.floor(tx / 32) % 16, math.floor(tz / 32) % 16
        cell, = struct.unpack_from('<I', self.data, grid + (cz * 16 + cx) * 4)
        if not cell:
            return None
        ids = struct.unpack_from('<4I', self.data, cell)
        index = 0
        if self.data[cell + 16]:
            sx, sz = math.floor(tx) % 32, math.floor(tz) % 32
            index = self.data[cell + 17 + sz * 32 + sx]
        return ids[index]


def rows(name):
    d = json.load(open(os.path.join(DATA, name)))
    return d if isinstance(d, list) else next(v for v in d.values() if isinstance(v, list))


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--maps')
    ap.add_argument('--dir', default=DEFAULT_DIR)
    ap.add_argument('--show', type=int, default=8)
    args = ap.parse_args()
    asset = {r['ID']: r['assetPath'].replace('\\', '/').split('/')[-1] for r in rows('World.json') if r.get('assetPath')}
    maps = args.maps.split(',') if args.maps else sorted(
        f[:-4] for f in os.listdir(args.dir) if f.endswith('.bzz'))
    spawns = json.load(open(os.path.join(DATA, 'creature_spawns.json')))['zone_spawns']
    parent = {z['id']: z.get('parent_zone_id') for z in json.load(open(os.path.join(DATA, 'zones.json')))['zones']}

    def ancestors(zone):
        seen = []
        while zone and zone not in seen:
            seen.append(zone)
            zone = parent.get(zone)
        return seen

    for map_name in maps:
        zf = ZoneFile(os.path.join(args.dir, map_name + '.bzz'))
        same = related = other = nowhere = 0
        diff = collections.Counter()
        for zone in spawns:
            if asset.get(zone['world_id'], '').lower() != map_name.lower():
                continue
            for sp in zone.get('creature_spawns') or []:
                area = sp.get('area_id')
                if not area:
                    continue
                x, _y, z = sp['position']
                found = zf.zone(x, z)
                if found is None or found == 0:
                    nowhere += 1
                elif found == area:
                    same += 1
                elif area in ancestors(found) or found in ancestors(area):
                    related += 1
                else:
                    other += 1
                    diff[(area, found)] += 1
        total = same + related + other + nowhere
        share = 100.0 * same / total if total else 0.0
        print(f'{map_name}: {total} spawns with a zone; {same} in it ({share:.1f}%), {related} in a parent or '
              f'child of it, {other} in another, {nowhere} nowhere')
        if diff and args.show:
            print('   ', ', '.join(f'{a}->{b}: {n}' for (a, b), n in diff.most_common(args.show)))
    return 0


if __name__ == '__main__':
    sys.exit(main())
