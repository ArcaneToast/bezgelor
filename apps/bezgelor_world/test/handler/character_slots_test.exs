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
end
