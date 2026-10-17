#!/usr/bin/env python3
"""
Generate Bezgelor's loot tables from the WildStar client tables.

Neither NexusForever nor the client has loot tables: Carbine kept them
server-side (Spell4 GiveLootTableToPlayer effects point at loot table ids no
client table holds). What the client *does* have is enough to build tables
that drop the right things:

  * Item2.itemSourceId groups items by where they come from: 77 is the
    open-world random drop pool ("Bandit's Manapolymer Gloves",
    "Exceptional Vandal's ..." (blue), "Remarkable ..." (purple)), 78 crafted
    gear, 87/88 PvP, 90-94 dungeons, 98/99 raids, 100-119 support gear.
  * Junk (Item2Category 94) is named after the creatures that drop it ("Gnarled
    Yeti Claws", "Tattered Girrok Pelt"), one item per body part every 5 power
    levels; the body part (Item2Type 222-252) tells the creature's body type.
  * Survivalist materials (Item2Category 110: leather, pelt, bone, meat,
    poultry, bug meat, fish) are tiered by power level; some meats are named
    after a creature ("Girrok Chuck").
  * Item2Category.itemProficiencyId -> ItemProficiency.bitMask, and
    Class.startingItemProficiencies, say which classes can use a piece of gear.
  * LootPinataInfo maps an item (id, type, category, family), a currency
    denomination or an account currency to the Creature2 the loot pinata
    shows as.

Rates are not generated: they live in config (`config :bezgelor_world, :loot`)
and are documented in docs/design/designed-values.md.

Usage:
    python3 tools/loot/generate_loot_tables.py [--db DIR] [--out DIR] [--report]

Writes apps/bezgelor_data/priv/data/loot/{families,materials,gear,pinata,meta}.json.
"""

import argparse
import hashlib
import json
import os
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'tools' / 'tbl_extractor'))
from tbl_extractor import TblExtractor  # noqa: E402

DEFAULT_DB = Path.home() / 'Work' / 'wildstar-re' / 'data' / 'DB'
DEFAULT_OUT = ROOT / 'apps' / 'bezgelor_data' / 'priv' / 'data' / 'loot'
TEXTS = ROOT / 'apps' / 'bezgelor_data' / 'priv' / 'data' / 'texts.json'

GENERATOR_VERSION = 1

# --- client constants ------------------------------------------------------

FAMILY_ARMOR, FAMILY_WEAPON = 1, 2
CATEGORY_JUNK = 94
CATEGORY_SURVIVALIST = 110
CATEGORY_RUNECRAFTING = 177
ITEM_SOURCE_WORLD_DROP = 77
# Item2.bindFlags 16: bind on equip (the world-drop pool); 8 is bind on pickup
# (quest rewards and starting gear).
BIND_ON_EQUIP = 16

# Junk body-part types (Item2Type) -> body type of the creature named in it.
JUNK_TYPE_BODY = {
    222: 'bird',        # Beak
    223: 'beast',       # Blood
    224: 'beast',       # Bone
    225: 'beast',       # Claw
    226: 'beast',       # Cloth Scraps (hides, pelts)
    227: 'elemental',   # Essence
    228: 'beast',       # Eyeball
    229: 'bird',        # Feather
    230: 'fish',        # Fin
    231: 'beast',       # Fur (paws, tails, ears)
    232: 'bug',         # Gland
    233: 'beast',       # Heart
    234: 'humanoid',    # Insignia
    235: 'beast',       # Intestines (tongues)
    236: 'humanoid',    # Knick-Knacks
    237: 'mechanical',  # Metal Scraps
    238: 'mechanical',  # Oil
    239: 'humanoid',    # Papers
    240: 'bug',         # Pincher
    241: 'mechanical',  # Powercell
    242: 'elemental',   # Rock
    243: 'beast',       # Scale
    245: 'bug',         # Slime
    246: 'plant',       # Spores
    248: 'bug',         # Talon (antennae, talons)
    249: 'beast',       # Tooth
    250: 'humanoid',    # Totem (fetishes, relics)
    251: 'beast',       # Tusk (horns)
    252: 'strain',      # Venom (contagion)
}
JUNK_TYPE_GENERIC = 180   # white "Tuft of Yeti Fur" style drops (and rough gems)
JUNK_TYPE_TREASURE = 200

