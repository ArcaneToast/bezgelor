defmodule BezgelorData.LootTest do
  @moduledoc """
  The generated loot tables (`priv/data/loot`, tools/loot/generate_loot_tables.py)
  as the server reads them: invariants every table must keep.
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Loot

  # Classes (Class.tbl): Warrior 1, Engineer 2, Esper 3, Medic 4, Stalker 5, Spellslinger 7.
  @classes [1, 2, 3, 4, 5, 7]

  test "creature models resolve to families; the yeti family has yeti junk every few levels" do
    # Famished Boreal Snowstalker's model
    assert Loot.family_for_model(1410) == "yeti"
    assert Loot.family_for_model(1277) == "humanoid"
    assert Loot.family_for_model(nil) == nil

    yeti = Loot.family("yeti")
    assert yeti.body == "beast"
    assert Enum.all?(yeti.junk, &String.contains?(&1.name, "Yeti"))
    assert Enum.all?(yeti.junk, &(&1.q in [1, 2]))
    levels = yeti.junk |> Enum.map(& &1.pl) |> Enum.uniq() |> Enum.sort()
    # no gap of more than 5 power levels between 1 and 60
    assert levels |> Enum.chunk_every(2, 1, :discard) |> Enum.all?(fn [a, b] -> b - a <= 5 end)
  end

  test "every junk item and material is a real item of the right kind" do
    for {_key, f} <- Loot.families(), j <- f.junk do
      assert {:ok, item} = BezgelorData.get_item(j.id)
      assert item.category_id == 94
    end

    for kind <- ~w(leather pelt bone meat poultry bug_meat fish), m <- Loot.material_tiers(kind) do
      assert {:ok, item} = BezgelorData.get_item(m.id)
      assert item.family_id == 27
    end

    for s <- Loot.signs(), do: assert({:ok, %{category_id: 177}} = BezgelorData.get_item(s.id))
  end

  test "world-drop gear covers every class at every level band and quality 3-5" do
    for q <- 3..5, level <- [5, 10, 20, 30, 40, 50], class <- @classes do
      # the roller's band, widened once (Config gear_level_band 3, gear_widen 3)
      items = q |> Loot.gear(level - 6, level + 3) |> Enum.filter(&Loot.usable_by?(&1, class))
      assert items != [], "no quality #{q} gear for class #{class} at level #{level}"
    end
  end

  test "gear proficiency: a warrior can use heavy armor and greatswords only" do
    gear = Loot.gear(3, 10, 10)
    warrior = Enum.filter(gear, &Loot.usable_by?(&1, 1))
    assert Enum.all?(warrior, &(&1.category in [3, 8]))
    refute Enum.any?(Enum.filter(gear, &Loot.usable_by?(&1, 3)), &(&1.category in [3, 8]))
  end

  test "pinatas: most specific LootPinataInfo row wins; cash by denomination" do
    # Gnarled Yeti Claws: junk type 225 (Claw) -> "Trash - Claw" pinata
    {:ok, claws} = BezgelorData.get_item(7302)
    assert Loot.pinata_creature(claws) == 29_178
    # An unknown item: the generic white item pinata
    assert Loot.pinata_creature(%{id: 0}) == 17_512
    assert Loot.cash_pinata_creature(50) == 19_830
    assert Loot.cash_pinata_creature(500) == 19_828
    assert Loot.cash_pinata_creature(50_000) == 19_829
    assert Loot.cash_pinata_creature(5_000_000) == 19_831
  end

  test "the generator's meta records its sources" do
    meta = Loot.meta()
    assert meta["generator"] == "tools/loot/generate_loot_tables.py"
    assert Map.has_key?(meta["sources"], "Item2")
    assert meta["counts"]["gear"] > 10_000
  end
end
