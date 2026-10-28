#!/usr/bin/env python3
"""The coverage matrix: every quest on the levelling path from level 1 to 15, for every class and faction.

It is detailed, informational evidence and not the release bar. The bar (docs/community/testing-status.md) is that every
class of both factions can level from the start level to 15, shown by evidence of every level transition; this matrix
supplies the bug budget, the quests that are attempted and stuck and that no run has completed.

    python3 -I tools/day_one/coverage_matrix.py            # rewrite docs/community/coverage-matrix.md and tools/day_one/coverage.json
    python3 -I tools/day_one/coverage_matrix.py --check    # fail when either is stale
    python3 -I tools/day_one/coverage_matrix.py --ingest DIR
                                                           # add the finished lane reports under DIR/*/*/report.json
                                                           # to tools/day_one/coverage_runs.json, then regenerate

The path is derived from the game data with the server's own eligibility rules (tools/day_one/quest_path.py). The
evidence is the strict-mode runs: the published reports docs/community/test-reports/day-one-*.json, and the run digests of
tools/day_one/coverage_runs.json for lane reports that are not published yet (a digest keeps the quest ids, the blockers
and the commit, bot revision and date of a run, nothing else; --ingest writes it). The generator reads nothing outside the
repository, so the same files give the same bytes.

A cell is COMPLETED when a run completed the quest as that class and faction (the latest such run is cited),
ATTEMPTED-STUCK when a run reported a blocker on the quest and none completed it, NOT-NEEDED when the other quest of an
exclusive pair was completed (the server lets a character take only one of them), and NOT-REACHED otherwise. A quest a run
accepted and left open, with no blocker, is NOT-REACHED: the run ended first.
"""
import argparse
import glob
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import lane_assembly as la  # noqa: E402
import quest_path as qp  # noqa: E402

ROOT = qp.ROOT
REPORTS = os.path.join(ROOT, 'docs', 'community', 'test-reports')
PAGE = os.path.join(ROOT, 'docs', 'community', 'coverage-matrix.md')
JSON_OUT = os.path.join(HERE, 'coverage.json')
LEDGER = os.path.join(HERE, 'coverage_runs.json')

SCHEMA = 'bezgelor.coverage_matrix.v1'
LEDGER_SCHEMA = 'bezgelor.coverage_runs.v1'
DAY_ONE_SCHEMA = 'bezgelor.day_one.v1'
COMPLETED, STUCK, NOT_REACHED, NOT_NEEDED = 'COMPLETED', 'ATTEMPTED-STUCK', 'NOT-REACHED', 'NOT-NEEDED'
CODES = {COMPLETED: 'C', STUCK: 'S', NOT_REACHED: '-', NOT_NEEDED: 'alt'}


def class_title(cls):
    return cls[:1].upper() + cls[1:]


def lane_key(lane):
    return '%s/%s' % (lane[1], lane[0])


# -- run digests ------------------------------------------------------------------------------------------------------


def gear_of(config_or_run):
    """'overkill' or 'levelling' (the default, also for reports made before the gear mode existed)."""
    return 'overkill' if (config_or_run or {}).get('gear') == 'overkill' else 'levelling'


def level_list(report):
    """The levels a report shows the character reached, sorted and without repeats (the report's `levels` list)."""
    out = set()
    for entry in report.get('levels') or []:
        level = entry.get('level') if isinstance(entry, dict) else entry
        if isinstance(level, int) and not isinstance(level, bool):
            out.add(level)
    return sorted(out)


