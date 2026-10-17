"""Per-instance client-data dump.

usage: dump.py <slug> <worldId> <creature/spell description regex> [extra name regex]
Writes <scratch>/dump/<slug>.txt and <slug>.pkl (structured).
"""
import os, sys, collections, re, pickle, os
DATA_HOME = os.path.join(os.environ.get('XDG_DATA_HOME') or os.path.expanduser('~/.local/share'), 'bezgelor')  # external inputs live here by default
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ws import *

slug, W, rx = sys.argv[1], int(sys.argv[2]), sys.argv[3]
namerx = sys.argv[4] if len(sys.argv) > 4 else None
pat = re.compile(rx)
npat = re.compile(namerx, re.I) if namerx else None

SHAPE = {0: 'Circle', 1: 'Ring', 2: 'Square', 3: 'Cross?', 4: 'Cone', 5: 'Pie', 6: 'Aura?', 7: 'Rectangle', 8: 'LongCone'}
EFF = {81: 'RavelSignal', 51: 'SpellForceRemoveChanneled', 71: 'FacilityModification', 1: 'VitalModifier', 2: 'SpellCounter', 3: 'ForcedMove', 4: 'CCStateSet', 5: 'Transference', 7: 'Activate', 8: 'Damage', 9: 'FactionSet', 10: 'Heal', 11: 'UnitPropertyModifier', 12: 'DistanceDependentDamage', 13: 'Script', 14: 'Proc', 15: 'UnitStateSet', 17: 'Fluff', 18: 'Scale', 19: 'ProxyLinearAE', 21: 'SummonCreature', 24: 'ForcedAction', 25: 'ProxyChannel', 26: 'Proxy', 27: 'CCStateBreak', 28: 'ForceFacing', 29: 'Absorption', 32: 'SpellImmunity', 33: 'DistributedDamage', 34: 'ChangePhase', 35: 'NpcExecutionDelay', 46: 'ThreatModification', 52: 'ModifyInterruptArmor', 53: 'SpellDispel', 55: 'ModifySpell', 57: 'AddSpell', 59: 'SuppressSpellEffect', 60: 'ModifyCreatureFlags', 65: 'Teleport', 77: 'AggroImmune', 79: 'SpellEffectImmunity', 80: 'SpellForceRemove', 86: 'HazardEnable', 89: 'NpcForceFacing', 94: 'ProxyChannelVariableTime', 95: 'FullScreenEffect', 96: 'ProxyRandomExclusive', 97: 'DespawnUnit', 117: 'NPCForceAIMovement', 121: 'DelayDeath', 142: 'VectorSlide', 143: 'ClampVital', 148: 'SharedHealthPool', 149: 'Kill', 151: 'PersonalDmgHealMod'}
CC = 'Stun Sleep Root Disarm Silence Polymorph Fear Hold Knockdown Vulnerability VulnerabilityWithAct Disorient Disable Taunt DeTaunt Blind Knockback Pushback Pull PositionSwitch Tether Snare Interrupt Daze Subdue Grounded DisableCinematic AbilityRestriction'.split()

world = tbl('World')[W]
c2 = tbl('Creature2'); s4 = tbl('Spell4'); sb = tbl('Spell4Base')
pe = tbl('PublicEvent'); po = tbl('PublicEventObjective'); wz = tbl('WorldZone'); wl = tbl('WorldLocation2')
tg = tbl('TargetGroup'); q2 = tbl('Quest2'); ip = tbl('InstancePortal'); arch = tbl('Creature2ArcheType'); dif = tbl('Creature2Difficulty')
td = tbl('TelegraphDamage')

pk_idx = S + "/idx.pkl"
if os.path.exists(pk_idx):
    eff_by_spell, tel_by_spell = pickle.load(open(pk_idx, 'rb'))
else:
    eff_by_spell = collections.defaultdict(list)
    for e in tbl('Spell4Effects').values():
        eff_by_spell[e['spellId']].append(e)
    tel_by_spell = collections.defaultdict(list)
    for t in tbl('Spell4Telegraph').values():
        tel_by_spell[t['spell4Id']].append(t['telegraphDamageId'])
    eff_by_spell = dict(eff_by_spell); tel_by_spell = dict(tel_by_spell)
    pickle.dump((eff_by_spell, tel_by_spell), open(pk_idx, 'wb'), protocol=5)

out = []
P = out.append
data = {'world': W, 'slug': slug}

def tg_creatures(i, depth=0):
    r = tg.get(i)
    if not r or depth > 4:
        return []
    ds = [r[f'data{k}'] for k in range(7) if r[f'data{k}']]
    if r['type'] == 1:
        return ds
    if r['type'] == 11:
        res = []
        for d in ds:
            res += tg_creatures(d, depth + 1)
        return res
    return []

