# Observability (foundation F9)

How to use it: `docs/observability.md` (catalogue of events, metrics, pages,
config). This note records the design, its basis, the overhead we measured and
the checklist for trying it while playing.

## What was there

- 69 `:telemetry.execute` calls across `bezgelor_world` and `bezgelor_protocol`,
  already following `[:bezgelor, :<feature>, :<event>]` (loot, mail, scripts,
  progression, duels, social, portal actions, client statistics). Only one
  inconsistency: the plural `:pets`, now `:pet`.
- No reporter, no `:telemetry.span`, no store: nothing collected them. The portal
  had Phoenix and VM metrics defined but no reporter either.
- `Logger.metadata` on the connection (`conn_id`, `account`, `char`) and a handful of
  handlers. Zone processes and services logged without context.
- `/health` returned a constant `OK`.

## Design and basis

| Choice | Basis |
|---|---|
| One supervisor, `BezgelorWorld.Telemetry` (Store, `telemetry_poller`, Alerts), started first in the world app; the portal appends `BezgelorWorld.Telemetry.metrics/0` to its own list | The world app owns the processes being measured; the portal already depends on it, LiveDashboard needs one `metrics` module |
| The portal's `/admin/metrics` reads ETS the zones write to; no process calls a zone | Master plan theme "nothing slow in the zone tick"; a busy sampler or a hung LiveView cannot slow a tick |
| The zone tick is one `:telemetry.span` around the existing `{:creature_tick, n}` handler, with a second span around `Creatures.tick/4` (the AI step). There is no separate "zone tick": the 250 ms creature tick is the zone's only timer | `zone/instance.ex`: one message does AI, auras, regeneration, scripts and loot |
| `instance.ex` diff: an `alias`, a `Logger.metadata` line in `init`, the new `{:creature_tick, n}` clause delegating to the unchanged `{:creature_tick_run, n}` body (one header line renamed), and the `Creatures.tick` call wrapped in `Observe.creature_tick` | The task: span wrappers only; keeps the body diff-free for the agents editing it |
| Gameplay counters hook where an action passes exactly once and is already in a feature module, not `instance.ex`: casts in `CastSpellHandler`, creature damage and kills in `Zone.Creatures.damage/5`, player deaths in `Zone.ServiceHooks.died/2`, chat in `ClientChatHandler.accept/3`, logins from `Social.Presence`, quests from `Progress.Tracker`'s event | Same constraint; each is a single `:telemetry.execute` |
| Packet send path: two `:counters` adds and a process-dictionary increment per packet; 1 packet in 64 is timed (framing and encryption) | "No per-packet overhead beyond a counter"; sampling keeps the distribution |
| Tick percentiles from a ring of the last 256 durations per zone (about 64 s), computed when sampled, not per tick | 256 ints per zone is nothing; p95 over a minute is what an alert should look at |
| Alert defaults: tick p95 above 125 ms, zone silent for 5 s, 5 script errors per minute | Half the 250 ms tick budget (leaves headroom before ticks queue); a stalled zone shows within a few ticks; a script is disabled by `Zone.Scripts` after repeated errors, so a few per minute is already a pattern |
| Per-subsystem log levels by module namespace (`Logger.put_module_level/2`), not by message tag | A tag filter would parse every log message; each feature owns a namespace |
| `packets: :info` in dev | Per-packet debug lines in `BezgelorProtocol.Connection` flooded `logs/dev.log` (the file handler takes debug); a module level applies to every handler |
| JSON formatter in `bezgelor_core`, no new dependency beyond `jason` | `LOG_FORMAT=json` is a runtime switch for production |
| `/health` is JSON with 200/503; `/health/live` keeps the old `OK` | Monitoring wants a status code; the liveness probe stays dependency-free |
| LiveDashboard at `/admin/dashboard` with `{:require_permission, "server.view_metrics"}` on mount: the same admin and TOTP rules as the other admin pages, plus the permission | Existing portal auth (`Live.Hooks`) |

NF has no equivalent (it logs through NLog and has no metrics); this part is
designed for operating a server, with no client counterpart.

## Measured overhead

`scripts/bench_tick_overhead.exs`, world 22 with all 21,736 creature spawns, no
players, 3000 paired calls (the same state through the tick body and through the
span-wrapped handler, alternating order), on a loaded machine:

