# Raids, world bosses and small-group content: research index

There are no retail packet captures for any of this content. Per master-plan
decision 2 (`docs/plans/2026-10-10-master-plan.md` §6), these docs rebuild each
encounter from three kinds of evidence. Every placement, ability and number is
labelled with which kind it is. Five-player dungeons and adventures are covered
separately in `docs/dungeons/`.

## Labels

| Label | Meaning | How it is cited |
|---|---|---|
| **derived** | Read from the client's own game tables (`$XDG_DATA_HOME/bezgelor/client-data/DB/*.tbl`, extracted with `tools/tbl_extractor`), or from the captured spawns in nf-worlddb | Table name and row id, e.g. "PublicEventObjective 410", "Spell4 47279" |
| **reference** | The public record: wikis, archived guild guides, patch notes, boss-mod addon source | URL |
| **guess** | Our own extrapolation | The reasoning is written next to it |

"Derived; reference" on a row means both agree. For example, a guide names an
ability and the client has a Spell4 row with that name in the right encounter.

## Index

| Doc | Content | Completeness | Data file |
|---|---|---|---|
| [genetic-archives.md](genetic-archives.md) | 20-player raid, 6 bosses, 10 minibosses, 5 event rooms | **High.** Every boss has creature ids, a spawn anchor, ability→Spell4 mapping with telegraphs, phases and most timers. Missing: X-89 hex layout, some cadences, most enrages. | `apps/bezgelor_data/priv/data/instances/genetic-archives.json` |
| [world-bosses/](../world-bosses/) | 13 world bosses, plus retired Doomthorn | **High** for spawn, location and timers (all derived from public events). **Medium** for abilities (all derived Spell4 rows, but few public descriptions after Reloaded). **Low** for cadences. | `…/instances/world-bosses.json` |
| [datascape.md](datascape.md) | 20-player (formerly 40) raid: 7 encounters, 9 elemental pairs, 13 minibosses. **Built to Level 2** (pairs Level 1): see its build status | **Medium-high.** Anchors, creatures, key abilities and addon timers. Missing: wing randomisation rules, the Maelstrom platform layouts, the Avatus HP discrepancy. | `…/instances/datascape.json` |
| [redmoon-terror.md](redmoon-terror.md) | 20-player raid: 7 bosses, 15 minibosses. **Built to Level 2** (Engineers, Starmap and Laveka Level 1+): see its build status | **Medium-high.** Anchors validated against the addons, RaidCore timers read in full. Missing: Star-Eater's spawn, enrages, miniboss detail. | `…/instances/redmoon-terror.json` |
| [initialization-core-y83.md](initialization-core-y83.md) | 20-player single encounter (3 Operants). **Built to Level 3** for the Operants (trash Level 1): see its build status | **High** for its size. Spawn positions and most mechanics are known. No enrage, no kill time. | `…/instances/initialization-core-y83.json` |
| [expeditions-and-shiphands.md](expeditions-and-shiphands.md) | 8 expeditions plus 2 holiday ones | **Brief.** What NF scripts (map → public event only) and what nf-worlddb has (spawns only for Evil from the Ether). | - |

### World bosses

| Boss | Doc | Public event | World / zone | Notes |
|---|---|---|---|---|
| Metal Maw | [metal-maw.md](../world-bosses/metal-maw.md) | 150 | 22 Deradune, The Bloodfire Savannah | **Level 2** (2026-10-13) |
| Metal Maw Prime | [metal-maw-prime.md](../world-bosses/metal-maw-prime.md) | 177 | 51 Whitevale, Deepfreeze Containment | dome and cage start; **Level 2** (2026-10-13) |
| Kraggar the Earth-Render | [kraggar.md](../world-bosses/kraggar.md) | 169 | 51 Algoroc, Rockridge Hollow | **Level 3** |
| King Honeygrave | [king-honeygrave.md](../world-bosses/king-honeygrave.md) | 372 "Dethrone the King" | 22 Auroria, Protostar Honeyworks | **Level 2** (2026-10-13) |
| Dreamspore (was Hoarding Stemdragon) | [dreamspore.md](../world-bosses/dreamspore.md) | 590 | 22 Ellevar, Glintrock Dale | **Level 2** (2026-10-13) |
| Grendelus the Guardian | [grendelus.md](../world-bosses/grendelus.md) | 593 | 51 Celestion, Grove of the Guardian | **Level 2** (2026-10-13) |
| Zoetic | [zoetic.md](../world-bosses/zoetic.md) | 491 "Forgotten Trial of Tresayne" | 22 Wilderrun, The Silent Clearing | **Level 2** (2026-10-13) |
| Mechathorn (was Defensive Protocol Unit) | [mechathorn.md](../world-bosses/mechathorn.md) | 586 | 1421 Farside, Fatalis Fields | 6 pressure plates; **Level 2** (2026-10-13) |
| King Plush | [king-plush.md](../world-bosses/king-plush.md) | 847 "His Own Kingdom" | 51 Galeras, King Plush's Kingdom | replaced Doomthorn; **Level 2** (2026-10-13) |
| Gargantua | [gargantua.md](../world-bosses/gargantua.md) | 852 | 1061 The Defile, Promenade of Ruin | **Level 2** (2026-10-13) |
| Scorchwing | [scorchwing.md](../world-bosses/scorchwing.md) | 855 | 1061 Blighthaven, Scorchwing's Landing | **Level 2** (2026-10-13) |
| Tower-Engineer Renhakul | [tower-engineer-renhakul.md](../world-bosses/tower-engineer-renhakul.md) | 870 | 3335 Arcterra | 2016; 5-minute countdown; **Level 2** (2026-10-13) |
| Sulak the Xenophage | [sulak.md](../world-bosses/sulak.md) | 641 | 1068 Halon Ring, Empyreal's Last Voyage | client only, not in the 2015 list; **Level 2** (2026-10-13) |
| Doomthorn the Ancient (retired) | [doomthorn-the-ancient.md](../world-bosses/doomthorn-the-ancient.md) | (591, absent) | 51 Galeras | corpse only; Level 1 = 2 (2026-10-13) |