def cname(i):
    r = c2.get(i)
    return tx(r['localizedTextIdName']) if r else ''

# ---- world
cb = [world[f'chunkBounds0{k}'] for k in range(4)]
P(f"# {slug}  world={W} asset={world['assetPath']} name='{tx(world['localizedTextIdName'])}' type={world['type']} flags={world['flags']}")
P(f"chunkBounds={cb} -> approx world extents (32u cells, origin 1024): x[{(cb[0]-1024)*32}..{(cb[2]-1024)*32}] z[{(cb[1]-1024)*32}..{(cb[3]-1024)*32}]")
P(f"primeLevelOffset={world['primeLevelOffset']} primeLevelMax={world['primeLevelMax']} veteranTierScalingType={world['veteranTierScalingType']} minIL={world['minItemLevel']} maxIL={world['maxItemLevel']} rewardRotationContentId={world['rewardRotationContentId']}")
data['chunkBounds'] = cb
# area files
mapname = world['assetPath'].split('\\')[-1]
areas = []
for line in open(os.path.join(os.path.expanduser(os.environ.get('WILDSTAR_DATA') or os.path.join(DATA_HOME, 'client-data')), 'ClientData_listing.txt')):
    if f'Map/{mapname}/' in line and line.strip().endswith('.area'):
        parts = line.split()
        areas.append((parts[-1].split('.')[-2], int(parts[0])))
P(f"area files ({len(areas)}): " + ' '.join(f"{a}:{sz//1024}k" for a, sz in areas))
data['areas'] = areas

# ---- matching
for i, r in sorted(tbl('MatchingGameMap').items()):
    if r['worldId'] == W:
        t = tbl('MatchingGameType').get(r['matchingGameTypeId'], {})
        P(f"MatchingGameMap {i} '{tx(r['localizedTextIdName'])}' type={r['matchingGameTypeId']} '{tx(t.get('localizedTextIdName',0))}' team={t.get('teamSize')} lvl {t.get('minLevel')}-{t.get('maxLevel')} recIL={r['recommendedItemLevel']} ach={r['achievementCategoryId']} prereq={r['prerequisiteId']} matchTimeMS={t.get('matchTimeMS')} desc='{tx(r['localizedTextIdDescription'])}'")

# ---- world locations
wls = [l for l in wl.values() if l['worldId'] == W]
zones = sorted(set(l['worldZoneId'] for l in wls) | set(e['worldZoneId'] for e in pe.values() if e['worldId'] == W))
P(f"\n## zones")
for z in zones:
    r = wz.get(z)
    if r:
        P(f"zone {z} '{tx(r['localizedTextIdName'])}' parent={r['parentZoneId']} exitWL={r['worldLocation2IdExit']} flags={r['flags']} pvp={r['zonePvpRulesEnum']}")
data['zones'] = zones

# ---- public events
P("\n## public events")
objs = collections.defaultdict(list)
for o in po.values():
    objs[o['publicEventId']].append(o)
ev_ids = []
data['events'] = []
for i, e in sorted(pe.items()):
    if e['worldId'] != W:
        continue
    ev_ids.append(i)
    P(f"E{i} '{tx(e['localizedTextIdName'])}' zone={e['worldZoneId']} type={e['publicEventTypeEnum']} parent={e['publicEventIdParent']} failMs={e['failureTimeMs']} wl={e['worldLocation2Id']} flags={e['publicEventFlags']} minlvl={e['minPlayerLevel']}")
    ev = {'id': i, 'name': tx(e['localizedTextIdName']), 'objectives': []}
    for o in sorted(objs[i], key=lambda o: o['ID']):
        oid = o['objectId']
        cr = tg_creatures(oid) if o['publicEventObjectiveTypeEnum'] in (0, 4, 5, 6) else []
        crs = ','.join(f"c{x}:{cname(x)}" for x in cr)
        tgt = tg.get(oid)
        tgs = f"TG{oid}(t{tgt['type']}:'{tx(tgt['localizedTextIdDisplayString'])}')" if tgt and oid else (str(oid) if oid else '')
        loc = ''
        if o['worldLocation2Id'] in wl:
            l = wl[o['worldLocation2Id']]
            loc = f" @WL{o['worldLocation2Id']}({l['position0']:.1f},{l['position1']:.1f},{l['position2']:.1f})r{l['radius']:.0f}"
        P(f"   O{o['ID']} type={o['publicEventObjectiveTypeEnum']} cnt={o['count']} obj={tgs} [{crs}] flags={o['publicEventObjectiveFlags']} cat={o['publicEventObjectiveCategoryEnum']} parent={o['publicEventObjectiveIdParent']} failMs={o['failureTimeMs']} medal={o['medalPointValue']}{loc} :: {tx(o['localizedTextId'])} | short='{tx(o['localizedTextIdShort'])}'")
        ev['objectives'].append({'id': o['ID'], 'type': o['publicEventObjectiveTypeEnum'], 'count': o['count'], 'tg': oid, 'creatures': cr, 'wl': o['worldLocation2Id'], 'text': tx(o['localizedTextId']), 'short': tx(o['localizedTextIdShort']), 'medal': o['medalPointValue'], 'cat': o['publicEventObjectiveCategoryEnum'], 'failMs': o['failureTimeMs'], 'flags': o['publicEventObjectiveFlags']})
    data['events'].append(ev)
