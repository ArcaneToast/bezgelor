"""Which quests name a public event (QuestObjective type 25, CompleteEvent), and how each can be completed.

Shared by `tools/community/fidelity_map.py` and `tools/research/open_world_events.py`. The rule is the server's
(`BezgelorWorld.Quest.ObjectiveRules.event_stand_in?/1`, `paired_event?/1`, `event_runs_for_quest?/1`):

  run       the event has a definition and runs where the quest is done: an open-world event, or an instanced
            one whose world is one of the worlds of the quest's map markers and receiver;
  stand-in  the server runs no event for it and the objective has a map marker: being in the marker completes it
            (designed stand-in, docs/design/designed-values.md, Quests);
  paired    no event and no marker: the objective completes with the one before it;
  instance  the event is defined but belongs to an adventure, dungeon or arena map that the quest is not done in,
            and the objective has a marker: only a run of that instance completes it;
            a quest never waits for content its level cannot enter (`unserved`: the quest's level is below the
            instance's entry level): Dark Moodie Magic (level 8) names the Skullcano dungeon (35), Recognition of
            Faith (level 6) a step of the Crimelords of Whitevale adventure (40); with a marker such a quest is
            stood in for like an event the server does not run, without one it is paired (issue #343).

Reads only apps/bezgelor_data/priv/data; no network.
"""
import collections
import glob
import json
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'ground_truth'))
import gt_common as g  # noqa: E402

OPEN_FILES = ('public_event_definitions.json', 'public_event_open_world.json')
INSTANCE_FILES = ('public_event_expeditions.json', 'public_event_pvp.json', 'public_event_dungeons.json')
COMPLETE_EVENT = 25
MARKERS = ('worldLocationsIdIndicator00', 'worldLocationsIdIndicator01', 'worldLocationsIdIndicator02',
           'worldLocationsIdIndicator03')
OBJECTIVES = ('objective0', 'objective01', 'objective02', 'objective03', 'objective04', 'objective05')


def definitions(open_world_file=True):
    """(ids of the events that run in the open world, ids of the instanced events that have a definition)."""
    open_ids, inst_ids = set(), set()
    for name in OPEN_FILES:
        if name == 'public_event_open_world.json' and not open_world_file:
            continue
        try:
            events = g.jload(name)['events']
        except FileNotFoundError:
            continue
        for e in events:
            (inst_ids if e.get('scope') == 'instance' else open_ids).add(e['id'])
    for name in INSTANCE_FILES:
        inst_ids |= {e['id'] for e in g.jload(name)['events']}
    return open_ids, inst_ids


class Tables:
    def __init__(self, quests):
        self.quests = quests
        self.objectives = {o['ID']: o for o in g.jload('quest_objectives.json')['questobjective']}
        self.events = {p['ID']: p for p in g.jload('public_events.json')['publicevent']}
        self.wls = {w['ID']: w for w in g.jload('world_locations.json')['worldlocation2']}

    def event_objectives(self, quest):
        """The quest's CompleteEvent objectives: [(objective row, [marker world ids])]."""
        out = []
        for k in OBJECTIVES:
            o = self.objectives.get(quest.get(k))
            if o and o['type'] == COMPLETE_EVENT and o['data']:
                out.append(o)
        return out

    def quest_worlds(self, quest):
        ids = []
        for k in OBJECTIVES:
            o = self.objectives.get(quest.get(k))
            if o:
                ids += [o.get(m) for m in MARKERS]
        ids.append(quest.get('WorldLocation2IdReceiver'))
        return {self.wls[i]['worldId'] for i in ids if i in self.wls}

    def has_marker(self, o):
        return any(o.get(m) for m in MARKERS)


def entry_levels():
    """World id -> the entry level of its instance (queue_min, else the first of portal_level_range)."""
    out = {}
    for path in glob.glob(os.path.join(g.DATA, 'instances', '*.json')):
        with open(path, encoding='utf8') as f:
            d = json.load(f)
        level = d.get('level') or {}
        low = level.get('queue_min')
        if not isinstance(low, int) and isinstance(level.get('portal_level_range'), list):
            low = level['portal_level_range'][0]
        if isinstance(low, int) and d.get('world_id') and d.get('kind') != 'world_boss':
            out[d['world_id']] = low
    return out


_ENTRY = None


def unserved(t, quest, pe, worlds, instanced):
    """BezgelorWorld.Quest.ObjectiveRules.unserved?/1: the quest's level is below the event's entry level, which is the
    instance's for an event of another world's instance and the table's minimum level for an open-world event."""
    global _ENTRY
    if _ENTRY is None:
        _ENTRY = entry_levels()
    level = quest.get('conLevel') or 0
    if instanced:
        low = _ENTRY.get(pe['worldId'])
        return bool(worlds) and pe['worldId'] not in worlds and low is not None and low > 0 and level < low
    low = pe.get('minPlayerLevel') or 0
    return low > 0 and level < low


def status_of(t, quest, o, open_ids, inst_ids, level_rule=True):
    eid = o['data']
    pe = t.events.get(eid)
    worlds = t.quest_worlds(quest)
    if eid in open_ids:
        if level_rule and pe is not None and unserved(t, quest, pe, worlds, False):
            return 'stand-in' if t.has_marker(o) else 'paired'
        return 'run'
    if eid in inst_ids:
        if level_rule and pe is not None and unserved(t, quest, pe, worlds, True):
            return 'stand-in' if t.has_marker(o) else 'paired'
        if pe is None or not worlds or pe['worldId'] in worlds:
            return 'run'
        return 'instance' if t.has_marker(o) else 'paired'
    return 'stand-in' if t.has_marker(o) else 'paired'


ORDER = ['instance', 'paired', 'stand-in', 'run']  # the worst first


def quest_statuses(quests, open_ids, inst_ids, tables=None, level_rule=True):
    """{quest id: status} for every quest that names an event, the worst of its CompleteEvent objectives."""
    t = tables or Tables(quests)
    out = {}
    for qid, q in quests.items():
        sts = [status_of(t, q, o, open_ids, inst_ids, level_rule) for o in t.event_objectives(q)]
        if sts:
            out[qid] = min(sts, key=ORDER.index)
    return out


def summary(statuses):
    c = collections.Counter(statuses.values())
    return {k: c.get(k, 0) for k in ORDER}
