# The WildStar patch notes archive reviewed against Bezgelor (2026-10-28)

Research only. No code or data changed. The archive gives the order of every balance and content change from the
launch window of 2014 to the last patch of 2018, so it tells which era a number belongs to and what the final value
was. This note builds a timeline index, extracts the facts that change a value over time for levels 1 to 15 and the
systems the 1.0 scope touches, compares the final state with our client tables and server code, and says which open
questions in the three earlier notes it settles
([leveling guide](2026-10-28-ign-leveling-guide-comparison.md),
[classes and attributes](2026-10-28-ign-classes-and-attributes-comparison.md),
[AMPs, tier points and the Primal Matrix](2026-10-28-amp-tier-primal-matrix.md)).

## 0. Summary

* **Coverage.** 124 patch-note files, post dates 2014-05-21 to 2018-09-25: from the launch window to the last patch
  of the live game (1.7.8). No beta notes. Three real holes: 1.7.5 to 1.7.7 are absent (293 days between the last
  1.7.4 file and 1.7.8), nothing between 1.6.4 (2016-12-05) and 1.7.0 (2017-03-08), nothing between 2015-07-07
  and the Reloaded notes (2015-09-14). Section 1.
* **The client tables we run are the final build.** Every one of 18 rows checked (damage coefficients, cooldowns,
  charges, cast times, a rating soft cap) equals the last value a patch note gives for it. The newest anchors are
  Stalker Punish and Decimate (1.7.0, 2017-03-08) and Engineer Unsteady Miasma (1.6.3, 2016-11-15). Where the
  client and an older source disagree, the client is the final value and the older source is an earlier era
  (section 4.1).
* **Settled by the notes** (section 5): ability slots open at 1, 1, 1, 4, 5, 7, 9, 10 (the final form, after a
  first Reloaded form of 1, 2, 3, 4, 5, 7, 9, 10); support stances at level 6; Kel Voreth level 25 and Sanctuary
  level 40 (Reloaded); ground mounts and hoverboards learnable at level 3 from 2015-06-02; dyes from level 3; the
  Prime cap of 15 for every dungeon and expedition (1.7.4), so the owner post's 9 is an older state; Astrovoid is
  Riot in the Void; the Primal Matrix post's omnibit figures (120 a week, 360 for a subscriber) are consistent with
  a 200 percent Signature bonus, and the last patch sets one cap of 100,000 for everyone; the extra AMP and tier
  point sources explain the owner post's totals of 48 and about 57 at level 50.
* **Not supported by the notes:** that Elder Gems were replaced in Reloaded (they stay, with a weekly cap raised to
  250, to at least 2016-06-22).
* **Biggest differences from our server** (section 4.2): the last patch makes every account Signature, which gives
  +25 percent experience and Elder Points, +25 percent on currency, Renown, Prestige, Glory and crafting vouchers,
  and +50 and +25 percent reputation, and our experience code grants none; Warrior Kinetic Energy appears to decay
  in combat as well (we decay out of combat only); resurrection restores at least 50 percent Focus (100 percent in
  arenas, battlegrounds and warplots) and we found no such rule; no weekly omnibit cap.
* **Still open:** whether ability points and AMP power start at level 10 or earlier in the final build (the notes
  never state a start level), the Focus pool size and recovery, the Medic Actuator regeneration, the Menacing Strike
  energy per swing.

## 1. Source, licence and how far to trust it

| Item | Value |
|---|---|
| Repository | https://github.com/heyiamsven/Wildstar-Patch-Notes-Archive (public) |
| Read at | commit `346eed7edbe38fdfc72907fe98bd5cba7d8f12cd` ("Update README.md"), shallow clone on 2026-10-28 |
| Content | `README.md` and 124 Markdown files named `<post date> - <title>.md`, extracted from a backup of the official WildStar forums; each has the forum author and the post time |
| Licence | none stated. The README says the rights in the text belong to the owners of WildStar, and that the archive is a non-commercial historical copy |
| Our handling | The text is data and is not copied into this repository. Everything below is a fact (a number, a level, a date, which build changed what) in our own words with a citation by timeline row (section 2) |

The first file is 2014-05-21 and the last 2018-09-25, post dates (the forum posts are dated in UTC). A game date in a
title is often a day later than the post date (the file of 2015-09-28 is "Reloaded"; the file of 2015-10-20 is
"21 October 2015"). Three files carry the post date 2017-06-06 but describe patches of 3 May, 17 May and 7 June 2017.

File counts by post year: 2014 56, 2015 29, 2016 24, 2017 14, 2018 1.

Largest gaps between consecutive files: 293 days (2017-12-06 to 2018-09-25), 93 days (2016-12-05 to 2017-03-08),
69 days (2015-07-07 to 2015-09-14), 62 days (2017-04-05 to 2017-06-06). The 2018 file is numbered 1.7.8, so 1.7.5,
1.7.6 and 1.7.7 are missing or were never posted. No file exists for the pre-launch beta, and none is named Drop 6;
the archive uses the word "Drop" once (the 2014-08-05 file speaks of changes made "in Drop 2").

How far to trust it:

* **Authoritative on intent and on the order of changes**, because it is the developers' own change list. Thin on
  numbers before 2015: the 2014 posts mostly say "fixed" or "adjusted" without a value. From Drop 3 (Genesis
  Prime, 2014-11) the class sections give coefficients, and from 1.6.0 the healer sections give costs.
* **A change list, not a state list.** A value that no patch touched never appears. A line that says "reduced to
  X" gives X only for that change; the final state is the last such line, which section 4.1 confirms against the
  client.
* **Incomplete in places.** Hotfixes were not always posted; the Reloaded system posts (the new stat model, the
  rune rework) are described only through their consequences in the notes.
* **Within one post, lines can be edits in sequence.** The 1.6.0 Medic Recharge entry gives a cooldown of 45 seconds
  and later 20 seconds in the same list (section 4.1).
* **The "Drop" labels** (Drop 1 Strain, Drop 2 Sabotage, Drop 3 Genesis Prime, Drop 4 Protogames Initiative, Drop 5
  Invasion: Nexus) are the community's and our other notes', not the archive's. They agree with the archive's one
  use ("Drop 2" for the 2014-07-31 patch) and with the labels already in our ground-truth facts (the Dulfy guide of
  2014-07-07 as "Drop 1 (Strain)", the Jabbithole pages of 2015-04 as "Drop 4"). The archive has no Drop 6;
  the major patch after Invasion is Reloaded. The version numbers 1.0.9, 1.0.12, 1.5.1 and from 1.6.0 on are the
  titles'; "1.5.0" for Destination Arcterra and "1.5.2/1.5.3" for the June 2016 files are inferred from the next
  titled patch.

How this review read it: every file's opening was read and every file was swept with keyword searches (levels,
unlocks, AMP and tier points, currencies, Signature and free players, mounts, death, durability, housing, each
base ability of the six classes). These were read in substantial part: Reloaded (2015-09-28), Genesis Prime
(2014-11-10), Protogames Initiative (2015-02-03), Invasion (2015-05-05), Destination Arcterra, 1.5.1, 1.6.0 (the
class and healer sections) and every patch from 1.7.0 to the last. Class details for abilities above level 15 were
not extracted.

Evidence label for the other sources the eras of this note use: the client tables are the final build; Jabbithole
pages are Drop 5 and older; the IGN wiki pages are launch (2014) or beta; the NexusForever database is final era.

## 2. Timeline index

Row ids (T001 to T124) are the files in post-date order; the later sections cite them. A file is
`<post date> - <title>.md` in the archive root. "Build" is the build number a title or a post gives; most posts give
none. Main eras: launch window (T001 to T021), Drop 1 Strain (T022), Drop 2 Sabotage (T031), Drop 3 Genesis Prime
(T049), Drop 4 Protogames Initiative (T059), Drop 5 Invasion: Nexus (T069), Reloaded and free to play (T078),
Destination Arcterra (T091), 1.6.0 Redmoon Rising (T101), 1.7.0 Primal Matrix and Prime difficulty (T110),
1.7.3 Homecoming (T119), the last patch 1.7.8 (T124).

