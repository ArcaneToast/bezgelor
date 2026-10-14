defmodule BezgelorWorld.Script.BayZoneTest.Driver do
  @moduledoc false
  use BezgelorWorld.Script

  @impl true
  def on_signal(:spawn, {creature_id, position, level, faction}, _ctx), do: [{:spawn, creature_id, position, tag: :boss, level: level, faction: faction}]
  def on_signal(:advance, {event, objective, amount}, _ctx), do: [{:public_event, :advance, event, objective, amount}]
  def on_signal(:hurt, {amount, source}, _ctx), do: [{:hurt, :players, amount, source}]
  def on_signal(_name, _data, _ctx), do: :ok
end

defmodule BezgelorWorld.Script.BayZoneTest do
  @moduledoc """
  The Bay of Betrayal in a real zone, with the client oracle on every packet: the opening and the intro, the trials, Technopathy, the rival teams, the canimids,
  the corridors, the gauntlet and the charging station, Calidor and the medals.
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorData.Instances
  alias BezgelorWorld.Script.{Encounter, Registry}
  alias BezgelorWorld.Script.BayZoneTest.Driver
  alias BezgelorWorld.Scripts.BayOfBetrayal, as: Adventure
  alias BezgelorWorld.Scripts.BayOfBetrayal.Event

  @sturdy 100_000_000
  @start {-3295.86, -968.17, -5936.95}

  defp doc, do: Instances.for_world(3176)
  defp adv, do: doc()["adventure"]

  defp adventure_zone(opts \\ []) do
    difficulty = Keyword.get(opts, :difficulty, 1)

    zone =
      start_zone(
        scripts: [{:map, :all, Driver, nil}, {:map, :all, Adventure, nil}, {:public_event, [672, 674, 675, 676, 695], Event, nil}] ++ Keyword.get(opts, :extra, []),
        instance: %{kind: :adventure, owner: nil, difficulty: difficulty, defeated: []}
      )

    player = join(zone, Keyword.get(opts, :player, position: @start))

    assert eventually(fn -> public_events(zone)[673] end, 3_000),
           "the adventure did not start: #{inspect(script_errors(zone), limit: 4)} #{inspect(script_list(zone), limit: 6)}"

    {zone, player}
  end

  defp join(zone, opts) do
    guid = enter(zone, connection(), opts)
    health = Keyword.get(opts, :health, @sturdy)
    :ok = Instance.update_entity(zone, guid, &%{&1 | health: health, max_health: health})
    guid
  end

  defp map_state(zone), do: script_state(zone, "BayOfBetrayal")
  defp signal(zone, name, data \\ nil), do: Instance.scripts(zone, {:signal_maps, name, data})

  defp status_of(zone, event, objective) do
    case public_events(zone)[event] do
      %{objective_states: states} -> Enum.find_value(states, &if(&1.id == objective, do: &1.status))
      _ -> nil
    end
  end

  defp count_of(zone, event, objective) do
    case public_events(zone)[event] do
      %{objective_states: states} -> Enum.find_value(states, &if(&1.id == objective, do: &1.count))
      _ -> nil
    end
  end

  defp step_until(zone, fun, what, timeout \\ 5_000),
    do: assert(eventually(fn -> fun.() end, timeout), "#{what}: #{inspect(Map.take(map_state(zone) || %{}, [:stage, :current, :killed]), limit: 12)} #{inspect(script_errors(zone), limit: 3)} #{inspect(summary(zone), limit: :infinity)}")

  # (what the events stand at: id => [{objective, status, count}])
  defp summary(zone) do
    for {id, %{objective_states: states}} <- public_events(zone), into: %{}, do: {id, for(o <- states, o.status != :inactive, do: {o.id, o.status, o.count})}
  end

  defp field(zone), do: Instance.creatures_in_range(zone, @start, 3000.0, true)
  defp of_ids(zone, ids), do: Enum.filter(field(zone), &(&1.entity.creature_id in ids))

  describe "the opening and the intro" do
    test "the first player: the adventure's event and the intro, three attackers of Herald Anku'mar, the medals active" do
      {zone, _player} = adventure_zone()
      step_until(zone, fn -> public_events(zone)[672] && status_of(zone, 672, 4564) == :active end, "the intro is on")
      assert eventually(fn -> length(of_ids(zone, [69_994])) == 3 end, 3_000), "the three attackers"
      for medal <- [5243, 5244, 5245], do: assert(status_of(zone, 673, medal) == :active)
      assert script_errors(zone) == []
    end
  end

  # -- helpers for the run ----------------------------------------------------------------------------------------------------------

  defp advance(zone, event, objective, amount \\ 1), do: signal(zone, :advance, {event, objective, amount})

  defp kill_ids(zone, player, ids) do
    for c <- of_ids(zone, ids), do: damage(zone, c.entity.guid, player, @sturdy)
    Process.sleep(150)
    for c <- of_ids(zone, ids), do: damage(zone, c.entity.guid, player, @sturdy)
  end

  defp move(zone, player, {x, y, z}), do: Instance.update_entity(zone, player, &%{&1 | position: {x / 1, y / 1, z / 1}})
  defp at(name), do: List.to_tuple(adv()["places"][name])

  defp event_active?(zone, id), do: public_events(zone)[id] != nil

  # The intro: kill the attackers, talk, hear the speech.
  defp play_intro(zone, player) do
    step_until(zone, fn -> length(of_ids(zone, [69_994])) == 3 end, "attackers")
    kill_ids(zone, player, [69_994])
    step_until(zone, fn -> status_of(zone, 672, 4357) == :active end, "talk is active")
    advance(zone, 672, 4357)
    step_until(zone, fn -> status_of(zone, 672, 4563) == :active end, "the speech")
    advance(zone, 672, 4563)
    step_until(zone, fn -> event_active?(zone, 674) end, "the Trial of Will", 8_000)
  end

  # The Trial of Will: the race to the cave (the player stands in it), the Evocator, the speech, three waves.
  defp play_will(zone, player) do
    step_until(zone, fn -> status_of(zone, 674, 4362) == :succeeded or status_of(zone, 674, 4363) == :active end, "the cave was reached")
    advance(zone, 674, 4363)
    step_until(zone, fn -> status_of(zone, 674, 4672) == :active end, "the Evocator speaks")
    advance(zone, 674, 4672)
    wave_ids = [68_325, 68_326, 68_337, 67_700]

    for n <- 1..3 do
      step_until(zone, fn -> of_ids(zone, wave_ids) != [] and map_state(zone).will_wave == n end, "wave #{n} stands", 10_000)
      kill_ids(zone, player, wave_ids)
      step_until(zone, fn -> count_of(zone, 674, 4364) == n or status_of(zone, 674, 4364) == :succeeded end, "wave #{n} counted", 8_000)
    end

    step_until(zone, fn -> event_active?(zone, 675) end, "the Trial of Cunning", 8_000)
  end

  describe "debug" do
    test "debug the will chain" do
      {zone, player} = adventure_zone()
      play_intro(zone, player)
      step_until(zone, fn -> status_of(zone, 674, 4363) == :active end, "talk")
      advance(zone, 674, 4363)
      step_until(zone, fn -> status_of(zone, 674, 4672) == :active end, "speech")
      advance(zone, 674, 4672)
      Process.sleep(500)
      IO.inspect(summary(zone), label: "SUMMARY", limit: :infinity)
      IO.inspect(Enum.filter(actions(zone), fn {_, a} -> match?({:public_event, _, _, _}, a) or match?({:public_event, _, _, _, _}, a) end), label: "ACTIONS", limit: :infinity)
    end
  end

  describe "the Trial of Will and the first rival team" do
    test "the intro, the cave, the Evocator, three waves; then Team Alpha waits on the overlook and the Trial of Cunning begins" do
      {zone, player} = adventure_zone()
      play_intro(zone, player)
      assert status_of(zone, 673, 4713) == :active
      play_will(zone, player)
      assert count_of(zone, 673, 4713) == 1 or status_of(zone, 673, 4713) == :succeeded
      s = map_state(zone)
      team = Enum.at(s.teams, 0)
      ids = for m <- adv()["rivals"]["teams"][team], do: m["creature"]
      assert eventually(fn -> length(of_ids(zone, ids)) == 5 end, 3_000), "five of team #{team}"
      assert status_of(zone, 673, 4629) == :active and status_of(zone, 673, 4360) == :active
      assert script_errors(zone) == []
    end
  end
end
