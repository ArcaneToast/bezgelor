# The Field Assignment Terminal in Thayd

Client test report, 2026-10-14: "the Field Assignment Terminal in Thayd flickers as if
two of them stand in the same place, and it can't be selected or used."

## 1. The flicker

**There was no second spawn.** The zone holds exactly one Field Assignment Terminal in
Thayd (Creature2 44699, world 51, at 3981.695 / -788.0865 / -2412.259, from the retail
capture; checked by starting a world 51 instance and listing every unit within 8 m: the
terminal, a Landing Zone Dockhand and a Thayd Guardsman). No designed spawn is anywhere
near it, and the object-spawn copy of the capture is already folded into the creature
spawn by `Zone.Creatures.collectables/1`.

**The cause is the world file's own prop.** The capture (NexusForever
`entity.ActivePropId`) records `4435923` for this terminal. In retail the terminal is a
prop in the client's world data, and the server's unit is bound to it with
`ServerEntityCreate`'s *WorldPlacement* (type 1: ActivePropId 64 bits, SocketId 14 bits;
NexusForever writes it for every entity with an ActivePropId or WorldSocketId). The
importer read the column but `creature_spawns.json` never carried it, and our packet
always wrote WorldPlacement type 0 ("none"). The client therefore drew the prop from the
world file and, on top of it, the unit's model: two terminals in one place, flickering,
and the thing under the cursor was the prop, which is not a selectable unit.

This is the best reading of the evidence, not something seen in the client yet: the
capture has the column, retail sent the placement, and a model drawn twice in the same
spot is what a missing placement would do. The client-test issue asks the user to
confirm.

**It was not only the terminal.** 4,276 of the 78,031 captured entities have an
ActivePropId (2,961 Simple objects, 631 NonPlayer units, 170 doors, 155 platforms, 119
Simple collidables, 97 mailboxes, 58 collectables, 44 Transmat Terminals, 37 instance
portals, 4 turrets); 1,576 of them are in Alizar (world 51) alone. Mailboxes and Transmat
Terminals in the cities were affected the same way, which fits the earlier reports about
Transmat Terminals ("terminal arrival height", #365/#390).

**Fix.**
* `tools/spawn_importer/add_active_props.py` adds `active_prop_id` (only where the capture
  had one) to `creature_spawns.json`: 7,342 entries (creature and object lists overlap).
  Matching is by world, creature, entity type and position against the SQL in
  `tools/spawn_importer/nexusforever_sql`; every entry matched. The importer
  (`nexusforever_converter.py`) emits the field from now on.
* `ServerEntityCreate` has an `active_prop_id` field (`from_creature/1` takes it from the
  spawn) and writes WorldPlacement type 1 when it is set. Oracle test: the client reads
  the packet to the last bit, rejects a truncated one, and the packet is exactly 77 bits
  longer than one without a placement (3 bits against 2 + 64 + 14).
* Illium's Field Assignment Terminal (44700) has no ActivePropId in its capture (that
  block of the SQL predates the column), so it is still sent without a placement. If the
  Dominion terminal also stands on a world prop it will flicker the same way; the id would
  have to come from a newer capture. Logged in `docs/design/designed-values.md`.

## 2. Duplicates in the data (the check the report asked for)

`BezgelorWorld.Zone.SpawnOverlap` finds two spawns of one creature at one spot: a designed
spawn within 1 m of a spawn of the same creature in the world data, or two captures of the
same creature and entity type within 5 cm. `test/semantics/spawn_overlap_test.exs` runs it
over every world's spawn list as the zone builds it (captures, the object spawns that
become units, designed spawns), so a future designed spawn on a captured one fails a
test. `Creatures.load_world_spawns` also drops and logs such a spawn at load.

Found, across all 13 worlds with spawn data:

* **designed on captured: 0.** The 25 chain-quest NPCs and the vendor and teleporter work
  did not duplicate anything. (Six designed spawns sit 0 to 0.6 m from a captured *object*
  of entity type 9, which the zone does not spawn, so they are not doubled.)