### 2.1 The major patches

| Row | Post date | Patch | What it changed (for this review) |
|---|---|---|---|
| T022 | 2014-06-26 | 1.0.9 Feel the Strain! (Drop 1) | Blighthaven and Northern Wastes (level 50 zones); automatic rescue of players stuck under the world |
| T031 | 2014-07-31 | 1.0.12 Sabotage! (Drop 2) | Daggerstone Pass battleground (level 30 and up, 15 against 15; practice brackets 30-49 and 50) |
| T041 | 2014-09-10 | game update of 2014-09-11 | Genesis Key attunement overhaul; many new sources of AMP Power and Ability Tier Point items (section 3.2) |
| T046 | 2014-10-14 | Megaserver | one realm per region, surname system |
| T049 | 2014-11-10 | Mystery of the Genesis Prime (Drop 3) | The Defile and OMNICore-1; option to skip the arkship and start at level 3; rental mounts; quest money +140 percent; stance and power-stat normalisation; Action Sets 3 and 4 on the Elder Gem vendor |
| T059 | 2015-02-03 | The Protogames Initiative (Drop 4) | Protogames Academy (level 10), Ultimate Protogames, Fragment Zero expedition (from level 6), Glory currency, quest experience +15 percent for levels 6 to 49, world loot overhaul |
| T069 | 2015-05-05 | INVASION: Nexus (Drop 5) | new costume system, collectible pets, a broad class rework (Warrior Power Link and Rampage, Engineer Mortar Strike, Stalker, Esper) |
| T074 | 2015-06-01 | game update of 2015-06-02 | ground mounts and hoverboards learnable at level 3 |
| T078 | 2015-09-28 | WildStar: Reloaded (free to play) | Signature accounts, abilities free to unlock, slots at 1, 2, 3, 4, 5, 7, 9, 10, support stances at 6, new stat system, Kel Voreth level 25, Sanctuary level 40, Cryo Awakening Protocol, dyes from level 3 |
| T091 | 2016-03-30 | Destination Arcterra (1.5.0, inferred) | Arcterra and the Vault of the Archon; early-game gear stats raised; expedition queue rule; Genesis Key by quest |
| T094 | 2016-05-03 | 1.5.1 | level 1 characters have their first three abilities and slots; Novice and Veteran start; provisional licence from the Rucksack (level 3) |
| T098 | 2016-07-13 | 1.5.4 | multi-queue; AMP and tier items made account tradeable; Promissory Notes become an account currency |
| T101 | 2016-08-16 | 1.6.0 Redmoon Rising | Redmoon Terror raid; Glory replaces Renown in expeditions and adventures; healer Focus costs set; glance soft cap 60 percent; Surge Focus Drain removed |
| T107 | 2016-11-08 | 1.6.2 | cross-faction grouping and social features; PvP leaderboards |
| T109 | 2016-12-05 | 1.6.4 | colour shifting of housing decor (10 gold or 1 Service Token) |
| T110 | 2017-03-08 | 1.7.0 The Primal Matrix | the Primal Matrix for level 50 players; Prime difficulty; Coldblood Citadel; Evil from the Ether; scaled-content health; Stalker rework |
| T119 | 2017-09-06 | 1.7.3 Homecoming | Communities, Residential Renovation, Prime Sanctuary and Deep Space Exploration |
| T122 | 2017-10-31 | 1.7.4 Primetime | Genetic Archives Prime 1; Prime cap 15 for all dungeons and expeditions; item level cap 170 |
| T124 | 2018-09-25 | 1.7.8 (the last) | every account gets Signature benefits; C.R.E.D.D. Exchange disabled; omnibit cap 100,000; essence multipliers; item level cap 250 |

### 2.2 Every file

