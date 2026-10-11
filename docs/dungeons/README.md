# Dungeons and adventures: research docs (2026-10-10)

Master-plan decision 2 (`docs/plans/2026-10-10-master-plan.md`): no packet
captures of any 5-player instance exist (the NF world database has no spawns for
these worlds), so each instance gets a research doc built from the client's own
tables, the public record and labelled extrapolation. It won't be complete, but
it is enough to start building.

## Labels

Every fact in these docs carries one of three labels:

| Label | Meaning | What it cites |
|---|---|---|
| **derived** | Read from the client's game tables (`$XDG_DATA_HOME/bezgelor/client-data/DB/*.tbl`, extracted with `tools/tbl_extractor`) or from an NF retail capture | table name and row id (for example `Spell4 39681`, `PublicEventObjective 312`, `WorldLocation2 12733`) |
| **reference** | From a guide, wiki, forum post or video | the URL |
| **guess** | Extrapolated | the reasoning |

The ability tables are generated from the client, so their rows are **derived**
unless the row says otherwise. Narrative mechanics (what the boss does and when)
are **reference**. Spawn positions, rotations and AI timings are mostly **guess**:
the client has anchor points (objective markers, teleport targets, quest
locations), but no spawn list.

## How the client data was read

All ids come from the client tables; nothing was taken from the misaligned
`$XDG_DATA_HOME/bezgelor/re/json` files.

1. **World and queue.** `MatchingGameMap` gives the world id of every queueable
   instance (and its Prime variants); `World` gives the map asset and chunk
   bounds; `ClientData_listing.txt` lists the map's `.area` files.
2. **Public event.** Every dungeon and adventure runs as a `PublicEvent` in its
   world (`worldId`). Its `PublicEventObjective` rows are the boss kills, the
   optional objectives, the challenges (category 3) and the medal points.
   Objectives point at `TargetGroup` rows (type 1 = a list of Creature2 ids, type
   11 = a union of target groups) and at `WorldLocation2` anchors.
3. **Creatures.** Developer descriptions on `Creature2` rows are tagged: `[STL]`
   Stormtalon's Lair, `[KV]` Kel Voreth, `[SK]` Skullcano, `[TS]` Sanctuary of the
   Swordmaiden, `[UP]` Ultimate Protogames, `[UPJ]` Protogames Academy; adventures
   use `Hycrest Adventure`, `NWADV`, `Galeras Adventure`, `Whitevale Adventure` /
   `AdvWhitevale`, `Malgrave Adventure` and `Levian Bay Adventure`. Dungeon rows
   also carry `eNNN`, the id of the objective they belong to (`e312` = objective
   312, Blade-Wind the Invoker). Normal creatures are tier 1 at the dungeon level;
   veteran creatures are separate rows at level 50, tier 5. **Prime has no rows of
   its own**: the Prime queues reuse the veteran creatures and scale them through
   `World.primeLevelMax` / `veteranTierScalingType`.
4. **Abilities.** `Spell4` descriptions use the same tags (`[STL] e314 - (N/V)
   Stormtalon - Static Wave - Base`), so boss kits come straight out of the
   client: cast and channel times, `Spell4Telegraph` -> `TelegraphDamage` shapes
   with sizes and timings, and `Spell4Effects` (damage coefficients, CC, proxies,
   summons, teleports to `WorldLocation2` ids). Damage effects come in pairs gated
   by a Difficulty prerequisite (`Prerequisite` type 143, value 0 = normal, 1 =
   veteran); the tables show them as `3N/4V`.
5. **Anchors.** `WorldLocation2` rows in the world, reverse-referenced from
   `PublicEventObjective`, `Quest2`, `QuestDirectionEntry`, `QuestObjective` and
   teleport effects. Unreferenced rows are still listed; clusters of them usually
   mark spawn rings, cages or teleport targets, and the docs say which are guesses.
6. **Branches.** Adventure choices are `PublicEventVote` rows (titles, options,
   durations); sub-events are `PublicEvent` rows of type 11 with a parent event.

What the client does **not** have: spawn lists, patrol paths, boss rotations
(which ability when), enrage timers, interrupt-armor values outside spell
effects, loot tables, and the map terrain (`.area` files are not extracted; they
are only listed).

## Instances

| Instance | Doc | World | Kind | Completeness |
|---|---|---|---|---|
| (filled in at the end of the research pass) | | | | |

