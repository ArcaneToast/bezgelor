"""Unit tests for lane_assembly.py and its uses on the pages and in the publisher.

    python3 -I tools/day_one/test_lane_assembly.py      (from the repository root)
"""
import importlib.util
import json
import os
import sys
import tempfile
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lane_assembly as la  # noqa: E402


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, os.path.join(HERE, path))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


LANE = 'exile-spellslinger'


def rec(frm, to, reached=True, rev=13, when='2026-10-27|r1', lane=LANE):
    return la.record(lane, frm, to, reached, rev, when, '%s@%d-%d %s' % (lane, frm, to, when))


FOUR = [(3, 6), (6, 9), (9, 12), (12, 15)]


class AssemblyRule(unittest.TestCase):
    def test_four_segments_assemble(self):
        res = la.assemble([rec(a, b) for a, b in FOUR])[LANE]
        self.assertTrue(res['assembled'])
        self.assertEqual(res['verdict'], 'assembled 3->15 from 4 segments')
        self.assertEqual(res['range'], (3, 15))
        self.assertEqual(res['revision'], 13)

    def test_gap_names_the_missing_segment(self):
        res = la.assemble([rec(3, 6), rec(6, 9), rec(12, 15)])[LANE]
        self.assertFalse(res['assembled'])
        self.assertEqual(res['verdict'], 'missing 9-12')
        self.assertEqual(res['range'], (3, 9))

    def test_stalled_segment_is_a_gap_and_a_rerun_replaces_it(self):
        stall = [rec(3, 6), rec(6, 9, reached=False), rec(9, 12), rec(12, 15)]
        self.assertEqual(la.assemble(stall)[LANE]['verdict'], 'missing 6-9')
        res = la.assemble(stall + [rec(6, 9, when='2026-10-28|r2')])[LANE]
        self.assertEqual(res['verdict'], 'assembled 3->15 from 4 segments')
        self.assertEqual([s['status'] for s in res['segments'] if (s['from'], s['to']) == (6, 9)], ['not reached', 'used'])

    def test_newer_stall_does_not_remove_an_earlier_reach(self):
        res = la.assemble([rec(a, b) for a, b in FOUR] + [rec(6, 9, reached=False, when='2026-10-29|r3')])[LANE]
        self.assertTrue(res['assembled'])

    def test_older_bot_revision_does_not_count(self):
        res = la.assemble([rec(3, 6), rec(6, 9, rev=12), rec(9, 12), rec(12, 15)])[LANE]
        self.assertEqual(res['verdict'], 'missing 6-9')
        self.assertEqual([s['status'] for s in res['segments'] if s['from'] == 6], ['older bot'])
        old = la.assemble([rec(a, b, rev=12) for a, b in FOUR] + [rec(3, 6, rev=13)])[LANE]
        self.assertEqual(old['verdict'], 'missing 6-15')

    def test_overlapping_segments_chain(self):
        res = la.assemble([rec(3, 8), rec(6, 11), rec(9, 15)])[LANE]
        self.assertEqual(res['verdict'], 'assembled 3->15 from 3 segments')
        res = la.assemble([rec(3, 9), rec(6, 9), rec(9, 15), rec(3, 15, reached=False)])[LANE]
        self.assertEqual(res['used'], [(3, 9), (9, 15)])

    def test_one_segment_covering_everything(self):
        self.assertEqual(la.assemble([rec(3, 15)])[LANE]['verdict'], 'assembled 3->15 from 1 segment')

    def test_nothing_reached_and_missing_tail(self):
        self.assertEqual(la.assemble([rec(3, 6, reached=False)])[LANE]['verdict'], 'missing 3-15')
        self.assertEqual(la.assemble([rec(3, 6), rec(6, 9)])[LANE]['verdict'], 'missing 9-15')
        self.assertEqual(la.assemble([rec(3, 6), rec(12, 15)])[LANE]['verdict'], 'missing 6-12')

    def test_one_lane_does_not_borrow_from_another(self):
        other = 'dominion-warrior'
        res = la.assemble([rec(a, b) for a, b in FOUR[:3]] + [rec(12, 15, lane=other)])
        self.assertEqual(res[LANE]['verdict'], 'missing 12-15')
        self.assertEqual(res[other]['verdict'], 'missing 3-12')

    def test_from_report_and_collect(self):
        report = {'class': 'Spellslinger', 'faction': 'Exile', 'date': '2026-10-27', 'final_level': 9,
                  'segment': {'from': 6, 'to': 9}, 'config': {'bot_revision': 13}}
        r = la.from_report(report, 'day-one-x')
        self.assertEqual((r['lane'], r['from'], r['to'], r['reached'], r['bot_revision']), (LANE, 6, 9, True, 13))
        report['final_level'] = 8
        self.assertFalse(la.from_report(report)['reached'])
        self.assertIsNone(la.from_report({'class': 'Warrior'}))
        with tempfile.TemporaryDirectory() as d:
            with open(os.path.join(d, 'rep.json'), 'w') as f:
                json.dump({'config': {'bot_revision': 13}, 'finished_at': '2026-10-27T10:00:00Z'}, f)
            c = la.from_collect({'key': LANE + '@6-9', 'lane': LANE, 'segment': {'from': 6, 'to': 9}, 'reached': True,
                                 'round': 'R1', 'report': 'rep.json'}, d)
            self.assertEqual((c['bot_revision'], c['reached'], c['when']), (13, True, '2026-10-27|R1'))
            self.assertIsNone(la.from_collect({'key': LANE, 'lane': LANE, 'segment': None}, d))


