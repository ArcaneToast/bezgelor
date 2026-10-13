"""Trash kits of the Siege of Tempest Refuge from the archived Jabbithole ability lists and the client's spell rows (Level 2).

The attackers of both sides have their own Creature2 rows ("Exile Rifleman", "Dominion Rifleman"); the Exile rows have veteran rows (51532-51542), the
Dominion rows have none, so a Dominion creature at the veteran difficulty is the normal row with the veteran page's health (reference) and the veteran
creature level. The page of a creature that was not archived is read from its mirror on the other side (the guides say the kits are shared across
factions, [ML]); the basis says so.
"""
import re

from siege_common import *  # noqa: F401,F403
from siege_common import cname, ids, JH, N, V, vet_of, ph, ab, hazard, nv  # noqa: E402
from crimelords_kits import kit, kit_abilities, spell_meta  # noqa: E402,F401
from crimelords_jh import ABIL  # noqa: E402

# creature -> (page slug, page standing in for it when its own was not archived)
SLUGS = {
    # Dominion attackers (the Exile defend: events 57-66)
    22205: 'dominion-rocket-trooper-23', 22202: 'dominion-rifleman-23', 22162: 'dominion-saboteur-23', 22203: 'dominion-sniper-23',
    22206: 'dominion-specialist-23', 22204: 'dominion-shocktrooper-23', 22161: 'dominion-enforcer-23', 22197: 'dominion-assault-tank-23',
    22198: 'dominion-hellfire-tank-23', 22253: 'dominion-bunker-buster-23', 22247: 'dominion-bomb-guardian-23',
    # Exile attackers (the Dominion defend: events 67-76)
    21499: 'exile-rocket-trooper-23-veteran', 21284: 'exile-rifleman-23', 21292: 'exile-saboteur-23', 21287: 'exile-sniper-23',
    21512: 'exile-specialist-23', 21478: 'exile-shocktrooper-23', 21286: 'exile-enforcer-23', 21496: 'dominion-assault-tank-23',
    21497: 'exile-hellfire-tank-23', 21568: 'exile-bunker-buster-23', 22231: 'exile-bomb-guardian-23',
}
MIRRORED = {21499: 'the Exile Rocket Trooper page that survives is the veteran one', 21496: "the Exile Assault Tank's own page was not archived: the Dominion Assault Tank's (same kit, [ML])"}

# attackers by kind and side: the Exile defend against Dominion units, the Dominion against Exile units
KINDS = {
    'dominion': {'rocket': 22205, 'rifle': 22202, 'saboteur': 22162, 'sniper': 22203, 'specialist': 22206, 'shock': 22204, 'enforcer': 22161, 'assault': 22197,
                 'hellfire': 22198, 'buster': 22253, 'guardian': 22247, 'probe': 47164, 'tankguard': 22726},
    'exile': {'rocket': 21499, 'rifle': 21284, 'saboteur': 21292, 'sniper': 21287, 'specialist': 21512, 'shock': 21478, 'enforcer': 21286, 'assault': 21496,
              'hellfire': 21497, 'buster': 21568, 'guardian': 22231, 'probe': 47163, 'tankguard': 22725},
}
# the faction a creature is spawned with: the attackers are hostile to the defenders' players (Faction2Relationship: NPC faction 170 is the
# Dominion's, 171 the Exile's; the creature rows of both sides carry 171, which is friendly to Exile players, so the spawn names the faction)
ATTACK_FACTION = {'dominion': 170, 'exile': 171}

HELLFIRE_PROBE_CAST = 45840
HELLFIRE_FLAME_SCORCH = 45845


def jh_page(cid):
    """The ability-list page of an attacker, its veteran page if any, and a note when a mirror stands in."""
    slug = SLUGS.get(cid)
    if not slug:
        return None, None, None
    vet = slug + '-veteran' if not slug.endswith('-veteran') else None
    vet = vet if vet in ABIL else None
    return slug, vet, MIRRORED.get(cid)


def page_health(slug):
    """(normal, veteran) health of an archived page pair (the high end of a page; the veteran page when there is one), or None."""
    n = JH.get(slug, (None, None))[1]
    v = JH.get(slug + '-veteran', (None, None))[1] if not slug.endswith('-veteran') else JH.get(slug, (None, None))[1]
    if not n and not v:
        return None
    return n or v, v or n


