#!/usr/bin/env python3
"""Build the community site's levelling pages from the published day-one reports.

    python3 -I tools/day_one/levelling_pages.py            # (re)write the pages
    python3 -I tools/day_one/levelling_pages.py --check    # exit 1 when a page is stale

The pages are docs/community/levelling.md (whose hand-written text stays as it is;
only the block between its markers is replaced) and one page per class under
docs/community/levelling/. The generator only counts and ranks the runs in
docs/community/test-reports/day-one-*.json; it does no analysis of its own.

Only strict runs count for leaderboards and records. Deaths before 2026-10-19 were
counted about twice by the bot; they are shown with a `*` and left out of death
rankings and totals. The same reports and the same files give the same bytes.
"""
import glob
import json
import os
import re
import sys

ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
REPORTS = os.path.join(ROOT, 'docs', 'community', 'test-reports')
DOCS = os.path.join(ROOT, 'docs', 'community')
PAGE = os.path.join(DOCS, 'levelling.md')
CLASS_DIR = os.path.join(DOCS, 'levelling')

SCHEMA = 'bezgelor.day_one.v1'
START = '<!-- levelling:generated:start -->'
END = '<!-- levelling:generated:end -->'
DEATH_FIX_DATE = '2026-10-19'

CLASSES = ['warrior', 'engineer', 'esper', 'medic', 'spellslinger', 'stalker']
FACTIONS = ['Exile', 'Dominion']
BANDS = [(1, 15), (15, 30), (30, 45), (45, 50)]
DEFAULT_BAND = (1, 15)

BLOCKER_LABELS = {
    'quest_item_missing': 'a quest item never arrived',
    'objective_stuck': 'an objective would not count',
    'path_mission_stuck': 'a path mission would not finish',
    'teleport_failed': 'a teleport failed',
    'no_heal': 'no heal to hand',
    'unsupported_objective': "a kind of objective the bot can't do yet",
    'spell_not_known': 'a quest ability was missing',
    'gm_command_refused': 'a test command was refused',
}

PLACEHOLDER = (
    'This page is built from the published day-one run reports. The tables below are '
    'generated; the method above is written by hand.'
)


def class_title(cls):
    return cls[:1].upper() + cls[1:]


def faction_name(r):
    f = (r.get('faction') or '').lower()
    return {'exile': 'Exile', 'dominion': 'Dominion'}.get(f, r.get('faction') or '')


def race_name(r):
    return r.get('race') or 'human'


def report_date(r):
    if r.get('date'):
        return r['date']
    m = re.search(r'\d{4}-\d{2}-\d{2}', r.get('_file') or '')
    return m.group(0) if m else ''


def level_of(r):
    v = r.get('level_reached')
    if v is None:
        v = r.get('final_level')
    return v


def target_of(r):
    return r.get('target_level')


def band_of(r):
    target = target_of(r)
    if target is None:
        return None
    for band in BANDS:
        if target == band[1] or band[0] <= target < band[1]:
            return band
    return None


def band_label(band):
    return '%d\u2013%d' % band


def in_band(r, band):
    return band_of(r) == band


def is_strict(r):
    return (r.get('mode') or '').lower() == 'strict'


def level_at(r, level):
    """The first time the run reached `level`, in seconds, or None."""
    times = [l['at_s'] for l in r.get('levels') or [] if l.get('level') == level and l.get('at_s') is not None]
    return min(times) if times else None


def target_at(r):
    return level_at(r, target_of(r))


def reached_target(r):
    level = level_of(r)
    target = target_of(r)
    return level is not None and target is not None and level >= target


def counted_deaths(r):
    """Whether the run's death count can be compared with the others."""
    return report_date(r) >= DEATH_FIX_DATE


def deaths_value(r):
    d = r.get('deaths')
    return d if isinstance(d, int) else None


def death_cell(r):
    d = deaths_value(r)
    if d is None:
        return '\u2014'
    return '%d*' % d if not counted_deaths(r) else str(d)


def quests_completed(r):
    v = r.get('quests_completed')
    if isinstance(v, int):
        return v
    return sum(1 for q in r.get('quests') or [] if q.get('state') == 'completed')


