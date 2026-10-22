# Instanced maps (F4), one instance data format (F4b), idempotent world entry (F7), 2026-10-11

Wave C's foundations. Dungeons, expeditions and raids get one zone instance
per group or player, created on demand and torn down when empty, with map
locks, lockouts and resets; the instance research is in one format; and the
world-entry path is one idempotent sequence used by login, teleports and
instance transfers.

## Evidence

| Source | What it gave |
|---|---|
| NF `Map/Instance/*` (`InstancedMap`, `ContentInstancedMap`, `ResidenceInstancedMap`, `MapInstance`), `MapFactory`, `MapManager` | Kinds by World.tbl type (MiniDungeon 1, Adventure 6, Dungeon 11 content instances; Pvp 3; Residence 5 / Community 2); instances keyed by a lock's instance id; per-character creation limit (MaxInstances 10/hour); the 600 s empty-unload timer and its unload state machine; players removed on unload go to a return position (NF: TODO, returns null outside matches); per-instance map scripts filtered by world id. |
| NF `Map/Lock/*` | `MapLock` (instance id, type Solo/Group/Match/Raid/Residence, world, characters). In memory only: loading is a TODO, the group lock is a TODO, nothing expires. |
| NF network models (`Message/Model/Instance/*`) | The instance family's messages, none handled. NF's HideGameModeDialog, ResetFailed and RestrictedDialog have no payload; the client reads a u32 (we send it). |
| Client decompile (`ghidra/decomp/msgs/0x0164_*`, `0x00f1`, `0x0689`, handler 0x3b67e0, Lua table builder 0x4259d0) | Exact layouts (see "Packets"); **ServerShowInstanceGameModeDialog's Difficulty is a bitmask** (1 Normal, 2 Veteran; NF types it as an enum); ServerInstanceSettings' three flag bits; the pending-removal countdown is the client's own (GameFormula 1123) and its expiry only closes the window, so the server must teleport. |
| Lua UI (`InstanceSettings.lua/.xml`, `GroupFrame/GroupDisplay*.lua`, `MiniMap.lua`, LuaDocData) | What the dialog shows (difficulty radios, prime dropdown capped by MaxPrimeLevelGroup, rally toggle, the "existing instance" panel with Reset); `/resetinstances` from the group frame (leader only, outside an instance); `/raidinfo` printing each lockout; `PendingWorldRemovalWarning` with a Leave button; "(Veteran)/(Prime)/(Rallied)" on the minimap. |
| Client tables | World.tbl (type, prime level columns), InstancePortal.tbl (241 portals: name, level range, completion time, type 0..3), Creature2.instancePortalId (264 portal units), WorldLocation2 entrances. |
| NF world database (`creature_spawns.json`) | Instance portal entities (entity type 14) in the open worlds (Stormtalon's Lair's 23700 in Galeras), and Evil from the Ether's 222 creature + 172 object spawns, map entrance WorldLocation2 50210. |
| Research (`docs/dungeons`, `docs/raids`, `docs/world-bosses`) | Per instance: kind, group size, lockout ("weekly, Wednesday 2am PST; any boss or miniboss kill saves" for the raids), entrances, spawns and encounters with labels. |

## Architecture

```
 connection process                         realm                          per world
 ──────────────────                         ─────                          ─────────
 CharacterSelect ─ Instances.login_spawn ─┐
 Teleport.teleport_to ─ Instances.destination ──► Instances.Manager ──start──► Zone.InstanceSupervisor
 WorldEntryHandler ─ Instances.entered ───┘      (Directory: instances,         └ Zone.WorldSupervisor {world}
 Connection.leave_world ─ logged_out             bindings, removals,              └ Zone.Instance {world, id}
 InstanceHandler (dialog, resets, raidinfo)      lockouts via BezgelorDb)            Zone.InstanceHooks (spawns,
 NpcHandler (portal interaction)                 1 s tick: reservations,              encounter kills) ──cast──► Manager
                                                 group checks, removals, unloads
```

* **`BezgelorWorld.Instances`** (connection side): `destination/2` (which
  instance a teleport goes to), `login_spawn/2`, `track_return/3`,
  `exit_instance/2`, the portal and dialog flow, resets, `/raidinfo`, leaving a
  pending removal, the GM/admin entry points.