| Row | Post date | Title (after the date) | Build | What it changed, in one line |
|---|---|---|---|---|
| T001 | 2014-05-21 | Update Notes | | launch-window post (102 KB): stability, localisation, guild perks while mounted, ground mounts double jump, creature spell fixes |
| T002 | 2014-05-23 | Update Notes - Build 6697 | 6697 | final intro videos; Malgrave reputation vendors; Stormtalon normal health 225k; C.R.E.D.D. Exchange has no listing limit |
| T003 | 2014-05-29 | Update Notes | 6708 | Drusera story instances open to all; Kraggar stays up until killed or one week; Kel Voreth boss health raised; dungeon minimum-level bug fixed |
| T004 | 2014-05-30 | Update Notes - Build 6610 | 6610 | arkship minimaps; Bloodfire Arena event disabled |
| T005 | 2014-05-30 | Update Notes - Build 6710 | 6710 | Wild Barrage fix; French and German text |
| T006 | 2014-05-30 | Update Notes - Build 6710.6 | 6710.6 | two-step login fix; Warplot matchmaking; level-appropriate secret stashes |
| T007 | 2014-05-31 | Update Notes | | guest realm queue and queue exploit fixes |
| T008 | 2014-06-02 | Update Notes | | novice harvesting tools cost 5 copper; AFK detection |
| T009 | 2014-06-03 | Update Notes - Build 6714 | 6714 | both factions allowed on one PvP realm |
| T010 | 2014-06-05 | Update Notes - Build 6714 | 6714 | practice arenas and battlegrounds give no loot; PvP runes only in PvP gear |
| T011 | 2014-06-06 | Update Notes - Build 6714 | 6714 | rested experience calculation fixed |
| T012 | 2014-06-07 | Update Notes - Build 6714 | 6714 | Siege of Tempest Refuge gold threshold 95 percent; Genetic Archives balance |
| T013 | 2014-06-10 | Update Notes - Build 6723 | 6723 | EULA; AMD performance; assorted fixes |
| T014 | 2014-06-12 | Update Notes - Build 6723.1 | 6723.1 | Elemental Life Drain values lowered |
| T015 | 2014-06-13 | Update Notes - Build 6731 | 6731 | guild invite filter; mail spam report; riding-skill double charge fixed |
| T016 | 2014-06-13 | Update Notes - Build 6731.4 | 6731.4 | regional server crash |
| T017 | 2014-06-15 | Update Notes - Build 6723 | 6723 | PvP scoreboard crash |
| T018 | 2014-06-17 | Update Notes | | server stability; War of the Wilds objectives |
| T019 | 2014-06-20 | Update Notes - Build 6745 | 6745 | riding skills become Advanced and Expert Riding Licenses (items to consume) |
| T020 | 2014-06-21 | Update Notes - Build 6745.3 | 6745.3 | the server enforces the 5 second wait before resurrecting |
| T021 | 2014-06-26 | Update Notes - Build 6745.4 | 6745.4 | Repair All button; Stalker Last Stand |
| T022 | 2014-06-26 | Update Notes - Feel The Strain! - 1.0.9 | | Drop 1: Blighthaven, Northern Wastes, Path Hoard-O-Tron vendors |
| T023 | 2014-06-28 | Update Notes - Build 6745.10 | 6745.10 | mining micros |
| T024 | 2014-07-03 | Update Notes | | Eldan gauntlet display; guild bank tab |
| T025 | 2014-07-03 | Update Notes | | decor crate limit 800; rated PvP matching; Blighthaven boss rework |
| T026 | 2014-07-11 | Update Notes | | two-step verification mount (Retroblade, level 15 and up) |
| T027 | 2014-07-15 | Update Notes | | dungeon AMPs drop in every dungeon and from every boss; arena teams need max level |
| T028 | 2014-07-16 | Update Notes | | AMP Power Upgrades and Ability Tier Point Unlocks more likely in world loot; adventure rewards raised |
| T029 | 2014-07-18 | Update Notes | | Power Corrupts and Guardians of the Grove fixes |
| T030 | 2014-07-23 | Update Notes | | event credit fix |
| T031 | 2014-07-31 | Update Notes - Sabotage! - 1.0.12 | | Drop 2: Daggerstone Pass; a long fix list including Spell Surge cast rules |
| T032 | 2014-07-31 | Update Notes | | Stalker Punish tier 4 stacking; surged Ignite GCD |
| T033 | 2014-08-05 | Update Notes | | body types altered "in Drop 2" restored; ranked matchmaking |
| T034 | 2014-08-07 | Update Notes | | crash and leaderless-guild fixes |
| T035 | 2014-08-08 | Update Notes | | Wild Barrage line of sight; Esper and Warrior ability-point overspend bug |
| T036 | 2014-08-13 | Update Notes | | instant-cast and charged-ability exploits; Stormtalon |
| T037 | 2014-08-27 | Update Notes | | translations; AMP and ability unlock items exposed to the exchange |
| T038 | 2014-08-28 | Update Notes | | Elder Gem vendor gear can be sold back; gadget refund |
| T039 | 2014-08-28 | Update Notes | | stuck-in-group bug |
| T040 | 2014-09-04 | Update Notes | | Malgrave reputation; Sanctuary peeps give no loot or experience |
| T041 | 2014-09-10 | Update Notes | | Genesis Key attunement; more AMP and tier point sources; Megaserver wording |
| T042 | 2014-09-12 | Update Notes | | Spatial Shift; Gamma Rays revert |
| T043 | 2014-09-25 | Update Notes | | Medic Discharge and Emission fix (Emission re-purchase); Technologist talent |
| T044 | 2014-10-01 | Update Notes | | launcher EULA; Disabler gadget; item specials while mounted |
| T045 | 2014-10-04 | Update Notes | | Crimson Badlands AMP Power Upgrade consumed correctly |
| T046 | 2014-10-14 | Update Notes - Megaserver | | Megaserver; surnames; character select shows more than six |
| T047 | 2014-10-23 | Update Notes | | Pristine Genesis Key from Ohmna; Engineer fixes |
| T048 | 2014-10-28 | Update Notes | | free transfers between PvP and PvE realms; Datascape fixes |
| T049 | 2014-11-10 | Mysteries of the Genesis Prime Update Notes | | Drop 3: the long notes (section 3) |
| T050 | 2014-11-11 | Mystery of the Genesis Prime - Patch Note Summary | | short form of T049: skip-arkship option at level 3, rental mounts, world boss respawn 2-3 hours, transmat 30 minutes, Bronze medal attunement |
| T051 | 2014-11-12 | Game Update | | crashes; vendbot restock; Festival plug |
| T052 | 2014-11-18 | Game Update Notes | | Esper AMP; arkship exit terminals |
| T053 | 2014-11-20 | [Hotfix] Game Update | | retail-key headwrap; Eldan Gauntlet rune slots; tank stance threat bonus 275 percent |
| T054 | 2014-12-09 | GAME UPDATE | | Medic heal-debuff stacking; realm-transfer lock bug |
| T055 | 2014-12-16 | Bi-Weekly Update | | tier-change disconnect fix; Sanctuary normal enterable at 47; Prestige gear for levels 10 to 49 half price |
| T056 | 2014-12-16 | Hotfix Notes | | Engineer bots; OMNICore-1 rewards |
| T057 | 2015-01-13 | Game Update | | PvP imbuement counts; practice queue system; class fixes |
| T058 | 2015-01-20 | Game Update | | Avatus Danger Room; Phase Punch cast time |
| T059 | 2015-02-03 | The Protogames Initiative | | Drop 4 (section 3) |
| T060 | 2015-02-04 | [HOTFIX] | | unintended soulbinds reversed; AMP and tier unlock prerequisites on the Elder Gem vendor |
| T061 | 2015-02-10 | Game Update | | Spellslinger Astral Infusion; imbuement faction requirements |
| T062 | 2015-02-13 | Hotfix Notes | | Mech Assault; dungeon fixes |
| T063 | 2015-02-19 | Hotfix | | French level-up screen crash |
| T064 | 2015-03-03 | Game Update | | rental mount fix; Prestige cap 10,000; PvP vendor sells unlimited-use AMP and tier unlocks for Prestige; respawn in the starter ring after a wipe |
| T065 | 2015-03-16 | Game Update | | Datascape Glory; consumable fixes |
| T066 | 2015-03-20 | Hotfix Notes | | duplicate-cast bug (Diminisherbot, Kel Voreth bone traps) |
| T067 | 2015-03-31 | Game Update | | Datascape item tiers |
| T068 | 2015-04-14 | GAME UPDATE | | mount flair binding |
| T069 | 2015-05-05 | INVASION Nexus Patch Notes | | Drop 5 (section 3) |
| T070 | 2015-05-06 | HOTFIX Notes | | AMP selections in action sets (free reset) |
| T071 | 2015-05-08 | Hotfix Notes | | Stalker |
| T072 | 2015-05-12 | Hotfix Notes | | Spellslinger |
| T073 | 2015-05-19 | Game Update | | Enhanced Pumera pet; Relentless Strikes energy fix; licence stacking with sprint |
| T074 | 2015-06-01 | GAME UPDATE | | mounts and hoverboards learnable at level 3; shared quest kill credit |
| T075 | 2015-06-23 | Game Update Notes | | artifact weapon quests; class fixes |
| T076 | 2015-07-07 | Game Update Notes | | costume swap once per 15 seconds and not in combat |
| T077 | 2015-09-14 | Update Notes | | server lag fix before Reloaded |
| T078 | 2015-09-28 | Update Notes - WildStar Reloaded | | free to play (section 3) |
| T079 | 2015-10-06 | Game Update Notes | | fixes; Full realm status |
| T080 | 2015-10-14 | GAME UPDATE NOTES | | Genesis Key repriced; dye cost lowered; omnibit weekly reset fix |
| T081 | 2015-10-20 | GAME UPDATE NOTES | | dungeon AMP and tier items bind on equip and tradeable; world drop rate of them cut; buy and repair costs reduced |
| T082 | 2015-10-31 | GAME UPDATE NOTES | | Advanced Riding License needs level 40; rune specials rebalanced on item budget |
| T083 | 2015-11-11 | Game Update Notes | | Cryo-Plex arena; Prestige cap 12,000; battleground rewards up; Grimvault and Malgrave transport levels |
| T084 | 2015-11-18 | GAME UPDATE NOTES | | flask and omnibit display fixes |
| T085 | 2015-12-09 | GAME UPDATE NOTES | | Medic Focus costs lowered; resource cost taken at cast time; Signature banner |
| T086 | 2016-01-14 | GAME UPDATE NOTES | | Warrior and Engineer tier adjustments; store fixes |
| T087 | 2016-01-26 | GAME UPDATE NOTES | | NPC difficulty and damage before level 15 adjusted |
| T088 | 2016-02-09 | GAME UPDATE NOTES | | rare creature gold fix |
| T089 | 2016-02-24 | GAME UPDATE NOTES | | Signature +200 percent weekly omnibit limit and drops; PvP-flag kills give Prestige |
| T090 | 2016-03-16 | GAME UPDATE NOTES | | PvP realms merged into PvE realms |
| T091 | 2016-03-30 | Game Update Notes - Destination Arcterra | | Arcterra (section 3) |
| T092 | 2016-04-13 | Game Update Notes | | Boss Hunter; Arcterra ship needs level 48 |
| T093 | 2016-04-20 | GAME UPDATE NOTES | | bag unequip fix |
| T094 | 2016-05-03 | 1.5.1 Game Update Notes | | first three abilities at level 1; Novice and Veteran start (section 3) |
| T095 | 2016-05-17 | GAME UPDATE NOTES | | Rapid Fire; exit window |
| T096 | 2016-06-06 | Game Update Notes | | World Story instances in the finder; daily quests for OMNICore-1 and the Vault |
| T097 | 2016-06-22 | Game Update | | Elder Gem vendor AMP and ability unlock tooltips; PvP flag rallies gear to item level 90 |
| T098 | 2016-07-13 | 1.5.4 Game Update Notes | | multi-queue; AMP and tier items account tradeable; Promissory Notes account currency; level 50 boost |
| T099 | 2016-07-21 | 1.5.4 Alfa | | multi-queue fixes; boost tokens usable without restart |
| T100 | 2016-08-10 | 1.5.4 Bravo | | role selection; Path point items not duplicated |
| T101 | 2016-08-16 | 1.6.0 Redmoon Rising Game Update Notes | | Redmoon Terror; healer rework (section 3) |
| T102 | 2016-08-25 | 1.6.0 Alfa | | Glory vendors sell Renown pouches; Engineer AMP fix |
| T103 | 2016-09-13 | 1.6.0 Bravo | | Energize visuals |
| T104 | 2016-09-27 | 1.6.1 | | class requirements removed from starter gear; login rewards |
| T105 | 2016-10-11 | 1.6.1 Alfa | | verification code in the launcher; armor debuff fix |
| T106 | 2016-10-26 | 1.6.1 Bravo | | Farside platforms; store |
| T107 | 2016-11-08 | 1.6.2 | | cross-faction grouping; leaderboards |
| T108 | 2016-11-15 | 1.6.3 | | Redmoon Mutiny; Engineer Unsteady Miasma redesign |
| T109 | 2016-12-05 | 1.6.4 | | colour-shifted decor (10 gold or 1 Service Token); account-wide dyes |
| T110 | 2017-03-08 | 1.7.0 Game Update Notes | | Primal Matrix and Prime difficulty (section 3) |
| T111 | 2017-03-21 | 1.7.0 Alfa | | matrix quests in raid groups; small fixes |
| T112 | 2017-04-05 | 1.7.0 Bravo | | world boss essence bonus fix |
| T113 | 2017-06-06 | 1.7.1 Alfa (17 May 2017) | | Sigil of Recovery and Portable Black Hole point costs |
| T114 | 2017-06-06 | 1.7.1 (3 May 2017) | | tier-8 loyalty rewards; essence multiplier stacking fixes |
| T115 | 2017-06-06 | 1.7.2 (7 June 2017) | | Initialization Core Y-83 Prime level 1; Icequivar speed |
| T116 | 2017-07-05 | 1.7.2 Alfa | | tier 8 point cost of two abilities is 5, not 9 |
| T117 | 2017-07-12 | 1.7.2 Bravo | | mount emblem; achievement |
| T118 | 2017-08-03 | 1.7.2 Charlie | | hoverboard tooltip; store |
| T119 | 2017-09-06 | 1.7.3 Game Update Notes | | Homecoming (section 3) |
| T120 | 2017-09-13 | 1.7.3 Alfa | | Prime cap of dungeons and expeditions 10 to 12 |
| T121 | 2017-10-03 | 1.7.3 Bravo | | Prime tier unlock fixes; Evil from the Ether to 12 |
| T122 | 2017-10-31 | 1.7.4 Primetime | | Genetic Archives Prime 1; Prime cap 15; item level cap 170 |
| T123 | 2017-12-06 | 1.7.4 Alfa | | Residential Renovation rewards; Stalker Analyze Weakness fix |
| T124 | 2018-09-25 | 1.7.8 Game Update Notes | | the last patch (section 3) |

