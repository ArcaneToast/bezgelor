defmodule BezgelorWorld.Ability.AmpsAbilities26To30DataTest do
  @moduledoc """
  The numbers behind the wire test of levels 26 to 30 (`e2e/amps_abilities_26_30_test.exs`) and
  docs/design/abilities-amps-26-30.md, from the data alone: AMP power and tier points per level, the
  abilities SpellLevel grants per level, and whether the AMP-gated abilities can be held together
  (the first pair fits at level 29, inside this band).
  """
  use ExUnit.Case, async: true

  alias BezgelorData.{Abilities, Amps, Store}
  alias BezgelorProtocol.AbilityPackets
  alias BezgelorWorld.AmpWire

  @classes [1, 2, 3, 4, 5, 7]

  defp character(class, level), do: %{class: class, level: level, id: nil}

  defp rows(class, levels), do: Enum.filter(Store.get_class_spell_levels(class), &(&1.characterLevel in levels))

  test "AMP power is 7 at level 10 and one more per level; tier points one per level from 10" do
    for {level, power, points} <- [
          {26, 23, 17},
          {27, 24, 18},
          {28, 25, 19},
          {29, 26, 20},
          {30, 27, 21}
        ] do
      assert Abilities.amp_power(level) == power
      assert Abilities.tier_points(level) == points
    end
  end

  test "SpellLevel has no row for any class at levels 26 to 30: the band grants no new ability" do
    for class <- @classes do
      assert rows(class, 26..30) == [], "class #{class}"

      for level <- 26..30 do
        assert AbilityPackets.abilities(character(class, level), []) ==
                 AbilityPackets.abilities(character(class, 25), []),
               "class #{class} level #{level}"
      end
    end
  end

  test "every class has SpellLevel rows (the table is loaded) and none below level 26 is lost at 30" do
    for class <- @classes do
      assert rows(class, 1..25) != []
      assert Enum.max(Enum.map(Store.get_class_spell_levels(class), & &1.characterLevel)) >= 25
    end
  end

  test "the gated abilities are still granted only with their AMP at every level 26 to 30" do
    for class <- @classes, {spell4, amp} <- AmpWire.gated_rows(class) do
      base = AbilityPackets.spell4_base(spell4)

      for level <- 26..30 do
        refute base in AbilityPackets.abilities(character(class, level), [])
        assert base in AbilityPackets.abilities(character(class, level), [amp])
      end
    end
  end

  test "a pair of gate AMPs costs 26 power: refused at level 28, legal at level 29 (all three: 39, level 42)" do
    for class <- @classes do
      gates = for {_spell4, amp} <- AmpWire.gated_rows(class), do: amp
      assert length(gates) == 3
      [a, b, c] = gates

      for pair <- [[a, b], [a, c], [b, c]] do
        set = AmpWire.cheapest_set(class, pair)
        assert Amps.power_used(set) == 26

        assert {:error, :not_enough_power, nil} =
                 Amps.validate(set, %{class: class, level: 28, bonus_power: 0, unlocked: []})

        assert Amps.validate(set, %{class: class, level: 29, bonus_power: 0, unlocked: []}) == :ok

        for level <- 29..30 do
          for amp <- pair,
              {spell4, ^amp} <- AmpWire.gated_rows(class),
              do: assert(AbilityPackets.spell4_base(spell4) in AbilityPackets.abilities(character(class, level), pair))
        end
      end

      all = AmpWire.cheapest_set(class, gates)
      assert Amps.power_used(all) == 39
      assert {:error, :not_enough_power, nil} = Amps.validate(all, %{class: class, level: 30, bonus_power: 0, unlocked: []})
      assert Enum.find(1..50, &(Abilities.amp_power(&1) >= 39)) == 42
    end
  end
end