def quests_attempted(r):
    v = r.get('quests_attempted')
    if isinstance(v, int):
        return v
    return len(r.get('quests') or [])


def kills(r):
    v = (r.get('counters') or {}).get('kills')
    return v if isinstance(v, int) else 0


def runtime(r):
    v = r.get('runtime_s')
    return v if isinstance(v, (int, float)) else 0


def fmt_span(seconds):
    """A length of time in plain words: '3 h 14 min', '45 min', '12 s'."""
    if seconds is None:
        return '\u2014'
    total = int(round(seconds))
    hours, rest = divmod(total, 3600)
    minutes, secs = divmod(rest, 60)
    parts = []
    if hours:
        parts.append('%d h' % hours)
    if minutes:
        parts.append('%d min' % minutes)
    if not parts:
        return '%d s' % secs
    return ' '.join(parts)


def fmt_hours(seconds):
    return '%.1f h' % (seconds / 3600.0)


def fmt_crit(crits, hits):
    if not hits:
        return '\u2014'
    return '%d%%' % round(100.0 * crits / hits)


def fmt_number(v):
    return '\u2014' if v is None else str(v)


def cell(text):
    """A table cell: no pipes or line breaks, so a title cannot break the table."""
    return ('' if text is None else str(text)).replace('|', '/').replace('\n', ' ').strip()


def plain_spell(name):
    """A spell name as text: the client's names carry `[AUTO-ATTACK](ct)` and the like."""
    return re.sub(r'\[([^\]]*)\](\([^)]*\))?', r'\1', name or '')


def result_words(r):
    target = target_of(r)
    if reached_target(r):
        at = target_at(r)
        if at is not None:
            return 'reached %d in %s' % (target, fmt_span(at))
        return 'reached %d' % target
    level = level_of(r)
    return 'stopped at level %s' % (level if level is not None else '?')


def blocker_label(kind):
    return BLOCKER_LABELS.get(kind, (kind or '').replace('_', ' '))


def blocker_count(b):
    v = b.get('count')
    return v if isinstance(v, int) else 1


def quest_name(qid, title):
    if title:
        return title
    return 'quest %s' % qid if qid is not None else None


# ---------------------------------------------------------------- reports

def load_runs(reports_dir=REPORTS):
    """Every bezgelor.day_one.v1 report in `reports_dir`, with its file name."""
    runs = []
    for path in sorted(glob.glob(os.path.join(reports_dir, 'day-one-*.json'))):
        try:
            with open(path, encoding='utf8') as f:
                run = json.load(f)
        except (OSError, ValueError):
            continue
        if run.get('schema') != SCHEMA:
            continue
        run['_file'] = os.path.basename(path)
        run.setdefault('date', report_date(run))
        runs.append(run)
    return runs


def runs_in(runs, band=None, cls=None):
    out = [r for r in runs if is_strict(r)]
    if band is not None:
        out = [r for r in out if in_band(r, band)]
    if cls is not None:
        out = [r for r in out if r.get('class') == cls]
    return out


def latest_runs(runs, band=DEFAULT_BAND):
    """The most recent strict run of each class and faction in `band`."""
    latest = {}
    for r in runs_in(runs, band):
        key = (r.get('class'), faction_name(r))
        cur = latest.get(key)
        if cur is None or (report_date(r), r['_file']) > (report_date(cur), cur['_file']):
            latest[key] = r
    return [latest[k] for k in sorted(latest)]


def latest_sort_key(r):
    if reached_target(r):
        at = target_at(r)
        return (0, at if at is not None else float('inf'),
                -(level_of(r) or 0), report_date(r), r.get('class') or '', faction_name(r))
    level = level_of(r) or 0
    at = level_at(r, level)
    return (1, -level, at if at is not None else float('inf'),
            report_date(r), r.get('class') or '', faction_name(r))


def ranked_latest(runs, band=DEFAULT_BAND):
    return sorted(latest_runs(runs, band), key=latest_sort_key)


def class_groups(runs, band=DEFAULT_BAND):
    """Every class and faction with a strict run in the band, with its runs."""
    groups = {}
    for r in runs_in(runs, band):
        groups.setdefault((r.get('class'), faction_name(r)), []).append(r)
    return groups


