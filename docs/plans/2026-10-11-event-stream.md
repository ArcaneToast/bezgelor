# Game event stream (design, 2026-10-11)

One event system for player and game-system behaviour. It is the source for
analytics, the portal's dashboards and history views, gross abuse detection
and gross-level debugging. It is not for anti-cheat (#86) and not for
replay. It holds metadata only, and keeps it forever.

## Requirements (user, 2026-10-11)

1. **Scope.** All player and game-system behaviour, classified together.
   - Gross abuse detection only (login/logout storms and the like).
     Fine-grained abuse is a separate system: #86.
   - Debugging at the gross system and player-usage level. No replay.
2. **Content.** Metadata only, kept forever.
3. **Storage.** Postgres now, behind an abstract event layer. No ClickHouse.
4. **Positions.** None by default. A debug toggle gives higher resolution
   (positions, every cast) for debugging.
5. **One system.** Telemetry and dashboards use this as their source.

## Design

### One API, one taxonomy

```elixir
Bezgelor.Events.emit(:quest_completed, %{character_id: 42, quest_id: 3480, xp: 152})
```

- Every event has an `occurred_at`, a dotted `type` (`quest.completed`),
  a `category`, and an actor: account, character and conn_id.
- It also carries location (world, zone, instance), the subjects (creature,
  item, quest... ids), and `data` (a JSON map of metadata), plus a schema
  version and the node.
- `emit/2` is the only entry point. It also fires `:telemetry` under the same
  name, so F9's metrics and handlers subscribe to the *same* events. There is
  no second taxonomy.
- `BezgelorWorld.Progress` (achievements) becomes a consumer of the stream,
  not a separate feed.

### Pipeline

1. `emit/2` sends to a per-node buffer process. It never blocks the zone or
   the connection.
2. The buffer batch-inserts through a sink behaviour, `Bezgelor.Events.Sink`,
   every second or every 500 events.
3. If the buffer overflows, events are dropped and the drops are counted and
   alerted on, never queued without bound.
4. The sink is `Bezgelor.Events.Sink.Postgres`, writing to a `game_events`
   table:
   - partitioned by month;
   - a BRIN index on time;
   - btree indexes on character, account and type;
   - JSONB data.

   Other sinks can be added later. An optional ClickHouse copy for analytics
   is the fallback if Postgres analytics get slow (#107). The published open
   data is Parquet, written by a job outside the server (master plan §12b).

### Three tiers

| Tier | What | Stored | Retention |
|---|---|---|---|
| **1: events** | One row per meaningful action (list below) | `game_events` | forever |
| **2: rollups** | High-frequency activity summarised per minute: combat per character (casts, damage dealt and taken, heals); per zone (players, creatures, tick p50/p95/max); network (packets, bytes); players online | `event_rollups` | forever |
| **3: debug** | Per-character or global toggle: position samples, every cast and hit, packet types | `game_events_debug` | short (default 14 days) |

### Tier 1 classification (draft)

- **session**: login, logout, disconnect (with reason), realm select,
  character select, world enter, zone change, teleport, instance enter and
  leave.
- **character**: create, delete, rename, level up, path change, stance and
  AMP spec change.
- **progression**: quest accepted, completed, abandoned; achievement,
  title, reputation tier; path mission; datacube; zone completion.
- **combat**: creature killed (with participants and group), player died
  (killer type), resurrected, duel started and finished, world boss and
  encounter phases, wipes.
- **economy**: currency change (amount, source or sink: loot, quest, vendor,
  repair, mail, trade, admin), item acquired or removed (source or sink),
  vendor buy and sell, repair, bank, durability break.
- **social**: friend added and removed, ignore, group join and leave, guild
  events, mail sent and taken (metadata), chat message (channel, length,
  recipient kind; never contents), whisper (metadata), mute.
- **content**: public event joined and finished (medal), challenge medal,
  loot roll, instance lockout.
- **collection**: mount, pet, costume, dye unlocked or used.
- **system**: server start and stop, zone and instance start and stop, script
  error, alert raised, unhandled message, admin action (mirrors the audit
  log).

### Gross abuse detection

Small detectors subscribe to the stream: login storms per account or IP,
connection floods, character create/delete churn, mail and chat volume per
character. They raise F9 alerts and appear in the portal.

### Dashboards

- The portal's metrics pages read live data from the in-memory ring, and
  history from `event_rollups` and `game_events`.
- New views:
  - a player's timeline;
  - quest funnels (accepted → completed);
  - economy sources and sinks;
  - population over time;
  - zone heat by activity, not position.
- LiveDashboard stays as the VM tool.

## Decisions (user, 2026-10-11)

These settle the tensions between the requirements:

1. **Combat** is stored as per-minute rollups per character (casts, damage
   dealt and taken, heals), kept forever. Outcomes (kills, deaths,
   encounters) are individual tier-1 events. Raw casts and hits are kept
   only in the debug tier.
2. **Performance metrics** (zone tick, packets, VM) are per-minute rollups,
   kept forever. Raw samples stay in memory for live charts. They use the
   same emit API and names, so there is still one system.
3. **The debug tier** keeps 14 days by default (configurable). It is switched
   on per character or globally.
4. **IP addresses**: a salted hash is kept forever; the raw IP is kept for 30
   days, for investigations.
5. **Chat contents** never go into the stream. The moderation log (contents,
   7 days, configurable) stays a separate store, as requested earlier.
6. Fine-grained abuse management is #86.
7. **Players see and export their own data.** A player-portal dashboard shows
   the events where one of their characters is the actor or a participant:
   timeline, levelling and playtime, quests and achievements, economy,
   combat summaries, social counts. It can be aggregated across the
   account's characters, and exported as CSV and JSON. Events record
   participants explicitly (an indexed array), so this stays cheap at forever
   retention.
   - Other players appear only as they would in game, on shared events.
   - No IP hashes, and no admin-only event types (moderation, abuse
     detection, audit entries).