Rows I read only by their opening and by keyword sweeps are described at that depth (T004 to T018, T024 to T030, T032
to T040, T042 to T048, T051 to T058, T060 to T068, T070 to T073, T075 to T077, T079, T082, T084, T086 to T088, T090,
T092, T093, T095 to T097, T099, T100, T102 to T106, T113, T116 to T118, T123).

## 3. Facts that change a value over time, with the final state

Each row: the fact in our words, the era, the row (section 2) and whether a later patch superseded it. "Final" means
the last state in the archive; section 4.1 shows the client tables agree with it where a number can be checked.

### 3.1 Levels 1 to 15: class systems

| Fact | Era and row | Superseded? |
|---|---|---|
| Ability slots open at levels 1, 2, 3, 4, 5, 7, 9, 10 (the eight slots) | Reloaded T078 | **Yes, in part.** 1.5.1 (T094): every level 1 character has its first three abilities and action-set slots. **Final: 1, 1, 1, 4, 5, 7, 9, 10** |
| Abilities no longer need a gold purchase to unlock; "reworked ability rollout for all classes" | Reloaded T078 | No. The per-class, per-level counts are not stated |
| Support stances move to level 6 | Reloaded T078 | No. Final |
| Stalker Nano Skin: Agile and Evasive described as wrongly unlocking at 10 and 15, "reversed" | Genesis Prime T049 | Yes, by the Reloaded ability rollout (T078); the client has Evasive at 6 and Agile at 10 |
| Offensive stances lose their damage percentage; defensive stances reduce the player's own damage by a percentage instead (power-stat normalisation across DPS and tanks) | Genesis Prime T049, T050 | Yes. Reloaded (T078) re-set Juggernaut and Provoke (no flat damage reduction; +5 percent health; 5 percent deflect or glance; Strikethrough tied to Support Power), and 1.6.0 (T101): all defensive stances reduce Assault Power rating instead of damage dealt. **Final: T101** |
| Deflect Critical Hit AMPs replaced by Critical Mitigation (4 percent each); Focus Cost AMPs 2 to 5 percent | Reloaded T078 | Yes, by 1.6.0 (T101): Focus Cost series 2 percent per tier, Focus Recovery AMPs removed, Intensity series added, Critical Hit Chance series 1 percent per tier, Critical Severity 2 percent per tier, Lifesteal 1 percent per tier |
| AMPs need no item unlock to use | Reloaded T078 | No. The AMP Power Upgrade and Ability Tier Point items continue (section 3.2) |
| Ability point cost: tier 8 costs 5 points (two abilities had it wrongly at 9) | 1.7.1, 1.7.2 (T113, T116) | No. Final |
| Glance Chance soft cap 60 percent (was 30); the base 5 percent Glance removed; base Glance Mitigation 30 percent | 1.6.0 T101 | No. Final |
| Resource cost is taken at cast time, not at application | T085 (2015-12) | No. Final |
| Resurrection restores at least 50 percent Focus (100 percent in arenas, battlegrounds and warplots) | Reloaded T078 | No. Final |

Resource rules by class (only what the notes say; costs above level 15 are not listed):

| Class | Rule and value | Era and row | Superseded? |
|---|---|---|---|
| Warrior | Leap and Jolt each build 250 Kinetic Energy; Jolt no longer needs Kinetic Energy | Genesis Prime T049 | Jolt/Leap: no |
| Warrior | Relentless Strikes builds 150 per hit (four hits at tier 4); Savage Strike builds 180 at base (tier 4 no longer adds 200); Smackdown builds 150 | Invasion T069; Reloaded T078 | No. Final |
| Warrior | Menacing Strike hits twice, splitting damage evenly | Invasion T069 | No. Energy per swing is not stated |
| Warrior | Kinetic Energy decay is treated as active in combat (inferred): the stance Onslaught prevented it, Can't Stop Won't Stop reduced it 50 percent "regardless of being in combat", and tier 4 of Relentless and Menacing Strike reduce it 10 percent. No note states the rate | T049, T059, T069 | The Onslaught prevention was kept (T069); Juggernaut's was removed (T069). Not superseded afterwards |
| Warrior | Power Link and Plasma Wall became toggles or active abilities that drain Kinetic Energy and need at least 250 | T069, T101 | No. Plasma Wall (level 10): instant, 30 second cooldown, drains 50 per half second (T101) |
| Engineer | Urgent Withdrawal recharge 12 s (was 15); Mortar Strike 10 s cooldown, Volatility cost 25 (T049), outer and centre coefficients set in T101 | T049, T069, T101 | No. Final |
| Engineer | Unsteady Miasma: 35 Volatility, 3 second aura (redesigned) | 1.6.3 T108 | No. Earlier costs 40, 25, 30, 25 (T059, T086, T091) are superseded |
| Esper | Psychic Frenzy cast 0.5 s; Mind Over Body cast 1.25 s and Focus cost 22 | T078, T094, T101 | No. Final |
| Esper | Healer Focus costs set on all tiers: Mind Over Body 22, Mending Banner 51, Phantasmal Armor 149, Reverie 89, Bolster 70, Soothe 34, Pyrokinetic Flame 65, Projected Spirit 40 | 1.6.0 T101 | No. Final |
| Medic | Crisis Wave 152, Triage 42, Dual Shock 34, Mending Probes 73, Flash 80 and 1 Actuator, Shield Surge 86, Rejuvenator 177, Emission 15 per tick, Extricate 25; Barrier cooldown 60 s | T101 | No. Final |
| Medic | At 0 Actuators Shield Surge, Crisis Wave and Rejuvenator cost no Actuator, and Shield Surge and Crisis Wave get a 15 s cooldown (the AMP Running On Empty); the cooldown becomes 5 s | T078, T085 | Partly: T101 lists Barrier tier 4 making the next Crisis Wave free and instant |
| Spellslinger | Surged Charge/Release spells take Spell Power at the start of the cast (refunded if the base level is cast) | T059 | No |
| Spellslinger | Surge Focus Drain no longer applies | 1.6.0 T101 | No. Final |
| Spellslinger | Surged Quick Draw loses its bonus below 25 percent Spell Power | T001 (launch) | No later change recorded |
| Stalker | Punish: 2 charges, 15 s recharge, no crit needed, 0.75 s GCD, 70.2 percent AP plus 30.57 per level; Analyze Weakness a 60 s personal cooldown that needs Stealth; Decimate 8 s cooldown; Frenzy 10 per tick | 1.7.0 T110 | No. Final |

