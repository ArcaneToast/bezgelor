# IGN class, ability and attribute pages compared with Bezgelor, levels 1 to 15

Date: 2026-10-28. Scope: the 1.0 band (levels 1 to 15). Later claims are counted as out of scope or marked as such.
This note builds on [the IGN leveling guide comparison](2026-10-28-ign-leveling-guide-comparison.md) and
[the AMP, tier and Primal Matrix note](2026-10-28-amp-tier-primal-matrix.md); it does not redo their findings (ability slots,
AMP power, tier points and the level-up notices are taken from them).

## Source and how far to trust it

* **The source.** Twelve class pages of the IGN WildStar wiki, read from saved local copies on 2026-10-28; the live site was not
  contacted. Nothing from the pages is stored here: this note keeps ability names, levels and numbers (facts) and describes the
  rest in its own words.
* **Era: before Reloaded, and the ability pages are older than launch.** Each page carries its own "updated" line. The six
  ability pages are dated 2014-01-31 (Spellslinger, Stalker, Warrior), 2014-02-02 (Esper), 2014-03-13 (Engineer) and 2014-07-08
  (Medic). The six class pages are 2014-07-02 (five) and 2014-07-08 (Medic). The Attributes page is 2014-06-24. All of them
  carry a footer "initial release 2014-06-03". That is the pre-launch beta and launch window, years before WildStar: Reloaded.
  (The leveling guide in the earlier note says 2026; these pages do not. Whatever the site shows now, the text we hold is 2014
  text.) Bezgelor targets the final live build, so the client tables win.