# Survivalist material types (Item2Type) per body type.
MATERIAL_TYPES = {
    'leather': 207, 'meat': 208, 'fish': 266, 'bug_meat': 268, 'poultry': 269,
    'pelt': 274, 'bone': 275, 'creature_meat': 325,
}
BODY_MATERIALS = {
    'beast': ['leather', 'pelt', 'bone', 'meat'],
    'bird': ['poultry'],
    'bug': ['bug_meat'],
    'fish': ['fish'],
}
GENERIC_FOOD_ADJECTIVES = {
    'tough', 'tender', 'choice', 'stringy', 'juicy', 'gourmet', 'exquisite',
    'slimy', 'crunchy', 'exotic', 'small', 'medium', 'large', 'huge',
}
# Runecrafting elemental signs (Item2Type 339-345, category 177).
SIGN_TYPES = range(339, 346)

# Creature model folders (Creature2ModelInfo.assetPath "Art\\<folder>\\...").
HUMANOID_FOLDERS = ('npc', 'character', '')
CREATURE_FOLDERS = ('creature', 'mount')

# Model families whose junk is named differently (folder -> junk word).
FAMILY_ALIASES = {
    'cragwolf': ['canimid'], 'girok': ['girrok'], 'skeetch': ['skeech'],
    'skeetchhag': ['skeech'], 'snolug': ['snoglug'], 'skugs': ['skug'],
    'falkrin': ['falkrin'], 'jellbolli': ['jelibolli'], 'nerrid': ['nerid'],
    'harvestingworm': ['harvestworm'], 'alienhorse': ['alien horse'],
    'aliendragon': ['alien dragon'], 'ashhen': ['ash hen'],
}

# Model families that are robots: mechanical junk even without a named item.
MECHANICAL_HINT = re.compile(r'bot|mech|drone|turret|probe|walker|sentinel|construct', re.I)
ELEMENTAL_HINT = re.compile(r'elemental|golem|wisp|spirit|essence|flux', re.I)
PLANT_HINT = re.compile(r'root|tree|plant|veggie|flower|vine|stump|shroom|weed', re.I)


def norm(text):
    return re.sub(r'[^a-z]', '', text.lower())


def words(text):
    """'CragWolf' -> 'crag wolf'."""
    spaced = re.sub(r'(?<=[a-z])(?=[A-Z])', ' ', text)
    return re.sub(r'[^a-z ]', '', spaced.lower()).strip()


def clean_name(name):
    """Drop the '{p: plural}' suffix of an item name."""
    return re.sub(r'\{[^}]*\}', '', name).strip()


def load(db, table):
    return TblExtractor(str(Path(db) / f'{table}.tbl')).extract()


def checksum(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(1 << 20), b''):
            h.update(chunk)
    return h.hexdigest()[:16]


# --- families --------------------------------------------------------------

