# Zone scripting layer (F3), 2026-10-11

Master plan foundation F3: the layer that public events, challenges,
holdouts, cinematics, the tutorial, expeditions, PvP maps and boss encounters
are written on. Built on NexusForever's `NexusForever.Script` design, done the
Elixir way, and proven with NF's map scripts (zone intro cinematics, the
tutorial) and one encounter end to end: **Kraggar the Earth-Render**, world
boss of Algoroc.

## Evidence

| Source | What it gave |
|---|---|
| NF `NexusForever.Script` (`Template/*.cs`) | The script types (map, instanced/content/PvP map, player, non-player, unit, quest, spell, public event, grid entity), the hooks, owner-id and creature-id filters (`ScriptFilterOwnerId`, `ScriptFilterCreatureId`), the per-script event queue (`ScriptEventManager`), exceptions logged per invoke (`ScriptCollection.Invoke`). |
| NF scripts | `NorthernWildsMapScript` (426, quest 3480), `EverstarGroveMapScript` (990, 6296), `CrimsonIsleMapScript` (870, 5593), `LevianBayMapScript` (1387, 6780), `TutorialMapScript` (3460), `CombatAI` (threat hooks -> SelectTarget; Update is a TODO), `SplineAI`. Expedition scripts are map -> public event only. |
| NF cinematics | `CinematicBase.StartPlayback` order, `Actor`, `Camera`, `Transition`, `VisualEffect`, `ActorVisibility`, `FlagsKeyframe`, `GlobalCinematicManager` ids, `CinematicManager` queue + `ClientCinematicState`. The five cinematics (Northern Wilds, Everstar Grove, Crimson Isle, Levian Bay, novice tutorial) from retail captures. |
| NF `Spell.Cast` | Non-player casters' telegraphs are placed when the cast starts and sent in ServerSpellStart. |
| Client decompile (`docs/community/protocol/messages.json`) | Every cinematic message's bit layout (0x0210-0x0232, 0x0720), ServerEntityFaction, door entity model (EntityType 4, DoorEntityModel = creature id 18 bits). |
| Client oracle | Every server packet below accepted whole and refused cut short; values found in the client's unpacked struct. |
| `docs/world-bosses/kraggar.md`, `world-bosses.json` | Public event 169 and its objectives (506 kill, 507 "is reforming!" 120 s), the boss anchor WorldLocation2 20146, the Spell4 kit with telegraphs, the four "Earthquake Phase 1-4" spells. |

The earlier cinematic packet modules in bezgelor were invented (actor and
visual effect positions carried a rotation quaternion the client doesn't
read; ServerCinematicText had a 32-bit text id where the client reads 21+1
bits) and the world-entry cinematic hook was disabled because cinematics
"stalled the loading screen". Both are deleted.

## Architecture

```
            zone event (enter, damage, tick, quest change, ...)
                                │ one line in Zone.Instance
                                ▼
 Zone.ScriptHooks ── finds instances ──► Zone.Scripts (per zone: instances,
   │  builds Script.Context               timers, errors, log, cinematic
   │                                      queues, public event records)
   ▼
 Scripts.invoke(key, hook, args)  ── try/catch, telemetry ──► module.hook(args..., ctx)
                                                                 │ pure
   ◄──────────────────────── actions ────────────────────────────┘
   │
 ScriptHooks.apply_action  ── packets, creature state, timers, cinematics,
   │                           public events, nested hooks (depth <= 8)
   └─ effect(state, …) back into Zone.Instance for its own machinery:
      creature/player casts, introduce a creature, quest progress, damage
```

* **Scripts are modules** that `use BezgelorWorld.Script, <binding>`
  (`map:`, `creature:`, `quest:`, `spell:`, `public_event:`, `player: :all`),
  under `BezgelorWorld.Scripts.*`, found at first use by
  `BezgelorWorld.Script.Registry` (index in `:persistent_term`). Data-driven
  encounters bind the generic `Script.Encounter` from `script` blocks in the
  instance JSON.
* **They run inside the zone process** as pure callbacks: arguments plus a
  `Script.Context` (own state, owner, args, read-only queries on the zone), and
  they return actions. No script touches zone state or sends packets itself.
