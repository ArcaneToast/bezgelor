defmodule BezgelorWorld.Ability.AmpsAbilities15To20DataTest do
  @moduledoc """
  The numbers behind the wire test of levels 15 to 20 (`e2e/amps_abilities_15_20_test.exs`) and
  docs/design/abilities-amps-15-20.md, from the data alone: AMP power and tier points per level, the
  abilities SpellLevel grants per level and the AMP gate, and what the gate AMPs cost.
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
          {15, 12, 6},
          {16, 13, 7},
          {17, 14, 8},
          {18, 15, 9},
          {19, 16, 10},
          {20, 17, 11}
        ] do
      assert Abilities.amp_power(level) == power
      assert Abilities.tier_points(level) == points
    end
  end

  test "the abilities of each level 16 to 20 are the level's ungated SpellLevel rows" do
    for class <- @classes, level <- 16..20 do
      new =
        AbilityPackets.abilities(character(class, level), []) --
          AbilityPackets.abilities(character(class, level - 1), [])

      assert Enum.sort(new) == Enum.sort(bases(class, [level], false)),
             "class #{class} level #{level}"
    end
  end

  test "per class: three AMP-gated abilities at 16, two ungated at 18 and at 20, none at 17 and 19" do
    for class <- @classes do
      assert length(bases(class, [16], true)) == 3
      assert bases(class, [16], false) == []
      assert length(bases(class, [18], false)) == 2
      assert length(bases(class, [20], false)) == 2
      assert bases(class, [17, 19], false) ++ bases(class, [17, 19], true) == []
      assert bases(class, [18, 20], true) == []
    end
  end

  test "a gated ability is granted only with its AMP, and only from level 16" do
    for class <- @classes, {spell4, amp} <- AmpWire.gated_rows(class) do
      base = AbilityPackets.spell4_base(spell4)
      refute base in AbilityPackets.abilities(character(class, 20), [])
      assert base in AbilityPackets.abilities(character(class, 20), [amp])
      refute base in AbilityPackets.abilities(character(class, 15), [amp])
      assert base in AbilityPackets.abilities(character(class, 16), [amp])
    end
  end

  test "each gate AMP takes 13 power with the AMPs that open its ring: level 16 is the first it fits" do
    for class <- @classes, {_spell4, amp} <- AmpWire.gated_rows(class) do
      set = AmpWire.cheapest_set(class, [amp])
      assert Amps.power_used(set) == 13
      assert Amps.validate(set, %{class: class, level: 16, bonus_power: 0, unlocked: []}) == :ok

      assert {:error, :not_enough_power, nil} =
               Amps.validate(set, %{class: class, level: 15, bonus_power: 0, unlocked: []})
    end
  end

  test "the three gate AMPs together do not fit before level 20: one at a time in the band" do
    for class <- @classes do
      amps = for {_spell4, amp} <- AmpWire.gated_rows(class), do: amp
      set = AmpWire.cheapest_set(class, amps)
      assert Amps.power_used(set) > Abilities.amp_power(20)
    end
  end
end
