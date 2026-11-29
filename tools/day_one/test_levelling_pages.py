#!/usr/bin/env python3
"""
Tests for levelling_pages.py, on small fixture reports written to a temporary
directory. Run:

    python3 -I tools/day_one/test_levelling_pages.py
"""
import json
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import levelling_pages as gen  # noqa: E402


def run(cls, faction, date, mode='strict', target=15, level=None, deaths=0,
        reached_at=None, quests=None, kills=0, runtime_s=600.0, commit='abc1234',
        levels=None, bot_revision=1, oracle=True, start='veteran',
        time_budget_s=7200, extra=None, config=True):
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
        'start': start,
        'target_level': target,
        'time_budget_s': time_budget_s,
        'oracle': oracle,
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
    if config:
        r['config'] = {'oracle': oracle}
        if bot_revision is not None:
            r['config']['bot_revision'] = bot_revision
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


class Rounds(Fixtures):
    def test_older_bots_are_left_out_of_the_latest_round(self):
        self.write(
            run('warrior', 'Exile', '2026-10-20', level=14, deaths=1,
                extra={'config': {'oracle': True}}),
            run('warrior', 'Exile', '2026-10-18', level=9, deaths=1, bot_revision=1),
            run('esper', 'Exile', '2026-10-19', reached_at=3000.0, deaths=2, bot_revision=2),
        )
        round_runs = gen.latest_round_runs(self.load())
        self.assertEqual([(r['class'], gen.bot_revision(r)) for r in round_runs],
                         [('esper', 2)])
        self.assertEqual(gen.leaderboard_rows(self.load())[0][0], 'esper')

    def test_a_run_without_the_newer_revision_does_not_join_the_round(self):
        self.write(
            run('medic', 'Exile', '2026-10-19', reached_at=3000.0, bot_revision=2),
            run('medic', 'Dominion', '2026-10-18', reached_at=4000.0, bot_revision=1),
        )
        rows = gen.round_latest_runs(self.load())
        self.assertEqual([(r['class'], gen.faction_name(r)) for r in rows], [('medic', 'Exile')])

    def test_no_bot_revision_means_the_first_round_is_under_way(self):
        self.write(
            run('warrior', 'Exile', '2026-10-11', level=5, bot_revision=None),
            run('esper', 'Exile', '2026-10-17', reached_at=3000.0, bot_revision=None),
        )
        block = gen.generated_block(self.load())
        self.assertIn('the first round of the current bot is under way', block.lower())
        self.assertNotIn('Leaderboard', block)
        self.assertNotIn('Fastest to', block)
        self.assertIn('[Warrior](levelling/warrior.md)', block)
        self.assertIn('[Medic](levelling/medic.md)', block)