obj_ids = set()
for i in ev_ids:
    for o in objs[i]:
        obj_ids.add(o['ID'])

# ---- creatures
P("\n## creatures (by description tag / objective eNNN / target groups / name)")
erx = re.compile(r'\be(\d+)\b')
tg_set = set()
for ev in data['events']:
    for o in ev['objectives']:
        tg_set |= set(o['creatures'])
cre = []
for i, r in sorted(c2.items()):
    d = r['description']; n = tx(r['localizedTextIdName'])
    hit = bool(pat.search(d)) or i in tg_set
    if not hit and not os.environ.get('NO_ENNN'):
        m = [int(x) for x in erx.findall(d)]
        if any(x in obj_ids for x in m):
            hit = True
    if hit and os.environ.get('EXCLUDE') and re.search(os.environ['EXCLUDE'], d):
        hit = i in tg_set
    if not hit and npat and (npat.search(n) or npat.search(d)):
        hit = True
    if hit:
        ar = arch.get(r['creature2ArcheTypeId'], {}).get('icon', '').replace('ClientSprites:Icon_ArchetypeUI_CRB_', '')
        dt = tx(dif.get(r['creature2DifficultyId'], {}).get('localizedTextIdTitle', 0)).replace('Rank: ', '')
        cre.append(i)
        P(f"c{i} '{n}' | {d} | L{r['minLevel']}-{r['maxLevel']} diff={r['creature2DifficultyId']}({dt}) tier={r['creature2TierId']} arch={r['creature2ArcheTypeId']}({ar}) fac={r['factionId']} model={r['creature2ModelInfoId']} disp={r['creature2DisplayGroupId']} scale={r['modelScale']} portal={r['instancePortalId']} flags={r['flags']}")
data['creatures'] = cre

# ---- spells
P("\n## spells (description matches)")

def eff_str(e):
    t = e['effectType']; nm = EFF.get(t, f'T{t}')
    db = [e[f'dataBits0{k}'] for k in range(10)]
    pv = [round(e[f'parameterValue0{k}'], 3) for k in range(4)]
    extra = ''
    if t == 4 and db[0] < len(CC):
        extra = CC[db[0]]
    elif t in (26, 25, 19, 94, 96):
        extra = f"->s{db[0]}"
        if db[0] in s4:
            extra += f"'{tx(sb.get(s4[db[0]]['spell4BaseIdBaseSpell'],{}).get('localizedTextIdName',0))}'"
    elif t == 21:
        extra = f"c{db[0]}:{cname(db[0])}"
    elif t == 8 or t == 12:
        extra = f"dmgType={e['damageType']}"
    s = f"{nm}({extra} db={[x for x in db if x]} pv={[x for x in pv if x]} delay={e['delayTime']} tick={e['tickTime']} dur={e['durationTime']} tgt={e['targetFlags']})"
    return s

def tel_str(tid):
    t = td.get(tid)
    if not t:
        return f"TD{tid}?"
    p = [round(t[f'param0{k}'], 2) for k in range(6)]
    return f"TD{tid}:{SHAPE.get(t['damageShapeEnum'], t['damageShapeEnum'])} p={p[:4]} t={t['telegraphTimeStartMs']}-{t['telegraphTimeEndMs']}ms off=({t['xPositionOffset']},{t['zPositionOffset']}) rot={t['rotationDegrees']}"

