defmodule BezgelorWorld.DayOne.ExplorerPlanTest do
  @moduledoc """
  What the day-one bot plans for Explorer path missions, from the data (`DayOne.SettlerPlan` for the node
  missions it shares with the Settler's caches, `DayOne.ExplorerPlan` for the rest).
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Paths, as: PathData
  alias BezgelorWorld.DayOne.SettlerPlan

  @area 3
  @vista 15

  defp mission(id), do: PathData.mission(id)

  defp of_type(type),
    do: Enum.filter(BezgelorData.Store.list(:path_missions), &(&1.pathMissionTypeEnum == type))

  describe "area and vista nodes" do
    test "Vista 703 (Galeras) has one node and Area 846 sixteen, all in world 51" do
      assert [%{index: 0}] = SettlerPlan.unreached_nodes(mission(703), 0, 51)
      assert Enum.map(SettlerPlan.unreached_nodes(mission(846), 0, 51), & &1.index) == Enum.to_list(0..15)
      assert SettlerPlan.other_world_nodes(mission(846), 0, 51) == []
    end

    test "every vista and area in the data has nodes, as many as the server needs bits" do
      for m <- of_type(@vista) ++ of_type(@area) do
        world = PathData.episode(m.pathEpisodeId).worldId
        nodes = SettlerPlan.unreached_nodes(m, 0, world)
        other = SettlerPlan.other_world_nodes(m, 0, world)

        # Mission 1183 is the one area whose PathExplorerArea has no node with a usable place: nothing to
        # walk to (the client counts it as needing 1).
        unless m.id == 1183 do
          assert nodes ++ other != [], "mission #{m.id} has no node"
          assert length(nodes) + length(other) == BezgelorWorld.Path.Missions.needed_for(m)
        end
      end
    end
  end
end