class Leaderboard(Fixtures):
    def test_class_ranking_order_including_a_class_with_one_faction(self):
        self.write(
            # Medic: both factions reached, mean 3500 s.
            run('medic', 'Exile', '2026-10-18', reached_at=3000.0, deaths=2),
            run('medic', 'Dominion', '2026-10-18', reached_at=4000.0, deaths=3),
            # Engineer: one faction only, reached in 2000 s.
            run('engineer', 'Exile', '2026-10-18', reached_at=2000.0, deaths=9),
            # Esper: one reached, one stopped.
            run('esper', 'Exile', '2026-10-18', reached_at=5000.0, deaths=1),
            run('esper', 'Dominion', '2026-10-18', level=12, deaths=1),
            # Stalker: neither reached; mean level 14 beats Warrior's mean 12.
            run('stalker', 'Exile', '2026-10-18', level=13, deaths=1),
            run('stalker', 'Dominion', '2026-10-18', level=15 - 1, deaths=1),
            run('warrior', 'Exile', '2026-10-18', level=12, deaths=1),
            run('warrior', 'Dominion', '2026-10-18', level=12, deaths=1),
        )
        rows = gen.leaderboard_rows(self.load())
        self.assertEqual([cls for cls, _ in rows], [
            'medic', 'engineer', 'esper', 'stalker', 'warrior', 'spellslinger'])

        table = '\n'.join(gen.leaderboard_table(self.load()))
        self.assertIn('| Rank | Class | Exile | Dominion | Deaths | Quests completed |', table)
        self.assertIn('| 2 | Engineer | 15 in 33 min | not run yet | 9 | 10 |', table)
        self.assertIn('| 3 | Esper | 15 in 1 h 23 min | stopped at 12 | 2 | 20 |', table)
        self.assertIn('| 6 | Spellslinger | not run yet | not run yet | \u2014 | \u2014 |', table)

    def test_the_round_uses_the_newest_run_of_each_class_and_faction(self):
        self.write(
            run('warrior', 'Exile', '2026-10-14', level=9),
            run('warrior', 'Exile', '2026-10-17', level=12),
            run('warrior', 'Dominion', '2026-10-16', level=11),
        )
        rows = gen.round_latest_runs(self.load())
        self.assertEqual([(gen.faction_name(r), gen.level_of(r)) for r in rows],
                         [('Exile', 12), ('Dominion', 11)])
        self.assertIn('stopped at 12', '\n'.join(gen.leaderboard_table(self.load())))

    def test_ties_break_on_fewer_deaths(self):
        self.write(
            run('medic', 'Exile', '2026-10-18', level=13, deaths=4),
            run('esper', 'Exile', '2026-10-18', level=13, deaths=2),
        )
        rows = gen.leaderboard_rows(self.load())
        self.assertEqual([cls for cls, _ in rows][:2], ['esper', 'medic'])

    def test_the_oracle_rule_takes_the_newest_run_with_the_rounds_setting(self):
        self.write(
            # The newest run in the round was made without the oracle.
            run('medic', 'Exile', '2026-10-21', reached_at=3000.0, oracle=False),
            # The warrior's newest run at that setting is older than its oracle run.
            run('warrior', 'Exile', '2026-10-20', level=8, oracle=False),
            run('warrior', 'Exile', '2026-10-18', level=14, oracle=True),
            # A Dominion medic at the other setting is not the round's run either.
            run('medic', 'Dominion', '2026-10-19', reached_at=2000.0, oracle=True),
        )
        runs = self.load()
        self.assertFalse(gen.round_oracle(runs))
        rows = {(r['class'], gen.faction_name(r)): r for r in gen.round_latest_runs(runs)}
        self.assertEqual(set(rows), {('medic', 'Exile'), ('warrior', 'Exile')})
        self.assertEqual(gen.level_of(rows[('warrior', 'Exile')]), 8)
        self.assertEqual(gen.level_of(rows[('medic', 'Exile')]), 15)


class Awards(Fixtures):
    def test_each_award_names_its_faction_and_a_missing_one_is_skipped(self):
        self.write(
            run('medic', 'Exile', '2026-10-18', reached_at=3000.0, deaths=2, quests=40,
                kills=100, extra={'damage': [
                    {'dir': 'dealt', 'kind': 'damage', 'spell': 'Medic - Discharge - Tier 1',
                     'hits': 10, 'crits': 1, 'total': 500},
                    {'dir': 'dealt', 'kind': 'heal', 'spell': 'Medic - Healing Salve - Tier 1',
                     'hits': 5, 'crits': 0, 'total': 900},
                ]}),
            run('medic', 'Dominion', '2026-10-18', reached_at=4000.0, deaths=5, quests=30,
                kills=80, extra={'damage': [
                    {'dir': 'dealt', 'kind': 'damage', 'spell': 'Medic - Discharge - Tier 1',
                     'hits': 20, 'crits': 2, 'total': 700},
                ]}),
            run('esper', 'Exile', '2026-10-18', level=12, deaths=1, quests=50, kills=120),
        )
        awards = '\n'.join(gen.awards_lines(self.load()))
        self.assertIn('Fastest to 15:** Medic (Exile)', awards)
        self.assertIn('Most kills:** Esper (Exile)', awards)
        self.assertIn('Fewest deaths (on a run that reached 15):** Medic (Exile)', awards)
        self.assertIn('Quest machine:** Esper (Exile)', awards)
        self.assertIn('Hardest hitter:** Medic (Dominion), Discharge, 700 damage', awards)
        self.assertIn('Healer of the round:** Medic (Exile)', awards)
        self.assertIn('Unluckiest:** Medic (Dominion)', awards)

    def test_an_award_is_skipped_when_no_run_qualifies(self):
        self.write(run('esper', 'Exile', '2026-10-18', level=12, deaths=1, kills=0))
        awards = '\n'.join(gen.awards_lines(self.load()))
        self.assertNotIn('Fastest to', awards)
        self.assertNotIn('Most kills', awards)
        self.assertNotIn('Fewest deaths', awards)
        self.assertNotIn('Hardest hitter', awards)
        self.assertNotIn('Healer of the round', awards)
        self.assertIn('Quest machine', awards)
        self.assertIn('Unluckiest', awards)

    def test_no_longest_fight_record(self):
        self.write(run('medic', 'Exile', '2026-10-18', reached_at=3000.0))
        block = gen.generated_block(self.load())
        self.assertNotIn('Longest single fight', block)


