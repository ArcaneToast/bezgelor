"""Facts read from Dulfy's guides and patch notes (archived copies), as a curated list.

Each entry names the fact, gives its value, and carries an `anchor`: a regular expression that must match the
normalised text of the cached page. `build()` drops an entry whose anchor is not found, so a fact is only kept
when the page we cite really says it. No page text is stored, only the number and what it is a number of.

Dulfy's WildStar guides date from July 2014 (game build "Drop 1", the Strain update, 1.0.9); the veteran dungeon
numbers are for level-50 veteran mode.
"""
import glob
import html
import os
import re

import gt_common as g

DULFY = 'Dulfy (dulfy.net), WildStar guide author; pages as archived by the Internet Archive Wayback Machine'
GV_DULFY_STL = 'Drop 1 (Strain), guide of 2014-07-07, veteran mode'
GV_DULFY_KV = 'Drop 1 (Strain), guide of 2014-07-13, veteran mode'
GV_WB = 'Drop 1 (Strain), guide of 2014-07-24'

FANDOM = 'WildStar wiki patch note page (wildstar.fandom.com), as archived by the Internet Archive Wayback Machine'

# page id -> (cache dir, URL, source name, game version)
PAGE_META = {
    'stormtalons-lair-veteran': ('dulfy', 'http://dulfy.net/2014/07/07/wildstar-veteran-stormtalons-lair-dungeon-guide/', DULFY, GV_DULFY_STL),
    'kel-voreth-veteran': ('dulfy', 'http://dulfy.net/2014/07/13/wildstar-veteran-kel-voreth-dungeon-guide/', DULFY, GV_DULFY_KV),
    'world-boss-attunement': ('dulfy', 'http://dulfy.net/2014/07/24/wildstar-world-boss-raid-attunement-guide/', DULFY, GV_WB),
    'loot-changes-group-content': ('dulfy', 'http://dulfy.net/2014/07/19/wildstar-carbine-explains-recent-loot-changes-to-group-content', DULFY, 'Drop 1 (Strain), as of 2014-07-19'),
    'patch-2014-07-16': ('dulfy', 'http://dulfy.net/2014/07/16/wildstar-july-16-patch-notes', DULFY, 'Drop 1 (Strain), patch of 2014-07-16'),
    'patch-2014-07-01-strain': ('dulfy', 'http://dulfy.net/2014/07/01/wildstar-patch-1-0-9-strain-update-notes', DULFY, 'Drop 1 (Strain), patch 1.0.9 of 2014-07-01'),
    'redmoon-terror': ('fandom', 'https://wildstar.fandom.com/wiki/Redmoon_Terror', FANDOM, 'Redmoon Rising (1.6.0), wiki article of 2016-08-18'),
    'patch-2016-08-31': ('fandom', 'https://wildstar.fandom.com/wiki/Patch_08/31/2016', FANDOM, 'Redmoon Rising, patch of 2016-08-31'),
    'patch-2016-09-14': ('fandom', 'https://wildstar.fandom.com/wiki/Patch_09/14/2016', FANDOM, 'Redmoon Rising, patch of 2016-09-14'),
    'patch-2016-11-16': ('fandom', 'https://wildstar.fandom.com/wiki/Patch_11/16/2016', FANDOM, 'Redmoon Mutiny (1.6.3), patch of 2016-11-16'),
    'patch-2017-03-08': ('fandom', 'https://wildstar.fandom.com/wiki/Patch_03/08/2017', FANDOM, 'final live build, patch of 2017-03-08'),
    'patch-2015-09-29-reloaded': ('fandom', 'https://wildstar.fandom.com/wiki/Patch_09/29/2015', FANDOM, 'Reloaded (Drop 6), patch of 2015-09-29'),
    'initialization-core-y83': ('fandom', 'https://wildstar.fandom.com/wiki/Initialization_Core_Y-83', FANDOM, 'Invasion: Nexus (Drop 5), wiki article (stub) of 2022-07-07'),
    'patch-2015-05-05': ('fandom', 'https://wildstar.fandom.com/wiki/Patch_05/05/2015', FANDOM, 'Invasion: Nexus (Drop 5), patch of 2015-05-05'),
    'patch-2015-06-02': ('fandom', 'https://wildstar.fandom.com/wiki/Patch_06/02/2015', FANDOM, 'Drop 5, patch of 2015-06-02'),
    'patch-2015-06-23': ('fandom', 'https://wildstar.fandom.com/wiki/Patch_06/23/2015', FANDOM, 'Drop 5, patch of 2015-06-23'),
    'patch-2015-10-21': ('fandom', 'https://wildstar.fandom.com/wiki/Patch_10/21/2015', FANDOM, 'Reloaded (Drop 6), patch of 2015-10-21'),
    'patch-2016-11-09': ('fandom', 'https://wildstar.fandom.com/wiki/Patch_11/09/2016', FANDOM, 'Redmoon Mutiny era, patch of 2016-11-09'),
}

