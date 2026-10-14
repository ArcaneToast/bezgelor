# Expeditions (shiphands): brief

Expeditions are WildStar's 1 to 5 player instanced missions. Players called them
"shiphands", after the internal map names (`Map\Shiphand*`). This is a short
survey of what we already have from NexusForever (NF) and nf-worlddb, plus the
client data. Expeditions are F3/F4/F5 work in the master plan (row "Shiphands
and expeditions"). They are not raids, but they share the same machinery: a
content map, a public event that drives objectives, and a matching-queue entry.

> **Status (2026-10-13).** All eight expeditions are built now. Fragment Zero and Infestation are at Level 2, Space Madness at Level 1+, Rage Logic, Deep Space Exploration and The Gauntlet at Level 1
> ([2026-10-13-shiphands.md](../research/2026-10-13-shiphands.md)); Evil from the Ether and Outpost M-13 are at "1 to 2". The recommendation and the open questions below are the 2026-10-10 survey.

Labels: **derived** = client tables (table and row id given), **reference** =
public record (URL), **guess** = our extrapolation with reasoning. See
[README](README.md).

## What exists

| Expedition | World (asset) | Matching map / type (min level) | Public event | NF script | nf-worlddb | End boss (derived) |
|---|---|---|---|---|---|---|
| Fragment Zero | 3180 `ShiphandLevel6` | 72 / type 58 (6); Prime 79/115 | 680 "They Came from Fragment Zero!" (38 objectives) | `FragmentZero/FragmentZeroMapScript.cs` | entrance only | Project "Matron" 69088; Prototype Alpha/Beta/Delta 67526-67528; Life-Overseer 67522 |
| Outpost M-13 | 1319 `ShiphandAsteroidMining` | 73 / type 59 (12); Prime 80/116 | 108 (19 objectives) | `OutpostM13/OutpostM13MapScript.cs` | entrance only (WorldLocation2 16970) | "Ransacker" Rorgh 23455 |
| Infestation | 1232 `ShiphandInfestation` | 74 / type 60 (19); Prime 81/117 | 95 (12 objectives) | `Infestation/InfestationMapScript.cs` | entrance only | none flagged as a boss kill |
| Evil from the Ether | 3404 `ShiphandHungerFromtheVoid` | 107 / type 78 (22); Prime 106/130 | 781 (32 objectives) | `EvilFromTheEther/EvilFromTheEtherMapScript.cs` | **198 entities** with `entity_event` phases, entrance 50210 | Katja Zarkhov; Ravenous Security Chief Kondovich |
| Rage Logic | 1627 `ShiphandRageLogic` | 75 / type 61 (27); Prime 82/118 | 213 (1 objective) and 214 | `RageLogic/RageLogicMapScript.cs` | entrance only | (objective-driven) |
| Space Madness | 2149 `ShiphandSpaceMadness` | 76 / type 62 (31); Prime 83/119 | 390 (26 objectives) | `SpaceMadness/SpaceMadnessMapScript.cs` | entrance only | hallucination waves |
| Deep Space Exploration | 2188 `ShiphandDeepSpaceDisappearance` | 77 / type 63 (33); Prime 84/120 | 447 (28 objectives) | `DeepSpaceExploration/DeepSpaceExplorationMapScript.cs` | entrance only | Riptide the Stone Serpent 48704 |
| The Gauntlet | 2183 `ShiphandGauntlet` | 78 / type 64 (41); Prime 85/121 | 446 (35 objectives) | `Gautlet/GauntletMapScript.cs` (sic) | entrance only | "Brick" Braggor |
| Holiday: SuperMall-in-the-Sky | 3094 `ProtostarWinterfest` | 97 / type 70 (10), prerequisite 38855 | 679 "Protostar Winterfest!" | none | none | - |
| Holiday: Quiet Downs | 3044 `ShadesEveInstance` | 98 / type 71 (10), prerequisite 35911 | 597 "Shade's Eve" (+ option events 627/630/632) | none | none | - |

All rows above are **derived** from `MatchingGameMap`, `MatchingGameType`,
`World`, `PublicEvent`, `PublicEventObjective` and `Creature2`. The NF and
nf-worlddb columns are from reading
`$XDG_DATA_HOME/bezgelor/nexusforever/Source/NexusForever.Script.Instance/Expedition/*`
and `$XDG_DATA_HOME/bezgelor/re/nf-worlddb/repo/Instance/Expedition/*.sql`.
Team size is 5 for all of them (`MatchingGameType.teamSize`).

## What NF actually scripts

Each NF expedition script is ten lines. It derives from `EventBaseContentMapScript`,
is filtered to the world id, and names one public event:

```csharp
[ScriptFilterOwnerId(1319)]
public class OutpostM13MapScript : EventBaseContentMapScript
{
    public override uint PublicEventId => 108u;
}
```

`EventBaseContentMapScript` creates the public event on map load, joins every
player to `PublicEventTeam.PublicTeam` on add-to-map, and finishes the match when
the event finishes. All the gameplay lives in the public-event objectives
(client data) and the spawns. **There are no creature AI or encounter scripts.**
Mappings: 1319→108, 1232→95, 1627→213, 2149→390, 2188→447, 2183→446,
3180→680, 3404→781.

## What nf-worlddb has

- `Evil from the Ether.sql` is the only file with spawns: 198 `entity` rows,
  each tagged in `entity_event` with event 781 and a phase. It's the only
  expedition that can be stood up end to end today.
- The other seven files only insert a `map_entrance` row, for example Outpost
  M-13 → WorldLocation2 16970 (9782.4, -932.7, 5269.6).

## Recommendation (guess)

1. Port `EventBaseContentMapScript` onto our F3 scripting layer first. It's the
   same shape as raids (one public event per instance), so the raid docs in this
   folder reuse it.
2. Build **Evil from the Ether** first. It has spawns, a script, an entrance and
   a 32-objective event. Its Prime version (matching maps 106/130) only needs
   the level-scaling path.
3. For the other seven, the public events and objectives exist in client data,
   but spawns don't. Each needs the same treatment as the raids: research the
   public record for layout, and place spawns from objective `worldLocation2Id`
   anchors (each expedition has 12 to 38 objectives, many with locations).

## Open questions

- Prime expeditions (matching game types 82 and 88): how did NF intend to scale
  them? NF has no Prime handling.
- Holiday expeditions need their `LiveEvent` gate (prerequisites 38855/35911).
