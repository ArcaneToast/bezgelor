import sys, json
sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from gen_common import *

BOSSES = [
    dict(slug='metal-maw', boss=24740, controller=71763, pe=150, spells=r'\[WB\] Deradune - Metal Maw', adds=[56918, 72230, 26537]),
    dict(slug='metal-maw-prime', boss=26190, controller=71791, pe=177, spells=r'Whitevale - Metal Maw Prime', adds=[58649, 58686, 58695, 58621, 58634, 27292, 27293, 34819, 58298]),
    dict(slug='kraggar', boss=26732, controller=None, pe=169, spells=r'Algoroc - Kraggar', adds=[72079, 72117, 26762]),
    dict(slug='king-honeygrave', boss=29688, controller=71798, pe=372, spells=r'Auroria - King Honeygrave', adds=[29689, 39458, 50313, 72182]),
    dict(slug='dreamspore', boss=30921, controller=71830, pe=590, spells=r'Ellevar - Dreamspore', adds=[57012, 57055]),
    dict(slug='grendelus', boss=33734, controller=71831, pe=593, spells=r'Celestion - Grendelus', adds=[56982, 56993, 57006, 57042, 57144]),
    dict(slug='zoetic', boss=43506, controller=71843, pe=491, spells=r'Wilderrun - Zoetic', adds=[50090, 51091, 51100, 58944, 59000, 59029, 59100, 59268, 59376]),
    dict(slug='mechathorn', boss=44195, controller=None, pe=586, spells=r'Farside - Mechathorn', adds=[44176, 44412, 54017, 58574, 72018]),
    dict(slug='king-plush', boss=71731, controller=71834, pe=847, spells=r'Galeras - King Plush', adds=[]),
    dict(slug='gargantua', boss=56829, controller=None, pe=852, spells=r'Defile - Gargantua', adds=[71976, 71978, 71981]),
    dict(slug='scorchwing', boss=53918, controller=72034, pe=855, spells=r'Zone Boss.{0,4}Scorchwing', adds=[59738, 59744, 59746, 59716, 54666, 63534]),
    dict(slug='tower-engineer-renhakul', boss=70445, controller=72905, pe=870, spells=r'Renhakul|\(Zone Boss\) Tower-Engineer', adds=[70582, 70584, 71814]),
    dict(slug='sulak', boss=44661, controller=73476, pe=641, spells=r'\(ct\) Sulak|Sulak - Mutated', adds=[73216, 73227, 73249, 73380, 65461]),
]


def zone_chain(zid):
    out = []
    while zid:
        z = row('WorldZone', zid)
        if not z:
            break
        out.append({'world_zone_id': zid, 'name': tx(z['localizedTextIdName'])})
        zid = z['parentZoneId']
    return out


def build(b):
    pe = row('PublicEvent', b['pe'])
    objs = objectives(b['pe'])
    boss_loc = loc_obj(pe['worldLocation2Id']) if pe['worldLocation2Id'] else None
    kill = [o for o in objs if o['type'] == 0]
    if not boss_loc and kill and 'location' in kill[0]:
        boss_loc = kill[0]['location']
    cache = [o for o in objs if o['type'] == 7]
    reset = [o for o in objs if o['type'] == 13 and o.get('timer_ms') == 3600000]
    coming = [o for o in objs if o['type'] == 13 and o.get('timer_ms') in (120000, 300000)]
    w = row('World', pe['worldId'])
    out = {
        'slug': b['slug'], 'name': tx(row('Creature2', b['boss'])['localizedTextIdName']),
        'public_event': {'public_event_id': b['pe'], 'name': tx(pe['localizedTextIdName']), 'min_player_level': pe['minPlayerLevel'],
                         'flags': pe['publicEventFlags'], 'reward_rotation_content_id': pe['rewardRotationContentId'], 'label': 'derived'},
        'world': {'world_id': pe['worldId'], 'asset_path': w['assetPath'], 'label': 'derived'},
        'zones': zone_chain(pe['worldZoneId']),
        'boss': creature_obj(b['boss']),
        'respawn_controller': creature_obj(b['controller']) if b['controller'] else None,
        'boss_location': boss_loc,
        'data_cache': {'creature_id': 71753, 'location': cache[0].get('location') if cache else None,
                       'summon_item_id': 81325, 'summon_item': 'Progenitor Access Particle', 'summon_count': cache[0]['count'] if cache else None,
                       'reset_timer_ms': reset[0]['timer_ms'] if reset else None, 'label': 'derived'},
        'arrival_countdown_ms': coming[0]['timer_ms'] if coming else None,
        'objectives': objs,
        'adds': [creature_obj(a) for a in b['adds']],
        'abilities': spells_matching(b['spells']),
    }
    return out


if __name__ == '__main__':
    data = {'_meta': {'description': 'World bosses: client-derived data (PublicEvent, PublicEventObjective, WorldLocation2, Creature2, Spell4*, TelegraphDamage). '
                                     'Labels: derived = client tables; reference = public record (see docs/world-bosses/*.md); guess = extrapolation. Not wired into code.',
                      'generated_from': 'wildstar-re/data/DB/*.tbl via tools/tbl_extractor', 'docs': 'docs/world-bosses/'},
            'world_bosses': [build(b) for b in BOSSES]}
    import os
    import instance_v2  # the one instance data format (F4b)
    # Hand-written `script` blocks (Kraggar's, F3) survive regeneration.
    existing = json.load(open(sys.argv[1])) if os.path.exists(sys.argv[1]) else None
    data = instance_v2.from_world_bosses(data, existing)
    instance_v2.write(sys.argv[1], data)
    for b in data['instances']:
        e = b['encounters'][0]
        print(b['slug'], b['public_event_ids'], e.get('location') and e['location']['position'], len(e['abilities']), 'script' in e)
