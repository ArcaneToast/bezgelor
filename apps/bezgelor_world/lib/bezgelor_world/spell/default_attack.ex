defmodule BezgelorWorld.Spell.DefaultAttack do
  @moduledoc """
  The spell a player's default attack (left click, ClientCastDefaultAttack) casts.
  NexusForever reads the packet but doesn't handle it; this follows the client
  (WildStar64 `FUN_140397740`), which picks the same spell before sending:

    * a weapon in the primary weapon slot (EquippedItem 16): the Class table's
      `spell4IdAttackPrimary00` (Warrior: 55543, Sword Strike);
    * otherwise `spell4IdAttackUnarmed00` (a punch).

  The client also falls back to unarmed in some states it tracks (disarms and
  the like), which aren't modelled.

  The client sends the packet on each attempt, repeating while the button is
  held (its bit is "keep attacking", not press/release), so each packet is one
  cast.
  """

  alias BezgelorData.Store

  # EquippedItem.WeaponPrimary, as a bit of ItemSlot.equippedSlotFlags.
  @weapon_primary 16

  @doc """
  Spell4 id of the default attack for a character (`:class`), given its equipped
  inventory items (`:slot` is the ItemSlot id). nil if its class has none.
  """
  @spec spell4_id(map(), [map()]) :: non_neg_integer() | nil
  def spell4_id(character, equipped_items) do
    with {:ok, class} <- Store.get_class(Map.get(character, :class)) do
      field =
        if Enum.any?(equipped_items, &weapon_primary?/1),
          do: :spell4IdAttackPrimary00,
          else: :spell4IdAttackUnarmed00

      case Map.get(class, field, 0) do
        id when is_integer(id) and id > 0 -> id
        _ -> nil
      end
    else
      _ -> nil
    end
  end

  defp weapon_primary?(%{slot: slot}) when is_integer(slot) do
    case Store.get(:item_slots, slot) do
      {:ok, item_slot} ->
        Bitwise.band(Map.get(item_slot, :equippedSlotFlags) || 0, Bitwise.bsl(1, @weapon_primary)) !=
          0

      :error ->
        false
    end
  end

  defp weapon_primary?(_item), do: false
end
