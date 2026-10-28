# IGN leveling guide compared with Bezgelor, levels 1 to 15

Date: 2026-10-28. Scope: the 1.0 band (levels 1 to 15). Later claims are listed and marked out of scope.

## Source and how far to trust it

* **The source.** The community wiki page "WildStar Leveling Guide" on IGN (https://www.ign.com/wikis/wildstar/Leveling_Guide), shown as updated 2026-09-07. It is a wiki with several authors, so it is a secondary source of unknown era. The page text was read from a saved copy; the live site was not contacted for this note.
* **Its charts.** Two chart images on the same page (class and feature progression; zone and multiplayer progression). A transcription was read from a saved copy. The charts look like launch-era (2014) material, and they state the same unlock levels as the text in most places.
* **Zone pages.** Pages from the same wiki in a crawl (Northern Wilds, Everstar Grove, Crimson Isle, Levian Bay, Algoroc, Celestion, Deradune, Ellevar, Galeras, Auroria). Several intro paragraphs are copied between zones (Levian Bay, Ellevar, Galeras and Auroria share one), so they are low reliability and were used only for stated level bands.
* **Our side.** The client tables we run (committed `priv/data` tables, plus the client level-up notice table, `LevelUpUnlock`, which we decoded locally into a scratch folder and did not commit), the server code under `apps/`, the instance catalog, and the day-one run reports in `docs/community/test-reports/`.
* **Rule for disagreements.** The client tables win over the wiki. Where the wiki's era is older than the final build we run, the wiki is noted as a different era, not as wrong.

## Method

1. Claims were taken from the page text and the chart transcription, and each was given an id (C for in-scope, O for out of scope).
2. Slot, ability and point claims were checked against `ActionSlotPrereq`, `Spell4TierRequirements`, `XpPerLevel`, `GameFormula` 942 and 1044, `prerequisites`, and the client level-up notices (`LevelUpUnlock`, with `LevelUpUnlockType` and the English texts).
3. Ability counts came from `SpellLevel` (rows with no prerequisite, grouped by level, for each class).
4. Feature gates were checked in the server (`apps/bezgelor_world/lib`) and in the matching and instance data (`MatchingGameType`, `MatchingGameMap`, `priv/data/instances/*.json`).
5. Zone routes came from the strict day-one reports: each completed quest's `conLevel` and `worldZoneId` (`quests.json`, `zones.json`, `texts.json`), grouped by faction and class. Route work was done in scratch scripts that are not committed.

Classes: **matches**, **differs** (both values given), **we cannot tell** (no data), and **out of scope** (after level 15, noted).

Band convention: the wiki's brackets overlap at their ends (1-3 and 3-6 share level 3). A level on an edge counts for both brackets. Where a match depends on that edge, the row says so.

## Client facts used

| Fact | Value | Where |
|---|---|---|
| Ability slot opens (1st to 8th slot) | levels 1, 1, 1, 4, 5, 7, 9, 10 | `ActionSlotPrereq.json`, prerequisites 8235 to 8241 and 22215 (prerequisite type 177, the true level). Slots 9 and 10 (gadget, path) need an item or path |
| Level-up notices for slots | 2nd and 3rd at 1, 4th at 4, 5th at 5, 6th at 7, 7th at 9, 8th at 10 | `LevelUpUnlock.tbl` (decoded) |
| Ability tier steps | tier index 2 at level 10, 3 at 15, 4 at 20 ... 10 at 50 | `Spell4TierRequirements.json`; notice "Ability Tier II" at 15 |
| Ability tier points | 0 below level 10, 1 per level from 10 (6 by level 15) | `XpPerLevel.json` `abilityPointsPerLevel`; notice "Ability Tiering" at 10 |
| AMP power | 0 below level 10, then 7 at level 10 and +1 per level | `GameFormula` 942 (start 10, base 7, 1.0 per level); notice "AMP System" at 10 |
| Gear slot notices | Shield 2, Gloves 3, Implants 5, Weapon Attachment 8, Support System 10, Shoulders 14 | `LevelUpUnlock.tbl` |
| Feature notices (1 to 15) | Dueling 3, Mount Customization 3, Content Finder 3, Action Set Builder 3, Walatiki Temple 6, Salvaging 8, Tradeskills 10, Protogames Academy 10, Guild Creation 12, Housing 14, Costumes 7, Costume Slot II 14, Runecrafting 15, Halls of the Bloodsworn 15, The Hycrest Insurrection 15, Riot in the Void 15 | `LevelUpUnlock.tbl` |
| Capital notices | Thayd and Illium "Visit Your Capital" at 14 | `LevelUpUnlock.tbl` |
| Guild minimum level | 12 | `GameFormula` 1044 (read by `guild/types.ex`) |
| Matching bands | Walatiki 6-14, 15-29, 30-49, 50; Halls of the Bloodsworn 15-29, 30-49, 50; Hycrest adventure 15-50; Dungeons: Protogames 10+, Kel'Voreth 25+, Sanctuary 40+, Stormtalon 20+, Skullcano 35+ | `MatchingGameType.json` via `MatchingGameMap.json` |

## Comparison, levels 1 to 15 (in scope)

### Ability slots and ability counts

| Id | Bracket | Claim (wiki) | Ours | Class |
|---|---|---|---|---|
| C01 | 1-3 | slots 1 and 2 open | slots 1 to 3 open at level 1 (client) | matches |
| C02 | 3-6 | slot 3 opens here | slot 3 opens at level 1 | differs: client says 1 |
| C03 | 3-6 | slot 4 opens here | slot 4 opens at level 4 | matches |
| C04 | 6-14 | slot 5 opens here | slot 5 opens at level 5 (inside 3-6) | differs: client says 5 |
| C05 | 6-14 | slot 6 opens here | slot 6 opens at level 7 | matches |
| C06 | 14-22 | slot 7 opens here | slot 7 opens at level 9 | differs: client says 9 |
| C07 | 28-36 | slot 8 opens here | slot 8 opens at level 10 | out of scope (noted: differs, client says 10) |
| C08 | 1-3 | 3 new abilities | 3 base abilities at level 1 for every class | matches |
| C09 | 3-6 | 4 new abilities | 5 at levels 4 to 6 (1, 1 and 3), none at 3 | differs: 5 vs 4 |
| C10 | 6-14 | 7 new abilities | 14 from levels 6 to 14 (11 if level 6 is excluded) | differs: 14 vs 7 |

Ability counts come from `SpellLevel.json` (`spell_levels`, rows with no prerequisite). All six classes (Warrior, Engineer, Esper, Medic, Stalker, Spellslinger) have the same level table: 19 base abilities up to level 15. The wiki counts are not per class, so each row compares one total. The gap is real but the wiki may count differently (for example, whether tier-1 upgrades count as new abilities).

### Ability tiers

| Id | Bracket | Claim | Ours | Class |
|---|---|---|---|---|
| C11 | 6-14 | tier 1 unlocks | first upgrade (index 2) needs level 10 | matches |
| C12 | 14-22 | tier 2 unlocks | index 3 needs 15; client notice "Ability Tier II" at 15 | matches |

Tiers above 15 are out of scope. The wiki counts five tiers. Our table has nine upgrade steps (every five levels from 10 to 50), so the numbering differs above 15 and is recorded in the follow-ups.

### Points per level

| Id | Bracket | Claim | Ours | Class |
|---|---|---|---|---|
| C13 | all | one AMP power per level, from level 1 | 0 until level 10; 7 at level 10; +1 per level after | differs: client starts at 10 |
| C14 | all | one ability point per level, from level 1 | 0 until level 10; 1 per level from 10 | differs: client starts at 10 |
| C15 | 6-14 | 8 AMP points in this bracket | AMP gained from level 6 to 14: 11 (7 at 10, then 4) | differs: 11 vs 8 |
| C16 | 6-14 | 4 tier points in this bracket | tier points gained from level 6 to 14: 5 (levels 10 to 14) | differs: 5 vs 4 |

The client notices agree with our numbers, not the wiki's: "AMP System" and "Ability Tiering" both appear at level 10, and the class-improvement notice for "+7 AMP Power" fits a 7-point start at 10.

### Gear slots

| Id | Bracket | Claim | Ours | Class |
|---|---|---|---|---|
| C17 | 1-3 | chest, legs, boots, weapon | item slots exist with no unlock notice (ids 1, 2, 5, 20) | matches |
| C18 | 3-6 | gloves | notice at 3 | matches |
| C19 | 3-6 | implants | notice at 5 | matches |
| C20 | 6-14 | weapon attachment and support system | notices at 8 and 10 | matches |
| C21 | 14-22 | shoulders | notice at 14 | matches |
| C22 | 14-22 | gadgets | no level notice; the gadget slot's prerequisite is an item, not a level | we cannot tell |
| C23 | (not listed) | (the wiki does not list shields) | a shield slot opens at level 2 | differs: wiki omits it |

Server side: `apps/bezgelor_world/lib/bezgelor_world/inventory.ex` (about lines 273 to 279) checks only that an item's slot flags fit the equipment slot. No level is checked when equipping, and neither the item's required level nor the slot's notice level is enforced. So the gear rows above describe the client tables, not what the server refuses.

### Features and content

| Id | Bracket | Claim | Ours | Class |
|---|---|---|---|---|
| C24 | 1-3 | circles | no data in the client notices or the server | we cannot tell |
| C25 | 1-3 | dueling | notice at 3 (edge of the bracket); the duel handler has no level check | matches (edge) |
| C26 | 3-6 | imbuements | no notice, no server gate found | we cannot tell |
| C27 | 3-6 (text) / 6-50 (chart) | Walatiki Temple battleground | matching bands 6-14 onward; notice at 6 | matches |
| C28 | 14-22 (text) / 15-50 (chart) | Halls of the Bloodsworn | matching bands 15-29 onward; notice at 15 | matches |
| C29 | 6-14 | guilds at level 12 | 12 (`GameFormula` 1044); notice at 12; enforced in `guild_handler.ex` | matches (12 is in bracket) |
| C30 | 6-14 | salvaging at level 8 | notice at 8; no server gate found | matches (client); not enforced |
| C31 | 6-14 | tradeskills at level 10 | notice at 10; no server gate found in `tradeskill_handler.ex` | matches (client); not enforced |
| C32 | 6-14 | costume slots 1 and 2 | Costumes notice at 7; Costume Slot II at 14 | matches (second slot on the bracket edge) |
| C33 | 14-22 | housing at 14 | `Housing.min_level` 14 (a designed config value, `housing.ex`); notice at 14 | matches |
| C34 | 14-22 | runecrafting at 15 | notice at 15; `runecrafting.ex` has no level gate | matches (client); not enforced |
| C35 | 14-22 | mounts and customisation (text: at 15) | a "Mount Customization" notice at level 3; no mount gate in the server | differs: client says 3 |
| C36 | 14-22 | item dyeing | no notice; no server gate | we cannot tell |
| C37 | 14-22 | engraving | no notice; no server data | we cannot tell |
| C38 | 15 | The Hycrest adventure at 15 (named "Rebellion" on the wiki) | catalog entry, queue 15-50; notice at 15 | matches (name: the client says "Insurrection") |
| C39 | 15 | Riot in the Void (Dominion) at 15 | notice at 15; no instance data file (the portal lists the name only) | we cannot tell |
| C40 | 15-50 (chart) | Astrovoid (adventure) 15-50 | no instance data | we cannot tell |
| C41 | 1-3 | Exile arkship (Gambler's Ruin) is the 1-3 tutorial | the instance exists (`exile-arkship.json`, level 1-3, world 1537) but is reached only by a developer command; creation uses the new-player instance (`new-player-experience.json`, world 3460) | differs (see the owner question below) |
| C42 | 1-3 | Dominion arkship (The Destiny) | not built (world 1634 has no map files) | differs: not built |

### Zone routes by bracket

Route data: strict day-one runs (`docs/community/test-reports/day-one-*-strict-*.json`), one row per faction and class. The zones are named from each quest's zone; the bands are from the quests' level.

| Id | Bracket | Claim | Ours | Class |
|---|---|---|---|---|
| Z01 | 3-6 | Exile: Northern Wilds (or Everstar Grove) | Northern Wilds (quests at 3-5) for most Exile characters; Everstar Grove for the Aurin and Mordesh | matches |
| Z02 | 3-6 | Dominion: Crimson Isle or Levian Bay | Levian Bay for Mechari, Crimson Isle for Draken, quests at 3-5 | matches |
| Z03 | 6-14 | Exile: Algoroc and Celestion | Western and Central Algoroc and Celestion, then Eastern Algoroc and Northeastern Celestion, quests at 6-13 | matches |
| Z04 | 6-14 | Dominion: Deradune and Ellevar | Western Ellevar and Western Deradune first, then Eastern and Southern Deradune and Ellevar, quests at 6-13 | matches |
| Z05 | 6-14 | the zone page for Deradune says 3-6 | the chart and our quests say 6-14 | differs (wiki pages disagree; we match the chart) |
| Z06 | end of 6-14 | Thayd is where the first long stay ends | capital quests begin at level 4 in some runs, the main capital block at 13 to 14; the client notice is at 14 | matches |
| Z07 | end of 6-14 | Illium at the end of 6-14 | Illium quests at 14 in the runs that reached 14; notice at 14 | matches |
| Z08 | 14-22 | Exile: Galeras | Southwestern Galeras and Galeras, quests at 14-18 | matches |
| Z09 | 14-22 | Dominion: Auroria | Auroria, quests at 14-15 | matches |
| Z10 | 1-3 | Exile arkship (1-3) | see C41 | differs (C41) |

### Out of scope, noted

These are after level 15. Items marked "checked" were compared with the same tables; the rest are listed but not compared.

| Id | Bracket | Claim | Note |
|---|---|---|---|
| O01 | 22-30 | helmet slot | no notice in the client table; not compared |
| O02 | 22-30 | AMP 8, tier 3 | not compared |
| O03 | 28-36 | slot 8 opens (C07) | checked: differs, client says 10 |
| O04 | 28-36 | medium houses at 36 (text) | not compared |
| O05 | 34-42 | tier 4, Skullcano | not compared |
| O06 | 40-46 | riding skill 1 | not compared |
| O07 | 44-50 | tier 5 and AMP 4 | not compared |
| O08 | 20 | Kel'Voreth and Stormtalon at 20 (text) | checked: Stormtalon matches (20); Kel'Voreth differs, the matching table and the ground-truth notes say 25 |
| O09 | 50 | Sanctuary of the Swordmaiden at 50 (chart) | checked: differs, client says 40 |
| O10 | 50 | Arenas and Warplots at 50 (chart) | checked: differs in part, arenas are 30-49 in the client (maps 46 to 48) and 50 |
| O11 | 50 | Galeras and Auroria 14-22 (zone page: Galeras 14-25) | checked: our Galeras quests run to 18 in the runs; the fidelity map says 14-21 |
| O12 | 25-50 | War of the Wilds | checked: matches (25-50) |
| O13 | 30-50 | Siege of Tempest Refuge | checked: matches (30-50) |
| O14 | 40-50 | Crimelords of Whitevale | checked: matches (40-50) |
| O15 | 45-50 | The Malgrave Trail | checked: matches (45-50) |
| O16 | 35-50 | Skullcano | checked: matches (35-50) |
| O17 | 50 | Genetic Archives and Datascape | checked: matches (raids at 50) |
| O18 | 22-30 to 44-50 | Whitevale, Farside, Wilderrun, Malgrave, Grimvault zones; hoverboards (25 on the text, 28-36 on the chart); practice arenas (30); World Story; elder game | not compared |
| O19 | 50 | Crimson Badlands as an elder zone | not compared |

## Counts

In scope (levels 1 to 15), counted from the tables above:

| Class | Count |
|---|---:|
| matches | 29 |
| differs | 14 |
| we cannot tell | 7 |
| out of scope (noted) | 19 groups (O01 to O19) |

The 50 in-scope rows are the 41 claim rows C01 to C42 (C07 is out of scope and moved to the out-of-scope table) and nine zone rows Z01 to Z09; Z10 repeats C41 and is not counted again. Differs (14): C02, C04, C06, C09, C10, C13, C14, C15, C16, C23, C35, C41, C42 and Z05. We cannot tell (7): C22, C24, C26, C36, C37, C39 and C40. Matches (29): the rest.

## The five most important differences

1. **AMP power and ability points start at level 10 (ours), not level 1 (wiki).** Client: AMP System and Ability Tiering notices at level 10, and AMP 7 at level 10. Ours: `apps/bezgelor_data/lib/bezgelor_data/abilities.ex` (`tier_points/1`, `amp_power/2`). Client wins: the client tables are the final build, and the notices are in the table.
2. **Ability slots open at 1, 1, 1, 4, 5, 7, 9, 10 (ours), not 1-3 for slots 1 and 2, 3-6 for slots 3 and 4, 6-14 for slots 5 and 6, 14-22 for slot 7, and 28-36 for slot 8 (wiki).** Client wins: `ActionSlotPrereq` and the notices agree. The wiki's brackets look like a different era or a looser reading.
3. **Ability counts per bracket (ours 5 at 4 to 6 and 14 from 6 to 14 per class; wiki 4 and 7).** Our table has 19 base abilities per class by level 15, the same for all six classes. Client table wins; the wiki may count differently.
4. **The Dominion arkship is not built, and the Exile arkship is not the creation path (wiki: both are the mandatory 1-3 tutorial).** The new-player instance (world 3460) is the default for new characters; the Exile arkship (1537) is reached by a developer command; the Dominion arkship (1634) has no map files. The wiki describes the 2014 launch, and the client's own history says the arkships were replaced in 2016, so the wiki is an older era here. Client history wins, but the Dominion gap is ours and is an owner decision (see the follow-ups).
5. **Mount customisation at level 3 (client notice) vs. mounts at 15 (wiki).** The notice is "Mount Customization" at 3, not mounts themselves. The server has no mount gate. The wiki is probably right about mounts and wrong about the notice name; we cannot tell which the client gates on without the mount prerequisite. Client table wins for the notice.

Also differing, outside 1-15: Kel'Voreth at 25 (ours) vs 20 (wiki and launch chart), and Sanctuary at 40 (ours) vs 50 (chart). The ground-truth notes say Reloaded moved Kel'Voreth to 25, so the wiki's launch-era figure is a different era. Sanctuary at 40 is the client's matching band.

## Follow-ups (prioritised, levels 1 to 15)

1. **Export the level-up notice table.** Add `LevelUpUnlock` and `LevelUpUnlockType` to `tools/tbl_extractor/extract_game_data.py` and `apps/bezgelor_data/priv/data/`, so the 1 to 15 unlock levels are a checked table and not only this note. Matters for every row above.
2. **Decide the gear-slot rule.** `apps/bezgelor_world/lib/bezgelor_world/inventory.ex` (around lines 273 to 279) checks only slot flags. Either the client refuses the equip below the notice level (check it), or the server should refuse it (use the notice levels 3, 5, 8, 10, 14). Matters for characters at levels 1 to 15.
3. **Decide whether the features need server gates.** Tradeskills (10), salvaging (8), runecrafting (15) and dueling (3) have no level check in `tradeskill_handler.ex`, `runecrafting.ex` or `duel_handler.ex`. Confirm the client hides them below the level; if it does not, gate them on the notice levels. Matters for levels 3 to 15.
4. **Owner question: the 1-3 tutorial.** The Dominion arkship (1634) is not built (issue #118). Choose between the new-player instance only (current) and building the Dominion arkship; record the choice in `docs/research/2026-10-11-npe.md` and the fidelity map. Matters for 1 to 3.
5. **Add Riot in the Void to the instance catalog,** or record why it is absent. The client notice puts it at level 15 for Dominion; the portal lists the name, but there is no `priv/data/instances/` file. Matters at level 15.
6. **Check Astrovoid.** The chart gives 15-50 for Hycrest and Astrovoid. Our catalog has Hycrest only. Confirm whether Astrovoid is in the client's matching tables before adding it. Matters at level 15.
7. **Shield gear slot.** The client opens a shield slot at level 2 (notice). The wiki omits it. Check which classes use shields in `ItemSlot` / `Item2` and whether the bots equip one. Matters at levels 2 to 5.
8. **Document the tier numbering.** The wiki's five tiers and our nine upgrade steps (every five levels from 10) do not map one to one. Write the mapping in `docs/community/levelling.md` before a later band is tested. Low priority for 1 to 15.
9. **Mount customisation level.** Confirm from the client whether the level-3 notice unlocks the customisation UI or mounts, and whether a mount gate exists in the server. No gate found. Low priority.
10. **Do not use the Deradune zone page's 3-6 band.** It conflicts with the wiki's own chart and our quests; keep the chart as the source for that band. No code change.

## What could not be looked up

* The live IGN page and the slide images were not checked against the site; the chart transcription and the saved page text were used as given.
* Thayd and Illium zone pages in the crawl are short and say nothing about levels; they were not used.
* The `LevelUpUnlock` table was decoded locally into a scratch folder with the repo's own tbl reader. It is not committed, and the client files stay outside the repository.
* The meaning of prerequisite 4106, which every gear and feature notice uses, is unresolved. We took its level from the notice rows, not from the prerequisite.
* No server gate was found for mounts, dyeing, engraving or circles. That shows the server does not enforce them; it does not show the client's own rule.
* The wiki's era is unknown. Where a client table disagrees, the client wins, as the ground-truth rules say.
