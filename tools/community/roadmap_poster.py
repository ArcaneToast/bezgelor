#!/usr/bin/env python3
"""Write the Roadmap poster as a PNG (2560 x 1440): the 'roadmap at a glance' composition of the Roadmap page.

    python3 -I tools/community/roadmap_poster.py                       # the committed state
    python3 -I tools/community/roadmap_poster.py --out <file.png>      # somewhere else
    python3 -I tools/community/roadmap_poster.py --preview-reached --out <file.png>
                                                                       # the reached look; a preview, not the state

The poster is built from the same state as the page (docs/community/roadmap-state.json, or the state
roadmap.py derives with --preview-reached), so it cannot disagree with the page. It is one self-contained HTML
page: no external fonts, images or scripts, so it renders the same in a headless browser. The PNG is a build
artefact. By default it goes to apps/bezgelor_portal/priv/static/roadmap-poster.png, which the portal serves as
the page's "Download as image" link; that file is git-ignored and not committed.

The browser is the first of chromium, chromium-browser, google-chrome or chrome found on PATH.
"""
import html
import os
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

import roadmap as rm  # noqa: E402

ROOT = rm.ROOT
DEFAULT_OUT = os.path.join(ROOT, 'apps', 'bezgelor_portal', 'priv', 'static', 'roadmap-poster.png')
WIDTH, HEIGHT, SCALE = 1280, 720, 2  # CSS pixels and device scale: 2560 x 1440 pixels

CSS = """
*{box-sizing:border-box}
html,body{margin:0;background:#0a0a1a;color:#d9dce6;font-family:system-ui,-apple-system,"Segoe UI",Roboto,Helvetica,Arial,sans-serif}
.poster{width:%dpx;height:%dpx;padding:26px 34px 18px;position:relative;overflow:hidden;
  background:radial-gradient(60%% 55%% at 88%% 0%%,rgba(0,240,255,.16),transparent 70%%),
             radial-gradient(55%% 50%% at 0%% 100%%,rgba(255,0,170,.12),transparent 70%%),
             linear-gradient(180deg,#0e0e24,#0a0a1a)}
.head{display:flex;justify-content:space-between;align-items:flex-end;gap:20px}
.poster{padding-top:18px!important}
.band{margin:10px 0 8px!important}
.lane{margin-top:8px!important;padding-top:6px!important}
.note{margin-top:4px!important}
.kicker{margin:0;font-size:12px;font-weight:800;letter-spacing:.24em;text-transform:uppercase;color:#00f0ff}
.title{margin:2px 0 0;font-size:34px;font-weight:800;letter-spacing:-.02em;line-height:1.05;color:#fff}
.sub{margin:0;max-width:330px;font-size:13px;line-height:1.45;color:rgba(255,255,255,.66)}
.band{display:flex;gap:10px;margin:14px 0 10px;padding:7px 0;border-top:1px solid rgba(255,255,255,.14);border-bottom:1px solid rgba(255,255,255,.14)}
.band div{flex:var(--w) 1 0;text-align:center;font-size:11px;font-weight:800;letter-spacing:.22em;text-transform:uppercase}
.cols{display:flex;gap:10px;align-items:stretch}
.col{flex:var(--w) 1 0;min-width:0;display:flex;flex-direction:column;border-radius:12px;overflow:hidden;
  border:1px solid color-mix(in srgb,var(--c) 50%%,transparent);background:color-mix(in srgb,var(--c) 9%%,rgba(255,255,255,.03))}
.col.later{opacity:.66}
.colhead{padding:7px 10px 6px;text-align:center;background:color-mix(in srgb,var(--c) 26%%,transparent)}
.stage{font-size:10px;font-weight:800;letter-spacing:.2em;text-transform:uppercase;color:var(--c)}
.ctitle{margin-top:3px;font-size:16px;font-weight:800;color:#fff;line-height:1.2}
.cband{margin-top:2px;font-size:11px;font-weight:700;color:rgba(255,255,255,.66)}
.hero{height:26px;display:grid;place-items:center;color:var(--c)}
.hero svg{width:26px;height:26px}
.rows{list-style:none;margin:0;padding:0 11px;display:grid;gap:4px}
.rows li{display:grid;grid-template-columns:14px 1fr;gap:7px;align-items:start;font-size:10.5px;line-height:1.25;color:#e8eaf2}
.rows .n{color:rgba(255,255,255,.6);font-variant-numeric:tabular-nums}
.ring{width:13px;height:13px;border-radius:50%%;border:2px solid rgba(255,255,255,.4);box-sizing:border-box;margin-top:1px;display:grid;place-items:center}
.ring.v{background:#34d399;border-color:#34d399}
.ring.v svg{width:8px;height:8px;display:block}
.ring.v svg{display:block}
.ring.p{border-color:#00f0ff;background:linear-gradient(90deg,#00f0ff 50%%,transparent 50%%)}
.ring svg{display:none}
.ring.s{border-color:#60a5fa;background:transparent}
.ring.s svg{display:block;width:8px;height:8px}
.rows li small{display:block;font-size:9.5px;color:rgba(255,255,255,.6);margin-top:0}
.legend{display:flex;gap:18px;margin:8px 0 0;font-size:10.5px;color:rgba(255,255,255,.7);align-items:center}
.legend span{display:inline-flex;align-items:center;gap:6px}
.legend .ring{margin:0}
.foot{margin-top:auto;padding:8px 10px 0;border-top:1px solid rgba(255,255,255,.14);font-size:11.5px;font-weight:700;color:#fff}
.foot span{font-weight:400;color:rgba(255,255,255,.62)}
.col .inner{display:flex;flex-direction:column;flex:1;padding-bottom:10px;gap:8px}
.lane{margin-top:12px;padding-top:9px;border-top:1px dashed rgba(255,255,255,.18)}
.lane .label{font-size:10.5px;font-weight:800;letter-spacing:.18em;text-transform:uppercase;color:#b06bff;margin-bottom:6px}
.chips{display:flex;gap:10px}
.chip{flex:1 1 0;border-radius:10px;padding:7px 10px;border:1px solid color-mix(in srgb,var(--c) 45%%,transparent);background:color-mix(in srgb,var(--c) 9%%,transparent)}
.chip .s{font-size:9.5px;font-weight:800;letter-spacing:.16em;text-transform:uppercase;color:var(--c)}
.chip .t{font-size:12.5px;font-weight:800;color:#fff;margin-top:2px}
.chip .m{font-size:10.5px;color:rgba(255,255,255,.64);margin-top:1px}
.note{margin:8px 0 0;font-size:10.5px;color:rgba(255,255,255,.6)}
"""

