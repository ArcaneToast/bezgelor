# Overhead of the zone-tick telemetry span (foundation F9, docs/observability.md).
#
#   cd apps/bezgelor_world && MIX_ENV=test mix run ../../scripts/bench_tick_overhead.exs
#
# Starts a real zone instance (world 22, all its creature spawns), freezes its
# own ticking, and calls its tick handler directly with a copy of its state:
#
#   A. {:creature_tick_run, n}  the tick body, no zone-tick span
#   B. {:creature_tick, n}      the tick body inside the zone-tick span
#
# on the same input state, alternating which goes first, once with the metrics
# store's handler attached (production) and once with no handler.
#
# (the inner creature-tick span is in both: it is not removable without editing
# the body; the span's own cost is measured at the end.)
alias BezgelorWorld.Telemetry.{Observe, Store}
alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

world = String.to_integer(System.get_env("BENCH_WORLD", "22"))
iterations = String.to_integer(System.get_env("BENCH_ITERATIONS", "3000"))

{:ok, pid} = InstanceSupervisor.start_instance(world, 1, %{id: world, name: "bench"})
Process.sleep(4_000)
:sys.suspend(pid)
state = :sys.get_state(pid)

IO.puts("zone #{world}: #{map_size(state.zone_creatures.creatures)} creatures, #{MapSet.size(state.players)} players")

# Every iteration times the same input state through the two handlers, in
# alternating order, so load from other processes and GC hit both alike; the
# state then advances with A's result.
call = fn msg, st ->
  {us, {:noreply, next}} = :timer.tc(fn -> Instance.handle_info(msg, st) end)
  {us, next}
end

flush = fn flush ->
  receive do
    {:creature_tick, _} -> flush.(flush)
  after
    0 -> :ok
  end
end

run = fn label_b_attached? ->
  {pairs, _} =
    Enum.map_reduce(1..iterations, state, fn i, st ->
      {{ua, next}, {ub, _}} =
        if rem(i, 2) == 0 do
          a = call.({:creature_tick_run, i}, st)
          b = call.({:creature_tick, i}, st)
          {a, b}
        else
          b = call.({:creature_tick, i}, st)
          a = call.({:creature_tick_run, i}, st)
          {a, b}
        end

      if rem(i, 50) == 0, do: flush.(flush)
      {{ua, ub}, next}
    end)

  _ = label_b_attached?
  pairs
end

stats = fn times ->
  sorted = Enum.sort(times)
  n = length(sorted)
  kept = Enum.take(sorted, trunc(n * 0.9))
  %{p50: Enum.at(sorted, div(n, 2)), p95: Enum.at(sorted, trunc(n * 0.95)), trimmed_mean: Enum.sum(kept) / length(kept), n: n}
end

report = fn label, pairs ->
  a = stats.(Enum.map(pairs, &elem(&1, 0)))
  b = stats.(Enum.map(pairs, &elem(&1, 1)))
  deltas = pairs |> Enum.map(fn {ua, ub} -> ub - ua end) |> Enum.sort()
  median_delta = Enum.at(deltas, div(length(deltas), 2))

  IO.puts("#{label}")
  IO.puts("  A body only            p50 #{a.p50} us  p95 #{a.p95} us  trimmed mean #{Float.round(a.trimmed_mean, 1)} us")
  IO.puts("  B inside zone-tick span p50 #{b.p50} us  p95 #{b.p95} us  trimmed mean #{Float.round(b.trimmed_mean, 1)} us")
  IO.puts("  B - A per paired call: median #{median_delta} us (n=#{a.n})")
end

# Production: the store's handler is attached.
report.("with the store's handler attached (production):", run.(true))

# No handler on the zone tick events.
:telemetry.detach("bezgelor-metrics-store")
report.("with no handler attached:", run.(false))

# The span on its own, 200k calls: with the store's handler (re-attached by
# restarting the store), then with none.
:sys.resume(pid)
InstanceSupervisor.stop_instance(world, 1)
Supervisor.terminate_child(BezgelorWorld.Telemetry, Store)
Supervisor.restart_child(BezgelorWorld.Telemetry, Store)

zs = %{zone_id: 1, instance_id: 1, players: MapSet.new(), zone_creatures: %{creatures: %{}}}
noop = fn -> {:noreply, zs} end
n = 200_000

time = fn fun ->
  {us, _} = :timer.tc(fn -> for _ <- 1..n, do: fun.() end)
  us / n
end

with_handler = time.(fn -> Observe.zone_tick(zs, noop) end)
:telemetry.detach("bezgelor-metrics-store")
without_handler = time.(fn -> Observe.zone_tick(zs, noop) end)
bare = time.(noop)

IO.puts("\nspan alone: #{Float.round(with_handler, 2)} us with the store handler, #{Float.round(without_handler, 2)} us with none, bare call #{Float.round(bare, 3)} us")
