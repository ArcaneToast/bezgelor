defmodule BezgelorWorld.DayOne.SettlerPlanTest do
  @moduledoc """
  What the day-one bot plans for Settler path missions, from the data (`DayOne.SettlerPlan`).
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Paths, as: PathData
  alias BezgelorWorld.DayOne.SettlerPlan

  @cache 27

  defp mission(id), do: PathData.mission(id)

  defp caches,
    do: Enum.filter(BezgelorData.Store.list(:path_missions), &(&1.pathMissionTypeEnum == @cache))

  describe "cache nodes" do
    test "CACHE: Tremor Ridge (2117) has one node, in world 51" do
      assert [%{index: 0, position: {x, _, z}, radius: r}] = SettlerPlan.unreached_nodes(mission(2117), 0, 51)
      assert_in_delta x, 3159.6, 0.1
      assert_in_delta z, -4201.6, 0.1
      assert r > 1.0
    end

    test "a node whose bit is set is reached, the others are not" do
      # 2129 (CACHE: XAS Datachrons) has six nodes.
      all = SettlerPlan.unreached_nodes(mission(2129), 0, 51)
      assert Enum.map(all, & &1.index) == [0, 1, 2, 3, 4, 5]

      rest = SettlerPlan.unreached_nodes(mission(2129), 0b000101, 51)
      assert Enum.map(rest, & &1.index) == [1, 3, 4, 5]

      assert SettlerPlan.unreached_nodes(mission(2129), 0b111111, 51) == []
    end

    test "nodes of another world are not planned for this one" do
      assert SettlerPlan.unreached_nodes(mission(2117), 0, 22) == []
      assert [%{index: 0}] = SettlerPlan.other_world_nodes(mission(2117), 0, 22)
      assert SettlerPlan.other_world_nodes(mission(2117), 0, 51) == []
    end

    test "every cache in the data has nodes, all in the one world of its episode" do
      for m <- caches() do
        world = PathData.episode(m.pathEpisodeId).worldId
        nodes = SettlerPlan.unreached_nodes(m, 0, world)
        assert nodes != [], "cache #{m.id} has no node in world #{world}"
        assert SettlerPlan.other_world_nodes(m, 0, world) == [], "cache #{m.id} has nodes outside world #{world}"
        assert length(nodes) == BezgelorWorld.Path.Missions.needed_for(m)
      end
    end

    test "the visiting order goes to the nearest node from each stop" do
      nodes = [
        %{index: 0, position: {1000.0, 0.0, 0.0}},
        %{index: 1, position: {10.0, 0.0, 0.0}},
        %{index: 2, position: {500.0, 0.0, 0.0}}
      ]

      assert nodes |> SettlerPlan.visit_order({0.0, 0.0, 0.0}) |> Enum.map(& &1.index) == [1, 2, 0]
      assert nodes |> SettlerPlan.visit_order({2000.0, 0.0, 0.0}) |> Enum.map(& &1.index) == [0, 2, 1]
      assert SettlerPlan.visit_order([], {0.0, 0.0, 0.0}) == []
    end
  end
end
