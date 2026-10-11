"""Generate derived markdown parts for an instance doc from its dump pickle.

usage: gen_parts.py <slug> [exclude-regex-for-creatures]
writes dump/<slug>.parts.md
"""
import os, sys, re, collections, math, pickle, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from ws import *

slug = sys.argv[1]
excl = re.compile(sys.argv[2]) if len(sys.argv) > 2 and sys.argv[2] else None
data = pickle.load(open(f"{S}/dump/{slug}.pkl", 'rb'))
W = data['world']
world = tbl('World')[W]; c2 = tbl('Creature2'); wl = tbl('WorldLocation2'); wz = tbl('WorldZone')
dif = tbl('Creature2Difficulty'); arch = tbl('Creature2ArcheType'); ip = tbl('InstancePortal')
OTYPE = {0: 'KillTargetGroup', 1: 'KillEventUnit', 2: 'CollectItem', 3: 'ActivateTargetGroup', 4: 'ActivateTargetGroupChecklist', 5: 'Script', 6: 'ParticipantsInTriggerVolume', 7: 'InteractDepot', 8: 'KillEventObjectiveUnit', 9: 'ScriptWithoutCount', 10: 'KillOtherTeam', 11: 'ControlPointDefend', 12: 'DefendObjectiveUnit', 13: 'TimedWin', 14: 'KillClusterTargetGroup', 17: 'TalkTo', 18: 'TalkToChecklist', 19: 'Turnstile', 20: 'Exterminate', 21: 'ResourcePool', 22: 'VirtualCollect', 23: 'ContestedArea', 24: 'State', 25: 'ScriptWithoutMax', 26: 'GatherResource', 27: 'CapturePointDefend', 30: 'CapturePoint', 31: 'BombDeployment', 32: 'VictoryPool', 34: 'HardMode'}
CAT = {0: 'main', 1: 'optional', 2: 'path?', 3: 'challenge'}
out = []
P = out.append


def yaw(l):
    return round(math.degrees(2 * math.atan2(l['facing1'], l['facing3'])))


def pos(l):
    return f"({l['position0']:.1f}, {l['position1']:.1f}, {l['position2']:.1f})"


cb = data['chunkBounds']
P(f"<!-- generated from client tables by gen_parts.py; world {W} -->")
P("\n**Client identity (derived):**\n")
P(f"- World.tbl row {W}: asset `{world['assetPath']}`, name \"{tx(world['localizedTextIdName'])}\", type {world['type']}, flags {world['flags']}, primeLevelMax {world['primeLevelMax']}, veteranTierScalingType {world['veteranTierScalingType']}, rewardRotationContentId {world['rewardRotationContentId']}.")
P(f"- Chunk bounds {cb} (32-unit cells, origin cell 1024), so the playable box is roughly x {(cb[0]-1024)*32}..{(cb[2]-1024)*32}, z {(cb[1]-1024)*32}..{(cb[3]-1024)*32} (derived, World.tbl; the cell size and origin are a guess that matches every anchor below).")
geo = [f"{a} ({sz//1024} KB)" for a, sz in data['areas'] if sz > 20000]
P(f"- `ClientData_listing.txt` has {len(data['areas'])} `.area` files under `Map/{world['assetPath'].split(chr(92))[-1]}/`; the ones with real geometry (>20 KB) are: {', '.join(geo) if geo else 'none'}. Each area is a 512-unit square; the hex name is the area grid index (0x40 is the origin).")
P(f"- Zones (WorldZone.tbl): " + '; '.join(f"{z} \"{tx(wz[z]['localizedTextIdName'])}\"" + (f" (parent {wz[z]['parentZoneId']})" if wz[z]['parentZoneId'] else '') for z in data['zones'] if z in wz) + ".")
mg = [(i, r) for i, r in sorted(tbl('MatchingGameMap').items()) if r['worldId'] == W]
for i, r in mg:
    t = tbl('MatchingGameType').get(r['matchingGameTypeId'], {})
    P(f"- MatchingGameMap {i}: \"{tx(r['localizedTextIdName'])}\", game type {r['matchingGameTypeId']} \"{tx(t.get('localizedTextIdName', 0))}\" (team {t.get('teamSize')}, level {t.get('minLevel')}-{t.get('maxLevel')}), recommended item level {r['recommendedItemLevel']}, achievement category {r['achievementCategoryId']}" + (f", prerequisite {r['prerequisiteId']}" if r['prerequisiteId'] else '') + ".")
wname = tx(world['localizedTextIdName']).replace('Prime: ', '').replace('Veteran: ', '')
for i, r in sorted(ip.items()):
    n = tx(r['localizedTextIdName'])
    if n and wname and (wname.lower() in n.lower()):
        crs = [f"c{ci}" for ci, cr in c2.items() if cr['instancePortalId'] == i]
        P(f"- InstancePortal {i}: \"{n}\", level {r['minLevel']}-{r['maxLevel']}, expected completion {r['expectedCompletionTime']} min, portal type {r['instancePortalTypeEnum']}; portal creature(s) {', '.join(crs)}.")

