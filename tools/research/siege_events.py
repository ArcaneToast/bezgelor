"""The public events of the Siege of Tempest Refuge as playable data (Level 2): the divisions, the intro, the regroup, the bridge and the debriefing.

A division is a chain of five steps, read from the client's rows: four waves (the Exterminate and TimedWin objectives in id order) and the boss
(the objective of the division's boss). "Survive Waves of Enemies" (the Script objective of count 4) counts the waves. The objectives, counts,
failure times and texts are the client's (PublicEventObjective rows, derived); which creatures serve an objective is read from its text ("Kill
Dominion Rocket Troopers"); the sizes of the waves, the lane each comes down and the order of the steps are designed (guess).

Written into instances/siege-of-tempest-refuge.json (`adventure`, `spawns`) and public_event_dungeons.json.
"""
import json
import re

from siege_common import *  # noqa: F401,F403
from siege_common import A, off, ring, ids, nv, N, V, vet_of, both, DATA, DOC_PATH, ML, GS  # noqa: E402
from siege_kits import KINDS, ATTACK_FACTION  # noqa: E402
import siege_bosses as SB  # noqa: E402

_doc = json.load(open(DOC_PATH))
OBJ = {(o['event_id'], o['objective_id']): o for o in _doc['objectives']}

# side that attacks -> (event of the defenders' adventure, division events, bridge event, debriefing event)
SIDES = {
    'dominion': {'defenders': 'exile', 'main': 173, 'divisions': list(range(57, 67)), 'bridge': 83, 'debrief': 90, 'medals': (5231, 5232, 5233),
                 'waves_objective': 564, 'integrity': 1701, 'fall_back': 1703, 'hold_out': 2204, 'challenge': 5196, 'survive': {57: 1531, 58: 1532, 59: 1533, 60: 1534, 61: 1535, 62: 1536, 63: 1537, 64: 1538, 65: 1539, 66: 1540}},
    'exile': {'defenders': 'dominion', 'main': 174, 'divisions': list(range(67, 77)), 'bridge': 84, 'debrief': 91, 'medals': (5234, 5235, 5236),
              'waves_objective': 565, 'integrity': 1702, 'fall_back': 1704, 'hold_out': 2205, 'challenge': 5197, 'survive': {67: 1541, 68: 1542, 69: 1543, 70: 1544, 71: 1545, 72: 1546, 73: 1547, 74: 1548, 75: 1549, 76: 1550}},
}
POSITION_EVENT, REGROUP_EVENT = 204, 78

# -- the places (derived anchors; their roles are ours) ---------------------------------------------------------------------------------------

GENERATOR = A(16199)
GENERATOR_WL = 16199


def centroid(wls):
    ps = [A(w) for w in wls]
    return [round(sum(p[i] for p in ps) / len(ps), 2) for i in range(3)]


# the three groups of three anchors in the zone "Western Siege" (4122): the attackers' entrances (guess: the client calls the objectives' places
# "North, Mid and South" in the guides only)
ENTRANCES = {'north': centroid([38166, 38167, 38168]), 'mid': centroid([38163, 38164, 38165]), 'south': centroid([38160, 38161, 38162])}
ENTRANCE_WLS = {'north': [38166, 38167, 38168], 'mid': [38163, 38164, 38165], 'south': [38160, 38161, 38162]}
# the five anchors beside the generator: where the troopers stand before they are deployed (guess)
TROOP_WLS = [44031, 44032, 44033, 44034, 44035]
TROOP_SPOTS = [A(w) for w in TROOP_WLS]
# the troopers of the opening stand here (Kit Brinny's place and the formation round it)
START = A(49783)
FLAG_DIST = 32.0


def toward(frm, to, dist):
    dx, dz = to[0] - frm[0], to[2] - frm[2]
    n = (dx * dx + dz * dz) ** 0.5
    return [round(frm[0] + dx / n * dist, 2), frm[1], round(frm[2] + dz / n * dist, 2)]


