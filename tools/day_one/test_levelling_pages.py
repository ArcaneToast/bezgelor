#!/usr/bin/env python3
"""
Tests for levelling_pages.py, on small fixture reports written to a temporary
directory. Run:

    python3 -I tools/day_one/test_levelling_pages.py
"""
import json
import os
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import levelling_pages as gen  # noqa: E402


def run(cls, faction, date, mode='strict', target=15, level=None, deaths=0,
        reached_at=None, quests=None, kills=0, runtime_s=600.0, commit='abc1234',
        levels=None, extra=None):
    """A day-one report: only the fields the pages read."""
    if levels is None:
        levels = [{'level': 3, 'at_s': 5.0}]
        if reached_at is not None:
            levels.append({'level': target, 'at_s': reached_at})
    r = {
        'schema': gen.SCHEMA,
        'date': date,
        'commit': commit,
        'class': cls,
        'faction': faction,
        'race': 'human',
        'mode': mode,
        'start': 'veteran',
        'target_level': target,
        'time_budget_s': 7200,
        'runtime_s': runtime_s,
        'result': 'reached_target' if reached_at is not None else 'stopped',
        'level_reached': level if level is not None else (target if reached_at is not None else 5),
        'deaths': deaths,
        'quests_completed': quests if quests is not None else 10,
        'quests_attempted': (quests if quests is not None else 10) + 2,
        'levels': levels,
        'blockers': [],
        'counters': {'kills': kills},
        'fights': [],
        'damage': [],
        'quests': [],
        'notes': [],
    }
    r.update(extra or {})
    return r


