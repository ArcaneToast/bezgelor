"""Generate machine-readable raid JSON from client tables.

Usage: python3 gen_raid.py <raid-key> <out.json>
"""
import sys, json
sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
from gen_common import *

RAIDS = {
    'genetic-archives': dict(
        name='Genetic Archives', world=1462, zone=1327, pe=159, size=20,
        entrance=dict(portal_creature=59199, instance_portal_id=102, exit_portal_creature=54969),
        encounters=[
            dict(key='experiment_x89', name='Experiment X-89', order=1, code='e410', objective=410, creatures=[49198],
                 spells=r'\[GA\].*e410', adds=[53579]),
            dict(key='kuralak', name='Kuralak the Defiler', order=2, code='e412', objective=412, creatures=[52969, 54629, 58345],
                 spells=r'\[GA\].*e412', adds=[53031, 53535, 54516]),
            dict(key='phagetech_prototypes', name='Phagetech Prototypes', order=3, code='e413', objective=413, creatures=[54029, 54030, 54031, 54032],
                 spells=r'\[GA\].*e413', adds=[54055, 54056, 53839, 58500, 58502, 58694]),
            dict(key='phage_maw', name='Phage Maw', order=4, code='e411', objective=411, creatures=[52974],
                 spells=r'\[GA\].*e411', adds=[53102, 53173, 53192, 53252, 54289, 54351]),
            dict(key='phageborn_convergence', name='Phageborn Convergence', order=5, code='TMNS', objective=416,
                 creatures=[53608, 52963, 52964, 52968, 52970, 52971, 54027, 63344],
                 spells=r'\[GA\].*TMNS', adds=[53301, 53307, 53324, 53590, 53617, 53642, 53654, 54037, 54064, 54114]),
            dict(key='dreadphage_ohmna', name='Dreadphage Ohmna', order=6, code='e415', objective=415,
                 creatures=[49395, 62881],
                 spells=r'\[GA\].*e415', adds=[49684, 49695, 50230, 54609, 49503, 50841, 50842, 50843, 50844, 49400, 49502, 49506]),
        ],
        minibosses=[
            dict(key='hideously_malformed_mutant', objective=2397, creatures=[56178, 56183], spells=r'\[GA\] Miniboss - Act ?1 - Malformed Mutant'),
            dict(key='gravitron_operator', objective=2396, creatures=[56184, 56163, 56173], spells=r'\[GA\] Miniboss - Gravitron'),
            dict(key='fetid_miscreation', objective=2433, creatures=[56377], spells=r'\[GA\] Miniboss - Fetid Miscreation'),
            dict(key='genetic_monstrosity', objective=2395, creatures=[54968, 54970, 54972, 54973], spells=r'\[GA\] Miniboss - Genetic Monstrosity'),
            dict(key='phagetech_guardian_c148', objective=2393, creatures=[54785], spells=r'\[GA\] Guardian'),
            dict(key='phagetech_guardian_c432', objective=2394, creatures=[54787], spells=None),
            dict(key='malfunctioning_battery', objective=2388, creatures=[56174, 56210], spells=r'\[GA\] Miniboss - Malfunctioning Battery'),
            dict(key='malfunctioning_piston', objective=2389, creatures=[56106], spells=r'\[GA\] (Generator )?Miniboss - Malfunctioning Piston'),
            dict(key='malfunctioning_dynamo', objective=2390, creatures=[54935, 54966, 54995, 56273], spells=r'\[GA\] Miniboss - Malfunctioning Dynamo'),
            dict(key='malfunctioning_gear', objective=2391, creatures=[55066, 56085], spells=r'\[GA\] Miniboss - Malfunctioning Gear'),
        ],
        events=[
            dict(key='corrupted_beasts', objective=2450, creatures=[56125, 56120, 56304, 60355], spells=r'\[GA\] Event Room SW'),
            dict(key='archive_defense_systems', objective=2452, creatures=[56095], spells=r'\[GA\] Trash - Event Room 3'),
            dict(key='paragons_of_symbiosis', objective=2453, creatures=[56185, 56211], spells=r'\[GA\] Event Room NW'),
            dict(key='eldan_centrifuge', objective=2454, creatures=[56169, 56170], spells=r'\[GA\] Trash - Technophaged'),
            dict(key='nanite_filled_room', objective=2455, creatures=[56225], spells=r'\[GA\] Event Room 5'),
        ],
        trash_prefix='[GA] Trash',
        trash_spells=r'\[GA\] (Trash|Act 2 Trash)',
    ),
    'datascape': dict(
        name='Datascape', world=1333, zone=1301, pe=157, size=20,
        entrance=dict(portal_creature=59189, instance_portal_id=131, exit_portal_creature=65316,
                      open_world_spawn={'world_id': 1061, 'world_zone_id': 2834, 'zone': 'The Antechamber (Western Grimvault)',
                                        'position': [123.6153, -869.1797, -4095.863], 'label': 'derived: nf-worlddb Isigrol/WesternGrimvault.sql entity, creature 59189'}),
        encounters=[
            dict(key='system_daemons', name='System Daemons', order=1, code='e385', objective=385, creatures=[30495, 30496],
                 spells=r'\[DS\] e385', adds=[42661, 42693, 43024, 43036, 43081, 43102, 43504, 43825, 45065]),
            dict(key='maelstrom_authority', name='Maelstrom Authority', order=2, code='e390', objective=390, creatures=[30497],
                 spells=r'\[DS\] e390', adds=[44868, 45383, 45494, 45805, 45941, 46226, 46249, 46628, 49428, 31147]),
            dict(key='limbo_infomatrix', name='Limbo Infomatrix', order=3, code='e392', objective=392, creatures=[48041],
                 spells=r'\[DS\] e392', adds=[48058, 48064, 48096, 48143, 48283, 48685]),
            dict(key='gloomclaw', name='Gloomclaw', order=4, code='e393', objective=393, creatures=[30498],
                 spells=r'\[DS\].*e393', adds=[45310, 45331]),
            dict(key='volatility_lattice', name='Volatility Lattice', order=5, code='e394', objective=2588, creatures=[48213],
                 spells=r'\[DS\] e394', adds=[48783, 48984]),
            dict(key='elemental_pairs', name='Elemental Pairs (Megalith, Hydroflux, Visceralus, Aileron, Pyrobane, Mnemesis)', order=6, code='e395',
                 objective=395, creatures=[30499, 30500, 30501, 30502, 30503, 30504],
                 spells=r'\[DS\] e395', adds=[49896]),
            dict(key='avatus', name='Avatus', order=7, code='e399', objective=399, creatures=[30505, 46320, 48907, 48719, 48720, 48724, 48725],
                 spells=r'\[DS\] e399', adds=[32272, 46266, 46267, 46268, 45779, 47447, 47573, 47665, 47745, 47771, 48977, 32378, 32388, 32389]),
        ],
        minibosses=[
            dict(key='optimized_memory_probes', objective=648, creatures=[31667, 48826], spells=r'\[DS\] Miniboss - Oculus'),
            dict(key='bio_enhanced_broodmother', objective=387, creatures=[31885], spells=r'\[DS\] Earth Room - Spider'),
            dict(key='fully_optimized_canimid', objective=1876, creatures=[48168], spells=r'\[DS\] Earth Room - Miniboss Canimid'),
            dict(key='logic_guided_rockslide', objective=1877, creatures=[48171], spells=r'\[DS\] Earth Room - Gronyx'),
            dict(key='frost_boulder_avalanche', objective=388, creatures=[31677, 56200], spells=r'\[DS\] Miniboss - Water Room'),
            dict(key='frostbringer_warlock', objective=1882, creatures=[31674], spells=None),
            dict(key='warmonger_agratha', objective=389, creatures=[48295], spells=r'\[DS\] Miniboss - Fire Room'),
            dict(key='warmonger_chuna', objective=1878, creatures=[48916], spells=None),
            dict(key='warmonger_talarii', objective=1879, creatures=[48917], spells=None),
            dict(key='grand_warmonger_targresh', objective=1880, creatures=[48177, 49665], spells=None),
            dict(key='abstract_augmentation_algorithm', objective=1888, creatures=[49985], spells=r'\[DS\] e1888'),
            dict(key='hyper_accelerated_skeledroid', objective=1889, creatures=[48065], spells=r'\[DS\] (Savage Ursine|Furious|Brutal|Power-Infused|Devastation) Skeledroid'),
            dict(key='augmented_herald_of_avatus', objective=1890, creatures=[48374, 48375], spells=r'\[DS\] Miniboss - Augmented Herald'),
        ],
        events=[],
        trash_prefix='[DS] Trash',
        trash_spells=r'\[DS\] Trash',
    ),
    'initialization-core-y83': dict(
        name='Initialization Core Y-83', world=3040, zone=4362, pe=595, size=20,
        entrance=dict(portal_creature=70314, instance_portal_id=202, exit_portal_creature=70392,
                      open_world_spawn={'world_id': 1061, 'world_location2_id': 49911, 'zone': 'Promenade of Ruin (The Defile)',
                                        'position': [4425, -910, -4410], 'label': 'derived: Spell4 79904 Teleport effect target (housing decor portal Q9960); the open-world teleporter is near this point - guess'}),
        encounters=[
            dict(key='prime_evolutionary_operants', name='Prime Evolutionary Operants', order=1, code='e2681', objective=2683,
                 creatures=[50472, 50423, 50979], spells=r'\[IC\] e2681', adds=[50425, 50428, 50746, 61597, 65780, 65932, 70784, 66047]),
        ],
        minibosses=[], events=[],
        trash_prefix='[IC] Trash',
        trash_spells=r'\[IC\] Trash',
    ),
    'redmoon-terror': dict(
        name='Redmoon Terror', world=3032, zone=4353, pe=705, size=20,
        entrance=dict(portal_creature=75506, instance_portal_id=267, exit_portal_creature=75507,
                      open_world_spawn={'world_id': 3519, 'world_location2_id': 53138, 'zone': 'Palaver Point (Map\\MordechaiReturns)',
                                        'position': [715, 0, -962], 'label': 'derived: Spell4 87529 Teleport effect target (housing decor teleport to Palaver Point)'}),
        encounters=[
            dict(key='swabbie_skili', name="Swabbie Ski'Li (the Shredder)", order=1, code='e4558', objective=4558, creatures=[68655],
                 spells=r'\[RMT\] e4558', adds=[68614, 68632, 68633, 68634, 69110, 69111, 69112, 69113, 68515, 68545, 68562, 68564]),
            dict(key='robomination', name='Robomination', order=2, code='Robomination', objective=4549, creatures=[66085, 66083, 66084],
                 spells=r'\[RMT\] Robomination', adds=[]),
            dict(key='engineers', name='Chief Engineer Wilbargh and Head Engineer Orvulgh', order=3, code='e4550', objective=4550,
                 creatures=[65758, 65759], spells=r'\[RMT\] e4550', adds=[66050, 73111, 73112, 73113, 65762, 65765, 68475, 68501, 68530, 68649, 68650, 68820, 68952]),
            dict(key='mordechai_redmoon', name='Mordechai Redmoon', order=4, code='e4554', objective=4554, creatures=[65800],
                 spells=r'\[RMT\] (e4554|Mordechai)', adds=[65846, 65999, 66000, 66056, 66076, 66077, 66079, 66090]),
            dict(key='star_eater', name='Star-Eater the Voracious', order=5, code='e4556', objective=4556, creatures=[72758],
                 spells=r'\[RMT\] e4556', adds=[65808]),
            dict(key='starmap', name='Starmap (Navigation Core)', order=6, code='Starmap', objective=4620, creatures=[73622, 66154, 66165, 66231, 66233, 66234],
                 spells=r'\[RMT\] Starmap', adds=[]),
            dict(key='laveka', name='Laveka the Dark-Hearted', order=7, code='Laveka', objective=4621, creatures=[65997, 65998],
                 spells=r'\[RMT\] Laveka', adds=[]),
        ],
        minibosses=[
            dict(key='chief_warden_lockjaw', objective=4590, creatures=[75214], spells=r'\[RMT\] Miniboss - Warden'),
            dict(key='skooty', objective=4552, creatures=[72872], spells=r'\[RMT\] Miniboss - Skooty'),
            dict(key='thrag', objective=4553, creatures=[72873], spells=r'\[RMT\] Miniboss - Thrag'),
            dict(key='fry_cook_yagar', objective=4592, creatures=[72876], spells=r'\[RMT\] Miniboss - Kitchen'),
            dict(key='mixmaster_kino', objective=4593, creatures=[72875], spells=r'\[RMT\] (Miniboss - Bar|Bar Miniboss)'),
            dict(key='cropper_ghodeke', objective=4594, creatures=[72874], spells=r'\[RMT\] Miniboss - Hydroponics'),
            dict(key='rackmaster_antru', objective=4595, creatures=[72879], spells=r'\[RMT\] Miniboss - CQ [Ii]nterro'),
            dict(key='lootwatcher_korgh', objective=4596, creatures=[72878], spells=r'\[RMT\] Miniboss - CQ Treasure'),
            dict(key='bilgebreath', objective=4597, creatures=[72877], spells=r'\[RMT\] Miniboss - CQ Showers'),
            dict(key='torpedo_bay', objective=4598, creatures=[72880, 72881], spells=r'\[RMT\] Miniboss - Torpedo Bay'),
            dict(key='bridge_officers', objective=4617, creatures=[72884, 72885, 72886, 72887], spells=None),
            dict(key='bonedoctor_muburu', objective=4613, creatures=[72888], spells=r'\[RMT\] Miniboss - Bonedoctor'),
            dict(key='headshrinker_wgasa', objective=4623, creatures=[72889], spells=r'\[RMT\] Miniboss - Headshrinker'),
            dict(key='untombed_horror', objective=4625, creatures=[72890], spells=r'\[RMT\] Miniboss - Untombed Horror'),
            dict(key='tiny', objective=5141, creatures=[72891], spells=r'\[RMT\] Miniboss - Tiny'),
        ],
        events=[
            dict(key='anti_boarding_turrets', objective=4555, creatures=[75645], spells=r'\[RMT\] Trash - Deck'),
        ],
        trash_prefix='[RMT] Trash',
        trash_spells=r'\[RMT\] Trash',
    ),
}