* **Instances** are keyed `{:map, module, slug}`, `{:creature, guid,
  module}`, `{:player, module}`, `{:quest, id, module}`, `{:spell, id,
  module}`, `{:public_event, id, module}`. Map, player, quest and spell scripts
  load with the zone; creature scripts attach to static spawns with a bound
  Creature2 id and to script spawns; public event scripts load when the event
  starts and unload when it completes.
* **Timers** are zone timers (`Process.send_after` with a per-instance token,
  so cancelled or replaced timers are ignored), cancelled on unload.
* **Containment**: an exception, throw or exit in a hook or an action is
  caught, logged (`[Script]`), recorded (portal) and counted; 5 failures in
  60 s disable the instance until reload. The zone never crashes for a script
  (tested).
* **Telemetry**: `[:bezgelor, :script, :hook]` (duration, module, hook,
  outcome), `:error`, `:disabled`, `:action` (verb), `:loaded`, `:unloaded`,
  `:reload`, `:trigger`, `:cinematic`, `:public_event`, and
  `[:bezgelor, :script, :encounter, :phase | :enrage | :reset | :defeated]`.
* **Zone integration**: `Zone.ScriptHooks` holds everything; `instance.ex`
  gained one-line hooks (spawns loaded, enter, leave/disconnect, drop, death,
  zone change, creature tick, creature damage, quest log change, spell success,
  script timer, reload, the `{:scripts, request}` call and the cinematic state
  cast) and a five-clause `script_effect/2`.

### NF hooks and ours

| NF | bezgelor | Where it fires |
|---|---|---|
| IScript.OnLoad / OnUnload | `on_load(ctx)` (returns the initial state) / `on_unload` | instance load / unload |
| IUpdate.Update | `update(elapsed_ms, ctx)` | each 250 ms creature tick (only modules that define it) |
| IMapScript.OnAddToMap / OnRemoveFromMap | `on_add_to_map(entity, ctx)` / `on_remove_from_map` | players entering/leaving, script spawns |
| IWorldEntityScript.OnEnterZone | `on_enter_zone(player, world_zone_id, ctx)` (map and player) | ClientZoneChange |
| IGridEntityScript.OnEnterRange / OnExitRange | `on_enter_range(player, ctx)` / `on_exit_range` | creature scripts declaring `range:` |
| IPlayerScript.OnLogin / OnLogout | `on_login` / `on_logout` | entry without a pending teleport / leave or disconnect |
| IUnitScript.OnThreatAddTarget / RemoveTarget | `on_threat_add` / `on_threat_remove` | threat table changes of a creature in combat |
| (CombatAI) | `on_enter_combat(target)`, `on_evade`, `on_reset`, `on_damaged(attacker, amount)`, `on_death(killer)` | AI transitions, the zone's damage path |
| (none) | map `on_unit_death(unit, killer)` | any creature or player death |
| IQuestScript.OnQuestStateChange / OnObjectiveUpdate | `on_quest_state_change(player, quest, new, old)` / `on_objective_update(player, quest, index, progress)` | the player's quest log changing |
| ISpellScript (no hooks) | `on_cast(caster, spell4_id, targets)` | a player's cast executing |
| IPublicEventScript.* | `on_public_event_status`, `on_public_event_phase`, `on_objective_status`, `on_vote_finished`, `on_match_state`, `on_add_to_map`, `on_remove_from_map` | the public event record |
| IMapScript.OnPublicEventFinish, IContentMapScript.OnMatchFinish, IContentPvpMapScript.* | `on_public_event_finish`, `on_match_finish`, `on_pvp_match_state`, `on_pvp_match_finish` | event completion; match hooks wait for F4 matching |
| (none) | `on_timer(name, data)`, `on_signal(name, data)` | script timers; other scripts, GM and portal |

### How a boss takes over its creature

`Zone.CreatureCombat` stays the default AI (threat, top-of-threat target as NF
`CombatAI.SelectTarget`, chase, leash, evade, auto-attacks). A creature script
steers it through creature state the AI honours:

