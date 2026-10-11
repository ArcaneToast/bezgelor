defmodule BezgelorWorld.Combat.SoakTest do
  @moduledoc """
  Combat soak: 50 players (every class) and 500 hostile creatures fighting in
  one zone instance for `SOAK_SECONDS` (default 60). Players cast their level
  1-15 kits at nearby creatures, move, die and wake up; creatures aggro,
  chase, swing, leash, die and respawn.

  Asserts:
    * the zone never crashes (same pid throughout);
    * the zone tick stays bounded (F9's `[:bezgelor, :zone, :tick, :stop]`
      span: p95 under `SOAK_TICK_P95_MS`, default 100 ms, of the 250 ms
      budget) and its mailbox doesn't back up;
    * the zone's combat state is consistent every 10 s and at the end
      (`CombatCase.assert_consistent/2`);
    * no process leak: the VM's process count returns to where it started once
      the players leave and the zone stops;
    * the zone's memory doesn't keep growing (end within 2x of the first sample).

  Run with `mix test test/combat/soak_test.exs --include soak`; it prints the
  tick percentiles, memory and counts for the research notes.
  """
  use ExUnit.Case, async: false

  import BezgelorWorld.CombatCase

  # The sandbox owner lives as long as the soak (DataCase's default 120 s
  # ownership timeout would cut the zone's database writes off mid-run).
  setup do
    pid = Ecto.Adapters.SQL.Sandbox.start_owner!(BezgelorDb.Repo, shared: true, ownership_timeout: :infinity)
    on_exit(fn -> Ecto.Adapters.SQL.Sandbox.stop_owner(pid) end)
    :ok
  end

  alias BezgelorData.Store
  alias BezgelorWorld.CreatureViewers
  alias BezgelorWorld.Zone.Instance

  @moduletag :soak
  @moduletag :database
  @moduletag timeout: :infinity

  @players 50
  @creatures 500
  @area 300.0
  @origin {2000.0, 10.0, 2000.0}
  @classes [1, 2, 3, 4, 5, 7]
  @resources [{6, 1_000}, {8, 100}, {9, 100}, {15, 1_000}]

  defp seconds, do: String.to_integer(System.get_env("SOAK_SECONDS", "60"))
  defp p95_budget, do: String.to_integer(System.get_env("SOAK_TICK_P95_MS", "100"))

  defp kit(class) do
    class
    |> Store.get_class_spell_levels()
    |> Enum.filter(&(&1.characterLevel <= 15 and &1.prerequisiteId == 0))
    |> Enum.flat_map(fn e ->
      case Store.get(:spells, e.spell4Id) do
        {:ok, s} -> [s.base_spell_id]
        :error -> []
      end
    end)
    |> Enum.uniq()
  end

  defp random_point({ox, oy, oz}),
    do: {ox + :rand.uniform() * @area - @area / 2, oy, oz + :rand.uniform() * @area - @area / 2}

  defp percentile(sorted, p) do
    case sorted do
      [] -> 0
      _ -> Enum.at(sorted, min(length(sorted) - 1, trunc(length(sorted) * p)))
    end
  end

  test "50 players and 500 creatures fight for minutes: no crash, bounded tick, consistent state, no leaks" do
    processes_before = length(Process.list())
    {zone, world_id} = start_zone(990_000)
    {world, instance} = zone
    zone_pid = GenServer.whereis(Instance.via_tuple(world, instance))

    # Tick durations from F9's span.
    test = self()
    handler = "soak-#{System.unique_integer([:positive])}"

    :telemetry.attach(
      handler,
      [:bezgelor, :zone, :tick, :stop],
      fn _event, %{duration: d}, %{zone_id: z} = meta, _ ->
        if z == world, do: send(test, {:tick, System.convert_time_unit(d, :native, :microsecond), meta[:queue_len] || 0})
      end,
      nil
    )

    on_exit(fn -> :telemetry.detach(handler) end)

    creatures =
      for _ <- 1..@creatures do
        spawn_creature(world_id, random_point(@origin),
          health: 3_000 + :rand.uniform(3_000),
          level: 10 + :rand.uniform(5),
          luck: true,
          interrupt_armor: Enum.random([0, 0, 0, 1, 2])
        )
      end

    players =
      for i <- 1..@players do
        class = Enum.at(@classes, rem(i, length(@classes)))
        position = random_point(@origin)
        guid = enter_player(zone, 5_000 + i, class: class, level: 15, position: position, health: 6_000, report: false)
        {guid, class, kit(class)}
      end

    # Each player sees the creatures near it.
    state = zone_state(zone)

    for {guid, _, _} <- players,
        conn = state.player_info[guid].connection,
        %{position: pp} = state.entities[guid],
        c <- creatures,
        %{entity: %{position: cp}} <- [state.zone_creatures.creatures[c]],
        BezgelorCore.AI.distance(pp, cp) < 120 do
      CreatureViewers.add(c, conn)
    end

    # A driver per player: every ~1.5 s cast a random kit ability at a nearby
    # creature (top up resources first), sometimes move, wake up when dead.
    deadline = System.monotonic_time(:millisecond) + seconds() * 1_000
    counters = :counters.new(4, [])

    drivers =
      for {guid, _class, kit} <- players do
        spawn_link(fn -> drive(zone, guid, kit, creatures, deadline, counters) end)
      end

    # Sample: consistency every 10 s, memory, until the deadline.
    samples = sample(zone, zone_pid, deadline, [])

    for d <- drivers, do: Process.unlink(d)
    for d <- drivers, do: Process.exit(d, :kill)
    Process.sleep(500)

    assert GenServer.whereis(Instance.via_tuple(world, instance)) == zone_pid, "the zone crashed"
    final = assert_consistent(zone, grace_ms: 1_000)

    ticks = collect_ticks([])
    durations = ticks |> Enum.map(&elem(&1, 0)) |> Enum.sort()
    queues = Enum.map(ticks, &elem(&1, 1))
    memories = Enum.map(samples, & &1.memory)

    report = %{
      seconds: seconds(),
      ticks: length(durations),
      tick_p50_ms: percentile(durations, 0.50) / 1000,
      tick_p95_ms: percentile(durations, 0.95) / 1000,
      tick_p99_ms: percentile(durations, 0.99) / 1000,
      tick_max_ms: (List.last(durations) || 0) / 1000,
      queue_max: Enum.max(queues, fn -> 0 end),
      zone_memory_first_mb: (List.first(memories) || 0) / 1_048_576,
      zone_memory_last_mb: (List.last(memories) || 0) / 1_048_576,
      casts: :counters.get(counters, 1),
      wake_ups: :counters.get(counters, 2),
      creatures_dead_at_end: Enum.count(final.zone_creatures.creatures, fn {_, c} -> c.ai.state == :dead end),
      creatures_in_combat_at_end: Enum.count(final.zone_creatures.creatures, fn {_, c} -> c.ai.state == :combat end)
    }

    # Leave and stop the zone: no process left behind.
    processes_peak = length(Process.list())
    for {guid, _, _} <- players, do: Instance.leave(zone, guid)
    BezgelorWorld.Zone.InstanceSupervisor.stop_instance(world, instance)
    Process.sleep(1_000)
    processes_after = length(Process.list())

    report =
      Map.merge(report, %{
        processes_before: processes_before,
        processes_peak: processes_peak,
        processes_after: processes_after,
        casts_per_second: Float.round(report.casts / seconds(), 1),
        zone_memory_samples_mb: Enum.map(memories, &Float.round(&1 / 1_048_576, 2)),
        scenario: %{
          players: @players,
          creatures: @creatures,
          area_m: @area,
          classes: @classes,
          player_level: 15,
          creature_levels: "11-15",
          creature_interrupt_armor: "0 (60%), 1 (20%), 2 (20%)",
          cast_interval_ms: "1200-1800",
          move_chance: 0.25,
          zone_tick_ms: 250,
          oracle: "off"
        },
        schedulers: System.schedulers_online(),
        otp_release: System.otp_release(),
        elixir: System.version()
      })

    IO.puts("\n[soak] #{inspect(report, pretty: true)}")

    # SOAK_REPORT=path writes the raw numbers as JSON (docs/community/test-reports).
    case System.get_env("SOAK_REPORT") do
      nil -> :ok
      path -> File.write!(path, Jason.encode!(report, pretty: true))
    end

    assert report.ticks >= seconds() * 3, "too few zone ticks: #{report.ticks}"
    assert report.tick_p95_ms <= p95_budget(), "zone tick p95 #{report.tick_p95_ms} ms over #{p95_budget()} ms"
    assert report.queue_max < 2_000, "zone mailbox backed up to #{report.queue_max}"
    assert report.casts > @players * seconds() / 3, "the players hardly cast (#{report.casts})"

    if length(memories) >= 2,
      do: assert(List.last(memories) < 2 * List.first(memories) + 50 * 1_048_576, "zone memory grew: #{inspect(memories)}")

    # The fake connections (50) are linked to the test process and still alive.
    assert processes_after - processes_before <= @players + 10,
           "processes before #{processes_before}, after #{processes_after}"
  end

  defp collect_ticks(acc) do
    receive do
      {:tick, d, q} -> collect_ticks([{d, q} | acc])
    after
      0 -> acc
    end
  end

  defp sample(zone, zone_pid, deadline, acc) do
    if System.monotonic_time(:millisecond) >= deadline do
      Enum.reverse(acc)
    else
      Process.sleep(min(10_000, max(deadline - System.monotonic_time(:millisecond), 0)))
      assert Process.alive?(zone_pid), "the zone crashed"
      # Mid-fight: allow for deaths and evades in progress.
      assert_consistent(zone, grace_ms: 1_000, lenient_combat: true)
      {:memory, memory} = Process.info(zone_pid, :memory)
      sample(zone, zone_pid, deadline, [%{memory: memory} | acc])
    end
  end

  defp drive(zone, guid, kit, creatures, deadline, counters) do
    if System.monotonic_time(:millisecond) < deadline do
      case Instance.get_entity(zone, guid) do
        {:ok, %{health: 0}} ->
          :counters.add(counters, 2, 1)
          Process.sleep(1_000)
          Instance.resurrect(zone, guid, 1)

        {:ok, %{position: position}} ->
          for {vital, amount} <- @resources, do: Instance.change_vital(zone, guid, vital, amount)

          target =
            case Instance.creatures_in_range(zone, position, 25.0) do
              [] -> Enum.random(creatures)
              near -> Enum.random(near).entity.guid
            end

          Instance.set_target(zone, guid, target)
          Instance.cast_spell(zone, guid, %{spell4_base_id: Enum.random(kit), target_id: target, client_cast_id: :rand.uniform(1_000_000)})
          :counters.add(counters, 1, 1)

          if :rand.uniform(4) == 1 do
            {x, y, z} = position
            Instance.player_moved(zone, guid, {x + :rand.uniform() * 10 - 5, y, z + :rand.uniform() * 10 - 5}, {:rand.uniform() * 6.28 - 3.14, 0.0, 0.0})
          end

        _ ->
          :ok
      end

      Process.sleep(1_200 + :rand.uniform(600))
      drive(zone, guid, kit, creatures, deadline, counters)
    end
  end
end
