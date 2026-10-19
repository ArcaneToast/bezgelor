#!/usr/bin/env python3
"""Which creature drops the item that starts a quest (`apps/bezgelor_data/priv/data/quest_starter_drops.json`).

Some quests have no quest giver: the player gets the quest from an item in the bags (Quest2
`preq_item`, whose Item2 `quest2IdActivation` is the quest). The item is a trophy from a named
creature ("You've recovered a Soul Stone from Gloomstone's pile of rubble"), and the client has no
table saying what drops it. This tool names the dropping creature for every such quest, all levels,
from the best source available:

  * `attested` - an archived Jabbithole NPC page's drop list holds the item. The page is mapped to a
    Creature2 id by the ground-truth pass (`tools/ground_truth/build_facts.py`, its name+zone matcher);
    `ground_truth/jabbithole_drops.json` is that result, keyed by Creature2 id, and is read here.
    `basis` names the page (its slug and snapshot).
  * `derived` - the quest's own text (`Quest2.localizedTextIdText`) names the creature with
    `$(creature=N)`, minus the quest's givers and receivers (`Creature2` `questIdGiven`/`questIdReceive`),
    which are the people the item is taken to, not the thing it came from. Several ids are kept; the
    creature may have no spawn anywhere (that is a placement question, not this one).
  * neither - the quest is listed under `unplaced` with the reason.

The file carries ids only: no client text (the data files name things by id; `BezgelorData.Names`
resolves a name). Every entry is a designed value (docs/design/designed-values.md, "Quest starter
drops"): the item always drops, once, while the quest is not taken (the sweep's kills are one-shot).

    python3 -I tools/quest_starter_drops.py [--out FILE] [--check]

`--check` exits 1 when the committed file would change.
"""
import argparse
import collections
import json
import re
import sys

from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / 'apps' / 'bezgelor_data' / 'priv' / 'data'
OUT = DATA / 'quest_starter_drops.json'

# `$(creature=123)`, `$p(creature= 123)`, `$m(creature=123 )`: the client's text markup for a creature.
CREATURE = re.compile(r'\$[a-z]*\(creature=\s*(\d+)\s*\)')

# Journey (task) quests and event quests are started from items too, but a quest of any type with a
# starter item is in scope: the sweep meets them all.
GIVER_KEYS = ['questIdGiven%02d' % i for i in range(25)]
RECEIVER_KEYS = ['questIdReceive%02d' % i for i in range(25)]


def load(name):
    with open(DATA / name, encoding='utf8') as f:
        doc = json.load(f)
    return doc


def table(name, key):
    return load(name)[key]


def starter_quests(quests, activations):
    """(quest_id, item_id) for every quest whose `preq_item` names it in Item2 `quest2IdActivation`."""
    by_item = {row['ID']: row.get('quest2IdActivation', 0) for row in activations}
    return [(row['ID'], row['preq_item']) for row in quests
            if row.get('preq_item') and by_item.get(row['preq_item']) == row['ID']]


def relations(creatures):
    """(givers, receivers): quest id -> set of Creature2 ids."""
    givers = collections.defaultdict(set)
    receivers = collections.defaultdict(set)
    for c in creatures:
        cid = c.get('ID')
        for key in GIVER_KEYS:
            qid = c.get(key, 0)
            if qid:
                givers[qid].add(cid)
        for key in RECEIVER_KEYS:
            qid = c.get(key, 0)
            if qid:
                receivers[qid].add(cid)
    return givers, receivers


def drop_pages(drops_facts):
    """item id -> [(creature_id, page slug, snapshot)] from `ground_truth/jabbithole_drops.json`."""
    by_item = collections.defaultdict(list)
    for cid, rec in drops_facts.get('creatures', {}).items():
        source = rec['drops']['source']
        slug = source.rstrip('/').rsplit('/', 1)[-1]
        snapshot = rec['drops'].get('snapshot', '')
        for item_id, _recorded in rec['drops']['value']['items']:
            by_item[item_id].append((int(cid), slug, snapshot))
    return by_item


