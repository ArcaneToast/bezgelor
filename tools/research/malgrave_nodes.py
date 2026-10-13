"""The destinations, votes, legs and the caravan of the Malgrave Trail (the `adventure` block of malgrave-trail.json, Level 2).

What the client tables give (derived): the destinations (PublicEvent rows 33-104 with their WorldLocation2 anchors), the votes (PublicEventVote 2 to
19, 22, 55 with the options in order and their texts, 20 and 21 for the camp, 23 for the Draken clans), the setpiece of every creature
("Water Hole Trail - Malgrave Adventure - Explorer 1 to Explorer 2" and so on: the trail of each Path through five stages), the three taxis
("Settler 3 to Scientist 4", "Soldier 2 to Scientist 3", "Soldier 5 to End") and the medal objectives 5222-5224. What no table gives is which vote follows
which destination: the table below is ours, built so that the options of each vote are the destinations that its texts speak of and the water
hole trails join (guess, with that basis), and so that the documented easy route is a path of it ([WOA]).
"""
from malgrave_common import *  # noqa: F401,F403
from malgrave_common import A, WOA, WF, RL  # noqa: E402

# id: (name, event, Path trail and stage, WorldLocation2 of the anchor, vote(s) that follow)
_NODES = [
    # stage 1
    ('granite_lake', 'Granite Lake', 103, 'Explorer 1', 14230, 3),
    ('braithwait_ranch', 'Braithwait Ranch', 101, 'Settler 1', 14235, 7),
    ('greenleaf_ridge', 'Greenleaf Ridge', 102, 'Scientist 1', 14243, 11),
    ('nellys', "Nelly's Fill'em Up", 48, 'Soldier 1', 14248, 16),
    # stage 2
    ('rustys', "Rusty's Scrapyard", 33, 'Explorer 2', 14231, 4),
    ('sunfeather', 'Sunfeather Nesting Grounds', 38, 'Settler 2', 14236, 8),
    ('wfc', 'Winged Fury Crest', 36, 'Scientist 2', 14244, {'teleporter_good': 12, 'teleporter_rough': 13}),
    ('dusthaven', 'Dusthaven', 51, 'Soldier 2', 14250, 17),
    # stage 3
    ('brokenhorn', 'Brokenhorn Valley', 34, 'Explorer 3', 14232, 5),
    ('area77', 'Area 77', 35, 'Settler 3', 14237, {'discount': 9, 'full_price': 22, 'cannot_pay': 55}),
    ('sandyhive', 'Sandyhive', 55, 'Scientist 3', 14251, 18),
    ('rumbling', 'Rumbling Fields', 37, 'Soldier 3', 14245, 14),
    # stage 4
    ('bonebreaker', 'Bonebreaker Village', 50, 'Explorer 4', 14233, 6),
    ('skywing_outpost', 'Skywing Outpost', 104, 'Settler 4', 14238, 10),
    ('seaview', 'Seaview Plateau', 77, 'Scientist 4', 46418, 15),
    ('blisterbone', 'Blisterbone Staging Grounds', 82, 'Soldier 4', 14252, 19),
    # stage 5 (the last stop before Fort Westwatch)
    ('sunstorm', 'Sunstorm Village', 41, 'Explorer 5', 14234, None),
    ('skywing_village', 'Skywing Village', 79, 'Settler 5', 14242, None),
    ('clunks', "Clunk's Scrap-O-Teria", 40, 'Scientist 5', 14247, None),
    ('uboshwa', 'Uboshwa', 54, 'Soldier 5', 13667, None),
]

# the votes: id -> options in the client's order (PublicEventVote, derived)
VOTES = {
    2: ['granite_lake', 'braithwait_ranch', 'greenleaf_ridge', 'nellys'],
    3: ['rustys', 'sunfeather'], 4: ['brokenhorn', 'area77'], 5: ['bonebreaker', 'skywing_outpost'], 6: ['sunstorm', 'skywing_village'],
    7: ['sunfeather', 'rustys'], 8: ['area77', 'brokenhorn'],
    9: ['skywing_outpost', 'bonebreaker', 'seaview'], 10: ['skywing_village', 'sunstorm', 'clunks'],
    11: ['wfc', 'sunfeather', 'dusthaven'],
    12: ['rumbling', 'sandyhive', 'seaview'], 13: ['rumbling', 'sandyhive', 'seaview'],
    14: ['seaview', 'skywing_outpost', 'blisterbone'], 15: ['clunks', 'skywing_village', 'uboshwa'],
    16: ['dusthaven', 'wfc'], 17: ['sandyhive', 'rumbling'], 18: ['blisterbone', 'seaview'], 19: ['uboshwa', 'clunks'],
    22: ['skywing_outpost', 'bonebreaker', 'seaview'], 55: ['skywing_outpost', 'bonebreaker'],
}
# Protostar's price in each resource (votes 9 and 22: "Protostar will charge 10 / 25 food, 10 / 25 water and 10 / 25 kurg feed", derived text);
# the teleporter's caps (votes 12 and 13: "no more than 20", "25 to Rumbling Fields", "15 to Seaview Plateau", derived text)
VOTE_COST = {9: {'seaview': 10}, 22: {'seaview': 25}}
VOTE_CAPS = {12: {'seaview': 20}, 13: {'rumbling': 25, 'seaview': 15}}
DEFAULT_BASIS = ('PublicEventVote %d options in the client order (derived); which destination offers it: the options are the destinations that the water hole trails '
                 'and the vote texts join (derived), the assignment of a vote to a destination is ours (guess)')