# (page id, instance slug, subject name, kind, value, unit, anchor, note)
GUIDE = [
    # --- Stormtalon's Lair, veteran ---------------------------------------------------------------
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Blade-Wind the Invoker', 'health', 1000000, 'hp', r'HP: 1 million for the Invoker', 'rounded ("1 million")'),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Thundercall Channeler', 'health', 378000, 'hp', r'378k for the Channeler', ''),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Blade-Wind the Invoker', 'interrupt_armor', 2, 'count', r'Interrupt armor: 2 but his casts are timed to be in group of 3', 'Thunder Cross; casts come in groups of three, so nine interrupts'),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Blade-Wind the Invoker', 'cast_ms:Thunder Cross', 1500, 'ms', r'very quick 1\.5s cast', ''),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Blade-Wind the Invoker', 'phase_boundary_pct', 55, 'percent', r'Phase 1 \(100 to 55%\)', 'phase 1 ends and phase 3 starts at 55% health'),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Aethros', 'health', 1000000, 'hp', r'HP: 1 million for Aethros', 'rounded'),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Gust of Aethros', 'health', 160000, 'hp', r'160k for the Gusts', 'the three adds of Air Shift'),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Aethros', 'interrupt_armor', 3, 'count', r'Interrupt armor: 3 during Tempest', 'Tempest'),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Aethros', 'cast_ms:Tempest', 15000, 'ms', r'Tempest cast \(15s, 3 interrupt armor\)', 'unless interrupted the party wipes'),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Aethros', 'damage:Torrent', 20000, 'hp', r'can hit for 20k damage', 'a missed Torrent circle'),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Stormtalon', 'health', 1100000, 'hp', r'HP: 1\.1 million', ''),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Stormtalon', 'interrupt_armor', 4, 'count', r'Interrupt armor: 4 during Static Wave', 'Static Wave'),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Stormtalon', 'ability_at_pct:Static Wave', [87, 61], 'percent', r'Static Wave occurs roughly at 87% and 61%', 'roughly'),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Stormtalon', 'ability_at_pct:Eye of the Storm', [55, 30, 5], 'percent', r'roughly at 55%\. It will reoccur again at 30% and then 5%', 'roughly'),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Overseer Drift-Catcher', 'interrupt_armor', 2, 'count', r'Gust Convergence \(2s cast, 2 Interrupt armor\)', 'Gust Convergence, a 2 s cast; summons adds of 79k HP each'),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Overseer Drift-Catcher', 'health:adds', 79000, 'hp', r'three adds with 79k HP each', ''),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Thundercall Storm-Watcher', 'interrupt_armor', 1, 'count', r'Storm-Watcher.{0,200}has 1 interrupt armor', ''),
    ('stormtalons-lair-veteran', 'stormtalons-lair', 'Thundercall Storm-Weaver', 'interrupt_armor', 2, 'count', r'He has 2 interrupt armor and an ability called Conduction', 'Conduction'),
    # --- Ruins of Kel Voreth, veteran -------------------------------------------------------------
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Grond the Corpsemaker', 'health', 1000000, 'hp', r'Grond the Corpsemaker HP: 1 Million', 'rounded'),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Grond the Corpsemaker', 'interrupt_armor', 4, 'count', r'Interrupt Armor: 4 so you will need 5 interrupts', 'Thrash (1.0 s cast, 5.5 s channel)'),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Darkwitch Gurka', 'health', 626000, 'hp', r'Darkwitch Gurka \(Optional\) HP: 626k', 'optional boss'),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Darkwitch Gurka', 'interrupt_armor', 4, 'count', r'Interrupt Armor: 4 during Blinding Dark', 'Blinding Dark, a 4.0 s cast at low health (< 30%)'),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Slavemaster Drokk', 'health', 1200000, 'hp', r'Slavemaster Drokk HP: 1\.2 Million', 'rounded'),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Slavemaster Drokk', 'interrupt_armor', 2, 'count', r'Interrupt Armor: 2 during Suppression Wave', 'Suppression Wave, a 1.5 s cast'),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Slavemaster Drokk', 'phase_boundaries_pct', [83, 63, 43, 25], 'percent', r'Phase 1 \(100-83%\)', 'phase 1 to 83%, phases 3, 5, 6 at 83, 63, 43; the guide gives 43-25% for phase 6'),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Forgemaster Trogun', 'health', 1200000, 'hp', r'Forgemaster Trogun HP: 1\.2 Million', 'rounded'),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Forgemaster Trogun', 'interrupt_armor', 4, 'count', r'Interrupt Armor: 4 during Volcanic Strike', 'Volcanic Strike'),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Forgemaster Trogun', 'phase_boundary_pct', 50, 'percent', r'Phase 1 \(100-50%\)', 'phase 2 at about 50%'),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Blood Pit Gladiator', 'interrupt_armor', 2, 'count', r'Blood Pit Gladiator: 2 Interrupt armor', ''),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Blood Pit Necromancer', 'interrupt_armor', 3, 'count', r'Blood Pit Necromancer: 3 Interrupt armor', ''),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Enslaved Protector', 'interrupt_armor', 4, 'count', r'Enslaved Protector: 4 Interrupt armor', ''),
    ('kel-voreth-veteran', 'ruins-of-kel-voreth', 'Enslaved Augmentor', 'interrupt_armor', 2, 'count', r'Enslaved Augmentor have 2 interrupt armor', ''),
    # --- patch note facts about one creature ----------------------------------------------------------
    ('patch-2015-09-29-reloaded', 'sanctuary-of-the-swordmaiden', 'Rayna Darkspeaker', 'aggro_radius_m', 20, 'metres', r'Rayna Darkspeaker.{0,400}Reduced aggro radius to 20m', 'a developer-stated aggro radius for a dungeon boss ("Reduced aggro radius to 20m"); the value before is not given'),
    ('patch-2015-09-29-reloaded', 'ruins-of-kel-voreth', 'The Ruins of Kel Voreth', 'dungeon_level', 25, 'level', r'Voreth Darkwitch casts Impending Doom.{0,200}Is now a level 25 dungeon', 'Reloaded re-levelled the dungeon (it was level 20 before, the level archived Jabbithole pages show)'),
    ('patch-2015-09-29-reloaded', 'sanctuary-of-the-swordmaiden', 'Sanctuary of the Swordmaiden', 'dungeon_level', 40, 'level', r'Moldwood Crawlers and Moldwood Skurge Slashers.{0,800}\(Normal\) Is now a level 40 dungeon', 'Reloaded, normal mode'),
    ('patch-2015-09-29-reloaded', None, 'Metal Maw', 'world_boss_level', 50, 'level', r'Metal Maw is now a level 50 encounter', 'Reloaded brought the world bosses to level 50'),
    # --- Redmoon Terror (raid, level 50, 20 players; the wiki article is a stub) ------------------------------------
    ('redmoon-terror', 'redmoon-terror', 'Redmoon Terror', 'raid_size', 20, 'players', r'Player limit 20', 'wiki infobox'),
    ('redmoon-terror', 'redmoon-terror', 'Redmoon Terror', 'level', 50, 'level', r'Level 50 Player limit', 'wiki infobox'),
    ('redmoon-terror', 'redmoon-terror', 'Laveka the Dark-Hearted', 'final_boss', 'Laveka', 'name', r'End boss Laveka', 'wiki infobox: the raid\'s end boss'),
    ('redmoon-terror', 'redmoon-terror', 'Redmoon Terror', 'encounters', ["Swabbie Ski'li", 'The Robomination', 'Redmoon Engineers', 'Mordechai Redmoon', 'Star-Eater the Voracious', 'Navigation Core', 'Laveka'], 'names',
     r"Swabbie Ski'li The Robomination Redmoon Engineers Mordechai Redmoon Star-Eater the Voracious Navigation Core Laveka", 'the wiki lists seven encounters in this order'),
    ('patch-2016-11-16', 'redmoon-terror', 'Redmoon Terror', 'phase_2_bosses', 3, 'bosses', r'three new challenging boss encounters', 'Redmoon Mutiny: "a dozen mini-bosses, three new challenging boss encounters" (Star-Eater, the Navigation Core, Laveka)'),
    ('patch-2016-08-31', 'redmoon-terror', 'Mordechai Redmoon', 'behaviour:elevator', 'the elevator can still be called after the event is over', 'text', r"Players will still be able to call Mordechai's elevator after the event is over", 'patch note'),
    ('patch-2016-08-31', 'redmoon-terror', 'Mordechai Redmoon', 'behaviour:lost_hand_death', "Mordechai's Lost Hand explodes into meat and goo upon death", 'text', r"Mordechai's Lost Hand now explodes into meat and goo upon death", 'patch note (cosmetic)'),
    ('patch-2016-09-14', 'redmoon-terror', 'Robomination', 'behaviour:sky_is_falling', 'The Sky is Falling is cleaned up when the Robomination burrows', 'text', r"The Sky is Falling will properly clean up when Robomination burrows", 'patch note: the midphase burrow ends the falling-junk telegraphs'),
    # --- Initialization Core Y-83 (raid, level 50, 20 players, one encounter) -------------------------------
    ('initialization-core-y83', 'initialization-core-y83', 'Initialization Core Y-83', 'raid_size', 20, 'players', r'Player limit 20', 'wiki infobox'),
    ('initialization-core-y83', 'initialization-core-y83', 'Initialization Core Y-83', 'level', 50, 'level', r'Level 50 Player limit', 'wiki infobox'),
    ('initialization-core-y83', 'initialization-core-y83', 'Initialization Core Y-83', 'location', 'The Defile', 'name', r'Location The Defile', 'wiki infobox: the raid is entered from The Defile (Southern Grimvault)'),
    ('initialization-core-y83', 'initialization-core-y83', 'Prime Evolutionary Operants', 'final_boss', 'Prime Evolutionary Operants', 'name', r'End boss Prime Evolutionary Operants', 'wiki infobox: the raid\'s end boss'),
    ('initialization-core-y83', 'initialization-core-y83', 'Initialization Core Y-83', 'bosses', 1, 'bosses', r'It has one boss', 'wiki: "a 20-man raid ... It has one boss"'),
    ('patch-2015-05-05', 'initialization-core-y83', 'Prime Evolutionary Operants', 'behaviour:coating_health', 'Disintegration Resistant Coating (hard mode) raised to +60% health, up from +30%: each Operant ~24m health in hard mode', 'text',
     r'Increased the health gain of Disintegration Resistant Coating \(hard mode\) to 60%, up from 30%\. This results in each Operant having ~24m health in hard mode', 'patch note; the same figure Jabbithole records as the upper health (23,941,696)'),
    ('patch-2015-05-05', 'initialization-core-y83', 'Prime Evolutionary Operants', 'behaviour:transmission_purge', 'Compromised Circuits are purged at the beginning of Transmission', 'text',
     r'Compromised Circuits are now purged at the beginning of Transmission', 'patch note: stops Nanostrain Infusion stacking during the transition'),
    ('patch-2015-05-05', 'initialization-core-y83', 'Prime Evolutionary Operants', 'behaviour:fallout_maze', 'Fallout is a maze of telegraphs; it no longer stacks, so only one maze is active during a transition', 'text',
     r"Fallout no longer stacks improperly\. This should prevent multiple 'maze' telegraphs", 'patch note'),
    ('patch-2015-05-05', 'initialization-core-y83', 'Prime Evolutionary Operants', 'behaviour:radiation_bath_removes_incubation', 'the damage portion of Radiation Bath also removes Strain Incubation; its other telegraphs are beneficial and work like the centre', 'text',
     r'Converted the damage portion of Radiation Bath to also remove Strain Incubation', 'patch note'),
    ('patch-2015-06-02', 'initialization-core-y83', 'Prime Evolutionary Operants', 'behaviour:incubation_clears_at_transmission', 'Strain Incubation clears at the start of the Mass Transmission phase and Sternum Busters spawn when it is cleared', 'text',
     r'Strain Incubation now clears at the start of the Mass Transmission phase\. Sternum Busters now spawn when Strain Incubation is cleared due to a Transmission', 'patch note'),
    ('patch-2015-06-23', 'initialization-core-y83', 'Prime Evolutionary Operants', 'behaviour:objective_renamed', 'the event objective Smooth Operator is Evolutionary Revolutions', 'text',
     r'The event objective "Smooth Operator" has been renamed to "Evolutionary Revolutions"', 'patch note'),
    ('patch-2015-10-21', 'initialization-core-y83', 'Prime Evolutionary Operants', 'behaviour:damage_changes', 'Degeneration damage -20%, Digitize damage -15%; the coating gives +5% deflect and +20% crit severity', 'text',
     r'Reduced the damage of Degeneration by 20%\. Reduced the damage of Digitize by 15%\. Disintegration Resistant Coating now increases Deflect Chance by 5%', 'patch note'),
    # --- world bosses ----------------------------------------------------------------------------------
    ('world-boss-attunement', None, 'Metal Maw Prime', 'health', 4100000, 'hp', r'He has around 4\.1 million health', '"around"; Whitevale, Augment Facility X420'),
    ('world-boss-attunement', None, 'Doomthorn', 'health', 2900000, 'hp', r'He has around 2\.9 million HP', '"around"; Galeras'),
    ('world-boss-attunement', None, 'Scorchwing', 'respawn_minutes', 90, 'minutes', r'respawn timer on it is only 90 minutes', '"only 90 minutes or so"; Blighthaven'),
    ('world-boss-attunement', None, 'Hellrose Bowl', 'respawn_hours_min', 10, 'hours', r'respawn time on it is 10 hrs \+', 'Malgrave; "10 hrs +"'),
]