def derived_creatures(text, giver_ids, receiver_ids):
    """The creatures the text names that are not the quest's givers or receivers, in text order."""
    seen = []
    for m in CREATURE.finditer(text or ''):
        cid = int(m.group(1))
        if cid not in seen and cid not in giver_ids and cid not in receiver_ids:
            seen.append(cid)
    return seen


def build(texts=None):
    quests = table('quests.json', 'quest2')
    activations = table('Item2QuestActivation.json', 'item2questactivation')
    creatures = []
    for part in range(1, 5):
        creatures.extend(table('creatures_part%d.json' % part, 'creature2'))
    givers, receivers = relations(creatures)
    by_item = drop_pages(load('ground_truth/jabbithole_drops.json'))
    if texts is None:
        texts = table('texts.json', 'texts')

    entries, unplaced = [], []
    for quest_id, item_id in sorted(starter_quests(quests, activations)):
        pages = by_item.get(item_id, [])
        if pages:
            creature_ids = sorted({cid for cid, _slug, _snap in pages})
            first = pages[0]
            basis = ('Jabbithole NPC page %s (snapshot %s) lists item %d among its drops'
                     % (first[1], first[2], item_id))
            entries.append({'quest_id': quest_id, 'item_id': item_id, 'creature_ids': creature_ids,
                            'basis': basis, 'provenance': 'reference'})
            continue

        row = next(q for q in quests if q['ID'] == quest_id)
        text = texts.get(str(row.get('localizedTextIdText')))
        ids = derived_creatures(text, givers[quest_id], receivers[quest_id])
        if ids:
            basis = ('Quest2 %d localizedTextIdText %d names %s; its givers %s and receivers %s are excluded'
                     % (quest_id, row.get('localizedTextIdText', 0),
                        ', '.join('creature %d' % i for i in ids),
                        sorted(givers[quest_id]) or 'none', sorted(receivers[quest_id]) or 'none'))
            entries.append({'quest_id': quest_id, 'item_id': item_id, 'creature_ids': ids,
                            'basis': basis, 'provenance': 'derived'})
            continue

        if not text:
            reason = 'no Jabbithole page lists item %d, and Quest2 has no text (localizedTextIdText %d)' % (
                item_id, row.get('localizedTextIdText', 0))
        else:
            reason = ('no Jabbithole page lists item %d, and the quest text names no creature besides its '
                      'givers %s and receivers %s' % (item_id, sorted(givers[quest_id]) or 'none',
                                                      sorted(receivers[quest_id]) or 'none'))
        unplaced.append({'quest_id': quest_id, 'item_id': item_id, 'reason': reason})

    doc = {
        '_comment': ('The creature that drops the item starting a quest (Quest2 preq_item whose Item2 '
                     'quest2IdActivation is the quest): generated by tools/quest_starter_drops.py, checked in so '
                     'each dropper can be reviewed and edited. Every entry is a designed value '
                     '(docs/design/designed-values.md, "Quest starter drops"): it drops once while the quest is not '
                     'taken, and `basis` says where the creature comes from (an archived Jabbithole drop list, or the '
                     "quest's own text)."),
        'drops': entries,
        'unplaced': unplaced,
    }
    return doc


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', default=str(OUT))
    ap.add_argument('--check', action='store_true', help='exit 1 when the committed file would change')
    args = ap.parse_args()

    doc = build()
    body = json.dumps(doc, indent=1) + '\n'

    counts = collections.Counter(e['provenance'] for e in doc['drops'])
    print('%d quest starter drops (%d reference, %d derived), %d unplaced'
          % (len(doc['drops']), counts['reference'], counts['derived'], len(doc['unplaced'])))

    if args.check:
        current = Path(args.out).read_text(encoding='utf8') if Path(args.out).exists() else None
        if current != body:
            print('%s is stale: re-run tools/quest_starter_drops.py' % args.out)
            return 1
        return 0

    Path(args.out).write_text(body, encoding='utf8')
    return 0


if __name__ == '__main__':
    sys.exit(main())