def digest_published(report, run_id):
    """The digest of a published day-one report (None when it is no strict run of the schema)."""
    if report.get('schema') != DAY_ONE_SCHEMA or report.get('mode') != 'strict' or 'quests' not in report:
        return None
    cfg = report.get('config') or {}
    done = sorted({q['id'] for q in report['quests'] if q.get('state') == 'completed'})
    stuck = {}
    for b in report.get('blockers') or []:
        if b.get('quest'):
            stuck.setdefault(b['quest'], set()).add(b['kind'])
    out = {
        'id': run_id, 'date': report.get('date'), 'commit': (report.get('commit') or '')[:8],
        'bot_revision': cfg.get('bot_revision'), 'class': report.get('class'), 'faction': report.get('faction'),
        'race': report.get('race'), 'result': report.get('result'), 'published': True, 'gear': gear_of(cfg),
        'levels': level_list(report), 'completed': done, 'stuck': {str(k): sorted(v) for k, v in sorted(stuck.items())},
    }
    seg = report.get('segment')
    if seg:   # only a segment's digest has the key; the lane is assembled from segments (lane_assembly.py)
        out['segment'] = {'from': seg['from'], 'to': seg['to']}
    return out


def digest_lane(report, round_info, run_id, lane_key=None):
    """The digest of a lane report (<round>/<lane>/report.json) of a finished strict lane. A segment lane
    (`exile-spellslinger@6-9`, named in round.json's `segments`) carries its from and to."""
    cfg = report.get('config') or {}
    if cfg.get('mode') != 'strict' or not report.get('result') or 'quests' not in report:
        return None
    done = sorted({q['id'] for q in report['quests'] if any(e.get('event') == 'completed' for e in q.get('events') or [])})
    stuck = {}
    for b in report.get('blockers') or []:
        if b.get('quest'):
            stuck.setdefault(b['quest'], set()).add(b['kind'])
    out = {
        'id': run_id, 'date': (report.get('finished_at') or '')[:10], 'commit': (round_info.get('commit') or '')[:8],
        'bot_revision': cfg.get('bot_revision'), 'class': cfg.get('class_name'), 'faction': cfg.get('faction_name'),
        'race': cfg.get('race_name'), 'result': report.get('result'), 'published': False, 'gear': gear_of(cfg),
        'levels': level_list(report), 'completed': done, 'stuck': {str(k): sorted(v) for k, v in sorted(stuck.items())},
    }
    seg = (round_info.get('segments') or {}).get(lane_key)
    if seg:
        out['segment'] = {'from': seg['from'], 'to': seg['to']}
    return out


def time_scaled(report):
    """True for a run made with the test-only time scale (config.time_scale above 1): a drill, not a result."""
    factor = ((report or {}).get('config') or {}).get('time_scale', 1)
    return isinstance(factor, (int, float)) and factor != 1


def ingest(directory):
    """Digests of the finished lane reports below `directory` (<round>/<lane>/report.json), by run id."""
    out = {}
    for path in sorted(glob.glob(os.path.join(directory, '*', '*', 'report.json'))):
        lane_dir = os.path.dirname(path)
        round_dir = os.path.dirname(lane_dir)
        try:
            with open(path, encoding='utf-8') as f:
                report = json.load(f)
            with open(os.path.join(round_dir, 'round.json'), encoding='utf-8') as f:
                round_info = json.load(f)
        except (OSError, ValueError):
            continue
        run_id = 'lane-%s-%s' % (os.path.basename(round_dir), os.path.basename(lane_dir))
        if time_scaled(report):
            continue
        digest = digest_lane(report, round_info, run_id, os.path.basename(lane_dir))
        if digest:
            out[run_id] = digest
    return out


def read_ledger():
    if not os.path.exists(LEDGER):
        return []
    with open(LEDGER, encoding='utf-8') as f:
        return json.load(f)['runs']


def write_ledger(runs):
    runs = sorted(runs, key=lambda r: r['id'])
    with open(LEDGER, 'w', encoding='utf-8') as f:
        f.write('{\n "schema": %s,\n "comment": %s,\n "runs": [\n' % (
            json.dumps(LEDGER_SCHEMA),
            json.dumps('Digests of strict lane reports not yet published as day-one reports: the quests a run completed and '
                       'the blockers it saw, with its commit, bot revision and date. Written by '
                       'tools/day_one/coverage_matrix.py --ingest; read by the coverage matrix.')))
        f.write(',\n'.join('  ' + json.dumps(r, separators=(',', ':')) for r in runs))
        f.write('\n ]\n}\n')


