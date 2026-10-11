defmodule BezgelorWorld.Handler.ItemDeleteHandler do
  @moduledoc """
  ClientItemDelete (0x0149), NexusForever `ClientItemDeleteHandler` ->
  `Inventory.ItemDelete(From)`: ServerItemDelete with reason Loot
  (NexusForever's default). A missing item is ignored.
  """
  @behaviour BezgelorProtocol.Handler

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.ClientItemDelete
  alias BezgelorWorld.Handler.InventoryHandler
  alias BezgelorWorld.Inventory

  @impl true
  def handle(payload, state) do
    case ClientItemDelete.read(PacketReader.new(payload)) do
      {:ok, %ClientItemDelete{from: from}, _reader} ->
        InventoryHandler.run(state, "ClientItemDelete", fn model ->
          case Inventory.delete(model, {from.location, from.bag_index}) do
            {:ok, model} -> {:ok, model}
            {:error, reason} -> {:ignore, reason}
          end
        end)

      {:error, reason} ->
        {:error, reason}
    end
  end
end
