"""Shared helpers of the Siege of Tempest Refuge generator (tools/research/siege.py).

The instance document is the research pass of 2026-10-10 (docs/dungeons/siege-of-tempest-refuge.md); the generator patches it. Every value carries a
label: derived (client tables, table and row in the basis), reference (an archived public source, the URL in the basis) or guess (our
extrapolation, the reasoning in the basis).

It reuses the Crimelords of Whitevale helpers (tools/research/crimelords_common.py, crimelords_kits.py) for creature pairing, spell
metadata, kits and encounter blocks; the archived Jabbithole facts of the adventure (siege_jh.py, rebuilt from the page cache by
siege_jh_build.py) are added to the same tables.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

import crimelords_jh as _cj  # noqa: E402
import siege_jh as _sj  # noqa: E402

_cj.JH.update(_sj.JH)
_cj.ABIL.update(_sj.ABIL)

import crimelords_common as _cc  # noqa: E402
from crimelords_common import *  # noqa: F401,F403,E402
from crimelords_common import DATA, canonicalise, N, V, nv, ab, ph, ids, vet_of, faction_of, cname, ring, off, lerp, JH, JHP  # noqa: E402,F401

DOC_PATH = os.path.join(DATA, 'instances', 'siege-of-tempest-refuge.json')
# MatchingGameMap 52 (30-50, normal) and 53 (50, veteran) (derived)
_cc.LEVEL[N] = 30
_cc.LEVEL[V] = 50

ML = 'https://web.archive.org/web/20260516233708/http://wildstar.mmorpg-life.com/guides/siege-tempest-refuge-adventure-guide/'
GS = 'https://web.archive.org/web/20260316093358/https://www.gameskinny.com/tips/wildstar-adventure-guide-siege-of-the-tempest-refuge/'
JHZ = 'https://web.archive.org/web/20140607152509/http://www.jabbithole.com:80/zones/the-siege-of-tempest-refuge-23'

_doc0 = json.load(open(DOC_PATH))
ANCH = {a['world_location_id']: a['position'] for a in _doc0['anchors']}
ANCH_R = {a['world_location_id']: a.get('radius') for a in _doc0['anchors']}


def A(wl):
    """The position of a WorldLocation2 anchor (derived)."""
    return list(ANCH[wl])


def both(cs):
    """Normal creature ids and their veteran rows."""
    out = []
    for c in cs:
        out.append(c)
        v = vet_of(c)
        if v and v not in out:
            out.append(v)
    return out
