"""The public event definitions of the Level 2 world bosses (appended to public_event_definitions.json as text, because
that file is hand-formatted and its layout is kept).

Called by wb_scripts.py. An event whose id is already in the file is left as it is.
"""
import json
import re

WHERE = {'metal-maw': 'Deradune, Bloodfire Savannah', 'metal-maw-prime': 'Whitevale, Deepfreeze Containment',
         'scorchwing': "Blighthaven, Scorchwing's Landing", 'dreamspore': 'Ellevar, Glintrock Dale',
         'gargantua': 'The Defile, Promenade of Ruin', 'grendelus': 'Celestion, Grove of the Guardian',
         'king-honeygrave': 'Auroria, Protostar Honeyworks', 'mechathorn': 'Farside, Fatalis Fields',
         'king-plush': "Galeras, King Plush's Kingdom", 'zoetic': 'Wilderrun, The Silent Clearing',
         'tower-engineer-renhakul': 'Arcterra, Winterbone Woods', 'sulak': "Halon Ring, Empyreal's Last Voyage"}


def definition(inst):
    """How the server runs the event: started by the world boss script, its area round the boss (guess), the kill
    objective's unit, the arrival countdown allowed to fail (objective types 0 and 13 of the client table)."""
    e = inst['encounters'][0]
    # The kill objective is type 0 ("Defeat ..."); Renhakul's is type 1 ("Kill ...", 5120). The arrival countdown is the timer
    # objective that is not the Data Cache's hour (Renhakul's is five minutes).
    kills = [o for o in inst['objectives'] if o['type'] == 0] or [o for o in inst['objectives'] if o['type'] == 1]
    kill = kills[0]
    countdowns = [o for o in inst['objectives'] if o['type'] == 13 and isinstance(o.get('timer_ms'), int) and o['timer_ms'] < 3600000]
    countdown = countdowns[0] if countdowns else None
    # Mechathorn's arrival is not a countdown: the script objective 2654 (the six pressure plates), which may fail too.
    plates = (e.get('script') or {}).get('world_boss', {}).get('plates')
    waits = [o['objective_id'] for o in ([countdown] if countdown else [])] + ([plates['objective_id']] if plates else [])
    x, y, z = e['location']['position']
    basis = ("started by the WorldBoss script (docs/world-bosses/%s.md); the area is a 150 m circle round the boss's WorldLocation2 %d "
             "(radius %.0f), widened for the fight and to take in its Progenitor Data Cache (guess); the kill objective %d is the "
             "boss's, the arrival %s may fail without failing the event (derived from the objective types)"
             % (inst['slug'], e['location']['world_location2_id'], e['location']['radius'], kill['objective_id'],
                'countdown %d' % countdown['objective_id'] if countdown else 'wait (the pressure plates, objective %d)' % plates['objective_id']))
    return ('    {\n'
            '      "id": %d,\n'
            '      "name": %s,\n'
            '      "provenance": "guess", "basis": %s,\n'
            '      "start": {"kind": "script"},\n'
            '      "anchor": [%.1f, %.1f, %.1f],\n'
            '      "radius": 150,\n'
            '      "units": [{"objective": %d, "creature_ids": [%d]}],\n'
            '      "may_fail": [%s]\n'
            '    }' % (inst['public_event_ids'][0], json.dumps('%s (%s)' % (inst['name'], WHERE[inst['slug']])), json.dumps(basis),
                       x, y, z, kill['objective_id'], e['creature_id']['normal'], ', '.join(str(w) for w in waits)))


def append_events(path, boss_data, slugs):
    text = open(path).read()
    ids = {int(i) for i in re.findall(r'"id":\s*(\d+),\s*\n\s*"name"', text)}
    new = [definition(i) for i in boss_data['instances'] if i['slug'] in slugs and i['public_event_ids'][0] not in ids]
    if not new:
        return
    end = text.rindex('\n  ]')
    open(path, 'w').write(text[:end] + ',\n' + ',\n'.join(new) + text[end:])
