defmodule BezgelorWorld.Quest.QuestWorldDataTest do
  @moduledoc """
  The Northern Wilds world has what its early quests need: the spawns the
  zone instance creates include the Exile Supply Crates (CollectableUnit
  objects) of "Scattered Supplies".
  """
  use ExUnit.Case, async: false

  alias BezgelorWorld.Zone.Creatures

  test "Northern Wilds spawns its CollectableUnit quest objects" do
    {_count, cs} = Creatures.load_spawns(Creatures.new(426))

    crates =
      for {_guid, %{entity: %{creature_id: 12919}, spawn_def: spawn_def}} <- cs.creatures,
          do: spawn_def[:entity_type]

    assert length(crates) == 23
    assert Enum.all?(crates, &(&1 == 8))
  end
end
