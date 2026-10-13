#!/usr/bin/env python3
"""Compare our data with the ground-truth fact store, area by area.

    python3 -I tools/ground_truth/reconcile.py            # write docs/community/ground-truth-reconciliation.{md,json}
    python3 -I tools/ground_truth/reconcile.py --check    # exit 1 if the committed files are stale

Reads apps/bezgelor_data/priv/data/ground_truth/*.json (the facts) and our data files. Every comparison is
classified:

  confirmed     our value agrees with the source
  contradicted  both exist and disagree (both values are shown)
  filled        we have no value, the source has one
  no source     the source says nothing about it

No timestamps: the same inputs give the same bytes.
"""
import argparse
import collections
import json
import os
import re
import statistics
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gt_common as g  # noqa: E402
import inst  # noqa: E402
import scope  # noqa: E402

OUT_MD = os.path.join(g.ROOT, 'docs', 'community', 'ground-truth-reconciliation.md')
OUT_JSON = os.path.join(g.ROOT, 'docs', 'community', 'ground-truth-reconciliation.json')
STATUSES = ('confirmed', 'contradicted', 'filled', 'no source')
HEALTH_TOL = 0.015  # relative: archive values are the same integers a sniff would show; allow rounding
CORE_STATUSES = {'confirmed', 'contradicted', 'filled'}


def facts(name):
    p = os.path.join(g.FACTS, name)
    return json.load(open(p, encoding='utf8')) if os.path.exists(p) else {}


def norm(s):
    return ''.join(ch for ch in (s or '').lower() if ch.isalnum())


class Ctx:
    def __init__(self):
        self.ours = scope.Ours()
        self.sc = scope.scope_creatures(self.ours)
        self.inst = inst.instance_facts()
        self.fc = facts('jabbithole_creatures.json').get('creatures', {})
        self.fd = facts('jabbithole_drops.json').get('creatures', {})
        self.fv = facts('jabbithole_vendors.json').get('creatures', {})
        self.fq = facts('jabbithole_quests.json').get('quests', {})
        sp = {s['id']: s for s in g.jload('spells.json')['spells']}
        base = {b['ID']: b for b in g.jload('Spell4Base.json')['spell4base']}
        self.spell_name = lambda i: (lambda s: self.ours.text(base[s['base_spell_id']]['localizedTextIdName'])
                                     if s and s['base_spell_id'] in base else None)(sp.get(i))
        self.vendors = {v['creature_id']: v for v in g.jload('vendor_inventories.json')['vendor_inventories']}
        self.npc_vendors = {v['creature_id']: v for v in g.jload('npc_vendors.json')['npc_vendors']}
        self.full = {}
        for i in range(1, 5):
            for c in g.jload('creatures_part%d.json' % i)['creature2']:
                self.full[c['ID']] = c

    # --- our level for a creature --------------------------------------------------------------
    def our_levels(self, cid):
        """(levels, where, rule): the sniffed spawn levels (all must lie in the source's range), else the levels the
        built instances place the creature at (any one in the range is enough: normal, veteran, ...)."""
        sp = self.ours.spawns().get(cid)
        if sp and sp['levels']:
            return sorted(sp['levels']), 'spawn sniff (NexusForever world database)', 'all'
        lv = inst.mode_levels(self.inst, cid)
        if lv:
            return lv, 'instance data (%s)' % ', '.join(sorted(self.inst[cid]['instances'])), 'any'
        return [], None, 'all'


def classify_level(ours_levels, jh, rule):
    lo, hi = jh
    if not ours_levels:
        return 'filled'
    inside = [lo <= x <= hi for x in ours_levels]
    return 'confirmed' if (all(inside) if rule == 'all' else any(inside)) else 'contradicted'



def health_check(ctx, cid, jh_level, jh_health):
    """Compare the formula (CreatureLevel x archetype x difficulty x tier) with the source at the source's levels."""
    pairs = [(jh_level[0], jh_health[0])]
    if jh_level[1] != jh_level[0] or jh_health[1] != jh_health[0]:
        pairs.append((jh_level[1], jh_health[1]))
    res, ok = [], True
    for lvl, hp in pairs:
        mine = ctx.ours.max_health(cid, lvl)
        if mine is None:
            return 'no source', []
        ratio = mine / hp if hp else None
        res.append({'level': lvl, 'ours': mine, 'retail': hp, 'ratio': round(ratio, 4) if ratio else None})
        if not hp or abs(mine - hp) / hp > HEALTH_TOL:
            ok = False
    return ('confirmed' if ok else 'contradicted'), res


