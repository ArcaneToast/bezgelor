defmodule BezgelorWorld.ShiphandHelpers do
  @moduledoc """
  What the shiphand zone tests share (`use BezgelorWorld.ScriptCase` first): reading an event and its objectives, advancing
  them through the GM interface (the same code path as the credit from the zone), moving the test player, counting and killing
  the creatures of a phase.
  """
  import ExUnit.Assertions
  import BezgelorWorld.ScriptCase

  alias BezgelorWorld.Zone.Instance

  @sturdy 1_000_000_000

  @doc "The sturdy health the tests give the player, so that hostile packs do not end a walk."
  def sturdy, do: @sturdy

  @doc "A player who enters with the sturdy health: the zone recomputes a level 3 character's maximum on joining, so it is set after."
  def enter_sturdy(zone, conn, opts) do
    player = enter(zone, conn, Keyword.put(opts, :health, @sturdy))
    :ok = Instance.update_entity(zone, player, &%{&1 | health: @sturdy, max_health: @sturdy})
    player
  end

  @doc "The position of a WorldLocation2."
  def wl(id) do
    {:ok, w} = BezgelorData.get_world_location(id)
    {w.position0 / 1, w.position1 / 1, w.position2 / 1}
  end

  def event(zone, id), do: public_events(zone)[id]

  def objective(zone, id, objective) do
    case event(zone, id) do
      nil -> nil
      e -> Enum.find(e.objective_states, &(&1.id == objective))
    end
  end

  def await_status(zone, id, objective, status, timeout \\ 30_000) do
    eventually(fn -> match?(%{status: ^status}, objective(zone, id, objective)) end, timeout) ||
      flunk(
        "objective #{objective} is #{inspect(objective(zone, id, objective))}, not #{status}; " <>
          "player at #{inspect(Instance.get_entity(zone, player_guid()) |> then(fn {:ok, e} -> {e.position, e.health, e.max_health, Map.get(e, :dead)}; o -> o end))}, " <>
          "members #{inspect(event(zone, id) && event(zone, id).members)}; script errors #{inspect(script_errors(zone), limit: 3)}; " <>
          "objectives #{inspect(for(o <- (event(zone, id) || %{objective_states: []}).objective_states, o.status != :inactive, do: {o.id, o.status}))}"
      )
  end

  def advance(zone, id, objective, n \\ 1), do: assert(:ok = activity(zone, {:advance, id, objective, n}))

  def move(zone, player, position), do: Instance.player_moved(zone, player, position, {0.0, 0.0, 0.0})

  @doc "How many live creatures of a Creature2 id stand in the zone."
  def count_of(zone, creature_id), do: length(creatures_of(zone, creature_id, {0.0, 0.0, 0.0}, 100_000.0))

  @doc "How many live (not dead) creatures of a Creature2 id stand in the zone."
  def alive_of(zone, creature_id),
    do: zone |> creatures_of(creature_id, {0.0, 0.0, 0.0}, 100_000.0) |> Enum.count(&(&1.ai.state != :dead))

  @doc "Kill every creature of the ids (a kill is credit like any other)."
  def kill_all(zone, creature_ids) do
    for id <- List.wrap(creature_ids), c <- creatures_of(zone, id, {0.0, 0.0, 0.0}, 100_000.0) do
      damage(zone, c.entity.guid, player_guid(), 100_000_000)
    end

    :ok
  end

  @doc "The fake connection forwards the teleport a script asked for."
  def await_teleport(timeout \\ 4_000) do
    receive do
      {:teleport_to, %{world_id: _} = location} -> location
    after
      timeout -> flunk("no teleport")
    end
  end

  @doc """
  Take the packets and messages the fake connection collected out of the mailbox. Every packet's verdict (the client oracle's, `:ok`
  when it is not available) is kept: `assert_packets_accepted/0` fails the test on any the client's parser rejected.
  """
  def flush do
    receive do
      {:sent, op, _data, verdict} ->
        if verdict != :ok, do: Process.put(:oracle_rejects, [{op, verdict} | Process.get(:oracle_rejects, [])])
        Process.put(:oracle_packets, Process.get(:oracle_packets, 0) + 1)
        flush()

      {:connection_message, _} ->
        flush()
    after
      30 -> :ok
    end
  end

  @doc "Every packet the player's connection received during the test was accepted by the client's own parser (when the oracle is available)."
  def assert_packets_accepted do
    flush()
    assert Process.get(:oracle_rejects, []) == [], "packets the client rejected: #{inspect(Process.get(:oracle_rejects), limit: 5)}"
    assert Process.get(:oracle_packets, 0) > 0, "the connection received no packets"
  end

  @doc "A zone for a shiphand: the map script and the event script."
  def shiphand_zone(map_script, event_script, event_id),
    do: start_zone(scripts: [{:map, :all, map_script, nil}, {:public_event, [event_id], event_script, nil}])
end