* **`Instances.Directory`** (pure): instances, bindings (map locks), occupancy,
  reservations, creation limits, resets, group checks, pending removals. Unit
  tested (21 tests).
* **`Instances.Manager`** (one GenServer for the realm, like Group.Manager):
  holds the Directory, starts and stops zone instances, monitors occupants'
  connections, saves lockouts, runs the 1 s tick. It never calls a zone; zones
  and connections cast to it. Teleporting a player out is sent to the player's
  connection as `{:run, ...}`. After a crash it **adopts** the running
  instanced zones (their `info` carries the instance metadata and occupants),
  so nothing is orphaned.
* **`Instances.Rules`** (pure): kinds, group size, lockout periods and reset
  times, client settings, the dialog fields, portal levels, timers.
* **Process tree**: `Zone.InstanceSupervisor` now supervises one
  `Zone.WorldSupervisor` per running world (`WorldRegistry`), each with that
  world's `Zone.Instance` processes. A crashing instance can only take down its
  world's supervisor (temporary; the next entry starts it again). Stopping a
  world's last instance stops its supervisor. Instances stay keyed `{world_id,
  instance_id}` (1 = open world), so every handler that addresses the zone with
  `session_data[:instance_id]` works unchanged.
* **Zone side** (`Zone.InstanceHooks`, two one-line hooks in `instance.ex`):
  spawns per instance (the research's `spawns` at the instance's difficulty,
  else the world's capture; saved encounters' bosses left out), and encounter
  kills cast to the Manager. `info` reports the instance metadata.
* **Scripting**: map scripts bind to a world id and run once per instance with
  their own state; `Script.Context.instance/1` gives a script its instance
  (kind, owner, difficulty, prime level, defeated). Evil from the Ether's NF map
  script is ported (`Scripts.EvilFromTheEther`: public event 781 per instance).
* **Data**: `BezgelorData.Instances` (F4b, below). The research's
  `open_world_portal`/`exit_portal` entrances are the portal index.
* **Persistence** (`BezgelorDb.Instances`, reversible migration):
  `instance_lockouts` (character, world, difficulty, saved instance, prime
  level, encounters, expiry) and `character_instance_returns` (return location,
  the instance logged out in).
* **GitHub #54**: open worlds still start at boot (their world bosses and
  events live in the zone process); instanced worlds start only on entry and
  stop when empty, so the boot no longer starts Evil from the Ether.

### Flows

* **Enter**: portal (ClientEntityInteract type 0x24 on a portal unit: exit
  portals take you out, type 0 opens the game mode dialog, others transport in;
  the dialog's Enter is ClientSetInstanceSettings), `!instance enter`, the admin
  portal, a script's `{:teleport, ...}` into an instanced world, or a GM
  `!teleport` into one. `Teleport.teleport_to/2` asks `Instances.destination/2`:
  the Manager picks the group's (or the player's) instance for the world and
  difficulty, honouring a lockout, the group size and the creation limit, and
  reserves a place. Entering from the open world stores the return location.
* **Re-entry**: a teleport within the instance stays in it; a second
  ClientEnteredWorld replaces the registration.
* **Leave**: exit portal, `!instance leave`, a GM/portal reset, the end of a
  pending removal → teleport to the return location (forgotten on arrival in
  the open world).
* **Logout inside**: the instance logged out in is recorded; a relog within
  30 min puts the player back if the instance runs and they may enter it,
  otherwise at the return location. Disconnects are noticed through the
  connection monitor.
* **Group checks**: every second, players in a group instance who are no
  longer in its group get ServerPendingWorldRemoval (reason GroupMembership);
  after 30 s (GameFormula 1123) they are teleported out; rejoining cancels
  (ServerPendingWorldRemovalCancel); the warning's Leave button
  (ClientLeavePendingRemovalInstance) leaves at once.
* **Locks and lockouts**: bindings last while the instance does. In a world
  with a lockout (raids: weekly), an encounter boss's death saves every player
  inside to that instance until the reset (Wednesday 10:00 UTC); a saved player
  can only enter that instance (InstanceDifferentSavedInstance otherwise), and
  an unloaded saved instance comes back with the same id and without its
  defeated bosses. `/raidinfo` lists the saves.
* **Resets**: `/resetinstances` (group leader, or a player outside a group)
  and the dialog's Reset reset bound instances nobody is in; a GM reset sends
  everyone inside to their return locations and can clear the lockouts.
* **Unload**: an instance with nobody in it or loading into it unloads after
  600 s (NF); its bindings go with it.

## F7: world entry

* **One place for the login packets**: `BezgelorProtocol.MapEntry` (NF
  `OnAddToMap` + `SendPacketsAfterAddToMap`), now also carrying the instance's
  settings in ServerInstanceSettings.
* **The first ServerEntityCreate is right**: MapEntry computes the player's
  BaseHealth with `PlayerProperties` (class, level, the equipped items it has
  already loaded) and the packet carries it at full health; the 200 + 50 ×
  level placeholder is only a fallback. Other players' views of a player use the
  zone's current health too.
* **One idempotent world-entry path** (`WorldEntryHandler`, rewritten): leaves
  any other zone it is still in (`:zone_key`), replaces the session
  registrations, keeps the progression tracker, re-sends achievements and the
  inbox (no chime on re-entry, NF parity), joins the zone instance MapEntry
  chose, tells the Manager, sends creatures, the quest log and
  ServerPlayerEnteredWorld. It no longer repeats the player's own
  ServerEntityCreate (the map entry sent it; NF sends it once).
* What re-entry no longer duplicates or misses: zone registration
  (`drop_player(:reenter)`/`leave_other_zone`), WorldManager session
  (replaced), presence (same connection → "moved", not a new login), the
  progression tracker (one per character), mail (whole inbox again, so a
  client that reset its mail data after ServerChangeWorld has it), creature
  view (cleared on leave), triggers, instance occupancy (left on teleport and
  logout), return location (tracked per transfer).

## F4b: one instance data format

`bezgelor.instance.v2`, documented in docs/dungeons/README.md ("Data format
v2"). Every file in `priv/data/instances/` is v2; the world bosses share
`world-bosses.json` under `instances[]`. Labels are `source` (derived,
reference, guess) plus `basis`, on every spawn, entrance and ability
(`BezgelorData.Instances.validate/1`, tested). `script` blocks are untouched
(Kraggar's moved to his `encounters[0]`). `tools/research/instance_v2.py`
converts the old shapes; `dungeons/gen_json.py`, `gen_raid.py`, `gen_wb.py`
(keeping hand-written scripts on regeneration), `overlay.py` and `wb_ref.py`
emit v2. `BezgelorWorld.Script.EncounterSpec` reads the scripts through the
loader. A new file, `evil-from-the-ether.json`, describes the expedition
(world spawns, entrance WL2 50210, portals 70993 in / 70992 out, its two
bosses).

## Packets (all oracle-tested: accepted whole, rejected when cut short)

| Message | Fields | Test |
|---|---|---|
| ServerInstanceSettings 0x00F1 | Difficulty 2, PrimeLevel u32, Flags 8, interval u32 (now with the instance's values) | `client_oracle/instance_packets_test.exs` |
| ServerShowInstanceGameModeDialog 0x0164 | portal u32, Difficulty **mask** 2, Parameters 11, ExistingDifficulty 2, MaxPrimeWorld 8, MaxPrimeGroup 8, ScalingLevel 8, ExistingScaling 1, ExistingPrime 8, IsRaid 1, PrimeAllowed 1 | same (two cases, portal id found in the unpacked struct) |
| ServerHideInstanceGameModeDialog 0x00D3 | u32 (ignored by the client) | same |
| ServerInstanceResetResult 0x0155 | world 15, success 1 | same |
| ServerInstanceResetFailed 0x0154 | u32 | same |
| ServerPendingWorldRemoval 0x0689 | reason 3 | same; e2e |
| ServerPendingWorldRemovalCancel 0x0688 | none | same |
| ServerRaidInfoResponse 0x071A | count u32; per save u64 id, world 15, u64 expiry, f32 days, u32 prime | same (0 and 2 saves); e2e |
| ServerEntityCreate, InstancePortal (entity type 14) | CreatureId 18, RemainingTimeMs 32, no unit stats | same |
| Client: SetInstanceSettings 0x0163, ClosedInstanceSettings 0x00D2, ResetSingleInstance 0x0153, ResetInstances 0x07B4, RaidInfoRequest 0x0719, LeavePendingRemovalInstance 0x057C | readers from the pack layouts | same |

## Admin surface

* **Zone Instances page** (`/admin/instances`): the running zone instances (as
  before) plus an **Instanced maps** table: world, instance, kind, difficulty
  (and prime), the map lock's owner (group and leader, or player), players
  inside (count / size, "empty Ns"), characters saved to it, defeated
  encounters; **Reset** and **Reset + lockouts** (`instances.close`, audited
  `instance.reset`); a **Teleport player into instance** form (online character,
  world, optional instance, difficulty; `characters.teleport`, audited
  `instance.teleport_player`).
* **Character page, Instances tab** (`CharacterInstancesComponent`): the
  instance the character is in, its return location (and the instance it
  logged out in), its lockouts (world, difficulty, saved instance, encounters,
  reset time) with **Reset** (`instances.reset_lockouts`, audited
  `character.lockout_reset`); read only without the permission.
* **Player view**: the same tab on the player's own character page, read only
  (their `/raidinfo`).
* LiveView tests: `instances_live_test.exs` (5), `character_instances_test.exs` (3).

## GM commands

`!instance enter <worldId> [normal|veteran] [prime]`, `!instance join
<worldId> <instanceId>`, `!instance leave`, `!instance reset [all|<worldId>]`,
`!instance kill` (GM reset of the instance you're in), `!instance list`,
`!instance info` (where you are, your lockouts). `!teleport coordinates ...
<instanced world>` also creates or joins your instance.

## Observability

`[Instance]` logs (info: created, entered, left, unloaded, reset, saved,
removal; warning: refusals with the reason, unknown portals, adoption);
telemetry `[:bezgelor, :instance, :created | :entered | :left | :unloaded |
:refused | :reset | :lockout | :lockout_reset | :removal]`.

## Measured

* An Evil from the Ether instance (226 creatures) is **587 KiB** (zone process
  after GC); its world supervisor a few KiB more.
* Eleven instances created and unloaded leave no processes (the world
  supervisor stops with its last instance); `instance_flow_test.exs`.

## Tests

* `apps/bezgelor_world/test/instances/directory_test.exs` (21): locks shared by
  a group / separate per player, difficulties, numbering above saved ids,
  lockouts (same instance recreated with its defeated encounters,
  different-saved-instance refusal), full instance, creation limit, GM join,
  unload clock, reservation expiry, resets (in use / reset / scoped), pending
  removal start/cancel/run out/leave now, rules (kinds, reset times, settings,
  dialog mask, portal levels, GameFormula 1123).
* `test/instances/instance_flow_test.exs` (6, database): enter Evil from the
  Ether by GM command (own spawns, entrance, settings, return location), re-entry,
  teleport within, leave, unload leaving nothing; relog inside and after a GM
  reset; a GM reset sends a player out; resets in use / done / new instance;
  a raid boss kill saves the player (weekly, Wednesday), `/raidinfo`, the saved
  instance comes back without the boss; memory and leaks.
* `test/travel/world_entry_test.exs` (2, F7): real max health in the first
  ServerEntityCreate; entering twice and teleporting leave one registration and
  no repeated self ServerEntityCreate.
* `apps/bezgelor_data/test/bezgelor_data/instance_data_test.exs` (5, F4b).
* `test/e2e/instance_session_test.exs` (1, three headless clients): a group
  shares an instance, a solo player gets its own; leaving the group inside
  (pending removal, Leave now), leaving by command, `/raidinfo`.
* Oracle: `apps/bezgelor_protocol/test/client_oracle/instance_packets_test.exs` (14).
* Portal: the two LiveView files above.
* Updated: `mail/service_test.exs` (re-entry sends the inbox again without the
  chime).

## Open questions (need the client)

1. **Portal interaction type.** We take ClientEntityInteract with
   InteractionType 0x24 (NF's `InstancePortal`) on a portal unit. Check that
   right-clicking Stormtalon's Lair's portal in Galeras sends that (the log
   shows `[Instance] ... portal` lines either way).
   *Answered from the client (2026-10-21):* it sends nothing. The client gives a
   unit its InstancePortal activation only for a portal row of type 1 or 3
   (WildStar64.exe 0x140479d06), and that activation's handler (0x14039d4a0)
   casts the unit's activate spell or sends ClientActivateUnit, never
   ClientEntityInteract. Stormtalon's In and Out portals (types 0 and 2) are
   walked into: `BezgelorWorld.Zone.PortalPads` (docs/design/designed-values.md,
   "Instanced maps"). Clicks on type 1 and 3 portals are still open.
2. **Mail after a teleport.** We re-send the inbox on every map entry (NF
   does); check the mail window after a teleport has each mail once.
3. **Dialog behaviour**: whether the game mode dialog closes by itself on
   Enter (we don't send ServerHideInstanceGameModeDialog on success), and
   whether Prime levels show for Stormtalon's Lair (primeLevelMax 15).
4. **Portal destinations** for portals outside the research data (ships between
   zones, quest micro-instances) are unknown: they're refused with
   InstanceNotFound.
5. ~~Event phases of Evil from the Ether aren't imported~~ Done with the group
   finder (docs/research/2026-10-11-matching.md): the ship fills phase by phase.
6. **Level scaling** (rally, veteran) is flagged to the client but not applied
   to stats yet.

## Client test checklist

Tester (Exile Warrior, level 3, Northern Wilds). GM commands are on in dev.

1. **Log in.** Your health bar shows its real maximum from the first frame (no
   jump after loading). Note the number; `!character level 25` then relog: the
   bar's maximum is right immediately.
2. **Teleport within the zone** (`!tele coordinates 4160 -724 -5383`): one
   loading screen, you land, nothing duplicated (one nameplate, one mail list
   entry per mail if you have mail: open a mailbox).
3. **Enter an expedition by command**: `!character level 23`, then
   `!instance enter 3404`. Loading screen into Evil from the Ether's ship;
   you stand at the entrance near the "Return to Nexus" portal; creatures are
   on board (only the entrance crew at first: the rest of the ship appears as the
   event's objectives open, see the matching research doc). `!instance info` says "In instance
   3404/N (expedition)". The admin portal's Zone Instances page shows the
   instance with you as owner.
4. **Fight**: kill a Ravenous Crewman; find Security Chief Kondovich, target
   him and type `!script damage 100` (kills the target). Log: `[Instance] ...
   encounter kondovich defeated`.
5. **Leave by the exit portal**: right-click the "Return to Nexus" portal (unit
   70992) next to the entrance: you load back into Northern Wilds where you
   typed the command. (If nothing happens, note what the log says for the
   portal: open question 1.)
6. **Relog inside**: `!instance enter 3404` again (same instance if within 10
   min: the bosses you killed stay dead), log out to character select, log back
   in: you are on the ship again. `!instance leave`: back in Northern Wilds.
7. **Reset**: `/resetinstances` in chat (or `!instance reset`): a system
   message / reset result; `!instance enter 3404` now gives a fresh instance
   (Kondovich alive, `!instance info` shows a new number).
8. **Group** (needs a second account): group up, both `!instance enter 3404`:
   the same ship, you see each other. The second player leaves the group: a
   "you will be removed from the instance" window with a 30 s countdown and a
   Leave button; press Leave: back in Northern Wilds. A third, ungrouped
   player entering gets their own ship.
9. **A dungeon portal**: `!character level 20`, `!tele coordinates 5590 -997 -1780 51`
   (Galeras, Stormtalon's Lair's portal), right-click the portal: the instance
   settings window opens (Normal / Veteran or Prime, prime levels up to 15).
   Pick Normal, Enter: you load into Stormtalon's Lair at its start. Re-open
   the window from outside later: an "existing instance" panel shows with a
   Reset button. (Open question 3.)
10. **Raid lockout**: `!character level 50`, `!instance enter 1462 veteran`
    (Genetic Archives), find Experiment X-89 (`!tele coordinates -1140 -111 -515`,
    he stands at the first boss room's anchor), target him and `!script damage 100`. Type `/raidinfo`: a System line for Genetic Archives
    with an expiry next Wednesday. `!instance leave`, `!instance enter 1462
    veteran`: the same instance number, X-89 not there. The admin portal's
    character page, Instances tab, lists the lockout; Reset removes it.
11. **Admin portal**: Zone Instances: Reset an instance someone is in: they are
    sent back to the open world. "Teleport player into instance" with your
    character id and world 3404 sends you onto the ship.
