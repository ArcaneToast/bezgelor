#!/usr/bin/env python3
"""
Generate vendor inventories: what each NPC vendor sells.

This script creates vendor_inventories.json, which maps vendor IDs to lists of item IDs.

Where does a vendor's stock come from? The client has no stock table (the server sends the stock when a
window opens), so the sources are ranked by authority:

  1. retail captures (a sniff of the vendor window): NexusForever's world database holds exactly one vendor,
     Supply Officer Mazzu, in `entity_vendors.json`; the game serves that one from its own table, not from here;
  2. archived Jabbithole vendor pages (2014-2017, game versions Drop 4 to live): the facts harvested by
     tools/ground_truth/ (`ground_truth/jabbithole_vendors.json`). A vendor with a page gets exactly that list,
     provenance `reference`, each item with the price the page showed (`retail_price_copper`);
  3. inference: a list chosen from the vendor's type and item families (the rules below), provenance
     `guess`. It is a placeholder: it holds client rows that nothing sells at retail ("Deprecated ...")
     and the server does not offer it (an empty shop opens instead, BezgelorWorld.Vendor).

Item prices come from the client: `client_price` is the item's own Item2 price (Item2VendorPrice) where the
client names a currency for it; every other price is computed by the server from the item's value
(BezgelorWorld.Vendor.buy_price/1, GameFormula 1078), so no price is copied into this file.

Run `python3 -I tools/vendor_inventory_generator.py`; `--check` exits 1 when the file would change.
"""

import json
import os
import sys
from collections import defaultdict

# Paths
DATA_DIR = os.path.join(os.path.dirname(__file__), '..', 'apps', 'bezgelor_data', 'priv', 'data')
ITEMS_FILE = os.path.join(DATA_DIR, 'items.json')
VENDORS_FILE = os.path.join(DATA_DIR, 'npc_vendors.json')
OUTPUT_FILE = os.path.join(DATA_DIR, 'vendor_inventories.json')
FACTS_FILE = os.path.join(DATA_DIR, 'ground_truth', 'jabbithole_vendors.json')
PRICES_FILE = os.path.join(DATA_DIR, 'Item2VendorPrice.json')

# WildStar item family IDs (from item database)
FAMILY_ARMOR = 1
FAMILY_WEAPON = 2
FAMILY_BAG = 3
FAMILY_HOUSING = 4
FAMILY_CONSUMABLE = 5
FAMILY_MISC = 6
FAMILY_SCHEMATIC = 7
FAMILY_CRAFTING = 8
FAMILY_CURRENCY = 9
FAMILY_MOUNT = 10
FAMILY_PET = 11
FAMILY_COSTUME = 12
FAMILY_TOY = 13
FAMILY_AMP = 14
FAMILY_ABILITY = 15
FAMILY_RUNE = 16
FAMILY_DYE = 17
FAMILY_TOOL = 18

# Item category mappings (approximate - would need full client data for exact mappings)
# These are educated guesses based on typical MMO item categorization
CATEGORY_MAPPING = {
    # Armor categories by slot
    'head': [1, 2],
    'shoulder': [3, 4],
    'chest': [5, 6],
    'hands': [7, 8],
    'legs': [9, 10],
    'feet': [11, 12],
    'shield': [13],
    # Weapon categories
    'sword': [20, 21],
    'axe': [22, 23],
    'mace': [24, 25],
    'pistol': [30],
    'rifle': [31],
    'launcher': [32],
    'psyblade': [35],
    'resonator': [36],
    'claws': [37],
}

