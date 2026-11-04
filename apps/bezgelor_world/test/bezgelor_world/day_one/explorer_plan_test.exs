defmodule BezgelorWorld.DayOne.ExplorerPlanTest do
  @moduledoc """
  What the day-one bot plans for Explorer path missions, from the data (`DayOne.SettlerPlan` for the node
  missions it shares with the Settler's caches, `DayOne.ExplorerPlan` for the rest).
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Paths, as: PathData
  alias BezgelorWorld.DayOne.{ExplorerPlan, SettlerPlan}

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

  describe "doors" do
    @door 12

    test "a door with an entrance is opened by activating it; one with a kill group also by killing" do
      # 788 (door 12): the surface entrance 21134 only.
      assert {:ok, %{activate: [21134], kill: []}} = ExplorerPlan.door_plan(mission(788), fn _ -> true end)

      # 789 (door 13): kill group 7776 (21222) and two surface entrances.
      assert {:ok, %{activate: [57037, 57048], kill: [21222]}} = ExplorerPlan.door_plan(mission(789), fn _ -> true end)

      # Only what has a spawn in the world is planned.
      assert {:ok, %{activate: [], kill: [21222]}} = ExplorerPlan.door_plan(mission(789), &(&1 == 21222))
    end

    test "a door that names no creature, or none with a spawn, is a gap with its reason" do
      # 704 (door 4) and 1339 (door 36): no target group, entrances of creature 0.
      assert {:error, :no_door_creature} = ExplorerPlan.door_plan(mission(704), fn _ -> true end)
      assert {:error, :no_door_creature} = ExplorerPlan.door_plan(mission(1339), fn _ -> true end)
      assert {:error, {:door_no_spawn, [21134]}} = ExplorerPlan.door_plan(mission(788), fn _ -> false end)

      text = ExplorerPlan.describe_gap(704, :no_door_creature)
      assert text =~ "path mission 704"
      assert text =~ "server gap"
    end

    test "the rows the plan reads are the ones the server credits" do
      for m <- of_type(@door) do
        plan = ExplorerPlan.door_plan(m, fn _ -> true end)

        case BezgelorWorld.Path.Explorer.door_creatures(m) do
          [] ->
            assert plan == {:error, :no_door_creature}

          creatures ->
            assert {:ok, %{activate: a, kill: k}} = plan
            assert Enum.sort(a ++ k) == Enum.sort(creatures)
        end
      end
    end
  end
end
