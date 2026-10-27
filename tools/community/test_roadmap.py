"""Tests of tools/community/roadmap.py: the state rules, the release gate and the source checks.

    python3 -m unittest test_roadmap        (from tools/community)
"""
import os
import sys
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

import roadmap as rm  # noqa: E402


class LevelTokenTests(unittest.TestCase):
    def test_reads_the_rating_column(self):
        self.assertEqual(rm.level_token('1 (Exile)'), '1')
        self.assertEqual(rm.level_token('1+'), '1+')
        self.assertEqual(rm.level_token('1-2'), '1-2')
        self.assertEqual(rm.level_token('0'), '0')
        self.assertIsNone(rm.level_token('—'))


class StateRuleTests(unittest.TestCase):
    def test_zones_and_instances_need_complete(self):
        for kind in ('zone', 'instance'):
            rules = rm.STATE_RULES[kind]
            self.assertEqual(rules['0'], rm.UNTESTED)
            self.assertEqual(rules['1+'], rm.PROGRESS)
            self.assertEqual(rules['2'], rm.VALIDATED)

    def test_systems_count_working_as_validated(self):
        self.assertEqual(rm.STATE_RULES['system']['1'], rm.VALIDATED)
        self.assertEqual(rm.STATE_RULES['system']['0'], rm.UNTESTED)

    def test_every_rule_value_is_a_state(self):
        for rules in rm.STATE_RULES.values():
            for state in rules.values():
                self.assertIn(state, rm.STATES)


class ItemTests(unittest.TestCase):
    def test_unknown_state_fails_loudly(self):
        with self.assertRaises(rm.RoadmapError):
            rm.item('x', 'done')

    def test_item_keeps_optional_fields_only_when_given(self):
        plain = rm.item('x', rm.UNTESTED)
        self.assertNotIn('link', plain)
        self.assertNotIn('validated_on', plain)
        full = rm.item('x', rm.VALIDATED, link='/a', validated_on='2026-10-26')
        self.assertEqual(full['link'], '/a')
        self.assertEqual(full['validated_on'], '2026-10-26')


class MilestoneStatusTests(unittest.TestCase):
    def test_done_only_when_every_item_is_validated(self):
        ms = {'idle_status': 'next'}
        self.assertEqual(rm.milestone_status(ms, [rm.item('a', rm.VALIDATED)]), 'done')
        self.assertEqual(
            rm.milestone_status(ms, [rm.item('a', rm.VALIDATED), rm.item('b', rm.UNTESTED)]), 'in progress')

    def test_idle_milestones_keep_their_order_status(self):
        ms = {'idle_status': 'later'}
        self.assertEqual(rm.milestone_status(ms, [rm.item('a', rm.UNTESTED)]), 'later')


class ReleaseGateTests(unittest.TestCase):
    def _source(self, no_blockers, manual_play):
        return {'release_bar_parts': {'no_blockers': {'state': no_blockers},
                                      'manual_play': {'state': manual_play}}}

    def test_hand_recorded_parts_must_both_be_met(self):
        class Fake:
            bar_lanes = {}
            bar = None

            def lanes(self, start, top):
                return {}

        # With no lanes there is no levelling evidence, so the gate stays closed whatever the parts say.
        met, parts = rm.release_parts(self._source('met', 'met'), Fake())
        self.assertFalse(met)
        self.assertEqual(parts['no_blockers'], 'met')

    def test_preview_needs_an_output_file(self):
        self.assertEqual(rm.main(['roadmap.py', '--preview-reached']), 2)


class CommittedSourceTests(unittest.TestCase):
    def test_the_committed_state_is_current(self):
        d = rm.Derive()
        state = rm.build(rm.load_source(), d)
        self.assertEqual(rm.render(state), open(rm.OUT, encoding='utf8').read())

    def test_the_committed_release_is_not_reached_while_the_bar_is_open(self):
        state = rm.build(rm.load_source(), rm.Derive())
        self.assertFalse(state['preview'])
        if not state['release']['bar_met']:
            self.assertEqual(state['milestones'][0]['status_label'], 'Release candidate, final verification')


if __name__ == '__main__':
    unittest.main()