def load_runs():
    runs = []
    for path in sorted(glob.glob(os.path.join(REPORTS, 'day-one-*.json'))):
        with open(path, encoding='utf-8') as f:
            report = json.load(f)
        if not isinstance(report, dict) or time_scaled(report):
            continue
        digest = digest_published(report, os.path.splitext(os.path.basename(path))[0])
        if digest:
            runs.append(digest)
    published = {r['id'] for r in runs}
    runs.extend(r for r in read_ledger() if r['id'] not in published)
    return runs


# -- the matrix ---------------------------------------------------------------------------------------------------------


def run_order(run):
    return (run['date'] or '', run['bot_revision'] or 0, run['id'])


def lane_of(run):
    cls = (run.get('class') or '').lower()
    faction = run.get('faction')
    if cls in qp.CLASS_IDS and faction in qp.FACTION_IDS:
        return (cls, faction)
    return None


def evidence(runs):
    """lane -> {'done': {quest id: latest completing run}, 'stuck': {quest id: (latest run, kinds)}}."""
    out = {lane: {'done': {}, 'stuck': {}} for lane in qp.LANES}
    for run in sorted(runs, key=run_order):
        lane = lane_of(run)
        if lane is None:
            continue
        for qid in run['completed']:
            out[lane]['done'][qid] = run
        for qid, kinds in run['stuck'].items():
            out[lane]['stuck'][int(qid)] = (run, kinds)
    return out


def cell_status(lane, qid, ev, excluded_by):
    """(status, run, kinds) of one cell."""
    e = ev[lane]
    if qid in e['done']:
        return COMPLETED, e['done'][qid], None
    if any(other in e['done'] for other in excluded_by.get(qid, ())):
        return NOT_NEEDED, None, None
    if qid in e['stuck']:
        run, kinds = e['stuck'][qid]
        return STUCK, run, kinds
    return NOT_REACHED, None, None


def build(rows, lanes_of, exclusions, runs):
    """The matrix. `rows`: [{id, title, level, zone}] for every quest on some lane's path; `lanes_of`: quest id -> the lanes
    whose path holds it; `exclusions`: quest id -> the quests it shuts out. Returns the matrix as plain data."""
    excluded_by = {}
    for qid, others in exclusions.items():
        for other in others:
            excluded_by.setdefault(other, set()).add(qid)
        excluded_by.setdefault(qid, set()).update(others)
    ev = evidence(runs)
    cells = {}
    used = {}
    for row in rows:
        for lane in lanes_of[row['id']]:
            status, run, kinds = cell_status(lane, row['id'], ev, excluded_by)
            cells[(row['id'], lane)] = (status, run, kinds)
            if status in (COMPLETED, STUCK):
                used[run['id']] = run
    order = sorted(used.values(), key=run_order)
    numbers = {r['id']: i + 1 for i, r in enumerate(order)}
    return {'rows': rows, 'cells': cells, 'runs': order, 'numbers': numbers, 'evidence': ev}


def tally(matrix, lanes):
    """Counts over the cells of `lanes`: completed, stuck, not reached and the total (NOT-NEEDED cells are not counted)."""
    counts = {COMPLETED: 0, STUCK: 0, NOT_REACHED: 0}
    for (qid, lane), (status, _, _) in matrix['cells'].items():
        if lane in lanes and status != NOT_NEEDED:
            counts[status] += 1
    counts['total'] = counts[COMPLETED] + counts[STUCK] + counts[NOT_REACHED]
    return counts


def bug_budget(matrix):
    """faction -> the quests with a stuck cell for some class of the faction and no completed cell for any class of it,
    ordered by level then id: [{id, title, level, zone, classes, kinds}]."""
    out = {f: [] for f in qp.FACTIONS}
    for row in matrix['rows']:
        for faction in qp.FACTIONS:
            cells = [(lane[0], matrix['cells'][(row['id'], lane)]) for lane in qp.LANES
                     if lane[1] == faction and (row['id'], lane) in matrix['cells']]
            if any(status == COMPLETED for _, (status, _, _) in cells):
                continue
            stuck = [(cls, ks) for cls, (status, _, ks) in cells if status == STUCK]
            if stuck:
                out[faction].append({'id': row['id'], 'title': row['title'], 'level': row['level'], 'zone': row['zone'],
                                     'classes': [c for c, _ in stuck],
                                     'kinds': sorted({k for _, ks in stuck for k in ks})})
    return out