def build_families(db, texts, items):
    T = lambda i: texts.get(str(i), '')
    models = load(db, 'Creature2ModelInfo')

    junk = []
    for i in items:
        if i['item2CategoryId'] != CATEGORY_JUNK:
            continue
        t = i['item2TypeId']
        if t in JUNK_TYPE_BODY or (t == JUNK_TYPE_GENERIC and i['itemQualityId'] <= 2) or t == JUNK_TYPE_TREASURE:
            name = clean_name(T(i['localizedTextIdName']))
            if not name or 'deprecat' in name.lower() or name.startswith('['):
                continue
            # The item id, not its name: the client's text stays in the client
            # (BezgelorData.Names resolves it at load). `_name` groups and filters
            # the rows here and is stripped before the file is written.
            junk.append({'id': i['ID'], 'q': i['itemQualityId'],
                         'pl': i['powerLevel'], 'type': t, 'stack': i['maxStackCount'], '_name': name})

    # Family key per model.
    model_family = {}
    family_display = {}
    for m in models:
        parts = m.get('assetPath', '').replace('/', '\\').split('\\')
        folder = parts[1].lower() if len(parts) > 2 else ''
        if folder in HUMANOID_FOLDERS:
            model_family[m['ID']] = 'humanoid'
        elif folder in CREATURE_FOLDERS and len(parts) > 3:
            key = norm(parts[2])
            if key:
                model_family[m['ID']] = key
                family_display.setdefault(key, words(parts[2]))

    # Each junk item belongs to the longest family whose words it contains.
    patterns = {}
    for key, display in family_display.items():
        variants = {display, key}
        variants.update(FAMILY_ALIASES.get(key, []))
        variants = [v for v in variants if len(norm(v)) >= 3]
        # (pattern, exact): the family's own name beats another family's alias.
        patterns[key] = [(re.compile(r'\b' + re.escape(v).replace(r'\ ', r'\s*') + r's?\b', re.I),
                          norm(v) == key) for v in variants]

    by_family = defaultdict(list)
    unowned = []
    for j in junk:
        best = None
        for key, pats in patterns.items():
            for p, exact in pats:
                m = p.search(j['_name'])
                rank = (len(norm(m.group(0))), exact) if m else None
                if m and (best is None or rank > best[1]):
                    best = (key, rank)
        if best:
            by_family[best[0]].append(j)
        else:
            unowned.append(j)

    families = {}
    for key in sorted(set(model_family.values())):
        if key == 'humanoid':
            continue
        own = sorted(by_family.get(key, []), key=lambda j: (j['pl'], j['id']))
        bodies = Counter(JUNK_TYPE_BODY.get(j['type']) for j in own if j['type'] in JUNK_TYPE_BODY)
        if bodies:
            body = bodies.most_common(1)[0][0]
        elif MECHANICAL_HINT.search(family_display.get(key, key)):
            body = 'mechanical'
        elif PLANT_HINT.search(family_display.get(key, key)):
            body = 'plant'
        elif ELEMENTAL_HINT.search(family_display.get(key, key)):
            body = 'elemental'
        else:
            body = 'beast'
        families[key] = {
            'display': family_display.get(key, key),
            'body': body,
            'junk': [{'id': j['id'], 'q': j['q'], 'pl': j['pl'], 'type': j['type']} for j in own],
        }

    # Generic junk per body type: grey junk not named after any family
    # (Insignia, Keepsakes, Damaged Gears, Lifeless Stone...).
    # Creature-specific items of families without a model ("Damaged Cuboar
    # Hoof") are left out: generic means a two-word name ("Broken Tooth",
    # "Bloody Pelt"), except for humanoid trinkets, which are all generic.
    generic = defaultdict(list)
    for j in unowned:
        body = JUNK_TYPE_BODY.get(j['type'])
        if body and body != 'humanoid' and len(j['_name'].split()) > 2:
            continue
        if body and j['q'] == 1:
            generic[body].append({'id': j['id'], 'q': j['q'], 'pl': j['pl'], 'type': j['type'], '_name': j['_name']})
        elif j['type'] == JUNK_TYPE_TREASURE and j['q'] == 1:
            generic['treasure'].append({'id': j['id'], 'q': j['q'], 'pl': j['pl'], 'type': j['type'], '_name': j['_name']})
    for body in generic:
        generic[body].sort(key=lambda j: (j['pl'], j['id']))

    return {
        'families': families,
        'models': {str(k): v for k, v in sorted(model_family.items())},
        'generic_junk': dict(sorted(generic.items())),
    }


# --- materials ---------------------------------------------------------------

