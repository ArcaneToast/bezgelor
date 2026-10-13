#!/usr/bin/env python3
"""Polite, resumable harvester for archived retail sources (Wayback Machine).

    python3 -I tools/ground_truth/harvest.py index   [--kinds npcs,items,quests]
    python3 -I tools/ground_truth/harvest.py plan    # which Jabbithole pages our data needs (no network)
    python3 -I tools/ground_truth/harvest.py fetch   [--kinds npcs,quests,items] [--limit N] [--interval 2.0]
    python3 -I tools/ground_truth/harvest.py pages   # Dulfy guides and patch notes listed in tools/ground_truth/pages.json
    python3 -I tools/ground_truth/harvest.py status

Rules: one request at a time, at least --interval seconds apart (plus jitter), a descriptive
User-Agent, the archive's robots.txt and the archived site's own robots.txt respected, back-off on
429/5xx, and every page is cached (outside the repository) so a re-run only fetches what is missing.
Nothing here is committed: build_facts.py extracts the facts.
"""
import argparse
import json
import os
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gt_common as g  # noqa: E402

JH = 'jabbithole.com'
CDX = g.WAYBACK + '/cdx/search/cdx'


def cdx_url(prefix, page):
    return ('%s?url=%s/%s/&matchType=prefix&collapse=timestamp:4&filter=statuscode:200'
            '&fl=timestamp,original,digest&output=json&page=%d' % (CDX, JH, prefix, page))


def cmd_index(a, polite):
    for kind in a.kinds.split(','):
        out = g.cache_path('jabbithole', 'cdx', kind + '.json')
        if os.path.exists(out):
            print('index %s: cached (%s)' % (kind, out))
            continue
        np_url = '%s?url=%s/%s/&matchType=prefix&collapse=timestamp:4&filter=statuscode:200&showNumPages=true' % (CDX, JH, kind)
        status, body, _ = polite.get(np_url)
        pages = int(body.decode().strip() or 1) if status == 200 else 0
        print('index %s: %d CDX pages' % (kind, pages))
        rows = []
        for p in range(pages):
            part = g.cache_path('jabbithole', 'cdx', '%s.page%02d.json' % (kind, p))
            if os.path.exists(part):
                rows += json.load(open(part))
                continue
            status, body, _ = polite.get(cdx_url(kind, p))
            if status != 200:
                print('  page %d: HTTP %s, stopping (re-run to resume)' % (p, status))
                return 1
            r = json.loads(body.decode('utf8'))[1:]
            json.dump(r, open(part, 'w'))
            rows += r
            print('  page %d: %d rows' % (p, len(r)))
        json.dump(rows, open(out, 'w'))
        print('index %s: %d rows' % (kind, len(rows)))
    return 0


def load_index(kind):
    """slug -> {'original':..., 'snapshots': [timestamps ascending]} from the cached CDX listing."""
    path = g.cache_path('jabbithole', 'cdx', kind + '.json')
    if not os.path.exists(path):
        return {}
    idx = {}
    for ts, orig, _digest in json.load(open(path)):
        slug = orig.split('?')[0].rstrip('/').rsplit('/', 1)[-1]
        if '/%s/' % kind not in orig or not slug or slug == kind:
            continue
        e = idx.setdefault(slug, {'original': 'http://www.jabbithole.com/%s/%s' % (kind, slug), 'snapshots': set()})
        e['snapshots'].add(ts)
    for e in idx.values():
        e['snapshots'] = sorted(e['snapshots'])
    return idx


def page_file(kind, slug, ts):
    return g.cache_path('jabbithole', kind, '%s@%s.html' % (slug, ts))


def cached_page(kind, slug):
    """Latest cached snapshot of a page, as (timestamp, path) or None."""
    d = os.path.join(g.CACHE, 'jabbithole', kind)
    if not os.path.isdir(d):
        return None
    best = None
    pre = slug + '@'
    for f in os.listdir(d):
        if f.startswith(pre) and f.endswith('.html'):
            ts = f[len(pre):-5]
            if best is None or ts > best[0]:
                best = (ts, os.path.join(d, f))
    return best


def cmd_plan(a, polite=None):
    import plan_scope
    plan = plan_scope.build()
    p = g.cache_path('jabbithole', 'plan.json')
    json.dump(plan, open(p, 'w'))
    for kind in ('npcs', 'quests', 'items'):
        print('plan %s: %d slugs wanted' % (kind, len(plan.get(kind, []))))
    return 0


