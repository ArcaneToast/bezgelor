defmodule BezgelorData.TradeskillsTest do
  use ExUnit.Case, async: true

  alias BezgelorData.Tradeskills

  test "the 13 tradeskills and their kinds (client flags)" do
    assert length(Tradeskills.tradeskills()) == 13
    assert Tradeskills.name(13) == "Mining"
    assert Tradeskills.harvesting?(13) and not Tradeskills.hobby?(13)
    assert Tradeskills.hobby?(2) and Tradeskills.coordinate?(2)
    assert Tradeskills.gear?(1)
    assert Tradeskills.always_known?(22) and Tradeskills.always_known?(20)
    trainable = Enum.map(Tradeskills.trainable(), & &1.id) |> Enum.sort()
    assert trainable == [1, 12, 13, 14, 15, 16, 17, 18, 21]
  end

  test "tiers by XP" do
    assert %{tier: 1} = Tradeskills.tier_for_xp(13, 0)
    assert %{tier: 1} = Tradeskills.tier_for_xp(13, 1199)
    assert %{tier: 2} = Tradeskills.tier_for_xp(13, 1200)
    assert %{tier: 5} = Tradeskills.tier_for_xp(13, 1_000_000)
    assert %{learnXp: 60} = Tradeskills.tier(13, 1)
  end

  test "auto-learned schematics follow the flag and the tier" do
    tier1 = Tradeskills.auto_schematics(1, 1)
    assert tier1 != []
    assert Enum.all?(tier1, &(Tradeskills.auto_learn?(&1) and &1.tier <= 1))
    assert length(Tradeskills.auto_schematics(1, 2)) > length(tier1)
  end

  test "variants share their parent's materials" do
    # Cooking 1099 is a variant of 1098
    assert %{tradeskillSchematic2IdParent: 1098} = variant = Tradeskills.schematic(1099)
    assert Tradeskills.discoverable?(variant)
    assert Tradeskills.materials(variant) == Tradeskills.materials(Tradeskills.schematic(1098))
    assert Enum.any?(Tradeskills.variants(1098), &(&1.id == 1099))
  end

  test "harvest nodes, stations and trainers" do
    assert %{tradeskill_id: 13, tier: 1, prerequisite_id: 8038} = Tradeskills.harvest_node(18_563)
    assert %{tradeskill_id: nil} = Tradeskills.harvest_node(30_796)
    assert Tradeskills.harvest_node(1) == nil
    assert Tradeskills.station(21_793) == :any
    assert Tradeskills.station(6999) == 2
    assert Tradeskills.station_serves?(6999, 2) and not Tradeskills.station_serves?(6999, 1)
    assert Tradeskills.trainer?(19_938)
  end

  test "satchel materials and additives" do
    assert %{id: 111} = Tradeskills.material_for_item(14_986)
    assert Tradeskills.material_for_item(1) == nil
    additive_item = Enum.find(BezgelorData.Store.list(:item_tradeskill), &(&1.tradeskillAdditiveId != 0))
    assert %{vectorX: _, vectorY: _} = Tradeskills.additive_for_item(additive_item.id)
  end
end