class SpellNames(unittest.TestCase):
    def test_the_short_name_drops_the_class_tier_and_internal_tags(self):
        self.assertEqual(gen.spell_name('Spellslinger - Ignite - Normal - DoT - Tier 1'), 'Ignite')
        self.assertEqual(gen.spell_name('Esper - Mind Burst - Tier 1'), 'Mind Burst')
        self.assertEqual(gen.spell_name('Warrior - Whirlwind - Damage Proxy - Norm - Tier 1'), 'Whirlwind - Damage Proxy - Norm')
        self.assertEqual(gen.spell_name('Warrior - Shield Burst - Base - Proc - Hidden - Tier 2'), 'Shield Burst')
        self.assertEqual(gen.spell_name('[AUTO-ATTACK](ct) Humanoid Shared 1H Sword - Auto-Attack #1 - Tier 1'),
                         'AUTO-ATTACK Humanoid Shared 1H Sword - Auto-Attack #1')
        self.assertEqual(gen.spell_name('Esper - Mind Burst - Tier 1', 'esper'), 'Mind Burst')


class ClassPages(Fixtures):
    def test_history_marks_older_bot_runs_and_shows_their_deaths(self):
        self.write(
            run('warrior', 'Exile', '2026-10-18', level=14, deaths=60, bot_revision=None),
            run('warrior', 'Exile', '2026-10-19', level=15, deaths=8, reached_at=3000.0,
                bot_revision=1),
        )
        history = '\n'.join(gen.history_table(self.load(), 'warrior'))
        self.assertIn('| Date | Bot |', history)
        old = [line for line in history.splitlines() if '2026-10-18' in line][0]
        new = [line for line in history.splitlines() if '2026-10-19' in line][0]
        self.assertIn('| older bot |', old)
        self.assertTrue(old.rstrip().endswith('| 60 | 10 | 0 | [report](../test-reports/%s.md) |' %
                                                'day-one-warrior-strict-2026-10-18-0'))
        self.assertIn('| bot 1 |', new)
        self.assertNotIn('Counted about twice', history)

    def test_totals_cover_only_the_newest_bot_with_the_same_budget_and_start(self):
        self.write(
            run('medic', 'Exile', '2026-10-17', reached_at=3000.0, bot_revision=None,
                time_budget_s=14400),
            run('medic', 'Exile', '2026-10-18', reached_at=4000.0, bot_revision=1,
                time_budget_s=14400),
            run('medic', 'Dominion', '2026-10-19', reached_at=5000.0, bot_revision=1,
                time_budget_s=14400),
            run('medic', 'Exile', '2026-10-16', reached_at=6000.0, bot_revision=1,
                time_budget_s=7200),
            run('medic', 'Dominion', '2026-10-15', reached_at=7000.0, bot_revision=2,
                start='novice', time_budget_s=14400),
        )
        runs = self.load()
        current = gen.class_current_runs(runs, 'medic')
        self.assertEqual(len(current), 2)
        self.assertEqual({gen.bot_revision(r) for r in current}, {1})
        totals = '\n'.join(gen.totals_table(runs, 'medic'))
        self.assertIn('across 2 runs of the current bot', totals)

    def test_totals_say_plainly_when_there_are_no_current_bot_runs(self):
        self.write(run('medic', 'Exile', '2026-10-19', reached_at=3000.0, bot_revision=None))
        self.assertEqual(gen.totals_table(self.load(), 'medic'), ['No runs of the current bot yet.'])
        self.assertEqual(gen.class_records_lines(self.load(), 'medic'),
                         ['No runs of the current bot, so no records yet.'])
        self.assertEqual(gen.recurring_lines(self.load(), 'medic'),
                         ['No runs of the current bot, so nothing has come back yet.'])

    def test_records_and_recurring_blockers_use_the_current_bot_only(self):
        self.write(
            run('medic', 'Exile', '2026-10-18', reached_at=2000.0, bot_revision=None),
            run('medic', 'Exile', '2026-10-19', reached_at=4000.0, bot_revision=1),
            run('medic', 'Dominion', '2026-10-19', level=13, bot_revision=1,
                extra={'blockers': [{'kind': 'objective_stuck', 'quest': 1,
                                     'quest_title': 'Stuck Together'}]}),
        )
        records = '\n'.join(gen.class_records_lines(self.load(), 'medic'))
        self.assertIn('Best time to 15:** Medic (Exile) on 2026-10-19, in 1 h 6 min.', records)
        self.assertNotIn('2000', records)

    def test_abilities_show_only_what_the_class_dealt_and_with_short_names(self):
        self.write(run('esper', 'Exile', '2026-10-19', reached_at=3000.0, extra={'damage': [
            {'dir': 'dealt', 'kind': 'damage', 'spell': 'Esper - Mind Burst - Tier 1',
             'hits': 10, 'crits': 1, 'total': 500},
            {'dir': 'taken', 'kind': 'damage', 'spell': 'Skeech - Bite - Tier 1',
             'hits': 7, 'crits': 0, 'total': 300},
        ]}))
        abilities = '\n'.join(gen.ability_tables(self.load(), 'esper'))
        self.assertIn('| Mind Burst | damage |', abilities)
        self.assertNotIn('Bite', abilities)


