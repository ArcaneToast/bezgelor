#!/usr/bin/env python3
"""
Tests for quest_starter_drops.py: the sources it picks and the shape of the generated file
(apps/bezgelor_data/priv/data/quest_starter_drops.json). Run:

    python3 -I tools/test_quest_starter_drops.py
"""
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import quest_starter_drops as gen  # noqa: E402

OUT = gen.OUT


def load():
    with open(OUT, encoding='utf8') as f:
        return json.load(f)


class Output(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.doc = load()
        cls.entries = {e['quest_id']: e for e in cls.doc['drops']}
        cls.unplaced = {u['quest_id']: u for u in cls.doc['unplaced']}

    def test_shape(self):
        self.assertIn('_comment', self.doc)
        for e in self.doc['drops']:
            self.assertEqual(set(e), {'quest_id', 'item_id', 'creature_ids', 'basis', 'provenance'})
            self.assertIsInstance(e['quest_id'], int)
            self.assertIsInstance(e['item_id'], int)
            self.assertTrue(e['creature_ids'])
            self.assertTrue(all(isinstance(c, int) for c in e['creature_ids']))
            self.assertIn(e['provenance'], ('reference', 'derived'))
            self.assertTrue(e['basis'])
        for u in self.doc['unplaced']:
            self.assertEqual(set(u), {'quest_id', 'item_id', 'reason'})
            self.assertTrue(u['reason'])
            self.assertNotIn(u['quest_id'], self.entries)

    def test_every_starter_quest_is_placed_or_unplaced(self):
        quests = gen.table('quests.json', 'quest2')
        activations = gen.table('Item2QuestActivation.json', 'item2questactivation')
        starters = {qid for qid, _item in gen.starter_quests(quests, activations)}
        placed = set(self.entries)
        unplaced = set(self.unplaced)
        self.assertEqual(placed | unplaced, starters)
        self.assertEqual(placed & unplaced, set())

    def test_no_client_text_in_the_file(self):
        texts = gen.table('texts.json', 'texts')
        strings = set(texts.values())

        def walk(v):
            if isinstance(v, str):
                yield v
            elif isinstance(v, list):
                for x in v:
                    yield from walk(x)
            elif isinstance(v, dict):
                for x in v.values():
                    yield from walk(x)

        copied = [s for s in walk(self.doc) if len(s) >= 4 and s in strings]
        self.assertEqual(copied, [])

    def test_20848_drops_from_gloomstone_attested(self):
        # "You've recovered a Soul Stone from Gloomstone's pile of rubble" (7620, item 20848):
        # the archived Gloomstone the Stranded page lists the item among its drops.
        entry = self.entries[7620]
        self.assertEqual(entry['item_id'], 20848)
        self.assertEqual(entry['provenance'], 'reference')
        self.assertEqual(entry['creature_ids'], [37343])
        self.assertIn('gloomstone-the-stranded-17', entry['basis'])

    def test_derived_from_the_quest_text(self):
        # 6630 "the deadly stinger from $(creature=30321)": the text names the creature, the
        # receiver (30547) does not become a dropper.
        entry = self.entries[6630]
        self.assertEqual(entry['item_id'], 17621)
        self.assertEqual(entry['provenance'], 'derived')
        self.assertEqual(entry['creature_ids'], [30321])


class Sources(unittest.TestCase):
    def test_creature_text_markup(self):
        text = 'a $p(creature= 1), $m(creature=2 ) and $(creature=3 ) walk in'
        self.assertEqual(gen.derived_creatures(text, set(), set()), [1, 2, 3])

    def test_givers_and_receivers_are_dropped(self):
        text = '$(creature=1) sent you to $(creature=2)'
        self.assertEqual(gen.derived_creatures(text, {1}, {2}), [])
        self.assertEqual(gen.derived_creatures(text, {1}, set()), [2])

    def test_repeats_keep_one_id_in_text_order(self):
        self.assertEqual(gen.derived_creatures('$(creature=2) $(creature=1) $(creature=2)', set(), set()), [2, 1])


if __name__ == '__main__':
    unittest.main()