**Other launch-era world or group bosses**, not written up. These are leads for
later.

| Name | Public event | Location |
|---|---|---|
| Aggregor the Dust Eater | 588 | world 2997 Crimson Badlands, (-22320, -979, -27974) |
| Hellrose Bowl [Group 20+] | 248 | world 1061, (1334, -829, 2367): Pyre Everflame, Makeshift Merfee, Moltan |
| "Critical Containment" chain [GROUP 20+] (Containment R-12, Malgrave) | 396-441 | Subject Y/H, Shattered Leviathan, Disgraced Champion, Infernal Cleric |
| Elder Gorganoth | - | creature 56948, Raid Prime 40, "World Boss - item Imbuement" |

All **derived**. The rosters are **reference**:
http://dulfy.net/2014/07/24/wildstar-world-boss-raid-attunement-guide/ and
https://wildstar.fandom.com/wiki/Patch_09/11/2014.

## How the client data was used

The client data gave more than expected. The most useful pieces:

1. **Public events are the encounter skeleton.** Each raid has one instance-wide public event:
   - GA 159
   - Datascape 157
   - Redmoon 705
   - Y-83 595

   Each world boss has its own event. The objectives list every boss, miniboss, event room, meter and challenge. Each boss objective's `objectId` is a `TargetGroup` holding the creature ids, and its `worldLocation2Id` gives a **position**.
2. **Objective anchors are encounter centres.** Checked against retail coordinates hard-coded in the boss-mod addons:
   - Laveka's room centre (-723.72, 186.83, -265.19) equals WorldLocation2 51601.
   - The Navigation Core sun equals 51708.
   - The Avatus room centre equals 24071.
   - The Kuralak pillars surround 41681.
   - The Y-83 Incinerator matches 47530.
   - Scorchwing's Data Cache anchor (2401, -841, -6700) matches the nf-worlddb spawn (2402.4, -841.0, -6699.0).
3. **Internal descriptions name the encounter.** `Spell4.description` and `Creature2.description` carry the raid tag (`[GA]`, `[DS]`, `[RMT]`, `[IC]`, `[WB]`) and an encounter code (e.g. `e410` = X-89). That gives every boss's full spell list, including the hidden proxies, with telegraph shapes and sizes (`TelegraphDamage`), cast and channel times, effects, crowd control and summons.
4. **Addon spell ids are Spell4 ids.** RaidCore's X-89 bomb debuff ids (47316, 47285), its Y-83 buff ids (48735, 50075, 71188), Jabbithole's world boss spell ids (40781, 63363, 64925 …) and the ws-strategies datminer ids all match our derived rows. Wherever a guide gives an id, our mapping is confirmed.
5. **HP.** Estimates come from `CreatureLevel × Creature2Difficulty × Tier × ArcheType`, which is what `creature_properties.ex` already does. The GA wiki values are 0.5-1.8x these estimates (the wiki mixes per-unit and pooled HP), except **Avatus (3.3x low)**.
6. **World boss lifecycle** comes straight from the objectives:
   - the Progenitor Data Cache (creature 71753)
   - a 75 Progenitor Access Particle summon (item 81325)
   - a 1-hour cache reset (3,600,000 ms)
   - a 2-minute "is coming" countdown (5 minutes for Renhakul)

   The official post adds the 1-2 day natural respawn.

