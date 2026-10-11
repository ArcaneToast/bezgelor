"""Write docs/world-bosses/<slug>.md from world-bosses.json plus hand-written reference notes."""
import sys, json, os

JSON = sys.argv[1]
OUT = sys.argv[2]
S1 = 'http://www.wildstar-online.com/en/news/2015-11-12-world-bosses/ (via web.archive.org)'
S2 = 'https://www.gaiscioch.com/tavern/wildstar_discussion/post_238862.html'
S3 = 'http://dulfy.net/2014/07/24/wildstar-world-boss-raid-attunement-guide/ (archive 20140727195600)'
P = 'https://wildstar.fandom.com/wiki/Patch_'
JH = 'jabbithole.com (archived 2014-15 NPC pages)'

REF = {
 'metal-maw': dict(
    where='Metal Maw\'s Cage, The Bloodfire Savannah, Deradune. Exiles reach it from the leftmost Wilderrun teleporter.',
    where_src=[JH, S2],
    history=['Pre-Reloaded: level 10, Prime "small raid", 1,270,800 HP (%s).' % JH,
             'Reloaded (%s09/29/2015): "No longer uses breath attacks", "Laser field now lasts longer, casts twice in a row, and is more frequent", "Leap attack now triggers an additional damage AE that can be avoided by jumping", "Foot Stomps now targets 5 players with a grenade that spawns an add".' % P],
    strategy='Kill the spawning adds, and jump before the leap lands (%s).' % S2,
    contract='Olyssia Obliteration', achievement='"Metal Maw!"',
    mapping=[('Reckless Bombardment', '40907/40910/40911/40991/40992/41024/63560', '"laser field" (Reloaded note)', 'guess, from the patch wording'),
             ('Thrust Blitz', '40797', '"leap attack" with an extra jumpable AE (Shockwave 80142, ring 10-40)', 'guess'),
             ('Foot Stomp → Drone Missile', '80143/80144 → 80145/80146/80156 (summons Defender Drone 56918)', '"Foot Stomps now targets 5 players with a grenade that spawns an add"', 'derived link (80156 summons 56918); patch reference')],
 ),
 'metal-maw-prime': dict(
    where='Deepfreeze Containment, Augment Facility X426, southern Whitevale ("Heavy Metal Maw" achievement).',
    where_src=['https://wildstar.fandom.com/wiki/Metal_Maw', JH],
    history=['Pre-Reloaded: level 30, 4,158,051 HP (%s).' % JH,
             'Spawn device: a dome and cage (Metal Maw Dome 27292, Dome Controls 27293 "Event Activator", BossCage Walls 34819, Dome Exit 58298). Jabbithole recorded "Activate the console to release Metal Maw". The client objective 578 reads "$(creature=26190) has broken free! Defeat him."'],
    strategy='He becomes untargetable when he flies up to fire lasers (%s).' % S2,
    contract='Alizar Annihilations', achievement='"Heavy Metal Maw" (25 points)',
    mapping=[('Reckless Plasma Barrage → Astro Drop', '66606-66611/66651-66653', 'airborne laser phase (untargetable)', 'guess, from the strategy text and the ModifyCreatureFlags/UnitStateSet effects on 66653')],
 ),
 'kraggar': dict(
    where='Rockridge Hollow, Algoroc, just outside Thayd\'s northern gate. Dominion come from the north-west corner of Galeras.',
    where_src=[JH, S2, S3],
    history=['Pre-Reloaded: level 11, 1,371,100 HP.',
             '%s07/01/2014: "failure time removed so that he will remain up until defeated or 1 week has passed at which time he will reset"; Dominion can now take part.' % P,
             '%s03/17/2015: damage retuned for the Scalable Creature system.' % P],
    strategy='Some of his attacks kill a level 50 quickly, so dodge; "stay out of the red" (%s, %s).' % (S3, S2),
    contract='Alizar Annihilations', achievement='"Crushing Kraggar" (10 points), title "The Rock Climber"',
    mapping=[('Earthquake escalation', '66694 Micro Quake → 83056 Earthquake → 83057 Mega Quake → 83058 Giga Quake ("Phase 1"-"Phase 4" in the descriptions)', 'four phases', 'derived; the thresholds are a guess (75/50/25%)')],
 ),
 'king-honeygrave': dict(
    where='North-east corner of Auroria, Protostar Honeyworks. Take the rightmost Wilderrun teleporter and walk west.',
    where_src=['https://wildstar.gamepedia.com/King_Honeygrave (archive 20140917)', S2],
    history=['Pre-Reloaded: level 19, 2,544,921 HP, IAR 12.', 'At launch he reset mid-fight, so he was "always up" (%s).' % S3,
             '%s09/29/2015: "Will no longer leave his encounter space".' % P],
    strategy='He goes invulnerable to heal; kill the healing hives during those phases (%s).' % S2,
    contract='Olyssia Obliteration', achievement='"Hail to the Honey King"',
    mapping=[('Shielding Swarm (heal phase)', '41467 (UnitStateSet, 180s channel) + Buzzbing Hive 29689/39458', 'invulnerable heal phase; kill the hives (Hive Death Knockback 83337)', 'derived spells; reference behaviour')],
 ),
 'dreamspore': dict(
    where='Glintrock Dale, Larallen Highlands, on the north island of Ellevar, reached through a tunnel. Take the centre Wilderrun teleporter.',
    where_src=['https://wildstar.fandom.com/wiki/Hoarding_Stemdragon', S2, S3],
    history=['Formerly **Hoarding Stemdragon**: level 10, about 1.27M HP, IAR 12.', '%s09/29/2015: "Hoarding Stemdragon has been renamed to Dreamspore… The encounter has received a major update".' % P],
    strategy='Avoid the carrot-like hallucinations caused by its spores (%s).' % S2,
    contract='Olyssia Obliteration', achievement='"Post-Emergent"',
    mapping=[('Psychotropic Spores → Impossibly Large Vegetable', '63652/63653; hallucination creature 57055; Carrot Crush 80083, Veggie Dash 80088/80089', '"carrot hallucinations"', 'derived chain; reference behaviour')],
 ),
 'grendelus': dict(
    where='South-east Celestion, behind Camp Viridian, at Exo-Site N22 ("Grove of the Guardian").',
    where_src=[S3, S2],
    history=['Pre-Reloaded: level 11, 1,371,100 HP.', '%s03/30/2016: Scorching Beam impact VFX fixed.' % P],
    strategy='Interrupt his bomb immediately (%s).' % S2,
    contract='Alizar Annihilations', achievement='"Ganking Grendy" (10 points), title "The Giant Slayer"',
    mapping=[('"bomb"', '63364/63450 Augmentation Bomb (summons 57006) → 63431 Augmentation Explosion (15s cast)', 'interrupt the bomb', 'guess: the only bomb spell; its 15s cast fits "interrupt immediately"')],
 ),
 'zoetic': dict(
    where='Northern Wilderrun, The Silent Clearing, next to the Sanctuary of the Swordmaiden entrance.',
    where_src=[S3, '%s09/29/2015' % P],
    history=['Pre-Reloaded: level 40, 5,760,045 HP. No map icon; players killed a ring of 12 stone "Primal Sacrifices" to summon him (nf-worlddb has those 12 spawns around Zoetic\'s Essence 51100 at (1090.1, -694.2, -3595.4)).',
             '%s09/29/2015: "Primal Sacrifices are no longer required"; always level 50.' % P],
    strategy='Called the hardest world boss and often skipped (%s).' % S2,
    contract='Olyssia Obliteration', achievement='-',
    mapping=[('Flash Flood', '48128 base (circle r12 + ring 50-65) → 12 directional wave proxies (30° steps, 48120-48138/82476-82478)', 'water waves', 'derived')],
 ),
 'mechathorn': dict(
    where='Fatalis Fields, Farside, near Touchdown Site Bravo and the crashed meteoroid in the centre of the map.',
    where_src=[S2, JH],
    history=['Formerly the **Defensive Protocol Unit**: level 35, 4,749,947 HP. Public event 586 required standing on 6 points (client objective 2654 "Stand on all 6 pressure plates"). Achievement "There is No Moon…", title "The Defiant".',
             '%s09/11/2014: no longer despawns one minute after spawning. %s11/01/2017: fixed Mechathorn not spawning.' % (P, P)],
    strategy='"An Augmented stemdragon" (%s).' % S2,
    contract='Lunar Liquidation', achievement='(DPU) "There is No Moon…"',
    mapping=[('Pressure plates', 'objective 2654 (count 6) gates the kill objective 2655', 'defence-system bypass before the fight', 'derived')],
 ),
 'king-plush': dict(
    where='South-east Galeras ("King Plush\'s Kingdom"), reached through the lower Falkrin camp and a dust devil. Replaced Doomthorn in Reloaded.',
    where_src=[S2, '%s09/29/2015' % P],
    history=['New in Reloaded (%s09/29/2015): "a swank dust devil in Galeras potentially leading to a showdown with a deadly plushie-obsessed Murgh". %s12/06/2017: King Plush decor.' % (P, P),
             'S2 calls him a Falkrin; the patch notes say Murgh.'],
    strategy='Jump before his air attack lands (%s).' % S2,
    contract='Alizar Annihilations', achievement='-',
    mapping=[('"air attack"', '82499 King Crusher (14s cast, damage + forced move)', 'jump before it lands', 'guess')],
 ),
 'gargantua': dict(
    where='The Defile, Promenade of Ruin, west of the transport arrival point, past a Dominion base (PvP flag risk).',
    where_src=[S2],
    history=['Level 50 already in Drop 4/5 (9,659,957 HP); quests "A Gargantuan Task [GROUP 20+]" (daily from %s12/16/2014) and "Shirts vs. Strains". Listed as "New!" in the Nov 2015 post.' % P,
             '%s09/29/2015: Lethargic debuff fixed. %s02/24/2016: "Cramped Containment" achievement fixed.' % (P, P)],
    strategy='Kill the centre of his bubble and dodge his slow effect (%s).' % S2,
    contract='Lunar Liquidation', achievement='"Cramped Containment"',
    mapping=[('bubble', '82916 Contaminated Containment (30s cast, circle r80) + Containment Vein 71976 / Barrier 71978', 'kill the centre (Vein)', 'guess'),
             ('slow', '82929 Lethargic (Snare) / 82974 Lethargy (circle r60); Shake It Off 82965', 'dodge the slow', 'derived')],
 ),
 'scorchwing': dict(
    where='Scorchwing\'s Landing, north-west of the Blighthaven arrival point, through an underground teleporter tunnel. Avoid the Nursery.',
    where_src=[JH, S2, S3],
    history=['Added in Drop 1 ("The Strain"): level 50, 12,500,000 HP. Respawned about every 90 minutes pre-Reloaded (%s).' % S3,
             'Egg/Hatching and Molten phases (%s09/11/2014, 02/04/2015). Scorchlings became 5-man creatures on 09/29/2015.' % P],
    strategy='Feed him the "Scorchwing Feast" yetis (the Breakfast/Brunch/Lunch/Dinner/Feast creatures).',
    contract='Lunar Liquidation', achievement='-',
    mapping=[('Hatching phase', '70074 Hatching (60s cast, Disguise), 70096 Summon Guardians (59738/59744), 70097 Regenerating Presence', 'egg phase', 'derived; reference phase names'),
             ('Molten phase', '70126 Molten', 'damageable during Molten (09/11/2014)', 'derived; reference')],
 ),
 'sulak': dict(
    where='Halon Ring, The Borellian Cluster, "Empyreal\'s Last Voyage".',
    where_src=['client data only'],
    history=['Not in the official Nov 2015 list. The localized text has a "World Boss: Sulak the Xenophage" achievement. The kill objective (3191) references creature 44661 ("[ZONE BOSS] … Halon Ring - Tract 1 - World Boss").'],
    strategy='-', contract='-', achievement='"World Boss: Sulak the Xenophage"',
    mapping=[('Mutant crew', '84102 Binding, 84090 Mutant Bloom, 84291 Pheromones, 84393 Mutagenic Resurrection (Mutated Ship Captain)', 'crew adds', 'derived')],
 ),
 'tower-engineer-renhakul': dict(
    where='Arcterra (world 3335), near Shiverskull Tower: "the master architect of Shiverskull Tower and servant to the Osun of Bor Milug".',
    where_src=['%s05/04/2016' % P, '%s06/07/2016' % P],
    history=['A 2016 Arcterra world boss that can be force-spawned with Progenitor Access Particles; a "World Boss Cache" spawns on his kill (06/07/2016). He got 40 free PAPs during the Boss Hunter event (05/04/2016).',
             'Client: his "is coming" countdown is 300000 ms, not 120000 like the others.'],
    strategy='-', contract='-', achievement='-', mapping=[],
 ),
}