def group_best_time(rs):
    reached = [(target_at(r), report_date(r), r) for r in rs if reached_target(r) and target_at(r) is not None]
    return min(reached) if reached else None


def group_sort_key(item):
    (_key, rs) = item
    reached = sum(1 for r in rs if reached_target(r))
    best = group_best_time(rs)
    return (-reached / float(len(rs)) if rs else 0.0,
            best[0] if best else float('inf'),
            _key[0] or '', _key[1] or '')


def ranked_groups(runs, band=DEFAULT_BAND):
    return sorted(class_groups(runs, band).items(), key=group_sort_key)


# ---------------------------------------------------------------- pieces

def report_link(r, prefix=''):
    """A link to the run's published readable copy (the .md beside its .json)."""
    name = r['_file']
    if name.endswith('.json'):
        name = name[:-len('.json')]
    return '[report](%stest-reports/%s.md)' % (prefix, name)


def footnote():
    return ('* Counted about twice before 19 October 2026: an old counting error in the test bot. '
            'Those runs are left out of death rankings and death totals.')


def latest_table(runs, band=DEFAULT_BAND, prefix=''):
    rows = ranked_latest(runs, band)
    lines = [
        '| Rank | Class | Faction | Race | Result | Deaths | Quests completed | Date | Report |',
        '|---:|---|---|---|---|---:|---:|---|---|',
    ]
    for i, r in enumerate(rows, 1):
        lines.append('| %d | %s | %s | %s | %s | %s | %d | %s | %s |' % (
            i, class_title(r.get('class') or ''), faction_name(r), race_name(r), result_words(r),
            death_cell(r), quests_completed(r), report_date(r), report_link(r, prefix)))
    if any(not counted_deaths(r) for r in rows):
        lines += ['', footnote()]
    return lines


def all_runs_table(runs, band=DEFAULT_BAND):
    lines = [
        '| Rank | Class | Faction | Runs | Reached the target | Best time to the target | Quests completed | Kills | Hours played | Deaths |',
        '|---:|---|---|---:|---:|---|---:|---:|---:|---:|',
    ]
    for i, ((cls, faction), rs) in enumerate(ranked_groups(runs, band), 1):
        reached = sum(1 for r in rs if reached_target(r))
        best = group_best_time(rs)
        best_text = '%s on %s' % (fmt_span(best[0]), best[1]) if best else '\u2014'
        counted = [r for r in rs if counted_deaths(r)]
        deaths = sum(deaths_value(r) or 0 for r in counted if deaths_value(r) is not None)
        deaths_text = str(deaths) if counted else '\u2014'
        lines.append('| %d | %s | %s | %d | %d | %s | %d | %d | %s | %s |' % (
            i, class_title(cls or ''), faction, len(rs), reached, best_text,
            sum(quests_completed(r) for r in rs), sum(kills(r) for r in rs),
            fmt_hours(sum(runtime(r) for r in rs)), deaths_text))
    if any(not counted_deaths(r) for r in runs_in(runs, band)):
        lines += ['', footnote()]
    return lines