class Modes(Fixtures):
    def test_fast_runs_are_listed_in_the_history_but_never_ranked(self):
        self.write(
            run('warrior', 'Exile', '2026-10-11', mode='fast', reached_at=500.0, deaths=0),
            run('warrior', 'Exile', '2026-10-17', mode='strict', level=12, deaths=3),
        )
        runs = self.load()
        rows = gen.round_latest_runs(runs)
        self.assertEqual([r['mode'] for r in rows], ['strict'])
        self.assertNotIn('15 in 8 min', '\n'.join(gen.leaderboard_table(runs)))

        history = '\n'.join(gen.history_table(runs, 'warrior'))
        self.assertIn('| fast |', history)
        self.assertIn('| strict |', history)


class FunFacts(Fixtures):
    def test_a_fact_whose_data_is_missing_is_skipped(self):
        self.write(run('medic', 'Exile', '2026-10-19', reached_at=3000.0, deaths=2))
        facts = '\n'.join(gen.fun_facts_lines(self.load()))
        self.assertNotIn('ability', facts)
        self.assertNotIn('critical-hit', facts)
        self.assertNotIn('won the most fights', facts)
        self.assertNotIn('quest that took longest', facts)
        self.assertIn('Across these runs', facts)

    def test_the_facts_come_from_the_latest_round_only(self):
        latest = run('medic', 'Exile', '2026-10-19', reached_at=3000.0, deaths=2, kills=40,
                     extra={
                         'damage': [
                             {'dir': 'dealt', 'kind': 'damage',
                              'spell': 'Medic - Discharge - Normal - Tier 1',
                              'hits': 700, 'crits': 70, 'total': 9000},
                         ],
                         'fights': [{'creature': 42, 'outcome': 'died', 'secs': 30},
                                    {'creature': 42, 'outcome': 'died', 'secs': 10}],
                         'notes': ['fight died: creature 42 "Skeech Shaman" L4'],
                         'quests': [{'title': 'The Long One', 'duration_s': 1234.0}],
                     })
        old = run('esper', 'Exile', '2026-10-12', mode='fast', reached_at=500.0, deaths=0,
                  bot_revision=None,
                  extra={'damage': [{'dir': 'dealt', 'kind': 'damage', 'spell': 'Esper - Old',
                                     'hits': 9000, 'crits': 9000, 'total': 1}]})
        self.write(latest, old)
        facts = '\n'.join(gen.fun_facts_lines(self.load()))
        self.assertIn('Discharge', facts)
        self.assertNotIn('Esper - Old', facts)
        self.assertNotIn('Esper Old', facts)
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
        self.assertIn('Fun facts from the latest runs', text)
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


