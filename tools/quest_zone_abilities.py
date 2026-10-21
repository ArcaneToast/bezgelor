#!/usr/bin/env python3
"""Quest abilities a zone calls for (`apps/bezgelor_data/priv/data/quest_zone_abilities.json`).

Some objectives are done with a spell the player is never given by any table. "Call a Greenbough
Guardian in Point Firestorm to destroy Firestorm Flingatron catapults" (Greenbough Guardian 6672,
QuestObjective 10392) is an Unknown10 objective on the Firestorm Flingatrons (30840): units with
nothing to press, cast at or fight. Retail's text: "He asks that you use a spirit stone near the
flingatrons" (the quest pushes the virtual item 942 "Spirit Stone", "Calls a Greenbough guardian to
your aid."). The spell is Spell4 34493 "Call of the Guardian" ("Q6672- Summoning Witchgiant": a
2 s cast whose only effect is a RavelSignal, a server script), with a player tooltip ("Calls a
Greenbough Guardian to destroy Dominion Catapults") and the cast prerequisite 22289 InSubZone 2840
Point Firestorm ("You must be near a Catapult in Point Firestorm"), the WorldZone of the objective's
map marker (WorldLocation2 23816). No item, unit, objective, action bar set or other spell names it.

The rule (derived; docs/design/designed-values.md, "Quest abilities"): a Spell4 is the ability of a
quest's objective when

  * its description names the quest ("Q6672 ..."), the designers' tag for a quest's spells;
  * the player sees it: it has an action bar tooltip;
  * no client table grants it: no Item2 ItemSpecial casts it, no Creature2 has it as an activate
    spell, no SpellSuccess objective names it, no ActionBarShortcutSet holds it, no AddSpell or
    Proxy effect of another spell reaches it;
  * all its effects are RavelSignals (0x51): what it does is the server's script;
  * its cast prerequisite (`prerequisiteIdCasterCast`) has an InSubZone (26) condition on the
    WorldZone of one of the objective's map markers (or a zone that holds it).

The server then puts it on the quest tracker for that objective while the objective is unfinished,
as for SpellSuccess objectives (`BezgelorWorld.Quest.Abilities`); what a cast does is designed there.

    python3 -I tools/quest_zone_abilities.py [--client-db DIR] [--out FILE] [--check]

`--client-db` defaults to $WILDSTAR_DB, else $XDG_DATA_HOME/bezgelor/client-data/DB. `--check` exits
1 when the committed file would change (2 without the client tables). The file holds ids only.
"""
import argparse
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, 'apps', 'bezgelor_data', 'priv', 'data', 'quest_zone_abilities.json')
DATA_HOME = os.path.join(os.environ.get('XDG_DATA_HOME') or os.path.expanduser('~/.local/share'), 'bezgelor')
sys.path.insert(0, os.path.join(ROOT, 'tools', 'tbl_extractor'))

from tbl_extractor import TblExtractor  # noqa: E402

# "Q6672- Summoning Witchgiant", "[TEST] Q123 ...": the quest a spell was made for.
QUEST_TAG = re.compile(r'^\s*Q(\d{3,5})\b')
RAVEL_SIGNAL = 0x51
# Effects that give a spell to the player or cast it from another: AddSpell, the Proxy family.
GRANTING_EFFECTS = {0x39, 0x13, 0x19, 0x1A, 0x5E, 0x60}
IN_SUB_ZONE = 26
SPELL_SUCCESS = {11, 13, 35, 36}
OBJECTIVE_KEYS = ['objective0'] + ['objective0%d' % i for i in range(1, 6)]


def load(db, name):
    return TblExtractor(os.path.join(db, name + '.tbl')).extract()


def by_id(rows):
    key = next(iter(rows[0]))
    return {r[key]: r for r in rows}


def granted_spells(db, effects):
    granted = set()
    for c in load(db, 'Creature2'):
        granted.update(c.get('spell4IdActivate%02d' % i) for i in range(4))
    for s in load(db, 'ItemSpecial'):
        granted.add(s.get('spell4IdOnActivate'))
    for o in load(db, 'QuestObjective'):
        if o['type'] in SPELL_SUCCESS:
            granted.add(o['data'])
    for a in load(db, 'ActionBarShortcutSet'):
        granted.update(a.get('objectId%02d' % i) for i in range(12))
    for e in effects:
        if e['effectType'] in GRANTING_EFFECTS:
            granted.add(e['dataBits00'])
    granted.discard(0)
    granted.discard(None)
    return granted