# Vendor type to item filter rules
# Each rule specifies: family_ids, quality_min, quality_max, required_level_max
VENDOR_TYPE_RULES = {
    # General goods - consumables, misc items
    'general_goods': {
        'families': [FAMILY_CONSUMABLE, FAMILY_MISC, FAMILY_BAG],
        'quality_range': (0, 2),  # Common to rare
        'level_range': (0, 50),
        'max_items': 50,
    },
    # Armor vendors
    'armor': {
        'families': [FAMILY_ARMOR],
        'quality_range': (1, 2),
        'level_range': (0, 50),
        'max_items': 100,
    },
    'light_medium_armor': {
        'families': [FAMILY_ARMOR],
        'quality_range': (1, 2),
        'level_range': (0, 50),
        'max_items': 80,
    },
    'heavy_armor': {
        'families': [FAMILY_ARMOR],
        'quality_range': (1, 2),
        'level_range': (0, 50),
        'max_items': 80,
    },
    'arcane_armor': {
        'families': [FAMILY_ARMOR],
        'quality_range': (1, 2),
        'level_range': (0, 50),
        'max_items': 80,
    },
    'tech_armor': {
        'families': [FAMILY_ARMOR],
        'quality_range': (1, 2),
        'level_range': (0, 50),
        'max_items': 80,
    },
    # Weapon vendors
    'weapons': {
        'families': [FAMILY_WEAPON],
        'quality_range': (1, 2),
        'level_range': (0, 50),
        'max_items': 100,
    },
    'melee_weapons': {
        'families': [FAMILY_WEAPON],
        'quality_range': (1, 2),
        'level_range': (0, 50),
        'max_items': 60,
    },
    'ranged_weapons': {
        'families': [FAMILY_WEAPON],
        'quality_range': (1, 2),
        'level_range': (0, 50),
        'max_items': 60,
    },
    'arcane_weapons': {
        'families': [FAMILY_WEAPON],
        'quality_range': (1, 2),
        'level_range': (0, 50),
        'max_items': 60,
    },
    # Shields
    'shields': {
        'families': [FAMILY_ARMOR],  # Shields are often in armor family
        'quality_range': (1, 2),
        'level_range': (0, 50),
        'max_items': 30,
    },
    # Consumables vendors
    'consumables': {
        'families': [FAMILY_CONSUMABLE],
        'quality_range': (0, 2),
        'level_range': (0, 50),
        'max_items': 80,
    },
    'potions': {
        'families': [FAMILY_CONSUMABLE],
        'quality_range': (0, 2),
        'level_range': (0, 50),
        'max_items': 40,
    },
    # Tradeskill vendors
    'tradeskill_goods': {
        'families': [FAMILY_CRAFTING, FAMILY_SCHEMATIC, FAMILY_TOOL],
        'quality_range': (0, 2),
        'level_range': (0, 50),
        'max_items': 100,
    },
    'cooking_materials': {
        'families': [FAMILY_CRAFTING],
        'quality_range': (0, 1),
        'level_range': (0, 50),
        'max_items': 50,
    },
    # Mount vendors
    'mounts': {
        'families': [FAMILY_MOUNT],
        'quality_range': (1, 4),
        'level_range': (0, 50),
        'max_items': 30,
    },
    'rented_mounts': {
        'families': [FAMILY_MOUNT],
        'quality_range': (0, 2),
        'level_range': (0, 50),
        'max_items': 20,
    },
    # Companion pets
    'companion_pets': {
        'families': [FAMILY_PET],
        'quality_range': (1, 3),
        'level_range': (0, 50),
        'max_items': 30,
    },
    # Costumes
    'costumes': {
        'families': [FAMILY_COSTUME],
        'quality_range': (1, 3),
        'level_range': (0, 50),
        'max_items': 50,
    },
    # AMPs
    'amps': {
        'families': [FAMILY_AMP],
        'quality_range': (1, 3),
        'level_range': (0, 50),
        'max_items': 100,
    },
    'amp_imports': {
        'families': [FAMILY_AMP],
        'quality_range': (2, 4),
        'level_range': (0, 50),
        'max_items': 50,
    },
    # Dyes
    'dyes': {
        'families': [FAMILY_DYE],
        'quality_range': (0, 3),
        'level_range': (0, 50),
        'max_items': 100,
    },
    # Special vendors - empty or minimal inventories
    'banker': {'families': [], 'max_items': 0},
    'guild_bank': {'families': [], 'max_items': 0},
    'auctioneer': {'families': [], 'max_items': 0},
    'commodity_broker': {'families': [], 'max_items': 0},
    'credd_exchange': {'families': [], 'max_items': 0},
    'ability_trainer': {'families': [FAMILY_ABILITY], 'quality_range': (0, 3), 'level_range': (0, 50), 'max_items': 50},
    'cooking_trainer': {'families': [FAMILY_SCHEMATIC], 'quality_range': (0, 2), 'level_range': (0, 50), 'max_items': 30},
    'farming_trainer': {'families': [FAMILY_SCHEMATIC, FAMILY_TOOL], 'quality_range': (0, 2), 'level_range': (0, 50), 'max_items': 30},
    'fishing_trainer': {'families': [FAMILY_SCHEMATIC, FAMILY_TOOL], 'quality_range': (0, 2), 'level_range': (0, 50), 'max_items': 30},
    'artisan_trainer': {'families': [FAMILY_SCHEMATIC], 'quality_range': (0, 2), 'level_range': (0, 50), 'max_items': 30},
}

