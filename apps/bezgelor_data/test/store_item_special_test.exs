defmodule BezgelorData.StoreItemSpecialTest do
  use ExUnit.Case

  alias BezgelorData.Store

  test "a quest item's special casts a spell when used" do
    # Q2541's clicky: Item2 5735 -> ItemSpecial 3481 -> Spell4 5642
    assert %{id: 3481, spell4IdOnActivate: 5642, prerequisiteIdGeneric00: 0} = Store.get_item_special(5735)
  end

  test "a special's prerequisite is carried" do
    assert %{spell4IdOnActivate: 24951, prerequisiteIdGeneric00: 3716} = Store.get_item_special(6991)
  end

  test "items without an activating special have none" do
    assert Store.get_item_special(987) == nil
    assert Store.get_item_special(0) == nil
  end
end
