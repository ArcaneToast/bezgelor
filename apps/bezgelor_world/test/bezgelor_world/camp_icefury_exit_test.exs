defmodule BezgelorWorld.CampIcefuryExitTest do
  @moduledoc """
  The way out of the Northern Wilds, "More Important Than Revenge" (3963, objective 5201;
  production reports 47, 53, 58, 59, 85, 89, 141; bez-ujtb): the Dominion ships of Camp Icefury
  are in the world, and using their controls takes the player to Tremor Ridge in Algoroc.
  """
  use ExUnit.Case, async: true

  alias BezgelorWorld.ObjectiveTeleports
  alias BezgelorWorld.Zone.Creatures

  @ship_controls 27196
  @cruisers [20990, 20991]

  defp log(quests),
    do: %{
      quests:
        Map.new(quests, fn {id, objectives} -> {id, %{state: 1, objectives: objectives}} end)
    }

  defp dist([ax, ay, az], [bx, by, bz]),
    do: :math.sqrt((ax - bx) ** 2 + (ay - by) ** 2 + (az - bz) ** 2)

  test "using the ship controls (5201) takes the player to Tremor Ridge, where the quest is handed in" do
    assert [entry] = ObjectiveTeleports.completed(log([{3963, [0]}]), log([{3963, [1]}]))
    assert entry.objective == 5201
    # Algoroc (world 51, zone 23): the quest's "Report to Deadeye Brightland at Tremor Ridge".
    assert entry.to.world_id == 51
    assert entry.to.world_zone == 23

    {:ok, defs, _} = Creatures.world_spawn_defs(51)
    assert [brightland | _] = for(d <- defs, d.creature_id == 16_622, do: d)

    {x, y, z} = entry.to.position
    assert dist([x, y, z], brightland.position) < 5.0

    # Nobody else is moved: not before the step, not another quest.
    assert ObjectiveTeleports.completed(log([{3963, [0]}]), log([{3963, [0]}])) == []
    assert ObjectiveTeleports.completed(nil, nil) == []
  end

  test "both Dominion cruisers stand in Camp Icefury, each beside a pair of ship controls, with their models" do
    {:ok, defs, designed} = Creatures.world_spawn_defs(426)
    controls = for d <- defs, d.creature_id == @ship_controls, do: d.position
    assert length(controls) == 2

    for id <- @cruisers do
      assert [ship] = for(d <- defs, d.creature_id == id, do: d)
      assert ship in designed
      assert ship.display_info in [24_401, 24_402]
      assert ship.designed
      # Close enough to the controls to be "inside" the ship for a player at the controls.
      assert Enum.any?(controls, &(dist(&1, ship.position) < 20.0))
    end

    # The two ships are two ships: one model each, not stacked.
    [a, b] = for id <- @cruisers, d <- defs, d.creature_id == id, do: d.position
    assert dist(a, b) > 10.0
  end
end
