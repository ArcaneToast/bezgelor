import json
p = __import__('os').path.join(__import__('os').path.dirname(__import__('os').path.abspath(__file__)), '..', '..', 'apps/bezgelor_data/priv/data/instances/world-bosses.json')
d = json.load(open(p))
S1 = 'http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ (via web.archive.org)'
S2 = 'https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html'
contract = {'metal-maw': 'Olyssia Obliteration', 'king-honeygrave': 'Olyssia Obliteration', 'dreamspore': 'Olyssia Obliteration', 'zoetic': 'Olyssia Obliteration',
            'kraggar': 'Alizar Annihilations', 'grendelus': 'Alizar Annihilations', 'king-plush': 'Alizar Annihilations', 'metal-maw-prime': 'Alizar Annihilations',
            'scorchwing': 'Lunar Liquidation', 'gargantua': 'Lunar Liquidation', 'mechathorn': 'Lunar Liquidation'}
import sys  # noqa: E402
sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
import instance_v2  # noqa: E402  (the one instance data format, F4b)
for b in d['instances']:
    off = b['slug'] in contract
    r = {'natural_respawn_hours': {'min': 24, 'max': 48, 'label': 'reference' if off else 'guess (applies the official rule)', 'source': S1},
         'group': {'text': 'balanced for 20: 1-2 tanks, 2-3 healers, rest DPS; no hard limit', 'label': 'reference', 'source': S1},
         'tagging': {'text': 'open tagging; reward bags for all participants', 'label': 'reference', 'source': 'https://wildstar.fandom.com/wiki/Patch_10/21/2015'},
         'in_official_2015_list': off}
    if off:
        r['contract'] = {'name': contract[b['slug']], 'label': 'reference', 'source': S2}
    b['reference'] = instance_v2.norm_label(r)
d['meta']['state_machine_guess'] = 'idle (24-48h) or cache filled (75 PAP) -> arrival countdown -> active -> defeated -> cache reset 1h -> idle'
instance_v2.write(p, d)
print('ok')
