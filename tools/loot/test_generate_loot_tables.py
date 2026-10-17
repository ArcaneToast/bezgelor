#!/usr/bin/env python3
"""
Tests for generate_loot_tables.py: helper behaviour, and properties of the
generated tables (apps/bezgelor_data/priv/data/loot). Run:

    python3 -I tools/loot/test_generate_loot_tables.py
"""
import json
import os
import sys
import unittest
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import generate_loot_tables as gen  # noqa: E402

OUT = gen.DEFAULT_OUT
# The unpacked client tables: $WILDSTAR_DATA/DB, else the generator's default (the tests that
# need the client's item names read Item2 from here; they are skipped when it is absent).
DB = Path(os.environ['WILDSTAR_DATA']) / 'DB' if os.environ.get('WILDSTAR_DATA') else gen.DEFAULT_DB


def load(name):
    with open(OUT / f'{name}.json') as f:
        return json.load(f)


def names(items):
    """The client's name of each item: the tables carry the item id, not its text, and the
    server resolves it through Item2.localizedTextIdName (BezgelorData.Names)."""
    with open(gen.TEXTS) as f:
        texts = json.load(f)['texts']
    text_id = {i['ID']: i['localizedTextIdName'] for i in gen.load(DB, 'Item2')}
    return [gen.clean_name(texts.get(str(text_id.get(i['id'], '')), '')) for i in items]


class Helpers(unittest.TestCase):
    def test_words_and_names(self):
        self.assertEqual(gen.words('CragWolf'), 'crag wolf')
        self.assertEqual(gen.norm('Crag Wolf!'), 'cragwolf')
        self.assertEqual(gen.clean_name('Broken Yeti Tooth{p: Broken Yeti Teeth}'), 'Broken Yeti Tooth')

    def test_junk_types_have_body_types(self):
        self.assertEqual(gen.JUNK_TYPE_BODY[229], 'bird')
        self.assertEqual(gen.JUNK_TYPE_BODY[241], 'mechanical')
        self.assertEqual(gen.BODY_MATERIALS['beast'], ['leather', 'pelt', 'bone', 'meat'])


class GeneratedTables(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.families = load('families')
        cls.materials = load('materials')
        cls.gear = load('gear')
        cls.pinata = load('pinata')

    def test_each_junk_item_belongs_to_one_family(self):
        owners = Counter(j['id'] for f in self.families['families'].values() for j in f['junk'])
        self.assertTrue(owners)
        self.assertEqual([i for i, n in owners.items() if n > 1], [])

    @unittest.skipUnless((DB / 'Item2.tbl').exists(), 'no client tables (WILDSTAR_DATA)')
    def test_family_junk_is_named_after_the_family_and_sorted(self):
        for key, f in self.families['families'].items():
            pls = [j['pl'] for j in f['junk']]
            self.assertEqual(pls, sorted(pls), key)
            for j in f['junk']:
                self.assertIn(j['q'], (1, 2), (key, j))
        yeti = self.families['families']['yeti']
        self.assertTrue(all('Yeti' in n for n in names(yeti['junk'])))
        self.assertEqual(yeti['body'], 'beast')

    def test_spawned_families_mostly_have_named_junk(self):
        fams = self.families['families']
        with_junk = sum(1 for f in fams.values() if f['junk'])
        # 47 of the client's creature families have junk named after them (2026-10-11).
        self.assertGreaterEqual(with_junk, 45)

    def test_gear_is_the_world_drop_pool_evenly_spread(self):
        items = self.gear['items']
        self.assertGreater(len(items), 10000)
        self.assertTrue(all(3 <= g['q'] <= 6 for g in items))
        # Bands 5..45: every (band, quality 3-5) has a similar number of items.
        counts = Counter((min(g['rl'] // 5 * 5, 50), g['q']) for g in items if 10 <= g['rl'] < 50)
        for q in (3, 4, 5):
            per_band = [counts[(b, q)] for b in range(10, 50, 5)]
            self.assertTrue(min(per_band) > 0, q)
            self.assertLess(max(per_band) / min(per_band), 1.5, (q, per_band))

    def test_every_class_has_gear_at_every_band(self):
        masks = {int(k): v for k, v in self.gear['class_proficiency'].items()}
        self.assertEqual(sorted(masks), [1, 2, 3, 4, 5, 7])
        for cls, mask in masks.items():
            for band in range(10, 50, 5):
                usable = [g for g in self.gear['items']
                          if band <= g['rl'] < band + 5 and g['q'] == 3 and (g['prof'] == 0 or g['prof'] & mask)]
                self.assertTrue(usable, (cls, band))

    @unittest.skipUnless((DB / 'Item2.tbl').exists(), 'no client tables (WILDSTAR_DATA)')
    def test_material_tiers_rise_with_power_level(self):
        for kind, tiers in self.materials['tiers'].items():
            pls = [t['pl'] for t in tiers]
            self.assertEqual(pls, sorted(pls), kind)
        meat = names(self.materials['tiers']['meat'])
        self.assertIn('Tough Meat', meat)
        self.assertNotIn('Mammodin Flank', meat)

    def test_pinatas(self):
        cash = self.pinata['cash']
        self.assertEqual(set(cash), {'copper', 'silver', 'gold', 'platinum'})
        self.assertEqual(self.pinata['default'], 17512)
        rows = {r['id']: r for r in self.pinata['rows']}
        self.assertEqual(rows[70]['type'], 225)  # Trash - Claw


if __name__ == '__main__':
    unittest.main()