COLOURS = {'reached': '#34d399', 'done': '#34d399', 'release candidate': '#fbbf24', 'current': '#00f0ff',
           'next': '#ff00aa', 'later': '#8a8fa3', 'parallel': '#b06bff'}
TROPHY = ('<svg viewBox="0 0 48 48" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linejoin="round">'
          '<path d="M14 8h20v12a10 10 0 0 1-20 0V8z"/><path d="M14 12H8a6 6 0 0 0 6 10M34 12h6a6 6 0 0 1-6 10"/>'
          '<path d="M24 30v7M16 40h16M19 37h10"/></svg>')
STAR = ('<svg viewBox="0 0 48 48" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linejoin="round">'
        '<path d="M24 6l5 12 13 1-10 8 4 13-12-8-12 8 4-13-10-8 13-1z"/></svg>')
TICK = '<svg viewBox="0 0 16 16" fill="none" stroke="#04140c" stroke-width="2.8" stroke-linecap="round" stroke-linejoin="round"><path d="M3.2 8.4l3 3 6.4-6.6"/></svg>'
TICK_SIMULATED = TICK.replace('#04140c', '#60a5fa')


def stage_word(m):
    if m['stage'] == 'release':
        return 'Done' if m['status'] == 'reached' else 'Release candidate'
    return {'done': 'Done', 'current': 'Now', 'next': 'Next', 'later': 'Later', 'parallel': 'In parallel'}[m['stage']]


def colour(m):
    return COLOURS.get(m['status'], COLOURS['later'])


def ring(state):
    if state == rm.VALIDATED:
        return '<span class="ring v">%s</span>' % TICK
    if state == rm.SIMULATED:
        return '<span class="ring s">%s</span>' % TICK_SIMULATED
    if state == rm.PROGRESS:
        return '<span class="ring p"></span>'
    return '<span class="ring"></span>'


def counts(m):
    """'N validated, M simulated': the played and the simulated counts, in the words the page uses."""
    return '%d validated, %d simulated' % (m['validated'], m['simulated']) if 'simulated' in m else \
        '%d validated, %d simulated' % (m['progress']['validated'], m['progress']['simulated'])