class TestingStatus(Fixtures):
    """The generated block of docs/community/testing-status.md: the lanes and the release bar."""

    def setUp(self):
        super().setUp()
        self._min_revision = gen.BAR_MIN_REVISION
        gen.BAR_MIN_REVISION = 0   # the fixtures use small revision numbers; the pooling test sets its own

    def tearDown(self):
        gen.BAR_MIN_REVISION = self._min_revision
        super().tearDown()

    def lanes(self, reached):
        runs = []
        for cls, faction in gen.LANES:
            at = 3000.0 if (cls, faction) in reached else None
            runs.append(run(cls, faction, '2026-10-19', reached_at=at, bot_revision=4,
                            time_budget_s=14400))
        self.write(*runs)
        return self.load()

    def coverage(self, completed_lanes=(), stuck=1):
        """Coverage matrix data for two quests: every lane completes quest 1, the lanes in `completed_lanes`
        also complete quest 2 and one Exile warrior cell of quest 2 is stuck when `stuck`."""
        quests = []
        for qid in (1, 2):
            lanes = {}
            for cls, faction in gen.LANES:
                done = qid == 1 or (cls, faction) in completed_lanes
                status = 'COMPLETED' if done else 'NOT-REACHED'
                if qid == 2 and stuck and (cls, faction) == ('warrior', 'Exile'):
                    status = 'ATTEMPTED-STUCK'
                lanes['%s/%s' % (faction, cls)] = {'status': status}
            quests.append({'id': qid, 'lanes': lanes})
        count = lambda st, fac=None: sum(
            1 for q in quests for k, v in q['lanes'].items()
            if v['status'] == st and (fac is None or k.startswith(fac)))
        total = lambda fac=None: sum(1 for q in quests for k in q['lanes'] if fac is None or k.startswith(fac))
        stat = lambda fac=None: {'COMPLETED': count('COMPLETED', fac), 'ATTEMPTED-STUCK': count('ATTEMPTED-STUCK', fac),
                                 'NOT-REACHED': count('NOT-REACHED', fac), 'total': total(fac)}
        return {'totals': {'all': stat(), 'factions': {f: stat(f) for f in gen.FACTIONS}}, 'quests': quests}

    def test_no_lane_reached_level_15(self):
        text = '\n'.join(gen.testing_status_block(self.lanes(set()), coverage=self.coverage()))
        self.assertIn('**State:** release 1.0 is not yet met.', text)
        self.assertIn('0 of 12 lanes have a confirming run that reached level 15 within 8 h', text)
        self.assertIn('0 of 12 lanes have a confirming run. No published round has a budget of at least 8 h. '
                      'Not yet met.', text)
        self.assertNotIn('Not met', text)
        self.assertIn('| Warrior | Exile | stopped at level 5 |', text)
        self.assertIn('time budget of 4 h per lane', text)

    def test_an_assembled_lane_counts_with_the_confirming_runs_and_the_lanes_that_can_level(self):
        import lane_assembly as la
        recs = [la.record('exile-spellslinger', f, t, True, 5, '2026-10-26|r', 'seg') for f, t in [(3, 6), (6, 9), (9, 12), (12, 15)]]
        text = '\n'.join(gen.testing_status_block(self.lanes(set()), coverage=self.coverage(), assembly=la.assemble(recs)))
        self.assertIn('1 of 12 lanes can level from level 3 to 15', text)
        self.assertIn('1 of 12 lanes have a confirming run that reached level 15 within 8 h (1 of them assembled from segments)', text)
        self.assertIn('1 of 12 lanes have a confirming run (1 of them assembled from segments). No published round', text)
        self.assertIn('### Lanes assembled from segments', text)
        self.assertIn('| Spellslinger | Exile | 3-6 reached, 6-9 reached, 9-12 reached, 12-15 reached | 5 | assembled 3->15 from 4 segments |', text)
        none = '\n'.join(gen.testing_status_block(self.lanes(set()), coverage=self.coverage(), assembly={}))
        self.assertEqual(none, '\n'.join(gen.testing_status_block(self.lanes(set()), coverage=self.coverage())))
        self.assertNotIn('assembled', none)

    def test_every_lane_reached_level_15(self):
        everyone = set(gen.LANES)
        runs = []
        for cls, faction in gen.LANES:
            runs.append(run(cls, faction, '2026-10-25', reached_at=3000.0, bot_revision=5, time_budget_s=28800))
        self.write(*runs)
        text = '\n'.join(gen.testing_status_block(self.load(), coverage=self.coverage(everyone)))
        self.assertIn('12 of 12 lanes have a confirming run that reached level 15 (bot revision 5, '
                      'budget of at least 8 h). Met.', text)
        self.assertIn('| Medic | Dominion | reached 15 in 50 min |', text)

    def test_confirming_runs_name_lanes_not_yet_run_and_not_yet_attributed(self):
        runs = []
        for cls, faction in gen.LANES[:4]:
            runs.append(run(cls, faction, '2026-10-25', reached_at=3000.0 if cls == 'warrior' else None,
                            bot_revision=5, time_budget_s=28800))
        self.write(*runs)
        text = '\n'.join(gen.testing_status_block(self.load(), coverage=self.coverage()))
        self.assertIn('2 of 12 lanes have a confirming run that reached level 15 (bot revision 5', text)
        self.assertIn('Not yet met. 8 lane(s) are not yet run. 2 lane(s) stopped below level 15 and are not yet '
                      'attributed to the test bot, the test hosts or the time budget.', text)

    def test_confirming_runs_pool_the_newest_full_run_of_each_lane_across_counted_revisions(self):
        gen.BAR_MIN_REVISION = 13
        runs = [run('warrior', 'Exile', '2026-10-25', reached_at=3000.0, bot_revision=13, time_budget_s=28800),
                run('engineer', 'Exile', '2026-10-25', reached_at=3000.0, bot_revision=13, time_budget_s=28800),
                run('esper', 'Exile', '2026-10-24', reached_at=3000.0, bot_revision=12, time_budget_s=28800),
                run('engineer', 'Exile', '2026-10-26', bot_revision=14, time_budget_s=28800)]
        self.write(*runs)
        text = '\n'.join(gen.testing_status_block(self.load(), coverage=self.coverage()))
        # warrior from revision 13 stays; the engineer's newest run (revision 14) stopped short, so it no longer
        # counts; the esper's revision 12 run is before the first counted revision.
        self.assertIn('1 of 12 lanes have a confirming run that reached level 15 (bot revisions 13 to 14', text)

    def test_coverage_is_computed_from_the_matrix_data(self):
        lanes = {('warrior', 'Exile'), ('engineer', 'Dominion')}
        data = self.coverage(lanes)
        standing = gen.coverage_standing(data)
        self.assertEqual((standing['completed'], standing['stuck'], standing['total']), (13, 1, 24))
        self.assertEqual(standing['lanes_done'], 1)
        text = '\n'.join(gen.testing_status_block(self.lanes(set()), coverage=data))
        self.assertIn('[coverage matrix](coverage-matrix.md)', text)
        self.assertNotIn('cells are completed', text)
        self.assertEqual(gen.bug_budget_counts(data), {'Exile': 1, 'Dominion': 0})
        self.assertIn('**Where it stands:** Exile 1; Dominion 0; 1 in all.', text)

    def test_the_bug_budget_skips_quests_another_class_completed(self):
        data = self.coverage()
        data['quests'][1]['lanes']['Exile/medic']['status'] = 'COMPLETED'
        self.assertEqual(gen.bug_budget_counts(data), {'Exile': 0, 'Dominion': 0})
        self.assertIsNone(gen.bug_budget_counts(None))

    def test_the_bar_lists_four_parts_and_no_private_names(self):
        text = '\n'.join(gen.testing_status_block(self.lanes(set()), coverage=self.coverage()))
        for part in ('**1. Levelling.**', '**2. Confirming runs.**', '**3. No blockers.**',
                     '**4. Manual retest.**', '**Bug budget (information, not a condition).**',
                     'levels 3 to 15', 'Levels 1 and 2 (the New Player Experience) are played by short separate runs'):
            self.assertIn(part, text)
        self.assertEqual(text.count('**Where it stands:** not yet recorded on this page.'), 2)
        for word in ('docs/' + 'private', 'beads', 'master-plan', 'Cl' + 'aude'):
            self.assertNotIn(word, text)

    def test_a_recorded_signoff_marks_conditions_three_and_four_met(self):
        signoff = {'no_blockers': {'met': True, 'date': '2026-11-28'},
                   'manual_retest': {'met': True, 'date': '2026-11-28'}}
        text = '\n'.join(gen.testing_status_block(self.lanes(set()), coverage=self.coverage(), signoff=signoff))
        self.assertEqual(text.count('**Where it stands:** Met, recorded by the maintainers on 28 November 2026.'), 2)
        self.assertEqual(text.count('**Where it stands:** not yet recorded on this page.'), 0)
        # the sign-off alone does not meet the release: this fixture's lanes have no confirming run
        self.assertIn('**State:** release 1.0 is not yet met.', text)

    def test_only_a_met_and_dated_entry_counts_as_signed_off(self):
        for entry in ({'met': False, 'date': '2026-11-28'}, {'met': True}, {'met': 'yes', 'date': '2026-11-28'}, None, 'x'):
            text = '\n'.join(gen.testing_status_block(self.lanes(set()), coverage=self.coverage(),
                                                       signoff={'no_blockers': entry}))
            self.assertEqual(text.count('**Where it stands:** not yet recorded on this page.'), 2, entry)

    def test_the_committed_signoff_file_is_readable(self):
        data = gen.load_signoff()
        self.assertEqual(sorted(k for k in data if not k.startswith('_')), ['manual_retest', 'no_blockers'])
        self.assertEqual(gen.load_signoff('/nonexistent/release-signoff.json'), {})

    def test_without_matrix_data_the_page_says_so(self):
        text = '\n'.join(gen.testing_status_block(self.lanes(set())))
        self.assertIn('the coverage matrix is not available to this page', text)

    def test_the_levelling_table_and_state_line_come_from_the_evidence(self):
        full = [{'level': l, 'at_s': 100.0 * l} for l in range(3, 16)]
        evidence = [run('warrior', 'Exile', '2026-10-19', levels=full),
                    run('medic', 'Dominion', '2026-10-19', levels=[l for l in full if l['level'] != 9])]
        text = '\n'.join(gen.testing_status_block(self.lanes(set()), evidence=evidence))
        self.assertIn('1 of 12 lanes can level from level 3 to 15', text)
        self.assertIn('| Warrior | Exile | 3 | 15 | none | levelling | 2026-10-19, bot 1 | 2026-10-19, bot 1 | clear |', text)
        self.assertIn('| Medic | Dominion | 3 | 15 | 8 to 9 | levelling | 2026-10-19, bot 1 | — | not yet |', text)
        self.assertIn('| Esper | Exile | 3 | \u2014 | 3 to 4, 4 to 5,', text)

    def test_a_lane_missing_from_the_round_is_listed(self):
        runs = self.lanes(set())
        runs = [r for r in runs if not (r['class'] == 'esper' and r['faction'] == 'Dominion')]
        text = '\n'.join(gen.testing_status_block(runs))
        self.assertIn('| Esper | Dominion | not run in this round |', text)

    def test_the_page_block_is_replaced_and_the_text_around_it_kept(self):
        block = '\n'.join(gen.testing_status_block(self.lanes(set())))
        hand = '# Testing status\n\nHand-written.\n\n%s\nold\n%s\ntail\n' % (
            gen.TESTING_START, gen.TESTING_END)
        text = gen.render_block(hand, block, gen.TESTING_START, gen.TESTING_END, '# Testing status')
        self.assertTrue(text.startswith('# Testing status\n\nHand-written.\n\n'))
        self.assertIn('The release bar for 1.0', text)
        self.assertNotIn('old', text.split(gen.TESTING_START)[1].split(gen.TESTING_END)[0])
        self.assertTrue(text.rstrip().endswith('tail'))


