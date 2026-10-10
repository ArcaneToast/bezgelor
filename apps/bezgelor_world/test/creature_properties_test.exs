defmodule BezgelorWorld.CreaturePropertiesTest do
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorWorld.CreatureProperties

  # Creature2 30515 (a Northern Wilds hostile): archetype, difficulty and tier rows.
  @creature 30515

  defp multiplier(table, id, property) do
    {:ok, %{multipliers: m}} = Store.get(table, id)
    Enum.at(m, property)
  end

  test "level properties x archetype x difficulty x tier" do
    {:ok, c} = Store.get(:creatures, @creature)
    {:ok, %{values: row}} = Store.get(:creature_levels, 4)

    expected =
      Enum.at(row, 7) * multiplier(:creature_archetypes, c.archetype_id, 7) *
        multiplier(:creature_difficulties, c.difficulty_id, 7) *
        multiplier(:creature_tiers, c.tier_id, 7)

    assert_in_delta CreatureProperties.property(@creature, 4, 7), expected, 1.0e-6
    assert CreatureProperties.max_health(@creature, 4) == trunc(expected)
    assert CreatureProperties.max_health(@creature, 4) == 290
  end

  test "properties from 100 up use the last CreatureLevel row" do
    last = length(Store.list(:creature_levels))
    {:ok, %{values: row}} = Store.get(:creature_levels, last)
    {:ok, c} = Store.get(:creatures, @creature)

    expected =
      Enum.at(row, 1) * multiplier(:creature_archetypes, c.archetype_id, 101) *
        multiplier(:creature_difficulties, c.difficulty_id, 101) *
        multiplier(:creature_tiers, c.tier_id, 101)

    assert_in_delta CreatureProperties.property(@creature, 4, 101), expected, 1.0e-6
  end

  test "properties/2 agrees with property/3" do
    all = CreatureProperties.properties(@creature, 4)
    assert map_size(all) == 200

    for p <- [0, 7, 35, 42, 101, 141, 175] do
      assert_in_delta all[p], CreatureProperties.property(@creature, 4, p), 1.0e-9
    end
  end

  test "health grows with level" do
    assert CreatureProperties.max_health(@creature, 10) >
             CreatureProperties.max_health(@creature, 4)
  end
end