def build(key):
    r = RAIDS[key]
    w = row('World', r['world'])
    pe = row('PublicEvent', r['pe'])
    objs = {o['objective_id']: o for o in objectives(r['pe'])}
    out = {
        '_meta': {'description': '%s: client-derived encounter data. Labels: derived = client tables (row ids given); reference = public record (see docs/raids/%s.md); '
                                 'guess = extrapolation. Not wired into code.' % (r['name'], key),
                  'generated_from': 'wildstar-re/data/DB/*.tbl via tools/tbl_extractor', 'doc': 'docs/raids/%s.md' % key},
        'slug': key, 'name': r['name'], 'type': 'raid', 'group_size': r['size'],
        'world': {'world_id': r['world'], 'asset_path': w['assetPath'], 'world_zone_id': r['zone'], 'flags': w['flags'], 'type': w['type'],
                  'veteran_tier_scaling_type': w['veteranTierScalingType'], 'label': 'derived'},
        'public_event': {'public_event_id': r['pe'], 'name': tx(pe['localizedTextIdName']), 'type': pe['publicEventTypeEnum'], 'label': 'derived'},
        'entrance': {k: v for k, v in r['entrance'].items()},
        'encounters': [], 'minibosses': [], 'events': [], 'trash': [],
        'objectives': list(objs.values()),
    }
    for e in r['encounters']:
        o = objs.get(e['objective'], {})
        out['encounters'].append({
            'key': e['key'], 'name': e['name'], 'order_label': 'reference (see doc)', 'order': e['order'], 'internal_code': e['code'],
            'objective_id': e['objective'], 'spawn': o.get('location'),
            'spawn_label': 'derived: PublicEventObjective.worldLocation2Id; treated as the encounter anchor (boss room centre / pull point) - guess',
            'creatures': [creature_obj(c) for c in e['creatures']],
            'adds': [creature_obj(c) for c in e['adds']],
            'abilities': spells_matching(e['spells']),
        })
    for m in r['minibosses'] + r['events']:
        o = objs.get(m['objective'], {})
        d = {'key': m['key'], 'objective_id': m['objective'], 'objective_text': o.get('text'), 'spawn': o.get('location'),
             'creatures': [creature_obj(c) for c in m['creatures']],
             'abilities': spells_matching(m['spells']) if m['spells'] else []}
        (out['minibosses'] if m in r['minibosses'] else out['events']).append(d)
    for c in T['Creature2']:
        if (c['description'] or '').startswith(r['trash_prefix']):
            out['trash'].append(creature_obj(c['ID']))
    out['trash_abilities'] = spells_matching(r['trash_spells'])
    return out


if __name__ == '__main__':
    import instance_v2  # the one instance data format (F4b)
    d = instance_v2.from_raid(build(sys.argv[1]))
    instance_v2.write(sys.argv[2], d)
    for e in d['encounters']:
        print(e['name'], e.get('location') and e['location']['position'], len(e['abilities']), [c.get('est_max_health') for c in e['creatures']][:3])
    print('minibosses', [(m['key'], len(m['abilities'])) for m in d['minibosses']])
    print('events', [(m['key'], len(m['abilities'])) for m in d['events']])
    print('trash', len(d['trash']), len(d['trash_abilities']))