Completeness: **A** client ids, objectives, abilities and a full public-record
walkthrough per boss; **B** client data complete, public record partial; **C**
client data only, little public record.

## How an implementation agent should use these docs

1. Start from the JSON (`apps/bezgelor_data/priv/data/instances/<slug>.json`), not
   from the prose. It has the objectives (straight from the client), the anchors,
   the spawn list (each entry labelled), the doors and each encounter's ability
   list with Spell4 ids and telegraphs.
2. Build the instance on the planned foundations: F4 instanced maps (enter
   through the `InstancePortal` creature or the matching queue, start at the
   entrance anchor) and F3 zone scripting (an Elixir behaviour on NF's hooks). As
   in NF's expedition scripts (`NexusForever.Script.Instance`, e.g.
   `FragmentZeroMapScript` = world id + public event id), the map script starts the
   public event; the event's objectives drive progression; boss kills complete
   KillTargetGroup objectives by themselves; script objectives (type 5) are
   completed by the encounter script.
3. Boss scripts cast the client's spells. Prefer the **base** spell in each table
   and let the proxies it lists fire from the spell system (F2 effect coverage:
   Proxy, ForcedMove, CCStateSet, Absorption, SummonCreature, Teleport,
   UnitPropertyModifier). Use the rotations in the docs as a starting point; they
   are **reference** where a guide gave timings and **guess** otherwise.
4. Treat every **guess** placement as a placeholder to be corrected in the client
   (walk the map, adjust, update the JSON and the doc). Keep the labels honest:
   when a placement is confirmed in the client, change it to `derived` with a
   note on how it was confirmed.
5. The existing `apps/bezgelor_data/priv/data/instances.json`,
   `instance_bosses.json`, `instance_spawns.json`, `dungeon_waypoints.json`,
   `encounters/*.json` and the boss modules under
   `apps/bezgelor_world/lib/bezgelor_world/encounter/bosses/` predate this pass.
   They use invented ids, positions and abilities (for example Stormtalon with
   500,000 health and an invented "Eye of the Storm" add phase) and should be
   replaced, not extended (master-plan F1).

## Planned data shape

One machine-readable file per instance:
`apps/bezgelor_data/priv/data/instances/<slug>.json` (schema
`bezgelor.instance.v1`). It is not loaded by any code yet.

```text
slug, name, kind, level, difficulties, world_id, world_asset, zone_ids,
public_event_ids, matching_game_map_ids
entrances[]   label, position [x,y,z], yaw, world_location_id?, source, basis
objectives[]  event_id, objective_id, type, count, target_group_id, creature_ids,
              world_location_id, position, medal_points, category, fail_ms, text
anchors[]     world_location_id, position, yaw, radius, zone_id, referenced_by, use
doors[]       creature_id, opens_on_objective, position, yaw, source, basis
spawns[]      id, label, creature_id {normal, veteran}, position, yaw,
              pack?, encounter?, source, basis
encounters[]  id, name, objective_id, creature_id, phases, interrupt_armor,
              enrage, adds, notes, implementation,
              abilities[] {name, spell4_id, spell4_base_id, client_description,
                           cast_ms, channel_max_ms, cooldown_ms, range,
                           telegraphs[] {telegraph_damage_id, shape, params,
                                         start_ms, end_ms, offset_xz, rotation},
                           proxies_spell4_ids, summons_creature_ids, source}
sources[]     URLs used for reference facts
```

Positions use the client's convention: `[x, y, z]` with y up (WorldLocation2
`position0..2`). Yaw is in degrees about +y, taken from the WorldLocation2 facing
quaternion where an anchor was used.

## Reproducing the client extraction

The extraction scripts used for this pass are not part of the repo; the steps
are: extract `World`, `WorldZone`, `WorldLocation2`, `InstancePortal`,
`MatchingGameMap`, `MatchingGameType`, `PublicEvent`, `PublicEventObjective`,
`PublicEventVote`, `TargetGroup`, `Creature2`, `Creature2Difficulty`,
`Creature2ArcheType`, `Spell4`, `Spell4Base`, `Spell4Effects`, `Spell4Telegraph`,
`TelegraphDamage`, `Prerequisite`, `Quest2`, `QuestDirectionEntry`,
`QuestObjective`, `Datacube` with `tools/tbl_extractor/tbl_extractor.py`, then
join them as described above with `apps/bezgelor_data/priv/data/texts.json` for
names.
