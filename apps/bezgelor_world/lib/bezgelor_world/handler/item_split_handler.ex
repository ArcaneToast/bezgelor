defmodule BezgelorWorld.Handler.ItemSplitHandler do
  @moduledoc """
  ClientItemSplit (0x017D), NexusForever `ClientItemSplitHandler` ->
  `Inventory.ItemSplit`: ServerItemAdd for the new stack (NoReason), then
  ServerItemStackCountUpdate for the source. Invalid requests are ignored, as
  NexusForever's InvalidPacketValueException.
  """
  @behaviour BezgelorProtocol.Handler

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.ClientItemSplit
  alias BezgelorWorld.Handler.InventoryHandler
  alias BezgelorWorld.Inventory

  @impl true
  def handle(payload, state) do
    case ClientItemSplit.read(PacketReader.new(payload)) do
      {:ok, %ClientItemSplit{} = split, _reader} ->
        InventoryHandler.run(state, "ClientItemSplit", fn model ->
          case Inventory.split(
                 model,
                 split.guid,
                 {split.location.location, split.location.bag_index},
                 split.count
               ) do
            {:ok, model} -> {:ok, model}
            {:error, reason} -> {:ignore, reason}
          end
        end)

      {:error, reason} ->
        {:error, reason}
    end
  end
end
