import re, sys, collections
sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from q import *

EFF = {}
_src = "VitalModifier=1 SpellCounter=2 ForcedMove=3 CCStateSet=4 Transference=5 SummonVehicle=6 Activate=7 Damage=8 FactionSet=9 Heal=10 UnitPropertyModifier=11 DistanceDependentDamage=12 Script=13 Proc=14 UnitStateSet=15 Resurrect=16 Fluff=17 Scale=18 ProxyLinearAE=19 UnlockActionBar=20 SummonCreature=21 HousingTeleport=22 ActionBarSet=23 ForcedAction=24 ProxyChannel=25 Proxy=26 CCStateBreak=27 ForceFacing=28 Absorption=29 SapVital=30 Disguise=31 SpellImmunity=32 DistributedDamage=33 ChangePhase=34 NpcExecutionDelay=35 ThreatModification=46 ThreatTransfer=47 ModifyInterruptArmor=52 SpellDispel=53 ModifySpell=55 ModifySpellEffect=56 AddSpell=57 AddSpellEffect=58 SuppressSpellEffect=59 ModifyCreatureFlags=60 ShieldOverload=64 Teleport=65 AggroImmune=77 SpellEffectImmunity=79 SpellForceRemove=80 RavelSignal=81 NpcForceFacing=89 ProxyChannelVariableTime=94 FullScreenEffect=95 ProxyRandomExclusive=96 DespawnUnit=97 SummonTrap=106 SetBusy=107 NPCForceAIMovement=117 HealShields=118 DelayDeath=121 DamageShields=138 VectorSlide=142 ClampVital=143 HealingAbsorption=144 UnitPropertyConversion=145 SharedHealthPool=148 Kill=149 PersonalDmgHealMod=151"
for kv in _src.split():
    k, v = kv.split('=')
    EFF[int(v)] = k
SHAPE = {0: 'circle', 1: 'ring', 2: 'square', 3: 'cross?', 4: 'cone', 5: 'pie', 6: 'aura?', 7: 'rect', 8: 'longcone'}

EFF_BY_SPELL = collections.defaultdict(list)
for e in T['Spell4Effects']:
    EFF_BY_SPELL[e['spellId']].append(e)
TEL_BY_SPELL = collections.defaultdict(list)
for t in T['Spell4Telegraph']:
    TEL_BY_SPELL[t['spell4Id']].append(t['telegraphDamageId'])
CC = {r['ID']: r for r in T['CCStates']}


def tele(tid):
    t = row('TelegraphDamage', tid)
    if not t:
        return 'tel%d?' % tid
    p = [round(t['param%02d' % i], 1) for i in range(6)]
    while p and p[-1] == 0:
        p.pop()
    s = '%s%s' % (SHAPE.get(t['damageShapeEnum'], t['damageShapeEnum']), p)
    if t['telegraphTimeStartMs'] or t['telegraphTimeEndMs']:
        s += ' t%d-%dms' % (t['telegraphTimeStartMs'], t['telegraphTimeEndMs'])
    if t['xPositionOffset'] or t['zPositionOffset']:
        s += ' off(%g,%g)' % (round(t['xPositionOffset'], 1), round(t['zPositionOffset'], 1))
    if t['rotationDegrees']:
        s += ' rot%g' % t['rotationDegrees']
    return 'T%d:%s' % (tid, s)


def eff_s(e):
    n = EFF.get(e['effectType'], 'E%d' % e['effectType'])
    s = n
    if n in ('Damage', 'Heal', 'DistanceDependentDamage', 'DistributedDamage'):
        s += '(dt%d %s)' % (e['damageType'], ','.join(str(e['dataBits%02d' % i]) for i in range(4)))
    elif n in ('Proxy', 'ProxyChannel', 'ProxyRandomExclusive', 'ProxyChannelVariableTime', 'ProxyLinearAE'):
        s += '(->%d)' % e['dataBits00']
    elif n == 'SummonCreature':
        c = row('Creature2', e['dataBits00'])
        s += '(%d %s)' % (e['dataBits00'], tx(c['localizedTextIdName']) if c else '?')
    elif n == 'CCStateSet':
        s += '(cc%d)' % e['dataBits00']
    elif n == 'ModifyInterruptArmor':
        s += '(%s)' % ','.join(str(e['dataBits%02d' % i]) for i in range(3))
    elif n == 'UnitPropertyModifier':
        s += '(prop%d)' % e['dataBits00']
    if e['durationTime']:
        s += ' dur%d' % e['durationTime']
    if e['tickTime']:
        s += ' tick%d' % e['tickTime']
    if e['delayTime']:
        s += ' delay%d' % e['delayTime']
    return s


def spell_line(s):
    b = row('Spell4Base', s['spell4BaseIdBaseSpell'])
    name = tx(b['localizedTextIdName']) if b else ''
    tt = tx(s['localizedTextIdActionBarTooltip'])
    parts = ['%d' % s['ID'], 'b%d' % s['spell4BaseIdBaseSpell'], repr(name), '|', (s['description'] or '')[:110]]
    meta = []
    if s['castTime']: meta.append('cast%d' % s['castTime'])
    if s['spellDuration']: meta.append('dur%d' % s['spellDuration'])
    if s['spellCoolDown']: meta.append('cd%d' % s['spellCoolDown'])
    if s['channelMaxTime']: meta.append('chan%d/%d' % (s['channelMaxTime'], s['channelPulseTime']))
    if s['targetMaxRange']: meta.append('rng%g' % round(s['targetMaxRange'], 1))
    if b and b['creature2IdPositionalAoe']: meta.append('posAoe%d' % b['creature2IdPositionalAoe'])
    if b and (b['parameterAEDistance'] or b['parameterAEMaxDistance']): meta.append('ae%g/%g' % (round(b['parameterAEDistance'], 1), round(b['parameterAEMaxDistance'], 1)))
    tl = [tele(t) for t in TEL_BY_SPELL.get(s['ID'], [])]
    ef = [eff_s(e) for e in sorted(EFF_BY_SPELL.get(s['ID'], []), key=lambda e: e['orderIndex'])]
    out = ' '.join(parts) + '\n      ' + ' '.join(meta)
    if tl: out += '\n      TEL ' + '; '.join(tl)
    if ef: out += '\n      EFF ' + '; '.join(ef)
    if tt: out += '\n      TIP ' + tt[:300].replace('\n', ' ')
    return out


def dump_prefix(prefix, fn):
    rx = re.compile(r'\s*\[%s\]' % re.escape(prefix))
    with open(fn, 'w') as f:
        for s in T['Spell4']:
            if rx.match(s['description'] or ''):
                f.write(spell_line(s) + '\n')