* **captured twice: 4 pairs**, all in NexusForever's tutorial worlds: creature 71468 and
  71628 in world 3404, and two units of 73690 in world 3460. Same position, same stats,
  same spline: one unit captured twice. Removed from the data; the importer drops such
  twins from now on.
* 156 captured pairs 0.5 m apart (for example creature 16623, 0.5 m apart vertically) are
  separate units and stay.

## 3. What the terminal is

Creature2 44699 (Exile) and 44700 (Dominion): "Field Assignment Terminal", creation type
10 (Simple), archetype 29 (object), faction 171 / 170, interaction context
GenericStringGroups 77 ("Access %s"), default greeting "This terminal lists various job
postings across the surface of Nexus and its surrounding planetary regions." It is a
**quest-giver terminal**, not a window: no activate spell, no contracts, no board UI.
`questIdGiven00` and `01` hold its postings:

| Terminal | Quest | Title | Level | Sends you to |
|---|---|---|---|---|
| 44699 Exile (Thayd) | 8730 | Report to Walker's Landing | 26 | Farside (world 1421), Researcher Dunfield (38561) |
| 44699 Exile | 9295 | The Crimson Dreg Threat | 49 | Crimson Badlands (world 2997), Lila Redkill (35965) |
| 44700 Dominion (Illium) | 8731 | Report to Virtue's Landing | 26 | Farside, Researcher Vibius (38566) |
| 44700 Dominion | 9294 | The Crimson Dreg Threat | 49 | Crimson Badlands, Pallian Cyreus (35959) |

The quests have no prerequisite quest; each is excluded by a later quest (9462, 9457,
9522, 9521) that takes over once the player has gone. Required level 26 and 49
(`preq_level`); the Exile quests have `questPlayerFactionEnum` 0, the Dominion ones 1.

It is **not** the Contracts board. Contracts (Contract Agent 69999 and the Protostar
Contract Dispenser 69721, which stand about 70 m away in Thayd, at 4049 / -2400) are a different
system: Quest2 periodic groups with `contractTypeEnum`, a `Contracts` UI addon and the
messages `ServerQuestContractGoodQualityChanged` (0x0252) and `ServerQuestPeriodicReset`
(0x0362). Nothing of it is built (issue filed).

## 4. What works now

* The terminal is one unit, bound to its world prop (see 1; to be confirmed in the client).
* Interacting sends `ServerDialogStart` as for any NPC; the client builds the dialog from
  `questIdGiven`, so a level 3 character sees the greeting and no postings.
* From level 26 (Exile or Dominion at their own terminal) the posting is accepted: the
  existing quest log refuses it below the level, from the other faction, or without the
  terminal in view (`test/quest/field_assignment_test.exs`).
* **Not completable yet.** The postings end with "talk to <researcher>" in Farside (world
  1421) and the Crimson Badlands (world 2997); neither world has spawn data, so the
  receivers (38561, 38566, 35959, 35965) do not exist. Issue filed. No player Help text
  is added until a posting can be finished.

## Client test checklist

Exile Warrior "Tester".

1. `/c teleport coordinates 3975 -788 -2405 51` (in front of the terminal; the Landing Zone
   Dockhand and a Thayd Guardsman stand next to it). Expected: one terminal, no flicker;
   it highlights when you hover over it and can be selected.
2. Interact with it. Expected: the dialog with "This terminal lists various job postings
   across the surface of Nexus and its surrounding planetary regions." and no quest
   (you are level 3).
3. `/c character level 26`. Interact again. Expected: "Report to Walker's Landing" is
   offered, and accepting it puts it in the quest log.
4. Look at the other Thayd fixtures: the Transmat Terminal and the mailboxes. Expected:
   no flicker, still usable (they now carry the same placement).
5. Optional, Dominion character: the Illium terminal (`/c teleport location` to its
   WorldLocation, or walk there) may still flicker; report if it does.
6. Report anything that is now missing or misplaced that was there before (the prop
   replacement could, in principle, hide something the unit does not draw).