def build_materials(texts, items, families):
    T = lambda i: texts.get(str(i), '')
    tiers = defaultdict(list)
    family_meat = defaultdict(list)
    signs = []
    family_patterns = {}
    for k, v in families.items():
        variants = [x for x in [v['display']] + FAMILY_ALIASES.get(k, []) if len(norm(x)) >= 3]
        if variants:
            family_patterns[k] = re.compile(
                r'\b(' + '|'.join(re.escape(x).replace(r'\ ', r'\s*') for x in variants) + r')s?\b', re.I)
    for i in items:
        name = clean_name(T(i['localizedTextIdName']))
        if not name or name.startswith('[') or 'deprecat' in name.lower():
            continue
        entry = {'id': i['ID'], 'q': i['itemQualityId'], 'pl': i['powerLevel'], '_name': name}
        if i['item2CategoryId'] == CATEGORY_SURVIVALIST:
            kind = next((k for k, t in MATERIAL_TYPES.items() if t == i['item2TypeId']), None)
            if kind is None or i['itemQualityId'] > 3:
                continue
            owner = next((k for k, p in family_patterns.items() if p.search(name)), None)
            if kind in ('meat', 'creature_meat', 'poultry', 'bug_meat') and owner:
                family_meat[owner].append(entry)
            elif kind in ('meat', 'poultry', 'bug_meat', 'fish'):
                # Generic food tiers only ("Tough Meat", "Juicy Poultry"):
                # other creatures' named meats (Mammodin Flank) are left out.
                if name.split()[0].lower() in GENERIC_FOOD_ADJECTIVES:
                    tiers[kind].append(entry)
            elif kind != 'creature_meat':
                tiers[kind].append(entry)
        elif i['item2CategoryId'] == CATEGORY_RUNECRAFTING and i['item2TypeId'] in SIGN_TYPES and i['itemQualityId'] <= 4:
            signs.append(entry)
    for v in tiers.values():
        v.sort(key=lambda e: (e['pl'], e['id']))
    signs.sort(key=lambda e: (e['pl'], e['id']))
    return {
        'tiers': dict(sorted(tiers.items())),
        'family_meat': {k: sorted(v, key=lambda e: (e['pl'], e['id'])) for k, v in sorted(family_meat.items())},
        'signs': signs,
        'body_materials': BODY_MATERIALS,
    }


# --- gear ----------------------------------------------------------------------

def build_gear(db, texts, items):
    T = lambda i: texts.get(str(i), '')
    categories = {c['ID']: c for c in load(db, 'Item2Category')}
    proficiency = {p['ID']: p['bitMask'] for p in load(db, 'ItemProficiency')}
    classes = {c['ID']: c['startingItemProficiencies'] for c in load(db, 'Class') if c['startingItemProficiencies']}
    quest_items = {r['objectId'] for r in load(db, 'Quest2Reward') if r['quest2RewardTypeId'] == 1}
    gear = []
    for i in items:
        if i['itemSourceId'] != ITEM_SOURCE_WORLD_DROP or i['item2FamilyId'] not in (FAMILY_ARMOR, FAMILY_WEAPON):
            continue
        if not 3 <= i['itemQualityId'] <= 6 or i['bindFlags'] != BIND_ON_EQUIP or i['ID'] in quest_items:
            continue
        name = clean_name(T(i['localizedTextIdName']))
        if not name or name.startswith('['):
            continue
        category = categories.get(i['item2CategoryId'], {})
        gear.append({
            'id': i['ID'], 'q': i['itemQualityId'], 'pl': i['powerLevel'],
            'rl': i['requiredLevel'] or i['powerLevel'],
            'family': i['item2FamilyId'], 'category': i['item2CategoryId'], 'type': i['item2TypeId'],
            'prof': proficiency.get(category.get('itemProficiencyId', 0), 0),
            'class': i['classRequired'],
        })
    gear.sort(key=lambda g: (g['rl'], g['q'], g['id']))
    return {'class_proficiency': {str(k): v for k, v in sorted(classes.items())}, 'items': gear}


# --- pinatas ---------------------------------------------------------------------

# LootPinataInfo money rows (their Creature2 descriptions: "Loot Pinata Icon -
# Money - Copper 1" ... "Platinum 1"); row 1 is the generic white item.
PINATA_CASH_ROWS = {'copper': 2, 'silver': 16, 'gold': 17, 'platinum': 18}
PINATA_DEFAULT_ROW = 1


