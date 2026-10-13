#!/usr/bin/env python3
"""Ask the fact store.

    python3 -I tools/ground_truth/query.py creature 17160      # level, health, abilities, drops, stock of a Creature2 id
    python3 -I tools/ground_truth/query.py creature "Blade-Wind the Invoker"
    python3 -I tools/ground_truth/query.py item 14401          # where an Item2 id dropped, was sold, was a quest reward
    python3 -I tools/ground_truth/query.py quest 3651          # a Quest2 id
    python3 -I tools/ground_truth/query.py guide Stormtalon    # Dulfy and patch-note facts mentioning a subject

Every line carries its source (the archived page) and the game version the source records. Drop counts are shares of
recorded drops, not per-kill rates.
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gt_common as g  # noqa: E402


def load(name):
    p = os.path.join(g.FACTS, name)
    return json.load(open(p, encoding='utf8')) if os.path.exists(p) else {}


def show(label, fact):
    print('  %-12s %s' % (label, json.dumps(fact['value'], ensure_ascii=False)[:300]))
    print('  %-12s %s  [%s, %s]' % ('', fact['source'], fact['game_version'], fact['snapshot'][:10]))


def creature(arg):
    cs = load('jabbithole_creatures.json').get('creatures', {})
    ids = [arg] if arg.isdigit() else [i for i, r in cs.items() if r['name'].lower() == arg.lower()]
    drops, stock = load('jabbithole_drops.json').get('creatures', {}), load('jabbithole_vendors.json').get('creatures', {})
    for i in ids:
        r = cs.get(i)
        print('Creature2 %s %s' % (i, r['name'] if r else '(no fact)'))
        if not r:
            continue
        print('  matched      %s (%s), Jabbithole zone %s' % (r['match']['how'], r['match']['page'], r['match']['jabbithole_zone']))
        for k in ('level', 'health', 'rank', 'eliteness', 'reaction', 'abilities'):
            if k in r:
                show(k, r[k])
        if i in drops:
            d = drops[i]['drops']['value']
            print('  drops        %d items of %s recorded drops (first: %s)' % (len(d['items']), d['of'], d['items'][:3]))
        if i in stock:
            print('  sells        %d items (first: %s)' % (len(stock[i]['stock']['value']), stock[i]['stock']['value'][:3]))


def item(arg):
    n = int(arg)
    print('Item2 %d' % n)
    for i, r in load('jabbithole_drops.json').get('creatures', {}).items():
        v = r['drops']['value']
        for row in v['items']:
            if row[0] == n:
                print('  drops from   Creature2 %s %s: %d of %s recorded' % (i, r['name'], row[1], row[2] if len(row) > 2 else v['of']))
    for i, r in load('jabbithole_vendors.json').get('creatures', {}).items():
        for row in r['stock']['value']:
            if row[0] == n:
                print('  sold by      Creature2 %s %s for %s copper' % (i, r['name'], row[1]))
    for q, r in load('jabbithole_quests.json').get('quests', {}).items():
        if any(x['item_id'] == n for x in r['rewards']['value']['items']):
            print('  reward of    Quest2 %s %s' % (q, r['title']))


def quest(arg):
    r = load('jabbithole_quests.json').get('quests', {}).get(arg)
    print('Quest2 %s %s' % (arg, r['title'] if r else '(no fact)'))
    if r:
        for k in ('level', 'min_level', 'xp', 'category', 'episode', 'started_by', 'completed_by', 'rewards'):
            if k in r:
                show(k, r[k])


def guide(arg):
    for f in load('guide_facts.json').get('facts', []):
        if arg.lower() in json.dumps(f).lower():
            print('%s: %s = %s %s  [%s, %s]' % (f.get('subject') or f.get('topic'), f.get('kind', ''), f['value'], f.get('unit', ''), f['source'], f['game_version']))


def main():
    if len(sys.argv) != 3 or sys.argv[1] not in ('creature', 'item', 'quest', 'guide'):
        print(__doc__)
        return 1
    {'creature': creature, 'item': item, 'quest': quest, 'guide': guide}[sys.argv[1]](sys.argv[2])
    return 0


if __name__ == '__main__':
    sys.exit(main())