# special legs: the Protostar ship from Area 77 (event 45, taxi "Settler 3 to Scientist 4"), the abandoned ship at Dusthaven (event 46, taxi "Soldier 2 to
# Scientist 3"), the Winged Fury Crest teleporter (objective 959), the Marauder ship at Uboshwa (event 47, taxi "Soldier 5 to End")
LEGS = {
    'area77>seaview': {'kind': 'ship', 'event': 45, 'volume': A(15595), 'radius': 45.0,
                       'basis': 'Taxi "Settler 3 to Scientist 4" (Creature2 19653, 56128: Protostar Transport, derived); the ship event 45 (derived)'},
    'dusthaven>sandyhive': {'kind': 'ship', 'event': 46, 'volume': A(15596), 'radius': 45.0,
                            'basis': 'Taxi "Soldier 2 to Scientist 3" (Creature2 19656 Abandoned Transport, derived); the ship event 46 (derived)'},
    'dusthaven>rumbling': {'kind': 'ship', 'event': 46, 'volume': A(15596), 'radius': 45.0,
                           'basis': 'Vote 17 text: "the abandoned transport ... could get as far as ... Rumbling Valley" (derived)'},
    'wfc>rumbling': {'kind': 'teleporter', 'ms': 20000, 'volume': A(15594), 'radius': 45.0,
                     'basis': 'Vote 12 and 13 texts, objective 959 "Go through the Teleporter to reach your next destination" (derived); the 20 s is a guess'},
    'wfc>seaview': {'kind': 'teleporter', 'ms': 20000, 'volume': A(15594), 'radius': 45.0,
                    'basis': 'Vote 12 and 13 texts (derived); the 20 s is a guess'},
    'uboshwa>fort': {'kind': 'ship', 'event': 47, 'volume': A(15597), 'radius': 45.0,
                     'basis': 'Taxi "Soldier 5 to End" (Creature2 19657 Blacksun Transport, derived); event 47 and the Reloaded fix ("directly from Uboshwa to Fort Westwatch", [RL], reference)'},
}


def nodes():
    out = {}
    for nid, name, event, trail, wl, vote in _NODES:
        n = {'name': name, 'event': event, 'trail': trail, 'stage': int(trail.split()[-1]), 'anchor': A(wl), 'world_location_id': wl,
             'provenance': 'guess',
             'basis': ('%s: PublicEvent %d and WorldLocation2 %d (derived); the trail "%s" from the setpiece names of its creatures (derived)' % (name, event, wl, trail))}
        if vote is not None:
            n['vote'] = vote
        else:
            n['last'] = True
        out[nid] = n
    out['uboshwa']['ship_leg'] = 'uboshwa>fort'
    out['sunstorm']['pre_vote'] = 23
    out['thirsty_creek'] = {'name': 'Thirsty Creek', 'event': 56, 'anchor': A(15846), 'world_location_id': 15846, 'stage': 0, 'provenance': 'derived',
                            'basis': 'Thirsty Creek, where the caravan forms: PublicEvent 56 Exodus and WorldLocation2 15846 (derived)'}
    out['fort'] = {'name': 'Fort Westwatch', 'event': None, 'anchor': A(15826), 'world_location_id': 15826, 'fort': True, 'stage': 6, 'provenance': 'guess',
                   'basis': 'Fort Westwatch (zone 1731): the ring of defender anchors WorldLocation2 15823-15836 is centred on 15826 (derived); the caravan ends there (objective 66, derived)'}
    out['uboshwa']['next'] = 'fort'
    out['sunstorm']['next'] = 'fort'
    out['skywing_village']['next'] = 'fort'
    out['clunks']['next'] = 'fort'
    return out


