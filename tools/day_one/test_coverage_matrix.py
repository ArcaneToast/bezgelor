#!/usr/bin/env python3
"""
Tests for coverage_matrix.py and quest_path.py: run digests, cell statuses, totals and the page, on small fixtures; plus
the checks against the real tables when they are present. Run:

    python3 -I tools/day_one/test_coverage_matrix.py
"""
import json
import os
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import coverage_matrix as cm  # noqa: E402
import quest_path as qp  # noqa: E402

HAVE_DATA = os.path.exists(os.path.join(qp.PRIV, 'quests.json')) or os.path.exists(os.path.join(qp.data_dir(), 'quests.json'))


def published(cls='warrior', faction='Exile', date='2026-10-20', mode='strict', done=(), blockers=(), commit='abcdef123456',
              revision=3, result='stopped'):
    return {
        'schema': cm.DAY_ONE_SCHEMA, 'date': date, 'commit': commit, 'class': cls, 'faction': faction, 'race': 'human',
        'mode': mode, 'result': result, 'config': {'bot_revision': revision},
        'quests': [{'id': q, 'title': 'Q%d' % q, 'level': 3, 'state': 'completed'} for q in done] +
                  [{'id': 99, 'title': 'Open', 'level': 3, 'state': 'accepted'}],
        'blockers': [{'kind': k, 'quest': q} for q, k in blockers],
    }


def run(run_id, cls='warrior', faction='Exile', date='2026-10-20', revision=3, done=(), stuck=None, is_published=True):
    return {'id': run_id, 'date': date, 'commit': 'abcdef12', 'bot_revision': revision, 'class': cls, 'faction': faction,
            'race': 'human', 'result': 'stopped', 'published': is_published, 'completed': sorted(done),
            'stuck': {str(k): v for k, v in (stuck or {}).items()}}


LANE = ('warrior', 'Exile')


class DigestTest(unittest.TestCase):
    def test_published_strict_run(self):
        d = cm.digest_published(published(done=[3, 1, 3], blockers=[(7, 'objective_stuck'), (7, 'turn_in_refused'), (None, 'x')]), 'r1')
        self.assertEqual(d['completed'], [1, 3])
        self.assertEqual(d['stuck'], {'7': ['objective_stuck', 'turn_in_refused']})
        self.assertEqual((d['commit'], d['bot_revision'], d['published']), ('abcdef12', 3, True))

    def test_fast_runs_and_other_schemas_do_not_count(self):
        self.assertIsNone(cm.digest_published(published(mode='fast'), 'r'))
        self.assertIsNone(cm.digest_published({'schema': 'other'}, 'r'))

    def test_lane_report_counts_completed_events_only_when_finished(self):
        report = {'config': {'mode': 'strict', 'bot_revision': 11, 'class_name': 'engineer', 'faction_name': 'Exile',
                             'race_name': 'human'},
                  'result': 'reached_target', 'finished_at': '2026-10-25T16:43:00Z',
                  'quests': [{'id': 5, 'events': [{'event': 'offered'}, {'event': 'completed'}]},
                             {'id': 6, 'events': [{'event': 'accepted'}]}],
                  'blockers': [{'kind': 'objective_stuck', 'quest': 6}]}
        d = cm.digest_lane(report, {'commit': 'faa6bceeb1f444e1'}, 'lane-x')
        self.assertEqual((d['completed'], d['stuck'], d['commit'], d['date']), ([5], {'6': ['objective_stuck']}, 'faa6bcee', '2026-10-25'))
        self.assertFalse(d['published'])
        unfinished = dict(report, result=None)
        self.assertIsNone(cm.digest_lane(unfinished, {}, 'lane-y'))

    def test_ingest_reads_rounds_directory(self):
        with tempfile.TemporaryDirectory() as tmp:
            lane = Path(tmp) / '20261025T1-abc' / 'exile-medic'
            lane.mkdir(parents=True)
            (lane.parent / 'round.json').write_text(json.dumps({'commit': '0123456789abcdef'}))
            (lane / 'report.json').write_text(json.dumps({
                'config': {'mode': 'strict', 'class_name': 'medic', 'faction_name': 'Exile', 'race_name': 'human'},
                'result': 'stopped', 'finished_at': '2026-10-25T10:00:00Z', 'quests': [], 'blockers': []}))
            runs = cm.ingest(tmp)
        self.assertEqual(list(runs), ['lane-20261025T1-abc-exile-medic'])
        self.assertEqual(runs['lane-20261025T1-abc-exile-medic']['commit'], '01234567')