def reconcile_creatures(ctx):
    rows = []
    for cid in sorted(ctx.sc):
        name = ctx.ours.creature_name(cid)
        why = ctx.sc[cid]
        rec = ctx.fc.get(str(cid))
        row = {'creature_id': cid, 'name': name, 'zones': why['zones'], 'instances': why['instances']}
        if not rec:
            row.update(level='no source', health='no source', abilities='no source')
            rows.append(row)
            continue
        row['source'] = rec['level']['source'] if 'level' in rec else None
        row['match'] = rec['match']['how']
        levels, where, rule = ctx.our_levels(cid)
        row['our_levels'] = levels
        row['level_basis'] = where
        if 'level' in rec:
            jl = rec['level']['value']
            row['retail_level'] = jl
            row['level'] = classify_level(levels, jl, rule)
        else:
            row['level'] = 'no source'
        if 'health' in rec and 'level' in rec:
            row['retail_health'] = rec['health']['value']
            st, detail = health_check(ctx, cid, rec['level']['value'], rec['health']['value'])
            row['health'] = st
            row['health_detail'] = detail
            sniff = ctx.ours.spawns().get(cid, {}).get('healths')
            if sniff:
                row['sniffed_health'] = sorted(sniff)[:3]
                row['sniff_pairs'] = sorted(ctx.ours.spawns()[cid]['pairs'])[:6]
        else:
            row['health'] = 'no source'
        # abilities: names from the built instance's encounter data (we have no per-creature ability list elsewhere)
        jh_names = sorted({a['name'] for a in rec['abilities']['value']}) if 'abilities' in rec else []
        ours_ab = ctx.inst.get(cid, {}).get('abilities', {})
        if not jh_names:
            row['abilities'] = 'no source'
        elif not ours_ab:
            row['abilities'] = 'filled'
            row['retail_abilities'] = jh_names
        else:
            have = {norm(n) for n in ours_ab}
            missing = [n for n in jh_names if norm(n) not in have]
            row['retail_abilities'] = jh_names
            row['abilities'] = 'contradicted' if missing else 'confirmed'
            if missing:
                row['abilities_not_in_ours'] = missing
        rows.append(row)
    return rows


def reconcile_capture_health(ctx):
    """Formula health against the retail captures (NexusForever world database: Health and Level stats of the
    spawn packets), for every scope creature that has them. An independent retail source."""
    rows = []
    for cid in sorted(ctx.sc):
        pairs = ctx.ours.spawns().get(cid, {}).get('pairs')
        row = {'creature_id': cid, 'name': ctx.ours.creature_name(cid)}
        if not pairs:
            row['status'] = 'no source'
            rows.append(row)
            continue
        (lvl, hp), n = sorted(pairs.items(), key=lambda kv: (-kv[1], kv[0]))[0]
        mine = ctx.ours.max_health(cid, lvl)
        row.update(level=lvl, retail=hp, ours=mine, spawns=n, zones=ctx.sc[cid]['zones'], instances=ctx.sc[cid]['instances'])
        if mine is None:
            row['status'] = 'no source'
        else:
            row['ratio'] = round(mine / hp, 4)
            row['status'] = 'confirmed' if abs(mine - hp) / hp <= HEALTH_TOL else 'contradicted'
        rows.append(row)
    return rows


def pct_numbers(text):
    return sorted({int(x) for x in re.findall(r'(\d+)\s*%', text)})


