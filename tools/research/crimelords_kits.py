"""Spell metadata from the client tables and kits built from archived Jabbithole ability lists (Crimelords of Whitevale)."""
import os
import sys

from crimelords_common import *  # noqa: F401,F403
from crimelords_common import ab, ph, nv, N, V, HAZARD, HOSTILE, LEVEL, DAMAGE_SCALE_NORMAL, hazard, row, T, tx, JH, JHP  # noqa: E402,F401
from crimelords_jh import ABIL  # noqa: E402

try:
    import sp as _sp  # noqa: E402
except Exception:
    _sp = None


def spell_meta(sid):
    """What the tables say about a Spell4 row: description, cast / channel / cooldown (ms), range, telegraph shapes, positional AE."""
    if _sp is None:
        return {'desc': '', 'cast': 0, 'chan': 0, 'cd': 0, 'rng': 0, 'tel': [], 'pos': False}
    s = row('Spell4', sid)
    if not s:
        return {'desc': '', 'cast': 0, 'chan': 0, 'cd': 0, 'rng': 0, 'tel': [], 'pos': False}
    b = row('Spell4Base', s['spell4BaseIdBaseSpell'])
    tel = []
    for t in _sp.TEL_BY_SPELL.get(sid, []):
        r = row('TelegraphDamage', t)
        if r:
            tel.append((_sp.SHAPE.get(r['damageShapeEnum'], r['damageShapeEnum']), [round(r['param%02d' % i], 1) for i in range(4)],
                        (round(r['xPositionOffset'], 1), round(r['zPositionOffset'], 1))))
    return {'desc': s['description'] or '', 'cast': s['castTime'], 'chan': s['channelMaxTime'], 'cd': s['spellCoolDown'],
            'rng': s['targetMaxRange'], 'tel': tel, 'pos': bool(b and b['creature2IdPositionalAoe'])}


def is_aa(sid):
    d = spell_meta(sid)['desc'].upper()
    return '[AA]' in d or 'AUTO-ATTACK' in d or 'AUTO ATTACK' in d


def is_skipped(sid):
    d = spell_meta(sid)['desc']
    return any(x in d for x in ('[Unused]', '[PROXY]', 'DEPR', 'Proxy', '(proxy)'))


def ground_target(sid):
    """A spell whose telegraph stands where a player is, not at the caster: a unit has to cast it from the player's place."""
    m = spell_meta(sid)
    if m['pos']:
        return True
    if m['tel']:
        shape, params, offset = m['tel'][0]
        return shape == 'circle' and params[0] <= 4.0 and offset == (0.0, 0.0) and m['rng'] >= 15
    return False


def kit_abilities(slug_n, slug_v=None, drop=(), prefer=None, first=5000, every=16000, step=3500, armor=None, label_extra='', targets=None, everies=None, while_casting=()):
    """(auto_attack ids, [ability]) from the Jabbithole ability lists of the normal and veteran page.

    Auto-attacks (the spell's own [AA] tag) replace the swings; the others rotate with guessed cadences. An ability only the veteran page lists
    is a veteran ability. `drop`: names or ids left out; `prefer`: {name: id} when a name has several rows."""
    n = ABIL.get(slug_n, [])
    v = ABIL.get(slug_v, []) if slug_v else []
    prefer = prefer or {}
    nset = {a[1] for a in n}
    entries = []
    seen = set()
    for name, sid in n + [a for a in v if a[1] not in nset]:
        if sid is None or sid in seen or name in drop or sid in drop or is_skipped(sid) or name == 'Unarmed Attack':
            continue
        if name in prefer and prefer[name] != sid:
            continue
        seen.add(sid)
        entries.append((name, sid, sid not in nset and bool(v)))
    aa = [sid for _, sid, _vo in entries if is_aa(sid)]
    abilities = []
    i = 0
    for name, sid, veteran_only in entries:
        if is_aa(sid):
            continue
        m = spell_meta(sid)
        gt = ground_target(sid)
        busy = (m['cast'] + m['chan']) / 1000.0
        ev = max(every + 2000 * i, int(busy * 1000) + 6000, m['cd'] + 4000)
        target = 'random_player' if (gt or m['rng'] >= 20) else ('self' if (m['tel'] and m['tel'][0][0] in ('circle', 'ring') and m['tel'][0][2] == (0.0, 0.0) and m['rng'] == 0) else 'target')
        target = (targets or {}).get(name, target)
        ev = (everies or {}).get(name, ev)
        a = ab(name, sid, first + step * i, ev, target,
               'derived (Spell4 %d: cast, telegraphs, effects) / reference (the archived page lists it) / guess (first cast, repeat)' % sid,
               'Spell4 %d "%s"; ability lists: ' % (sid, m['desc'][:80]) + JHP % (JH[slug_n][6] if slug_n in JH else '2016', slug_n) + label_extra,
               jitter=1500)
        if gt and not (targets or {}).get(name):
            a['hazard'] = hazard(linger=int(max(busy, 1.5) * 1000) + 800)
            a['target'] = 'random_player'
        if veteran_only:
            a['difficulty'] = 'veteran'
        if name in while_casting:
            a['while_casting'] = True
        if busy > 20:
            print('warning: %s (%d) holds the caster for %.0f s (cast + channel)' % (name, sid, busy), file=sys.stderr)
        abilities.append(a)
        i += 1
    return aa, abilities


def kit(tid, name, ids_, slug_n, slug_v=None, note=None, armor=None, auto=True, stationary=False, leash=45.0, drop=(), prefer=None,
        first=5000, every=16000, extra_abilities=(), on_death=None, on_reset=None, on_spawn=None, hp=None, events=False, role='trash', everies=None):
    """A trash kit: the creature's archived ability list as an encounter block (Script.Encounter, no thresholds)."""
    aa, abilities = kit_abilities(slug_n, slug_v, drop=drop, prefer=prefer, first=first, every=every, everies=everies)
    abilities = abilities + list(extra_abilities)
    enc = {'leash_range': leash, 'auto_attack': (aa if (auto and aa) else bool(auto)), 'events': events, 'abilities': abilities,
           'phases': [ph(1, 100, 'derived', 'one phase: trash has no thresholds')]}
    if armor is not None:
        enc['interrupt_armor'] = armor
    if stationary:
        enc['stationary'] = True
    if on_death:
        enc['on_death'] = on_death
    if on_reset:
        enc['on_reset'] = on_reset
    if on_spawn:
        enc['on_spawn'] = on_spawn
    if hp:
        enc['tuning'] = hp
    jb = JHP % (JH[slug_n][6], slug_n) if slug_n in JH else 'archived Jabbithole page %s' % slug_n
    return {
        'id': tid, 'name': name, 'role': role, 'creature_id': ids_, 'source': 'derived',
        'basis': note or ('Creature2 %s; ability list: %s (reference), spells and telegraphs from the Spell4 rows (derived)' % (ids_, jb)),
        'script': {'label': 'derived (spells) / reference (kit) / guess (cadence)',
                   'basis': 'Casts, telegraphs and cooldowns are the spells\' own; which spells the creature uses is the archived Jabbithole ability list (%s); first casts and repeats are ours' % jb,
                   'encounter': enc},
    }
