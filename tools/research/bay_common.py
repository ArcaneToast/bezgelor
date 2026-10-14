"""Shared helpers of the Bay of Betrayal generator (tools/research/bay.py).

The instance document is the research pass of 2026-10-10 (docs/dungeons/bay-of-betrayal.md); the generator patches it. Every value carries a label:
derived (client tables, table and row in the basis), reference (an archived public source, the URL in the basis) or guess (our extrapolation, the
reasoning in the basis).

It reuses the Crimelords of Whitevale helpers (tools/research/crimelords_common.py, crimelords_kits.py) for creature pairing, spell metadata, kits and
encounter blocks; the archived Jabbithole facts of the adventure (bay_jh.py, rebuilt from the page cache by bay_jh_build.py) are added to the same tables.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

import crimelords_jh as _cj  # noqa: E402
import bay_jh as _bj  # noqa: E402

_cj.JH.update(_bj.JH)
_cj.ABIL.update(_bj.ABIL)

import crimelords_common as _cc  # noqa: E402
from crimelords_common import *  # noqa: F401,F403,E402
from crimelords_common import DATA, canonicalise, N, V, nv, ab, ph, ids, vet_of, faction_of, cname, ring, off, lerp, JH, JHP, row, tx, T  # noqa: E402,F401

DOC_PATH = os.path.join(DATA, 'instances', 'bay-of-betrayal.json')
# The adventure has only a veteran queue (MatchingGameMap 86, "Veteran: Bay of Betrayal", level 50) and every creature row is level 50 (derived):
# both difficulties are the same content.
_cc.LEVEL[N] = 50
_cc.LEVEL[V] = 50

# The sources (archived pages; the repository keeps citations and facts only)
DD = 'http://web.archive.org/web/20150419092519/http://www.wildstar-online.com/en/news/2015-04-16-deep-dive-bay-of-betrayal'
QT = 'http://web.archive.org/web/20150523023631/http://queuetimes.com/wildstar-bay-betrayal-walkthrough/'
JHE = 'http://web.archive.org/web/20160411151629/http://www.jabbithole.com/public-events/levian-bay-adventure-673'
JHZ = 'http://web.archive.org/web/20160409025215/http://www.jabbithole.com/zones/bay-of-betrayal-307'
AWA = 'https://web.archive.org/web/20230427105737/https://wildstaronline-archive.fandom.com/wiki/Adventure'

_doc0 = json.load(open(DOC_PATH))
ANCH = {a['world_location_id']: a['position'] for a in _doc0['anchors']}
ANCH_R = {a['world_location_id']: a.get('radius') for a in _doc0['anchors']}
ANCH_YAW = {a['world_location_id']: a.get('yaw') for a in _doc0['anchors']}


def A(wl):
    """The position of a WorldLocation2 anchor (derived)."""
    return list(ANCH[wl])


def centroid(wls):
    ps = [A(w) for w in wls]
    return [round(sum(p[i] for p in ps) / len(ps), 2) for i in range(3)]


def dist(a, b):
    return ((a[0] - b[0]) ** 2 + (a[2] - b[2]) ** 2) ** 0.5


def toward(frm, to, d):
    dx, dz = to[0] - frm[0], to[2] - frm[2]
    n = max((dx * dx + dz * dz) ** 0.5, 0.001)
    return [round(frm[0] + dx / n * d, 2), frm[1], round(frm[2] + dz / n * d, 2)]
