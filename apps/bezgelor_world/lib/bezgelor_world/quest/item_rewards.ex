defmodule BezgelorWorld.Quest.ItemRewards do
  @moduledoc """
  HOOK for quest items, waiting on the inventory rewrite.

  NexusForever (QuestManager):
    * `:item` - a Quest2Reward of type Item: `Inventory.ItemCreate(InventoryLocation.Inventory, id, count)`
    * `:push_item` - Quest2 pushed items on accept: same, after checking there's room
      (GenericError ItemInventoryFull otherwise)
    * `:take_item` - pushed items reclaimed on completion: `Inventory.ItemDelete(id, count)`

  Wire these to the inventory API (which sends ServerItemAdd / ServerItemDelete)
  once it exists. Until then they're only logged.
  """

  require Logger

  @spec handle(
          :item | :push_item | :take_item,
          integer() | nil,
          non_neg_integer(),
          non_neg_integer()
        ) ::
          :ok
  def handle(kind, character_id, item_id, count) do
    # TODO(inventory): create/delete the item and send its packets.
    Logger.warning(
      "[Quest] Item hook not wired: #{kind} item #{item_id} x#{count} for character #{inspect(character_id)}"
    )

    :ok
  end
end