def share(n, total):
    return '%.1f%%' % (100.0 * n / total) if total else '-'


def cell_text(matrix, qid, lane):
    entry = matrix['cells'].get((qid, lane))
    if entry is None:
        return ''
    status, run, _ = entry
    if status == COMPLETED:
        return 'C%d' % matrix['numbers'][run['id']]
    if status == STUCK:
        return 'S%d' % matrix['numbers'][run['id']]
    return CODES[status]


def md_text(value):
    return (value or '').replace('|', '/').replace('\n', ' ').strip()


def assembly_of(runs):
    """{lane: assembly} of the lanes the run digests have segments of (empty without any)."""
    return la.assemble([la.from_digest(r) for r in runs if r.get('segment') and gear_of(r) == 'levelling'])


def assembly_lines(assembly):
    """The page section for lanes run as segments (nothing without any)."""
    if not assembly:
        return []
    lines = ['## Lanes assembled from segments', '',
             'A lane run as segments is proven from level %d to %d when each contiguous segment covering that range has a run '
             'on the current bot revision that reached its end level (the newest run of a segment is used; '
             'tools/day_one/lane_assembly.py).' % (la.START_LEVEL, la.TOP_LEVEL), '',
             '| Lane | Segments | Bot revision | Verdict |', '|---|---|---:|---|']
    for lane, e in assembly.items():
        segs = ', '.join('%s%s' % (la.span(x['from'], x['to']), '' if x['status'] in ('used', 'counts') else ' (%s)' % x['status'])
                         for x in e['segments'] if x['status'] != 'superseded')
        lines.append('| %s | %s | %s | %s |' % (lane, segs, e['revision'] if e['revision'] is not None else '-', e['verdict']))
    return lines + ['']


