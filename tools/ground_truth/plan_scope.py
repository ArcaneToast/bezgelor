"""Which archived Jabbithole pages our data needs. Pure computation from our data and the cached CDX listing.

A Jabbithole NPC slug is `<name>-<zone id>[-veteran]`: the number is Jabbithole's zone id (the zone page
`/zones/algoroc-17` has the same number), so one page per (name, zone). Open-world creatures are matched
on the zones below; creatures of built instances on every zone variant of the name.
"""
import collections
import re

import gt_common as g
import harvest
import inst
import scope

SLUG_RE = re.compile(r'^(.*?)-(\d+)((?:-[a-z]+)*)$')

# Jabbithole zone ids (from the archived zone index) for the levelling zones in scope.
JH_ZONE_IDS = {1: 'Northern Wilds', 2: 'Whitevale', 5: 'Celestion', 12: 'Crimson Isle', 17: 'Algoroc',
               22: 'Levian Bay', 27: 'Everstar Grove'}


def split_slug(slug):
    m = SLUG_RE.match(slug)
    return (m.group(1), int(m.group(2)), m.group(3).lstrip('-')) if m else (slug, None, '')


def stem_index(idx):
    by = collections.defaultdict(list)
    for slug in idx:
        by[split_slug(slug)[0]].append(slug)
    return by


def build():
    ours = scope.Ours()
    sc = scope.scope_creatures(ours)
    idx = harvest.load_index('npcs')
    by = stem_index(idx)
    npcs = {}
    unnamed = 0
    vendor_ids = {v['creature_id'] for v in g.jload('npc_vendors.json')['npc_vendors']}
    spawn_counts = ours.spawns()
    bosses = inst.boss_ids()
    for cid, why in sc.items():
        name = ours.creature_name(cid)
        if not name:
            unnamed += 1
            continue
        # order: bosses of built instances, vendors, (quests are interleaved by the fetch order below),
        # the rest of the instance creatures and the open-world creatures by how many spawns they have
        tier = 0 if cid in bosses else 1 if cid in vendor_ids else 3
        rank = (tier, -spawn_counts.get(cid, {}).get('count', 0))
        for s in by.get(g.slugify(name), []):
            zid = split_slug(s)[1]
            if why['instances'] or zid in JH_ZONE_IDS:
                npcs[s] = min(npcs.get(s, (9, 0)), rank)
    # merchants anywhere in the world we spawn (capitals, Grimvault, ...): their stock pages, with the scope's vendors
    for cid in scope.vendor_scope(ours):
        for s in by.get(g.slugify(ours.creature_name(cid)), []):
            npcs[s] = min(npcs.get(s, (9, 0)), (1, -spawn_counts.get(cid, {}).get('count', 0)))
    plan = {'npcs': [s for _, s in sorted((p, s) for s, p in npcs.items())], 'unnamed_creatures': unnamed, 'scope_creatures': len(sc)}
    plan['npc_tiers'] = {s: p[0] for s, p in npcs.items()}
    qidx = harvest.load_index('quests')
    qby = stem_index(qidx)
    quests = set()
    for qid, zn in scope.scope_quests(ours).items():
        title = ours.text(ours.quests[qid]['localizedTextIdTitle'])
        if title:
            for s in qby.get(g.slugify(title), []):
                quests.add(s)
    plan['quests'] = sorted(quests)
    # the item pages of the quest starter items: the 'Dropped by' table names what drops an item that starts a quest
    iidx = harvest.load_index('items')
    plan['items'] = sorted(s for s in iidx if split_slug(s)[1] in scope.starter_items(ours))
    # fetch order: boss pages, vendor pages, then quests, then the rest
    order = [('npcs', x) for x in plan['npcs'] if plan['npc_tiers'][x] <= 1]
    order += [('quests', x) for x in plan['quests']]
    order += [('items', x) for x in plan['items']]
    order += [('npcs', x) for x in plan['npcs'] if plan['npc_tiers'][x] > 1]
    plan['order'] = order
    return plan
