"""Bind captured units to the world props they stand on (ActivePropId), from a layout's .dgn.

    python3 -I tools/research/npe/prop_bindings.py --index <Patch/ClientData.index> [--check]

Writes apps/bezgelor_data/priv/data/prop_bindings.json (`--check`: exit 1 when it differs).

A unit created with ServerEntityCreate's WorldPlacement type 1 (ActivePropId) is drawn in place of
that prop of the client's own world; without it the prop is drawn too. The NexusForever capture of
the New Player Experience (world 3460) has the ActivePropId of twelve units of the Exile docking
bay (the two destination monitors and the two Departures Terminals among them), but none for the
five "Screen" units (74908) on the bay's walls, each of which stands on a PRP_DestinationScreen_* prop: the client drew the prop
(Default_Stand, a dark screen) over the unit.

The docking bay is a layout, STR_Layout_ExilesArkShip_Tutorial_DockingBay_001 (the area files'
PROp chunks place it); its .4.dgn holds 4,895 prop records of 0x80 bytes from 0x30 (u32 unique
id +0x00, u64 offset of the model path +0x10 counted from the end of the records, position +0x40).
A captured ActivePropId is (unique id << 32) | a layout word (0x006cc10a for all twelve). The tool
finds the layout's offset from the captured bound units (all must agree), then binds each unbound
captured unit of the world that stands within 0.05 m of one of the layout's props.
"""
import argparse, json, math, os, struct, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'tools', 'archive'))
import unpack  # noqa: E402

WORLD = 3460
LAYOUT = ('Art/Structure/Model/Cities/ArkShip/Layouts/STR_Layout_ExilesArkShip_Tutorial_DockingBay_001_'
          'STR_Layout_ExilesArkShip_Tutorial_DockingBay_001.4.dgn')
SPAWNS = os.path.join(ROOT, 'apps/bezgelor_data/priv/data/creature_spawns.json')
OUT = os.path.join(ROOT, 'apps/bezgelor_data/priv/data/prop_bindings.json')
NEAR = 0.05


def read_layout(index_path, path):
    index = unpack.Index(index_path)
    entry = {e.path.lower(): e for e in index.entries}[path.lower()]
    archive = unpack.ArchiveData(unpack.archive_path_for(index_path))
    b = b''.join(unpack.file_data(archive, entry))
    count, = struct.unpack_from('<I', b, 8)
    base = 0x30 + count * 0x80
    props = {}
    for k in range(count):
        o = 0x30 + k * 0x80
        uid, = struct.unpack_from('<I', b, o)
        ptr, = struct.unpack_from('<Q', b, o + 0x10)
        pos = struct.unpack_from('<3f', b, o + 0x40)
        end = b.find(b'\x00\x00', base + ptr)
        while end >= 0 and (end - base - ptr) % 2:
            end = b.find(b'\x00\x00', end + 1)
        model = b[base + ptr:end].decode('utf-16le', 'replace').split('\\')[-1]
        props[uid] = (pos, model)
    return props


def bindings(props, spawns):
    bound = [s for s in spawns if s.get('active_prop_id') and (s['active_prop_id'] >> 32) in props]
    if not bound:
        sys.exit('no captured unit of world %d is bound to a prop of the layout' % WORLD)
    words = {s['active_prop_id'] & 0xFFFFFFFF for s in bound}
    offsets = [tuple(s['position'][i] - props[s['active_prop_id'] >> 32][0][i] for i in range(3)) for s in bound]
    off = offsets[0]
    if len(words) != 1 or any(math.dist(o, off) > NEAR for o in offsets):
        sys.exit('the captured bindings disagree: words %s offsets %s' % (words, offsets))
    word = words.pop()
    out = []
    for s in spawns:
        if s.get('active_prop_id'):
            continue
        for uid, (pos, model) in props.items():
            world = [pos[i] + off[i] for i in range(3)]
            d = math.dist(world, s['position'])
            if d <= NEAR:
                out.append({
                    'world_id': WORLD, 'creature_id': s['creature_id'], 'position': s['position'],
                    'active_prop_id': (uid << 32) | word, 'prop': uid, 'prop_model': model,
                    'provenance': 'derived',
                    'basis': 'capture spawn %d stands %.3f m from prop %d (%s) of %s; layout word 0x%08x and '
                             'offset from the %d captured ActivePropIds of the layout'
                             % (s['id'], d, uid, model, os.path.basename(LAYOUT), word, len(bound)),
                })
    return sorted(out, key=lambda e: e['prop'])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--index', default=os.path.join(os.environ.get('XDG_DATA_HOME', os.path.expanduser('~/.local/share')),
                                                    'bezgelor/client/Patch/ClientData.index'))
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    spawns = next(z['creature_spawns'] for z in json.load(open(SPAWNS))['zone_spawns'] if z['world_id'] == WORLD)
    doc = {'generated_by': 'tools/research/npe/prop_bindings.py', 'bindings': bindings(read_layout(a.index, LAYOUT), spawns)}
    text = json.dumps(doc, indent=1) + '\n'
    if a.check:
        same = os.path.exists(OUT) and open(OUT).read() == text
        print(OUT, 'is current' if same else 'is stale')
        sys.exit(0 if same else 1)
    open(OUT, 'w').write(text)
    print('wrote', OUT, len(doc['bindings']), 'bindings')


if __name__ == '__main__':
    main()
