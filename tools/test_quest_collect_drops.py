#!/usr/bin/env python3
"""
Tests for quest_collect_drops.py: the rule it applies and the shape of the generated file
(apps/bezgelor_data/priv/data/designed_collect_drops.json). Run:

    python3 -I tools/test_quest_collect_drops.py
"""
import json
import sys
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import quest_collect_drops as gen  # noqa: E402


class Output(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        with open(gen.OUT, encoding='utf8') as f:
            cls.doc = json.load(f)
        cls.by_objective = {e['objective_id']: e for e in cls.doc['drops']}

    def test_committed_file_is_current(self):
        self.assertEqual(json.dumps(gen.build(), indent=1) + '\n', gen.OUT.read_text(encoding='utf8'))

    def test_shape(self):
        self.assertIn('_comment', self.doc)
        for e in self.doc['drops']:
            self.assertEqual(set(e), {'quest_id', 'objective_id', 'item_id', 'creature_ids', 'provenance', 'basis'})
            self.assertEqual(e['provenance'], 'reference')
            self.assertTrue(e['creature_ids'])
            self.assertIn('Jabbithole', e['basis'])

    def test_by_leaps_and_bounds(self):
        # The Pure Loftite Fragment: the Shoveljaw Boulderback and Crusher pages record it; the Loftite
        # Crystal 13120 of the objective's own TargetGroup is left out.
        e = self.by_objective[4859]
        self.assertEqual((e['quest_id'], e['item_id']), (3777, 6998))
        self.assertEqual(e['creature_ids'], [2409, 61554])
        self.assertNotIn(13120, e['creature_ids'])
        self.assertIn('5674 of its 11551 drops', e['basis'])

    def test_only_quest_items(self):
        # Iron Chunk (12542, a crafting material, family 27) is on many archived drop lists and is a CollectItem
        # of 5278, 5283 and 5297; the general loot gives it, not this rule.
        self.assertFalse([e for e in self.doc['drops'] if e['item_id'] == 12542])


class Members(unittest.TestCase):
    def test_groups_of_groups(self):
        groups = {1: {'type': 10, 'data0': 2, 'data1': 3}, 2: {'type': 1, 'data0': 7}, 3: {'type': 1, 'data0': 8, 'data1': 7}}
        self.assertEqual(gen.group_members(groups, 1), [7, 8, 7])
        self.assertEqual(gen.group_members(groups, 99), [])


if __name__ == '__main__':
    unittest.main()