# Default rule for unknown vendor types
DEFAULT_RULE = {
    'families': [FAMILY_MISC, FAMILY_CONSUMABLE],
    'quality_range': (0, 2),
    'level_range': (0, 50),
    'max_items': 30,
}


def load_json(filepath):
    """Load JSON file."""
    with open(filepath, 'r') as f:
        return json.load(f)


def filter_items(items, rule):
    """Filter items based on vendor rule."""
    if rule.get('max_items', 0) == 0:
        return []

    families = rule.get('families', [])
    quality_min, quality_max = rule.get('quality_range', (0, 5))
    level_min, level_max = rule.get('level_range', (0, 100))
    max_items = rule.get('max_items', 50)

    filtered = []
    for item in items:
        if families and item.get('family_id') not in families:
            continue
        if not (quality_min <= item.get('quality_id', 0) <= quality_max):
            continue
        if not (level_min <= item.get('required_level', 0) <= level_max):
            continue
        # Skip items with special bind flags (quest items, soulbound, etc.)
        bind_flags = item.get('bind_flags', 0)
        if bind_flags & 1:  # Bind on pickup
            continue
        filtered.append(item)

    # Sort by required level, then by quality
    filtered.sort(key=lambda x: (x.get('required_level', 0), x.get('quality_id', 0)))

    # Return up to max_items
    return filtered[:max_items]




GUESS_BASIS = (
    'No archived vendor page matched this vendor by name and zone, and the client has no stock table: the list is '
    'chosen by the vendor_type and its item families (rules in tools/vendor_inventory_generator.py) and is not what '
    'retail sold. The server does not offer it. A vendor page (Jabbithole, via tools/ground_truth/) would settle it.')


def retail_record(fact_rec, items_by_id, client_prices):
    """The items of a vendor with an archived page, in the order the page lists them (an item listed twice once),
    and the facts about them. Items our Item2 table does not have are dropped and counted."""
    stock = fact_rec['stock']
    items, seen, unknown = [], set(), 0
    for item_id, price in stock['value']:
        if item_id in seen:
            continue
        seen.add(item_id)
        if item_id not in items_by_id:
            unknown += 1
            continue
        entry = {'item_id': item_id, 'quantity': -1, 'price_multiplier': 1.0}
        if price is not None:
            entry['retail_price_copper'] = price
        explicit = client_prices.get(item_id)
        if explicit:
            entry['client_price'] = explicit
        items.append(entry)
    return items, unknown


def explicit_client_prices(rows):
    """item id -> [[currency type id, amount], ...] for the items whose Item2 row names a buy currency."""
    out = {}
    for r in rows:
        pairs = [[r['currencyTypeId%d' % k], r['currencyAmount%d' % k]] for k in (0, 1) if r['currencyTypeId%d' % k]]
        if pairs:
            out[r['ID']] = pairs
    return out