* **Page quality.** The pages have one shared set of authors and several visible copy-and-paste faults, listed in the
  [defects section](#faults-inside-the-wiki-pages). The Medic ability page gives no unlock level for 14 of its 30 abilities.
* **Our side.** The client tables in `apps/bezgelor_data/priv/data` (`SpellLevel`, `spells`, `Spell4Base`, `Spell4Casting`,
  `Spell4Effects`, `Class`, `prerequisites`, `UnitProperty2`, `ItemStat`, `ItemBudget`, `GameFormula`, `XpPerLevel`,
  `CharacterCreation`, `Item2Category`, `Item2Type`, `loot/gear.json`, `texts`) and the server code under
  `apps/bezgelor_world/lib` and `apps/bezgelor_db/lib`.
* **Rule for disagreements.** Where the wiki and the client tables differ, the client wins, because the tables are the build we
  run. A wiki number is recorded as "a different era", not as an error. The tables say nothing about what the live servers did;
  anything that rests on server behaviour (decay rates, a regeneration rate) is marked as such.

Pages used (retrieved 2026-10-28; "updated" is the page's own date line):

| Page | URL | Updated (page) |
|---|---|---|
| Classes | https://www.ign.com/wikis/wildstar/Classes | 2014-02-04 |
| Engineer, Engineer Abilities | https://www.ign.com/wikis/wildstar/Engineer, https://www.ign.com/wikis/wildstar/Engineer_Abilities | 2014-07-02, 2014-03-13 |
| Esper, Esper Abilities | https://www.ign.com/wikis/wildstar/Esper, https://www.ign.com/wikis/wildstar/Esper_Abilities | 2014-07-02, 2014-02-02 |
| Medic, Medic Abilities | https://www.ign.com/wikis/wildstar/Medic, https://www.ign.com/wikis/wildstar/Medic_Abilities | 2014-07-08, 2014-07-08 |
| Spellslinger, Spellslinger Abilities | https://www.ign.com/wikis/wildstar/Spellslinger, https://www.ign.com/wikis/wildstar/Spellslinger_Abilities | 2014-07-02, 2014-01-31 |
| Stalker, Stalker Abilities | https://www.ign.com/wikis/wildstar/Stalker, https://www.ign.com/wikis/wildstar/Stalker_Abilities | 2014-07-02, 2014-01-31 |
| Warrior, Warrior Abilities | https://www.ign.com/wikis/wildstar/Warrior, https://www.ign.com/wikis/wildstar/Warrior_Abilities | 2014-07-02, 2014-01-31 |
| Attributes | https://www.ign.com/wikis/wildstar/Attributes | 2014-06-24 |
| Limited Action Set | https://www.ign.com/wikis/wildstar/Limited_Action_Set | 2014-06-04 |
| Game Mechanics | https://www.ign.com/wikis/wildstar/Game_Mechanics | 2014-07-03 |
| Armor, Items, Currencies, Influence, Perks | https://www.ign.com/wikis/wildstar/Armor (and Items, Currencies, Influence, Perks) | 2014 (Armor 06-25, Items 04-14, Currencies 06-30, Influence 06-30, Perks 02-04) |

The Armor and Items pages hold only images and a heading, so they carry no checkable claim. Currencies, Influence and Perks are
about economy and guilds, not classes or attributes; they hold nothing for this note (the guild perk costs are not compared).
The Paths page was not used (not part of the class set). The Equipment, Gear and Stats pages named in the brief are not in the crawl.

## Method

1. Every checkable claim was given a place in a claim group: role, armor, weapon, races, class resource, innate (stance) ability,
   unlock level of each ability, numbers on each ability (cast, channel, cooldown, range, charges, recharge, cost), the
   attribute conversions and the tier upgrades.
2. Ability names and levels were looked up through `SpellLevel` (`classId`, `characterLevel`, `spell4Id`), the spell row in
   `spells.json` (`base_spell_id`, `cast_time`, `channel_max_time`, `cooldown`, `max_range`, `ability_charge_count`,
   `ability_recharge_time`), the name in `Spell4Base.localizedTextIdName` and the English text. Costs came from
   `Spell4Casting` (`innateCostType0/1`, `innateCost0/1`). The resource a cost names was read from `Class.vitalEnumResource0n`
   and the server's `BezgelorWorld.Spell.Vital`.
3. The comparison is by script over the wiki's numbers as transcribed; counts in this note are from that script. A range is
   called equal within 0.5 m (a wiki "6 m" against a client 6.5 m is rounding); every other number must be equal within a
   twentieth.
4. Resource, stance and attribute rules were read from the server code and the design notes, not run in a game. They say
   what our server is built to do. The day-one runs behind the [fidelity map](../community/fidelity-map.md) show the kits
   being cast; they were not re-run for this note.

Classes of result: **matches**, **differs** (both values given), **cannot tell** (no data in the tables, or the wiki entry is
unreadable), **out of scope** (after level 15).

## Counts

All claims in scope, by class (449 claim rows: 115 ability levels, 222 ability numbers, 36 attribute rows, 27 resource rows,
19 stance rows, 24 role, armor, weapon and race rows, and 6 tier rows):

| Class | matches | differs | cannot tell | out of scope | total |
|---|---:|---:|---:|---:|---:|
| Engineer | 31 | 30 | 7 | 1 | 69 |
| Esper | 34 | 30 | 4 | 1 | 69 |
| Medic | 30 | 47 | 18 | 1 | 96 |
| Spellslinger | 41 | 38 | 4 | 1 | 84 |
| Stalker | 30 | 38 | 0 | 1 | 69 |
| Warrior | 26 | 31 | 4 | 1 | 62 |
| All | 192 | 214 | 37 | 6 | 449 |

The Medic total is larger because its ability page lists 30 abilities (14 without a level).

By kind of claim:

| Kind | matches | differs | cannot tell | out of scope | total |
|---|---:|---:|---:|---:|---:|
| role (tank, healer, damage) | 6 | 0 | 0 | 0 | 6 |
| armor type | 6 | 0 | 0 | 0 | 6 |
| weapon | 6 | 0 | 0 | 0 | 6 |
| playable races | 6 | 0 | 0 | 0 | 6 |
| innate (stance) abilities | 6 | 9 | 4 | 0 | 19 |
| class resource | 11 | 4 | 12 | 0 | 27 |
| ability unlock level | 15 | 86 | 14 | 0 | 115 |
| ability numbers (cast, cooldown, range, charges, cost) | 130 | 85 | 7 | 0 | 222 |
| primary attributes | 6 | 30 | 0 | 0 | 36 |
| tier 4 and tier 8 upgrades | 0 | 0 | 0 | 6 | 6 |

Of the 86 ability-level differences, 14 are abilities the wiki places at level 15 or below that the client gives at levels 18 to
24 (Engineer 3, Esper 4, Medic 2, Stalker 2, Warrior 3), and 2 are abilities the client does not have at all (Diminisher Bot,
Power Strike). The other 70 are the same ability at a different level inside or around the 1.0 band.

## Client facts used

| Fact | Value | Where |
|---|---|---|
| Armor family categories | light 1 (armor modifier 0.75), medium 2 (1.0), heavy 3 (1.25) | `Item2Category.json` (family 1); item type texts "Armor - Light/Medium/Heavy - Chest" in `Item2Type.json` |
| Class gear proficiency mask | Warrior 18, Engineer 66, Esper 262152, Medic 260, Stalker 1048580, Spellslinger 4104 | `Class.json` `startingItemProficiencies`; sent to the client in `server_player_create.ex` (`item_proficiencies/1`) |
| Proficiency bits | 2 heavy, 4 medium, 8 light; weapon bits 16 (category 8), 64 (108), 256 (12), 4096 (16), 262144 (22), 1048576 (24) | `loot/gear.json` (family, category, `prof`); `Item2Type` names Greatsword, Heavy Gun, Resonators, Pistols, Psyblade, Claws |
| Class resources | Resource slot 1: Warrior vital 4, Engineer 26, Medic 18, Esper generic (6); Stalker slot 3: vital 12; Spellslinger slot 4: vital 19; Focus is vital 15 | `Class.vitalEnumResource0n`; `spell/vital.ex` |
| Resource alerts | Kinetic Energy and Kinetic Cells, Volatility, Psi Points, Actuators, Suit Power, Spell Power | `Class.localizedTextIdResourceAlert0n` texts |
| Resource maximums we seed | Kinetic Energy 1000, Volatility 100, Psi Points 5, Actuators 4, Suit Power 100, Spell Power 100 | `spell/player_properties.ex` `@class` (properties 10, 12, 13) |
| Innate abilities | Warrior 46867 / 47022, Engineer 47866 / 47881, Esper 58586, Medic 69450, Stalker 46073 / 46074 / 38782, Spellslinger 47273 | `Class.json` `spell4IdInnateAbilityActive0n` |
| Second and third innate gates | prerequisite 39778 = character level at least 6 (Warrior, Engineer second stance; Stalker second), 39779 = level at least 10 (Stalker third) | `prerequisites.json`; used by `ability/loadout.ex` (stances, about line 340) |
| Primary attributes | Strength = Brutality, Dexterity = Finesse, Technology = Tech, Magic = Moxie, Wisdom = Insight, Stamina = Grit; all with value per point 0 | `UnitProperty2.json` ids 0 to 4 and 40 |
| What gear gives | 454 `ItemStat` rows; the stat ids are secondary ratings (Multi-Hit 122 rows, Strikethrough 98, Critical Hit 87, Severity 86, CC Resilience 77, Base Health 77, Deflect 56, Glance 56, Focus Pool 48 ...); Strength appears once and the other primaries never | `ItemStat.json` (counted) |
| Class stat bonus tables | `Class.classSecondaryStatBonusId0n` and the attribute milestone groups are all 0 for every class | `Class.json` |
| Attribute points | 0 for levels 1 to 50; 2 per level from 51; 5 from 61 | `XpPerLevel.json` `attributePointsPerLevel` |
| Shield mitigation | 0.25 + 0.75 x budget; the common shield budget rows (47 to 51) give 25, 62.5 or 81 percent depending on the item | `GameFormula` 1261; `item_properties.ex` `shield/2`; `ItemBudget.json` for stat row 139 |
| Level scale of base values | base health 200 per level; Assault Rating and Support Rating 18 per level (type 0 seeds) | `spell/player_properties.ex` `@player` |
| Spell Surge | the surged Quick Draw (76002) has innate cost vital 19, 25 | `Spell4Casting.json` 76002; `designed-values.md` "Spell Surge" |

## Role, armor, weapon and races

| Claim (wiki) | Ours (client tables and code) | Class |
|---|---|---|
| Warrior, Engineer, Stalker: tank or damage; Esper, Medic, Spellslinger: healer or damage | Warrior and Engineer have two stances (Onslaught/Juggernaut, Eradicate/Provoke) and Stalker three (Lethal/Evasive/Agile); the other three classes have one. The tank stances are the second entries. Healing abilities are the Focus-costed ones of Esper, Medic and Spellslinger | matches (6 rows) |
| Heavy armor: Warrior, Engineer; medium: Medic, Stalker; light: Esper, Spellslinger | Class masks above: bit 2 for Warrior (18) and Engineer (66), bit 4 for Medic (260) and Stalker (1048580), bit 8 for Esper (262152) and Spellslinger (4104) | matches (6 rows) |
| Weapons: power sword (Warrior), launcher (Engineer), psyblade (Esper), resonators (Medic), claws (Stalker), mag pistols (Spellslinger) | Weapon bits 16/64/262144/256/1048576/4096 map to Greatsword, Heavy Gun, Psyblade, Resonators, Claws, Pistols. Warrior and Engineer weapon names differ from the wiki's | matches (6 rows; the client names for two weapons differ) |
| Race lists per class | `CharacterCreation.json` rows with start type 0, by race id and faction: every class lists exactly the wiki's races (Warrior: Human, Granok, Mordesh, Cassian, Draken, Mechari; Engineer: Human, Granok, Mordesh, Cassian, Mechari, Chua; Esper: Human, Aurin, Cassian, Chua; Medic: Human, Granok, Mordesh, Cassian, Chua, Mechari; Spellslinger: Human, Aurin, Mordesh, Cassian, Chua, Draken; Stalker: Human, Aurin, Mordesh, Cassian, Draken, Mechari). Human is race 1 on both sides; Cassian is the Dominion Human | matches (6 rows) |

Server side: the character creation handler reads the class and race from the `CharacterCreation` row the client names
(`character_create_handler.ex`, about line 127), so the class and race rules are the table's. The server does not check armor
proficiency or required level when an item is equipped (`inventory.ex` `can_move_one` tests only the slot flags); the client
gets the proficiency mask (`server_player_create.ex`, `item_proficiencies/1`) and refuses to show a piece as usable. Proficiency
is applied to loot only: smart loot filters drops to what the looter's class can use (`bezgelor_data/loot.ex` `usable_by?/2`).
The wiki states no equip rule, so there is nothing to compare; this is recorded because a modified client could equip any piece.

## Class resources

The wiki describes the 2014 design. The final client's own resource texts agree on the names. Rules the server implements
(`spell/vital.ex`, `zone/player_resources.ex`) are partly designed; each row says which.

| Class | Claim (wiki) | Ours | Class |
|---|---|---|---|
| Warrior | Kinetic Energy runs from 0 to 1000 | Seeded cap 1000 (property 10), starts at 0 and does not regenerate (`designed-values.md`, "Classes and resources") | matches |
| Warrior | Kinetic Energy decays in and out of combat unless the Warrior is building or spending | Decays only out of combat: 3 s after leaving combat, 10 percent of the cap per second (`vital.ex` `decay/5`, designed; the client and NexusForever give no rate). Nothing drains it in combat | differs (our decay is out of combat only) |
| Warrior | Relentless Strikes builds 180 | Hidden spell "Add Cell - Relentless Strikes": +180 (`Spell4Effects` 53865, 54587) | matches |
| Warrior | Menacing Strike builds 300 | Hidden spell "Add Cell - Menacing Strike": +150 (53867, 54599) | differs: 300 vs 150 |
| Warrior | Atomic Spear builds 250; markers at 250, 500, 750; stances set the bar to 1000 | A generic one-hit builder gives 250 and a two-hit builder 125 (46712, 46713), but the spell chain behind Atomic Spear and the stance effect were not traced | cannot tell (3 rows) |
| Engineer | Volatility runs to 100 | Seeded cap 100 (property 10) | matches |
| Engineer | Volatility decays slowly out of combat | Decays out of combat (10 percent of the cap per second after 3 s, designed) | cannot tell (rate) |
| Engineer | Pulse Blast builds 20, Flak Cannon 6 per tick, Bio Shell 30; the exosuits give 10 per second; two bots at a time | Hidden "Add N Volatility" spells exist in sizes from 1 to 40, but the link from each ability was not traced; bots: the client kit by 15 has Artillerybot (4) and Bruiserbot (12) only | cannot tell (3 rows) |
| Esper | Psi Points maximum 5 | Seeded cap 5 (property 10) | matches |
| Esper | Telekinetic Strike and others give 1; Spectral Form gives 1 per second for 10 s | Hidden "Focus Point Add (1)" and "(2)" and "Add Psi Points" spells exist (vital 6); the ability links were not traced | cannot tell (2 rows) |
| Esper, Medic, Spellslinger | Focus is used by healing abilities | Focus costs (cost type 15) appear in the 1 to 15 kit only on spells of those three classes; whether each is a healing ability was not checked spell by spell (Medic Dual Shock is a hybrid; Esper Pyrokinetic Flame and Projected Spirit also carry a cost) | matches (3 rows) |
| Medic | Four Actuators | Seeded cap 4 (property 10) | matches |
| Medic | Actuators recharge slowly over time and by Power Charges (3 stacks give one); Energize fills them | Out of combat one Actuator per 1.5 s (designed), starting full as the client's resource text says; the Power Charge chain and Energize were not traced | cannot tell (2 rows) |
| Stalker | Suit Power maximum 100 | Seeded cap 100 (property 12) | matches |
| Stalker | Regenerates quickly in and out of combat | 3.5 percent of the cap per second, in and out of combat (property 19, NexusForever's seed) | matches |
| Spellslinger | Spell Power bar to 100 | Seeded cap 100 (property 13) | matches |
| Spellslinger | Surge needs 50 Spell Power, drains while on, switches off at empty | The surged version of each ability costs 25 Spell Power when cast, and the Surge buff persists while Spell Power stays above 25 (`caster.ex` `mechanic_alternate/3`; `prerequisite.ex` unknown-64 reading, designed). No activation threshold of 50, no continuous drain | differs |
| Spellslinger | Regeneration slow in combat, fast out of combat | 5 percent of the cap per second, flat, in and out of combat (property 20, designed) | differs |
| Spellslinger | Quick Draw and Rapid Fire generate 2 Spell Power | The code comment says base abilities do not build Spell Power (`player_properties.ex`); a hidden "Generate Spell Surge" spell gives +25. Not traced | cannot tell |

Why the Spellslinger difference is likely the wiki's era and not an error in ours: the client has distinct normal and surged
spell ids (Quick Draw 43468 and 76002) with a vital cost on the surged one, so the 2014 "drain while on" design is not what the
final tables describe.

## Innate (stance) abilities

| Class | Claim (wiki) | Ours | Verdict |
|---|---|---|---|
| Warrior | Stance: Onslaught and Stance: Juggernaut, both at level 1 | Both names are the client's texts. Onslaught is available at 1; Juggernaut needs level 6 (`Class.prerequisiteIdInnateAbility01` = 39778, level at least 6) | names match; level differs: 1 vs 6 |
| Warrior | Cooldown 2.0 min; Overdrive 8 s, Bulwark 10 s | Activate spells 46867 and 47022 have cooldown 60 s; durations not traced | cooldown differs: 120 s vs 60 s; durations cannot tell |
| Engineer | Mode: Eradicate and Mode: Provoke, both at level 1; cooldowns 2.0 and 2.5 min; 20 s | Eradicate at 1, Provoke needs level 6; both activate spells have cooldown 60 s | names match; level differs: 1 vs 6; cooldown differs: 120 and 150 s vs 60 s; duration cannot tell |
| Esper | Spectral Form, cooldown 2.5 min, 10 s | Spell 58586, cooldown 30 s | name matches; cooldown differs: 150 s vs 30 s; duration cannot tell |
| Medic | Energize, cooldown 1.5 min, 8 s | Spell 69450, cooldown 30 s | name matches; cooldown differs: 90 s vs 30 s; duration cannot tell |
| Stalker | Nano Skin: Agile, Evasive, Lethal, all at level 1, cooldown 20 s | Lethal at 1, Evasive needs 6 (39778), Agile needs 10 (39779); activate cooldown 25 s | names match; levels differ: 1 vs 1, 6, 10; cooldown differs: 20 vs 25 s |
| Spellslinger | Spell Surge, cooldown 2 s | Spell 47273, cooldown 0.5 s | name matches; cooldown differs: 2 s vs 0.5 s |

The client lists the DPS stance first (Onslaught, Eradicate, Lethal) for all three classes, so a new tank is in its damage stance
until level 6. The wiki gives both choices from level 1. The cooldown figures are the `cooldown` of the activate spell in
`spells.json`; the real gate may sit in a different spell (a shared stance group), so the client's number is the better evidence
and live behaviour the better check. Our code enforces the level gates through `Loadout` (the stance functions, about lines 337 to 365).

## Abilities by unlock level

The client gives every class the same level table (`SpellLevel.json`, rows with no prerequisite): 3 abilities at level 1, then
one each at 4 and 5, three at 6, two at 7, one at 8, two each at 9, 10, 12 and 14, which is 19 by level 15 for each class. There
is no unlock at levels 2, 3, 11, 13 or 15. The wiki's ability pages use a different layout: one new ability at each of levels
1, 2, 3 and 4, then several at 6, 9, 11, 13 and 15. The two layouts share only 15 of 101 stated levels (Engineer 1, Esper 2,
Medic 2, Spellslinger 5, Stalker 2, Warrior 3), and the shared ones mostly sit at levels 1, 4 and 6 where both tables are dense.
The client also has 24 abilities of the 114 it gives by level 15 (19 per class) that are absent from the wiki pages.

This matches the earlier leveling-guide finding (the wiki's counts per bracket do not match ours). The client is the final
build: the ability pages are beta-era (January to March 2014), and abilities the wiki lists at levels 2, 3, 11, 13 and 15 simply
come at other levels in the final game. Two wiki abilities do not exist in the client at all: Engineer Diminisher Bot (wiki level
15) and Warrior Power Strike (level 2). Power Strike may be Rampage under another name (both need 250 Kinetic Energy and have a similar
cooldown, 6 s on the wiki and 8 s in the client), but no table proves the link, so it is counted as absent. Client names differ in spelling from the wiki
for Artillerybot, Bruiserbot, Devastator Probes, Razor Disk and Savage Strike; they are treated as the same abilities.

Client abilities that the wiki pages lack, by class (by level 15): Engineer: Volatile Injection, Particle Ejector, Personal Defense
Unit, Obstruct Vision, Mortar Strike, Code Red. Esper: Reap, Geist, Projected Spirit, Pyrokinetic Flame, Incapacitate, Fade Out.
Medic: none (the page lists all 19). Spellslinger: Voidspring, Gather Focus. Stalker: Frenzy, Razor Storm, Steadfast, Decimate.
Warrior: Rampage, Shield Burst, Atomic Surge, Polarity Field, Breaching Strikes, Defense Grid. (Counts in each class's table below.)

### Engineer

| Ability (wiki name) | Wiki level | Client level | Verdict |
|---|---|---|---|
| Pulse Blast | 1 | 1 | matches |
| Electrocute | 2 | 1 | differs |
| Zap | 3 | 1 | differs |
| Bruiser Bot (client: Bruiserbot) | 4 | 12 | differs |
| Quick Burst | 6 | 9 | differs |
| Artillery Bot (client: Artillerybot) | 6 | 4 | differs |
| Urgent Withdrawal | 6 | 7 | differs |
| Hyper Wave | 9 | 6 | differs |
| Flak Cannon | 9 | 6 | differs |
| Recursive Matrix | 9 | 20 | differs (client level above 15) |
| Energy Auger | 11 | 22 | differs (client level above 15) |
| Unsteady Miasma | 11 | 7 | differs |
| Bolt Caster | 13 | 8 | differs |
| Bio Shell | 13 | 14 | differs |
| Unstable Anomaly | 15 | 24 | differs (client level above 15) |
| Feedback | 15 | 9 | differs |
| Diminisher Bot | 15 | - | differs (no such ability in the client tables) |

In the client kit by level 15 but not on the wiki page: Volatile Injection (5), Particle Ejector (6), Obstruct Vision (10), Personal Defense Unit (10), Mortar Strike (12), Code Red (14).


### Esper

| Ability (wiki name) | Wiki level | Client level | Verdict |
|---|---|---|---|
| Telekinetic Strike | 1 | 1 | matches |
| Mind Burst | 2 | 1 | differs |
| Crush | 3 | 1 | differs |
| Concentrated Blade | 4 | 4 | matches |
| Blade Dance | 4 | 14 | differs |
| Mind Over Body | 4 | 6 | differs |
| Telekinetic Storm | 6 | 8 | differs |
| Shockwave | 6 | 22 | differs (client level above 15) |
| Bolster | 9 | 7 | differs |
| Reverie | 9 | 6 | differs |
| Illusionary Blades | 11 | 22 | differs (client level above 15) |
| Phantasmal Armor | 11 | 6 | differs |
| Soothe | 13 | 12 | differs |
| Restraint | 13 | 14 | differs |
| Psychic Frenzy | 15 | 10 | differs |
| Mending Banner | 15 | 20 | differs (client level above 15) |
| Catharsis | 15 | 20 | differs (client level above 15) |

In the client kit by level 15 but not on the wiki page: Reap (5), Geist (7), Projected Spirit (9), Pyrokinetic Flame (9), Incapacitate (10), Fade Out (12).


### Medic

| Ability (wiki name) | Wiki level | Client level | Verdict |
|---|---|---|---|
| Discharge | 1 | 1 | matches |
| Gamma Rays | 2 | 1 | differs |
| Paralytic Surge | 3 | 1 | differs |
| Nullifier | 4 | 8 | differs |
| Fissure | 6 | 4 | differs |
| Emission | 6 | 6 | matches |
| Urgency | 6 | 7 | differs |
| Dual Shock | 9 | 7 | differs |
| Crisis Wave | 9 | 6 | differs |
| Devastator Probes | 11 | 9 | differs |
| Mending Probes | 11 | 6 | differs |
| Quantum Cascade | 13 | 12 | differs |
| Triage | 13 | 9 | differs |
| Collider | 15 | 20 | differs (client level above 15) |
| Flash | 15 | 10 | differs |
| Antidote | 15 | 18 | differs (client level above 15) |
| Atomize | (none) | 5 | cannot tell (page gives no level) |
| Dematerialize | (none) | 22 | cannot tell (page gives no level) |
| Annihilation | (none) | 16 | cannot tell (page gives no level) |
| Barrier | (none) | 14 | cannot tell (page gives no level) |
| Shield Surge | (none) | 18 | cannot tell (page gives no level) |
| Extricate | (none) | 24 | cannot tell (page gives no level) |
| Rejuvenator | (none) | 16 | cannot tell (page gives no level) |
| Restrictor | (none) | 12 | cannot tell (page gives no level) |
| Protection Probes | (none) | 16 | cannot tell (page gives no level) |
| Recharge | (none) | 14 | cannot tell (page gives no level) |
| Empowering Probes | (none) | 22 | cannot tell (page gives no level) |
| Magnetic Lockdown | (none) | 10 | cannot tell (page gives no level) |
| Calm | (none) | 20 | cannot tell (page gives no level) |
| Field Probes | (none) | 24 | cannot tell (page gives no level) |

In the client kit by level 15 but not on the wiki page: .


The Medic page lists 30 abilities and gives 16 of them a level. The other 14 count as "cannot tell". Five of them are in the client's 1 to 15 kit (Atomize 5, Magnetic Lockdown 10, Restrictor 12, Barrier 14, Recharge 14); the rest unlock at 16 or later.

### Spellslinger

| Ability (wiki name) | Wiki level | Client level | Verdict |
|---|---|---|---|
| Quick Draw | 1 | 1 | matches |
| Charged Shot | 2 | 1 | differs |
| Gate | 3 | 1 | differs |
| Ignite | 4 | 4 | matches |
| Wild Barrage | 6 | 8 | differs |
| Runic Healing | 6 | 6 | matches |
| Runes of Protection | 6 | 6 | matches |
| Chill | 9 | 9 | matches |
| Vitality Burst | 9 | 6 | differs |
| Flash Freeze | 9 | 7 | differs |
| Rapid Fire | 11 | 12 | differs |
| Astral Infusion | 11 | 9 | differs |
| Void Slip | 13 | 12 | differs |
| Healing Salve | 13 | 10 | differs |
| Flame Burst | 15 | 5 | differs |
| Dual Fire | 15 | 7 | differs |
| Arcane Shock | 15 | 10 | differs |

In the client kit by level 15 but not on the wiki page: Gather Focus (14), Voidspring (14).


### Stalker

| Ability (wiki name) | Wiki level | Client level | Verdict |
|---|---|---|---|
| Shred | 1 | 1 | matches |
| Impale | 2 | 1 | differs |
| Stagger | 3 | 1 | differs |
| Analyze Weakness | 4 | 4 | matches |
| Ruin | 6 | 9 | differs |
| False Retreat | 6 | 10 | differs |
| Nano Field | 6 | 18 | differs (client level above 15) |
| Whiplash | 9 | 6 | differs |
| Reaver | 9 | 22 | differs (client level above 15) |
| Pounce | 9 | 7 | differs |
| Cripple | 11 | 14 | differs |
| Razor Disc (client: Razor Disk) | 11 | 12 | differs |
| Neutralize | 13 | 8 | differs |
| Tether Mine | 13 | 12 | differs |
| Punish | 15 | 5 | differs |
| Nano Virus | 15 | 10 | differs |
| Tactical Retreat | 15 | 14 | differs |

In the client kit by level 15 but not on the wiki page: Frenzy (6), Razor Storm (6), Steadfast (7), Decimate (9).


### Warrior

| Ability (wiki name) | Wiki level | Client level | Verdict |
|---|---|---|---|
| Relentless Strikes | 1 | 1 | matches |
| Power Strike | 2 | - | differs (no such ability in the client tables) |
| Kick | 3 | 1 | differs |
| Leap | 4 | 4 | matches |
| Savage Strikes (client: Savage Strike) | 6 | 9 | differs |
| Ripsaw | 6 | 22 | differs (client level above 15) |
| Menacing Strike | 6 | 6 | matches |
| Whirlwind | 9 | 5 | differs |
| Jolt | 9 | 7 | differs |
| Plasma Wall | 9 | 10 | differs |
| Plasma Blast | 9 | 14 | differs |
| Flash Bang | 11 | 14 | differs |
| Augmented Blade | 11 | 24 | differs (client level above 15) |
| Grapple | 13 | 7 | differs |
| Smackdown | 15 | 20 | differs (client level above 15) |
| Atomic Spear | 15 | 12 | differs |
| Emergency Reserves | 15 | 12 | differs |

In the client kit by level 15 but not on the wiki page: Rampage (1), Atomic Surge (6), Shield Burst (6), Polarity Field (8), Breaching Strikes (9), Defense Grid (10).


The wiki entry for Plasma Wall repeats the text and numbers of Plasma Blast, so the Plasma Wall row compares only the level (client: Plasma Wall at 10 has an 8 m range and a 30 s cooldown, a different spell).

## Ability numbers (cast, channel, cooldown, range, charges, recharge, cost)

Cell format: wiki value / client value, then `ok` (equal), `X` (differs) or `?` (cannot tell; the client has no cast or channel
value for that spell row because the channel or charge is set elsewhere). Blank: the wiki gives no value. Cost names the
resource: `res1` is the class's first resource (Volatility for the Engineer, Psi Points for the Esper), `act` Actuators,
`focus` Focus, `ss` Suit Power. A wiki cost of "per tick" is compared with the client's single cost number. Only abilities in the
client's 1 to 15 kit are compared (the numbers of later abilities are out of scope). Client values are tier 1 (`spells.json`,
`Spell4Casting`).

### Engineer numbers

| Ability | Cast s | Channel s | Cooldown s | Range m | Charges | Recharge s | Cost |
|---|---|---|---|---|---|---|---|
| Pulse Blast | 1.25 / 1.25 ok |  | 0 / 0 ok | 25 / 25 ok |  |  |  |
| Electrocute |  | 3 / 3 ok | 0 / 0 ok | 25 / 25 ok |  |  | res1 8 / res1 8 ok |
| Quick Burst |  |  | 8 / 8 ok | 25 / 25 ok |  |  |  |
| Artillerybot |  |  | 0 / 1 X |  |  |  |  |
| Bolt Caster |  | 2.5 / ? ? | 0 / 0 ok | 30 / 30 ok |  |  |  |
| Bruiserbot |  |  | 30 / 1 X |  |  |  |  |
| Hyper Wave |  |  | 15 / 15 ok | 25 / 25 ok |  |  |  |
| Flak Cannon | 1.2 / 0 X | 3.0 / ? ? | 0 / 0 ok | 20 / 20 ok |  |  |  |
| Unsteady Miasma |  |  | 0 / 0 ok | 25 / 25 ok |  |  | res1 40 / res1 35 X |
| Bio Shell | 3 / 1.9 X |  | 10 / 10 ok | 25 / 25 ok |  |  |  |
| Feedback |  |  | 8 / 8 ok | 15 / 20 X |  |  |  |
| Zap |  |  | 30 / 30 ok | 25 / 25 ok |  |  |  |
| Urgent Withdrawal |  |  |  |  | 2 / 2 ok | 20 / 12 X |  |

Cast, range and cooldown agree for most of the kit. Differences: Unsteady Miasma costs 35 Volatility in the client (wiki 40); Bio Shell casts in 1.9 s (wiki 3.0); Feedback reaches 20 m (wiki 15); Urgent Withdrawal recharges a charge in 12 s (wiki 20); the bots have a 1 s cooldown in the client while the wiki gives Bruiser Bot 30 s; Flak Cannon has no cast time (wiki 1.2 s).

### Esper numbers

| Ability | Cast s | Channel s | Cooldown s | Range m | Charges | Recharge s | Cost |
|---|---|---|---|---|---|---|---|
| Telekinetic Strike | 1.25 / 1.25 ok |  | 0 / 0 ok | 30 / 30 ok |  |  |  |
| Mind Burst |  |  | 0 / 0 ok | 25 / 25 ok |  |  | res1 1 / res1 1 ok |
| Concentrated Blade |  |  |  | 30 / 30 ok | 2 / 2 ok | 10 / 12 X |  |
| Blade Dance |  | 3.0 / ? ? | 15 / 0 X | 10 / 10 ok |  |  |  |
| Telekinetic Storm |  |  | 0 / 0 ok | 30 / 35 X |  |  |  |
| Mind Over Body | 2.25 / 1.25 X |  | 0 / 0 ok |  |  |  | focus 35 / focus 22 X |
| Bolster |  |  |  | 35 / 35 ok |  | 10 / 0 X | focus 12 / focus 70 X |
| Reverie |  |  | 0 / 0 ok | 25 / 25 ok |  |  | res1 1 / res1 1, focus 89 ok |
| Phantasmal Armor |  |  | 45 / 45 ok | 35 / 35 ok |  |  | focus 30 / focus 149 X |
| Soothe |  |  |  | 30 / 30 ok |  |  |  |
| Crush |  |  | 35 / 35 ok | 25 / 25 ok |  |  |  |
| Restraint |  |  | 35 / 35 ok | 25 / 25 ok |  |  |  |
| Psychic Frenzy | 1.25 / 0.5 X |  | 0 / 0 ok | 10 / 10 ok |  |  |  |

Mind Burst, Telekinetic Strike, Crush, Restraint and Phantasmal Armor agree on range and cooldown. Focus costs are far apart and not in one direction: Mind Over Body 22 (wiki 35), but Bolster 70 (12) and Phantasmal Armor 149 (30). Mind Over Body casts in 1.25 s (wiki 2.25). Blade Dance has no cooldown in the client (wiki 15 s), and Telekinetic Storm reaches 35 m (wiki 30). The Psi Point cost of Telekinetic Storm is not in the cost row of the client (it has none there), so that cost was left out of the comparison.

### Medic numbers

| Ability | Cast s | Channel s | Cooldown s | Range m | Charges | Recharge s | Cost |
|---|---|---|---|---|---|---|---|
| Discharge |  | 1.25 / 1.25 ok | 0 / 0 ok | 15 / 15 ok |  |  |  |
| Gamma Rays | 1.25 / 1.25 ok |  | 0 / 0 ok | 17.5 / 20 X |  |  | act 2 / act 2 ok |
| Nullifier |  |  | 15 / 8 X | 20 / 15 X |  |  |  |
| Fissure |  |  | 13 / 12 X | 15 / 15 ok |  |  |  |
| Devastator Probes |  |  | 10 / 12 X | 30 / 15 X |  |  |  |
| Quantum Cascade |  | 1.5 / ? ? | 0 / 0 ok | 25 / 12 X |  |  | act 1 / act 1 ok |
| Emission |  | 1.25 / 1.25 ok | 0 / 0 ok | 15 / 15 ok |  |  | focus 3 / focus 15 X |
| Crisis Wave |  |  |  | 15 / 17.5 X |  |  | act 2 / act 2, focus 152 ok |
| Dual Shock |  |  | 9 / 10 X | 15 / 15 ok |  |  | focus 23 / focus 34 X |
| Mending Probes |  |  | 10 / 12 X | 30 / 15 X |  |  | focus 22 / act 1, focus 73 X |
| Triage |  |  | 7 / 0 X | 30 / 30 ok |  |  | focus 9 / focus 42 X |
| Flash |  |  | 13 / 15 X | 25 / 17.5 X |  |  | focus 27 / act 1, focus 80 X |
| Paralytic Surge |  |  | 26 / 25 X | 15 / 15 ok |  |  |  |
| Urgency |  |  | 20 / 20 ok | 25 / 20 X |  |  |  |
| Atomize |  |  | 7 / 10 X | 15 / 15 ok |  |  |  |
| Magnetic Lockdown | 1.25 / 0 X |  | 13 / 25 X | 15 / 15 ok |  |  |  |
| Recharge |  |  | 38 / 45 X |  |  |  |  |
| Barrier |  |  | 38 / 60 X | 30 / 30 ok |  |  | focus 43 / focus 100 X |

The widest gap. Cooldowns are 1 to 3 s off for Fissure, Dual Shock, Mending Probes, Paralytic Surge and Atomize, and 7 to 22 s off for Nullifier (15 vs 8), Magnetic Lockdown (13 vs 25), Barrier (38 vs 60) and Recharge (38 vs 45). Ranges differ for Nullifier (20 vs 15), Devastator Probes (30 vs 15), Quantum Cascade (25 vs 12), Flash (25 vs 17.5) and Mending Probes (30 vs 15). Focus costs are 1.5 to 5 times the wiki figures: Crisis Wave 152 (32), Flash 80 (27), Mending Probes 73 (22), Triage 42 (9), Barrier 100 (43). Mending Probes, Flash and Devastator Probes also cost one Actuator each in the client, which the wiki does not list.

### Spellslinger numbers

| Ability | Cast s | Channel s | Cooldown s | Range m | Charges | Recharge s | Cost |
|---|---|---|---|---|---|---|---|
| Quick Draw |  | 1 / 1 ok | 0 / 0 ok | 25 / 25 ok |  |  |  |
| Charged Shot |  | 2.4 / ? ? | 7 / 10 X | 35 / 35 ok |  |  |  |
| Ignite | 1 / 1 ok |  | 0 / 0 ok | 35 / 35 ok |  |  |  |
| Wild Barrage |  | 2.5 / 2.5 ok | 12 / 12 ok | 25 / 25 ok |  |  |  |
| Chill | 1.3 / 1 X |  | 6 / 7 X | 35 / 35 ok |  |  |  |
| Rapid Fire |  | 1.0 / ? ? | 0 / 5 X | 25 / 25 ok |  |  |  |
| Flame Burst |  |  | 9 / 8 X | 35 / 35 ok |  |  |  |
| Runic Healing |  | 2 / 2 ok | 0 / 0 ok | 35 / 25 X |  |  | focus 5 / focus 16 X |
| Runes of Protection |  |  | 18 / 18 ok | 35 / 35 ok |  |  | focus 28 / focus 137 X |
| Vitality Burst |  | 2.6 / ? ? | 8 / 0 X | 25 / 25 ok |  |  | focus 13 / focus 61 X |
| Astral Infusion |  |  | 60 / 24 X | 35 / 25 X |  |  | focus 68 / focus 150 X |
| Healing Salve | 1 / 1 ok |  | 0 / 10 X | 20 / 20 ok |  |  | focus 15 / focus 68 X |
| Dual Fire | 1.6 / 1.6 ok |  | 5 / 6 X | 25 / 25 ok |  |  | focus 15 / focus 89 X |
| Gate |  |  | 30 / 30 ok | 17 / 17 ok |  |  |  |
| Flash Freeze |  |  | 30 / 30 ok | 25 / 25 ok |  |  |  |
| Void Slip |  |  | 60 / 50 X |  |  |  |  |
| Arcane Shock |  |  | 20 / 20 ok | 35 / 35 ok |  |  |  |

Casts, channels and ranges mostly agree (28 matches). Cooldowns differ for Charged Shot (10 vs 7), Chill (7 vs 6), Flame Burst (8 vs 9), Dual Fire (6 vs 5), Healing Salve (10 vs none), Astral Infusion (24 vs 60), Void Slip (50 vs 60), and Rapid Fire has a 5 s cooldown in the client (wiki none). Focus costs are 2 to 6 times larger in the client: Runic Healing 16 (5 per tick), Runes of Protection 137 (28), Vitality Burst 61 (13), Healing Salve 68 (15), Dual Fire 89 (15), Astral Infusion 150 (68).

### Stalker numbers

| Ability | Cast s | Channel s | Cooldown s | Range m | Charges | Recharge s | Cost |
|---|---|---|---|---|---|---|---|
| Shred |  |  |  | 6 / 6.5 ok |  |  |  |
| Impale |  |  |  | 6 / 7 X |  |  | ss 35 / ss 35 ok |
| Analyze Weakness |  |  | 8 / 60 X | 20 / 20 ok |  |  | ss 15 / none X |
| Ruin |  |  | 6 / 3 X | 6 / 6.5 ok |  |  | ss 10 / ss 40 X |
| Cripple |  |  | 6 / 0 X | 6 / 6.5 ok |  |  | ss 15 / none X |
| Neutralize |  |  | 0 / 0 ok | 6 / 6.5 ok |  |  | ss 15 / ss 15 ok |
| Punish |  |  | 8 / 0 X | 6 / 6.5 ok |  |  |  |
| Whiplash |  |  | 0 / 0 ok | 6 / 6.5 ok |  |  |  |
| Razor Disk |  |  | 10 / 10 ok | 30 / 30 ok |  |  | ss 20 / ss 20 ok |
| Nano Virus |  |  | 10 / 15 X | 6 / 6.5 ok |  |  | ss 30 / ss 10 X |
| Stagger |  |  | 25 / 25 ok | 8 / 8 ok |  |  |  |
| False Retreat |  |  | 30 / 25 X | 20 / 15 X |  |  |  |
| Pounce |  |  | 25 / 20 X | 25 / 25 ok |  |  |  |
| Tether Mine |  |  |  | 15 / 20 X | 2 / 2 ok | 45 / 35 X |  |
| Tactical Retreat |  |  | 45 / 30 X | 10 / 10 ok |  |  |  |

Three Suit Power costs and two cooldowns agree exactly (Impale 35, Neutralize 15, Razor Disk 20, Stagger 25 s, Razor Disk 10 s). Ruin costs 40 in the client (wiki 10) with a 3 s cooldown (wiki 6); Nano Virus costs 10 with a 15 s cooldown (wiki 30, 10 s); Analyze Weakness has a 60 s cooldown and no cost (wiki 8 s, 15). Cripple and Punish use charges and recharge times in the client where the wiki gives plain cooldowns.

### Warrior numbers

| Ability | Cast s | Channel s | Cooldown s | Range m | Charges | Recharge s | Cost |
|---|---|---|---|---|---|---|---|
| Relentless Strikes |  |  | 0 / 0 ok | 7 / 7 ok |  |  |  |
| Leap |  |  | 15 / 15 ok | 20 / 20 ok |  |  |  |
| Savage Strike |  |  | 10 / 9 X | 7 / 8 X |  |  |  |
| Whirlwind |  |  | 4 / 6 X | 7 / 7 ok |  |  |  |
| Menacing Strike |  |  | 0 / 0 ok | 7 / 7 ok |  |  |  |
| Jolt |  |  | 6 / 12 X | 15 / 20 X |  |  |  |
| Atomic Spear |  |  | 8 / 10 X | 7 / 7 ok |  |  |  |
| Kick |  |  | 20 / 20 ok | 7 / 7 ok |  |  |  |
| Plasma Blast |  |  | 15 / 15 ok | 30 / 30 ok |  |  |  |
| Flash Bang |  |  | 35 / 25 X | 20 / 20 ok |  |  |  |
| Grapple |  |  | 20 / 20 ok | 20 / 20 ok |  |  |  |
| Emergency Reserves |  |  | 90 / 25 X |  |  |  |  |

Kick, Leap, Plasma Blast and Grapple agree exactly. Differences: Jolt has a 12 s cooldown and 20 m range (wiki 6 s, 15 m), Whirlwind 6 s (wiki 4), Flash Bang 25 s (wiki 35), Atomic Spear 10 s (wiki 8), Savage Strike 9 s and 8 m (wiki 10 s, 7 m), Emergency Reserves 25 s (wiki 90).

## Attributes

The Attributes page and the six class pages describe a 2014 stat model: six primary attributes per character, each turned into
class-specific secondary ratings, with gear carrying the primaries.

| Claim (wiki) | Ours (client tables and code) | Class |
|---|---|---|
| The six primary attributes are Brutality, Finesse, Moxie, Tech, Insight and Grit | The client texts for the unit properties 0 to 4 and 40 (internal names Strength, Dexterity, Magic, Technology, Wisdom, Stamina) are exactly those words | matches (names) |
| Each point of a primary gives class-specific secondary ratings (for example Engineer Brutality: +0.25 Strikethrough and +0.50 Critical Severity; Esper Moxie: +0.61 Assault Power); 5 attributes x 6 classes | The unit-property table gives every primary a value per point of 0, no class has a secondary stat bonus or milestone group (all ids 0), gear carries no primaries (the 454 gear stat rows hold Strength once and the others never), and no level grants attribute points before 51. The final spell formulas read Assault and Support Power, not the primaries: the 52 damage and heal effects in the 1 to 15 kit use only the per-level, Assault Power and Support Power parameters. Our player seeds the primaries at 0 (`player_properties.ex`), and the damage code reads them only when a formula names them | differs (30 rows): the final build has no such conversion in the tables |
| Grit: +14 base health per point | The client's creature health rule is BaseHealth + 14 x Stamina (the [fidelity map](../community/fidelity-map.md), "Creature health and level"), so the factor 14 is the client's. Player health in our code reads BaseHealth only (200 per level; `PlayerProperties.max_health/2`), so a player's Stamina term (default 1, so +14) is not added | matches (6 rows, the factor); see follow-up 8 for the player term |
| Assault Power and Support Power are what damage and healing scale with | Assault Rating and Support Rating are 18 per level at the base, plus gear (`item_properties.ex` `primary/1`); the damage formula multiplies them by 0.25 (`GameFormula` 1266) | matches in kind |
| Attributes also grow slightly with each level | Base health 200 per level and the two ratings 18 per level; the client grants no attribute points until 51 | cannot tell (not counted) |

Why the client is likelier right here: the evidence is in four independent tables (value per point, class bonus ids, gear stat
rows, the spell formulas' parameters), and the wiki's own pages say the model changed during beta (the Attributes page and the
class pages disagree for the Medic: Brutality gives 0.50 Strikethrough on the Medic page and 0.25 on the Attributes page, Finesse
0.50 against 0.25 Deflect). The one thing that could still overturn it is a conversion done in client code that the tables do not
hold; the decompiled stat part of the damage routine (`damage_calculator.ex`, `stat_part`) does not contain one. What would settle
it: a retail character sheet at the final build with a known gear set.

Descriptive claims on the Attributes page (not counted above):

| Claim | Ours | Verdict |
|---|---|---|
| Shields absorb 50 percent of each hit | The share is item-driven: 25 percent plus 75 percent of the item's budget (`GameFormula` 1261, `item_properties.ex`); the common shield budget rows give 25, 62.5 or 81 percent. The damage code reads it from the unit (`damage_calculator.ex` `@shield_mitigation_max`, 175) | differs (a flat 50 is not a value in the tables) |
| Secondary stat set: Strikethrough, Critical Chance, Critical Severity, Armor Pierce, Lifesteal, Cooldown Reduction, Deflect, Deflect Critical, CC Resilience, Focus Recovery, Focus Cost Reduction, PvP Offense and Defense, shield regeneration and reboot | All exist as unit properties (32, 34, 47, 59 and 122, 25 and 137, 136, 33, 43, 64 and 165, 6 and 107, 135, 48 and 49, 176 and 178). "Shield Pierce" is the nearest to "Ignore Shield Base" (123) | matches in kind |
| Stats the final build has that the pages lack | Multi-Hit (29, 154), Glance (58, 164, 195), Vigor (57, 196), Intensity (56, 158), Tenacity, Hope, Toughness, Reflect, Heroism, Menace | the wiki is an older stat list |
| Around 6 to 8 percent Strikethrough at level 50; Deflect Critical capped at 15 percent for raid tanks | Level 50 and raid content | out of scope |
| No caps or diminishing returns are stated except the 15 percent tank figure | The client turns ratings into percentages through a shared routine (see `damage_calculator.ex`, about the rating function at 0x140453b60); the curve was not compared with a wiki number | cannot tell |
| "Armor" reduces physical, technology and magic damage | Armor (property 42) and the three resist properties (26 to 28) with mitigation offsets (144 to 146); the formula is in `damage_calculator.ex` `mitigation/2` | cannot tell (no wiki number to compare) |

## Gear, action set and tier claims

* **Gear.** The Armor and Items pages hold no text. The class pages name an armor type and a weapon per class, both of which match
  (see above). The wiki states no equip rule, no stat-cap rule and no item-level rule. The server's own equip rules are in the
  leveling guide note (slots and notices) and above (no proficiency check on equip).
* **Limited Action Set.** The wiki says eight slots (matches: `ActionSlotPrereq`, first eight slots), one point per level
  (differs: the client grants none before level 10; see C14 in the leveling note) and a tier upgrade at the 5th and 10th upgrade
  slot costing 5 tier points (out of scope here). These three rows are in the earlier note and are not counted again.
* **Tier 4 and tier 8 major upgrades** (every ability on the six ability pages). The tier numbers match the client's numbering
  (indexes 4 and 8), but the client opens tier index 4 at level 20 and index 8 at level 40 (`Spell4TierRequirements`, per the AMP
  note), so every one of them is out of scope for 1.0. They are counted as 6 rows (one per class), not per ability.

## Faults inside the wiki pages

These make a wiki figure unreliable even before comparing it with the client.

* Esper Abilities: the table under Mending Banner carries the Engineer's Feedback numbers (level 15, 8 s, 15 m) and upgrade lines.
* Medic Abilities: the table under Rejuvenator carries Flash's numbers; 14 of 30 abilities have no level; several tables lack levels, ranges or cooldowns; Protection Probes has "Amps" in the level column.
* Warrior Abilities: Plasma Wall and Plasma Blast have the same description and numbers; a Smackdown upgrade names "Breaching
  Strike", an ability the page does not list under that name.
* Spellslinger Abilities: the table under Ignite is headed "Quick Burst", a name from the Engineer page.
* Engineer Abilities: Hyper Wave's tier 4 line reduces a cooldown to 15 s that is already 15 s.
* Attributes against the class pages: the Medic's Brutality (0.25 against 0.50 Strikethrough) and Finesse (0.25 against 0.50
  Deflect) differ; the Magic Resistance entry describes Technology damage.

## Out of scope, noted

* Tier 4 and tier 8 major upgrade effects (levels 20 and 40 in the client), and the AMP and tier numbers beyond level 15.
* Engineer bots beyond the first two (the Diminisher Bot and the Repair Bot, which the wiki says unlocks through AMPS); the
  client's 1 to 15 kit has Artillerybot (4) and Bruiserbot (12) only. The AMP note covers unlock sources.
* The 14 abilities the wiki places at 15 or below that the client unlocks at 16 to 24 (counted as differs, but the abilities
  themselves are later content); Medic abilities without a wiki level at 16 or later.
* Level 50 stat targets (Strikethrough 6 to 8 percent, Deflect Critical 15 percent).
* Guild perks, influence, currencies and prestige on the Currencies, Influence and Perks pages (not class content).

## The five most important differences

1. **Ability unlock levels.** The client gives 3 abilities at level 1, then 4, 5, 6 (three), 7 (two), 8, 9 (two), 10 (two), 12
   (two) and 14 (two): 19 by level 15 for every class. The wiki's layout is 1, 2, 3, 4, 6, 9, 11, 13, 15. Only 15 of 101 stated
   levels agree; 14 abilities the wiki puts at 15 or below come at 18 to 24 in the client (for example Engineer Energy Auger 22 against
   11, Recursive Matrix 20 against 9, Esper Shockwave 22 against 6, Warrior Ripsaw 22 against 6). The ability pages are beta
   (January to March 2014); the client wins.
2. **Second stance and the Stalker's third Nano Skin.** Juggernaut (Warrior), Provoke (Engineer) and Nano Skin: Evasive (Stalker)
   need level 6, Nano Skin: Agile needs level 10 (prerequisites 39778 and 39779), where the wiki gives them all at level 1. A tank
   class is in its damage stance until level 6. Stance activate cooldowns in the tables are 30 to 60 s for the Warrior, Engineer, Esper and Medic against 90 to 150 s on the
   wiki (Stalker 25 s against 20, Spellslinger 0.5 s against 2).
3. **The attribute model.** The wiki's six primary attributes with class-specific conversions (36 rows) have no counterpart in
   the final tables: value per point 0, no class bonus ids, no primaries on gear, no attribute points before level 51, and no
   level 1 to 15 damage or heal effect that reads them. Assault and Support Power carry the scaling.
4. **Focus costs, and the Medic's Actuators.** Healer costs in the client are mostly 2 to 6 times the wiki's: Crisis Wave 152
   against 32, Phantasmal Armor 149 against 30, Runes of Protection 137 against 28, Triage 42 against 9, Barrier 100 against 43
   (Mind Over Body is lower, 22 against 35). Medic Mending Probes, Flash and Devastator Probes also cost one Actuator each in the client,
   where the wiki lists Focus only (or nothing). The Focus pool our server uses (1000) is a
   design choice with no source, so the scale of these costs is unchecked.
5. **Spell Surge.** The wiki: needs 50 Spell Power, drains while on, ends at empty. The client: surged abilities are separate
   spells that cost 25 Spell Power each (76002 is surged Quick Draw), and the buff persists while Spell Power is above 25;
   regeneration in our server is a flat 5 percent per second (designed), against "slow in combat, fast out of combat" on the page.

## Follow-ups

Items that differ and matter for levels 1 to 15, most important first. Each says what would settle it.

1. **Tank stance gates.** Confirm end to end that a new Warrior, Engineer or Stalker has only the damage stance until level 6
   (Stalker's Agile until 10), and that nothing in the UI or a test assumes the tank stance from level 1. Settles: the decoded
   `LevelUpUnlock` notices around level 6 and a retail recording of a level 5 to 6 tank.
2. **Focus economy at 6 to 15.** The pool (1000) and recovery (1.1 percent per second) are designed; healer costs run 16 to 152
   per cast. Find the client's base Focus (the `GetMaxFocus` path in `vital.ex` names the code) or a recording of a level 10
   healer's Focus bar before tuning. Settles: a recording or the client's player-base routine.
3. **Medic Actuator loop.** Medic heals cost Actuators and ours regenerate one per 1.5 s out of combat only (designed). Check that
   a healer at levels 6 to 15 can keep casting from builders alone (Discharge, Emission, Power Charge), and look at the
   unreferenced "Medic - Core Decay" row (spell 42578: -1 on vital 6 every 3 s while out of combat), which may be an old design or
   a missing rule. Settles: a recording of Medic play and whether any spell or script grants 42578.
4. **Spell Surge and Spell Power.** The surge cost (25 each), the persistence threshold (25, read from a prerequisite) and the
   5 percent per second regeneration are designed readings; the wiki's 50-to-activate does not appear in the tables. Settles:
   a recording of a Spellslinger's bar, or the surged spells' own cost rows (76002).
5. **Warrior Kinetic Energy.** Our decay is out of combat only (designed); the wiki says it decays in combat too unless the
   Warrior builds or spends. Menacing Strike builds 150 in the tables (wiki 300). Settles: a recording of a pull with the bar
   visible.
6. **Equip rules on the server.** `inventory.ex` accepts any item whose slot flags fit, so a modified client could wear heavy
   armor on an Esper; the client enforces proficiency. Decide whether the server should check `Class.startingItemProficiencies`
   (and the item's required level) on equip. Not a wiki difference, but the wiki's armor claims make it visible.
7. **Record the era of the wiki levels.** The ability layout is a beta layout; nobody should align `SpellLevel` to it. Add the
   rows proposed below to `docs/community/ground-truth.md` so the next reader finds the verdict.
8. **Player health term.** The client's creature rule adds 14 per Stamina; our player health reads BaseHealth only, so a player
   is 14 health short if the client does the same for players (7 percent at level 1). Settles: a player capture from the
   NexusForever database, or a level 1 health figure from a recording.
9. **Shield mitigation of starter shields.** Verify that the level 1 to 15 shields our server hands out land in the 25 to 81
   percent range the formula gives, and not at the wiki's flat 50 (no change expected; this is a check).
10. **Cooldown and range spot checks.** The 85 number differences are small except Medic (27 of 48). Unless a recording shows a
    kit feeling wrong, keep the client's numbers; no code change is proposed.

## What could not be looked up

* Tier 4 and tier 8 effect numbers (level 20 and 40 upgrades) and the per-ability text of the later tiers.
* How the resource builders are attached to each ability (the hidden "Add N" spells are proxied from the ability spells; only the
  Warrior's Relentless Strikes and Menacing Strike amounts were traced).
* Stance durations and effects (Overdrive 8 s, Bulwark 10 s, Eradicate and Provoke 20 s, Spectral Form 10 s, Energize 8 s).
* Whether the cooldown shown on a stance activate spell is the one a player experiences.
* Focus pool size and the base Focus recovery of a player in the final build.
* The Equipment, Gear, Stats and Paths pages (not in the crawl or not about classes).
* Any retail recording; all verdicts here are from the tables and the code.

## Proposed rows for the source table in `docs/community/ground-truth.md`

Not applied here (another change edits that file). Columns match the existing table.

| Source | Era | What it can settle | How far to trust it |
|---|---|---|---|
| IGN WildStar wiki, class and ability pages (Engineer, Esper, Medic, Spellslinger, Stalker, Warrior and their Abilities pages; https://www.ign.com/wikis/wildstar/Classes) | Ability pages dated January to March 2014 (closed beta), class pages July 2014 (launch window) | Class names, armor type, weapon, playable races and the resource names; the 2014 design of the six-attribute model; the beta ability layout | Medium for armor, weapon, race and resource names (all match the client). Low for ability levels (15 of 101 agree), numbers (130 of 222 agree) and the attribute model (the final tables have no such conversion). Copy-and-paste faults on several pages |
| IGN WildStar wiki, Attributes page (https://www.ign.com/wikis/wildstar/Attributes) | Dated 2014-06-24 (launch) | Names of the stat set; the launch stat model | Low: disagrees with the class pages for the Medic and with the final build's tables on conversions and the shield share |
