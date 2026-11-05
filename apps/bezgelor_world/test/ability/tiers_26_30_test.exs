defmodule BezgelorWorld.Ability.Tiers26To30Test do
  @moduledoc """
  Ability tiers in levels 26 to 30 (docs/design/abilities-amps-26-30.md): the one tier index the band
  opens is 6 (the fifth upgrade, Spell4TierRequirements level 30); tier points are 17 at level 26 to 21
  at level 30. For every class, an ability with six tiers or more can be held at tier 6 at level 30,
  and not at level 29, through the same request the client's action set builder sends.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Abilities
  alias BezgelorDb.ActionSets
  alias BezgelorProtocol.AbilityPackets
  alias BezgelorWorld.Ability.Loadout

  @now ~U[2026-10-11 12:00:00.000000Z]
  @classes [1, 2, 3, 4, 5, 7]

  defp ctx(class, level) do
    %{
      level: level,
      class: class,
      known: AbilityPackets.abilities(%{class: class, level: level, id: nil}, []),
      alive?: true,
      in_combat?: false,
      now: @now
    }
  end

  defp request(base, tier), do: %{spec: 0, actions: [base], tiers: [{base, tier}], amps: []}

  test "tier index 6 opens at level 30, none else in the band" do
    assert Abilities.tier_level(5) == 25
    assert Abilities.tier_level(6) == 30
    assert Abilities.tier_level(7) == 35
  end

  test "per class: tier 6 of a six-tier ability is refused at level 29 and held at level 30" do
    for class <- @classes do
      known = AbilityPackets.abilities(%{class: class, level: 30, id: nil}, [])
      base = Enum.find(known, &(Abilities.max_tier(&1) >= 6))
      assert base, "class #{class} has no ability with six tiers"
      cost = Abilities.tier_total_cost(base, 6)
      assert cost > 0 and cost <= Abilities.tier_points(30)

      assert {:error, :spell_action_set_prereq_false} =
               Loadout.apply_request(ActionSets.new_state(), ctx(class, 29), request(base, 6))

      assert {:ok, st, changes} =
               Loadout.apply_request(ActionSets.new_state(), ctx(class, 30), request(base, 6))

      assert Loadout.tier(st, base) == 6
      assert changes.tiers == [{base, 1, 6}]
      assert Loadout.available_tier_points(st, 0, 30) == Abilities.tier_points(30) - cost
      assert Abilities.tier_spell4(base, 6)
    end
  end
end
