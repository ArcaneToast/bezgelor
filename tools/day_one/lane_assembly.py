#!/usr/bin/env python3
"""Assemble a lane's win from segment runs.

    python3 -I tools/day_one/lane_assembly.py FILE...      # collect --json output, or published segment reports

A levelling round can run a lane as segments (tools/levelling/README.md): a fresh character per piece, each
piece levelling from one level to another. A lane counts as proven from the start level to the top level when,
for each contiguous piece that together cover that range, there is a run on the CURRENT bot revision that reached
the piece's end level. A piece rerun in a later round replaces the earlier run of the same (lane, from, to): the
newest run that reached its end level is the one used. A run on an older bot revision does not count, and neither
does a run that stopped short. Overlapping segments are fine: the pieces are chained from the start level, each
step taking the segment that begins at or below the level covered so far and reaches furthest.

The current bot revision is the highest one among the records given (or `current=`). A record without a bot
revision counts only when no record has one.

A record is a dict: lane ('exile-spellslinger'), from, to, reached (bool), bot_revision, when (a sortable string,
the date and round), source (a name for messages). `from_collect`, `from_report` and `from_digest` build records.
This module reads no files of its own except through `from_collect`'s report path; the same records give the same
answer.
"""
import json
import os
import sys

START_LEVEL = 3
TOP_LEVEL = 15
ROOT = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))


def lane_name(cls, faction):
    return '%s-%s' % ((faction or '').lower(), (cls or '').lower())


def record(lane, frm, to, reached, bot_revision=None, when='', source=''):
    return {'lane': lane, 'from': int(frm), 'to': int(to), 'reached': bool(reached),
            'bot_revision': bot_revision if isinstance(bot_revision, int) and not isinstance(bot_revision, bool) else None,
            'when': when or '', 'source': source}


def from_collect(rec, root=ROOT):
    """A record from one `round.sh collect --json` entry (None for a full lane). The bot revision is read from the
    entry's report.json."""
    seg = rec.get('segment')
    if not seg:
        return None
    revision, finished = None, ''
    if rec.get('report'):
        try:
            with open(os.path.join(root, rec['report']), encoding='utf-8') as f:
                rep = json.load(f)
            revision = (rep.get('config') or {}).get('bot_revision')
            finished = (rep.get('finished_at') or '')[:10]
        except (OSError, ValueError):
            pass
    return record(rec['lane'], seg['from'], seg['to'], rec.get('reached'), revision,
                  '%s|%s' % (finished, rec.get('round') or ''), rec.get('key') or rec['lane'])


def from_report(report, name=''):
    """A record from a published day-one report that carries a `segment` (None for a full run)."""
    seg = report.get('segment')
    if not seg:
        return None
    level = report.get('final_level')
    return record(lane_name(report.get('class'), report.get('faction')), seg['from'], seg['to'],
                  isinstance(level, int) and level >= seg['to'], (report.get('config') or {}).get('bot_revision'),
                  '%s|%s' % (report.get('date') or '', name), name)


def from_digest(d):
    """A record from a coverage run digest that carries a `segment` (None otherwise)."""
    seg = d.get('segment')
    if not seg:
        return None
    levels = d.get('levels') or []
    return record(lane_name(d.get('class'), d.get('faction')), seg['from'], seg['to'],
                  bool(levels) and max(levels) >= seg['to'], d.get('bot_revision'),
                  '%s|%s' % (d.get('date') or '', d.get('id') or ''), d.get('id') or '')


def span(frm, to):
    return '%d-%d' % (frm, to)


def assemble(records, current=None, start=START_LEVEL, top=TOP_LEVEL):
    """{lane: result} for the lanes that have segment records. A result:
    segments  every record found, as {'from','to','reached','bot_revision','source','status'}; status is
              'used', 'counts' (counts, not needed for the chain), 'older bot', 'not reached' or 'superseded'
    used      the (from, to) pairs of the chain, in order
    range     (start, end) covered contiguously from `start`, or None
    gaps      [(from, to)] not covered
    revision  the current bot revision
    assembled True when the chain covers start to top
    verdict   'assembled 3->15 from 4 segments' or 'missing 9-12'"""
    records = [r for r in records if r]
    if current is None:
        revs = [r['bot_revision'] for r in records if r['bot_revision'] is not None]
        current = max(revs) if revs else None
    out = {}
    for lane in sorted({r['lane'] for r in records}):
        mine = [r for r in records if r['lane'] == lane]
        newest = {}
        for r in mine:
            if r['reached'] and r['bot_revision'] == current:
                key = (r['from'], r['to'])
                if key not in newest or (r['when'], r['source']) > (newest[key]['when'], newest[key]['source']):
                    newest[key] = r
        cand = list(newest.values())
        used, gaps, cur = [], [], start
        while cur < top:
            opts = [c for c in cand if c['from'] <= cur < c['to']]
            if opts:
                best = max(opts, key=lambda c: (c['to'], c['when'], c['source']))
                used.append(best)
                cur = best['to']
                continue
            later = [c['from'] for c in cand if c['from'] > cur]
            nxt = min(later) if later else top
            gaps.append((cur, min(nxt, top)))
            cur = min(nxt, top)
        assembled = not gaps
        first_gap = gaps[0][0] if gaps else None
        end = first_gap if gaps else (used[-1]['to'] if used else start)
        covered = (start, end) if end > start else None
        used_ids = {id(c) for c in used}
        segs = []
        for r in sorted(mine, key=lambda r: (r['from'], r['to'], r['when'], r['source'])):
            if r['reached'] and r['bot_revision'] == current:
                status = 'used' if id(r) in used_ids else ('counts' if newest[(r['from'], r['to'])] is r else 'superseded')
            elif r['reached']:
                status = 'older bot'
            else:
                status = 'not reached'
            segs.append({'from': r['from'], 'to': r['to'], 'reached': r['reached'], 'bot_revision': r['bot_revision'],
                         'source': r['source'], 'when': r['when'], 'status': status})
        if assembled:
            verdict = 'assembled %d->%d from %d segment%s' % (start, top, len(used), '' if len(used) == 1 else 's')
        else:
            verdict = 'missing ' + ', '.join(span(a, b) for a, b in gaps)
        out[lane] = {'lane': lane, 'segments': segs, 'used': [(c['from'], c['to']) for c in used], 'range': covered,
                     'gaps': gaps, 'revision': current, 'assembled': assembled, 'verdict': verdict}
    return out


def load_records(paths, root=ROOT):
    """Records from files: collect --json output (a list), a published report (a dict with `segment`)."""
    out = []
    for path in paths:
        with open(path, encoding='utf-8') as f:
            data = json.load(f)
        if isinstance(data, list):
            out.extend(r for r in (from_collect(e, root) for e in data) if r)
        else:
            r = from_report(data, os.path.splitext(os.path.basename(path))[0])
            if r:
                out.append(r)
    return out


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 2
    for lane, res in assemble(load_records(argv[1:])).items():
        print('%s: %s (bot revision %s)' % (lane, res['verdict'], res['revision']))
        for s in res['segments']:
            print('  %-6s bot %-4s %s' % (span(s['from'], s['to']), s['bot_revision'], s['status']))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
