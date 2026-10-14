"""Generate markdown ability tables from Spell4 description groups.

usage: gen_spells.py <slug> <group label>=<regex> [...]
Reads the spell id list from dump/<slug>.pkl, writes dump/<slug>.tables.md
"""
import os, sys, re, pickle, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ws import *

slug = sys.argv[1]
groups = [a.split('=', 1) for a in sys.argv[2:]]
data = pickle.load(open(f"{S}/dump/{slug}.pkl", 'rb'))
eff, tel = pickle.load(open(S + "/idx.pkl", 'rb'))
s4 = tbl('Spell4'); sb = tbl('Spell4Base'); td = tbl('TelegraphDamage'); pre = tbl('Prerequisite'); c2 = tbl('Creature2')
CC = 'Stun Sleep Root Disarm Silence Polymorph Fear Hold Knockdown Vulnerability VulnerabilityWithAct Disorient Disable Taunt DeTaunt Blind Knockback Pushback Pull PositionSwitch Tether Snare Interrupt Daze Subdue Grounded DisableCinematic AbilityRestriction'.split()
PROP = {35: 'AssaultRating', 36: 'SupportRating', 44: 'InterruptArmor', 100: 'MoveSpeed', 141: 'DmgDealtPhys', 142: 'DmgDealtTech', 143: 'DmgDealtMagic', 159: 'DmgTakenPhys', 160: 'DmgTakenTech', 161: 'DmgTakenMagic'}
DT = {1: 'phys', 2: 'tech', 3: 'magic'}


def diff_tag(e):
    for k in ('prerequisiteIdTargetApply', 'prerequisiteIdCasterApply'):
        p = pre.get(e[k])
        if p and p.get('prerequisiteTypeId0') == 143:
            return 'V' if p.get('value0') else 'N'
    return ''


def tel_sum(sid):
    out = []
    seen = collections.Counter()
    for tid in tel.get(sid, []):
        t = td.get(tid)
        if not t:
            continue
        sh = t['damageShapeEnum']
        p = [round(t[f'param0{k}'], 1) for k in range(4)]
        if sh == 0:
            d = f"circle r{p[0]:g}"
        elif sh == 1:
            d = f"ring {p[0]:g}-{p[1]:g}"
        elif sh in (2, 7):
            d = f"{'rect' if sh == 7 else 'square'} {p[0]:g}w x {p[2]:g}l"
        elif sh == 3:
            d = f"cross {p[0]:g}w x {p[2]:g}l"
        elif sh in (4, 8):
            d = f"cone {p[1]:g}l {p[2]:g}deg"
        elif sh == 5:
            d = f"pie r{p[1]:g} {p[2]:g}deg"
        else:
            d = f"shape{sh} {p}"
        seen[d] += 1
    for d, n in seen.items():
        out.append(f"{d}{' x'+str(n) if n > 1 else ''}")
    ids = tel.get(sid, [])
    idtxt = f"TD{ids[0]}" + (f"+{len(ids)-1}" if len(ids) > 1 else '') if ids else ''
    return idtxt, '; '.join(out)


def eff_sum(sid):
    parts = []
    dmg = collections.defaultdict(list)
    for e in sorted(eff.get(sid, []), key=lambda e: e['orderIndex']):
        t = e['effectType']
        db0 = e['dataBits00']
        tag = diff_tag(e)
        if t in (8, 12):
            pv = [round(e[f'parameterValue0{k}'], 2) for k in range(4) if e[f'parameterValue0{k}']]
            v = pv[-1] if pv else 0
            key = DT.get(e['damageType'], str(e['damageType'])) + (' DoT' if e['tickTime'] else '')
            dmg[key].append(f"{v:g}{tag}")
        elif t == 10:
            parts.append('heal')
        elif t == 4 and db0 < len(CC):
            parts.append(f"{CC[db0]}{' '+str(e['durationTime']/1000).rstrip('0').rstrip('.')+'s' if e['durationTime'] else ''}{tag}")
        elif t in (25, 26, 19, 94, 96):
            target = db0 or e['dataBits01']
            parts.append(f"->s{target}")
        elif t == 21:
            parts.append(f"summon c{db0}")
        elif t == 3:
            parts.append('forced move')
        elif t == 29:
            parts.append('absorb')
        elif t == 11:
            import struct
            raw = e['dataBits03'] or e['dataBits02']
            val = round(struct.unpack('<f', struct.pack('<I', raw & 0xffffffff))[0], 2)
            parts.append(f"{PROP.get(db0, 'prop'+str(db0))}={val:g}{tag}")
        elif t == 52:
            parts.append('interrupt armor')
        elif t == 65:
            parts.append(f"teleport WL{db0}")
        elif t == 97:
            parts.append('despawn')
        elif t == 35:
            parts.append(f"npc delay {e['durationTime']}ms")
        elif t == 81:
            pass
        elif t == 14:
            parts.append('proc')
        elif t == 95:
            parts.append('screen fx')
        elif t == 18:
            parts.append('scale')
    for k, v in dmg.items():
        parts.insert(0, f"dmg {k} {'/'.join(v)}")
    # dedupe preserving order
    seen = set(); res = []
    for p in parts:
        if p not in seen:
            seen.add(p); res.append(p)
    return ', '.join(res)


out = []
used = set()
for label, rx in groups:
    pat = re.compile(rx)
    rows = []
    seen_base = set()
    for sid in data['spells']:
        r = s4[sid]
        d = r['description']
        if sid in used or not pat.search(d):
            continue
        name0 = tx(sb.get(r['spell4BaseIdBaseSpell'], {}).get('localizedTextIdName', 0))
        if 'essaging' in d or 'MESSAGING' in d or 'Messaging' in name0:
            continue
        if r['spell4BaseIdBaseSpell'] in seen_base and r['tierIndex'] > 1:
            continue
        seen_base.add(r['spell4BaseIdBaseSpell'])
        used.add(sid)
        name = tx(sb.get(r['spell4BaseIdBaseSpell'], {}).get('localizedTextIdName', 0)) or '?'
        tid, ts = tel_sum(sid)
        timing = []
        if r['castTime']:
            timing.append(f"cast {r['castTime']/1000:g}s")
        # channel columns count only for Channeled (1) and ChanneledField (3): the client builds no
        # channel data for other cast methods (WildStar64.exe 0x14055eb0a, #293)
        method = sb.get(r['spell4BaseIdBaseSpell'], {}).get('castMethod', 0)
        if method in (1, 3) and r['channelMaxTime'] and r['channelMaxTime'] != 4294967295:
            timing.append(f"chan {r['channelMaxTime']/1000:g}s")
        if r['spellCoolDown']:
            timing.append(f"cd {r['spellCoolDown']/1000:g}s")
        short = re.sub(r'^\[[^\]]+\]\s*(\[[^\]]+\]\s*)?', '', d)
        short = re.sub(r' - Tier \d+$', '', short)
        rows.append(f"| {name} | {sid} | {tid} {('('+ts+')') if ts else ''} | {', '.join(timing)} | {eff_sum(sid)} | `{short}` | derived |")
    if rows:
        out.append(f"\n#### {label}\n")
        out.append("| Ability | Spell4 | Telegraph | Timing | Effects (coeff N/V) | Client description | Label |")
        out.append("|---|---|---|---|---|---|---|")
        out += rows
open(f"{S}/dump/{slug}.tables.md", 'w').write('\n'.join(out) + '\n')
print(f"{slug}: {sum(1 for l in out if l.startswith('| ') and not l.startswith('| Ability'))} rows")