| | tick body p50 | span-wrapped p50 | median paired difference |
|---|---|---|---|
| store handler attached (production) | 1743 us | 1737 us | 3 us |
| no handler | 1423 us | 1424 us | 1 us |

The span alone (200k calls): 1.3 us with the store's handler (an ETS insert and
a counter bump), 0.5 us with none. Against the 250 ms tick that is 0.0005 %;
against this heavy idle tick (1.4 to 1.7 ms) about 0.1 %. The creature-tick span
inside the body has no handler; its dispatch is 0.5 us. Per packet: two
`:counters.add/3` and one `Process.put/2`, tens of nanoseconds; the sampled
timing costs a monotonic read and a telemetry event on 1 packet in 64.

## Open questions

- Player damage taken is not counted: the only place with the amount is
  `Zone.Instance.damage_player/4`, and the task keeps `instance.ex` to span
  wrappers. A one-line `:telemetry.execute([:bezgelor, :combat, :damage], ...,
  %{target: :player})` there would add it; the store already sums `amount`.
- Creature casts and script-driven damage/kills are not counted as casts/kills
  (only client cast requests, `Creatures.damage/5` hits).
- Log level changes made in the portal are lost at restart (set the default in
  `config :bezgelor_world, :log_levels`).
- LiveDashboard's metrics page keeps no history across page loads; the portal's
  own page does (30 minutes).

## Client test checklist

Start the dev server (portal on :4000, API on :4002), log in to the portal as an
admin with TOTP (run the seeds once: `mix run apps/bezgelor_db/priv/repo/seeds.exs`,
which adds `server.view_metrics` and `server.set_log_levels`; Super Admin has
them).

1. Open `http://localhost:4000/admin/metrics` while playing as Tester in the
   Northern Wilds. Within a few seconds the zone appears in the Zones table
   (players 1, creatures, tick p50/p95/max). The "Zone tick p95" chart draws a
   line with a dashed red threshold at 125 ms; "Players online" shows 1.
2. Kill a creature (`!creature attack`, or fight one), cast an ability, say a
   line in chat, die once. Within a minute "Counters" shows casts, kills,
   deaths and chat lines going up, and "Combat per minute" charts them.
3. Open `http://localhost:4000/admin/dashboard` (LiveDashboard): Metrics tab,
   page "bezgelor" lists the gameplay counters and zone tick summaries; the Ecto
   tab shows the repo.
4. Log in to the portal with an admin without `server.view_metrics`: `/admin/metrics`
   and `/admin/dashboard` send you back to `/admin` with an error.
5. `http://localhost:4000/admin/logging`: set "Spells" to `debug`, cast a spell,
   see `[Spell]`/Caster debug lines in `logs/dev.log`; set it back to default.
   Check "Audit Log" for two `logging.set_level` entries. Set "Packet logging"
   to `debug` to see packet lines again; set to default.
6. `curl localhost:4002/health` shows listeners up, database up, the zone count and
   `tick_lag_ms`; `./scripts/health.sh` prints it. Stop PostgreSQL and the
   endpoint answers 503 `down`.
7. Alerts: in an `iex` session on the server, run `BezgelorWorld.Telemetry.Alerts.settings()`,
   then lower the threshold (`Application.put_env(:bezgelor_world, :alerts,
   zone_tick_p95_ms: 0)`); within 10 s a banner appears on `/admin` and an
   `[Alert]` warning in the log; restore it and the banner clears.
8. Production log format: `LOG_FORMAT=json mix phx.server` prints one JSON object
   per line with `zone_id`/`character_id`/`feature`.

## Admin surface

`/admin/metrics` (`server.view_metrics`), `/admin/logging` (view
`server.view_metrics`, change `server.set_log_levels`; audited as
`logging.set_level` and `logging.set_global`), `/admin/dashboard`, the alert
banner on `/admin`. Tests: `metrics_live_test.exs`, `logging_live_test.exs`,
`metrics_data_test.exs` in the portal; `telemetry_test.exs`, `log_levels_test.exs`,
`event_names_test.exs` in the world app; `health_test.exs` in the API app;
`packet_stats_test.exs` in the protocol app; `log_formatter_test.exs` in core.