def fmt_pos(l):
    return '(%.1f, %.1f, %.1f)' % tuple(l['position']) if l else '?'


def main():
    d = json.load(open(JSON))
    for b in d['world_bosses']:
        r = REF[b['slug']]
        bl = b['boss_location']; dc = b['data_cache']
        zones = ' < '.join('%s (%d)' % (z['name'] or '?', z['world_zone_id']) for z in b['zones'])
        L = []
        L.append('# %s\n' % b['name'])
        L.append('World boss. Labels: **derived** = client tables, **reference** = public record (URL), **guess** = extrapolation. See [the raids README](../raids/README.md). Data: `apps/bezgelor_data/priv/data/instances/world-bosses.json` (slug `%s`).\n' % b['slug'])
        L.append('## Summary\n')
        L.append('| | | Label |\n|---|---|---|')
        pe = b['public_event']
        L.append('| Public event | **%d** "%s" (min level %d, flags %d, reward rotation %d) | derived (PublicEvent %d) |' % (pe['public_event_id'], pe['name'], pe['min_player_level'], pe['flags'], pe['reward_rotation_content_id'], pe['public_event_id']))
        L.append('| World | %d `%s` | derived |' % (b['world']['world_id'], b['world']['asset_path']))
        L.append('| Zone | %s | derived (WorldZone) |' % zones)
        L.append('| Boss location | WorldLocation2 %s %s, radius %s | derived |' % (bl['world_location2_id'] if bl else '?', fmt_pos(bl), bl['radius'] if bl else '?'))
        L.append('| Location (public record) | %s | reference: %s |' % (r['where'], '; '.join(r['where_src'])))
        L.append('| Boss creature | %d "%s" (%s, tier %d, level %s) | derived (Creature2) |' % (b['boss']['creature_id'], b['boss']['name'], b['boss']['difficulty'], b['boss']['tier_id'], b['boss']['level'][1]))
        L.append('| Est. health | %s | guess (level 50 base x difficulty x tier x archetype) |' % ('{:,}'.format(b['boss'].get('est_max_health', 0))))
        if b['respawn_controller']:
            L.append('| Respawn controller | %d "%s" (%s) | derived |' % (b['respawn_controller']['creature_id'], b['respawn_controller']['name'], b['respawn_controller']['internal']))
        L.append('| Progenitor Data Cache | creature 71753 at %s; **%s Progenitor Access Particles** (item 81325) force-spawn the boss; resets for **%s ms** (1 h) after a kill | derived (PublicEventObjective type 7/13) |' % (fmt_pos(dc['location']), dc['summon_count'], dc['reset_timer_ms']))
        L.append('| Arrival countdown | %s ms ("%s is coming…") | derived; the 2-minute value was normalized on 12/09/2015, reference: %s12/09/2015 |' % (b['arrival_countdown_ms'], b['name'], P))
        L.append('| Natural respawn | 1-2 days after a kill (post-Reloaded) | reference: %s |' % S1)
        L.append('| Group | balanced for 20: 1-2 tanks, 2-3 healers, the rest DPS; no hard limit | reference: %s |' % S1)
        L.append('| Contract / achievement | %s / %s | reference: %s |' % (r['contract'], r['achievement'], S2))
        L.append('')
        L.append('## History\n')
        for h in r['history']:
            L.append('- %s (reference)' % h)
        L.append('')
        L.append('## Strategy (reference)\n\n%s\n' % r['strategy'])
        L.append('## Abilities (derived)\n')
        L.append('Spell4 rows whose internal description names this boss. Telegraph params follow NF `Telegraph.cs`: circle [radius]; cone [inner, radius, angle]; rect/square [half-width, height, length]; ring [inner, outer].\n')
        L.append('| Ability | Spell4 | Telegraph | Timing | Internal / effects |\n|---|---|---|---|---|')
        for a in b['abilities']:
            tel = '; '.join('%s%s%s' % (t['shape'], t['params'][:3], (' %d-%dms' % tuple(t['time_ms'])) if 'time_ms' in t else '') for t in a.get('telegraphs', [])[:2])
            if len(a.get('telegraphs', [])) > 2:
                tel += ' (+%d)' % (len(a['telegraphs']) - 2)
            tm = []
            if 'cast_ms' in a: tm.append('cast %.1fs' % (a['cast_ms'] / 1000))
            if 'channel_ms' in a: tm.append('channel %.0fs' % (a['channel_ms'] / 1000))
            if 'cooldown_ms' in a: tm.append('cd %.0fs' % (a['cooldown_ms'] / 1000))
            eff = ', '.join(a.get('effects', []))
            if a.get('cc'): eff += '; CC ' + '/'.join(map(str, a['cc']))
            if a.get('summons'): eff += '; summons ' + ','.join(map(str, a['summons']))
            L.append('| %s | %d | %s | %s | %s — %s |' % (a['name'], a['spell4_id'], tel or '-', ', '.join(tm) or '-', a['internal'].replace('|', '/'), eff))
        if not b['abilities']:
            L.append('| (none found by name) | - | - | - | - |')
        L.append('')
        if r['mapping']:
            L.append('## Mapping public-record mechanics to spells\n')
            L.append('| Mechanic | Spell4 / creature | Public description | Label |\n|---|---|---|---|')
            for m in r['mapping']:
                L.append('| %s | %s | %s | %s |' % m)
            L.append('')
        if b['adds']:
            L.append('## Adds and helpers (derived)\n')
            for a in b['adds']:
                L.append('- %d "%s": %s (%s)' % (a['creature_id'], a['name'], a['internal'], a['difficulty']))
            L.append('')
        L.append('## Implementation notes\n')
        L.append('- Drive it with public event %d. Objectives: %s.' % (pe['public_event_id'], '; '.join('%d type %d "%s"%s' % (o['objective_id'], o['type'], o['text'][:60], (' %dms' % o['timer_ms']) if 'timer_ms' in o else '') for o in b['objectives'])))
        L.append('- State machine (**guess**, built from the objective types): `idle (respawn timer 24-48h)` or `cache filled (75 PAP)` → `arrival countdown` → `active (kill objective)` → `defeated` → `cache reset 1h` → idle. Pick the natural respawn uniformly in 24-48h, from the official "1-2 days".')
        L.append('- Spawn the boss at the boss location above and the Data Cache at its location. Open tagging and reward bags for all participants (%s10/21/2015).' % P)
        L.append('- Ability cadences aren\'t published. Start with the cast times above and **guess** cooldowns of 15-30s for single-target abilities and 45-60s for raid-wide ones.\n')
        L.append('## Open questions\n\n- Ability cooldowns and phase thresholds.\n- Exact natural respawn distribution.\n- Loot tables (not in client data).\n')
        open(os.path.join(OUT, b['slug'] + '.md'), 'w').write('\n'.join(L))
        print('wrote', b['slug'])


main()
