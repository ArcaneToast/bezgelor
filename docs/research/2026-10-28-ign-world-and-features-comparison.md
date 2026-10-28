# IGN wiki: zones, races, paths, tradeskills, housing, mounts, instances and currencies compared with Bezgelor, levels 1 to 15

Date: 2026-10-28. Scope: the 1.0 band (levels 1 to 15). The classes, abilities, attributes, AMPs and the Leveling Guide are in the
[leveling comparison](2026-10-28-ign-leveling-guide-comparison.md) and the [AMP and tier note](2026-10-28-amp-tier-primal-matrix.md);
this note does not repeat them. Claims about later levels are listed and marked out of scope.

## Source and how far to trust it

* **The source.** The IGN WildStar wiki, https://www.ign.com/wikis/wildstar/<Page>, retrieved 2026-10-28 from a saved crawl (309 pages;
  the live site was not contacted). Each row below names its page. It is a community wiki with many editors.
* **Its era.** 302 of the 309 pages carry an "Updated" or "Posted" stamp in 2014 (mostly June and July, the launch weeks); two carry 2015, one
  2018 and three 2026 (the Leveling and Beginner's pages, whose text is still launch-era). The pages describe the **launch game**, before
  Reloaded and free-to-play, and in a few places the pre-launch plan ("scheduled to launch", "will feature"). Where our final-build client
  tables differ, the tables win and the wiki is noted as a different era, not as wrong.
* **Its quality.** Several zone pages are placeholders ("Coming soon") or share one copied paragraph (Levian Bay, Ellevar, Galeras and
  Auroria describe Galeras). Spellings of names slip (listed under Z17). Used with care.
* **Our side.** The client tables in `apps/bezgelor_data/priv/data/` (the final build), the retail-derived data (the Jabbithole facts in
  `ground_truth/`, the NexusForever spawns), the server code under `apps/`, and the instance catalog in `priv/data/instances/`.
* **Classes.** **matches**, **differs** (both values given, and which side is likelier right), **cannot tell** (no data on one side) and
  **out of scope** (after level 15, noted).
* **Method.** Every lookup was run against the files named in the row. The scratch scripts were not committed. No client file or asset was
  read or copied; the tables used are the repository's own extracted data.

## A. Races, factions and class availability

| Id | Wiki says (page) | Ours (value, where) | Class | Likelier right |
|---|---|---|---|---|
| R01 | Two factions, Dominion and Exile (Factions_&_Races). | `Faction2` 166 Dominion and 167 Exile; `bezgelor_core/zone.ex` | matches | - |
| R02 | Seven races: Cassian, Draken, Chua, Mechari for the Dominion; Human, Granok, Aurin, Mordesh for the Exile (Factions_&_Races, Beginner's_Guide_to_WildStar). | `CharacterCreation.json` race ids 1 (Human and Cassian, one id, two factions), 3, 4, 5, 12, 13, 16 | matches | - |
| R03 | Human and Cassian: all six classes (Human_(Exile), Cassian). | rows of start types 3, 4, 5, both factions: all six | matches | - |
| R04 | Granok: Engineer, Medic, Warrior (Granok). | race 3: Warrior, Engineer, Medic in every enabled start type | matches | - |
| R05 | Aurin: Stalker, Esper, Spellslinger (Aurin). | race 4, start types 3, 4, 5 (the final client's choosable rows): Engineer, Esper, Spellslinger, Stalker. The disabled launch rows (start type 0) list Esper, Spellslinger, Stalker, the wiki's three | differs: wiki lacks Engineer | Client. The wiki matches the launch rows; the final client's enabled rows add Engineer |
| R06 | Mordesh: Warrior, Engineer, Medic, Spellslinger, Stalker (Mordesh). | race 16: the same five, launch and final | matches | - |
| R07 | Draken: Stalker, Warrior, Spellslinger (Draken). | race 5: Spellslinger, Stalker, Warrior | matches | - |
| R08 | Mechari: Warrior, Engineer, Medic, Spellslinger, Stalker (Mechari). | race 12: Engineer, Medic, Stalker, Warrior in both the launch and the final rows; no Spellslinger | differs: wiki has Spellslinger, ours does not | Client. Both launch and final rows omit Spellslinger, so the wiki line is an error, not an era |
| R09 | Chua: Engineer, Medic, Spellslinger, Esper (Chua). | race 13, start types 3, 4, 5: Engineer, Esper, Medic, Spellslinger and Warrior. Launch rows: the wiki's four | differs: wiki lacks Warrior | Client (final adds Warrior; the wiki matches launch) |
| R10 | No racial bonuses; races differ in animations only (Factions_&_Races, Beginner's_Guide_to_WildStar). | no racial stat or ability code found in `apps/` (grep for racial terms); `Store.race_model` is only a model lookup | matches (no counter-example found; the client's spell tables were not searched for race-only effects) | - |
| R11 | Start zones: Human and Granok in Northern Wilds, Aurin and Mordesh in Everstar Grove, Cassian and Mechari in Levian Bay, Draken and Chua in Crimson Isle (Gambler's_Ruin, Destiny, Locations, Leveling_Guide). | `Zone.veteran_start/2` in `bezgelor_core/zone.ex`: Dominion Draken and Chua to Crimson Isle, other Dominion to Levian Bay; Exile Aurin and Mordesh to Everstar Grove, others to Northern Wilds | matches | - |
| R12 | The Crimson Isle page says the island is the main start for Cassians and Mechari (Crimson_Isle). | as R11 | differs: the wiki contradicts its own four other pages | Ours (the four pages, NexusForever's creation rows and the headless Draken run in Crimson Isle agree) |
| R13 | Faction leaders and figures: Mondo Zax, Emperor Myrcalus, Commander Durek, Queen Myala Everstar, Deadeye Brightland, Dorian Walker (race pages). | `creatures.json` names, all present (ids 11484, 32857, 11061, 27730, 11063, 25779) | matches | - |

## B. Zones, hubs, NPCs and quests

### Level bands

Ours: the conLevel of every quest in the zone (`quests.json` with `zones.json` and `texts.json`), and the bands of the
[fidelity map](../community/fidelity-map.md).

| Id | Wiki says (page) | Ours | Class | Likelier right |
|---|---|---|---|---|
| Z01 | Northern Wilds 3 to 6 (Northern_Wilds, Locations) | 33 quests, conLevel 3 to 5 (90th percentile 5; one quest at 50 is a late event); map: 3 to 5 | differs at the top edge: 6 vs 5 | Ours. Six of the wiki's own quest pages put a quest at 6 where the client and the archive say 4 or 5 (Z19) |
| Z02 | Everstar Grove 3 to 6 (Everstar_Grove) | 31 quests, conLevel 3 to 6 (90th percentile 5); map 3 to 5 | matches (one quest at 6) | - |
| Z03 | Crimson Isle 3 to 6 (Crimson_Isle) | 37 quests, conLevel 3 to 5; map 3 to 5 | differs at the top edge: 6 vs 5 | Ours (as Z01) |
| Z04 | Levian Bay 3 to 6 (Locations, Leveling_Guide; its own page gives no band) | 37 quests, conLevel 3 to 5; map 3 to 5 | differs at the top edge: 6 vs 5 | Ours (as Z01) |
| Z05 | Algoroc 6 to 14 (Algoroc, Locations) | 57 quests, conLevel 6 to 14 (90th percentile 13); map 6 to 12 | matches | - |
| Z06 | Celestion 7 to 14 on its page, 6 to 14 on Locations (Celestion, Locations) | 55 quests, conLevel 6 to 13 | matches the Locations figure; the page's 7 differs | Ours; the page contradicts Locations |
| Z07 | Deradune 3 to 6 on its page, 6 to 14 on Locations (Deradune, Locations) | 56 quests, conLevel 6 to 13; map 6 to 13 | matches Locations; the page's 3 to 6 differs | Ours; the page looks copied from a starting zone |
| Z08 | Ellevar 6 to 14 (Locations; its page copies the Galeras text) | 54 quests, conLevel 6 to 13; map 6 to 12 | matches | - |
| Z09 | Galeras 14 to 22 (Galeras, Locations) | map 14 to 21; "Venture into Galeras!" needs level 14 (quest 9459) | matches within one level at the top edge (22 vs 21) | Cannot say which end is right; the level-14 start agrees |
| Z10 | Auroria 14 to 22 (Locations; its page copies the Galeras text) | map 15 to 21; "Venture into Auroria!" needs level 14 (quest 9455) | matches at the low end; top 22 vs 21 as Z09 | As Z09 |

### Routes, hubs, names and the quest comparison

| Id | Wiki says (page) | Ours | Class | Likelier right |
|---|---|---|---|---|
| Z11 | Level 6 to 14 route by race: Human and Granok to Algoroc, Aurin and Mordesh to Celestion, Cassian and Mechari to Ellevar, Draken and Chua to Deradune (Locations) | `quests.json`: the level-6 hand-ons "Venture into Algoroc!" (9452) and "Venture into Celestion" (9422) are both offered to every Exile, and "Venture into Deradune!" (9453) and "Venture into Ellevar!" (9454) to every Dominion character, with no race prerequisite; the headless Mechari run (`test-reports/day-one-engineer-strict-2026-10-16-dominion-mechari-4h-main.md`) went to Deradune | differs: the wiki gives a fixed route per race, the client offers both zones to a faction | Client. The wiki's split reads as the suggested launch route |
| Z12 | Places the wiki names in passing that could be hubs: 15 (Skywatch, Tremor Ridge, Gallow, Woodhaven, Darkwhisper Enclave, Sylvan Glade, Thermock Hold, Ancient Tower, Jeric's Claim, Elderoot Refuge, Wreckage Refuge, Silverscale Station, Redsand Station, Coldburrow Camp, Settler's Reach) (Galeras, Settler, Northern_Wilds, Everstar_Grove, Staking_Claim_Algoroc) | `QuestHub` (209 rows, `quest_hubs.json`): the first ten are hub names; the last five are not (Wreckage Refuge is a quest title, the others place names) | matches (10 of 15 are hubs; the rest are other kinds of place) | - |
| Z13 | The page gives no hub list for the starting zones (Northern_Wilds, Everstar_Grove) | `QuestHub` holds Greenleaf Glade, Stormcaller Landing, Mondo's Beachhead, Elderoot Refuge | cannot tell (the wiki names none) | - |
| Z14 | Northern Wilds holds 4 datacubes: Ancient Tower, Exo-Lab 729, Coldburrow Cavern (and one more) (Northern_Wilds) | `Datacube.json`: 5 datacube entries (type 0) in zone 35: Violent Tempest, Primal Disruptor, Volatile Power, Decelerated Gestation, Nexus Project | differs: 4 vs 5 | Ours. The fifth (Nexus Project) may be a later addition; the wiki is launch-era |
| Z15 | Staking Claim Algoroc has 16 flag spots (Staking_Claim_Algoroc) | path mission 819 "STAKING CLAIM: Algoroc": 16 places (`docs/research/2026-10-11-path-missions.md`) | matches | - |
| Z16 | 60 place names from the zone, housing, path and dungeon pages (zones, camps, biomes, capital districts) | 59 exist in `zones.json` or as client text (Housing of the Future and Nexus as text only; Gambler's Ruin and Destiny inside longer world names); only Coldburrow Camp is neither | matches (59 of 60) | - |
| Z17 | NPC and boss names: 40 checked | 34 are creatures as written. Spelled differently in ours: Nooks Narkbiter (ours Nooks Barkbiter, which the wiki's own body also uses), Forgemaster Trogar on the dungeons page (Trogun), Aetheros (Aethros), Stew Shaman Tugga (Stew-Shaman Tugga), Octog (Bosun Octog), Serrick Brightland (Serrik) | differs in 6 spellings | Ours (client text); the wiki has typos |
| Z18 | Northern Wilds lists 21 quests and Everstar Grove 16 (the two zone pages) | all 21 and all 16 titles are quests of those zones in `quests.json` (ours holds 33 and 31 for the zones) | matches (the wiki lists 37 of our 64) | - |
| Z19 | 35 quest pages give questgiver, level, experience and credit reward (the 35 Northern Wilds and Everstar Grove quests with a page) | compared with `docs/community/ground-truth-reconciliation.json` (the Jabbithole Drop 5 facts, which our data already confirms) and `quests.json`; see the four rows below | summarised below | - |
| Z19a | Quest level | agrees for 25 of 35. Differs: A Banner Day 6 vs 5, Calm Before the Storm 6 vs 5, Captives of the Dominion 6 vs 5, Contact with Thayd 6 vs 4, Dominion's Demise 3 vs 5, Everything You Ever Wanted to Know 5 vs 4, More Important Than Revenge 6 vs 5, Root Resuscitation 4 vs 3, Shellshock! 6 vs 5, Waking Elderoot 4 vs 3 | differs for 10 of 35 | Ours. The client conLevel and the retail archive agree; the wiki was edited while the game changed |
| Z19b | Quest experience | agrees for 22 of 27 with a value. Differs: Empowered Tower 152 vs 228, Fiery Distraction 152 vs 228, More Important Than Revenge 152 vs 76, Securing the Area 51 vs 152, Waking Elderoot 152 vs 228 | differs for 5 of 27 | Ours (retail archive and client formula agree) |
| Z19c | Quest giver | agrees for 23 of 28. Differs: Empowered Tower (wiki: the Ancient Eldan Technology; ours the Master Control Panel), Setting Up Camp (wiki: the Eldan Technology; ours Deadeye Brightland), No Escape (wiki: Queen Myala Everstar; ours Victor Lazarin), Waking Elderoot (wiki: Lucy Lazarin; ours Victor Lazarin), Welcome to Northern Wilds (wiki: Keeper Shyroot; ours Scout Frostfield) | differs for 5 of 28 | Ours for the four with archive pages; Welcome to Northern Wilds is a task and a different launch-era giver is plausible |
| Z19d | Quest credit reward | 0 of 29 agree; the wiki's values are lower in every case (for example 65c vs 83c, 106c vs 145c, 154c vs 223c, 231c vs 335c) | differs for 29 of 29 | Ours. The archive (Drop 5) and our data agree; the wiki shows an earlier credit scale. Two outliers (Empowered Tower, Waking Elderoot: 97c vs 1,625c) are retail-confirmed |

## C. Paths

| Id | Wiki says (page) | Ours | Class | Likelier right |
|---|---|---|---|---|
| P01 | Four paths: Explorer, Scientist, Settler, Soldier (Paths) | `PathLevel.json` path types 0 Soldier, 1 Settler, 2 Scientist, 3 Explorer | matches | - |
| P02 | A path is chosen at creation and cannot be changed at any point (Paths, Which_Path_is_Right_For_You_) | `player_paths.ex` `change_path/4`: a change is allowed after a cooldown of 1,800 seconds or with 10 service tokens (`GameFormula` 2366); unlocking another path costs 60 tokens (2365) | differs | Client (final). The wiki states the launch rule |
| P03 | Path levels need 30, 120, 270, 480, 750, 1,080, 1,470, 1,920, 2,430, 3,000, 3,630, 4,320, 5,070, 6,150 experience for levels 2 to 15 (Settler) | `PathLevel.json`: identical for all four paths, level 16 is 7,350 | matches (14 of 14) | - |
| P04 | Settler rewards, levels 1 to 15: titles Excavator (2), Colonist (6), Erector (10); Toolbelt (3), Builder's Crate (7), Modular Tool Chest (12); costume pieces at 6, 9, 13; Campfire (4, 14), Mailbox (5), Vendbot (8); Festival kit tier 1 (8), tier 2 (11), tier 3 (15); Firewood (10) (Settler) | `path_rewards.json` with `PathLevel.json`: all the same except level 15. Ours: title Foreman and the Settler's Upgrade Kit; no Festival Tier 3 kit is tied to any path level (the kit exists as an item, 20587, in three rewards with no level) | matches for 13 of 14 levels; level 15 differs | Client. The upgrade kit replaces the tier 3 kit in the final table |
| P05 | Scientist rewards, levels 1 to 15: titles Lab-Rat (2), Analyst (6), The Scholar (10), Researcher (15); Holographic Distraction (4, 14), Summon Group (5), Capital City portal (10), Scanbot Mark I (10), Mark III (27); bags and costume pieces (Scientist) | same, including the scanbot profiles at levels 10 and 27 (`pathScientistScanBotProfileId`). Level 15: Researcher and the Scientist's Upgrade Kit instead of the Festival tier 3 kit | matches for 13 of 14 levels; level 15 differs as P04 | Client |
| P06 | The wiki lists Explorer (34) and Settler (66) path missions by zone and type (Explorer, Settler) | `path_missions.json` names (after the "TYPE:" prefix): Explorer 33 of 34 (30 as written, three Staking Claim missions that differ only in punctuation); the other is "Ice Crag Vista" (ours: "Ice Crag View"). Settler 64 of 66; missing: "Canimid Carnage", "Northern Malgrove" (no similar name found) | matches (97 of 100 names; 3 differ: Ice Crag Vista is renamed, Canimid Carnage and Northern Malgrove are absent) | - |
| P07 | Mission types. Explorer: Cartography, Expedition, Scavenger Hunt, Surveillance, Exploration, Operations, Staking Claim, Tracking. Scientist: Analysis, Biology, Catalog, Diagnostics, Archaeology, Botany, Chemistry, Field Study. Soldier and Settler: other lists (path pages) | prefixes in `path_missions.json`: Explorer has Vista and Cartography, no "Expedition"; Scientist has no "Catalog" and adds Experimentation, Datacube Decryption and Specimen Survey; Settler uses Expansion, Cache, Project, Civil Service, Public Safety (the wiki's walkthrough tables agree; its type descriptions use other names); Soldier has Assassination, Rescue Op, Demolition, SWAT, Holdout, Defend, Security, First Strike | differs in two names (Expedition, Catalog); the rest match or are renames | Client |
| P08 | Players doing another path's mission in a group still earn path experience (Paths) | not looked up in the server | cannot tell | - |
| P09 | Path abilities are earned by level; the Scientist scanbot is there from level 1 (Beginner's_Guide_to_WildStar) | Scientist scanbot reward at level 10 (profile 3); the starting bot comes from the tutorial | cannot tell for level 1 | - |

## D. Tradeskills and crafting

| Id | Wiki says (page) | Ours | Class | Likelier right |
|---|---|---|---|---|
| T01 | Three gathering skills: Mining, Relic Hunter, Survivalist (Tradeskills) | `Tradeskill.json` ids 13, 18, 15, flag 2 (harvesting) | matches | - |
| T02 | Five crafting skills: Architect, Armorer, Outfitter, Tailor, Weaponsmith; Technologist is named once (Tradeskills) | ids 17, 12, 14, 21, 1 plus Technologist (16), Cooking (2), Farmer (20), Fishing (19), Runecrafting (22): 13 rows | differs: the wiki page lists 8, the client has 13 | Client. The page omits the hobbies, Technologist and Runecrafting |
| T03 | Each player may hold two tradeskills at a time, from level 10 (Tradeskills, How_to_Play_WildStar_for_Free) | the client trainer allows 2 non-hobby skills (`2026-10-11-crafting.md`); the level-up notice puts Tradeskills at 10 (leveling comparison); the server has no level gate | matches for the number and the notice; the missing gate is known | - |
| T04 | Five levels in each tradeskill (Tradeskills) | `TradeskillTier.json`: Mining, Relic Hunter, Survivalist have 5 tiers; Weaponsmith, Armorer, Outfitter, Tailor, Technologist and Architect have 6 rows (tier 6 at 100,206 xp for the first four) | differs for crafting (5 vs 6); gathering matches | Client (final); the sixth tier is probably a later addition |
| T05 | Swapping is allowed for a fee and keeps progress (Tradeskills) | `TradeskillTier.relearnCost` 10,000 to 2,500,000 copper per tier; progress kept (`2026-10-11-crafting.md`) | matches | - |
| T06 | The tech tree shows recipes and where materials are; a talent tree gives one pick per row and is reset with crafting vouchers (Tradeskills, Crafting_Vouchers) | `TradeskillTalentTier` and `TradeskillBonus` tables exist (92 and 248 rows); voucher currency exists; where vouchers are paid is not built | cannot tell for the voucher source | - |
| T07 | Gathering events: loot pinatas, scrambling nodes, a mining wurm bonus stage (Tradeskills) | not looked up | cannot tell | - |

## E. Housing

| Id | Wiki says (page) | Ours | Class | Likelier right |
|---|---|---|---|---|
| H01 | Housing opens at level 14, in the capital (Housing) | `housing.ex` `min_level/0` 14; the level-up notice is at 14 (leveling comparison) | matches | - |
| H02 | You buy the house from a Protostar Housing Specialist and are sent to your sky plot (Housing) | every character of level 14 owns a residence, with no purchase step (`docs/research/2026-10-11-housing.md`); the Specialist (creature 3090 and others) exists | differs in the flow | Cannot say; the client has the NPC, our server skips the purchase |
| H03 | Seven plots: the main house plot, four 1x1 and two 1x2 (Housing) | `HousingPlotInfo` property 35: plot 0 type 42, plots 1 and 6 type 2 (large), plots 2 to 5 type 1 (small) | matches | - |
| H04 | The neighbour list holds at most 25 (Housing) | `housing/neighbours.ex` `limit/0` 50, labelled designed | differs: 25 vs 50 | Wiki, for lack of any better figure; our 50 is a guess |
| H05 | Roommates may decorate but may not change plots (Housing) | roommates can only decorate (`2026-10-11-housing.md`) | matches | - |
| H06 | Numbers: crate 800, 300 placed outside, 800 inside, 200 items "in the house", lights 20, mannequins 5, scale up to five times (Housing) | `GameFormula` 1035 (owned decor 1,000), 1178 (interior 500), `HousingPlotType` max placed 300, 400 and 500 for house types 43, 44, 45, `HousingDecorLimitCategory` 5, 40, 1. The wiki page contradicts itself (200 vs 800) | cannot tell for most; 300 outside matches type 43 (Cozy); 800 vs 500 interior differs | Client |
| H07 | Plot FABkits unlock at levels such as 10 (Moonshiner Cabin), 15 (Training Grounds), 17 (Hobo Train, Cubig Feeder), 36 (Spacious houses) (Housing) | 44 kits tried; 37 have an item row of the same name in `items.json`, and its required level equals the wiki level for 36 (all but the Eldan Statue: client 0, wiki 50); the Moonshiner Cabin plug has a level prerequisite of 10 (`HousingPlugItem` 261) | matches (37 of 38 comparable) | - |
| H08 | Cozy houses cost 1 gold; Spacious houses 3 platinum (Housing) | `HousingPlugItem` contribution rows: Cozy 1 copper (ids 80, 83, 292 to 295), Spacious 3,000,000 copper = 3 platinum (ids 86, 291, 296 to 299) | differs for Cozy (1 copper vs 1 gold); Spacious matches | Client for the table value; the wiki "1G" may be a misreading or a later change |
| H09 | Plots run for a week, then lose their function until repaired (Housing) | plugs are paid for, decay and are repaired (`2026-10-11-housing.md`); the week was not checked | cannot tell | - |
| H10 | Faster rested experience at home; a buff board with three daily buffs (Housing) | decor buffs and the rested bonus are built; the buff board was not looked up | matches for rested bonus; cannot tell for the board | - |

## F. Mounts and hoverboards

| Id | Wiki says (page) | Ours | Class | Likelier right |
|---|---|---|---|---|
| M01 | The first mount can be bought at level 15 for about 10 gold from a mount vendor in each capital (Vehicles) | creature 32373 "Matta, Mount Vendor" exists; `vendor_stock.json` gives all three mount vendors (Shopkeeper Vic, Matta, Velocitus) an empty stock, labelled a guess; no archived page was used | differs: the vendors sell nothing | Wiki for the rule; ours is a gap (no stock list to buy from) |
| M02 | A mount button, default key Z (Vehicles) | the client sends the cast; no key binding is server data | out of scope (client UI) | - |
| M03 | Twelve hoverboard names: Flux, The Beast, Go-Go, Vortex, Rosie, Cyclone, Manta, Bulldog, Strain, Plasmatic, Hellion, Spike (Hoverboards) | `items.json` has "Hoverboard (X)" for 11 of the 12; no Plasmatic | matches for 11 of 12 | - |
| M04 | Hoverboards unlock at 25 (Leveling_Guide; Hoverboards page gives no source) | no hoverboard gate found (also the earlier note) | out of scope | - |

## G. Instances, adventures and battlegrounds

| Id | Wiki says (page) | Ours | Class | Likelier right |
|---|---|---|---|---|
| I01 | The Hycrest Insurrection: level 15, five players, Exile only; sim core outside Thayd (Adventures) | `instances/hycrest-insurrection.json`: queue_min 15, group max 5; `MatchingGameType` 48 "Adventures - 15+", team 5, level 15 to 50 | matches | - |
| I02 | Riot in the Void: level 15, five players, Dominion; sim core by Illium (Adventures) | no `instances/` file; the client notice puts it at 15 (leveling comparison) | differs: not in our catalog | Wiki; the gap is ours (known) |
| I03 | Stormtalon's Lair: level 20, five players, three bosses, two optional bosses (Overseer Drift-Catcher, Arcanist Breeze-Binder), five cages, first Exile dungeon (Stormtalon's_Lair, Dungeons) | `stormtalons-lair.json`: queue_min 20, group 5, bosses Blade-Wind the Invoker, Aethros, Stormtalon, plus the two optionals; objective "Free the Thundercall Sacrificial Prisoners" count 5; `MatchingGameType` 7 "Dungeons - Level 20+" | matches | - |
| I04 | Ruins of Kel Voreth: level 20, first Dominion dungeon (Dungeons, Ruins_of_Kel_Voreth) | `ruins-of-kel-voreth.json`: queue_min 25, portal range 22 to 25 | differs: 20 vs 25 | Ours (the final client; Reloaded moved it) |
| I05 | Walatiki Temple: 10 against 10, capture the flag, from level 6 (Walatiki_Temple, Battlegrounds) | `walatiki-temple.json`: team size 10, portal range 6 to 50; `MatchingGameType` 20 (6 to 14), 21 (15 to 29), team 10 | matches | - |
| I06 | Halls of the Bloodsworn: 10 against 10, king of the hill, from level 15 (Halls_of_the_Bloodsworn) | `halls-of-the-bloodsworn.json`: 15 to 50, team 10; `MatchingGameType` 72, level 15 to 29 | matches | - |
| I07 | Battlegrounds first open at level 6; arenas at 30; warplots at 50 (PvP) | Battlegrounds 6 (above); arena and warplot levels were not checked | matches for 6; arenas and warplots out of scope | - |
| I08 | Instances give bronze, silver and gold medals (Dungeons, Adventures) | the catalog carries medal points per objective | matches | - |
| I09 | Instances the wiki does not list that a level 15 can queue | Protogames Academy (level 10, `MatchingGameType` 57 "Dungeons - Level 10+"), and expeditions at 6+, 12+, 19+ (types 58, 59, 60) | cannot tell (the crawl is silent) | - |
| I10 | Skullcano 35, Sanctuary of the Swordmaiden 48, War of the Wilds 25, Siege of Tempest Refuge 30, Crimelords 40, Malgrave Trail 45 (Dungeons, Adventures) | catalog: 35, 40, 25, 30, 40, 45 | out of scope (matches except Sanctuary: 48 vs 40, client wins) | - |
| I11 | The deserter lock for dungeons and adventures is 15 minutes since patch 1.1 (1.1__Strain_Ultradrop) | `matching/rules.ex` kick penalty 15 minutes (designed); battleground deserter 900,000 ms | cannot tell (our penalty is for kicks, not for leaving) | - |

## H. Currencies and guilds

| Id | Wiki says (page) | Ours | Class | Likelier right |
|---|---|---|---|---|
| C01 | 100 copper = 1 silver, 100 silver = 1 gold, 100 gold = 1 platinum, nothing above (Currencies) | copper amounts in the client tables, e.g. Spacious house 3,000,000 = 3 platinum (H08) | matches | - |
| C02 | Currencies: gold, Renown, Elder Gems, Influence, Prestige, Crafting Vouchers, War Coins (Currencies, Warplots) | `character_currency.ex`: gold, elder_gems, renown, prestige, glory, crafting_vouchers, war_coins, shade_silver, protostar_promissory_notes; Influence is a guild value (`guilds.ex`) | matches (a superset) | - |
| C03 | Renown comes from any activity done in a group; larger groups earn more (Renown) | no code grants Renown for grouped play: Renown appears only as a housing cost and as a currency reward (searched `kill_experience.ex`, `group/`, `quest/`) | cannot tell (no grant path found in ours, which is a gap if retail had one) | Wiki; confirm and build (follow-up 4) |
| C04 | Prestige comes from battleground objectives and kills, capped at 4,000 (Prestige) | `pvp/rewards.ex` pays Prestige; no cap found (`GameFormula` 100 and 1211 hold a bare 4,000, unlabeled) | cannot tell for the cap | - |
| C05 | Elder Gems: 140 per week (Elder_Gems) | `character_currency.ex` max 140 | out of scope (level 50) | - |
| C06 | Guild Influence perks and costs (Influence) | `GuildPerk.json`: 13 of the 15 priced perks agree to the digit; Guild Experience Enhancer (wiki 200,000, client 2,000,000) and Flask of Speed (wiki 200,000, client 2,000,000) differ | matches for 13 of 15 | Client; the wiki dropped a zero twice |
| C07 | C.R.E.D.D. extends the subscription by 30 days and trades for gold (C.R.E.D.D._Market, Financial_Model) | `AccountCurrencyType` 1 is C.R.E.D.D. (the final game is free-to-play, with account tiers `Basic` and `Signature`, `account/tier.ex`) | out of scope (launch business model) | - |

## I. Death, respawn, free-to-play, travel and advice

| Id | Wiki says (page) | Ours | Class | Likelier right |
|---|---|---|---|---|
| D01 | Death, resurrection and respawn rules | the crawl has no Death page (the index lists none) | cannot tell | - |
| D02 | Free-to-play restrictions | "How_to_Play_WildStar_for_Free" is a gold-making guide for the C.R.E.D.D. model, not a free-to-play rules page. Patch 1.1 notes mention reduced Renown and gold caps for trial accounts | cannot tell (no rules in the crawl) | - |
| D03 | Transmat: bind from level 4, recall every 20 minutes, a 10-second cast during which you take no damage (Transmat) | `recall.ex`: 10-second cast, 20-minute cooldown (`SpellCoolDown` 168, 1,200,000 ms) | matches for the cast and cooldown; the level 4 gate cannot be told | - |
| D04 | Beginner's advice: seven races, six classes, four paths, no racial bonuses, battlegrounds from level 6 (Beginner's_Guide_to_WildStar) | R02, R10, P01, I05 | matches | - |
| D05 | The Gambler's Ruin covers levels 1 to 3 and the Exile start choice is made at the end (Gambler's_Ruin, Destiny) | covered in the leveling comparison (new-player instance, world 3460) | out of scope (done) | - |

## Counts

The counts are over the rows above, one per id; the four Z19 sub-rows count once each and the summary row Z19 is not counted. A row that
holds both a match and a difference is counted under its first word (P04 and P05 are "matches for 13 of 14 levels" and also differ at level 15;
M03, P06, C06 and H07 are mostly matches with one or two exceptions).

| Class | Rows |
|---|---:|
| matches | 45 |
| differs | 24 |
| cannot tell | 13 |
| out of scope (noted) | 6 |
| Total | 88 |

Differs: R05, R08, R09, R12, Z01, Z03, Z04, Z11, Z14, Z17, Z19a to Z19d, P02, P07, T02, T04, H02, H04, H08, M01, I02, I04.

## The five most important differences for levels 1 to 15

1. **Class lists per race (R05, R08, R09).** Ours (final client rows): Aurin may be Engineer, Chua may be Warrior; Mechari have no Spellslinger. The wiki (launch): Aurin without Engineer, Chua without Warrior, Mechari with Spellslinger. Client wins; for Aurin and Chua the wiki matches the disabled launch rows, for Mechari the wiki line is an error.
2. **Route at levels 6 to 14 (Z11).** Wiki: a fixed zone per race. Client: both 6-to-14 zones are offered to a whole faction (quests 9452 and 9422, 9453 and 9454). Client wins.
3. **Quest facts on the Northern Wilds and Everstar pages (Z19).** Levels agree for 25 of 35 quests, experience for 22 of 27, givers for 23 of 28, credits for 0 of 29 (wiki 65c where retail and ours have 83c). Retail archive and client win; the wiki is edited, launch-era and sometimes mistaken.
4. **Path change (P02).** Wiki: never. Final client: after 1,800 seconds or with 10 tokens (GameFormula 2366), unlock for 60 tokens (2365). Client wins; our server follows it.
5. **Mount vendors sell nothing (M01).** Wiki: a first mount for about 10 gold at 15. Ours: three mount vendors with empty stock. The wiki is likelier right about the rule; the gap is ours.

## Follow-ups, prioritised for levels 1 to 15

1. **Stock the three mount vendors** (Matta, Shopkeeper Vic, Velocitus; `vendor_stock.json`). A level 15 character cannot buy the first mount. Find the mount items (the `Hoverboard (X)` and ground mount items in `items.json`), or an archived vendor page, and decide the price (wiki: about 10 gold). Also check whether a mount gate exists (none found; the earlier note found none).
2. **Add Riot in the Void to `priv/data/instances/`** (I02), or record why not. A level 15 Dominion character has one adventure fewer than an Exile.
3. **Check the Dominion route at level 6** (Z11). Confirm in the client that Dominion players are offered both Deradune and Ellevar, and the same for Algoroc and Celestion, and add a headless run that takes the other zone of each pair. Today the Dominion runs went to Deradune and the Exile runs to Algoroc and Celestion.
4. **Grant Renown for grouped activity** (C03). Find the rule in the client (a GameFormula or the Lua), then implement it; Renown pays for housing and dyes that a level 14 player will want.
5. **Housing neighbour limit** (H04). Our 50 is designed; the wiki says 25. Look in the client Lua (`NeighborList`) or a game formula for the real value.
6. **Housing purchase flow** (H02, H08). Decide whether to charge the 1-copper Cozy house row and keep the Specialist's quest (the wiki tells a purchase step; the server grants the residence at 14).
7. **Festival kit at path level 15** (P04, P05). Confirm the Upgrade Kit and title are the client's whole level-15 reward and that no Tier 3 kit is expected.
8. **Fifth Northern Wilds datacube** (Z14). Confirm "Nexus Project" is placed in the zone and findable (wiki: 4).
9. **Tradeskill sixth tier** (T04). Check that crafting tier 6 is reachable or hidden as the client intends; the wiki knows five.
10. **Prestige cap and the Walatiki rewards** (C04). The wiki states a 4,000 cap; find whether the client has one.
11. **Fix the spellings in `docs/`** if any note repeats the wiki's names (Z17). None found in the repository.
12. **Guild perk costs** (C06). No change needed (the client table is read); record that two wiki figures are typos so nobody "fixes" the table.

## What the crawl lacks and could be fetched another way

* No Death, Resurrection or Durability page; no Free-to-Play or account-tier page (the page by that name is a gold guide). Fetch from the Wayback Machine or the official patch notes for Reloaded.
* No Mount Customization, Mounts, Salvaging, Runes, Costumes, Factions or Map Coordinates pages (the index lists them; the crawl has no file).
* No tradeskill pages (Mining, Survivalist, Relic Hunter, Architect, Armorer, Outfitter, Tailor, Weaponsmith, Technologist, Cooking) and no Tradeskill Quests list.
* No quest-by-zone lists for Algoroc, Celestion, Galeras, Thayd, Housing or the other zones (Algoroc_Quests and the like), and no challenge lists per zone (Algoroc_Challenges and others): 194 of the 494 indexed pages are missing. Quest givers and challenge names for Algoroc, Celestion, Deradune and Ellevar could not be compared.
* No NPC pages (Victor Lazarin, Queen Myala Everstar, Mondo Zax, Emperor Myrcalus, Serrick Brightland).
* No patch notes beyond 1.1 (no Reloaded or free-to-play notes), so the final-era changes the wiki missed cannot be dated.
* The Hoverboard and Vehicles pages have no unlock sources in their tables.
* Better sources for the same claims: the archived Jabbithole pages (mount vendor stock, quest givers for the 6-to-14 zones), the NexusForever world database (spawn levels), and the Wayback copies of the official patch notes.

## Proposed rows for `docs/community/ground-truth.md` (not applied)

| Source | Era | What it can settle | How far to trust it |
|---|---|---|---|
| **The IGN wiki's world and feature pages** (a crawl of 309 pages; https://www.ign.com/wikis/wildstar/<Page>, saved copy read 2026-10-28) | Launch, June and July 2014 (302 of 309 pages stamped 2014); pre-Reloaded | Zone level bands, quest givers/levels/experience for the Northern Wilds and Everstar Grove, race and class lists at launch, path reward tables, housing plot levels and house prices, guild perk costs, instance entry levels | Medium for names, level-bound lists and tables an editor copied from the game (path rewards, housing kit levels and guild perk costs agree with the client for 94 percent or more of rows); low for credit rewards (0 of 29 agree), zone bands at the edges and anything the page marks as planned |

*(The ground-truth page's rule applies to this note: no text from the pages is stored here, only facts, names used as citations and values.)*
