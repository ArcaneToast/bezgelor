defmodule BezgelorWorld.Script.DoomthornTest do
  @moduledoc """
  Doomthorn the Ancient is a retired world boss (Level 2 means Level 1: there is no fight in the final game, see
  `docs/world-bosses/doomthorn-the-ancient.md`). These tests hold that reading to the data:

    * the corpse (Creature2 45570, "[WB] Retired - Doomthorn the Ancient - Boss Corpse") is a captured spawn of
      Eastern (world 51) at (6251.9, -896.7, -2468.1) and nothing scripts it;
    * no encounter, world boss script block, public event definition or event 591 exists for him.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorWorld.Script.Registry

  @corpse 45_570

  test "the corpse stands in Eastern at the captured position" do
    assert {:ok, creature} = Store.get_creature_full(@corpse)
    assert creature.creature2DifficultyId == 0
    assert creature.minLevel == 50

    assert [spawn] = Store.get_spawns_for_creature(@corpse)
    assert %{position: [x, y, z]} = spawn
    assert_in_delta x, 6251.879, 0.01
    assert_in_delta y, -896.721, 0.01
    assert_in_delta z, -2468.137, 0.01

    world = Enum.find(Store.get_all_spawn_zones(), fn zone -> Enum.any?(zone.creature_spawns, &(&1.creature_id == @corpse)) end)
    assert world.world_id == 51
  end

  test "nothing scripts him: no creature binding, no world boss block, no public event" do
    assert Registry.lookup(:creature, @corpse) == []
    refute Enum.any?(Map.values(Registry.world_bosses()), &(&1.creature_id == @corpse or &1.slug =~ "doomthorn"))
    refute Enum.any?(BezgelorData.Instances.world_bosses(), &(&1["slug"] =~ "doomthorn"))
    # Jabbithole's event for him (591) is not in the final client's table.
    assert :error = Store.get_public_event(591)
    refute Map.has_key?(BezgelorWorld.PublicEvent.Definitions.all(), 591)
  end
end