def render(matrix, game_info, assembly=None):
    lines = ['# Coverage matrix: the 1 to 15 quest path', '']
    lines += [
        'This page is detailed, informational evidence. It is not the release bar. The bar for 1.0 is that every class of both '
        'factions can level from the start level to level 15, shown by evidence of every level transition, together with a '
        'confirming run per lane; see the [testing status](testing-status.md). This page lists every quest on the 1 to 15 path and '
        'shows, for each class and faction, whether a test run has completed it. Quests that are stuck and that no run has '
        'completed are counted as the bug budget below. The page is rebuilt from the published run reports by '
        '`tools/day_one/coverage_matrix.py`, so it shows what the runs have found and nothing else.',
        '',
        '## How to read this page', '',
        '**The path.** A quest is on the path of a class and faction when its level is 1 to 15, a character of that class and '
        'faction can accept it at level 15 or below (the same checks the server makes: faction, class, minimum level, the '
        'quests it needs first and its prerequisites), and a player can get it from a creature that exists in the game, a '
        'communicator call, an item or the task list. Contracts, repeatable quests, quests that need a tradeskill and developer test rows '
        f'are not on the path. This gives {game_info["exile"]} quests for Exile and {game_info["dominion"]} for Dominion '
        f'({game_info["both"]} are for both). {game_info["unobtainable"]} further quests of level 1 to 15 that a character '
        'could otherwise take have no source in the game data (no creature that exists, call or item gives them); the '
        '[objective lint](../design/objective-lint.md) lists them.',
        '',
        '**The cells.** Each row is a quest and each column a class.',
        '',
        '| Cell | Status | Meaning |', '|---|---|---|',
        '| `C` and a number | COMPLETED | A run completed the quest as that class and faction. The number is the latest run '
        'that did, in the table of runs below. |',
        '| `S` and a number | ATTEMPTED-STUCK | A run reported a blocker on the quest (an objective that would not count, a '
        'turn-in that was refused and so on) and no run has completed it. The number is the latest run that was blocked. |',
        '| `-` | NOT-REACHED | No run has completed it and none has reported a blocker. Either no run has got there yet or the run '
        'ended first. |',
        '| `alt` | NOT-NEEDED | The server lets a character take only one quest of an exclusive pair, and the other quest of the pair '
        'is completed. This cell does not count in the totals. |',
        '| (empty) | | The quest is not on the path of that faction. |',
        '',
        f'As a check on the derivation, {game_info["completed_in_runs"] - game_info["completed_off_path"]} of the '
        f'{game_info["completed_in_runs"]} quests the runs completed (counted once per class and faction) are on the path of '
        'their class and faction.',
        '',
        '**The gear.** A run is made with one of two gear modes, shown in the table of runs. A cell completed by a run with '
        '`levelling` gear (the character plays with the gear the game gives it) means the quest is doable at its level. A cell '
        'completed by a run with `overkill` gear (the character cannot be stopped by the creatures, and nothing the quest asks '
        'of the player is skipped) means only that the mechanic works; it says nothing about the level. Runs that predate the '
        'mode are `levelling`. The totals count both alike; the levelling pages count only `levelling` runs.',
        '',
        '**The evidence.** Only strict-mode runs count: a new character played from its starting zone through the real '
        'protocol. A completed quest is one the server reported as completed. Reports of single-quest drills are not read yet. The runs behind a cell are listed in the last table before the quests, with their commit, bot '
        'revision and date.',
        '',
    ]
    lines += ['## Totals', '',
              'The share is how much of the path the test runs have completed so far. It is not a measure of how much of the game works: '
              'a cell stays empty until a run reaches that quest, a stuck cell stays marked until a later run completes it (including after the problem '
              'was fixed), and runs of earlier versions of the test player count. New runs and single-quest drills move the numbers.', '']
    lines += ['| | Completed | Stuck | Not reached | Cells | Completed share |', '|---|---:|---:|---:|---:|---:|']

    def total_row(label, lanes):
        t = tally(matrix, lanes)
        return f'| {label} | {t[COMPLETED]} | {t[STUCK]} | {t[NOT_REACHED]} | {t["total"]} | {share(t[COMPLETED], t["total"])} |'

    lines.append(total_row('**All**', set(qp.LANES)))
    for faction in qp.FACTIONS:
        lines.append(total_row(f'**{faction}**', {l for l in qp.LANES if l[1] == faction}))
    for cls in qp.CLASSES:
        lines.append(total_row(class_title(cls), {l for l in qp.LANES if l[0] == cls}))
    lines += ['', 'By class and faction:', '',
              '| Faction | Class | Completed | Stuck | Not reached | Cells | Completed share |', '|---|---|---:|---:|---:|---:|---:|']
    for lane in sorted(qp.LANES, key=lambda l: (qp.FACTIONS.index(l[1]), qp.CLASSES.index(l[0]))):
        t = tally(matrix, {lane})
        lines.append(f'| {lane[1]} | {class_title(lane[0])} | {t[COMPLETED]} | {t[STUCK]} | {t[NOT_REACHED]} | {t["total"]} | '
                     f'{share(t[COMPLETED], t["total"])} |')
    lines.append('')

    budget = bug_budget(matrix)
    lines += ['## Known broken quests (bug budget)', '',
              'The quests of the path that are ATTEMPTED-STUCK for a class and faction and that no run has completed, counted per '
              'faction. A quest that a run of another class of the same faction has completed is not counted. The number is '
              'information about the state of the quest content; it is not a condition of the release bar.', '',
              '| Faction | Known broken quests |', '|---|---:|']
    for faction in qp.FACTIONS:
        lines.append(f'| {faction} | {len(budget[faction])} |')
    lines.append('')
    for faction in qp.FACTIONS:
        lines += [f'### {faction}', '']
        if not budget[faction]:
            lines += ['No quest.', '']
            continue
        lines += ['| Quest | Level | Zone | Title | Classes stuck | Blockers |', '|---:|---:|---|---|---|---|']
        for b in budget[faction]:
            lines.append(f'| {b["id"]} | {b["level"]} | {md_text(b["zone"]) or "-"} | {md_text(b["title"])} | '
                         f'{", ".join(class_title(c) for c in b["classes"])} | {", ".join(b["kinds"])} |')
        lines.append('')

    lines += ['## Runs behind the cells', '',
              'Only runs that completed a quest of the path, or were blocked on one, are listed. A run that is not published '
              'yet is marked; its report will be published with the next round.', '',
              '| Run | Date | Commit | Bot revision | Class | Faction | Gear | Result | Report |', '|---:|---|---|---:|---|---|---|---|---|']
    for run in matrix['runs']:
        report = (f'[report](test-reports/{run["id"]}.md)' if run['published'] else 'not yet published')
        lines.append(f'| {matrix["numbers"][run["id"]]} | {run["date"]} | `{run["commit"] or "-"}` | '
                     f'{run["bot_revision"] if run["bot_revision"] is not None else "-"} | {class_title(run["class"] or "-")} | '
                     f'{run["faction"]} | {run.get("gear", "levelling")} | {run["result"]} | {report} |')
    lines.append('')

    kinds = {}
    for (qid, lane), (status, run, ks) in matrix['cells'].items():
        if status == STUCK:
            for k in ks:
                kinds.setdefault(k, set()).add(qid)
    if kinds:
        lines += ['## What blocked the quests', '',
                  'The blockers behind the `S` cells, by kind: the number of quests on which a run saw one.', '',
                  '| Blocker | Quests |', '|---|---:|']
        for k, qs in sorted(kinds.items(), key=lambda kv: (-len(kv[1]), kv[0])):
            lines.append(f'| {k} | {len(qs)} |')
        lines.append('')

    for faction in qp.FACTIONS:
        lanes = [(cls, faction) for cls in qp.CLASSES]
        rows = [r for r in matrix['rows'] if any((r['id'], l) in matrix['cells'] for l in lanes)]
        lines += [f'## {faction}', '', f'{len(rows)} quests. Ordered by level, then quest id.', '',
                  '| Quest | Level | Zone | Title | ' + ' | '.join(class_title(c) for c in qp.CLASSES) + ' |',
                  '|---:|---:|---|---|' + '|'.join(':---:' for _ in qp.CLASSES) + '|']
        for r in rows:
            lines.append(f'| {r["id"]} | {r["level"]} | {md_text(r["zone"]) or "-"} | {md_text(r["title"])} | ' +
                         ' | '.join(cell_text(matrix, r['id'], (cls, faction)) for cls in qp.CLASSES) + ' |')
        lines.append('')
    lines += assembly_lines(assembly)
    return '\n'.join(lines)


