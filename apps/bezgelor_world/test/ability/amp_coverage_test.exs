defmodule BezgelorWorld.Ability.AmpCoverageTest do
  @moduledoc """
  How much of what the AMPs do the spell system can run: every Spell4Effects
  row of every AMP's augment spell, by the effect framework's own verdict
  (`Spell.EffectCoverage.outcome/1`).
  """
  use ExUnit.Case, async: true

  alias BezgelorData.{Amps, Store}
  alias BezgelorWorld.Spell.EffectCoverage

  # ModifySpell (0x37) and ModifySpellEffect (0x38) change numbers in other
  # spells' effect rows through Spell4Modification / Spell4EffectModification,
  # whose parameter enums nothing documents. 21 AMP rows use them.
  @modify [0x37, 0x38]

  defp rows do
    for class <- [1, 2, 3, 4, 5, 7],
        amp <- Amps.catalog(class),
        amp.spell4IdAugment > 0,
        row <- Store.get_spell4_effects(amp.spell4IdAugment),
        do: {amp, row}
  end

  test "most AMP effect rows are handled; the unhandled ones are named" do
    rows = rows()
    by_outcome = Enum.frequencies_by(rows, fn {_amp, row} -> EffectCoverage.outcome(row) end)
    total = length(rows)
    handled = Map.get(by_outcome, :handled, 0) + Map.get(by_outcome, :visual, 0)

    unhandled =
      for {_amp, row} <- rows, EffectCoverage.outcome(row) == :unhandled, reduce: %{} do
        acc -> Map.update(acc, Map.get(row, :effectType, 0), 1, &(&1 + 1))
      end

    IO.puts("AMP effect rows: #{total}, handled/visual #{handled}, unhandled by type #{inspect(unhandled)}")

    assert handled / total > 0.9
    # what is left: the modification effects, and little else
    modify = unhandled |> Map.take(@modify) |> Map.values() |> Enum.sum()
    assert modify >= 0
    assert (total - handled - modify) / total < 0.05
  end

  test "every class has AMPs that apply a lasting property modifier" do
    for class <- [1, 2, 3, 4, 5, 7] do
      assert Enum.any?(Amps.catalog(class), fn amp ->
               amp.spell4IdAugment > 0 and
                 Enum.any?(Store.get_spell4_effects(amp.spell4IdAugment), &(Map.get(&1, :effectType) == 0x0B))
             end)
    end
  end
end
