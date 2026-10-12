# Zone tick cost of a big world with and without a player (issue #93).
#
#   cd apps/bezgelor_world && MIX_ENV=test ../../scripts/limited.sh mix run ../../scripts/bench_zone_tick.exs
#
# Environment:
#   BENCH_WORLD    world id (51, Alizar: ~25,000 creatures)
#   BENCH_TICKS    ticks per case (240: a minute of real time; ticks are paced at 250 ms)
#   BENCH_ROUNDS   times the before/after pair is repeated, alternating order (2)
#   BENCH_PROFILE  1: also eprof a few idle ticks (with the activity range on)
#   BENCH_JSON     write the results there
#
# Starts a real zone instance with all of the world's creature spawns, suspends its own
# ticking, and calls the tick handler `{:creature_tick_run, n}` directly, in order, carrying
# the state forward and sleeping between calls as the zone does, timing each call. Idle ticks
# (n divisible by 4: the aggro scan and idle AI) are reported apart from the others.
#
# Cases (all in one run, so machine load hits them alike):
#   no player              nobody in the zone
#   one player, all awake  `:creature_activity_range` huge: every creature runs its idle step
#                          (the behaviour before issue #93)
#   one player, range 200  the activity range on (the default): creatures far from the player sleep
alias BezgelorCore.{Entity, EntityId}
alias BezgelorWorld.Zone.{Instance, InstanceSupervisor}

world = String.to_integer(System.get_env("BENCH_WORLD", "51"))
ticks = String.to_integer(System.get_env("BENCH_TICKS", "240"))
rounds = String.to_integer(System.get_env("BENCH_ROUNDS", "2"))
profile? = System.get_env("BENCH_PROFILE") == "1"

# Fake connection: swallows the packets it is sent.
conn =
  spawn_link(fn ->
    loop = fn loop ->
      receive do
        _ -> loop.(loop)
      end
    end

    loop.(loop)
  end)

{:ok, pid} = InstanceSupervisor.start_instance(world, 1, %{id: world, name: "bench"})
Process.sleep(6_000)
:sys.suspend(pid)
base = :sys.get_state(pid)
:sys.resume(pid)

creatures = base.zone_creatures.creatures
IO.puts("zone #{world}: #{map_size(creatures)} creatures")

# The creature spawn nearest the middle of the world's creatures: the player stands there.
positions = for {_g, c} <- creatures, do: c.entity.position
n_pos = length(positions)

{mx, my, mz} =
  Enum.reduce(positions, {0.0, 0.0, 0.0}, fn {x, y, z}, {a, b, c} -> {a + x / n_pos, b + y / n_pos, c + z / n_pos} end)

{_, player_pos} =
  positions
  |> Enum.map(fn {x, y, z} = p -> {(x - mx) * (x - mx) + (z - mz) * (z - mz) + (y - my) * (y - my), p} end)
  |> Enum.min()

player = %Entity{
  guid: EntityId.player(9001),
  type: :player,
  name: "Bench",
  level: 10,
  position: player_pos,
  rotation: {0.0, 0.0, 0.0},
  health: 2000,
  max_health: 2000
}

character = %{id: 9001, name: "Bench", race: 1, sex: 0, flags: 0, world_zone_id: nil, class: 1, level: 10, faction_id: 166}

pct = fn xs, p ->
  sorted = Enum.sort(xs)
  Enum.at(sorted, min(trunc(length(sorted) * p), length(sorted) - 1))
end

measure = fn state, label ->
  {times, state} =
    Enum.map_reduce(1..ticks, state, fn n, st ->
      started = System.monotonic_time(:millisecond)
      {us, {:noreply, next}} = :timer.tc(fn -> Instance.handle_info({:creature_tick_run, n}, st) end)
      # Drop the self-sent next tick so the mailbox stays empty.
      receive do
        {:creature_tick, _} -> :ok
      after
        0 -> :ok
      end

      # Real time between ticks (250 ms), as in the zone: wander and patrol timers are clock based.
      Process.sleep(max(250 - (System.monotonic_time(:millisecond) - started), 0))
      {{rem(n, 4) == 0, us / 1000}, next}
    end)

  idle = for {true, ms} <- times, do: ms
  other = for {false, ms} <- times, do: ms
  all = idle ++ other

  result = %{
    label: label,
    ticks: ticks,
    all_p50_ms: pct.(all, 0.5),
    all_p95_ms: pct.(all, 0.95),
    idle_p50_ms: pct.(idle, 0.5),
    idle_p95_ms: pct.(idle, 0.95),
    other_p50_ms: pct.(other, 0.5),
    other_p95_ms: pct.(other, 0.95),
    max_ms: Enum.max(all)
  }

  r = fn x -> Float.round(x * 1.0, 1) end

  IO.puts(
    "#{String.pad_trailing(label, 24)} all p50 #{r.(result.all_p50_ms)} p95 #{r.(result.all_p95_ms)} ms | " <>
      "idle ticks p50 #{r.(result.idle_p50_ms)} p95 #{r.(result.idle_p95_ms)} | " <>
      "other ticks p50 #{r.(result.other_p50_ms)} p95 #{r.(result.other_p95_ms)} | max #{r.(result.max_ms)}"
  )

  {result, state}
end

run_case = fn label, range ->
  Application.put_env(:bezgelor_world, :creature_activity_range, range)
  :sys.suspend(pid)
  state = :sys.get_state(pid)
  {result, state} = measure.(state, label)
  :sys.resume(pid)
  {result, state}
end

{no_player, _} = run_case.("no player", 200.0)

:ok = Instance.enter({world, 1}, player, character, conn)

all_awake = {"one player, all awake", 1.0e12}
range_200 = {"one player, range 200", 200.0}

results =
  for round <- 1..rounds, {label, range} <- (if rem(round, 2) == 1, do: [all_awake, range_200], else: [range_200, all_awake]) do
    {result, _} = run_case.(label, range)
    result
  end

if profile? do
  # eprof lives in OTP's tools application, which mix run doesn't put on the path.
  for dir <- Path.wildcard(Path.join(:code.root_dir(), "lib/tools-*/ebin")), do: :code.add_pathz(String.to_charlist(dir))
  Application.put_env(:bezgelor_world, :creature_activity_range, 200.0)
  :sys.suspend(pid)
  state = :sys.get_state(pid)
  :eprof.start()
  :eprof.start_profiling([self()])

  Enum.reduce(1..8, state, fn n, st ->
    {:noreply, next} = Instance.handle_info({:creature_tick_run, n * 4}, st)
    next
  end)

  :eprof.stop_profiling()
  :eprof.analyze(:total, sort: :time)
  :sys.resume(pid)
end

case System.get_env("BENCH_JSON") do
  nil ->
    :ok

  path ->
    File.write!(
      path,
      Jason.encode!(%{world: world, creatures: map_size(creatures), no_player: no_player, runs: results}, pretty: true)
    )
end

InstanceSupervisor.stop_instance(world, 1)