class Publisher(unittest.TestCase):
    def test_label_and_report(self):
        rl = load('round_for_assembly', '../levelling/round.py')
        meta = {'faction_name': 'Exile', 'race': 'human', 'hours_label': '4', 'bot_revision': 13, 'segment': {'from': 6, 'to': 9}}
        a = rl.publish_argv('r.json', 'R1', meta, '2026-10-27', 'abcdef12')
        b = rl.publish_argv('r.json', 'R1', dict(meta, segment={'from': 9, 'to': 12}), '2026-10-27', 'abcdef12')
        self.assertEqual(a[a.index('--label') + 1], 'exile-human-seg6-9-4h-bot13')
        self.assertNotEqual(a[a.index('--label') + 1], b[b.index('--label') + 1])
        self.assertEqual(a[a.index('--segment') + 1], '6-9')
        full = rl.publish_argv('r.json', 'R1', {k: v for k, v in meta.items() if k != 'segment'}, '2026-10-27', 'abcdef12')
        self.assertEqual(full[full.index('--label') + 1], 'exile-human-4h-bot13')
        self.assertNotIn('--segment', full)
        pr = load('publish_for_assembly', 'publish_report.py')
        run = {'config': {'class_name': 'Spellslinger', 'faction_name': 'Exile', 'mode': 'strict', 'target_level': 9},
               'character': {'level': 9}}
        seg = pr.convert(run, '2026-10-27', 'c', 'abc', (6, 9))
        self.assertEqual((seg['segment']['from'], seg['segment']['to'], seg['segment']['start']), (6, 9, 'gm-levelled'))
        self.assertNotIn('segment', pr.convert(run, '2026-10-27', 'c', 'abc'))


class Pages(unittest.TestCase):
    def test_segments_stay_out_of_full_runs_and_get_a_row(self):
        lp = load('pages_for_assembly', 'levelling_pages.py')
        with tempfile.TemporaryDirectory() as d:
            for i, (a, b) in enumerate(FOUR):
                with open(os.path.join(d, 'day-one-spellslinger-strict-2026-10-27-seg%d.json' % i), 'w') as f:
                    json.dump({'schema': lp.SCHEMA, 'class': 'Spellslinger', 'faction': 'Exile', 'mode': 'strict',
                               'date': '2026-10-27', 'target_level': b, 'final_level': b, 'segment': {'from': a, 'to': b},
                               'config': {'bot_revision': 13}}, f)
            self.assertEqual(lp.load_runs(d), [])
            # real play: the segment reports are level evidence, though never full runs
            self.assertEqual(len(lp.level_evidence(d, os.path.join(d, 'none.json'))), 4)
            assembly = la.assemble(lp.segment_records(d))
            text = '\n'.join(lp.assembly_lines(assembly))
            self.assertIn('assembled 3->15 from 4 segments', text)
            self.assertIn('| Spellslinger | Exile |', text)
            self.assertIn('## Segment runs', '\n'.join(lp.class_assembly_lines(assembly, 'spellslinger')))
            self.assertEqual(lp.class_assembly_lines(assembly, 'warrior'), [])
        self.assertEqual(lp.assembly_lines({}), [])


if __name__ == '__main__':
    unittest.main()
