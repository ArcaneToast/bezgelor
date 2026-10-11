# Portal audit and F1 cleanup (2026-10-10)

Foundation F1 removed the subsystems that were written without the real
protocol; F10 (portal parity) starts here. This doc records what the admin
portal (`apps/bezgelor_portal`, LiveView on port 4000) and
`BezgelorWorld.Portal` showed before, what is real now, and what each page
should become as the features land. **Read the "becomes"
column before adding your admin surface.**

## What F1 removed (summary)

| Area | Removed | Lines |
|---|---|---|
| World handlers | 51 registrations (46 with opcodes the client doesn't have, 5 "pending port"), 16 handler modules, legacy ChatHandler, Middleware | ~5,000 |
| World processes | BuffManager (+shards), TickScheduler, CorpseManager, CombatBroadcaster, CreatureDeath, CombatParticipants, Loot/LootRules, EquipmentDrops, EventManager (one per zone), EventScheduler, dungeon Instance/BossEncounter/LockoutManager, encounter DSL + ~100 boss scripts (13.6k lines), dungeon.generate task, GroupFinder, MythicPlus, DuelManager, pvp/ (4.6k lines), crafting/, gathering/, TradeskillConfig, HarvestNodeManager, GossipManager, Teleport, TutorialTeleports; WorldManager chat delivery | ~32,000 |
| Protocol | 169 files: invented-layout packets for every removed system, the superseded World.ServerChat/ClientChat/ServerChatResult/ServerChatNpc, unused SRP6 game-protocol auth packets and handlers, Validation | ~10,500 |
| Core | CharacterStats, Chat, ChatCommand, Config, Cooldown, Experience, Reputation, Spell, SpellEffect | ~2,500 |
| DB | 18 contexts, 49 schemas and their tests; migration `20261011000000_drop_invented_system_tables` drops the 49 tables (all empty) | ~15,500 |
| Portal | Events page, dungeon instances/lockouts page, maintenance/MOTD/zone restart, mail gifts, guild/tradeskill tabs, unused plugs | ~2,000 |

In total, 68,418 lines were deleted and 2,297 added. 1,352 of the added lines
are the schema dump that the migration's `down/0` replays.

Boot (all five listeners up, measured three times each against a scratch
database): **6.6–7.2 s before, 5.6–5.7 s after**. Zones initialized: 6.3–6.6 s
before, 5.3–5.5 s after. The "51 world handler registrations not wired"
warning is gone. Most of what's left is game data loading (about 5.4 s).

### Kept on purpose

- **AchievementHandler**: it sends the achievement list at login, and its
  checker is what the achievement-triggers work will feed. Achievement title
  grants are logged and skipped until titles are ported.
- **Oracle-tested NF packets that aren't sent yet**: ServerPathMissionActivate,
  ServerPathMissionAdvanced, ServerPathRefresh, ServerFlightPathAdd and Clear,
  ServerBuybackItems, ServerSpellFinish, ServerRewardPropertySet and
  ClientVehicleDisembark. They are real layouts that the coming features will
  use.
- **BezgelorData tables for removed systems** (tradeskills, public events,
  world bosses, instances, Mythic+ affixes, battlegrounds, arenas, warplots,
  housing, titles, loot tables, harvest loot and resource spawns): not
  trimmed. Other agents are adding instance and world boss data right now,
  and loading these tables costs little. Trim each family when its feature is
  rebuilt.
- `accounts.active_title_id` and the `events.*` and `instances.*` permission
  seeds: harmless, and the titles, events and instances features will reuse
  or replace them.
- `Quest.MemoryStore` and `Path.MemoryStore` (test stores) and the
  `bezgelor_dev` tooling.

### Database

The migration was checked before it touched the dev database:

- on a database migrated from scratch: up, then rollback, with the schema
  diffed against the pre-drop one (identical), then up again;
- on a full copy of `bezgelor_dev`.

It was then run on `bezgelor_dev`. All 49 tables had 0 rows. A backup taken
just before is at
`~/bezgelor-backups/bezgelor_dev_before_f1_drop.dump`
(`pg_restore -c -h localhost -p 5433 -U bezgelor -d bezgelor_dev <file>`).
**A dev server still running pre-F1 code will log errors about once a
minute** from EventScheduler, LockoutManager and SeasonScheduler querying
dropped tables. Restart it on the new code.

### HarvestNodeManager decision

It loaded node spawns per zone into its own state, but never created an
entity in the zone or sent a packet. Players never saw a node. It was
removed. The spawn data (`Store.get_resource_spawns/1`) stays for the
gathering port, which should spawn nodes as zone entities, the way creatures
work.

### Findings worth knowing

- **Tests run against `bezgelor_dev`.** `config/config.exs` imports
  `test.exs` *before* it sets the repo config, so the test database name
  (`bezgelor_test`) is overwritten. The sandbox pool survives, so tests roll
  back, but they share the dev database. `bezgelor_test` doesn't exist. Not
  fixed here: fixing it means creating and migrating `bezgelor_test` for
  every agent. Worth a small follow-up.
- `Portal.list_zone_instances/0` used to call `:get_state`, which copied the
  whole zone state into the portal, and then read fields that don't exist.
  The Server page's zone tab would have crashed on render. Both are fixed.

## Pages: before, now, becomes

| Page / function | Before | Real? | Now | Becomes as features land |
|---|---|---|---|---|
| Admin dashboard `/admin` | counts, audit log, cards (some linked to routes that don't exist) | yes | cards and links point at real routes | adds a card per feature page |
| Users, user detail, roles, role edit, audit log | accounts, suspensions, roles, permissions | yes | unchanged | — |
| Characters (admin search and detail) | DB character admin; item grant through invented mail | partly | item grant goes straight into an **offline** character's bags through `BezgelorWorld.Inventory` (`Portal.grant_item/3`); currencies are DB writes | mail port: "send system mail with attachments" and a mailbox viewer here; per-feature tabs for paths, quests, achievements, mounts, titles, reputation |
| Economy `/admin/economy` | stats placeholders, transaction placeholders, gifts by mail or currency | partly | currency grants only (DB write; an online player sees it after relog) | currency flows from telemetry (F9), marketplace and commodity views, mail gifts |
| Events `/admin/events` | invented EventManager / world boss controls (`find_event_manager` always returned nil) | no | **removed** | public events port (F3): list active events per zone, start/stop, objective progress; world bosses: spawn state and timers |
| Instances `/admin/instances` | dungeon instances (supervisor never started anything), lockouts, teleport out (unimplemented `{:teleport_to_bind}`) | no | **Zone Instances**: running zone instances (world, instance, players, creatures), the players in one, kick | F4: instanced maps (owner, group, map lock, reset) and lockouts |
| Server `/admin/server` | status, maintenance toggle, MOTD, broadcast (silently dropped), players with a fake "connected" time, zones tab (would crash), restart zone (only sent a message) | partly | status, **broadcast** (ServerRealmBroadcast, all players or one zone, at a tier), players with kick | maintenance: a realm flag that refuses new world logins and shows in the realm list; MOTD: `ServerRealmMessages` (0x0763, auth/realm stage, NF HelloAuthHandler); scheduled restarts with countdown broadcasts |
| Analytics `/admin/analytics` | players, BEAM, plus fake dungeon, PvP, event and mail counters, random CPU and scheduler numbers | partly | players, BEAM, zone instances and creatures; CPU shown as n/a | F9 telemetry: per-subsystem counters and durations, LiveDashboard |
| Player: character detail | overview, inventory, currencies, guild (invented), tradeskills (invented) | partly | overview, inventory, currencies | guild port: guild tab; crafting: tradeskills tab; read-only paths and achievements |

### `BezgelorWorld.Portal` functions

| Function | Real? | Notes |
|---|---|---|
| `list_online_players/0`, `online_player_count/0`, `players_by_zone/0` | yes | WorldManager sessions (zone id = the zone instance's world id) |
| `kick_player/2`, `kick_player_by_character/2` | yes | `{:disconnect, reason}`: the connection stops normally and its logout path runs |
| `broadcast_system_message/2`, `broadcast_to_zone/3` | **fixed** | Used to send `{:system_message, _}`, which the connection dropped ("chat packets not ported"). They now encode **ServerRealmBroadcast** once and send the bytes through the connection's raw send path. Oracle-tested (`test/client_oracle/admin_packets_test.exs`). |
| `list_zone_instances/0`, `zone_player_counts/0`, `zone_instance_players/2` | **fixed** | Zone `:info` with a 1 s timeout; a busy instance is left out |
| `grant_item/3` | new | offline characters only (the online connection owns its inventory) |
| `server_status/0` | yes | online players, zone instance count, uptime |
| removed | — | `restart_zone`, `list_instances`, `close_instance`, `teleport_player_out`, `teleport_all_from_instance`, `list_active_events`, `start_event`, `stop_event`, `list_world_bosses`, `spawn_world_boss`, `despawn_world_boss`, `set_maintenance_mode`, `get_maintenance_mode`, `set_motd`, `get_motd`, `peak_players` |

Each admin action logs a `[Portal]` line and emits
`[:bezgelor, :portal, :kick | :broadcast | :grant_item]` telemetry. The
LiveViews write the audit log (`server.broadcast`, `server.kick_player`,
`server.kick_all`, `character.grant_item`, `character.grant_currency`).

Tests: `apps/bezgelor_portal/test/bezgelor_portal_web/live/admin/server_live_test.exs`
and `instances_live_test.exs` (`:database`, via `BezgelorPortalWeb.AdminLiveCase`,
which creates an admin with TOTP and the given permissions).

## Client test checklist

Log in as Tester and open the portal at http://localhost:4000/admin as an
admin with TOTP.

1. **Broadcast, centre screen.** Server Operations → Broadcast → All players,
   Display "Centre screen + chat", message "F1 test medium" → Send.
   Expected: the text appears centre screen, and as a line in chat.
2. **Broadcast, window.** The same with "Notification window + chat".
   Expected: a notification window opens with the text, plus the chat line.
3. **Broadcast, chat only.** "Chat only". Expected: only the chat line.
4. **Zone broadcast.** Target Northern Wilds (426). Expected: Tester gets it.
   With a second character in another zone, that character doesn't.
5. **Zone Instances page.** Northern Wilds lists Tester (players 1) and a
   creature count. Click Players to see Tester. Kick disconnects Tester to
   the login screen. On relog, position and quests are as before the kick.
6. **Item grant, offline.** Log out, then on the admin character page grant
   item 987 x2 (the item the e2e test uses). Log in: two are in the bags. While online,
   the grant is refused with "is online".

Report: which tier showed what (window, centre text, chat line, and the
colour or prefix of the chat line). NF's BroadcastTier comments are the only
basis for the tier meanings.