def build_inventories(items, vendors, facts, price_rows):
    items_by_id = {i['id']: i for i in items}
    client_prices = explicit_client_prices(price_rows)

    # Index items by family for faster lookups
    items_by_family = defaultdict(list)
    for item in items:
        items_by_family[item.get('family_id', 0)].append(item)

    vendor_inventories = []
    vendor_type_stats = defaultdict(int)
    dropped_unknown = 0

    for vendor in vendors:
        vendor_id = vendor['id']
        vendor_type = vendor['vendor_type']
        vendor_type_stats[vendor_type] += 1
        fact_rec = facts.get(str(vendor['creature_id']))

        inventory = {
            'vendor_id': vendor_id,
            'creature_id': vendor['creature_id'],
            'vendor_type': vendor_type,
        }
        if vendor.get('name'):
            inventory['name'] = vendor['name']
        if fact_rec and fact_rec.get('stock', {}).get('value'):
            stock = fact_rec['stock']
            inv_items, unknown = retail_record(fact_rec, items_by_id, client_prices)
            dropped_unknown += unknown
            inventory['provenance'] = 'reference'
            inventory['basis'] = (
                'Archived Jabbithole vendor page "%s" (%s, snapshot %s, %s): the %d items it lists, in its order, '
                'with the prices it showed. %s' % (
                    fact_rec['match']['page'], fact_rec['match'].get('jabbithole_zone') or 'zone not named',
                    stock['snapshot'][:10], stock['game_version'], len(inv_items), stock['source']))
            inventory['items'] = inv_items
        else:
            rule = VENDOR_TYPE_RULES.get(vendor_type, DEFAULT_RULE)
            candidate_items = []
            for family_id in rule.get('families', []):
                candidate_items.extend(items_by_family.get(family_id, []))
            inventory['provenance'] = 'guess'
            inventory['basis'] = GUESS_BASIS
            inventory['items'] = [
                {'item_id': item['id'], 'quantity': -1, 'price_multiplier': 1.0}  # -1 = unlimited
                for item in filter_items(candidate_items, rule)
            ]
        vendor_inventories.append(inventory)

    by_prov = defaultdict(int)
    for inv in vendor_inventories:
        by_prov[inv['provenance']] += 1
    output = {
        'vendor_inventories': vendor_inventories,
        'metadata': {
            'total_vendors': len(vendors),
            'total_items': len(items),
            'generated_by': 'tools/vendor_inventory_generator.py',
            'vendors_by_provenance': dict(sorted(by_prov.items())),
            'source_ranking': [
                'retail capture (NexusForever world database: Supply Officer Mazzu only, served from entity_vendors.json)',
                'archived Jabbithole vendor pages, 2014-2017 (ground_truth/jabbithole_vendors.json)',
                'inference from vendor type (guess)',
            ],
        },
    }
    return output, vendor_type_stats, dropped_unknown


def main():
    check = '--check' in sys.argv[1:]
    items = load_json(ITEMS_FILE).get('items', [])
    vendors = load_json(VENDORS_FILE).get('npc_vendors', [])
    facts = load_json(FACTS_FILE).get('creatures', {})
    price_rows = load_json(PRICES_FILE).get('item2vendorprice', [])
    output, vendor_type_stats, dropped_unknown = build_inventories(items, vendors, facts, price_rows)
    text = json.dumps(output, indent=2)

    if check:
        current = open(OUTPUT_FILE).read() if os.path.exists(OUTPUT_FILE) else ''
        if current != text:
            print('stale: apps/bezgelor_data/priv/data/vendor_inventories.json (run tools/vendor_inventory_generator.py)')
            return 1
        print('vendor inventories are up to date')
        return 0

    with open(OUTPUT_FILE, 'w') as f:
        f.write(text)

    invs = output['vendor_inventories']
    print('Vendor type statistics:')
    for vtype, count in sorted(vendor_type_stats.items(), key=lambda x: -x[1]):
        print('  %s: %d vendors' % (vtype, count))
    print('Wrote %d vendor inventories to %s' % (len(invs), OUTPUT_FILE))
    print('By provenance: %s' % output['metadata']['vendors_by_provenance'])
    print('Retail items our Item2 table does not have (dropped): %d' % dropped_unknown)
    print('%d/%d vendors have items' % (sum(1 for inv in invs if inv['items']), len(invs)))
    return 0


if __name__ == '__main__':
    sys.exit(main())
