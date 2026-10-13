#!/usr/bin/env python3
"""Apply the facts that settle a field we labelled `guess`.

    python3 -I tools/ground_truth/apply_facts.py --dry-run   # list what would change
    python3 -I tools/ground_truth/apply_facts.py             # rewrite the instance files

Today that is one field: the estimated maximum health of a creature in a built raid
(`est_max_health`, written by tools/research/gen_common.py from the client-table formula and labelled
guess). Where an archived Jabbithole page gives the creature's health at one level, the creature is in
the same instance and at the same level, and the figure is within a factor of 1.7 of the formula's, the
archive's health replaces the estimate, with provenance `reference` and the citation in `basis`. The
formula's value is kept as `computed_max_health` (it is what the server uses today).

Not applied, on purpose: pages that pool several levels or modes, matches by name only, figures more
than a factor 1.7 from the formula (those are listed in docs/community/ground-truth-reconciliation.md
for a person to look at). Idempotent. Run it after `tools/research/overlay.py` regenerates a raid.
"""
import argparse
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gt_common as g  # noqa: E402

RATIO = (1 / 1.7, 1.7)


def facts():
    p = os.path.join(g.FACTS, 'jabbithole_creatures.json')
    return json.load(open(p, encoding='utf8'))['creatures'] if os.path.exists(p) else {}


def candidate(entry, rec):
    """Why an entry can or cannot take the archive's health: (ok, reason)."""
    if rec['match']['how'] not in ('name+instance', 'name+instance (pages agree)'):
        return False, 'matched by %s' % rec['match']['how']
    lv, hp = rec.get('level'), rec.get('health')
    if not lv or not hp:
        return False, 'page has no level or health'
    l, h = lv['value'], hp['value']
    mine = entry.get('level')
    if l[0] != l[1] or h[0] != h[1]:
        return False, 'page pools several levels'
    if not (isinstance(mine, list) and len(mine) == 2 and mine[0] == mine[1] == l[0]):
        return False, 'level differs (%s vs %s)' % (mine, l)
    ratio = h[0] / entry['est_max_health']
    if not (RATIO[0] <= ratio <= RATIO[1]):
        return False, 'health %s is %.2fx the formula (review by hand)' % (h[0], ratio)
    return True, ''


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--dry-run', action='store_true')
    a = ap.parse_args()
    fx = facts()
    d = os.path.join(g.DATA, 'instances')
    total = 0
    changed_files = 0
    for f in sorted(os.listdir(d)):
        path = os.path.join(d, f)
        raw = open(path, encoding='utf8').read()
        data = json.loads(raw)
        n = [0]
        # several Creature2 rows of one name in one instance (modes, tiers) with different formula values: the
        # page cannot say which row its figure belongs to
        by_name = {}

        def collect(o):
            if isinstance(o, dict):
                if isinstance(o.get('creature_id'), int) and isinstance(o.get('est_max_health'), int):
                    by_name.setdefault(o.get('name'), set()).add(o['est_max_health'])
                for v in o.values():
                    collect(v)
            elif isinstance(o, list):
                for v in o:
                    collect(v)

        collect(data)

        def walk(o):
            if isinstance(o, dict):
                if isinstance(o.get('creature_id'), int) and isinstance(o.get('est_max_health'), int):
                    rec = fx.get(str(o['creature_id']))
                    if rec and len(by_name.get(o.get('name'), ())) == 1 and o.get('provenance') != 'reference' and 'computed_max_health' not in o:
                        ok, why = candidate(o, rec)
                        if ok:
                            h = rec['health']
                            cite = ('Jabbithole (archived) health %s at level %s: %s (snapshot %s, %s); the client-table formula gives %s'
                                    % ('{:,}'.format(h['value'][0]), rec['level']['value'][0], h['source'], h['snapshot'],
                                       h['game_version'], '{:,}'.format(o['est_max_health'])))
                            print('  %s: %s (%s) %s -> %s' % (f, o.get('name'), o['creature_id'], '{:,}'.format(o['est_max_health']),
                                                              '{:,}'.format(h['value'][0])))
                            o['computed_max_health'] = o['est_max_health']
                            o['est_max_health'] = h['value'][0]
                            o['est_max_health_label'] = 'reference: ' + cite
                            o['provenance'] = 'reference'
                            o['basis'] = cite
                            n[0] += 1
                for v in list(o.values()):
                    walk(v)
            elif isinstance(o, list):
                for v in o:
                    walk(v)

        walk(data)
        if n[0]:
            total += n[0]
            changed_files += 1
            if not a.dry_run:
                with open(path, 'w', encoding='utf8') as fh:
                    fh.write(json.dumps(data, indent=1, ensure_ascii=False) + '\n')
    print('%s %d creature health estimates in %d files' % ('would update' if a.dry_run else 'updated', total, changed_files))
    return 0


if __name__ == '__main__':
    sys.exit(main())