FLAGS = {lane: toward(GENERATOR, pos, FLAG_DIST) for lane, pos in ENTRANCES.items()}
LANES = ['north', 'mid', 'south']
# the fallback across the bridge: the bridge volume (15788), the second generator (QuestDirectionEntry 3691 at WorldLocation2 48744, r 8, in Skywatch: the guides'
# "first generator" implies a second), the five troop spots at Skywatch (44036-44040) and the two groups of three anchors in "Eastern Siege" (4127) as entrances
BRIDGE = A(15788)
GENERATOR2_WL = 48744
GENERATOR2 = A(48744)
SKYWATCH_SPOTS = [A(w) for w in (44036, 44037, 44038, 44039, 44040)]
_e_a, _e_b = centroid([38233, 38234, 38235]), centroid([38236, 38237, 38238])
ENTRANCES2 = {'north': _e_a, 'south': _e_b, 'mid': [round((_e_a[i] + _e_b[i]) / 2, 2) for i in range(3)]}
FLAGS2 = {lane: toward(GENERATOR2, pos, FLAG_DIST) for lane, pos in ENTRANCES2.items()}
THEATRES = [
    {'name': 'tempest_refuge', 'generator': GENERATOR, 'generator_wl': GENERATOR_WL, 'entrances': ENTRANCES, 'flags': FLAGS, 'troop_spots': TROOP_SPOTS},
    {'name': 'skywatch', 'generator': GENERATOR2, 'generator_wl': GENERATOR2_WL, 'entrances': ENTRANCES2, 'flags': FLAGS2, 'troop_spots': SKYWATCH_SPOTS},
]

# -- the kinds of wave --------------------------------------------------------------------------------------------------------------------

TEXT_KIND = [(r'Rocket Troopers', 'rocket'), (r'Riflemen', 'rifle'), (r'Saboteurs', 'saboteur'), (r'Snipers', 'sniper'), (r'Specialists', 'specialist'),
             (r'Shocktroopers', 'shock'), (r'Assault Tank', 'assault'), (r'Hellfire Tank', 'hellfire'), (r'Bunker Buster', 'buster')]
# how many of the credited kind a wave brings, and the escort that does not count (guess)
SIZES = {'rocket': 6, 'rifle': 6, 'saboteur': 4, 'sniper': 4, 'specialist': 6, 'shock': 6, 'assault': 1, 'hellfire': 1, 'buster': 1}
ESCORT = {'assault': ('enforcer', 2), 'hellfire': ('rifle', 2), 'buster': ('guardian', 2)}
# the credited creatures of a wave beyond its kind: the Bunker Buster's Guardians are part of "Destroy the Bunker Buster and its Bomb Guardians"
CREDIT_EXTRA = {'buster': ['guardian']}


def kind_of(text):
    for rx, k in TEXT_KIND:
        if re.search(rx, text):
            return k
    return None


def ids_of(side, kind):
    """The creature (normal and veteran rows) of a kind for the attackers of `side`."""
    return both([KINDS[side][kind]])


def lane_pattern(eid, step, kind):
    """The lanes a wave's units come down (deterministic from the event and the step: guess)."""
    start = (eid + step) % 3
    n = SIZES[kind]
    if kind in ('assault', 'hellfire'):
        return [LANES[(start + 1) % 3]] * 1                    # one tank, down any lane
    if kind == 'buster':
        return [LANES[0 if start != 0 else 2]]                 # the long ways round: the north or the south, never the middle (guess)
    return [LANES[(start + i) % 3] for i in range(n)]


def objective_chain(eid):
    """(waves, boss, extras) of a division: its objective rows in id order. The waves have ids below 155, the boss 155 to 178, the extra waves 4468 and up."""
    rows = sorted([o for (e, i), o in OBJ.items() if e == eid], key=lambda o: o['objective_id'])
    waves, boss, extras = [], None, []
    for o in rows:
        i = o['objective_id']
        if o['type'] == 5:
            continue
        if i >= 4000:
            extras.append(o)
        elif 155 <= i <= 178:
            boss = o
        else:
            waves.append(o)
    return waves, boss, extras


