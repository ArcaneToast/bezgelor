defmodule BezgelorWorld.Handler.CharacterSlotsTest do
  @moduledoc """
  The client shows 'Unlock additional character slots' (CharacterSelect.lua
  bCanGetNewSlot) while the tier's maximum (base 2 + the BaseCharacterSlots
  entitlement's maxCount) is above the account's slots. A Signature account is
  given that maximum, so the button is not offered.
  """
  use ExUnit.Case, async: true

  alias BezgelorProtocol.Handler.CharacterListHandler

  test "a Signature account has the base 2 plus the entitlement's maxCount" do
    {:ok, %{maxCount: max}} = BezgelorData.Store.get_entitlement(12)
    assert CharacterListHandler.character_slots(true) == 2 + max
  end

  test "a free account has the base 2" do
    assert CharacterListHandler.character_slots(false) == 2
  end

  test "a Signature account holds the entitlements of the two gated race and class combinations" do
    assert CharacterListHandler.combination_entitlements(true) == %{61 => 1, 62 => 1}

    for id <- [61, 62] do
      assert {:ok, %{maxCount: 1}} = BezgelorData.Store.get_entitlement(id)
    end
  end

  test "a free account holds none of them" do
    assert CharacterListHandler.combination_entitlements(false) == %{}
  end
end