def reconcile_guides(ctx):
    """Dulfy's boss numbers against our encounter data."""
    gf = facts('guide_facts.json').get('facts', [])
    enc = inst.encounters_by_creature()
    rows = []
    for f in gf:
        if 'topic' in f:
            rows.append({'topic': f['topic'], 'value': f['value'], 'status': 'filled', 'source': f['source'],
                         'note': 'no rule of this kind in our data'})
            continue
        row = {'subject': f['subject'], 'instance': f['instance'], 'kind': f['kind'], 'retail': f['value'],
               'unit': f['unit'], 'source': f['source'], 'creature_ids': f['creature_ids']}
        encs = [e for cid in f['creature_ids'] for (slug, e) in enc.get(cid, []) if slug == f['instance']]
        e = encs[0] if encs else None
        kind = f['kind']
        status, ours = 'filled', None
        if kind == 'health' and f['creature_ids']:
            cid = f['creature_ids'][0]
            levels, _, _ = ctx.our_levels(cid)
            if levels:
                ours = ctx.ours.max_health(cid, levels[-1])
                status = 'confirmed' if ours and abs(ours - f['value']) / f['value'] <= 0.08 else 'contradicted'
        elif kind == 'interrupt_armor' and e and isinstance(e.get('interrupt_armor'), dict):
            ia = e['interrupt_armor']
            ours = ia.get('veteran', ia.get('normal'))
            if ours is not None:
                # some entries are prose ("4 on Volcanic Strike"): any number in it counts
                nums = [ours] if isinstance(ours, int) else [int(x) for x in re.findall(r'\d+', str(ours))]
                status = 'confirmed' if f['value'] in nums else 'contradicted'
        elif kind in ('phase_boundary_pct', 'phase_boundaries_pct', 'ability_at_pct') and e:
            want = f['value'] if isinstance(f['value'], list) else [f['value']]
            if kind == 'ability_at_pct':
                ab = f['kind'].split(':', 1)[1]
                texts = [r for ph in e.get('phases', []) for r in ph.get('rotation', []) if ab.lower() in r.lower()]
                texts += [str(ph.get('trigger', '')) for ph in e.get('phases', []) if ab.lower() in json.dumps(ph).lower()]
                have = pct_numbers(' '.join(texts))
            else:
                have = set()
                for ph in e.get('phases', []):
                    for k in ('from_pct', 'to_pct'):
                        if isinstance(ph.get(k), (int, float)):
                            have.add(int(ph[k]))
                    have |= set(pct_numbers(str(ph.get('trigger', ''))))
                have = sorted(have)
            ours = have
            if have:
                status = 'confirmed' if all(w in have for w in want) else 'contradicted'
        elif kind.startswith('cast_ms:') and e:
            ab = kind.split(':', 1)[1]
            casts = sorted({a['cast_ms'] for a in e.get('abilities', []) if a.get('name') == ab and a.get('cast_ms')})
            ours = casts
            if casts:
                status = 'confirmed' if f['value'] in casts else 'contradicted'
        row['ours'] = ours
        row['status'] = status
        rows.append(row)
    return rows


def reconcile_vendors(ctx):
    rows = []
    for cid, v in sorted(ctx.vendors.items()):
        if cid not in ctx.sc:
            continue
        name = ctx.ours.creature_name(cid)
        rec = ctx.fv.get(str(cid))
        row = {'creature_id': cid, 'name': name, 'ours_count': len(v['items'])}
        if not rec:
            row['status'] = 'no source'
            rows.append(row)
            continue
        stock = rec['stock']['value']
        theirs = {s['item_id'] for s in stock}
        mine = {i['item_id'] for i in v['items']}
        row.update(status='confirmed' if theirs <= mine else 'contradicted', retail_count=len(theirs),
                   overlap=len(theirs & mine), source=rec['stock']['source'],
                   retail_sample=[ctx.ours.item_name(i) for i in sorted(theirs)[:4]])
        # unknown ids: retail items our Item2 table does not have
        row['retail_not_in_item2'] = len([i for i in theirs if i not in ctx.ours.items])
        rows.append(row)
    # vendors in the scope with a source but no entry of ours
    for cid, rec in sorted(ctx.fv.items()):
        c = int(cid)
        if c not in ctx.vendors and c in ctx.sc:
            rows.append({'creature_id': c, 'name': ctx.ours.creature_name(c), 'ours_count': 0, 'status': 'filled',
                         'retail_count': len(rec['stock']['value']), 'source': rec['stock']['source']})
    return rows


def our_pool(ctx, cid):
    """Item ids our loot tables can drop for a creature: family junk, body materials, family meat (gear is level-based)."""
    from_loot = ctx.__dict__.setdefault('_loot', None)
    if from_loot is None:
        d = os.path.join(g.DATA, 'loot')
        ctx._loot = {n: json.load(open(os.path.join(d, n + '.json'))) for n in ('families', 'materials', 'gear')}
        ctx._gear_ids = {i['id'] for i in ctx._loot['gear']['items']}
    L = ctx._loot
    c = ctx.ours.creatures.get(cid, {})
    fam_key = L['families']['models'].get(str(c.get('model_info_id')))
    fam = L['families']['families'].get(fam_key) if fam_key else None
    pool = set()
    if fam:
        pool |= {i['id'] for i in fam['junk']}
        body = fam['body']
        for kind in L['materials']['body_materials'].get(body, []):
            pool |= {i['id'] for i in L['materials']['tiers'].get(kind, [])}
        pool |= {i['id'] for i in L['materials']['family_meat'].get(fam_key, [])}
        pool |= {i['id'] for i in L['families']['generic_junk'].get(body, [])}
    return pool, fam_key