def cmd_fetch(a, polite):
    if not polite.site_allowed(JH, '/npcs/'):
        print('The archived jabbithole.com robots.txt disallows /npcs/; stopping.')
        return 1
    plan_path = g.cache_path('jabbithole', 'plan.json')
    if not os.path.exists(plan_path):
        cmd_plan(a)
    plan = json.load(open(plan_path))
    log = open(g.cache_path('jabbithole', 'fetch_log.jsonl'), 'a')
    misses_path = g.cache_path('jabbithole', 'misses.json')
    misses = set(json.load(open(misses_path))) if os.path.exists(misses_path) else set()
    done = 0
    t0 = time.time()
    kinds = a.kinds.split(',')
    idxs = {k: load_index(k) for k in kinds}
    todo = [(k, s) for (k, s) in plan['order'] if k in kinds and s in idxs[k] and not cached_page(k, s)
            and (k + '/' + s) not in misses]
    print('fetch: %d pages to fetch (%s)' % (len(todo), ', '.join('%s %d' % (k, sum(1 for x in todo if x[0] == k)) for k in kinds)))
    for kind, slug in todo:
        if a.limit and done >= a.limit:
            break
        idx = idxs[kind]
        snaps = idx[slug]['snapshots']
        transient = False
        for ts in reversed(snaps):  # newest first; fall back to older ones on failure
            url = g.snap_url(ts, idx[slug]['original'])
            status, body, final = polite.get(url)
            if status == 0:  # network trouble: not a miss, try again on the next run
                transient = True
                break
            if status == 200 and body:
                # the archive may redirect to a nearby capture; record the real timestamp
                real = final.split('/web/')[1].split('id_')[0] if '/web/' in final else ts
                with open(page_file(kind, slug, real), 'wb') as f:
                    f.write(body)
                log.write(json.dumps({'kind': kind, 'slug': slug, 'ts': real, 'bytes': len(body), 'at': int(time.time())}) + '\n')
                log.flush()
                break
        else:
            if not transient:
                misses.add(kind + '/' + slug)
                json.dump(sorted(misses), open(misses_path, 'w'))
        done += 1
        if done % 25 == 0:
            rate = (time.time() - t0) / done
            print('  %d fetched (%.1fs per page, interval %.1fs)' % (done, rate, polite.interval), flush=True)
    print('fetch: %d pages this run' % done)
    return 0


def cmd_pages(a, polite):
    """Dulfy guides and patch notes: a hand-kept list of URLs (tools/ground_truth/pages.json)."""
    spec = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'pages.json')))
    for e in spec['pages']:
        d = os.path.dirname(g.cache_path(e['source'], 'x'))
        if any(f.startswith(e['id'] + '@') for f in os.listdir(d)):
            continue
        # the archive redirects a year-only timestamp to the nearest capture; the final URL names the real one
        status, body, final = polite.get(g.snap_url(e.get('near', '2016'), e['url']))
        if status == 200 and body:
            ts = final.split('/web/')[1].split('id_')[0] if '/web/' in final else e.get('near', '2016')
            with open(g.cache_path(e['source'], '%s@%s.html' % (e['id'], ts)), 'wb') as f:
                f.write(body)
            print('  %s: %s (%d bytes)' % (e['id'], ts, len(body)))
        else:
            print('  %s: HTTP %s' % (e['id'], status))
    return 0


def cmd_status(a, polite=None):
    for kind in ('npcs', 'quests', 'items'):
        d = os.path.join(g.CACHE, 'jabbithole', kind)
        n = len(os.listdir(d)) if os.path.isdir(d) else 0
        print('cached %s: %d' % (kind, n))
    pp = os.path.join(g.CACHE, 'jabbithole', 'plan.json')
    if os.path.exists(pp):
        plan = json.load(open(pp))
        for kind in ('npcs', 'quests', 'items'):
            idx = load_index(kind)
            w = plan.get(kind, [])
            print('plan %s: %d wanted, %d in index' % (kind, len(w), sum(1 for s in w if s in idx)))
    return 0


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('cmd', choices=['index', 'plan', 'fetch', 'pages', 'status'])
    ap.add_argument('--kinds', default='npcs,quests,items')
    ap.add_argument('--limit', type=int, default=0)
    ap.add_argument('--interval', type=float, default=2.0)
    a = ap.parse_args()
    polite = g.Polite(interval=a.interval)
    if a.cmd in ('index', 'fetch', 'pages') and not polite.allowed(g.WAYBACK + '/cdx/search/cdx'):
        print('robots.txt disallows the CDX endpoint for us; stopping.')
        return 1
    return {'index': cmd_index, 'plan': cmd_plan, 'fetch': cmd_fetch, 'pages': cmd_pages, 'status': cmd_status}[a.cmd](a, polite)


if __name__ == '__main__':
    sys.exit(main())