def within(zone, root, parents):
    for _ in range(32):
        if zone == root:
            return True
        zone = parents.get(zone, 0)
        if not zone:
            return False
    return False


def build(db):
    effects = load(db, 'Spell4Effects')
    effects_of = {}
    for e in effects:
        effects_of.setdefault(e['spellId'], []).append(e)
    granted = granted_spells(db, effects)
    quests = by_id(load(db, 'Quest2'))
    objectives = by_id(load(db, 'QuestObjective'))
    prerequisites = by_id(load(db, 'Prerequisite'))
    locations = by_id(load(db, 'WorldLocation2'))
    parents = {z['ID']: z['parentZoneId'] for z in load(db, 'WorldZone')}

    abilities = []
    for spell in load(db, 'Spell4'):
        m = QUEST_TAG.match(spell.get('description') or '')
        quest = quests.get(int(m.group(1))) if m else None
        if not quest or not spell.get('localizedTextIdActionBarTooltip') or spell['ID'] in granted:
            continue
        own = effects_of.get(spell['ID'], [])
        if not own or any(e['effectType'] != RAVEL_SIGNAL for e in own):
            continue
        prerequisite = prerequisites.get(spell.get('prerequisiteIdCasterCast') or 0) or {}
        zones = [prerequisite['value%d' % i] for i in range(3)
                 if prerequisite.get('prerequisiteTypeId%d' % i) == IN_SUB_ZONE]
        if not zones:
            continue
        for key in OBJECTIVE_KEYS:
            objective = objectives.get(quest[key] or 0)
            if not objective:
                continue
            markers = [objective['worldLocationsIdIndicator%02d' % i] for i in range(4)]
            marker_zones = [locations[w]['worldZoneId'] for w in markers if w in locations]
            hits = sorted({z for z in zones for mz in marker_zones if within(mz, z, parents)})
            if hits:
                abilities.append({
                    'quest_id': quest['ID'],
                    'objective_id': objective['ID'],
                    'spell4_id': spell['ID'],
                    'provenance': 'derived',
                    'basis': ('Spell4 %d is tagged Q%d, has a player tooltip, is granted by no table and only '
                              'sends RavelSignals; its cast prerequisite %d is InSubZone %s, the WorldZone of '
                              'objective %d\'s map marker' % (spell['ID'], quest['ID'], prerequisite['ID'],
                                                              ', '.join(map(str, hits)), objective['ID'])),
                })

    abilities.sort(key=lambda a: (a['quest_id'], a['objective_id'], a['spell4_id']))
    return {
        '_comment': ('Quest abilities a zone calls for: generated by tools/quest_zone_abilities.py from the '
                     'client tables (the rule is in its docstring). Each entry puts `spell4_id` on the quest '
                     'tracker for `objective_id` while it is unfinished; what a cast does is designed '
                     '(docs/design/designed-values.md, "Quest abilities").'),
        'abilities': abilities,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument('--client-db', default=os.environ.get('WILDSTAR_DB') or os.path.join(DATA_HOME, 'client-data', 'DB'))
    parser.add_argument('--out', default=OUT)
    parser.add_argument('--check', action='store_true')
    args = parser.parse_args()

    if not os.path.exists(os.path.join(args.client_db, 'Spell4.tbl')):
        print('no client tables in %s' % args.client_db, file=sys.stderr)
        sys.exit(2)

    text = json.dumps(build(args.client_db), indent=1) + '\n'
    if args.check:
        current = open(args.out, encoding='utf8').read() if os.path.exists(args.out) else ''
        if current != text:
            print('%s is stale: run tools/quest_zone_abilities.py' % os.path.relpath(args.out, ROOT), file=sys.stderr)
            sys.exit(1)
        return
    with open(args.out, 'w', encoding='utf8') as f:
        f.write(text)
    print('wrote %s' % os.path.relpath(args.out, ROOT))


if __name__ == '__main__':
    main()