What the client **doesn't** have:
- ability cooldowns or AI timing
- enrage timers
- loot tables
- spawn positions for trash and adds (except those in nf-worlddb)
- static geometry such as X-89's hex platforms

## Best public sources

1. **RaidCore** (https://github.com/Immemor/RaidCore) and **LUI-BossMods** (https://github.com/laserloui/LUI-BossMods). These boss-mod addons hard-code exact datachron strings, cast names, spell ids, timers (first cast and repeat), HP phase markers and world coordinates for GA, DS, Y-83 and RMT. They are the single best source of timings and positions.
2. **Origination-Jabbit guides** (2016-17, 20-player era), via web.archive.org. WebFetch can't reach the archive, but curl can. Detailed GA, DS and RMT strategy.
3. **Fandom wiki** boss pages and **patch-note mirrors**, through the MediaWiki API (`https://wildstar.fandom.com/api.php?action=parse&page=…&prop=wikitext`). HP pools, ability lists and every tuning change. Ordinary page fetches return 402/403.
4. **olbat/ws-strategies** (https://github.com/olbat/ws-strategies): French GA notes with datminer spell ids.
5. **Official "World Bosses" post, 12 Nov 2015** (archived) and the **Gaiscioch guide** for world bosses.
6. Unreachable or dead: jabbithole (archive copies exist, not mined yet), reddit, dulfy (blocked or sparse), origination-jabbit live (DNS).

## Existing data files are invented

`apps/bezgelor_data/priv/data/instance_bosses.json`, `instances.json`,
`world_bosses.json` and `encounters/*.json` predate this research, and **none of
their ids or positions come from the client**:
- `genetic_archives.json` uses creature 60001 for Experiment X-89; the real id is 49198.
- `world_bosses.json` puts Metal Maw at (1234.5, 567.8, 90.0) in "zone 100".

Per master-plan decision 1 they should be deleted, and code should switch to the
`instances/*.json` files here (or regenerate from tables) when the F3 scripting
layer lands.

## Recommendations

1. **Build world bosses first.** They're open world (no instance or lockout plumbing), the lifecycle is fully derived, and they need only:
   - a public-event driver
   - the Data Cache interaction
   - per-boss AI on the F3 scripting layer
   - Start with **Kraggar** (simple, ground-only, four earthquake phases) or **Metal Maw** (in a starter zone).
2. **Write one encounter-script behaviour on F3**, shaped like NF's `EventBaseContentMapScript`: one public event per map, objectives drive gates. Add a small timer DSL fed from the `reference.timers` blocks in the JSON.
3. **Raid order:** Y-83 is one room with known spawns, so it's the cheapest end-to-end raid test. Then Genetic Archives, then Redmoon, then Datascape (randomized wings make it the most complex).
4. **Engine features these encounters need:**
   - `ChangePhase` for the Prototypes phase realm and Laveka's two realms
   - `ActionBarSet` temporary abilities (Phage Maw shield and batteries, Maelstrom hooks)
   - destructible floor entities (X-89 hexes, Ohmna tiles, the Lattice cubes)
   - interrupt armor
   - telegraph shapes 0/1/2/3/4/7 (circle, ring, square, cross, cone, rect)
5. **Open data gaps worth chasing:**
   - mine the archived jabbithole NPC pages for spell tooltips
   - extract map props for the X-89 hex layout
   - check `Creature2OverrideProperties` for raid HP overrides (the Avatus discrepancy)

## Regenerating the data

The JSON files were generated from the extracted tables by a scratch script. It
joins PublicEvent → PublicEventObjective → TargetGroup/WorldLocation2, Creature2
by description tag, and Spell4 by description regex, then adds Spell4Base names,
Spell4Effects, Spell4Telegraph → TelegraphDamage and CCStates. A hand-written
`reference` overlay adds sourced timers and phases. Every derived element carries
`"label": "derived"`, and overlay elements carry their own label and source. To
reproduce, run `tools/tbl_extractor` on the `.tbl` files and apply the same joins.

Since F4b (2026-10-11) the files are written in the one instance format,
`bezgelor.instance.v2` (docs/dungeons/README.md, "Data format v2"):
`tools/research/gen_raid.py` and `gen_wb.py` pass their output through
`tools/research/instance_v2.py`, which turns each `label` into `source`
(derived / reference / guess) plus `basis`, the encounter anchors into
`encounters[].location` and boss `spawns[]`, the entrance into `entrances[]`,
and puts each world boss under `instances[]` with its boss as `encounters[0]`
(a hand-written `script` block survives regeneration).
The row ids in the docs are enough to check any single fact.