def votes():
    out = {}
    for vid, opts in VOTES.items():
        v = {'options': opts, 'provenance': 'derived', 'basis': DEFAULT_BASIS % vid}
        if vid in VOTE_COST:
            v['cost'] = VOTE_COST[vid]
        if vid in VOTE_CAPS:
            v['caps'] = VOTE_CAPS[vid]
        out[str(vid)] = v
    return out


def legs():
    return {k: dict(v, provenance=('derived' if v['kind'] == 'ship' else 'guess')) for k, v in LEGS.items()}


def caravan():
    """Every number of the caravan, with its label."""
    return {
        'members': 30, 'kurg': 3, 'cap': 100,
        'start': {'food': 20, 'water': 20, 'feed': 20},
        'per_minute': {'food': 2.0, 'water': 3.0, 'feed': 1.5}, 'camp_consumption': 0.5,
        'fatigue': {'travel_per_minute': 4.0, 'halt_factor': 0.5, 'empty_factor': 2.0, 'camp_per_minute': 10.0},
        'death_every_s': 45, 'no_feed_speed': 0.75, 'speed_units_per_s': 5.0,
        'paths': {'soldier_defence': 0.08, 'scientist_health': 0.06, 'settler_cap': 5, 'explorer_fatigue': 0.12, 'explorer_speed': 0.03,
                  'reinforced_defence': 0.2, 'min_loss_factor': 0.25},
        'reloaded': {'speed_factor': 1.1, 'armed_factor': 1.15, 'settler_factor': 2.0, 'camp_factor': 1.5},
        'medal_members': {'bronze': 1, 'silver': 20, 'gold': 30},
        'transport_prices': {'discount': 10, 'full_price': 25},
        'provenance': 'guess',
        'basis': ('Derived/reference: 30 citizens and 3 kurg ([WOA], [JH]); food, water and kurg feed, fatigue that rises and kills when the resources run out, no feed slows the '
                  'kurg to 75 percent (Spell4 27679 "Out of Kurg Feed Move Speed Decrease": MoveSpeed 0.75, derived); the Path buffs (Soldier: armed members; Scientist: caravan health; '
                  'Settler: higher caps; Explorer: less fatigue, a faster caravan; [WOA]); the Reloaded tuning (caravan +10 percent, armed members +15 percent, Settler bonus doubled, '
                  'fatigue recovered faster while camping; ' + RL + ', reference); the medals (bronze 1 survivor, silver 20, gold all 30; ' + WF + ', reference); the prices of Protostar '
                  '(10 and 25 of each, vote texts 9 and 22, derived). Guess: every rate (consumption per minute, fatigue per minute, one death per 45 s, 5 units per second of walking, '
                  'the cap of 100, the starting 20, the size of each Path buff).'),
    }


def road():
    pool = [
        {'event': 513, 'weight': 4}, {'event': 514, 'weight': 3}, {'event': 515, 'weight': 2}, {'event': 219, 'weight': 2},
        {'event': 28, 'weight': 2}, {'event': 29, 'weight': 2}, {'event': 220, 'weight': 2, 'when_short': 'food'}, {'event': 234, 'weight': 2, 'when_short': 'water'},
    ]
    return {'pool': pool, 'max_per_leg': 2, 'chance': 0.45, 'min_leg_ms': 60000, 'provenance': 'guess',
            'basis': ('The random events are the ones the Jabbithole page of the adventure lists (Ambushed!, Supply Thief!, Lost Caravan Member, Flux Outbreak, Hunting, Dropped Supplies) '
                      'and the PublicEvent rows 28, 29, 219, 220, 234, 513, 514, 515 (derived); how often and where they come on the road is ours (guess): up to two a leg, 45 percent each, '
                      'between a fifth and four fifths of the way; Hunting is three times as likely when food is under 30, Dropped Supplies when water is.')}


def camp():
    return {'vote': 20, 'break_vote': 21, 'offer_fatigue': 40, 'min_s': 60, 'stay_s': 90, 'fire_chance': 0.5, 'fire_event': 239, 'provenance': 'guess',
            'basis': ('"Camp Here?" (vote 20) and "Break Camp?" (vote 21), 50 s each (derived: PublicEventVote); camping lets fatigue fall (Reloaded: faster; [RL]); '
                      '"camp once" on the easy route ([WOA]). When it is offered (fatigue 40 or more), the least time at a camp (60 s) and how often the fire of event 239 breaks out (half '
                      'the camps) are ours (guess).')}