# events
P("\n**Public event objectives (derived, PublicEvent / PublicEventObjective / TargetGroup):**\n")
for ev in data['events']:
    e = tbl('PublicEvent')[ev['id']]
    P(f"Public event {ev['id']} \"{ev['name']}\" (type {e['publicEventTypeEnum']}, zone {e['worldZoneId']}" + (f", parent event {e['publicEventIdParent']}" if e['publicEventIdParent'] else '') + (f", fails after {e['failureTimeMs']//1000}s" if e['failureTimeMs'] else '') + "):\n")
    P("| Obj | Type | Count | Target (TargetGroup -> creatures) | Anchor | Medal pts | Kind | Text |")
    P("|---|---|---|---|---|---|---|---|")
    for o in ev['objectives']:
        anchor = ''
        if o['wl'] in wl:
            l = wl[o['wl']]
            anchor = f"WL{o['wl']} {pos(l)}" + (f" r{l['radius']:.0f}" if l['radius'] > 1.5 else '')
        tgt = ''
        if o['tg']:
            tgt = f"TG{o['tg']}"
            if o['creatures']:
                tgt += ': ' + ', '.join(f"{x}" for x in o['creatures'][:8]) + (' ...' if len(o['creatures']) > 8 else '')
        kind = CAT.get(o['cat'], str(o['cat']))
        if o['failMs']:
            kind += f", {o['failMs']//1000}s limit"
        txt = (o['short'] or o['text']).replace('|', '/')
        if o['short'] and o['text'] and o['short'] != o['text']:
            txt = f"{o['short']}: {o['text']}".replace('|', '/')
        P(f"| {o['id']} | {OTYPE.get(o['type'], o['type'])} | {o['count'] if o['count'] < 100000 else '-'} | {tgt} | {anchor} | {o['medal']} | {kind} | {txt[:180]} |")
    P("")

# creatures
groups = collections.OrderedDict([('Bosses (Group Prime)', []), ('Minibosses and elites (Group Superior)', []), ('Trash and adds (group ranks)', []), ('Event objects, doors, NPCs and helpers', [])])
for cid in data['creatures']:
    r = c2[cid]
    d = r['description']
    if excl and excl.search(d):
        continue
    if 'deprTEMPLATE' in d or 'TEMPATE' in d or 'DEPRECATE' in d.upper() and 'DEP]' not in d:
        continue
    dd = r['creature2DifficultyId']
    name = tx(r['localizedTextIdName'])
    if dd == 12 and r['creature2ArcheTypeId'] not in (29, 25, 23):
        g = 'Bosses (Group Prime)'
    elif dd == 11 and r['creature2ArcheTypeId'] not in (29, 25, 23):
        g = 'Minibosses and elites (Group Superior)'
    elif 7 <= dd <= 10 and r['creature2ArcheTypeId'] not in (29, 25, 23):
        g = 'Trash and adds (group ranks)'
    else:
        g = 'Event objects, doors, NPCs and helpers'
    groups[g].append(cid)
P("**Creatures (derived, Creature2.tbl; N = normal tier 1, V = veteran tier 5):**\n")
for g, ids in groups.items():
    if not ids:
        continue
    P(f"*{g}*\n")
    P("| Creature2 | Name | Client description | Level | Rank | Archetype | Faction |")
    P("|---|---|---|---|---|---|---|")
    for cid in ids:
        r = c2[cid]
        ar = arch.get(r['creature2ArcheTypeId'], {}).get('icon', '').split(':')[-1].replace('Icon_ArchetypeUI_CRB_', '').replace('sprRole', '')
        dt = tx(dif.get(r['creature2DifficultyId'], {}).get('localizedTextIdTitle', 0)).replace('Rank: ', '')
        lv = f"{r['minLevel']}" if r['minLevel'] == r['maxLevel'] else f"{r['minLevel']}-{r['maxLevel']}"
        P(f"| {cid} | {tx(r['localizedTextIdName']).replace('|','/')} | `{r['description'][:90]}` | {lv} | {dt} | {r["creature2ArcheTypeId"]} ({ar}) | {r["factionId"]} |")
    P("")

# anchors
P("**WorldLocation2 anchors in this world (derived, WorldLocation2.tbl; yaw from the facing quaternion):**\n")
lines = open(f"{S}/dump/{slug}.txt").read().split('\n')
refs = {}
for ln in lines:
    m = re.match(r'WL(\d+) .* refs=(.*)$', ln)
    if m:
        refs[int(m.group(1))] = m.group(2)
P("| WL | Position (x, y, z) | Yaw | Radius | Zone | Referenced by |")
P("|---|---|---|---|---|---|")
for wid in sorted(w for w in data["wls"] if not os.environ.get("REFONLY") or refs.get(w)):
    l = wl[wid]
    rf = refs.get(wid, '')
    rf = re.sub(r"\.worldLocation2Id'", ": '", rf)
    rf = re.sub(r"PublicEventObjective(\d+)", r"objective \1", rf)
    rf = rf.replace(';', '; ')[:140]
    P(f"| {wid} | {pos(l)} | {yaw(l)} | {l['radius']:.0f} | {l['worldZoneId']} | {rf} |")
open(f"{S}/dump/{slug}.parts.md", 'w').write('\n'.join(out) + '\n')
print(slug, len(out), 'lines')
