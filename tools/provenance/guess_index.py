#!/usr/bin/env python3
"""Write apps/bezgelor_data/priv/data/guess_index.json: what `!guess` tells a player.

    python3 -I tools/provenance/guess_index.py            # (re)write the file
    python3 -I tools/provenance/guess_index.py --check    # exit 1 when the committed copy is stale

A compact JSON the game server loads at start-up (BezgelorData.Guesses), so the game never parses
Markdown. It is built from the same sources, by the same rules, as the documents it summarises:

  * the fidelity levels of the zones and instances: ZONES of tools/community/fidelity_map.py and
    LEVELS / WORLD_BOSS of tools/community/instance_results.py (docs/community/fidelity-map.md);
  * the labelled guesses of a creature: the records with `provenance: "guess"` found under that
    creature in apps/bezgelor_data/priv/data/instances/*.json (the rules of tools/provenance/report.py,
    which writes docs/community/wildstar-delta.md), and the quest spawns we placed ourselves
    (designed_spawns.json);
  * the vendors whose stock is our own choice (vendor_inventories.json), less those the archived
    retail pages confirm (docs/community/ground-truth-reconciliation.json).

No timestamps: the same inputs give the same bytes.
"""
import collections
import json
import os
import re
import sys

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'tools', 'ground_truth'))
sys.path.insert(0, os.path.join(ROOT, 'tools', 'community'))
sys.path.insert(0, os.path.join(ROOT, 'tools', 'provenance'))

import fidelity_map as fm  # noqa: E402
import instance_results as ir  # noqa: E402
from scope import Ours  # noqa: E402

DATA = os.path.join(ROOT, 'apps', 'bezgelor_data', 'priv', 'data')
OUT = os.path.join(DATA, 'guess_index.json')
RECON = os.path.join(ROOT, 'docs', 'community', 'ground-truth-reconciliation.json')

MAX_GUESSES = 8      # lines kept per creature
MAX_BASIS = 160      # characters of a basis kept

# The scale of docs/community/fidelity-map.md, one line each (what a player is told).
LEVELS = {
    '0': 'not built yet',
    '0+': 'built, but nobody has played it through yet',
    '1': 'playable from start to finish, not yet checked against the original',
    '1+': 'playable, and partly checked against the original',
    '2': 'faithful: every documented rule is in and the guesses are labelled',
    '2+': 'faithful, and partly checked against retail evidence',
    '3': 'checked against retail evidence',
}


def load(path):
    with open(path, encoding='utf8') as f:
        return json.load(f)


def clip(s, n=MAX_BASIS):
    s = re.sub(r'\s+', ' ', s or '').strip()
    s = re.sub(r'\[[A-Z]{1,4}\]:?\s*', '', s)   # source keys such as [BW] mean nothing to a player
    if len(s) > n:
        # a long basis mixes what is known and what is not: keep the parts that say "guess"
        parts = [p for p in re.split(r'(?<=[.;]) ', s) if re.search(r'guess|designed|chosen', p, re.I)]
        if parts:
            s = ' '.join(parts)
    return s if len(s) <= n else s[:n - 3].rstrip() + '...'


def ids_of(o):
    """Creature ids named by a record: creature_id (int or {normal, veteran}), creature_ids, creatures[]."""
    out = []

    def add(v):
        if isinstance(v, bool):
            return
        if isinstance(v, int):
            out.append(v)
        elif isinstance(v, dict):
            for k in ('normal', 'veteran'):
                if isinstance(v.get(k), int):
                    out.append(v[k])

    add(o.get('creature_id'))
    for v in o.get('creature_ids') or []:
        add(v)
    for c in o.get('creatures') or []:
        if isinstance(c, dict):
            add(c.get('creature_id'))
    return sorted(set(out))


def instance_docs(doc):
    return doc['instances'] if isinstance(doc.get('instances'), list) else [doc]


def instance_level(entry):
    lvl = str(entry['level'])
    return lvl.replace('-', ' to ')


