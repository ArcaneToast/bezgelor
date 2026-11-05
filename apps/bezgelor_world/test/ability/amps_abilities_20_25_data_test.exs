defmodule BezgelorWorld.Ability.AmpsAbilities20To25DataTest do
  @moduledoc """
  The numbers behind the wire test of levels 20 to 25 (`e2e/amps_abilities_20_25_test.exs`) and
  docs/design/abilities-amps-20-25.md, from the data alone: AMP power and tier points per level, the
  abilities SpellLevel grants per level, and whether the AMP-gated abilities can be held together.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.{Abilities, Amps, Store}
  alias BezgelorProtocol.AbilityPackets
  alias BezgelorWorld.AmpWire

  @classes [1, 2, 3, 4, 5, 7]

  defp character(class, level), do: %{class: class, level: level, id: nil}

  defp bases(class, levels, gated?) do
    for e <- Store.get_class_spell_levels(class),
        e.characterLevel in levels,
        e.prerequisiteId != 0 == gated?,
        uniq: true,
        do: AbilityPackets.spell4_base(e.spell4Id)
  end

  test "AMP power is 7 at level 10 and one more per level; tier points one per level from 10" do
    for {level, power, points} <- [
          {20, 17, 11},
          {21, 18, 12},
          {22, 19, 13},
          {23, 20, 14},
          {24, 21, 15},
          {25, 22, 16}
        ] do
      assert Abilities.amp_power(level) == power
      assert Abilities.tier_points(level) == points
    end
  end

  test "the abilities of each level 21 to 25 are the level's ungated SpellLevel rows" do
    for class <- @classes, level <- 21..25 do
      new =
        AbilityPackets.abilities(character(class, level), []) --
          AbilityPackets.abilities(character(class, level - 1), [])

      assert Enum.sort(new) == Enum.sort(bases(class, [level], false)),
             "class #{class} level #{level}"
    end
  end

  test "per class: two ungated abilities at 22 and at 24, none at 21, 23 and 25, nothing AMP-gated" do
    for class <- @classes do
      assert length(bases(class, [22], false)) == 2
      assert length(bases(class, [24], false)) == 2
      assert bases(class, [21, 23, 25], false) == []
      assert bases(class, 21..25, true) == []
    end
  end

  test "the gated abilities are the level 16 ones, and each still fits at every level of the band" do
    for class <- @classes, {spell4, amp} <- AmpWire.gated_rows(class) do
      base = AbilityPackets.spell4_base(spell4)
      set = AmpWire.cheapest_set(class, [amp])
      assert Amps.power_used(set) == 13

      for level <- 20..25 do
        refute base in AbilityPackets.abilities(character(class, level), [])
        assert base in AbilityPackets.abilities(character(class, level), [amp])

        assert Amps.validate(set, %{class: class, level: level, bonus_power: 0, unlocked: []}) ==
                 :ok
      end
    end
  end

  test "no two gate AMPs fit together at level 25: a pair costs 26 power, all three 39" do
    for class <- @classes do
      [a, b, c] = for {_spell4, amp} <- AmpWire.gated_rows(class), do: amp

      costs =
        for amps <- [[a, b], [a, c], [b, c], [a, b, c]],
            do: Amps.power_used(AmpWire.cheapest_set(class, amps))

      # the cheapest pair found costs 26 power (twice one), which a character has at level 29; all three, 39 (level 42)
      assert costs == [26, 26, 26, 39]
      assert Enum.all?(costs, &(&1 > Abilities.amp_power(25)))
      assert Enum.find(1..50, &(Abilities.amp_power(&1) >= 26)) == 29
    end
  end
end