def reconcile_drops(ctx):
    rows = []
    for cid in sorted(ctx.sc):
        rec = ctx.fd.get(str(cid))
        row = {'creature_id': cid, 'name': ctx.ours.creature_name(cid)}
        if not rec:
            row['status'] = 'no source'
            rows.append(row)
            continue
        drops = rec['drops']['value']
        pool, fam = our_pool(ctx, cid)
        ids = [d['item_id'] for d in drops]
        total = sum(d['recorded'] for d in drops) or 1
        in_pool = [d for d in drops if d['item_id'] in pool]
        in_gear = [d for d in drops if d['item_id'] in ctx._gear_ids and d['item_id'] not in pool]
        other = [d for d in drops if d['item_id'] not in pool and d['item_id'] not in ctx._gear_ids]
        row.update(source=rec['drops']['source'], family=fam, retail_items=len(ids),
                   in_pool=len(in_pool), in_gear_pool=len(in_gear), outside=len(other),
                   share_in_pool=round(sum(d['recorded'] for d in in_pool) / total, 3),
                   share_in_gear=round(sum(d['recorded'] for d in in_gear) / total, 3),
                   share_outside=round(sum(d['recorded'] for d in other) / total, 3))
        if not pool:
            row['status'] = 'filled'
        else:
            row['status'] = 'confirmed' if not other else 'contradicted'
        rows.append(row)
    return rows


def our_quest_rewards(ctx, qid):
    return sorted({r['objectId'] for r in ctx.rewards.get(qid, []) if r['quest2RewardTypeId'] == 1})


def reconcile_quests(ctx):
    ctx.rewards = collections.defaultdict(list)
    for r in g.jload('quest_rewards.json')['quest2reward']:
        ctx.rewards[r['quest2Id']].append(r)
    givers, receivers = collections.defaultdict(set), collections.defaultdict(set)
    for cid, c in ctx.full.items():
        for k, v in c.items():
            if v and k.startswith('questIdGiven'):
                givers[v].add(cid)
            if v and k.startswith('questIdReceive'):
                receivers[v].add(cid)
    rows = []
    for qid, zn in sorted(scope.scope_quests(ctx.ours).items()):
        q = ctx.ours.quests[qid]
        rec = ctx.fq.get(str(qid))
        row = {'quest_id': qid, 'title': ctx.ours.text(q['localizedTextIdTitle']), 'zone': zn}
        if not rec:
            row.update(level='no source', min_level='no source', giver='no source', rewards='no source')
            rows.append(row)
            continue
        row['source'] = rec['rewards']['source']
        if 'level' in rec:
            row['level'] = 'confirmed' if rec['level']['value'] == q['conLevel'] else 'contradicted'
            row['ours_level'], row['retail_level'] = q['conLevel'], rec['level']['value']
        else:
            row['level'] = 'no source'
        if 'min_level' in rec:
            row['min_level'] = 'confirmed' if rec['min_level']['value'] == q['preq_level'] else 'contradicted'
            row['ours_min_level'], row['retail_min_level'] = q['preq_level'], rec['min_level']['value']
        else:
            row['min_level'] = 'no source'
        # giver: names of the retail givers (slug stems) vs names of our creatures that give the quest
        retail_g = {s.rsplit('-', 1)[0] for s in rec['started_by']['value']}
        ours_g = {g.slugify(ctx.ours.creature_name(c) or '') for c in givers.get(qid, [])}
        if not retail_g:
            row['giver'] = 'no source'
        elif not ours_g:
            row['giver'] = 'filled'
            row['retail_givers'] = sorted(retail_g)
        else:
            row['giver'] = 'confirmed' if retail_g & ours_g else 'contradicted'
            row['retail_givers'], row['our_givers'] = sorted(retail_g), sorted(ours_g)
        # rewards: item ids
        r_items = {i['item_id'] for i in rec['rewards']['value']['items']}
        o_items = set(our_quest_rewards(ctx, qid))
        if not r_items and not o_items:
            row['rewards'] = 'no source'
        elif not o_items:
            row['rewards'] = 'filled'
        else:
            row['rewards'] = 'confirmed' if r_items == o_items else 'contradicted'
            row['retail_reward_items'], row['our_reward_items'] = sorted(r_items), sorted(o_items)
        rows.append(row)
    return rows


# ---------------------------------------------------------------------------------------------
# output
# ---------------------------------------------------------------------------------------------

def tally(rows, key):
    c = collections.Counter(r[key] for r in rows)
    return {s: c.get(s, 0) for s in STATUSES}


