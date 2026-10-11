DD = 'http://web.archive.org/web/20150419092519/http://www.wildstar-online.com/en/news/2015-04-16-deep-dive-bay-of-betrayal'
QT = 'http://web.archive.org/web/20150523023631/http://queuetimes.com/wildstar-bay-betrayal-walkthrough/'
JH = 'http://web.archive.org/web/20160411151629/http://www.jabbithole.com/public-events/levian-bay-adventure-673'
META = {'name': 'Bay of Betrayal', 'kind': 'adventure', 'level': {'creature_level': 50, 'queue_min': 50},
        'difficulties': {'veteran': {'matching_game_map_id': 86, 'creature_tier': 3, 'note': 'only a "Veteran:" queue exists in the client (derived, MatchingGameMap 86)'}}}
ENTRANCES = [{'label': 'entrance: Star-Comm Basin (not captured)', 'position': [0, 0, 0], 'yaw': 0, 'source': 'guess', 'basis': 'No capture of the entrance; Star-Comm Basin per reference https://wildstaronline-archive.fandom.com/wiki/Adventure. Position unknown (0,0,0 placeholder).'}]
AUTO_SPAWNS = True
SPAWNS = []
ENCOUNTERS = [
    {'id': 'calidor', 'name': 'Calidor Antevian (Security Hub Sigma)', 'creature': {'veteran': 67701}, 'spell_patterns': [r'Calidor'],
     'notes': 'Prime 1,175,000 HP; Variance Protocol (do not interrupt), Point of Division (six interrupts, MoO), Fractured Symmetry (moving pattern, disarm), Siphoning Power (drains four batteries behind a shield) (reference ' + QT + ', http://web.archive.org/web/20160409051249/http://www.jabbithole.com/npcs/calidor-antevian-352-veteran). Wave-grid variant 69135 (derived).'},
    {'id': 'varmintron_gopherzoid', 'name': 'Varmintron and Gopherzoid (Trial of Cunning)', 'creature': {'veteran': 68206}, 'spell_patterns': [r'Varmintron|Gopherzoid|Setpiece 2|Excavation'],
     'notes': 'Burn both, drain the central battery and mind-control both to dig through; The Canimid Express, Eldan Excavation, Whirlwind (reference ' + QT + '). Gopherzoid is 68207 (derived).'},
    {'id': 'rivals', 'name': 'Rival acolyte teams', 'creature': {'veteran': 67574}, 'spell_patterns': [r'Levian Bay Adventure - |\(at\)'],
     'notes': 'AI player teams (Team Alpha, Team Beta); kill the healer first (reference ' + QT + '). Example: Barek the Brick 67574 (derived).'},
    {'id': 'technopathy', 'name': 'Technopathy', 'creature': {'veteran': 67701}, 'spell_patterns': [r'Technopathy|Charging|Power Cell'],
     'notes': 'Instance-only ability: siphon energy from power sources, use it on Eldan tech and augmented creatures (reference ' + DD + ').'},
]
SOURCES = [DD, QT, JH, 'http://web.archive.org/web/20160409025215/http://www.jabbithole.com/zones/bay-of-betrayal-307']