# the boss rows by attacking side and objective: (creature ids of the boss or of its four lieutenants)
def boss_creatures(side, objective):
    out = []
    for key, name, c_ex, c_do, pg_ex, pg_do, o_ex, o_do in SB.PAIRS:
        if objective == (o_ex if side == 'exile' else o_do):
            out.append(c_ex if side == 'exile' else c_do)
    if objective == SB.ATEAM_OBJECTIVE[side]:
        out = [(m[2] if side == 'exile' else m[3]) for m in SB.ATEAM]
    return out


def U(stage, cid, n, at, r=5.0, role='attacker', note=None):
    """A unit group: `n` creatures of `cid` on a circle of `r` around `at`, arriving with step `stage` of the chain."""
    return {'stage': stage, 'cid': cid, 'n': n, 'at': list(at), 'r': r, 'role': role, 'note': note}


def division(eid, side, t=0):
    """A division event at theatre `t` (0 Tempest Refuge, 1 Skywatch): its chain of objectives, the units of each step, what credits each objective, the waves for the map script."""
    ENTR = THEATRES[t]['entrances']
    waves, boss, extras = objective_chain(eid)
    units, credit, counts, chain, steps = [], {}, {}, [], []
    step = 0
    for w in waves:
        oid, text = w['objective_id'], w['text']
        if w['type'] == 13:
            chain.append([oid])
            steps.append({'objective': oid, 'kind': 'artillery' if 'Artillery' in text else 'mines', 'stage': step, 'limit_ms': w.get('fail_ms')})
            step += 1
            continue
        k = kind_of(text)
        pat = lane_pattern(eid, step, k)
        by_lane = {}
        for lane in pat:
            by_lane[lane] = by_lane.get(lane, 0) + 1
        for lane, n in by_lane.items():
            units.append(U(step, KINDS[side][k], n, ENTR[lane], 6.0, 'attacker', '%s: %d %s down the %s lane' % (text, n, k, lane)))
        total, cred = SIZES[k], ids_of(side, k)
        if k in ESCORT:
            ek, en = ESCORT[k]
            lane = pat[0]
            units.append(U(step, KINDS[side][ek], en, off(ENTR[lane], 6.0, 4.0), 5.0, 'attacker', 'The escort of the %s%s' % (k, ' (credited: "and its Bomb Guardians")' if k in CREDIT_EXTRA else ' (not credited)')))
            if k in CREDIT_EXTRA:
                total += en
                cred = cred + ids_of(side, ek)
        chain.append([oid])
        counts[oid] = total
        credit[oid] = {'kill': cred}
        steps.append({'objective': oid, 'kind': k, 'stage': step, 'lanes': sorted(set(pat))})
        step += 1
    # the extra waves added after the first release (objectives 4468-4471) come with the first wave
    for x in extras:
        k, oid = kind_of(x['text']), x['objective_id']
        lane = LANES[(eid + 2) % 3]
        units.append(U(0, KINDS[side][k], SIZES[k], ENTR[lane], 7.0, 'attacker', '%s: an extra wave (objective %d, added after launch)' % (x['text'], oid)))
        chain[0].append(oid)
        counts[oid] = SIZES[k]
        credit[oid] = {'kill': ids_of(side, k)}
        steps[0].setdefault('extra', []).append({'objective': oid, 'kind': k})
    # the boss comes down the middle lane ([ML], [GS]); the four of the A-team around it
    boss_oid = boss['objective_id']
    cids = boss_creatures(side, boss_oid)
    chain.append([boss_oid])
    for j, cid in enumerate(cids):
        pos = ENTR['mid'] if len(cids) == 1 else ring(ENTR['mid'], 5.0, len(cids), 45)[j]
        units.append(U(step, cid, 1, pos, 0.0, 'boss', 'The boss of the division (objective %d)' % boss_oid))
    counts[boss_oid] = len(cids)
    credit[boss_oid] = {'kill': both(cids)}
    steps.append({'objective': boss_oid, 'kind': 'boss', 'stage': step, 'lanes': ['mid']})
    return {'chain': chain, 'units': units, 'credit': credit, 'counts': counts, 'steps': steps, 'boss_objective': boss_oid, 'boss_stage': step, 'text': boss['text']}