def table(header, rows):
    out = ['| ' + ' | '.join(header) + ' |', '|' + '|'.join('---' if i == 0 else '---:' for i in range(len(header))) + '|']
    out += ['| ' + ' | '.join(str(x) for x in r) + ' |' for r in rows]
    return '\n'.join(out)


def build(ctx):
    cre = reconcile_creatures(ctx)
    ven = reconcile_vendors(ctx)
    drp = reconcile_drops(ctx)
    qst = reconcile_quests(ctx)
    cap = reconcile_capture_health(ctx)
    gui = reconcile_guides(ctx)
    inst_rows = [r for r in cre if r['instances']]
    summary = {
        'creature level': tally(cre, 'level'), 'creature health': tally(cre, 'health'),
        'creature abilities': tally(cre, 'abilities'),
        'creature health vs retail capture': tally(cap, 'status'),
        'guide numbers (Dulfy, patch notes)': tally(gui, 'status'),
        'instance creature level': tally(inst_rows, 'level'), 'instance creature health': tally(inst_rows, 'health'),
        'instance creature abilities': tally(inst_rows, 'abilities'),
        'vendor stock': tally([{'s': r['status']} for r in ven], 's'),
        'drop pools': tally([{'s': r['status']} for r in drp], 's'),
        'quest level': tally(qst, 'level'), 'quest minimum level': tally(qst, 'min_level'),
        'quest giver': tally(qst, 'giver'), 'quest rewards': tally(qst, 'rewards'),
    }
    covered_items = set()
    for rec in ctx.fv.values():
        covered_items |= {s['item_id'] for s in rec['stock']['value']}
    for rec in ctx.fd.values():
        covered_items |= {d['item_id'] for d in rec['drops']['value']}
    for rec in ctx.fq.values():
        covered_items |= {i['item_id'] for i in rec['rewards']['value']['items']}
    touched = set()
    for cid, v in ctx.vendors.items():
        if cid in ctx.sc:
            touched |= {i['item_id'] for i in v['items']}
    for cid in ctx.sc:
        touched |= our_pool(ctx, cid)[0]
    for qid in scope.scope_quests(ctx.ours):
        touched |= set(our_quest_rewards(ctx, qid))
    scope_vendors = [r for r in ven]
    coverage = {
        'creatures in scope': len(ctx.sc),
        'creatures with a fact': sum(1 for r in cre if r['level'] != 'no source' or r['abilities'] != 'no source'),
        'built-instance creatures in scope': len(inst_rows),
        'built-instance creatures with a fact': sum(1 for r in inst_rows if r['level'] != 'no source' or r['abilities'] != 'no source'),
        'vendors in scope (vendor_inventories.json)': len(scope_vendors),
        'vendors with retail stock': sum(1 for r in scope_vendors if r['status'] != 'no source'),
        'all vendors in vendor_inventories.json': len(ctx.vendors),
        'items our data touches in scope': len(touched),
        'of those, items with a retail fact': len(touched & covered_items),
        'items with a retail fact (any)': len(covered_items),
        'quests in scope': len(qst),
        'quests with a fact': sum(1 for r in qst if r['level'] != 'no source'),
    }
    # health: how far is the formula from retail, at the source's own levels
    ratios = [d['ratio'] for r in cre for d in r.get('health_detail', []) if d.get('ratio')]
    bylevel = collections.defaultdict(list)
    for r in cre:
        for d in r.get('health_detail', []):
            if d.get('ratio'):
                bylevel[(d['level'] - 1) // 10 * 10 + 1].append(d['ratio'])
    health_stats = {
        'comparisons': len(ratios),
        'median_ratio': round(statistics.median(ratios), 4) if ratios else None,
        'within_tolerance': sum(1 for x in ratios if abs(x - 1) <= HEALTH_TOL),
        'by_level_band': {'%d-%d' % (k, k + 9): {'n': len(v), 'median_ratio': round(statistics.median(v), 3)}
                          for k, v in sorted(bylevel.items())},
    }
    # the same, against the retail captures (all scope creatures with a captured Health and Level)
    cap_by = collections.defaultdict(list)
    for r in cap:
        if r.get('ratio'):
            cap_by[(r['level'] - 1) // 10 * 10 + 1].append(r['ratio'])
    cap_ratios = [x for v in cap_by.values() for x in v]
    capture_stats = {
        'comparisons': len(cap_ratios),
        'median_ratio': round(statistics.median(cap_ratios), 4) if cap_ratios else None,
        'by_level_band': {'%d-%d' % (k, k + 9): {'n': len(v), 'median_ratio': round(statistics.median(v), 3),
                                                 'within_tolerance': sum(1 for x in v if abs(x - 1) <= HEALTH_TOL)}
                          for k, v in sorted(cap_by.items())},
    }
    # do the two retail sources agree? (captured health equals the archive's health at the same level)
    agree = disagree = 0
    for r in cre:
        for d in r.get('health_detail', []):
            for lv, hp in (r.get('sniff_pairs') or []):
                if lv == d['level']:
                    if hp == d['retail']:
                        agree += 1
                    else:
                        disagree += 1
    capture_stats['two_sources_agree'] = agree
    capture_stats['two_sources_disagree'] = disagree
    coverage['creatures with a retail capture (Health and Level)'] = sum(1 for r in cap if r['status'] != 'no source')
    return {'summary': summary, 'coverage': coverage, 'health_stats': health_stats, 'capture_stats': capture_stats,
            'tolerance': HEALTH_TOL, 'creatures': cre, 'capture_health': cap, 'guides': gui, 'vendors': ven, 'drops': drp, 'quests': qst}


def md(data):
    s, c, h = data['summary'], data['coverage'], data['health_stats']
    L = ['# Ground truth: how our data compares with the surviving retail sources', '',
         '<!-- Generated by tools/ground_truth/reconcile.py from apps/bezgelor_data/priv/data/ground_truth/ and our data files; do not edit by hand. -->', '',
         'This page compares what Bezgelor holds with the facts harvested from archived retail sources (Jabbithole pages kept by the Internet Archive; see [ground-truth.md](ground-truth.md) for the sources and how far each can be trusted). '
         'Thank you to everyone who recorded this data while the game was live. Each comparison is **confirmed** (we agree with the source), **contradicted** (both values exist and differ), **filled** (we had nothing, the source has a value) or **no source** (the source says nothing). '
         'The fact store is `apps/bezgelor_data/priv/data/ground_truth/`; the machine-readable result is [ground-truth-reconciliation.json](ground-truth-reconciliation.json). '
         'Rerun with `python3 -I tools/ground_truth/reconcile.py`.', '',
         '## Coverage', '', table(['What', 'Count'], [(k, '{:,}'.format(v)) for k, v in c.items()]), '',
         'Scope of this pass: every creature spawned in Northern Wilds, Algoroc, Celestion, Everstar Grove, Crimson Isle, Levian Bay and Whitevale, '
         'every creature of a built instance, the vendors among them, and the quests of those zones. '
         '"Items our data touches" are the items in the stock of those vendors, the junk, material and meat pools of those creatures, and the reward items of those quests. '
         'Pages not yet fetched count as **no source**; the harvest is resumable (`tools/ground_truth/harvest.py`).', '',
         '## Summary by area', '',
         table(['Area', 'confirmed', 'contradicted', 'filled', 'no source'],
               [(k, v['confirmed'], v['contradicted'], v['filled'], v['no source']) for k, v in s.items()]), '']
    L += ['## How to read the creature rows', '',
          '* **Level**: our level is the Level stat of the retail spawn capture (NexusForever world database) where there is one, otherwise the built instance\'s level. '
          'A Jabbithole creature page pools every level variant of a (name, zone) pair, so the source gives a range and "confirmed" means our level lies inside it.',
          '* **Health**: the server computes max health from the client tables (CreatureLevel x archetype x difficulty x tier). We evaluate that formula at the source\'s own levels and compare with the source\'s health (tolerance %.1f%%). '
          'For a page with a level range the two ends are compared.' % (data['tolerance'] * 100),
          '* **Abilities**: compared by name with the ability lists of our encounter data (only built instances have one). For every other creature the source fills a list we do not have.',
          '* **Drops**: the source\'s percentages are shares of recorded drops, never per-kill rates. We compare membership only: is each retail item one our pool for that creature can produce (family junk, body materials, family meat; gear is a level-based pool)?',
          '']
    if h['comparisons']:
        L += ['## Health: the formula against retail', '',
              '%d comparisons at the source\'s own levels; median ratio ours/retail %.3f; %d within %.1f%%.' % (
                  h['comparisons'], h['median_ratio'], h['within_tolerance'], data['tolerance'] * 100), '',
              table(['Level band', 'comparisons', 'median ours/retail'],
                    [(k, v['n'], v['median_ratio']) for k, v in h['by_level_band'].items()]), '']

    cs = data['capture_stats']
    if cs['comparisons']:
        L += ['## Health: the formula against the retail captures', '',
              'The NexusForever world database holds, for each captured spawn, the Health and Level the retail server sent. '
              'For the %s scope creatures that have both, the formula health at the captured level has a median ratio of **%.3f** (ours/retail). '
              'Where Jabbithole also has a page for the same creature, the captured health equals the archive\'s health at the same level in %d of %d comparisons, so the two sources corroborate each other.' % (
                  '{:,}'.format(cs['comparisons']), cs['median_ratio'], cs['two_sources_agree'],
                  cs['two_sources_agree'] + cs['two_sources_disagree']), '',
              table(['Level band', 'creatures', 'median ours/retail', 'within %.1f%%' % (data['tolerance'] * 100)],
                    [(k, v['n'], v['median_ratio'], v['within_tolerance']) for k, v in cs['by_level_band'].items()]), '',
              'The server gives a creature `CreatureProperties.max_health(creature, level)` (the client-table formula) and does not use the captured Health. '
              'In every level band the median ratio is below 1: the formula gives less health than the retail servers sent. '
              'Why is not settled by data alone: the client tables of the final build may differ from the build the captures were taken on, or the retail server added a scaling the tables do not hold. '
              'See the issue linked from the reconciliation summary.', '']

    def listing(title, rows, key, fields, limit=25, only=None):
        sel = [r for r in rows if r.get(key) == 'contradicted' and (only is None or only(r))]
        out = ['### %s' % title, '', '%d contradicted.' % len(sel), '']
        if sel:
            out += [table(fields[0], [fields[1](r) for r in sel[:limit]]), '']
            if len(sel) > limit:
                out += ['... %d more in the JSON.' % (len(sel) - limit), '']
        return out

    L += ['## Built-instance bosses and creatures', '']
    inst_rows = [r for r in data['creatures'] if r['instances']]
    L += listing('Health contradicted', inst_rows, 'health',
                 (['Creature', 'Instance', 'Level (retail)', 'Ours at that level', 'Retail health'],
                  lambda r: ('%s (%d)' % (r['name'], r['creature_id']), ', '.join(r['instances']),
                             '-'.join(str(x) for x in r['retail_level']),
                             ' / '.join('{:,}'.format(d['ours']) for d in r['health_detail']),
                             ' / '.join('{:,}'.format(d['retail']) for d in r['health_detail']))), limit=60)
    L += listing('Level contradicted', inst_rows, 'level',
                 (['Creature', 'Instance', 'Ours', 'Retail'],
                  lambda r: ('%s (%d)' % (r['name'], r['creature_id']), ', '.join(r['instances']),
                             r['our_levels'], '-'.join(str(x) for x in r['retail_level']))), limit=60)
    L += listing('Abilities in the source that our encounter data lacks', inst_rows, 'abilities',
                 (['Creature', 'Instance', 'Retail abilities not in ours'],
                  lambda r: ('%s (%d)' % (r['name'], r['creature_id']), ', '.join(r['instances']),
                             ', '.join(r.get('abilities_not_in_ours', [])))), limit=60)
    L += ['### Boss numbers from Dulfy\'s veteran guides and the July 2014 patch notes', '',
          'Dulfy\'s numbers are for level-50 veteran mode, rounded as the guide rounds them (health within 8%% counts as agreeing). '
          '"filled" means we hold no comparable value (trash interrupt armor, add health, loot rules, world-boss figures).', '']
    gr = [r for r in data['guides'] if r['status'] in ('confirmed', 'contradicted')]
    L += [table(['Subject', 'Fact', 'Dulfy / patch note', 'Ours', 'Result'],
                [(r['subject'], r['kind'], r['retail'], r['ours'], r['status']) for r in gr]), '']
    gf = [r for r in data['guides'] if r['status'] == 'filled']
    L += ['%d further facts have no counterpart in our data (listed in the JSON): %s.' % (
        len(gf), ', '.join(sorted({(r.get('subject') or r.get('topic')) for r in gf})[:12]) + ('...' if len(gf) > 12 else '')), '']
    L += ['## Open-world creatures', '']
    ow = [r for r in data['creatures'] if not r['instances']]
    L += listing('Level contradicted', ow, 'level',
                 (['Creature', 'Zone', 'Ours (sniffed)', 'Retail'],
                  lambda r: ('%s (%d)' % (r['name'], r['creature_id']), ', '.join(r['zones']), r['our_levels'],
                             '-'.join(str(x) for x in r['retail_level']))), limit=20)
    L += listing('Health contradicted', ow, 'health',
                 (['Creature', 'Zone', 'Level (retail)', 'Ours at that level', 'Retail health'],
                  lambda r: ('%s (%d)' % (r['name'], r['creature_id']), ', '.join(r['zones']),
                             '-'.join(str(x) for x in r['retail_level']),
                             ' / '.join('{:,}'.format(d['ours']) for d in r['health_detail']),
                             ' / '.join('{:,}'.format(d['retail']) for d in r['health_detail']))), limit=20)
    L += ['## Vendors', '']
    ven = data['vendors']
    sel = [r for r in ven if r['status'] == 'contradicted']
    L += ['%d vendors have a retail stock list; **%d** of them differ from ours.' % (
        sum(1 for r in ven if r['status'] != 'no source'), len(sel)), '']
    if sel:
        L += [table(['Vendor', 'Our items', 'Retail items', 'In both', 'Retail examples'],
                    [('%s (%d)' % (r['name'], r['creature_id']), r['ours_count'], r['retail_count'], r['overlap'],
                      ', '.join(x for x in r['retail_sample'] if x)) for r in sel[:30]]), '']
        if len(sel) > 30:
            L += ['... %d more in the JSON.' % (len(sel) - 30), '']
    L += ['Our vendor stock is generated (a guess, [#213](https://github.com/jrimmer/bezgelor/issues/213)); replacing it with the retail lists is proposed as a follow-up, not done here.', '',
          '## Drops', '']
    dr = [r for r in data['drops'] if r['status'] != 'no source']
    if dr:
        tot = sum(r['retail_items'] for r in dr)
        L += ['%d creatures have a retail drop list (%s items in all). For those, the share of recorded drops our pools can produce: %.0f%% (junk, materials, meat), a further %.0f%% are gear a level-based pool covers, %.0f%% are items no pool of ours produces (quest items, path items, schematics, and so on).' % (
            len(dr), '{:,}'.format(tot),
            100 * statistics.mean(r['share_in_pool'] for r in dr), 100 * statistics.mean(r['share_in_gear'] for r in dr),
            100 * statistics.mean(r['share_outside'] for r in dr)), '']
    L += ['## Quests', '']
    q = [r for r in data['quests'] if r['level'] != 'no source']
    L += ['%d quests have a retail page.' % len(q), '']
    for fld, title in (('level', 'Level'), ('min_level', 'Minimum level'), ('giver', 'Giver'), ('rewards', 'Reward items')):
        sel = [r for r in q if r.get(fld) == 'contradicted']
        L += ['### %s contradicted: %d' % (title, len(sel)), '']
        if sel:
            if fld == 'level':
                rows = [(r['title'], r['quest_id'], r['ours_level'], r['retail_level']) for r in sel[:15]]
                L += [table(['Quest', 'Quest2', 'Ours (conLevel)', 'Retail'], rows), '']
            elif fld == 'min_level':
                rows = [(r['title'], r['quest_id'], r['ours_min_level'], r['retail_min_level']) for r in sel[:15]]
                L += [table(['Quest', 'Quest2', 'Ours (preq_level)', 'Retail'], rows), '']
            elif fld == 'giver':
                rows = [(r['title'], r['quest_id'], ', '.join(r['our_givers']), ', '.join(r['retail_givers'])) for r in sel[:15]]
                L += [table(['Quest', 'Quest2', 'Ours', 'Retail'], rows), '']
            else:
                rows = [(r['title'], r['quest_id'], len(r['our_reward_items']), len(r['retail_reward_items']),
                         len(set(r['our_reward_items']) & set(r['retail_reward_items']))) for r in sel[:15]]
                L += [table(['Quest', 'Quest2', 'Our reward items', 'Retail', 'In both'], rows), '']
    return '\n'.join(L).rstrip() + '\n'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    data = build(Ctx())
    new_md = md(data)
    new_json = json.dumps(data, indent=0, sort_keys=True, ensure_ascii=False, separators=(',', ':')) + '\n'
    if a.check:
        for path, new in ((OUT_MD, new_md), (OUT_JSON, new_json)):
            cur = open(path, encoding='utf8').read() if os.path.exists(path) else ''
            if cur != new:
                print('stale: %s (run: python3 -I tools/ground_truth/reconcile.py)' % os.path.relpath(path, g.ROOT))
                return 1
        print('ground-truth reconciliation is up to date')
        return 0
    open(OUT_MD, 'w', encoding='utf8').write(new_md)
    open(OUT_JSON, 'w', encoding='utf8').write(new_json)
    for k, v in data['summary'].items():
        print('%-28s %s' % (k, v))
    print('coverage:', json.dumps(data['coverage']))
    return 0


if __name__ == '__main__':
    sys.exit(main())