def build_pinata(db, texts):
    creatures = {c['ID']: c for c in load(db, 'Creature2')}
    rows = load(db, 'LootPinataInfo')
    by_id = {r['ID']: r for r in rows}
    out = []
    for r in rows:
        c = creatures.get(r['creature2IdChest'], {})
        out.append({
            'id': r['ID'], 'item_id': r['item2Id'], 'type': r['item2TypeId'], 'category': r['item2CategoryId'],
            'family': r['item2FamilyId'], 'virtual_item': r['virtualItemId'],
            'account_currency': r['accountCurrencyTypeId'], 'creature_id': r['creature2IdChest'],
            'mass': r['mass'], 'sound': r['soundEventId'], 'description': c.get('description', ''),
        })
    return {
        'rows': out,
        'cash': {k: by_id[v]['creature2IdChest'] for k, v in PINATA_CASH_ROWS.items() if v in by_id},
        'default': by_id[PINATA_DEFAULT_ROW]['creature2IdChest'] if PINATA_DEFAULT_ROW in by_id else 0,
    }


# --- main -------------------------------------------------------------------------

def strip_private(value):
    """Drop the `_name` keys the builder used to group rows: the name is the
    client's text and stays out of the committed file (BezgelorData.Names
    resolves it from the item id at load)."""
    if isinstance(value, dict):
        return {k: strip_private(v) for k, v in value.items() if not (isinstance(k, str) and k.startswith('_'))}
    if isinstance(value, list):
        return [strip_private(v) for v in value]
    return value


def write(out_dir, name, data):
    path = Path(out_dir) / name
    with open(path, 'w') as f:
        json.dump(strip_private(data), f, indent=None, separators=(',', ':'), sort_keys=False)
        f.write('\n')
    return path


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('--db', default=str(DEFAULT_DB), help='directory of client .tbl files')
    ap.add_argument('--out', default=str(DEFAULT_OUT))
    ap.add_argument('--report', action='store_true', help='print coverage for spawned creatures')
    args = ap.parse_args()

    texts = json.load(open(TEXTS))['texts']
    items = load(args.db, 'Item2')
    families = build_families(args.db, texts, items)
    materials = build_materials(texts, items, families['families'])
    gear = build_gear(args.db, texts, items)
    pinata = build_pinata(args.db, texts)

    os.makedirs(args.out, exist_ok=True)
    write(args.out, 'families.json', families)
    write(args.out, 'materials.json', materials)
    write(args.out, 'gear.json', gear)
    write(args.out, 'pinata.json', pinata)
    sources = ['Item2', 'Item2Category', 'ItemProficiency', 'Class', 'Quest2Reward',
               'Creature2', 'Creature2ModelInfo', 'LootPinataInfo']
    meta = {
        'generator': 'tools/loot/generate_loot_tables.py',
        'version': GENERATOR_VERSION,
        'sources': {s: checksum(Path(args.db) / f'{s}.tbl') for s in sources},
        'counts': {
            'families': len(families['families']),
            'families_with_junk': sum(1 for f in families['families'].values() if f['junk']),
            'models': len(families['models']),
            'gear': len(gear['items']),
            'gear_by_quality': dict(sorted(Counter(g['q'] for g in gear['items']).items())),
            'material_tiers': {k: len(v) for k, v in materials['tiers'].items()},
            'family_meats': len(materials['family_meat']),
            'signs': len(materials['signs']),
            'pinata_rows': len(pinata['rows']),
        },
    }
    write(args.out, 'meta.json', meta)
    print(json.dumps(meta['counts'], indent=2))

    if args.report:
        report(args.db, families)


def report(db, families):
    """Which spawned creatures resolve to a family with junk."""
    data = ROOT / 'apps' / 'bezgelor_data' / 'priv' / 'data'
    spawns = json.load(open(data / 'creature_spawns.json'))['zone_spawns']
    creatures = {c['ID']: c for c in load(db, 'Creature2')}
    counted = Counter()
    for zone in spawns:
        for s in zone['creature_spawns']:
            c = creatures.get(s['creature_id'])
            if not c or c['creature2DifficultyId'] == 0:
                continue
            key = families['models'].get(str(c['creature2ModelInfoId']), 'object')
            counted[key] += 1
    fams = families['families']
    print('\nspawned creatures by family (no junk marked *):')
    for key, n in counted.most_common(80):
        mark = '' if key == 'humanoid' or (key in fams and fams[key]['junk']) else '*'
        body = fams.get(key, {}).get('body', '-')
        print(f'  {mark}{key:24s} {n:5d} {body}')


if __name__ == '__main__':
    main()