### 3.2 Level-up rewards, unlocks and the point system

| Fact | Era and row | Superseded? |
|---|---|---|
| Character creation offers to skip the arkship tutorial and start at level 3 in the starting zone | Genesis Prime T049, T050 | The form changed with 1.5.1 (below) |
| Level 10 characters in Celestion, Ellevar, Algoroc and Deradune get a quest to find the Protogames Recruiter; Protogames Academy is a level 10 dungeon | T059 | Reloaded sends a communicator message at level 10 anywhere (T078). Final: level 10 |
| Fragment Zero, an expedition, from level 6 | T059; T091 | Final: queue level 6 |
| Dyes and costumes: dyeing from level 3 (was 14); 4 costume slots at the start regardless of level (6 with a retail key); dye cost scales with the player's level | Reloaded T078 | Colour shifting of decor added in 1.6.4 (T109). Final |
| Costume display limit 350 (was 250); swap once per 15 seconds and not in combat | T069; T076 | No. Final |
| Ground mounts and hoverboards may be learned at level 3 (before: 15); Advanced Riding License needs level 40 | T074; T082 | No. Final |
| Provisional mount licence lasts 2 hours (was 24); the Rucksack gives provisional licences (level 3) | T078; T094 | No. Final |
| Rental mount vendors in Algoroc, Celestion, Deradune and Ellevar: 24 hour licence | T049 | Replaced by the provisional licence |
| A rune training quest at level 5 | Reloaded T078 | No. Final |
| Weakened Runes, a cheaper rune type for leveling | T049, T050 | The rune system was reworked in T078 |
| Quest money +140 percent; vendor value of junk +40 percent | T049, T050 | No |
| Quest experience for levels 6 to 49 +15 percent | T059 | No later change to the curve is recorded |
| Pre-level-15 enemies' difficulty and damage adjusted | T087 (2016-01) | No |
| Non-core stats on gear raised and growing faster per level, to raise early-game power without changing level 49+ | T091 (2016-03) | No. Final |
| Base Health on all items reduced about 22 percent; Grit gave 18 health per point (was 14) | T059 | Superseded by the Reloaded stat system (T078) |
| World loot: blue quality from level 6, purple from level 15; class-specific items | T059 | Reloaded updated all world loot to the new stat system (T078) |
| Novice start: the optional Cryo Awakening Protocol before the arkships; arkship Path content removed | Reloaded T078 | Replaced by 1.5.1 |
| Level 1 characters have the first three abilities and slots; the Veteran start (level 3) is offered only after the Novice tutorial has been played or when the account has a character of level 3 or more; the "Intermediate" option removed; the housing teleport unit cannot be used in the arkship or the New Player Experience space | 1.5.1 T094 | No. **Final** |
| Class requirements removed from all starter gear | 1.6.1 T104 | No. Final |
| Level 50 character boost, bought with a token, usable from 2016-07 | T099 | In the last patch its store price is in omnibits (T124) |
| Level up unlock notifications "adjusted to account for new system changes" | Reloaded T078 | The levels are not stated |

AMP Power and Ability Tier Point sources over time (the notes describe the items, not the base grant per level):

| Source | Era and row |
|---|---|
| World loot and PvP bags more likely; PvP vendors sell single-use items; cap-level reputation vendors sell AMP items in Northern Wastes, Crimson Isle and Malgrave and tier items in Blighthaven; gold medals in Veteran Stormtalon's Lair or Kel Voreth give an AMP item, in Veteran Skullcano or Sanctuary a tier item; Path rewards at Path level 15 (AMP) and 30 (tier), also sold to those past the level | T041, T059 |
| The PvP consumables vendor sells unlimited-use AMP and tier unlocks for Prestige | T064 |
| Dungeon-dropped items bind on equip and can be sold; world drop rates cut ("far too frequent") | T081 |
| Account tradeable (one use per character): AMP items Shiphand's, Crimson Badlands, Northern Wastes, Star-Comm Station, Prestigious 1, Renowned; tier items Adventurer's, Blighthaven, The Defile, Prestigious 1, Renowned. Arcterra adds an Ability Point sold by the Arcterra reputation vendor and dropped on gold medal in the Vault of the Archon | T098 |
| A Path point item is not granted again if any Path already gave that unlock | T100 |
| The Elder Gem vendor still sells AMP and ability unlocks in 2016-06 (tooltips updated) | T097 |
| The Primal Matrix adds its own AMP and ability rewards at level 50 | T110 |

Reloaded also states "removed all AMP ability unlock items from world loot, bosses and vendors" (T078). Later patches
(T081, T097, T098) still sell and drop point items, so the line cannot mean the point items; it most likely means the
per-AMP unlock items that Reloaded made unnecessary.

### 3.3 Instances, zones, quests and experience

| Fact | Era and row | Superseded? |
|---|---|---|
| Sanctuary of the Swordmaiden: normal could be entered at level 47 but not queued before 50 | T055 (2014-12) | Yes. **Reloaded: a level 40 dungeon** (T078) |
| Ruins of Kel Voreth | before Reloaded: level 20 per other archives; the notes give no earlier level | **Reloaded: "now a level 25 dungeon"** (T078); experience and cash raised to match |
| Protogames Academy level 10; Ultimate Protogames; Fragment Zero from 6 | T059 | Final |
| Expedition queue needs one level below the recommended level, except Fragment Zero (6) | T091 | No. Final |
| Arcterra ship panels need level 48 | T092 | No |
| Rapid Transport in Grimvault unlocks at level 43; Malgrave Rapid Transport minimum level 39 | T083 | No |
| Adventures: discovery requirement removed; queue by minimum level | T078 | No |
| Wildlife made neutral in starting areas: Northern Wilds (most), Algoroc (many), Celestion (some), Crimson Isle (certain), Deradune (starting areas), Everstar Grove (some) | Reloaded T078 | No. Final. Deradune is new beside the five zones already recorded in the ground-truth page |
| Group quests in Ellevar rebalanced to 2 or more players (from 5); bounty board group quests need 2 or more | T078 | No |
| World bosses: Kraggar stays until killed or one week (2014-05); all world bosses respawn after 2 to 3 hours (was 6 to 12) (2014-11); most 20-player bosses can be force-spawned (Reloaded) | T003; T050; T078 | Reloaded's force-spawn is the last state in the archive; the official post of 2015-11-12 that the ground-truth page cites ("1 to 2 days" for Kraggar) is not in this archive |
| Experience: Rested XP standardised; at the cap rested Elder Points up to 75 gems' worth | T078; T049 | No |
| Prime difficulty: dungeons and expeditions up to Prime 10 (2017-03), 12 (2017-09-13), **15 (2017-10-31)**, including Protogames Academy, Space Madness and Infestation; raids have their own Prime levels (Genetic Archives Prime 1 on 2017-10-31, base item level 155) | T120, T121, T122 | Final. Evil from the Ether reached 12 on T121 and 15 with "all expeditions" on T122 |
| Item level cap 170 (2017-10-31), **250** (2018-09-25) | T122, T124 | Final |

