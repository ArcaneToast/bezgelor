defmodule BezgelorProtocol.EquippedSlotTest do
  use ExUnit.Case, async: true

  alias BezgelorProtocol.EquippedSlot

  test "ItemSlot ids map to EquippedItem indexes" do
    # ArmorChest -> Chest 0, ArmorLegs -> Legs 1, ArmorFeet -> Feet 4,
    # WeaponPrimary -> 16, ArmorShields -> Shields 15
    assert {:ok, 0} = EquippedSlot.from_item_slot(1)
    assert {:ok, 1} = EquippedSlot.from_item_slot(2)
    assert {:ok, 4} = EquippedSlot.from_item_slot(5)
    assert {:ok, 16} = EquippedSlot.from_item_slot(20)
    assert {:ok, 15} = EquippedSlot.from_item_slot(43)
  end

  test "unknown or unequippable slots" do
    assert :error = EquippedSlot.from_item_slot(999_999)
  end
end
