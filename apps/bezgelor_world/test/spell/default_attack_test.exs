defmodule BezgelorWorld.Spell.DefaultAttackTest do
  use ExUnit.Case, async: true

  alias BezgelorWorld.Spell.DefaultAttack

  @warrior %{class: 1}

  test "a Warrior with a primary weapon (EquippedItem 16) uses Sword Strike" do
    items = [%{item_id: 81359, slot: 0}, %{item_id: 81346, slot: 16}]
    assert DefaultAttack.spell4_id(@warrior, items) == 55543
  end

  test "without a primary weapon it punches" do
    assert DefaultAttack.spell4_id(@warrior, []) == 26434
    # A shield (EquippedItem 15) isn't a weapon.
    assert DefaultAttack.spell4_id(@warrior, [%{item_id: 8534, slot: 15}]) == 26434
  end

  test "unknown classes have none" do
    assert DefaultAttack.spell4_id(%{class: 999}, []) == nil
  end
end
