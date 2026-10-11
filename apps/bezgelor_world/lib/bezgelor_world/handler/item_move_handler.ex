defmodule BezgelorWorld.Handler.ItemMoveHandler do
  @moduledoc """
  ClientItemMove (0x0182), NexusForever `ClientItemMoveHandler`: the item at
  `From` must exist; `Inventory.CanMoveItem` failing sends ServerItemError
  with the item's guid, otherwise `Inventory.ItemMove`.
  """
  @behaviour BezgelorProtocol.Handler

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.{ClientItemMove, ServerItemError}
  alias BezgelorWorld.Handler.InventoryHandler
  alias BezgelorWorld.Inventory

  @impl true
  def handle(payload, state) do
    case ClientItemMove.read(PacketReader.new(payload)) do
      {:ok, %ClientItemMove{from: from, to: to}, _reader} ->
        InventoryHandler.run(state, "ClientItemMove", &move(&1, from, to))

      {:error, reason} ->
        {:error, reason}
    end
  end

  @doc false
  def move(model, from, to) do
    case Inventory.get_item(model, from.location, from.bag_index) do
      nil ->
        {:ignore, {:no_item, from}}

      item ->
        case Inventory.can_move_item(model, item, to.location, to.bag_index) do
          nil ->
            {:ok, Inventory.move(model, item, {to.location, to.bag_index})}

          error ->
            {:error, %ServerItemError{item_guid: item.id, error_code: error}}
        end
    end
  end
end