spells = []
for i, r in sorted(s4.items()):
    d = r['description']
    b = sb.get(r['spell4BaseIdBaseSpell'], {})
    n = tx(b.get('localizedTextIdName', 0))
    hit = bool(pat.search(d))
    if not hit and not os.environ.get('NO_ENNN'):
        m = [int(x) for x in erx.findall(d)]
        if any(x in obj_ids for x in m):
            hit = True
    if hit and os.environ.get('EXCLUDE') and re.search(os.environ['EXCLUDE'], d):
        hit = False
    if not hit and npat and npat.search(d):
        hit = True
    if not hit:
        continue
    spells.append(i)
    P(f"s{i} base={r['spell4BaseIdBaseSpell']} tier={r['tierIndex']} '{n}' | {d}")
    P(f"     cast={r['castTime']} dur={r['spellDuration']} cd={r['spellCoolDown']} range={r['targetMinRange']}-{r['targetMaxRange']} chanMax={r['channelMaxTime']} pulse={r['channelPulseTime']} thrTime={r['thresholdTime']} castBar={b.get('castBarType')} mech={b.get('spell4TargetMechanicId')} angle={b.get('spell4TargetAngleId')} aoeAngle={b.get('parameterAEAngle')} aoeDist={b.get('parameterAEMaxDistance')} icon={b.get('icon')}")
    for tid in tel_by_spell.get(i, []):
        P(f"     tel {tel_str(tid)}")
    for e in sorted(eff_by_spell.get(i, []), key=lambda e: e['orderIndex']):
        P(f"     eff {eff_str(e)}")
data['spells'] = spells

# ---- world location reverse references
wlset = set(l['ID'] for l in wls)
refs = collections.defaultdict(list)
for tname in ['Datacube', 'QuestDirectionEntry', 'GenericMapNode', 'QuestObjective', 'Challenge', 'PathMission', 'Quest2', 'PublicEvent', 'PublicEventObjective', 'WorldZone']:
    for rid, r in tbl(tname).items():
        for k, v in r.items():
            if isinstance(v, int) and v in wlset and ('orldLocation' in k):
                label = ''
                for tk in ('localizedTextIdName', 'localizedTextIdTitle', 'localizedTextId', 'localizedTextIdFullDescription', 'description'):
                    if tk in r and r[tk]:
                        label = r[tk] if isinstance(r[tk], str) else tx(r[tk])
                        break
                refs[v].append(f"{tname}{rid}.{k}'{label[:60]}'")
for sid in spells:
    for e in eff_by_spell.get(sid, []):
        for k in range(10):
            v = e[f'dataBits0{k}']
            if v in wlset:
                refs[v].append(f"Spell{sid}.eff{EFF.get(e['effectType'], e['effectType'])}.db{k}")
# ---- world locations list
P(f"\n## WorldLocation2 in world ({len(wls)})")
for l in sorted(wls, key=lambda l: l['ID']):
    yaw = 0.0
    import math
    # facing is a quaternion (x,y,z,w) with rotation about Y: yaw = 2*atan2(y, w)
    yaw = math.degrees(2 * math.atan2(l['facing1'], l['facing3']))
    P(f"WL{l['ID']} ({l['position0']:.1f},{l['position1']:.1f},{l['position2']:.1f}) r={l['radius']:.0f} yaw={yaw:.0f} zone={l['worldZoneId']} refs={';'.join(refs.get(l['ID'], []))}")
data['wls'] = [l['ID'] for l in wls]

# ---- quests in zones
P("\n## Quest2 in instance zones")
for i, q in sorted(q2.items()):
    if q['worldZoneId'] in zones and q['worldZoneId']:
        P(f"Q{i} '{tx(q['localizedTextIdTitle'])}' lvl={q['conLevel']} type={q['type']} zone={q['worldZoneId']} diff={q['quest2DifficultyId']} :: {tx(q['localizedTextIdText'])[:200]}")

# ---- portals: creatures with instancePortalId pointing to an InstancePortal whose name matches the world
P("\n## InstancePortal rows (name match) and portal creatures")
wname = tx(world['localizedTextIdName']).replace('Prime: ', '').replace('Veteran: ', '')
for i, r in sorted(ip.items()):
    n = tx(r['localizedTextIdName'])
    if wname and (wname.lower() in n.lower() or n.lower() in wname.lower()) and n:
        P(f"IP{i} '{n}' lvl {r['minLevel']}-{r['maxLevel']} expectedMin={r['expectedCompletionTime']} type={r['instancePortalTypeEnum']}")
        for ci, cr in c2.items():
            if cr['instancePortalId'] == i:
                P(f"    portal creature c{ci} '{tx(cr['localizedTextIdName'])}' | {cr['description']}")

os.makedirs(S + '/dump', exist_ok=True)
open(f"{S}/dump/{slug}.txt", 'w').write('\n'.join(out) + '\n')
pickle.dump(data, open(f"{S}/dump/{slug}.pkl", 'wb'))
print(f"wrote {slug}: {len(cre)} creatures {len(spells)} spells {len(wls)} WLs {len(ev_ids)} events")