def records_lines(runs, band=DEFAULT_BAND, prefix=''):
    rs = runs_in(runs, band)
    lines = []

    def add(label, entry, detail):
        r, when = entry
        lines.append('* **%s:** %s (%s) on %s, %s. %s' % (
            label, class_title(r.get('class') or ''), faction_name(r), when, detail, report_link(r, prefix)))

    fastest = [(r, report_date(r)) for r in rs if reached_target(r) and target_at(r) is not None]
    if fastest:
        r = min(fastest, key=lambda e: (target_at(e[0]), e[1], e[0].get('class') or '', faction_name(e[0])))[0]
        add('Fastest to %d' % target_of(r), (r, report_date(r)), 'in %s' % fmt_span(target_at(r)))
    else:
        lines.append('* **Fastest to 15:** no run has reached it yet.')

    fewest = [r for r in rs if reached_target(r) and counted_deaths(r) and deaths_value(r) is not None]
    if fewest:
        r = min(fewest, key=lambda r: (deaths_value(r), target_at(r) or float('inf'),
                                       report_date(r), r.get('class') or '', faction_name(r)))
        add('Fewest deaths on a run that reached %d' % target_of(r), (r, report_date(r)),
            '%d deaths' % deaths_value(r))
    else:
        lines.append('* **Fewest deaths on a run that reached 15:** no counted run has reached it yet.')

    if rs:
        r = min(rs, key=lambda r: (-quests_completed(r), report_date(r), r.get('class') or '', faction_name(r)))
        add('Most quests completed on a run', (r, report_date(r)), '%d quests' % quests_completed(r))
    else:
        lines.append('* **Most quests completed on a run:** no run yet.')

    fights = [(f.get('secs'), r) for r in rs for f in r.get('fights') or []
              if isinstance(f.get('secs'), (int, float))]
    if fights:
        secs, r = min(fights, key=lambda e: (-e[0], report_date(e[1]), e[1].get('class') or '',
                                             faction_name(e[1]), e[1]['_file']))
        add('Longest single fight', (r, report_date(r)), '%s' % fmt_span(secs))
    else:
        lines.append('* **Longest single fight:** no fight was recorded yet.')
    return lines


def fun_facts_lines(runs, band=DEFAULT_BAND, prefix=''):
    rows = latest_runs(runs, band)
    lines = []
    if not rows:
        return ['No runs yet, so no facts to tell.']

    damage = [d for r in rows for d in r.get('damage') or []
              if d.get('dir') == 'dealt' and d.get('kind') == 'damage' and d.get('spell')]
    if damage:
        hits = {}
        totals = {}
        for d in damage:
            name = d['spell']
            hits[name] = hits.get(name, 0) + (d.get('hits') or 0)
            totals[name] = totals.get(name, 0) + (d.get('total') or 0)
        spell = max(hits.items(), key=lambda kv: (kv[1], kv[0]))[0]
        lines.append('The ability that hit the most times was %s, with %d hits.' % (plain_spell(spell), hits[spell]))
        spell = max(totals.items(), key=lambda kv: (kv[1], kv[0]))[0]
        lines.append('The ability that did the most damage in total was %s, with %d damage.' % (plain_spell(spell), totals[spell]))

    rates = {}
    for r in rows:
        cls = r.get('class')
        crits, hits = rates.get(cls, (0, 0))
        for d in r.get('damage') or []:
            if d.get('dir') == 'dealt' and d.get('kind') == 'damage':
                crits += d.get('crits') or 0
                hits += d.get('hits') or 0
        rates[cls] = (crits, hits)
    eligible = [(crits / float(hits), crits, hits, cls) for cls, (crits, hits) in rates.items() if hits >= 500]
    if eligible:
        rate, crits, hits, cls = max(eligible, key=lambda e: (e[0], e[3] or ''))
        lines.append('The best critical-hit rate was %s, at %s of %d hits.' % (
            class_title(cls or ''), fmt_crit(crits, hits), hits))

    won = {}
    for r in rows:
        for f in r.get('fights') or []:
            if f.get('outcome') == 'died' and f.get('creature') is not None:
                won[f['creature']] = won.get(f['creature'], 0) + 1
    if won:
        creature = max(won.items(), key=lambda kv: (kv[1], kv[0]))[0]
        names = {}
        for r in rows:
            for note in r.get('notes') or []:
                for cid, name in re.findall(r'creature (\d+) "([^"]+)"', note):
                    names.setdefault(int(cid), name)
        name = names.get(creature, 'creature %d' % creature)
        lines.append('%s won the most fights against the bots, %d of them.' % (name, won[creature]))

    quests = [(q.get('duration_s'), q.get('title'), r) for r in rows for q in r.get('quests') or []
              if isinstance(q.get('duration_s'), (int, float)) and q.get('title')]
    if quests:
        secs, title, r = max(quests, key=lambda e: (e[0], e[1], report_date(e[2]), e[2]['_file']))
        lines.append('The quest that took longest was %s, at %s (%s, %s).' % (
            title, fmt_span(secs), class_title(r.get('class') or ''), faction_name(r)))

    gaps = []
    for r in rows:
        levels = sorted((l for l in r.get('levels') or [] if l.get('at_s') is not None),
                        key=lambda l: (l['at_s'], l.get('level') or 0))
        for a, b in zip(levels, levels[1:]):
            gap = b['at_s'] - a['at_s']
            if gap > 0:
                gaps.append((gap, a.get('level'), b.get('level'), r))
    if gaps:
        gap, low, high, r = min(gaps, key=lambda e: (e[0], report_date(e[3]), e[3].get('class') or '',
                                                     faction_name(e[3])))
        lines.append('The fastest level-up was %s (%s), from level %s to %s in %s.' % (
            class_title(r.get('class') or ''), faction_name(r), low, high, fmt_span(gap)))

    quests_total = sum(quests_completed(r) for r in rows)
    kills_total = sum(kills(r) for r in rows)
    hours = sum(runtime(r) for r in rows)
    parts = []
    if quests_total:
        parts.append('%d quests completed' % quests_total)
    if kills_total:
        parts.append('%d creatures killed' % kills_total)
    if hours:
        parts.append('%s played' % fmt_hours(hours))
    if parts:
        lines.append('Across these runs: %s.' % ', '.join(parts))
    return lines