def column(m, release_id):
    cls = 'col' + (' later' if m['stage'] == 'later' else '')
    rows = ''.join('<li>%s<span>%s<small>%s</small></span></li>' % (
        ring(r['state']), html.escape(r['name']), counts(r)) for r in m['poster'])
    hero = TROPHY if m['id'] == release_id else STAR if m['stage'] == 'current' else ''
    reached = ' · Reached %s' % html.escape(m['reached_on']) if m.get('reached_on') else ''
    weight = '1.5' if m['stage'] == 'current' else '1'
    return ('<div class="%s" style="--w:%s;--c:%s"><div class="inner"><div class="colhead">'
            '<div class="stage">%s</div><div class="ctitle">%s</div><div class="cband">%s</div></div>'
            '<div class="hero">%s</div><ul class="rows">%s</ul>'
            '<div class="foot">%s<span>%s</span></div></div></div>') % (
        cls, weight, colour(m), html.escape(stage_word(m)), html.escape(m['title']), html.escape(m['range']),
        hero, rows, counts(m), reached)


def poster_html(state):
    release_id = state['release']['milestone']
    pve = [m for m in state['milestones'] if m['track'] == 'pve']
    pvp = [m for m in state['milestones'] if m['track'] == 'pvp']
    band = ''.join('<div style="--w:%s;color:%s">%s</div>' % (
        '1.5' if m['stage'] == 'current' else '1', colour(m), html.escape(stage_word(m))) for m in pve)
    chips = ''.join('<div class="chip" style="--c:%s"><div class="s">%s</div><div class="t">%s</div>'
                    '<div class="m">%s</div></div>' % (
                        colour(m), html.escape(stage_word(m)), html.escape(m['title']), counts(m)) for m in pvp)
    legend = ('<div class="legend"><span>%s validated</span><span>%s simulated</span>'
              '<span>%s in progress</span><span>%s untested</span></div>') % (
        ring(rm.VALIDATED), ring(rm.SIMULATED), ring(rm.PROGRESS), ring(rm.UNTESTED))
    preview = ' (preview of the reached state)' if state.get('preview') else ''
    return """<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>Roadmap at a glance</title>
<style>%s</style></head><body><div class="poster">
<div class="head"><div><p class="kicker">Bezgelor</p><h1 class="title">Roadmap at a glance</h1></div>
<p class="sub">Stages, not dates. Each column is a milestone; the checks are derived from the test evidence.%s</p></div>
<div class="band">%s</div>
<div class="cols">%s</div>
<div class="lane"><div class="label">PvP, in parallel</div><div class="chips">%s</div></div>
%s
<p class="note">Content and timing subject to change. Validated means played through by test characters or people;
simulated means proven by headless group tests and encounter simulations.</p>
</div></body></html>""" % (CSS % (WIDTH, HEIGHT), html.escape(preview), band,
                           ''.join(column(m, release_id) for m in pve), chips, legend)


def browser():
    for name in ('chromium', 'chromium-browser', 'google-chrome', 'chrome'):
        path = shutil.which(name)
        if path:
            return path
    raise SystemExit('roadmap_poster: no chromium, chromium-browser, google-chrome or chrome on PATH')


def main(argv):
    out = argv[argv.index('--out') + 1] if '--out' in argv else None
    preview = '--preview-reached' in argv
    if preview and out is None:
        print('roadmap_poster: --preview-reached writes a preview only: give --out <file>', file=sys.stderr)
        return 2
    out = out or DEFAULT_OUT
    try:
        if preview:
            state = rm.build(rm.load_source(), rm.Derive(), preview=True)
        else:
            with open(rm.OUT, encoding='utf8') as f:
                import json
                state = json.load(f)
    except rm.RoadmapError as e:
        print('roadmap_poster: %s' % e, file=sys.stderr)
        return 1
    workdir = tempfile.mkdtemp(prefix='roadmap-poster-')
    page = os.path.join(workdir, 'poster.html')
    with open(page, 'w', encoding='utf8') as f:
        f.write(poster_html(state))
    os.makedirs(os.path.dirname(out), exist_ok=True)
    cmd = [browser(), '--headless', '--no-sandbox', '--disable-gpu', '--hide-scrollbars',
           '--force-device-scale-factor=%d' % SCALE, '--window-size=%d,%d' % (WIDTH, HEIGHT),
           '--virtual-time-budget=2000', '--screenshot=%s' % os.path.abspath(out),
           'file://%s' % page]
    subprocess.run(cmd, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=180)
    shutil.rmtree(workdir, ignore_errors=True)
    print('wrote %s (%s)' % (out, 'preview of the reached state, not the committed state' if preview else
                              'the committed state'))
    return 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