class StatusTest(unittest.TestCase):
    def status(self, runs, qid=1, excluded_by=None):
        ev = cm.evidence(runs)
        return cm.cell_status(LANE, qid, ev, excluded_by or {})

    def test_completed_cites_the_latest_run(self):
        old = run('old', date='2026-10-01', done=[1])
        new = run('new', date='2026-10-09', done=[1])
        status, r, _ = self.status([new, old])
        self.assertEqual((status, r['id']), (cm.COMPLETED, 'new'))

    def test_later_revision_wins_on_the_same_day(self):
        a = run('a', revision=3, done=[1])
        b = run('b', revision=9, done=[1])
        self.assertEqual(self.status([b, a])[1]['id'], 'b')

    def test_stuck_when_a_blocker_was_seen_and_nothing_completed_it(self):
        status, r, kinds = self.status([run('a', stuck={1: ['objective_stuck']})])
        self.assertEqual((status, kinds), (cm.STUCK, ['objective_stuck']))

    def test_completed_beats_an_earlier_blocker(self):
        runs = [run('a', date='2026-10-01', stuck={1: ['objective_stuck']}), run('b', date='2026-10-02', done=[1])]
        self.assertEqual(self.status(runs)[0], cm.COMPLETED)

    def test_not_reached_by_default_and_for_other_lanes(self):
        self.assertEqual(self.status([])[0], cm.NOT_REACHED)
        other = run('o', cls='medic', done=[1])
        self.assertEqual(self.status([other])[0], cm.NOT_REACHED)

    def test_exclusive_pair_is_not_needed_once_the_other_is_done(self):
        runs = [run('a', done=[2])]
        self.assertEqual(self.status(runs, qid=1, excluded_by={1: {2}})[0], cm.NOT_NEEDED)
        self.assertEqual(self.status([], qid=1, excluded_by={1: {2}})[0], cm.NOT_REACHED)

    def test_lane_of(self):
        self.assertEqual(cm.lane_of(run('x', cls='Spellslinger', faction='Dominion')), ('spellslinger', 'Dominion'))
        self.assertIsNone(cm.lane_of(run('x', cls='bard')))


class MatrixTest(unittest.TestCase):
    def matrix(self, runs):
        rows = [{'id': 1, 'title': 'One', 'level': 1, 'zone': ''}, {'id': 2, 'title': 'Two | pipe', 'level': 2, 'zone': 'Z'},
                {'id': 3, 'title': 'Three', 'level': 2, 'zone': ''}]
        lanes_of = {1: [LANE, ('medic', 'Exile')], 2: [LANE], 3: [LANE]}
        return cm.build(rows, lanes_of, {2: [3]}, runs)

    def test_totals_skip_not_needed_cells(self):
        m = self.matrix([run('a', done=[1], stuck={2: ['no_spawn']})])
        t = cm.tally(m, {LANE})
        self.assertEqual((t[cm.COMPLETED], t[cm.STUCK], t[cm.NOT_REACHED], t['total']), (1, 1, 1, 3))
        m = self.matrix([run('a', done=[3])])
        statuses = {q: s for (q, lane), (s, _, _) in m['cells'].items() if lane == LANE}
        self.assertEqual(statuses, {1: cm.NOT_REACHED, 2: cm.NOT_NEEDED, 3: cm.COMPLETED})
        t = cm.tally(m, {LANE})
        self.assertEqual(t['total'], 2)

    def test_only_used_runs_are_numbered_in_date_order(self):
        m = self.matrix([run('late', date='2026-10-09', done=[1]), run('early', date='2026-10-01', done=[3]),
                         run('unused', date='2026-10-05')])
        self.assertEqual([r['id'] for r in m['runs']], ['early', 'late'])
        self.assertEqual(m['numbers'], {'early': 1, 'late': 2})

    def test_cell_text(self):
        m = self.matrix([run('a', done=[1])])
        self.assertEqual(cm.cell_text(m, 1, LANE), 'C1')
        self.assertEqual(cm.cell_text(m, 2, LANE), '-')
        self.assertEqual(cm.cell_text(m, 2, ('medic', 'Exile')), '')

    def test_render_has_totals_and_escapes_pipes(self):
        m = self.matrix([run('a', done=[1])])
        info = {'exile': 3, 'dominion': 0, 'both': 0, 'unobtainable': 4, 'completed_in_runs': 1, 'completed_off_path': 0}
        page = cm.render(m, info)
        self.assertIn('| **Exile** | 1 | 0 | 3 | 4 | 25.0% |', page)
        self.assertIn('Two / pipe', page)
        self.assertEqual(page, cm.render(m, info))
        self.assertNotIn('tmp/', page)

    def test_bug_budget_counts_stuck_quests_no_run_completed_per_faction(self):
        m = self.matrix([run('a', stuck={1: ['no_spawn'], 2: ['no_spawn']})])
        budget = cm.bug_budget(m)
        self.assertEqual([b['id'] for b in budget['Exile']], [1, 2])
        self.assertEqual(budget['Exile'][0]['classes'], ['warrior'])
        self.assertEqual(budget['Dominion'], [])
        # quest 1 is also on the medic's path: a medic run that completed it takes it out of the budget
        m = self.matrix([run('a', stuck={1: ['no_spawn'], 2: ['no_spawn']}), run('b', cls='medic', done=[1])])
        self.assertEqual([b['id'] for b in cm.bug_budget(m)['Exile']], [2])

    def test_the_page_says_it_is_not_the_release_bar_and_lists_the_bug_budget(self):
        m = self.matrix([run('a', done=[1], stuck={2: ['no_spawn']})])
        info = {'exile': 3, 'dominion': 0, 'both': 0, 'unobtainable': 0, 'completed_in_runs': 1, 'completed_off_path': 0}
        page = cm.render(m, info)
        self.assertIn('It is not the release bar', page)
        self.assertIn('(testing-status.md)', page)
        self.assertIn('## Known broken quests (bug budget)', page)
        self.assertIn('| Exile | 1 |', page)
        self.assertIn('| 2 | 2 | Z | Two / pipe | Warrior | no_spawn |', page)

    def test_digests_carry_the_levels(self):
        report = {'schema': cm.DAY_ONE_SCHEMA, 'mode': 'strict', 'quests': [], 'levels': [{'level': 4}, {'level': 3}, {'level': 4}]}
        self.assertEqual(cm.digest_published(report, 'r')['levels'], [3, 4])

    def test_json_is_valid_and_ordered(self):
        m = self.matrix([run('a', done=[1], stuck={2: ['no_spawn']})])
        info = {'exile': 3, 'dominion': 0, 'both': 0, 'unobtainable': 0, 'completed_in_runs': 1, 'completed_off_path': 0}
        data = json.loads(cm.to_json(m, info))
        self.assertEqual([q['id'] for q in data['quests']], [1, 2, 3])
        self.assertEqual(data['quests'][1]['lanes']['Exile/warrior'], {'status': cm.STUCK, 'run': 1, 'blockers': ['no_spawn']})
        self.assertEqual(data['totals']['lanes']['Exile/warrior']['total'], 3)