def to_json(matrix, game_info, assembly=None):
    head = {
        'schema': SCHEMA, 'max_level': qp.MAX_LEVEL, 'path': game_info,
        'totals': {'all': tally(matrix, set(qp.LANES)),
                   'factions': {f: tally(matrix, {l for l in qp.LANES if l[1] == f}) for f in qp.FACTIONS},
                   'classes': {c: tally(matrix, {l for l in qp.LANES if l[0] == c}) for c in qp.CLASSES},
                   'lanes': {lane_key(l): tally(matrix, {l}) for l in qp.LANES}},
        'runs': [{'number': matrix['numbers'][r['id']], 'id': r['id'], 'date': r['date'], 'commit': r['commit'],
                  'bot_revision': r['bot_revision'], 'class': r['class'], 'faction': r['faction'], 'result': r['result'],
                  'published': r['published'], 'gear': r.get('gear', 'levelling')} for r in matrix['runs']],
    }
    if assembly:
        head['assembled'] = {lane: {'verdict': e['verdict'], 'revision': e['revision'], 'used': e['used'], 'gaps': e['gaps']}
                             for lane, e in assembly.items()}
    out = ['{']
    for key, value in head.items():
        out.append(' %s: %s,' % (json.dumps(key), json.dumps(value, sort_keys=False, separators=(',', ':'))))
    out.append(' "quests": [')
    rows = []
    for r in matrix['rows']:
        lanes = {}
        for lane in qp.LANES:
            entry = matrix['cells'].get((r['id'], lane))
            if entry is None:
                continue
            status, run, ks = entry
            cell = {'status': status}
            if run:
                cell['run'] = matrix['numbers'][run['id']]
            if ks:
                cell['blockers'] = ks
            lanes[lane_key(lane)] = cell
        rows.append('  ' + json.dumps({'id': r['id'], 'title': r['title'], 'level': r['level'], 'zone': r['zone'],
                                       'lanes': lanes}, separators=(',', ':')))
    out.append(',\n'.join(rows))
    out.append(' ]')
    out.append('}')
    return '\n'.join(out) + '\n'


