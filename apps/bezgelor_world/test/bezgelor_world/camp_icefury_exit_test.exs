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

  test "one Dominion cruiser and one set of ship controls stand in Camp Icefury, the ship clear of the panel, with its model" do
    {:ok, defs, designed} = Creatures.world_spawn_defs(426)
    controls = for d <- defs, d.creature_id == @ship_controls, do: d.position
    # The capture holds two control units; the second is retired (the owner's "duplicate panels").
    assert length(controls) == 1

    # The owner read the camp as a one-ship landing area (retest 2026-11-30): one ship, not two.
    assert [ship] = for(d <- defs, d.creature_id in @cruisers, do: d)
    assert ship.creature_id == 20_990
    assert ship in designed
    assert ship.display_info == 24_401
    assert ship.designed

    # Near the controls, but not on top of them: the panel stays in view and in reach.
    for c <- controls do
      assert dist(c, ship.position) > 8.0
      assert dist(c, ship.position) < 25.0
    end
  end
end
