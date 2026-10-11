# Cost of the game event stream (foundation F12, docs/research/2026-10-11-event-stream.md).
#
#   cd apps/bezgelor_world && MIX_ENV=test mix run ../../scripts/bench_event_stream.exs
#
# 1. The emitting process's cost of each kind of emit, with the production
#    handlers attached (F9's metrics store, Progress.Feed, the abuse detectors):
#    a tier-1 event, a rollup counter (3 scopes), a debug-tier emit and the
#    `debug?/1` check while nothing is toggled.
# 2. The buffer: how long 100 000 tier-1 events take to reach the sink.
# 3. The Postgres sink: insert throughput and bytes per row (heap + indexes)
#    for a realistic mix, inside a rolled-back sandbox transaction.
alias Bezgelor.Events
alias Bezgelor.Events.{Event, Taxonomy}
alias Bezgelor.Events.Sink.Postgres

n = String.to_integer(System.get_env("BENCH_ITERATIONS", "200000"))
chunk = 20_000

defmodule BenchNullSink do
  @behaviour Bezgelor.Events.Sink
  def write_events(_), do: :ok
  def write_debug(_), do: :ok
  def write_rollups(_), do: :ok
end

Application.put_env(:bezgelor_events, :sink, BenchNullSink)

# Timed in chunks with the buffer drained in between (not timed), so the
# buffer never reaches max_pending and every emit takes the full path.
time = fn label, fun ->
  for _ <- 1..1000, do: fun.()
  Events.flush()
  :erlang.garbage_collect()

  us =
    Enum.reduce(1..div(n, chunk), 0, fn _, acc ->
      {us, _} = :timer.tc(fn -> for _ <- 1..chunk, do: fun.() end)
      Events.flush()
      acc + us
    end)

  IO.puts(String.pad_trailing(label, 52) <> :erlang.float_to_binary(us / n, decimals: 3) <> " us")
  us / n
end

Logger.configure(level: :error)
IO.puts("handlers on [:bezgelor, :combat, :kill]: #{length(:telemetry.list_handlers([:bezgelor, :combat, :kill]))}")
IO.puts("== emit cost in the emitting process (#{n} calls each)")

# The buffer would drop past max_pending at this rate; let it drain between runs.
drain = fn -> Events.flush() end

# Baselines on the same machine and load: F9's telemetry (same handlers) alone,
# and an empty function.
base =
  time.("baseline: :telemetry.execute (same handlers)", fn ->
    :telemetry.execute([:bezgelor, :quest, :completed], %{count: 1}, %{character_id: 1, quest_id: 3480})
  end)

noop = time.("baseline: empty call", fn -> :ok end)

t1 =
  time.("tier 1: quest.completed", fn ->
    Events.emit(:quest_completed, %{character_id: 1, quest_id: 3480, world_id: 426})
  end)

drain.()

t1k =
  time.("tier 1: combat.kill (Progress.Feed fans out)", fn ->
    Events.emit(:combat_kill, %{character_id: 1, participant_character_ids: [2, 3], creature_id: 5, world_id: 426, instance_id: 1})
  end)

drain.()

r =
  time.("tier 2: combat.damage_dealt (3 scopes)", fn ->
    Events.emit(:combat_damage_dealt, %{character_id: 1, amount: 120, world_id: 426, instance_id: 1})
  end)

d = time.("tier 3: debug.position, toggles off", fn -> Events.emit(:debug_position, %{character_id: 1, x: 1.0}) end)
c = time.("debug?/1, toggles off", fn -> Events.debug?(1) end)
drain.()

IO.puts("== buffer: 100 000 tier-1 events to the sink")
before = Events.stats().written
{us, _} =
  :timer.tc(fn ->
    for i <- 1..100_000, do: Events.emit(:chat_message, %{character_id: i, channel: 4, length: 10})
    Events.flush()
  end)

s = Events.stats()
IO.puts("written #{s.written - before}, dropped #{s.dropped}, #{round(100_000 / (us / 1_000_000))} events/s end to end")
drain.()

IO.puts("== Postgres sink (sandbox, rolled back)")
:ok = Ecto.Adapters.SQL.Sandbox.checkout(BezgelorDb.Repo)
Ecto.Adapters.SQL.Sandbox.mode(BezgelorDb.Repo, {:shared, self()})

mix = [
  {:quest_completed, %{character_id: 1, quest_id: 3480, world_id: 426, world_zone_id: 647, instance_id: 1}},
  {:combat_kill, %{character_id: 1, participant_character_ids: [2], creature_id: 11_945, level: 3, faction: 281, world_id: 426, instance_id: 1}},
  {:currency_changed, %{character_id: 1, currency_id: 1, amount: 37, balance: 1234, source: :loot, world_id: 426}},
  {:item_acquired, %{character_id: 1, item_id: 20_051, amount: 1, source: :loot, quality: 2, world_id: 426}},
  {:chat_message, %{character_id: 1, account_id: 7, channel: 4, length: 23, recipient_kind: :nearby}},
  {:zone_entered, %{character_id: 1, world_id: 426, world_zone_id: 729, parents: [647]}},
  {:session_login, %{account_id: 7, server: :auth, ip: "10.1.2.3"}}
]

count = 21_000
rows = for i <- 1..count, {name, attrs} = Enum.at(mix, rem(i, length(mix))), do: Event.to_row(Taxonomy.fetch(name), attrs, System.os_time(:microsecond))
size = fn -> BezgelorDb.Repo.query!("SELECT pg_total_relation_size('game_events_default')").rows |> hd() |> hd() end
s0 = size.()
{us, :ok} = :timer.tc(fn -> rows |> Enum.chunk_every(500) |> Enum.each(&Postgres.write_events/1) end)
s1 = size.()
IO.puts("#{count} rows in #{div(us, 1000)} ms: #{round(count / (us / 1_000_000))} rows/s; #{div(s1 - s0, count)} bytes/row (heap + indexes)")

IO.puts("== summary")
IO.puts("baselines (us): telemetry #{Float.round(base, 2)}, empty #{Float.round(noop, 3)}")
IO.puts("per-emit (us): tier1 #{Float.round(t1, 2)}, kill #{Float.round(t1k, 2)}, rollup #{Float.round(r, 2)}, debug-off #{Float.round(d, 3)}, debug? #{Float.round(c, 3)}")
IO.puts("a 250 ms zone tick with 100 player hits and 5 kills adds about #{Float.round((100 * r + 5 * t1k) / 1000, 3)} ms")