def build():
    ours = Ours()
    names = [z[0] for z in fm.ZONES]
    zone_of = fm.zone_resolver(ours, set(names))

    zones = {}
    for zid in sorted(ours.zones):
        n = zone_of(zid)
        if n:
            zones[str(zid)] = n
    rated = {z[0]: {'level': z[2], 'kind': z[1]} for z in fm.ZONES}

    levels_by_slug = {e['slug']: e for e in ir.LEVELS + [ir.WORLD_BOSS]}

    creatures = collections.OrderedDict()
    instances = collections.OrderedDict()
    placed = collections.defaultdict(lambda: [0, 0])  # creature id -> [guessed placements, placements]

    def entry(cid):
        return creatures.setdefault(cid, {'guesses': []})

    files = sorted(f for f in os.listdir(os.path.join(DATA, 'instances')) if f.endswith('.json'))
    for fn in files:
        doc = load(os.path.join(DATA, 'instances', fn))
        for inst in instance_docs(doc):
            slug = inst.get('slug')
            if not slug:
                continue
            meta = levels_by_slug.get(slug)
            rec = {'name': inst.get('name'), 'kind': inst.get('kind'), 'world_id': inst.get('world_id')}
            if meta:
                rec['level'] = instance_level(meta)
                if meta.get('level_override'):
                    rec['creature_levels'] = {k: str(v).replace('-', ' to ') for k, v in sorted(meta['level_override'].items())}
            instances[slug] = rec

            for s in inst.get('spawns') or []:
                for cid in ids_of(s):
                    placed[cid][1] += 1
                    placed[cid][0] += s.get('provenance') == 'guess'

            def walk(o, ids, label, basis, in_spawns):
                if isinstance(o, dict):
                    own = ids_of(o)
                    ids = own or ids
                    name = o.get('name') if isinstance(o.get('name'), str) else None
                    label = name or label
                    b = o.get('basis') if isinstance(o.get('basis'), str) and o.get('basis').strip() else basis
                    if o.get('provenance') == 'guess' and ids and not in_spawns:
                        for cid in ids:
                            e = entry(cid)
                            e.setdefault('instance', slug)
                            what = name or 'the fight as a whole'
                            e['guesses'].append({'what': what, 'basis': clip(b)})
                    for k, v in o.items():
                        walk(v, ids, label, b, in_spawns or k == 'spawns')
                elif isinstance(o, list):
                    for v in o:
                        walk(v, ids, label, basis, in_spawns)

            walk(inst, [], inst.get('name') or slug, '', False)

            for e in inst.get('encounters') or []:
                for cid in ids_of(e):
                    c = entry(cid)
                    c['instance'] = slug
                    c['encounter'] = e.get('name') or e.get('id')
                    if e.get('name'):
                        c['name'] = e['name']

    # quest spawns we placed ourselves
    for sp in load(os.path.join(DATA, 'designed_spawns.json'))['spawns']:
        cid = sp.get('creature_id')
        if isinstance(cid, int):
            placed[cid][1] += 1
            placed[cid][0] += sp.get('provenance') == 'guess'
            if sp.get('provenance') == 'guess':
                e = entry(cid)
                e.setdefault('name', sp.get('name'))
                e.setdefault('quest_spawn', True)

    out_creatures = collections.OrderedDict()
    for cid in sorted(creatures):
        e = creatures[cid]
        seen, kept = set(), []
        for g in e.pop('guesses'):
            key = (g['what'], g['basis'])
            if key in seen:
                continue
            seen.add(key)
            kept.append(g)
        n_guessed, n_total = placed.get(cid, [0, 0])
        if not kept and not n_guessed:
            continue
        e['guesses'] = kept[:MAX_GUESSES]
        if len(kept) > MAX_GUESSES:
            e['more'] = len(kept) - MAX_GUESSES
        if n_guessed:
            e['placed'] = [n_guessed, n_total]
        if 'name' not in e:
            cr = ours.creatures.get(cid)
            name = cr and ours.text(cr.get('name_text_id'))
            if name:
                e['name'] = name
        out_creatures[str(cid)] = e

    # vendors whose stock is our own choice, less the ones the archive confirms
    confirmed = set()
    if os.path.exists(RECON):
        confirmed = {v['creature_id'] for v in load(RECON).get('vendors', []) if v.get('status') == 'confirmed'}
    inv = load(os.path.join(DATA, 'vendor_inventories.json')).get('vendor_inventories') or []
    vendors = sorted({v['creature_id'] for v in inv if v.get('creature_id') not in confirmed})

    return collections.OrderedDict([
        ('schema', 'bezgelor.guess_index.v1'),
        ('generated_by', 'tools/provenance/guess_index.py'),
        ('levels', LEVELS),
        ('rated_zones', rated),
        ('zones', zones),
        ('instances', instances),
        ('creatures', out_creatures),
        ('vendors_guessed', vendors),
    ])


def render():
    """One line per top-level key, and per creature or zone: small diffs, no 700 KB single line."""
    index = build()
    lines = ['{']
    keys = list(index)
    for i, key in enumerate(keys):
        value = index[key]
        comma = ',' if i < len(keys) - 1 else ''
        if key in ('creatures', 'zones', 'instances', 'rated_zones') and isinstance(value, dict):
            lines.append(' %s: {' % json.dumps(key))
            items = list(value.items())
            for j, (k, v) in enumerate(items):
                lines.append('  %s: %s%s' % (json.dumps(k), json.dumps(v, ensure_ascii=False, separators=(',', ':')),
                                              ',' if j < len(items) - 1 else ''))
            lines.append(' }%s' % comma)
        else:
            lines.append(' %s: %s%s' % (json.dumps(key), json.dumps(value, ensure_ascii=False, separators=(',', ':')), comma))
    lines.append('}')
    return '\n'.join(lines) + '\n'


def stale():
    """True when the committed file differs from what the sources give."""
    cur = open(OUT, encoding='utf8').read() if os.path.exists(OUT) else ''
    return cur != render()


def write():
    text = render()
    with open(OUT, 'w', encoding='utf8') as f:
        f.write(text)
    print('wrote', os.path.relpath(OUT, ROOT), '(%d bytes)' % len(text.encode('utf8')))


def main():
    """Also run by tools/provenance/report.py and tools/community/fidelity_map.py, with the same --check."""
    if '--check' in sys.argv:
        if stale():
            print('apps/bezgelor_data/priv/data/guess_index.json is stale: run python3 -I tools/provenance/guess_index.py')
            sys.exit(1)
        return
    write()


if __name__ == '__main__':
    main()
