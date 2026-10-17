defmodule BezgelorData.StoreItemDisplayTest do
  @moduledoc """
  Item displays resolved as NexusForever ItemInfo.GetDisplayId does: items
  with an itemSourceId take the ItemDisplaySourceEntry row for their
  item2TypeId (and power level when there are several), others their own
  display id.

  Regression for issue #70: the source index was built with the wrong field
  names and then cleared after loading, so every source-resolved item had no
  display. Warrior starter gear only showed through the class fallback, and
  the first item with a display of its own (quest reward gloves) switched
  that off.
  """
  use ExUnit.Case

  alias BezgelorData.Store

  test "Warrior starter gear (itemSourceId 75) resolves through ItemDisplaySourceEntry" do
    # Item => ItemDisplaySourceEntry (source 75, its item2TypeId, levels 1-3)
    assert Store.get_item_display_id(81359) == 3838
    assert Store.get_item_display_id(81344) == 3840
    assert Store.get_item_display_id(81381) == 530
    assert Store.get_item_display_id(81345) == 3841
    assert Store.get_item_display_id(81346) == 119
  end

  test "the reward gloves (itemSourceId 77) resolve" do
    # 30461 (source 77): the reward gloves.
    assert Store.get_item_display_id(30461) == 3706
  end

  test "items carry item_source_id: a re-extract must not drop it" do
    # transform_item must keep itemSourceId. If the extractor stops emitting
    # it, get_item_display_id reads 0 and every level-scaled item falls back
    # to its own display id (both sides read the same field here, so assert
    # the stored row itself).
    {:ok, item} = Store.get(:items, 81359)
    assert Map.get(item, :item_source_id) == 75

    # A sample of the committed file: 31,821 of 71,918 items have one.
    nonzero =
      Enum.count(1..5000, fn id ->
        match?({:ok, %{item_source_id: s}} when s > 0, Store.get(:items, id))
      end)

    assert nonzero > 0
  end
end