### 3.4 Economy, currencies and the free-to-play model

| Fact | Era and row | Superseded? |
|---|---|---|
| Elder Gems: weekly cap raised to 250; weekly bonus quests move to a board in each capital | Reloaded T078 | No. Elder Gems are still sold against in 2016-06 (T097) |
| Glory introduced for Veteran dungeons and raids (2015-02); Glory replaces Renown in expeditions, adventures and level 50 World Story (2016-08) | T059; T101 | Final: Glory payouts raised again in 1.7.0 (T110) |
| Prestige cap 10,000 then 12,000 | T064; T083 | Final 12,000 |
| Promissory Notes: contracts pay an account-wide currency (stack to 1000) | T098 | Final |
| Omnibits: weekly limit and drops +200 percent for Signature (2016-02); **one weekly cap of 100,000 for all accounts and a much higher drop rate (2018-09-25)** | T089; T124 | Final |
| Service Tokens: 1 token or 10 gold colours one decor piece (2016-12) | T109 | No |
| Signature (the subscriber tier) at Reloaded: +25 percent experience and Elder Points; +25 percent on currency, Renown, Prestige, Glory and crafting vouchers; +50 percent reputation from combat and +25 percent from quests; Wake Here cooldown 30 minutes instead of 1 hour; guild and community creation and invitations need Signature or an entitlement; a free player may join one Circle and cannot invite | Reloaded T078 | **Yes: 2018-09-25, every account receives Signature benefits** (T124) |
| C.R.E.D.D. Exchange: no listing limit at launch (T002); **disabled for good** with the last patch; Protobucks and Signature memberships can no longer be bought | T124 | Final |
| Item buy and repair costs reduced | T081 | No |

### 3.5 Death, durability, housing, paths, tradeskills

| Fact | Era and row | Superseded? |
|---|---|---|
| The server enforces a 5 second wait before resurrecting | T020 | No |
| Wake Here cooldown: 1 hour (free), 30 minutes (Signature) | Reloaded T078 | In the final state everyone is Signature (T124): 30 minutes |
| Respawn inside the starter ring after a wipe | T064 | No |
| Items at zero durability give no stats at any time | T049 | No. The loss per death is not in the archive |
| Housing: decor limits for new players: 500 placed inside plus 500 outside, 1000 in the crate (an allowance can be bought) | Reloaded T078 | No |
| Housing: level requirements removed from many plugs and all spacious houses | T059 | No |
| Housing: colour shift, Communities (2017-09), neighbours across factions (2016-11) | T109, T119, T107 | Final |
| Paths: arkship Path content removed; Path point items at Path levels 15 and 30; achievements for Path level 30 | T078; T041; T098 | No |
| Tradeskills: relearn fee is deducted; relearn cooldown longer; circuit-board failure-rate reduction from Signature or Loyalty; introductory crafting quests added in Thayd and Illium | T049, T059, T078 | No. No unlock level (tradeskills at 10, salvaging at 8) is stated |
| Guild minimum level | not stated in the notes | Guild creation gated by Signature from Reloaded to the last patch |

### 3.6 The last patch and the Primal Matrix

| Fact | Row |
|---|---|
| Every account gets Signature benefits automatically (2018-09-26) | T124 |
| Crimson, Cobalt and Viridian Essence: world bosses have a permanent 15-fold multiplier and all other essence content a permanent 5-fold multiplier; Violet Essence raised and its 5-day content refresh removed | T124 |
| Dungeon and expedition gear base item level +25 per Prime tier; raids +50 per Prime tier | T124 |
| The Primal Matrix is for level 50 players, unlocks "more character power and even new class abilities"; the matrix quests complete in raid groups | T110, T111 |
| Prime scaling: loot out of scaled content is personal; health of scaled creatures changes with the group size; the dungeon medal system revised (100 medal points lost per death in Prime) | T110 |
| Prime base item level at the top: 125 for expeditions and 130 for dungeons at Prime 12 (T120), 130 for expeditions and 145 for dungeons at Prime 15 (T122) | T120, T122 |

## 4. Comparison with our implementation

### 4.1 The client tables are the final build

A patch note that states a value was compared with the client row. The ability numbers were read from `Spell4Effects`
(parameter values) and `spells.json` (cooldown, charges, cast time); the rating cap from `GameFormula` 1245.

| Ability or rule | Last value in the notes | Client table | Class |
|---|---|---|---|
| Warrior Rampage (spell 58524 chain) | 13.34 per level + 42.11% AP (T069) | 13.34, 0.4211 | matches |
| Warrior Whirlwind | 11.52 per level + 36.35% AP, cooldown 6 s (T081, T069) | 11.52, 0.3635, 6000 ms | matches |
| Warrior Relentless Strikes, first hit | 7.24 per level + 22.85% AP (T081) | 7.24, 0.2285 | matches |
| Warrior Menacing Strike | 4.27 per level + 13.46% SP (T091) | 4.27, 0.1346 | matches |
| Warrior Leap | 8.77 per level + 27.66% AP (T049) | 8.77, 0.2766, 15 s | matches |
| Warrior Shield Burst | 14.66 per level + 46.29% SP, 6 s (T049) | 14.66, 0.4629, 6000 ms | matches |
| Warrior Jolt | 14.69 per level + 46.38% SP, 12 s, 0.5 s cast (T049, T069) | 14.69, 0.4638, 12000 ms, 500 ms | matches |
| Warrior Savage Strike | 26.97 per level + 85.14% AP, 9 s (T069) | 26.97, 0.8514, 9000 ms | matches |
| Engineer Mortar Strike | centre 25.18 + 79.53% AP, outer 19.89 + 62.84% AP, 10 s (T101) | same, 10000 ms | matches |
| Engineer Unsteady Miasma | 6.14 per level + 19.39% SP, tick 1 s (T108) | 6.14, 0.1939, tick 1000 ms | matches |
| Engineer Urgent Withdrawal | 3.5 per level + 6.41% AP and SP, 12 s recharge (T069) | 3.5, 0.0641, recharge 12000 ms, 2 charges | matches |
| Engineer Bolt Caster | 7.43 per level + 23.45% AP (T059) | 7.43, 0.2345 | matches |
| Engineer Personal Defense Unit | cooldown 45 s (T101) | 45000 ms | matches |
| Esper Psychic Frenzy | 14.65% AP + 7.82 per level, cast 0.5 s (T078) | 0.1465, 7.82, 500 ms | matches |
| Esper Mind Over Body | cast 1.25 s (T094) | 1250 ms | matches |
| Stalker Punish, Analyze Weakness, Decimate | 70.2% AP + 30.57 per level, 2 charges and 15 s; 60 s; 8 s (T110) | 0.702, 30.57, 2 charges, 15000 ms; 60000 ms; 8000 ms | matches |
| Medic Barrier | cooldown 60 s (T101) | 60000 ms | matches |
| Glance Chance soft cap | 60 percent (T101) | GameFormula 1245 soft cap 60 | matches |
| Medic Recharge cooldown | 45 s, then in the same list 20 s (T101) | 45000 ms | **cannot tell** (two lines in one post) |

