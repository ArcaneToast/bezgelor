defmodule BezgelorProtocol.EquippedSlot do
  @moduledoc """
  Equipped items are stored with their ItemSlot id (e.g. 20 WeaponPrimary), but
  the client addresses the Equipped inventory location by EquippedItem index
  (NexusForever `EquippedItem`, e.g. 16 WeaponPrimary), which is the bit an
  ItemSlot sets in its `equippedSlotFlags`.
  """

  alias BezgelorData.Store

  @doc "EquippedItem index (bag index in the Equipped location) for an ItemSlot id."
  @spec from_item_slot(non_neg_integer()) :: {:ok, non_neg_integer()} | :error
  def from_item_slot(item_slot_id) do
    with {:ok, item_slot} <- Store.get(:item_slots, item_slot_id),
         flags when is_integer(flags) and flags > 0 <- Map.get(item_slot, :equippedSlotFlags) do
      {:ok, lowest_bit(flags, 0)}
    else
      _ -> :error
    end
  end

  defp lowest_bit(flags, index) when Bitwise.band(flags, 1) == 1, do: index
  defp lowest_bit(flags, index), do: lowest_bit(Bitwise.bsr(flags, 1), index + 1)
end
