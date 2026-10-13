"""Shared helpers of the Malgrave Trail generator (tools/research/malgrave.py).

The instance document is the research pass of 2026-10-10 (docs/dungeons/malgrave-trail.md); the generator patches it. Every value carries a
label: derived (client tables, table and row in the basis), reference (an archived public source, the URL in the basis) or guess (our
extrapolation, the reasoning in the basis).

It reuses the Crimelords of Whitevale helpers (tools/research/crimelords_common.py, crimelords_kits.py) for creature pairing, spell
metadata, kits and encounter blocks; the Malgrave Trail's archived Jabbithole facts (malgrave_jh.py) are added to the same tables.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

import crimelords_jh as _cj  # noqa: E402
import malgrave_jh as _mj  # noqa: E402

_cj.JH.update(_mj.JH)
_cj.ABIL.update(_mj.ABIL)

import crimelords_common as _cc  # noqa: E402
from crimelords_common import *  # noqa: F401,F403,E402
from crimelords_common import DATA, canonicalise, N, V, nv, ab, ph, ids, vet_of, faction_of, cname, ring, off, lerp, JH, JHP  # noqa: E402,F401

DOC_PATH = os.path.join(DATA, 'instances', 'malgrave-trail.json')
# The adventure is for level 45 (normal) and 50 (veteran): MatchingGameMap 9 and 50 (derived)
_cc.LEVEL[N] = 45
_cc.LEVEL[V] = 50

WOA = 'https://wildstaronline-archive.fandom.com/wiki/Malgrave_Trail'
WF = 'https://wildstar.fandom.com/wiki/The_Malgrave_Trail'
RL = 'https://wildstar.fandom.com/wiki/Patch_09/29/2015'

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
        if v:
            out.append(v)
    return out