class Bands(Fixtures):
    def test_a_run_belongs_to_the_band_of_its_target(self):
        self.assertEqual(gen.band_of(run('warrior', 'Exile', '2026-10-19', target=15)), (1, 15))
        self.assertEqual(gen.band_of(run('warrior', 'Exile', '2026-10-19', target=30)), (15, 30))
        self.assertEqual(gen.band_of(run('warrior', 'Exile', '2026-10-19', target=50)), (30, 50))

    def test_a_band_without_runs_says_so(self):
        self.write(run('medic', 'Exile', '2026-10-19', reached_at=3000.0, deaths=2))
        block = gen.generated_block(self.load())
        self.assertIn('## Levels 16\u201330', block)
        self.assertIn('No full runs of this band yet. The [roadmap](roadmap.md) shows how far it has been tested.',
                      block)
        # release 1.0 is out: no band is described as coming after it
        self.assertNotIn('after the first release', block)

    def test_both_level_fields_are_read(self):
        self.assertEqual(gen.level_of({'level_reached': 12, 'final_level': 3}), 12)
        self.assertEqual(gen.level_of({'final_level': 9}), 9)


if __name__ == '__main__':
    unittest.main()


class TimeScale(unittest.TestCase):
    """A run made with the test-only time scale is a drill, never a levelling result."""

    def test_a_scaled_run_is_recognised(self):
        self.assertTrue(gen.scaled({'config': {'time_scale': 10}}))
        self.assertTrue(gen.scaled({'config': {'time_scale': 2.5}}))

    def test_an_unscaled_run_is_not(self):
        self.assertFalse(gen.scaled({'config': {'time_scale': 1}}))
        self.assertFalse(gen.scaled({'config': {}}))
        self.assertFalse(gen.scaled({}))