def band_section(runs, band):
    lines = ['## Levels %s' % band_label(band), '']
    if not runs_in(runs, band):
        lines += ['No runs yet: this band comes after the first release.', '']
        return lines

    lines += ['### Latest runs', '']
    lines += latest_table(runs, band)
    lines += ['', '### All runs', '']
    lines += all_runs_table(runs, band)
    lines += ['', '### Records', '']
    lines += records_lines(runs, band)
    lines += ['', '### Fun facts from the latest runs', '']
    lines += fun_facts_lines(runs, band)
    lines += ['']
    return lines


def generated_block(runs):
    lines = []
    for band in BANDS:
        lines += band_section(runs, band)
    lines += ['## The classes', '']
    for cls in CLASSES:
        lines.append('* [%s](levelling/%s.md)' % (class_title(cls), cls))
    lines.append('')
    return '\n'.join(lines)


# ---------------------------------------------------------------- class pages

def faction_latest(runs, cls, faction, band=DEFAULT_BAND):
    rs = [r for r in runs_in(runs, band, cls) if faction_name(r) == faction]
    if not rs:
        return None
    return max(rs, key=lambda r: (report_date(r), r['_file']))


def latest_summary(runs, cls, band=DEFAULT_BAND):
    lines = [
        '| Faction | Result | Deaths | Quests completed | Quests attempted |',
        '|---|---|---:|---:|---:|',
    ]
    starred = False
    for faction in FACTIONS:
        r = faction_latest(runs, cls, faction, band)
        if r is None:
            lines.append('| %s | no strict run yet | \u2014 | \u2014 | \u2014 |' % faction)
            continue
        starred = starred or not counted_deaths(r)
        lines.append('| %s | %s | %s | %d | %d |' % (
            faction, result_words(r), death_cell(r), quests_completed(r), quests_attempted(r)))
    if starred:
        lines += ['', footnote()]
    return lines


def level_times_table(runs, cls, band=DEFAULT_BAND):
    latest = {f: faction_latest(runs, cls, f, band) for f in FACTIONS}
    levels = sorted({l.get('level') for r in latest.values() if r for l in r.get('levels') or []
                     if l.get('level') is not None})
    lines = ['| Level | %s | %s |' % (FACTIONS[0], FACTIONS[1]), '|---:|---:|---:|']
    for level in levels:
        cells = [fmt_span(level_at(latest[f], level)) if latest[f] else '\u2014' for f in FACTIONS]
        lines.append('| %d | %s | %s |' % (level, cells[0], cells[1]))
    return lines