# rules and dated changes: (page id, date, topic, value, anchor, note)
RULES = [
    ('patch-2016-11-09', '2016-11-09', 'raid_loot:initialization_core_y83:decor', 'the number of decor drops on raid completion increased; the Techno-Phage Cache has a small chance of the more exclusive raid decor', r'Increased the number of d.cor drops provided upon raid completion\. .{0,3}The Techno-Phage Cache now has a small chance to provide some of the more exclusive raid d.cor drops',
     'patch note; drop rates are not given'),
    ('patch-2017-03-08', '2017-03-08', 'raid_loot:redmoon_terror:cursed_coins', 'Cursed Coins drop more often and are sold by the Triploon vendor', r'Cursed Coins have had their drop rates increased and are now available for purchase from the Triploon Vendor',
     'final live build: the currency of the Redmoon Terror; drop rates are not given'),
    ('loot-changes-group-content', '2014-07-19', 'dungeon_loot:superb_table_chance_final_boss', 0.20, r'superb item loot table has a 20% chance to be selected to drop from the final boss',
     'Carbine developer statement, relayed by Dulfy: chance that the final boss of a dungeon or adventure rolls from the superb (purple) table instead of the blue one'),
    ('loot-changes-group-content', '2014-07-19', 'dungeon_loot:superb_table_chance_bonus_roll', 0.10, r'10% chance to be selected to drop from each bonus medal loot roll',
     'chance per bonus medal roll'),
    ('loot-changes-group-content', '2014-07-19', 'dungeon_loot:max_superb_drops_final_boss', 4, r'up to 4 possible purple drops from the final boss', 'upper bound with gold medal'),
    ('patch-2014-07-16', '2014-07-16', 'dungeon_loot:minimum_items_per_boss_normal', 2, r'Bosses in Stormtalon.s Lair, Kel Voreth and Skullcano normal mode will now drop at least 2 items',
     'Stormtalon\'s Lair, Kel Voreth, Skullcano, normal mode: a boss drops at least 2 items'),
    ('patch-2014-07-16', '2014-07-16', 'dungeon_loot:medal_rolls', {'none': 0, 'bronze': 1, 'silver': 2, 'gold': 3}, r'Gold Medal: 1 roll on the final boss table, 3 rolls on an instance-wide loot table',
     'rolls on the instance-wide table by medal, in addition to one roll on the final boss table'),
    ('patch-2014-07-01-strain', '2014-07-01', 'world_boss:kraggar_reset_days', 7, r'Kraggar the Earthrender has had his failure time removed so that he will remain up until defeated or 1 week has passed',
     'Kraggar stays up until defeated or one week has passed, then resets'),
    ('patch-2015-09-29-reloaded', '2015-09-29', 'open_world:wildlife_made_neutral:Northern Wilds', 'most wildlife neutral to the player', r'Northern Wilds.{0,600}Most wildlife in Northern Wilds is now neutral to the player',
     'Reloaded: "Most wildlife in Northern Wilds is now neutral to the player"'),
    ('patch-2015-09-29-reloaded', '2015-09-29', 'open_world:wildlife_made_neutral:Algoroc', 'many creatures neutral to the player', r'Algoroc.{0,600}Many creatures are now neutral to the player',
     'Reloaded: "Many creatures are now neutral to the player"'),
    ('patch-2015-09-29-reloaded', '2015-09-29', 'open_world:wildlife_made_neutral:Celestion', 'some general wildlife changed from hostile to neutral', r'Celestion.{0,1800}Some general wildlife creatures have changed from hostile to neutral',
     'Reloaded'),
    ('patch-2015-09-29-reloaded', '2015-09-29', 'open_world:wildlife_made_neutral:Crimson Isle', 'certain creatures in the starting areas changed to neutral', r'Crimson Isle.{0,600}Certain creatures in the starting areas have been changed to neutral',
     'Reloaded'),
    ('patch-2015-09-29-reloaded', '2015-09-29', 'open_world:wildlife_made_neutral:Everstar Grove', 'some creatures neutral instead of hostile', r'Everstar Grove.{0,900}Some creatures are now neutral instead of hostile',
     'Reloaded'),
    ('patch-2015-09-29-reloaded', '2015-09-29', 'world_boss:respawn_after_defeat_days', [1, 2], r"bosses won't reappear for a day or two",
     'Reloaded: "Once defeated, the bosses won\'t reappear for a day or two, but you can force..." (the natural respawn; also the official post of 2015-11-12)'),
    ('patch-2015-09-29-reloaded', '2015-09-29', 'quests:reward_item_levels_adjusted', 'quest reward item levels adjusted to the challenge level of their quests', r'Quest rewards have been adjusted so that their item levels more closely represent the challenge level',
     'Reloaded: why archived quest reward lists (older) can differ from the client tables of the final build'),
    ('patch-2015-09-29-reloaded', '2015-09-29', 'world_boss:level', 50, r"world bosses have been brought up to max-level",
     'Reloaded: all world bosses brought up to max level'),
]


