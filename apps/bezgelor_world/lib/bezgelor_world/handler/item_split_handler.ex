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
  alias BezgelorProtocol.Packets.World.ServerItemError
  alias BezgelorWorld.Bank.Access
  alias BezgelorWorld.Handler.InventoryHandler
  alias BezgelorWorld.Inventory

  @impl true
  def handle(payload, state) do
    case ClientItemSplit.read(PacketReader.new(payload)) do
      {:ok, %ClientItemSplit{} = split, _reader} ->
        gate = Access.check(state.session_data, [split.location])

        InventoryHandler.run(state, "ClientItemSplit", fn model ->
          with :ok <- gate,
               {:ok, model} <-
                 Inventory.split(
                   model,
                   split.guid,
                   {split.location.location, split.location.bag_index},
                   split.count
                 ) do
            {:ok, model}
          else
            {:error, :item_not_valid_for_slot} ->
              {:error, %ServerItemError{item_guid: split.guid, error_code: :item_not_valid_for_slot}}

            {:error, reason} ->
              {:ignore, reason}
          end
        end)

      {:error, reason} ->
        {:error, reason}
    end
  end
end