def blockers_lines(runs, cls, band=DEFAULT_BAND):
    lines = []
    for faction in FACTIONS:
        r = faction_latest(runs, cls, faction, band)
        if r is None:
            lines.append('**%s.** No strict run yet.' % faction)
            lines.append('')
            continue
        groups = {}
        for b in r.get('blockers') or []:
            kind = b.get('kind') or 'other'
            group = groups.setdefault(kind, {'count': 0, 'titles': []})
            group['count'] += blocker_count(b)
            name = quest_name(b.get('quest'), b.get('quest_title'))
            if name and name not in group['titles']:
                group['titles'].append(name)
        if not groups:
            lines.append('**%s.** No blockers recorded.' % faction)
            lines.append('')
            continue
        parts = []
        for kind, group in sorted(groups.items(), key=lambda kv: (-kv[1]['count'], kv[0])):
            text = '%s: %d %s' % (blocker_label(kind), group['count'],
                                  'time' if group['count'] == 1 else 'times')
            if group['titles']:
                text += ' (%s)' % ', '.join(group['titles'][:3])
            parts.append(text[:1].upper() + text[1:])
        lines.append('**%s.** %s.' % (faction, '. '.join(parts)))
        lines.append('')
    return lines


def ability_tables(runs, cls, band=DEFAULT_BAND):
    lines = []
    for faction in FACTIONS:
        r = faction_latest(runs, cls, faction, band)
        if r is None:
            continue
        entries = [d for d in r.get('damage') or [] if d.get('kind') in ('damage', 'heal') and d.get('spell')]
        lines.append('**%s**' % faction)
        lines.append('')
        if not entries:
            lines.append('This run recorded no ability use.')
            lines.append('')
            continue
        lines.append('| Spell | Kind | Hits | Crit rate | Total |')
        lines.append('|---|---|---:|---:|---:|')
        for d in sorted(entries, key=lambda d: (-(d.get('total') or 0), d.get('spell') or '')):
            lines.append('| %s | %s | %d | %s | %d |' % (
                cell(plain_spell(d.get('spell'))), 'heal' if d.get('kind') == 'heal' else 'damage',
                d.get('hits') or 0, fmt_crit(d.get('crits') or 0, d.get('hits') or 0),
                d.get('total') or 0))
        lines.append('')
    return lines


def history_table(runs, cls, prefix='../'):
    rs = [r for r in runs if r.get('class') == cls]
    rs = sorted(rs, key=lambda r: (report_date(r), r['_file']), reverse=True)
    lines = [
        '| Date | Commit | Faction | Race | Mode | Time budget | Result | Level | Deaths | Quests | Blockers | Report |',
        '|---|---|---|---|---|---|---|---:|---:|---:|---:|---|',
    ]
    starred = False
    for r in rs:
        starred = starred or not counted_deaths(r)
        lines.append('| %s | %s | %s | %s | %s | %s | %s | %s | %s | %d | %d | %s |' % (
            report_date(r), cell((r.get('commit') or '')[:8]), faction_name(r), race_name(r),
            r.get('mode') or '', fmt_span(r.get('time_budget_s')), result_words(r),
            fmt_number(level_of(r)), death_cell(r), quests_completed(r),
            len(r.get('blockers') or []), report_link(r, prefix)))
    if starred:
        lines += ['', footnote()]
    return lines


def class_records_lines(runs, cls, band=DEFAULT_BAND):
    rs = runs_in(runs, band, cls)
    reached = [r for r in rs if reached_target(r) and target_at(r) is not None]
    lines = ['* **Best time to %d:** ' % target_of(rs[0]) if rs else '* **Best time to 15:** ']
    if reached:
        r = min(reached, key=lambda r: (target_at(r), report_date(r), faction_name(r), r['_file']))
        lines[0] += '%s (%s) on %s, in %s. %s' % (
            class_title(cls), faction_name(r), report_date(r), fmt_span(target_at(r)), report_link(r, '../'))
    else:
        lines[0] += 'no strict run has reached it yet.'

    missed = [r for r in rs if not reached_target(r) and level_of(r) is not None]
    if missed:
        r = max(missed, key=lambda r: (level_of(r), -1 * len(r['_file']), report_date(r), faction_name(r)))
        lines.append('* **Best level when it never reached %d:** %d (%s) on %s. %s' % (
            target_of(r), level_of(r), faction_name(r), report_date(r), report_link(r, '../')))
    elif rs:
        lines.append('* **Best level when it never reached %d:** every strict run reached it.' % target_of(rs[0]))
    return lines