class CompareTest(unittest.TestCase):
    def test_comparisons_follow_the_client(self):
        self.assertTrue(qp.compare(qp.GE, 15, 15))
        self.assertFalse(qp.compare(qp.GT, 15, 15))
        self.assertTrue(qp.compare(qp.LT, 1, 3))
        self.assertTrue(qp.compare(qp.LE, 3, 3))
        self.assertTrue(qp.compare(qp.NE, 1, 2))
        self.assertFalse(qp.compare(99, 1, 1))


@unittest.skipUnless(HAVE_DATA, 'the quest tables are not present')
class RealDataTest(unittest.TestCase):
    def test_server_rules_are_mirrored(self):
        self.assertEqual(qp.mirror_problems(), [])

    def test_path_follows_the_server_rules(self):
        g = qp.game()
        exile = set(g.path(('warrior', 'Exile')))
        dominion = set(g.path(('warrior', 'Dominion')))
        self.assertGreater(len(exile), 400)
        self.assertGreater(len(dominion), 400)
        for qid in exile:
            q = g.quests[qid]
            self.assertIn(q['questPlayerFactionEnum'], (0, 2))
            self.assertTrue(1 <= q['conLevel'] <= 15)
            self.assertLessEqual(q['preq_level'], 15)
        for qid in dominion:
            self.assertIn(g.quests[qid]['questPlayerFactionEnum'], (1, 2))
        # a quest whose prerequisite quest is for the other faction is on neither path
        self.assertNotIn(9299, dominion)

    def test_generated_files_are_current(self):
        page, js = cm.generate()
        self.assertEqual(page, Path(cm.PAGE).read_text(encoding='utf-8'))
        self.assertEqual(js, Path(cm.JSON_OUT).read_text(encoding='utf-8'))


if __name__ == '__main__':
    unittest.main()


class TimeScale(unittest.TestCase):
    def test_a_scaled_report_is_left_out(self):
        self.assertTrue(cm.time_scaled({'config': {'time_scale': 10}}))
        self.assertFalse(cm.time_scaled({'config': {'time_scale': 1}}))
        self.assertFalse(cm.time_scaled({'config': {}}))
        self.assertFalse(cm.time_scaled({}))


class Gear(unittest.TestCase):
    def test_gear_defaults_to_levelling(self):
        self.assertEqual(cm.gear_of({'gear': 'overkill'}), 'overkill')
        self.assertEqual(cm.gear_of({'gear': 'levelling'}), 'levelling')
        self.assertEqual(cm.gear_of({}), 'levelling')
        self.assertEqual(cm.gear_of(None), 'levelling')

    def test_digests_carry_the_gear(self):
        report = {'schema': cm.DAY_ONE_SCHEMA, 'mode': 'strict', 'quests': [], 'config': {'gear': 'overkill'}}
        self.assertEqual(cm.digest_published(report, 'r')['gear'], 'overkill')
        del report['config']['gear']
        self.assertEqual(cm.digest_published(report, 'r')['gear'], 'levelling')
        lane = {'config': {'mode': 'strict', 'gear': 'overkill'}, 'result': 'finished', 'quests': []}
        self.assertEqual(cm.digest_lane(lane, {}, 'l')['gear'], 'overkill')