18 of 18 checked rows match (more than 25 single values), one ambiguity. The newest dated anchors are 2017-03-08 (Stalker) and 2016-11-15
(Engineer). Healer Focus costs of the classes note (Crisis Wave 152, Phantasmal Armor 149, Runes of Protection 137,
Triage 42, Mind Over Body 22) equal the 1.6.0 list (T101). The client's provisional-licence text says two hours, as
Reloaded (T078). The client's Signature rows for the Hybrid premium system (`RewardPropertyPremiumModifier`, tier 1)
hold 0.5 and 0.25 under one property and 0.25 under six data values of another, the same pattern as the Reloaded
text (reputation 50 and 25 percent, 25 percent on the currencies); our extract does not name the properties, so this
is a resemblance, not a proof. Conclusion: the tables are the 1.7.x state, so a number from an older
source is an older era unless the notes show it unchanged.

### 4.2 Final-era facts against our data and server

| Topic | Final state in the notes | Ours | Class |
|---|---|---|---|
| Ability slots | 1, 1, 1, 4, 5, 7, 9, 10 (T094) | `ActionSlotPrereq`; `abilities.ex` the same | matches |
| Support stances | level 6 (T078) | Juggernaut, Provoke, Evasive at 6 (classes note) | matches |
| Kel Voreth, Sanctuary, Protogames Academy, Fragment Zero | 25, 40, 10, 6 (T078, T059, T091) | `MatchingGameMap`: 25, 40, 10, 6 | matches |
| Stormtalon 20, Skullcano 35 | not in the notes | table 20 and 35 | cannot tell |
| Expedition queue levels | one below "recommended" (T091) | `MatchingGameType` min levels 6, 12, 19, 22, 27, 31, 33, 41; recommended-item column 6, 12, 17, 22, 26, 30, 31, 40 | cannot tell which field "recommended" is |
| Prime cap | 15 for every dungeon and expedition (T122) | `primeLevelMax` 15 for the three expedition worlds and the dungeons | matches |
| Ground mounts and hoverboards at level 3 | T074 | no level gate in `zone/mounts.ex`; the client notice is at 3 | matches |
| Advanced Riding License at level 40 | T082 | no gate found | cannot tell |
| Provisional licence | 2 hours (T078) | client text says 2 hours | matches |
| Costume slots, display limit, swap cooldown | 4, 350, 15 s (T078, T069, T076) | base 4; 350; 15 s | matches |
| Costume swap barred in combat | T076 | no combat check in `appearance/costumes.ex` | differs (low priority) |
| Dye cost grows with level | T078 | `CostumeRules.channel_cost` uses 5 to the power (level - 10) / 10 from the client | matches |
| Wake Here cooldown 1 h or 30 min | T078 | in `Death.values(:retail)`; the default mode is `:gentle` | matches in retail mode; default differs |
| Resurrect with at least 50 percent Focus | T078 | no Focus restore in `death.ex` or `zone/death_hooks.ex` | differs (not found) |
| Warrior Kinetic Energy decay | exists in combat (T049, T059, T069) | out of combat only (`vital.ex`, designed: 3 s, 10 percent per second) | differs (likely) |
| Surge Focus Drain | removed (T101) | not implemented | matches |
| Signature bonuses for everyone | +25 percent experience, Elder Points, currency; +50/+25 percent reputation (T078, T124) | `quest/experience.ex` grants `signature_xp = 0` ("never given") | **differs** |
| Housing decor | 500 placed inside plus 500 outside (1000 total), crate 1000 (T078) | placed limit 500 (GameFormula 1178); owned limit 1000 including the crate (GameFormula 1035) | cannot tell (the semantics of "owned" are not clear) |
| Omnibit cap 100,000 (all accounts) | T124 | no omnibit cap | out of scope (level 50 store) |
| Elder Gem weekly cap 250 | T078 | no cap | out of scope (level 50) |
| C.R.E.D.D. Exchange disabled | T124 | out of scope | out of scope |
| Experience curve, level-up unlock notices | not stated | `XpPerLevel`, notices decoded locally | cannot tell |
| Guild minimum level 12, tradeskills 10, salvaging 8, housing 14 | not stated | GameFormula 1044 and notices | cannot tell |

## 5. The open questions of the three earlier notes

"Settled" means the archive gives the value or the era. "Partly" means it narrows the question. "Open" means it is
silent. Ids are those of the earlier notes.

### 5.1 The leveling guide note

| Id | Question | Verdict | What the notes say |
|---|---|---|---|
| C02, C04, C06, C07 | Slots 3, 5, 7, 8 open at 3, 6, 14, 28 (wiki) or 1, 5, 9, 10 (client) | **Settled for the client** | Reloaded gave 1, 2, 3, 4, 5, 7, 9, 10 (T078); 1.5.1 made the first three open at 1 (T094). The wiki's layout is the 2014 one |
| C09, C10 | Ability counts per bracket | Partly | Reloaded reworked the rollout (T078); the wiki counts are before it. Per-level counts are not in the notes |
| C13 to C16, section 2.3 of the AMP note | AMP power and ability points from level 1 or 10 | **Open** | The notes never state a start level. They show the whole system reworked in Reloaded (free unlocks, no item for AMPs), which makes a 2014 "one per level from 1" plausible as an older state |
| C23 | A shield slot at level 2 | Open | silent |
| C35, C36 | Mounts and dyeing at 15 and 14 (wiki) | **Settled** | Mounts and hoverboards learnable at 3 from 2015-06-02 (T074); dyes from 3 (T078). The client's level 3 notices are right |
| C37 | Engraving | Open | Engraving stations were added to hubs (T049), no level |
| C40 | Astrovoid as a separate adventure | **Settled** | T028 lists six adventures (Hycrest, Astrovoid, War of the Wilds, Siege of Tempest Refuge, Crimelords of Whitevale, Malgrave Trail) without Riot in the Void, and a pattern is named "Astrovoid Riot" (T031): Astrovoid is Riot in the Void |
| C38, C39 | Hycrest and Riot in the Void at 15 | Supported | the queue works by minimum level (T078); the client's 15 to 50 stands |
| C41, C42 | The arkships as the 1 to 3 tutorial | **Settled as an era** | Launch: arkships; 2014-11: skip to level 3 (T049); Reloaded: Cryo Awakening Protocol (T078); 2016-05-04: New Player Experience, with Novice and Veteran starts (T094). The final start is world 3460 |
| C29, C30, C31, C33, C34 | Guilds 12, salvaging 8, tradeskills 10, housing 14, runes 15 | Open | no level stated. Reloaded adds a rune training quest at level 5 (T078), which contradicts a 15 start for runes in play |
| O08 | Kel Voreth 20 or 25 | **Settled** | Reloaded: level 25 (T078) |
| O09 | Sanctuary 50 or 40 | **Settled** | 47 for entry and 50 in the finder in 2014-12 (T055), then level 40 (T078) |
| O10 | Arenas and Warplots at 50 | Partly | arena teams need max level (T027); warplots need level 50 (T001); the 30 to 49 practice bracket is not mentioned |
| Follow-up 8 | Tier numbering (wiki five tiers, ours nine steps) | **Settled** | the notes use tiers 1 to 8 with major bonuses at tiers 4 and 8 and a base ability, matching our nine steps; tier 8 costs 5 points (T116) |

### 5.2 The classes and attributes note

