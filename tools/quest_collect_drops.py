#!/usr/bin/env python3
"""Which creatures drop the item of a CollectItem objective (`apps/bezgelor_data/priv/data/designed_collect_drops.json`).

A CollectItem (QuestObjective type 4) objective asks the player to hold `count` of Item2 `data`. The client has no
loot table: the server gives the item when the player kills or uses a member of the objective's TargetGroup
(`targetGroupIdRewardPane`, `BezgelorWorld.Zone.PlayerQuests.quest_drops/2`). Retail had more sources than the
TargetGroup: the archived Jabbithole pages record players looting quest items from creatures the objective does not
name ("By Leaps and Bounds" 3777: the Pure Loftite Fragment 6998 is 5674 of the 11551 drops recorded on the Shoveljaw
Boulderback page, while the objective's TargetGroup 7534 holds only the Loftite Crystal 13120). This tool lists those
creatures for every CollectItem objective, all levels:

  * the item is a quest item (Item2Family 24, the family of the quest item types 169 to 174): a quest item drops only
    for its quest, so a recorded drop is that quest's drop. Crafting materials (family 27, "Iron Chunk"), currencies
    and other loot that a quest also asks for are the general loot's business, not a quest drop;
  * `reference`: an archived Jabbithole NPC page's drop list holds the item (`ground_truth/jabbithole_drops.json`, the
    ground-truth pass's name+zone match to a Creature2 id; `basis` names the page and the share it recorded), or the
    item's own archived page has a "Dropped by" table (`ground_truth/jabbithole_item_drops.json`);
  * members of the objective's own TargetGroup are left out (the server already drops the item from them).

The file carries ids only (no client text). Every entry is a designed value (docs/design/designed-values.md, "Collect
item drops"): a kill of a listed creature gives the item while the objective is short, as a TargetGroup member's does
(1, more for tougher ranks, never more than the objective still needs).

    python3 -I tools/quest_collect_drops.py [--out FILE] [--check]

`--check` exits 1 when the committed file would change.
"""
import argparse
import collections
import json
import sys

from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / 'apps' / 'bezgelor_data' / 'priv' / 'data'
OUT = DATA / 'designed_collect_drops.json'

COLLECT_ITEM = 4
QUEST_ITEM_FAMILY = 24
OBJECTIVE_KEYS = ['objective0'] + ['objective%02d' % i for i in range(1, 6)]
GROUP_OF_GROUPS = {10, 11}


def load(name):
    with open(DATA / name, encoding='utf8') as f:
        return json.load(f)


def group_members(groups, group_id, seen=None):
    """The creatures of a TargetGroup (types 10 and 11 hold groups), as the server's `Knowledge.group_members/1`."""
    seen = set() if seen is None else seen
    row = groups.get(group_id)
    if not row or group_id in seen:
        return []
    seen.add(group_id)
    values = [row['data%d' % i] for i in range(7) if row.get('data%d' % i)]
    if row.get('type') in GROUP_OF_GROUPS:
        return [m for v in values for m in group_members(groups, v, seen)]
    return values


def npc_pages(drops_facts):
    """item id -> [(creature_id, page slug, snapshot, recorded, of)] from `ground_truth/jabbithole_drops.json`."""
    by_item = collections.defaultdict(list)
    for cid, rec in drops_facts.get('creatures', {}).items():
        value = rec['drops']['value']
        slug = rec['drops']['source'].rstrip('/').rsplit('/', 1)[-1]
        for item_id, recorded in value['items']:
            by_item[item_id].append((int(cid), slug, rec['drops'].get('snapshot', ''), recorded, value.get('of', 0)))
    return by_item


def item_pages(item_facts):
    """item id -> (item page slug, snapshot, [Creature2 ids]) from `ground_truth/jabbithole_item_drops.json`."""
    out = {}
    for item_id, rec in item_facts.get('items', {}).items():
        ids = sorted({cid for row in rec['droppers']['value']['rows'] for cid in row['creature_ids']})
        if ids:
            out[int(item_id)] = (rec['page'], rec['droppers'].get('snapshot', ''), ids)
    return out


def build():
    quests = load('quests.json')['quest2']
    objectives = {r['ID']: r for r in load('quest_objectives.json')['questobjective']}
    groups = {r['ID']: r for r in load('TargetGroup.json')['targetgroup']}
    families = {r['id']: r.get('family_id') for r in load('items.json')['items']}
    by_npc = npc_pages(load('ground_truth/jabbithole_drops.json'))
    by_item_page = item_pages(load('ground_truth/jabbithole_item_drops.json'))

    entries = []
    for quest in sorted(quests, key=lambda q: q['ID']):
        for key in OBJECTIVE_KEYS:
            o = objectives.get(quest.get(key))
            if not o or o.get('type') != COLLECT_ITEM or not o.get('data'):
                continue
            item_id = o['data']
            if families.get(item_id) != QUEST_ITEM_FAMILY:
                continue
            own = set(group_members(groups, o.get('targetGroupIdRewardPane', 0)))
            pages = sorted((p for p in by_npc.get(item_id, []) if p[0] not in own), key=lambda p: (-p[3], p[0]))
            if pages:
                basis = '; '.join('Jabbithole NPC page %s (snapshot %s) records item %d in %d of its %d drops'
                                  % (slug, snap, item_id, recorded, of)
                                  for _cid, slug, snap, recorded, of in pages)
                ids = sorted({p[0] for p in pages})
            elif item_id in by_item_page and set(by_item_page[item_id][2]) - own:
                slug, snap, all_ids = by_item_page[item_id]
                ids = sorted(set(all_ids) - own)
                basis = ('Jabbithole item page %s (snapshot %s) lists %s in its Dropped-by table'
                         % (slug, snap, ', '.join('creature %d' % c for c in ids)))
            else:
                continue
            entries.append({'quest_id': quest['ID'], 'objective_id': o['ID'], 'item_id': item_id,
                            'creature_ids': ids, 'provenance': 'reference', 'basis': basis})

    return {
        '_comment': ('Creatures that drop the quest item of a CollectItem objective besides the members of its '
                     'TargetGroup: generated by tools/quest_collect_drops.py from the archived Jabbithole pages, '
                     'checked in so each dropper can be reviewed. Every entry is a designed value '
                     '(docs/design/designed-values.md, "Collect item drops"): a kill of a listed creature gives the '
                     'item while the objective is short; `basis` names the page that recorded the drop.'),
        'drops': entries,
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', default=str(OUT))
    ap.add_argument('--check', action='store_true', help='exit 1 when the committed file would change')
    args = ap.parse_args()

    doc = build()
    body = json.dumps(doc, indent=1) + '\n'
    print('%d CollectItem objectives with archived droppers beyond their TargetGroup: %s'
          % (len(doc['drops']), ', '.join('%d/%d' % (e['quest_id'], e['objective_id']) for e in doc['drops'])))

    if args.check:
        current = Path(args.out).read_text(encoding='utf8') if Path(args.out).exists() else None
        if current != body:
            print('%s is stale: re-run tools/quest_collect_drops.py' % args.out)
            return 1
        return 0

    Path(args.out).write_text(body, encoding='utf8')
    return 0


if __name__ == '__main__':
    sys.exit(main())
