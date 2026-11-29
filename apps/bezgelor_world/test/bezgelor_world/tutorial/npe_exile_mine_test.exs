defmodule BezgelorWorld.Tutorial.NpeExileMineTest do
  @moduledoc """
  The Bigger Explosive Sim-Mine (73667) of the Exile lane's The Face of the Enemy (10518). Owner report
  (vm1, build f34a9012e1): of the three mines only the first and the third could be used.

  The step is objective 21340, "Detonate the $(creature=73667) and avoid the telegraph": an
  ActivateEntity whose `data` is 0 in the client's table (the Dominion twin 21314 names a creature), with
  a map marker on the mine itself (WorldLocation2 51663). Read as it stands, that is a place to reach
  (`ObjectiveRules.location_objective?/1`), so the step was done as the player walked up to the mine.
  The client offers the mine only while that step is active: its Creature2 prerequisiteIdAnimState 41828
  is IsObjectiveActive (43) of 10518 objective index 2 (or 10524's). So the mine stopped offering itself
  before the player reached it, and never went off. The tutorial credits the step from the mine
  (`Tutorial.activated/5`, the spec's `objectives.mines`); the walk must not.

  Every packet the player is sent is checked by the client's parser (ScriptCase).
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorCore.Telegraph
  alias BezgelorWorld.Quest.{MemoryStore, ObjectiveRules}
  alias BezgelorWorld.Script.EncounterSpec
  alias BezgelorWorld.Scripts.HycrestInsurrection.Mine
  alias BezgelorWorld.Scripts.TutorialMap

  @quest 10_518
  # The Bigger Explosive Sim-Mine of the Exile lane (NF capture spawn, on WorldLocation2 51663); objective
  # index 2 of 10518 (21340).
  @mine 73_667
  @at {-87.8594, -868.72217, 414.038}
  @index 2

  setup do
    id = 63_000 + System.unique_integer([:positive])
    MemoryStore.reset(id)
    on_exit(fn -> MemoryStore.reset(id) end)

    # The chain before it is done; The Face of the Enemy has its beasts and the first mine done.
    for q <- [10_513, 10_527, 10_529],
        do: MemoryStore.save_quest(id, %{id: q, state: 3, flags: 0, objectives: [], reset: nil})

    MemoryStore.save_quest(id, %{
      id: @quest,
      state: 1,
      flags: 0,
      objectives: [5, 1, 0, 0, 0, 0],
      reset: nil
    })

    zone =
      start_zone(
        world_id: 3460,
        instance_id: 730_000 + System.unique_integer([:positive]),
        scripts: [{:map, :all, TutorialMap, nil} | mine_bindings()]
      )

    {:ok, id: id, zone: zone}
  end

  defp mine_bindings do
    for {_source, spec} <- EncounterSpec.load_instance_encounters(),
        spec.creature_id in [73_463, 73_667, 73_668],
        do: {:creature, [spec.creature_id], Mine, spec}
  end

  defp quest(id), do: id |> MemoryStore.dump() |> get_in([:quests, @quest])
  defp progress(id), do: Enum.at(quest(id).objectives, @index)

  defp stand(zone, guid, {x, y, z} = target, d) do
    me = {x + d, y, z}
    Instance.player_moved(zone, guid, me, {Telegraph.angle_to(me, target), 0.0, 0.0})
    _ = Instance.info(zone)
  end

  test "the step is the mine's, not a place: walking up to the mine leaves it to do", %{
    id: id,
    zone: zone
  } do
    {:ok, info} = BezgelorWorld.Quest.Info.get(@quest)
    objective = Enum.at(info.objectives, @index)
    assert {objective.id, objective.type, objective.data} == {21_340, 5, 0}
    refute ObjectiveRules.location_objective?(objective)

    guid =
      enter(zone, connection(),
        id: id,
        position: {-60.0, -868.7, 414.0},
        character: [level: 1],
        health: 100_000,
        luck: false
      )

    [mine | _] =
      eventually(fn -> match?([_ | _], l = creatures_of(zone, @mine, @at, 3.0)) && l end, 2_000) ||
        flunk("no mine")

    # Up to the mine, as a player does to use it: the step stays active, so the client keeps offering it.
    for d <- [12.0, 6.0, 1.5], do: stand(zone, guid, @at, d)
    Process.sleep(200)
    assert progress(id) == 0, "the walk did the mine's step: #{inspect(quest(id))}"

    # Armed (Dismantle Explosive Mine, 2 s): the step is done by the mine.
    _ = collect_packets(200)
    Instance.activate_unit(zone, guid, mine.entity.guid, :cast, 7)
    _ = await_packet(:server_spell_confirm_cast, 1_000)

    assert eventually(fn -> progress(id) == 1 end, 3_500),
           "the mine did not credit its step: #{inspect(quest(id))}"
  end
end