* `{:cast, :self, spell, target}` - the creature faces the target and casts
  through the normal spell pipeline; its telegraphs are placed at cast start
  (ServerSpellStart shows them) and hit at execution; for the cast time and
  channel (`casting_until`) it neither moves nor swings;
* `{:auto_attack, :self, false | [spell ids]}` - no swings, or its own swings;
* `{:set_flags, :self, %{stationary: true, passive: true, invulnerable: true,
  aggro_range: r}}`, `{:set_leash, :self, r}`, `{:fixate, :self, guid, ms}`,
  `{:threat_reset, :self}`, `{:evade, :self}`, `{:set_interrupt_armor,
  :self, n}` (the F2 interrupt armor's base and maximum).

## How to write a script (for later agents)

1. Put the module under `apps/bezgelor_world/lib/bezgelor_world/scripts/`:

   ```elixir
   defmodule BezgelorWorld.Scripts.ThundercallChanneler do
     use BezgelorWorld.Script, creature: [17_173, 34_702]

     @impl true
     def on_load(_ctx), do: {[{:set_flags, :self, %{invulnerable: true, stationary: true}}], %{}}

     @impl true
     def on_signal(:barrier_down, _data, _ctx),
       do: [{:set_flags, :self, %{invulnerable: false}}, {:yell, :self, "The barrier falls!"}]

     @impl true
     def on_death(_killer, ctx),
       do: [{:spawn, 36_598, {:around, :self, 8.0}, count: 2, tag: :wisps, aggro: true},
            {:signal, :map, :channeler_down, ctx.owner}]
   end
   ```

2. Return `:ok`, a list of actions, or `{actions, new_state}`. Read the zone
   only through `BezgelorWorld.Script.Context` (`owner/1`, `players/1`,
   `players_in_range/3`, `creatures/2`, `quest_state/3`, `spawned/2`,
   `threat/1`). Use timers (`{:timer, name, ms}` -> `on_timer/3`), not
   `update/2`, for anything periodic.
3. A boss whose fight is phases and timed abilities needs no module: add a
   `script` block to its encounter in the instance JSON
   (`BezgelorWorld.Script.EncounterSpec` documents the format; Kraggar's in
   `world-bosses.json` is the example; the five expedition bosses' in
   `evil-from-the-ether.json` and `outpost-m-13.json` are the second, see
   `2026-10-11-matching.md` "Boss encounters": text ids and lists, adds with a
   faction and level, hazards cast from a spawned creature, difficulty maps of
   creature ids) and label it like the rest of the research. Bespoke mechanics go
   in a module that listens to the encounter's signals or replaces it.
4. Test it with `BezgelorWorld.ScriptCase` (`apps/bezgelor_world/test/support/script_case.ex`):
   `start_zone(scripts: [{:creature, [id], Module, args}])`, `connection/0`,
   `enter/3`, `trigger/4`, `assert_action/2`, `await_packet/1` (every packet
   is checked by the client oracle), `script_state/2`, `public_events/1`.
   See `test/bezgelor_world/script/kraggar_test.exs`.
5. Add any value you chose to `docs/design/designed-values.md` ("Zone
   scripting (F3) and encounters").

## Action vocabulary

The full reference is the `BezgelorWorld.Script.Actions` moduledoc. Unit
references: `:self`, a guid, `:target`, `{:spawned, tag}`, `{:creature_id,
id}`, `:players`, `{:players_in_range, r}`.

| Area | Actions | Client packets |
|---|---|---|
| Talk | `{:say, who, text}`, `{:yell, …}`, `{:whisper, who, player, text}`, `{:emote, who, emote_id}`; text may be `{:text_id, id}` | ServerChat NPCSay 20 (155 u), NPCYell 21 (310 u), NPCWhisper 22; ServerEmote |
| Creatures | `{:spawn, id, where, opts}` (`tag`, `count`, `yaw`, `faction`, `level`, `aggro`, `door`), `{:despawn, who}`, `{:cast, who, spell, target}`, `{:apply_aura, who, spell}`, `{:move_to, who, pos[, speed]}`, `{:patrol, who, points, opts}`, `{:stop, who}`, `{:hold, who, ms}` | ServerEntityCreate (EntityType 0 or 4), ServerEntityDestroy, the spell pipeline's packets, ServerEntityCommand |
| State | `{:set_faction, who, f}`, `{:set_flags, who, map}`, `{:set_leash, who, r}`, `{:auto_attack, who, x}`, `{:set_interrupt_armor, who, n}`, `{:fixate, who, t, ms}`, `{:threat_reset, who}`, `{:evade, who}`, `{:set_health, who, n | {:pct, p}}`, `{:kill, who}` | ServerEntityFaction, ServerEntityStatUpdateInteger (stat 21), ServerEntityHealthUpdate |
| Doors | `{:door, who, :open | :close}` | ServerEntityStandState State1 (4) / State0 (3) |
| Players, quests | `{:advance_objective, player, objective, n}`, `{:quest_objective, player, type, data, n}`, `{:teleport, player, location}`, `{:cinematic, player, module}` | the quest packets, the teleport sequence, the cinematic family |
| Public events | `{:public_event, :start | :advance | :phase | :complete, …}` | none yet (record + hooks; packets with the public events feature) |
| Phases | `{:set_phase, n}` (encounter phase); `{:world_phase, …}` refused (phasing later) | - |
| Timers, signals | `{:timer, name, ms[, data]}`, `{:cancel_timer, name}`, `{:cancel_timers}`, `{:signal, to, name, data}` | - |
| Other | `{:packet, who, struct}`, `{:log, level, msg}` | any |

## What is ported

* **Cinematics**: the whole client message family, oracle-tested with value
  checks; NF `CinematicBase` as `BezgelorWorld.Cinematic` (pure data ->
  packets) and the five NF cinematics, every packet of each accepted by the
  client; NF's queue (`CinematicManager`) with ClientCinematicState.
* **Map scripts**: Northern Wilds, Everstar Grove, Crimson Isle, Levian Bay
  (intro cinematic when the zone's first quest isn't in the log) and the
  tutorial (world 3460, every entry). NF's TODOs (empowered tower, Crash Site
  objective) stay open.
* **CombatAI hook points**: threat add/remove, enter combat, evade, reset,
  damaged, death on creature scripts; the target selection itself stays in
  `CreatureCombat` (equivalent to NF's SelectTarget).
* **Kraggar** end to end: `WorldBoss` map script (idle -> summon or natural
  respawn -> 120 s arrival -> spawn at WorldLocation2 20146 -> kill: public
  event 169 objective 506, complete, respawn timer; wipe: despawn, "reforming",
  return at full health) and `Encounter` (four phases at 75/50/25% with
  Tectonic Fracture openers and their own quake, nine abilities on timers).
  Abilities, spells and telegraphs are derived; cadences and thresholds are
  labelled guesses in the JSON.

## Packets added or changed (all oracle-tested)

| Packet | Test |
|---|---|
| The 35 server cinematic messages 0x0210-0x0232 (rewritten from the client layouts); ClientCinematicState reader | `apps/bezgelor_protocol/test/client_oracle/cinematic_packets_test.exs` (whole, cut, values); every packet of the five cinematics in `test/bezgelor_world/cinematic_test.exs` |
| ServerEntityCreate for doors (EntityType 4: DoorEntityModel, 101 health, StandState) | `client_oracle/script_packets_test.exs` |
| ServerEntityStandState (door open 4 / closed 3), ServerChat NPCSay/NPCYell/NPCWhisper, ServerEntityStatUpdateInteger stat 21, ServerEntityFaction, ServerEmote from a creature | `client_oracle/script_packets_test.exs` |
| ServerSpellStart now carries a creature cast's telegraph positions | `test/spell/creature_telegraph_test.exs` (oracle), existing `spell_packets_test.exs` |

## Admin surface

`/admin/scripts` (Server > Zone Scripts, `server.view_logs`): scripts loaded
per zone instance (type, owner, timers, state, errors, disabled), a zone's
recent actions, recent errors across zones, every binding (module or JSON
source). **Reload scripts** and **Trigger hook** (a hook and JSON arguments,
`":name"` strings become existing atoms) need `server.reload_data` and are
audited (`scripts.reload`, `scripts.trigger`). Hot reload loads script
modules whose `.beam` changed (after `mix compile`) when the old code can be
purged, re-reads the encounter JSON and tells every zone, which loads newly
bound map scripts, refreshes specs, attaches creature scripts and re-enables
disabled ones; instances keep their state. LiveView tests:
`apps/bezgelor_portal/test/bezgelor_portal_web/live/admin/scripts_live_test.exs`.

GM: `!script list | errors | reload | signal <name> | cinematic <name> | damage <percent>`.

## Tests

* Runtime (`test/bezgelor_world/script/script_runtime_test.exs`): load and
  timers, hooks with the right arguments, crash containment and quarantine,
  unknown actions, spawn/yell/emote/faction/interrupt armor/door/despawn with
  client-checked packets, public events, creature hooks, evade and reset,
  range checks, kill through an action.
* Map scripts (`map_scripts_test.exs`), Kraggar (`kraggar_test.exs`),
  creature telegraphs (`test/spell/creature_telegraph_test.exs`), cinematics
  (`cinematic_test.exs`), e2e over the wire (`test/e2e/script_session_test.exs`:
  the Northern Wilds intro after loading and the queue; Kraggar spawned,
  damaged, casting and entering phase 2 in Algoroc).

## Open questions (need the client)

1. Do zone-entry cinematics play correctly when sent just after
   ServerPlayerEnteredWorld (NF sends them during loading)?
2. Is the cinematic camera, subtitles and the drop pod right in Northern
   Wilds; does the Everstar second camera start at 4.1 s with mode 0?
3. Do creature telegraphs show during the cast (red zones) and face the
   target? Does the boss stand while casting?
4. Door StandState values (State1 = 4 open) need a door in a dungeon to see.
5. Kraggar: are the quakes and Tectonic Fracture animated at their cast; is
   the "is reforming" respawn after a wipe plausible?

## Client test checklist

Tester: Exile Warrior level 3 in Northern Wilds (GM commands on).

**A. Cinematics**
1. `!script cinematic northern_wilds`. Expected: the drop-pod arrival, about
   11 s: a camera flying along a path, two subtitles, then control returns.
   Report: nothing happens, a black screen, the camera stuck, "Unhandled
   network message" in the client log.
2. Straight after, `!script cinematic everstar`, then again while it plays
   `!script cinematic levian`. Expected: each plays only after the previous
   ends. (Scenery from other zones may look wrong here: those cinematics are
   placed in their own worlds.)
3. If you make a new Exile who starts in Northern Wilds: the intro plays by
   itself right after the loading screen.

**B. Kraggar (Algoroc)**
1. `!character level 50`, then `!teleport coordinates 3545 -928 -3314 51`.
2. `!script signal summon`. Expected: "Kraggar the Earth-Render is coming!"
   in chat; 2 minutes later "has arrived!" and Kraggar appears (or use
   `!script signal spawn_now`).
3. Target him and attack. Expected: he fights back; his abilities show cast
   bars and red telegraphs (a wide cone for Pulverize, circles and rings for
   Rock Toss, Earth Surge) that land where they were drawn; he stands still
   while casting.
4. `!script damage 30` (below 75%): he casts Tectonic Fracture, then
   Earthquake and Earth Surge appear. `!script damage 30` again: Mega Quake and
   Boulderdash. Again: Giga Quake and Boulder Collapse. Report casts with no
   animation or telegraph.
5. `!script damage 100`: he dies, "has been defeated!", you gain experience.
6. Wipe: `!script signal spawn_now`, pull him, then run more than 60 units
   away (or die). Expected: he vanishes, "is reforming!", and returns 2
   minutes later at full health.

**C. Portal**: `/admin/scripts` shows WorldBoss(kraggar) and the encounter
in world 51 while you are there, the Northern Wilds script in 426; Trigger
hook `on_signal` with `["summon", null]` on WorldBoss(kraggar) starts the
arrival; Reload scripts reports the reload.
