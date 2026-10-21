defmodule BezgelorWorld.Quest.DatacubePressTest do
  @moduledoc """
  bez-c57: "Access the Eldan Datacube" (The Icing on the Cake 5907, QuestObjective 8884,
  SucceedCSI on "DATACUBE: Skeletal Catalyst" 40187, Datacube 230) was completed only by walking
  past it until bez-ie6. The unit has no activate spell and no prompt, but a `datacubeId`: the
  client's "Datacube" activation sends ClientActivateUnit for it (`ObjectiveRules.spell_less?/1`).
  """
  use BezgelorWorld.ScriptCase, async: false

  alias BezgelorWorld.Quest.{MemoryStore, ObjectiveRules}

  @quest 5907
  @datacube 40_187
  # Its designed spawn on the objective's marker (WorldLocation2 19452 = Datacube 230's own
  # WorldLocation2 48020) in the Exo-Lab A37 data vault, Deradune.
  @datacube_at {-5099.409, -1207.511, 595.189}

  defp objectives(id),
    do: (id |> MemoryStore.dump() |> get_in([:quests, @quest]) || %{})[:objectives]

  test "the datacube is pressed with ClientActivateUnit and is not inert" do
    assert ObjectiveRules.spell_less?(@datacube)
    refute ObjectiveRules.inert_scenery?(@datacube)
    # The quest target the text names (26217) has an activate spell: ClientActivateUnitCast.
    refute ObjectiveRules.spell_less?(26_217)
  end

  describe "in the data vault" do
    setup do
      id = 72_000 + System.unique_integer([:positive])
      MemoryStore.reset(id)
      on_exit(fn -> MemoryStore.reset(id) end)
      MemoryStore.save_quest(id, %{id: @quest, state: 1, flags: 2, objectives: [0], reset: nil})
      zone = start_zone(world_id: 22, instance_id: 820_000 + System.unique_integer([:positive]))
      [cube] = creatures_of(zone, @datacube, @datacube_at, 5.0)
      {:ok, id: id, zone: zone, cube: cube}
    end

    test "walking past it does not access it; pressing it does", %{id: id, zone: zone, cube: cube} do
      {x, y, z} = @datacube_at

      guid =
        enter(zone, connection(),
          id: id,
          position: {x + 30.0, y, z},
          character: [level: 13, faction_id: 166]
        )

      collect_packets(200)

      Instance.player_moved(zone, guid, {x + 1.0, y, z}, nil)
      Instance.player_moved(zone, guid, {x - 1.0, y, z + 1.0}, nil)
      _ = Instance.info(zone)
      assert objectives(id) == [0]

      Instance.activate_unit(zone, guid, cube.entity.guid, :plain)
      _ = Instance.info(zone)
      assert objectives(id) == [1]
    end
  end
end