def health_tuning(cid, slug):
    """The archived health of a creature at both difficulties (reference). The Exile units' pages pool the two levels or were archived once; the Dominion
    counterpart's pages hold the same figures one level each (the Riflemen 29,072 / 67,730 on both sides), so the Dominion page is used for both sides."""
    kind = {v: k for side in KINDS.values() for k, v in side.items()}.get(cid)
    dom = SLUGS.get(KINDS['dominion'].get(kind)) if kind else None
    for s in (dom, slug):
        h = page_health(s) if s else None
        if h:
            return {N: {'health': h[0]}, V: {'health': h[1]}}
    return None


def add_extra_abilities(cid):
    """Abilities the client's spell rows give a creature that its archived page does not list (derived), with the cadence ours (guess)."""
    kind = {v: k for side in KINDS.values() for k, v in side.items()}.get(cid)
    out = []
    if kind == 'hellfire':
        out.append(ab('Hellfire Probes', HELLFIRE_PROBE_CAST, 6000, 16000, 'self',
                      'derived (Spell4 45836 "Hellfire Probe Search" cd 16 s -> 45840 "Hellfire Probe Release") / guess (that it releases two probes each time; the cadence is the spell\'s own cooldown)',
                      'The Hellfire Tank releases Hellfire Probes that run at the defenders and detonate (Hellfire Probe Detonation 45844)',
                      actions=[{'spawn': {'dominion': 47164, 'exile': 47163}['exile' if cid == 21497 else 'dominion'], 'count': 2, 'radius': 6.0, 'tag': 'probes', 'attack': True,
                                'faction': ATTACK_FACTION['exile' if cid == 21497 else 'dominion']}]))
        out.append(ab('Hellfire Flame Scorch', HELLFIRE_FLAME_SCORCH, 11000, 24000, 'random_player',
                      'derived (Spell4 45845: a 5 m circle, 15 s channel, 10 s cooldown, physical damage over time "Hellfire Flame Scorch - Hellfire Tank") / guess (cadence)',
                      'Flames on the ground under a player: the group moves out of the fire', hazard=hazard(linger=15500), jitter=2000))
    if kind == 'saboteur':
        out.append(ab('Saboteur Stab', 29238, 9000, 10000, 'target',
                      'derived (Spell4 29238: cooldown 10 s, physical damage over time, Silence 8 s) / reference ([ML]: saboteurs disable and silence) / guess (first cast)',
                      'A stab that silences', jitter=1500))
    if kind == 'assault':
        out.append(ab('Main Gun Blast', 29266, 4000, 8000, 'random_player',
                      'derived (Spell4 29266 "Tank Gun Blast - Non-Combat": cooldown 4 s, magic damage) / guess (cadence)', 'The tank\'s gun on a player', jitter=1500))
    return out


def trash_kit(cid, **kw):
    slug, vet, note = jh_page(cid)
    if not slug:
        return None
    hp = health_tuning(cid, slug)
    # the Saboteurs are cloaked (Spell4 29232 "Saboteur's Cloak", derived: [ML] stealthed, reference)
    if cid in (KINDS['dominion']['saboteur'], KINDS['exile']['saboteur']):
        kw.setdefault('on_spawn', [{'cast': 29232, 'target': 'self'}])
    k = kit('sg-%d' % cid, re.sub(r'\{[a-z]:[^}]*\}', '', cname(cid)), ids(cid), slug, vet,
            note='Creature2 %d "%s"; ability list: archived Jabbithole page %s (reference)%s; spells and telegraphs from the Spell4 rows (derived); first casts and repeats are ours (guess)'
                 % (cid, re.sub(r'\{[a-z]:[^}]*\}', '', cname(cid)), slug, ('; ' + note) if note else ''),
            extra_abilities=add_extra_abilities(cid), hp=hp, **kw)
    return k


def hp_of(slug):
    """The tuning of a creature from its page (and veteran page) alone, or None."""
    h = page_health(slug)
    return {N: {'health': h[0]}, V: {'health': h[1]}} if h else None