class Gear(unittest.TestCase):
    """A run made with overkill gear is a mechanic test, never a statement that a quest is doable at its level."""

    def test_overkill_is_recognised(self):
        self.assertTrue(gen.overkill({'config': {'gear': 'overkill'}}))
        self.assertFalse(gen.overkill({'config': {'gear': 'levelling'}}))
        self.assertFalse(gen.overkill({'config': {}}))
        self.assertFalse(gen.overkill({}))

    def test_load_runs_leaves_out_overkill_runs(self):
        import os
        with tempfile.TemporaryDirectory() as d:
            for name, cfg in (('day-one-a.json', {'gear': 'overkill'}), ('day-one-b.json', {'gear': 'levelling'}),
                              ('day-one-c.json', {})):
                with open(os.path.join(d, name), 'w') as f:
                    json.dump({'schema': gen.SCHEMA, 'config': cfg}, f)
            self.assertEqual([r['_file'] for r in gen.load_runs(d)], ['day-one-b.json', 'day-one-c.json'])


class LaneLevelling(unittest.TestCase):
    """Part 1 of the release bar: which level transitions each lane has evidence for."""

    def climb(self, cls='warrior', faction='Exile', first=3, last=15, skip=(), gear=None, time_scale=None, mode='strict'):
        levels = [{'level': l, 'at_s': 60.0 * l} for l in range(first, last + 1) if l not in skip]
        r = run(cls, faction, '2026-10-19', levels=levels, mode=mode)
        if gear:
            r['config']['gear'] = gear
        if time_scale:
            r['config']['time_scale'] = time_scale
        return r

    def lane(self, reports, cls='warrior', faction='Exile'):
        return {e['lane']: e for e in gen.lane_levelling(reports)}[(cls, faction)]

    def test_a_clear_lane(self):
        e = self.lane([self.climb()])
        self.assertTrue(e['clear'])
        self.assertEqual((e['start'], e['highest'], e['missing'], e['overkill_only']), (3, 15, [], []))
        self.assertEqual(gen.gear_words(e), 'levelling')

    def test_evidence_from_several_runs_adds_up(self):
        e = self.lane([self.climb(last=9), self.climb(first=9)])
        self.assertTrue(e['clear'])

    def test_a_lane_with_one_missing_transition(self):
        e = self.lane([self.climb(skip=(9,))])
        self.assertFalse(e['clear'])
        self.assertEqual(e['missing'], [8])
        self.assertEqual(gen.transitions_words([8, 9]), '8 to 9, 9 to 10')
        e = self.lane([self.climb(last=11)])
        self.assertEqual((e['highest'], e['missing']), (11, [11, 12, 13, 14]))

    def test_a_drill_that_starts_at_a_level_does_not_evidence_the_way_in(self):
        e = self.lane([self.climb(first=9, last=15)])
        self.assertEqual(e['missing'], [3, 4, 5, 6, 7, 8])

    def test_overkill_only_evidence_clears_the_lane_but_is_labelled(self):
        e = self.lane([self.climb(last=8), self.climb(first=8, gear='overkill')])
        self.assertTrue(e['clear'])
        self.assertEqual(e['overkill_only'], list(range(8, 15)))
        self.assertEqual(gen.gear_words(e), 'levelling; overkill (mechanic works) for 8 to 9, 9 to 10, 10 to 11, '
                         '11 to 12, 12 to 13, 13 to 14, 14 to 15')
        e = self.lane([self.climb(gear='overkill')])
        self.assertEqual(gen.gear_words(e), 'overkill (mechanic works)')

    def test_levelling_evidence_wins_over_overkill_for_a_transition(self):
        e = self.lane([self.climb(gear='overkill'), self.climb()])
        self.assertEqual(e['overkill_only'], [])
        self.assertEqual(gen.gear_words(e), 'levelling')

    def test_a_time_scaled_run_is_ignored(self):
        e = self.lane([self.climb(time_scale=10)])
        self.assertFalse(e['clear'])
        self.assertEqual((e['highest'], e['runs']), (None, 0))

    def test_fast_runs_are_ignored(self):
        self.assertFalse(self.lane([self.climb(mode='fast')])['clear'])

    def test_a_lane_with_no_run(self):
        e = self.lane([self.climb()], 'medic', 'Dominion')
        self.assertFalse(e['clear'])
        self.assertEqual((e['highest'], e['missing'], e['runs']), (None, list(range(3, 15)), 0))
        self.assertEqual(gen.gear_words(e), '—')

    def test_every_lane_is_listed_and_the_factions_stay_apart(self):
        entries = gen.lane_levelling([self.climb()])
        self.assertEqual([e['lane'] for e in entries], gen.LANES)
        self.assertEqual([e['lane'] for e in entries if e['clear']], [('warrior', 'Exile')])

    def test_ledger_digests_carry_levels_into_the_evidence(self):
        with tempfile.TemporaryDirectory() as d:
            ledger = Path(d) / 'ledger.json'
            ledger.write_text(json.dumps({'runs': [
                {'class': 'stalker', 'faction': 'Dominion', 'gear': 'overkill', 'levels': list(range(3, 16))},
                {'class': 'medic', 'faction': 'Exile'}]}))
            reports = gen.level_evidence(d, str(ledger))
        self.assertEqual(len(reports), 1)
        e = self.lane(reports, 'stalker', 'Dominion')
        self.assertTrue(e['clear'])
        self.assertEqual(gen.gear_words(e), 'overkill (mechanic works)')
