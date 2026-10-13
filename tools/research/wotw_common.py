"""Shared helpers of the War of the Wilds generator (tools/research/wotw.py).

The instance document is the research pass of 2026-10-10 (docs/dungeons/war-of-the-wilds.md); the generator patches it. Every value carries a label:
derived (client tables, table and row in the basis), reference (an archived public source, the URL in the basis) or guess (our extrapolation, the
reasoning in the basis).

It reuses the Crimelords of Whitevale helpers (tools/research/crimelords_common.py, crimelords_kits.py) for creature pairing, spell metadata, kits and
encounter blocks; the archived Jabbithole facts of the adventure (wotw_jh.py, rebuilt from the page cache by wotw_jh_build.py) are added to the same tables.
"""
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

import crimelords_jh as _cj  # noqa: E402
import wotw_jh as _wj  # noqa: E402

_cj.JH.update(_wj.JH)
_cj.ABIL.update(_wj.ABIL)

import crimelords_common as _cc  # noqa: E402
from crimelords_common import *  # noqa: F401,F403,E402
from crimelords_common import DATA, canonicalise, N, V, nv, ab, ph, ids, vet_of, faction_of, cname, ring, off, lerp, JH, JHP, row, tx, T  # noqa: E402,F401

DOC_PATH = os.path.join(DATA, 'instances', 'war-of-the-wilds.json')
# MatchingGameMap 55 (25-50, normal) and 56 (50, veteran) (derived)
_cc.LEVEL[N] = 25
_cc.LEVEL[V] = 50

AW = 'https://web.archive.org/web/20230428191319/https://wildstaronline-archive.fandom.com/wiki/War_of_the_Wilds'
TTH = 'https://web.archive.org/web/20250816051647/http://www.tentonhammer.com/guides/wildstar-adventures-war-of-the-wilds-guide'
OC = 'https://web.archive.org/web/20230430113511/https://www.ownedcore.com/forums/mmo/wildstar/wildstar-guides/480220-guide-veteran-war-of-wilds.html'
JHE = 'https://web.archive.org/web/20250719204507/https://www.jabbithole.com/public-events/war-of-the-wilds-158'
UI = 'the client\'s own addon UI/AdventureNorthernWilds (AdventureNorthernWilds.lua)'
PATCH = 'official patch notes of 2014-06-17 as quoted in ' + OC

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


def dist(a, b):
    return ((a[0] - b[0]) ** 2 + (a[2] - b[2]) ** 2) ** 0.5