| Question | Verdict | What the notes say |
|---|---|---|
| Tank stance gates at level 6 (follow-up 1) | **Settled** | "Support stances have moved to level 6" (T078). Stalker's Agile at 10 stays a client value |
| Healer Focus costs (follow-up 2) | **Settled for the costs; open for the pool** | the costs are the 1.6.0 list (T101) and equal the client. The Focus pool and base recovery are not in the notes; resurrection gives at least 50 percent Focus (T078) |
| Medic Actuators (follow-up 3) | Partly | Flash costs 1 Actuator; Barrier tier 4 makes the next Crisis Wave free (T101); at 0 Actuators three spells are free (T078, T085). The regeneration rate is not in the notes |
| Spell Surge cost and regeneration (follow-up 4) | Partly | the 25 percent threshold fits T001; Surge Focus Drain removed (T101). The wiki's "50 to activate" is not in the notes. The regeneration rate is not stated |
| Warrior Kinetic Energy decay and Menacing Strike energy (follow-up 5) | Partly | decay exists in combat (section 3.1). Menacing Strike hits twice (T069) and the client has two "Add Cell - Menacing Strike" rows of 150 (spells 53867, 54599), so the wiki's 300 is consistent with 150 per swing; the note does not state the amount. Only the first row is chained from the Menacing Strike spell in our extract, so whether the second swing builds is unverified |
| Equip rules on the server (follow-up 6) | Context | class requirements removed from starter gear (T104); nothing about proficiency |
| Era of the wiki levels (follow-up 7) | **Settled** | the wiki ability layout is the 2014 one; the rollout was reworked in Reloaded |
| Player health term (follow-up 8) | Open | Grit gave 18 health per point in 2015-02 (T059); the Reloaded stat model replaced it |
| Attribute model | Partly | Reloaded introduced a new stat system with Assault and Support ratings and diminishing returns (T078); 1.6.0 raised the glance cap to 60 percent (T101) |
| Stance cooldown differences (wiki 90 to 150 s, tables 30 to 60 s) | Open | not in the notes |

### 5.3 The AMP, tier and Primal Matrix note

| Item | Verdict | What the notes say |
|---|---|---|
| 2.1, 2.2 totals at level 50 (48 and about 57 against 41 and 47) | **Explained** | the baseline of the owner post probably includes the account-bound unlock items. Table 41 and 47 count only the per-level grant. The items in T098: six AMP items, five tier items; plus Path (15 AMP, 30 tier) and four Veteran gold items (T041). AMP: 47 + 6 + 1 + 2 = 56, close to about 57; tier: 41 + 5 + 1 + 2 = 49, close to 48. This is arithmetic consistency, not proof |
| 2.3 levels 1 to 9 | **Open** | see C13 above |
| 3.1.1 to 3.1.5 prices and vendors | Items confirmed, prices not | the notes confirm that the Elder Gem, Prestige and Renown unlock items exist and were sold; they give no prices |
| 3.1.7 Path levels 15 and 30 | **Settled** | T041, T059 |
| 3.1.8 reputation vendors | Partly | cap-level reputation vendors sell AMP items in Northern Wastes, Crimson Isle and Malgrave and tier items in Blighthaven (T041) |
| 3.1.9 Veteran gold items | **Settled** | Stormtalon and Kel Voreth give an AMP item, Skullcano and Sanctuary a tier item (T041) |
| 3.1.10 Elder Gems replaced in Reloaded | **Not supported** | the weekly cap was raised to 250 in Reloaded (T078) and the Elder Gem vendor sells AMP and ability unlocks in 2016-06 (T097) |
| 3.3.1 matrix at level 50 on any character | Supported | "allows level 50 players" (T110) |
| 3.3.6, 3.3.7 prime caps (15 and 9) | **Settled** | every dungeon and expedition has Prime 1 to 15 from 2017-10-31 (T122); 9 is an earlier state. The client's 15 is right |
| 3.3.3, 3.3.5, 3.3.8 to 3.3.11, 3.3.16 | Open | node counts, heroism, the 550 figure and the percentages are not in the notes |
| 3.3.12 Drusera's Gift | Partly | not named; the last patch makes essence multipliers permanent: 5-fold for most content, 15-fold for world bosses (T124) |
| 3.3.13 service tokens | Open | tokens appear only for decor colour (T109) and Wake Here |
| 3.3.14 omnibit caps 120 and 360 | **Consistent** | Signature gets +200 percent on the weekly limit (T089), so 120 for free and 360 for Signature; the last patch sets 100,000 for all (T124) |
| 3.3.17 matrix opcodes | Open | not in the notes |

## 6. Follow-ups (prioritised)

1. **Decide the Signature bonuses for the final state.** The last patch gives every account +25 percent experience and
   Elder Points, +25 percent currency, Renown, Prestige, Glory and vouchers, +50 and +25 percent reputation, and the
   30 minute Wake Here (T078, T124). `quest/experience.ex` grants no Signature experience. Faithful to the last day
   is +25 percent for everyone; the client's Hybrid tier 1 rows hold numbers of the same shape (name the properties
   first). Affects the pace of levels 1 to 15. Owner decision.
2. **Warrior Kinetic Energy decay in combat.** The notes show decay in combat (stance prevention, 50 percent and 10
   percent reductions). Our `vital.ex` decays out of combat only. Settle with a recording of a pull with the bar
   visible, then change or document the designed value.
3. **Resurrection restores at least 50 percent Focus** (100 percent in arenas, battlegrounds, warplots). Small change
   in `zone/death_hooks.ex`; matters for Esper, Medic and Spellslinger from level 6.
4. **Make the retail death values the default** or record why not: `Death.values(:retail)` already holds the Reloaded
   Wake Here cooldowns, and in the final state every account has the 30 minute value.
5. **Export `LevelUpUnlock`** (follow-up 1 of the leveling note) and reconcile its costume, dye and rune notices with
   Reloaded: dyes and costumes from level 3 and 4 starting slots (T078) against notices at 7 and 14; the rune quest at 5
   against a notice at 15.
6. **Menacing Strike energy.** Check that both swings build 150 (spells 53867 and 54599) so a cast gives 300, as the
   wiki says.
7. **Record the expedition queue rule.** Resolve which "recommended level" the 2016 rule means (T091) against the
   `MatchingGameType` minimum levels, and add the Advanced Riding License gate (level 40, T082) if the client does not
   enforce it.
8. **Pre-level-15 difficulty and early gear stats.** T087 and T091 changed enemy damage before level 15 and raised
   non-core gear stats for early game. Compare a level 1 to 15 bot run (damage taken, kill time) with the client's own
   creature and item rows before tuning anything.
9. **Housing decor limits.** Check what `GetMaxOwnedDecor` counts (T078 gives 1000 placed in total and 1000 in the
   crate) against our owned limit of 1000 including the crate.
10. **Costume swap in combat** (T076): confirm whether the client or the server enforces it.
11. **Level 50 and store items (out of scope for 1.0, recorded):** omnibit cap 100,000 for all accounts, Elder Gem weekly
    cap 250, the C.R.E.D.D. Exchange gone, the essence multipliers, Prime 1 to 15, item level cap 250.
12. **Add the archive to the source table** (section 8) and use T-rows as citations in `wildstar-delta.md` where a
    value is "reference (patch note)".

## 7. What could not be checked

* The archive was read by keyword sweeps and openings for most files (section 1); a rare line may be missing.
* Pre-Reloaded Kel Voreth and Sanctuary levels are not stated in the notes; the old values come from other archives.
* The rule for the base grant of AMP power and ability points per level is not in the notes.
* The class kits above level 15 were not extracted; the six-class change history for levels 1 to 15 is summarised only
  where it changed a rule or where a number could be checked against the table.
* The experience curve, the unlock notice levels, the Focus pool, Actuator regeneration, the damage lost to durability
  on death and the fraction of health given back by Wake Here are not in the archive.
* No retail recording was used.

## 8. Proposed rows for the source table in `docs/community/ground-truth.md`

Not applied here. Columns match the existing table.

| Source | Era | What it can settle | How far to trust it |
|---|---|---|---|
| **The official patch notes as archived by heyiamsven** (https://github.com/heyiamsven/Wildstar-Patch-Notes-Archive, 124 posts from the official forums, 2014-05-21 to 2018-09-25; no licence stated, so cited and never copied) | Every patch from the launch window to 1.7.8, with the version or build where the post gives one | What changed and when: unlock levels (ability slots, stances, mounts, dyes, dungeons), item and currency rules, Signature benefits, Prime caps, class costs and coefficients, and the final state of each. The order of changes that tells which era a number belongs to | High for intent and order; thin on numbers before 2015; a change list, so a value never touched is absent. Gaps: nothing for the beta, 1.7.5 to 1.7.7, and a few weeks in 2015 and 2017. The client tables agree with its last values in 18 of 18 checks |