class Fixtures(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.dir = Path(self.tmp.name)

    def tearDown(self):
        self.tmp.cleanup()

    def write(self, *runs):
        for i, r in enumerate(runs):
            name = 'day-one-%s-%s-%s-%d.json' % (r['class'], r['mode'], r['date'], i)
            r['_file'] = name
            with open(self.dir / name, 'w') as f:
                json.dump(r, f)

    def load(self):
        return gen.load_runs(str(self.dir))


class Ranking(Fixtures):
    def test_runs_that_reached_the_target_come_first_by_time(self):
        self.write(
            run('warrior', 'Exile', '2026-10-17', level=14, deaths=3),
            run('esper', 'Exile', '2026-10-17', level=13, deaths=1),
            run('medic', 'Exile', '2026-10-17', reached_at=5000.0, deaths=9),
            run('engineer', 'Exile', '2026-10-17', reached_at=3000.0, deaths=7),
        )
        rows = gen.ranked_latest(self.load())
        self.assertEqual([(r['class'], gen.result_words(r)) for r in rows], [
            ('engineer', 'reached 15 in 50 min'),
            ('medic', 'reached 15 in 1 h 23 min'),
            ('warrior', 'stopped at level 14'),
            ('esper', 'stopped at level 13'),
        ])

    def test_the_latest_run_of_each_class_and_faction_is_the_one_shown(self):
        self.write(
            run('warrior', 'Exile', '2026-10-14', level=9, deaths=1),
            run('warrior', 'Exile', '2026-10-17', level=12, deaths=1),
            run('warrior', 'Dominion', '2026-10-16', level=11, deaths=1),
        )
        rows = gen.ranked_latest(self.load())
        self.assertEqual([(r['class'], gen.faction_name(r), gen.level_of(r)) for r in rows],
                         [('warrior', 'Exile', 12), ('warrior', 'Dominion', 11)])

    def test_the_all_runs_table_ranks_by_reached_rate_then_best_time(self):
        self.write(
            run('warrior', 'Exile', '2026-10-15', level=10),
            run('warrior', 'Exile', '2026-10-16', level=11),
            run('esper', 'Exile', '2026-10-17', reached_at=9000.0),
            run('esper', 'Exile', '2026-10-16', level=8),
            run('medic', 'Exile', '2026-10-17', reached_at=4000.0),
            run('medic', 'Exile', '2026-10-16', reached_at=6000.0),
        )
        groups = gen.ranked_groups(self.load())
        # medic: 2 of 2 reached, best 4000 s; esper: 1 of 2, best 9000 s; warrior: 0 of 2.
        self.assertEqual([key for key, _rs in groups],
                         [('medic', 'Exile'), ('esper', 'Exile'), ('warrior', 'Exile')])


class Deaths(Fixtures):
    def test_deaths_before_the_fix_get_a_star_and_are_left_out_of_totals(self):
        self.write(
            run('warrior', 'Exile', '2026-10-18', reached_at=4000.0, deaths=60),
            run('medic', 'Exile', '2026-10-19', reached_at=3000.0, deaths=7),
        )
        rows = gen.ranked_latest(self.load())
        cells = {r['class']: gen.death_cell(r) for r in rows}
        self.assertEqual(cells, {'warrior': '60*', 'medic': '7'})

        table = '\n'.join(gen.all_runs_table(self.load()))
        self.assertIn('Counted about twice', table)
        # The medic group is counted; the warrior group has no counted runs.
        medic = [line for line in table.splitlines() if '| Medic |' in line][0]
        warrior = [line for line in table.splitlines() if '| Warrior |' in line][0]
        self.assertTrue(medic.rstrip().endswith('| 7 |'), medic)
        self.assertTrue(warrior.rstrip().endswith('| \u2014 |'), warrior)

    def test_fewest_deaths_record_ignores_the_old_counts(self):
        self.write(
            run('warrior', 'Exile', '2026-10-18', reached_at=3000.0, deaths=1),
            run('medic', 'Exile', '2026-10-19', reached_at=5000.0, deaths=8),
        )
        records = '\n'.join(gen.records_lines(self.load()))
        line = [l for l in records.splitlines() if 'Fewest deaths' in l][0]
        self.assertIn('Medic', line)
        self.assertIn('8 deaths', line)

    def test_a_page_with_no_old_deaths_has_no_footnote(self):
        self.write(run('medic', 'Exile', '2026-10-19', reached_at=3000.0, deaths=2))
        table = '\n'.join(gen.latest_table(self.load()))
        self.assertNotIn('Counted about twice', table)


class Modes(Fixtures):
    def test_fast_runs_are_listed_in_the_history_but_never_ranked(self):
        self.write(
            run('warrior', 'Exile', '2026-10-11', mode='fast', reached_at=500.0, deaths=0),
            run('warrior', 'Exile', '2026-10-17', mode='strict', level=12, deaths=3),
        )
        runs = self.load()
        rows = gen.ranked_latest(runs)
        self.assertEqual([r['mode'] for r in rows], ['strict'])

        table = '\n'.join(gen.all_runs_table(runs))
        self.assertIn('| Warrior | Exile | 1 |', table)

        history = '\n'.join(gen.history_table(runs, 'warrior'))
        self.assertIn('| fast |', history)
        self.assertIn('| strict |', history)

    def test_the_leaderboard_does_not_pick_a_fast_run_as_latest(self):
        self.write(
            run('esper', 'Exile', '2026-10-17', mode='fast', reached_at=500.0, deaths=0),
            run('esper', 'Exile', '2026-10-12', mode='strict', level=6, deaths=4),
        )
        rows = gen.ranked_latest(self.load())
        self.assertEqual(len(rows), 1)
        self.assertEqual(rows[0]['mode'], 'strict')


class FunFacts(Fixtures):
    def test_a_fact_whose_data_is_missing_is_skipped(self):
        self.write(run('medic', 'Exile', '2026-10-19', reached_at=3000.0, deaths=2))
        facts = '\n'.join(gen.fun_facts_lines(self.load()))
        self.assertNotIn('ability', facts)
        self.assertNotIn('critical-hit', facts)
        self.assertNotIn('won the most fights', facts)
        self.assertNotIn('quest that took longest', facts)
        self.assertIn('Across these runs', facts)

    def test_the_facts_come_from_the_latest_strict_runs(self):
        latest = run('medic', 'Exile', '2026-10-19', reached_at=3000.0, deaths=2, kills=40,
                     extra={
                         'damage': [
                             {'dir': 'dealt', 'kind': 'damage', 'spell': 'Medic - Discharge',
                              'hits': 700, 'crits': 70, 'total': 9000},
                         ],
                         'fights': [{'creature': 42, 'outcome': 'died', 'secs': 30},
                                    {'creature': 42, 'outcome': 'died', 'secs': 10}],
                         'notes': ['fight died: creature 42 "Skeech Shaman" L4'],
                         'quests': [{'title': 'The Long One', 'duration_s': 1234.0}],
                     })
        old = run('esper', 'Exile', '2026-10-12', mode='fast', reached_at=500.0, deaths=0,
                  extra={'damage': [{'dir': 'dealt', 'kind': 'damage', 'spell': 'Esper - Old',
                                     'hits': 9000, 'crits': 9000, 'total': 1}]})
        self.write(latest, old)
        facts = '\n'.join(gen.fun_facts_lines(self.load()))
        self.assertIn('Medic - Discharge', facts)
        self.assertNotIn('Esper - Old', facts)
        self.assertIn('Skeech Shaman won the most fights', facts)
        self.assertIn('The Long One', facts)
        self.assertIn('10% of 700 hits', facts)


class Block(Fixtures):
    def test_only_the_generated_block_is_replaced(self):
        self.write(run('medic', 'Exile', '2026-10-19', reached_at=3000.0, deaths=2))
        hand = '# How we test levelling\n\nHand-written words.\n\n%s\nold\n%s\ntail\n' % (
            gen.START, gen.END)
        block = gen.generated_block(self.load())
        with open(self.dir / 'levelling.md', 'w') as f:
            f.write(gen.render_levelling(hand, block))
        text = (self.dir / 'levelling.md').read_text()
        self.assertTrue(text.startswith('# How we test levelling\n\nHand-written words.\n\n'))
        self.assertIn(gen.START, text)
        self.assertIn(gen.END, text)
        self.assertIn('Latest runs', text)
        self.assertNotIn('old', text.split(gen.START)[1].split(gen.END)[0])
        self.assertTrue(text.rstrip().endswith('tail'))

    def test_a_missing_page_is_created_with_a_title_and_the_markers(self):
        text = gen.render_levelling(None, 'generated')
        self.assertTrue(text.startswith('# How we test levelling\n'))
        self.assertIn(gen.START, text)
        self.assertIn(gen.END, text)
        self.assertIn('generated', text)

    def test_blocker_kinds_are_put_in_plain_words(self):
        self.assertEqual(gen.blocker_label('quest_item_missing'), 'a quest item never arrived')
        self.assertEqual(gen.blocker_label('something_new'), 'something new')


class Bands(Fixtures):
    def test_a_run_belongs_to_the_band_of_its_target(self):
        self.assertEqual(gen.band_of(run('warrior', 'Exile', '2026-10-19', target=15)), (1, 15))
        self.assertEqual(gen.band_of(run('warrior', 'Exile', '2026-10-19', target=30)), (15, 30))
        self.assertEqual(gen.band_of(run('warrior', 'Exile', '2026-10-19', target=50)), (45, 50))

    def test_a_band_without_runs_says_so(self):
        self.write(run('medic', 'Exile', '2026-10-19', reached_at=3000.0, deaths=2))
        block = gen.generated_block(self.load())
        self.assertIn('## Levels 15\u201330', block)
        self.assertIn('No runs yet: this band comes after the first release.', block)

    def test_both_level_fields_are_read(self):
        self.assertEqual(gen.level_of({'level_reached': 12, 'final_level': 3}), 12)
        self.assertEqual(gen.level_of({'final_level': 9}), 9)


if __name__ == '__main__':
    unittest.main()