def page_text(source, page_id):
    fs = sorted(glob.glob(os.path.join(g.CACHE, source, page_id + '@*.html')))
    if not fs:
        return None, None
    f = fs[-1]
    t = open(f, encoding='utf8', errors='replace').read()
    t = t[max(t.find('<body'), 0):]
    t = re.sub(r'<(script|style).*?</\1>', '', t, flags=re.S)
    t = re.sub(r'<br\s*/?>|</p>|</li>|</h\d>|</div>', '\n', t)
    t = re.sub(r'<[^>]+>', ' ', t)
    t = html.unescape(t).replace('’', "'")
    t = re.sub(r'\s+', ' ', t)
    t = re.sub(r' ([:,.;)%])', r'\1', t)  # tags became spaces: "HP : 1" -> "HP: 1"
    t = re.sub(r'\( ', '(', t)
    ts = os.path.basename(f).split('@')[1][:-5]
    return t, ts


def build(creature_lookup):
    """-> (records, dropped). `creature_lookup(instance_slug, name, veteran) -> [creature ids]`."""
    out, dropped = [], []
    texts = {}

    def get(pid):
        if pid not in texts:
            texts[pid] = page_text(PAGE_META[pid][0], pid)
        return texts[pid]

    for (pid, inst_slug, subject, kind, value, unit, anchor, note) in GUIDE:
        text, ts = get(pid)
        if text is None or not re.search(anchor, text):
            dropped.append((pid, subject, kind))
            continue
        src, url, name, gv = PAGE_META[pid]
        out.append({
            'instance': inst_slug, 'subject': subject,
            'creature_ids': creature_lookup(inst_slug, subject, pid.endswith('veteran')) if inst_slug else [],
            'kind': kind, 'value': value, 'unit': unit, 'note': note,
            'source': 'https://web.archive.org/web/%s/%s' % (ts, url), 'snapshot': iso(ts),
            'source_name': name, 'game_version': gv, 'provenance': 'reference'})
    for (pid, date, topic, value, anchor, note) in RULES:
        text, ts = get(pid)
        if text is None or not re.search(anchor, text):
            dropped.append((pid, topic, 'rule'))
            continue
        src, url, name, gv = PAGE_META[pid]
        out.append({'topic': topic, 'value': value, 'note': note, 'date': date,
                    'source': 'https://web.archive.org/web/%s/%s' % (ts, url), 'snapshot': iso(ts),
                    'source_name': name, 'game_version': gv, 'provenance': 'reference'})
    return out, dropped


def iso(ts):
    return '%s-%s-%sT%s:%s:%sZ' % (ts[0:4], ts[4:6], ts[6:8], ts[8:10], ts[10:12], ts[12:14])
