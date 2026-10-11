defmodule BezgelorWorld.Handler.ItemMoveHandler do
  @moduledoc """
  ClientItemMove (0x0182), NexusForever `ClientItemMoveHandler`: the item at
  `From` must exist; `Inventory.CanMoveItem` failing sends ServerItemError
  with the item's guid, otherwise `Inventory.ItemMove`.

  A move into or out of the bank, or into a bank bag slot, also needs the bank
  open and the slot unlocked (`BezgelorWorld.Bank.Access.check/2`): otherwise
  ServerItemError, and the client puts the item back.
  """
  @behaviour BezgelorProtocol.Handler

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.{ClientItemMove, ServerItemError}
  alias BezgelorWorld.Bank.Access
  alias BezgelorWorld.Handler.InventoryHandler
  alias BezgelorWorld.Inventory

  @impl true
  def handle(payload, state) do
    case ClientItemMove.read(PacketReader.new(payload)) do
      {:ok, %ClientItemMove{from: from, to: to}, _reader} ->
        gate = Access.check(state.session_data, [from, to])
        InventoryHandler.run(state, "ClientItemMove", &move(&1, from, to, gate))

      {:error, reason} ->
        {:error, reason}
    end
  end

  @doc false
  def move(model, from, to, gate \\ :ok) do
    case Inventory.get_item(model, from.location, from.bag_index) do
      nil ->
        {:ignore, {:no_item, from}}

      item ->
        with :ok <- gate,
             nil <- Inventory.can_move_item(model, item, to.location, to.bag_index) do
          {:ok, Inventory.move(model, item, {to.location, to.bag_index})}
        else
          {:error, error} -> {:error, %ServerItemError{item_guid: item.id, error_code: error}}
          error -> {:error, %ServerItemError{item_guid: item.id, error_code: error}}
        end
    end
  end
end
