import sys, re
sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from sp import *

SKIP = re.compile(r'DEPRECAT|Auto-Attack|Auto Attack|AUTO-ATTACK|Signal|Remove|Despawn|Highlighter|VFX|Cam Shake|Fluff|\[TEST\]|Anim|Icon|Messaging|Cooldown Prereq|Target Selection|Find Target|Target Select|Tracker', re.I)


def cond(s, width=300):
    b = row('Spell4Base', s['spell4BaseIdBaseSpell'])
    name = tx(b['localizedTextIdName']) if b else ''
    d = re.sub(r'\s*-\s*Tier \d+$', '', s['description'] or '')
    d = re.sub(r'^\s*\[[A-Z]+\]\s*', '', d)
    meta = []
    if s['castTime']: meta.append('c%.1fs' % (s['castTime'] / 1000))
    if s['channelMaxTime']: meta.append('ch%.1fs' % (s['channelMaxTime'] / 1000))
    if s['spellCoolDown']: meta.append('cd%.0fs' % (s['spellCoolDown'] / 1000))
    tl = []
    for t in TEL_BY_SPELL.get(s['ID'], []):
        x = tele(t)
        tl.append(x.split(':', 1)[1])
    ef = sorted(set(EFF.get(e['effectType'], 'E%d' % e['effectType']) for e in EFF_BY_SPELL.get(s['ID'], [])))
    summ = [e for e in EFF_BY_SPELL.get(s['ID'], []) if EFF.get(e['effectType']) == 'SummonCreature']
    sm = ''
    if summ:
        sm = ' SUMMON ' + ','.join('%d' % e['dataBits00'] for e in summ)
    cc = [e['dataBits00'] for e in EFF_BY_SPELL.get(s['ID'], []) if EFF.get(e['effectType']) == 'CCStateSet']
    ccs = (' CC' + ','.join(map(str, cc))) if cc else ''
    out = '%d %r [%s] %s | %s | %s%s%s' % (s['ID'], name, d, ' '.join(meta), '; '.join(tl), ','.join(ef), sm, ccs)
    return out[:width]


def show(pattern, skip=True, width=300):
    rx = re.compile(pattern)
    for s in T['Spell4']:
        d = s['description'] or ''
        if rx.search(d) and not (skip and SKIP.search(d)):
            print(cond(s, width))


if __name__ == '__main__':
    show(sys.argv[1], skip=(len(sys.argv) < 3 or sys.argv[2] != 'all'), width=int(sys.argv[3]) if len(sys.argv) > 3 else 300)