# -- the game side --------------------------------------------------------------------------------------------------------


def game_matrix(runs):
    g = qp.game()
    paths = {lane: set(g.path(lane)) for lane in qp.LANES}
    union = sorted(set().union(*paths.values()))
    rows = []
    for qid in union:
        q = g.quests[qid]
        z = g.zones.get(q['worldZoneId']) if q['worldZoneId'] else None
        zone = g.text(z['name_text_id']).strip() if z else ''
        rows.append({'id': qid, 'title': g.title(qid), 'level': q['conLevel'], 'zone': zone})
    rows.sort(key=lambda r: (r['level'], r['id']))
    lanes_of = {qid: [l for l in qp.LANES if qid in paths[l]] for qid in union}
    exclusions = {qid: [e for e in g.exclusions(qid) if e in union] for qid in union}
    exile = {q for l in qp.LANES if l[1] == 'Exile' for q in paths[l]}
    dominion = {q for l in qp.LANES if l[1] == 'Dominion' for q in paths[l]}
    unobtainable = sum(1 for qid, q in g.quests.items()
                       if 1 <= q['conLevel'] <= qp.MAX_LEVEL and g.title(qid) and not g.out_of_bar(q)
                       and g.obtainable(qid) is None and any(g.suits(q, l) for l in qp.LANES))
    matrix = build(rows, lanes_of, exclusions, runs)
    # How well the derived path matches what the runs actually did: completed quests (per class and faction) off the path.
    done = [(lane, qid) for lane, e in matrix['evidence'].items() for qid in e['done']]
    off_path = sum(1 for lane, qid in done if qid not in paths[lane])
    info = {'exile': len(exile), 'dominion': len(dominion), 'both': len(exile & dominion), 'unobtainable': unobtainable,
            'completed_in_runs': len(done), 'completed_off_path': off_path}
    return matrix, info


def generate():
    runs = load_runs()
    matrix, info = game_matrix(runs)
    assembly = assembly_of(runs)
    return render(matrix, info, assembly), to_json(matrix, info, assembly)


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--check', action='store_true', help='fail when the page or the JSON copy is stale')
    ap.add_argument('--ingest', metavar='DIR', help='add the finished lane reports under DIR/*/*/report.json to the run digests')
    args = ap.parse_args()
    if args.ingest:
        fresh = ingest(args.ingest)
        old = {r['id']: r for r in read_ledger()}
        old.update(fresh)
        write_ledger(list(old.values()))
        print('ledger: %d runs (%d from %s)' % (len(old), len(fresh), args.ingest))
    problems = qp.mirror_problems()
    if problems:
        sys.exit('\n'.join(problems))
    page, js = generate()
    if args.check:
        stale = []
        for path, text in ((PAGE, page), (JSON_OUT, js)):
            current = open(path, encoding='utf-8').read() if os.path.exists(path) else None
            if current != text:
                stale.append(os.path.relpath(path, ROOT))
        if stale:
            sys.exit('%s stale: run python3 -I tools/day_one/coverage_matrix.py' % ', '.join(stale))
        print('%s and %s are current' % (os.path.relpath(PAGE, ROOT), os.path.relpath(JSON_OUT, ROOT)))
        return
    for path, text in ((PAGE, page), (JSON_OUT, js)):
        with open(path, 'w', encoding='utf-8') as f:
            f.write(text)
        print('wrote', path)


if __name__ == '__main__':
    main()