def recurring_lines(runs, cls, band=DEFAULT_BAND):
    rs = runs_in(runs, band, cls)
    seen = {}
    for r in rs:
        keys = set()
        for b in r.get('blockers') or []:
            name = quest_name(b.get('quest'), b.get('quest_title'))
            if name:
                keys.add((b.get('kind') or 'other', name))
        for key in keys:
            seen.setdefault(key, []).append(r)
    recurring = [(key, rs) for key, rs in seen.items() if len(rs) >= 2]
    if not recurring:
        return ['Nothing has come back in two strict runs yet.']
    recurring.sort(key=lambda item: (-len(item[1]), item[0][0], item[0][1]))
    lines = ['| Blocker | Quest | Runs |', '|---|---|---:|']
    for (kind, name), rs2 in recurring:
        lines.append('| %s | %s | %d |' % (cell(blocker_label(kind)), cell(name), len(rs2)))
    return lines


def class_page(runs, cls, band=DEFAULT_BAND):
    lines = [
        '<!-- Generated by python3 -I tools/day_one/levelling_pages.py. Do not edit by hand. -->',
        '',
        '# %s' % class_title(cls),
        '',
        'Every run of the %s in the day-one test, and what its latest runs did. Only strict runs count '
        'for the leaderboards; fast runs, which use a test command to raise the level, are listed in the '
        'history and never ranked.' % class_title(cls).lower(),
        '',
        '## Latest runs in levels %s' % band_label(band),
        '',
    ]
    lines += latest_summary(runs, cls, band)
    lines += ['', '## Time to each level', '']
    lines += level_times_table(runs, cls, band)
    lines += ['', '## What stopped it', '']
    lines += blockers_lines(runs, cls, band)
    lines += ['## Abilities', '']
    lines += ability_tables(runs, cls, band)
    if lines[-1] != '':
        lines.append('')
    lines += ['## History', '']
    lines += history_table(runs, cls)
    lines += ['', '## Records', '']
    lines += class_records_lines(runs, cls, band)
    lines += ['', '## What keeps coming back', '']
    lines += recurring_lines(runs, cls, band)
    lines += ['', '[All classes and their leaderboards](../levelling.md)', '']
    return '\n'.join(lines)


# ---------------------------------------------------------------- files

def render_levelling(existing, block):
    """`existing` with the text between the markers replaced by `block`."""
    if existing is None:
        existing = ('# How we test levelling\n\n%s\n\n%s\n\n%s\n' % (PLACEHOLDER, START, END))
    pattern = re.compile(r'(%s)(.*?)(%s)' % (re.escape(START), re.escape(END)), re.S)
    if not pattern.search(existing):
        existing = existing.rstrip('\n') + '\n\n' + START + '\n\n' + END + '\n'
    replacement = START + '\n\n' + block.strip('\n') + '\n\n' + END
    return pattern.sub(lambda _m: replacement, existing, count=1)


def build(reports_dir=REPORTS):
    """{absolute path: contents} for every levelling page."""
    runs = load_runs(reports_dir)
    block = generated_block(runs)
    existing = open(PAGE, encoding='utf8').read() if os.path.exists(PAGE) else None
    out = {PAGE: render_levelling(existing, block)}
    for cls in CLASSES:
        out[os.path.join(CLASS_DIR, '%s.md' % cls)] = class_page(runs, cls)
    return out


def main(argv):
    pages = build()
    if '--check' in argv[1:]:
        stale = []
        for path, text in pages.items():
            current = open(path, encoding='utf8').read() if os.path.exists(path) else None
            if current != text:
                stale.append(os.path.relpath(path, ROOT))
        if stale:
            print('stale levelling pages: %s' % ', '.join(stale), file=sys.stderr)
            print('run python3 -I tools/day_one/levelling_pages.py to rebuild them', file=sys.stderr)
            return 1
        return 0
    for path, text in pages.items():
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, 'w', encoding='utf8') as f:
            f.write(text)
        print('wrote %s' % os.path.relpath(path, ROOT))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
