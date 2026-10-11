defmodule BezgelorProtocol.Packets.World.ClientRepairItems do
  @moduledoc """
  ClientRepairItems (0x014C): the player asked a vendor to repair an item or
  everything (Lua `RepairItemVendor(location)` / `RepairAllItemsVendor()`, and
  the guild-funded `Guild:RepairItemVendor` / `Guild:RepairAllItemsVendor`).
  NexusForever has no name for it.

  Layout from the client's pack function (WildStar64 `0x140088e60`): three
  uint64, filled by the senders `0x1403c28f0` (one item) and `0x1403c2a20`
  (all):

    * `guild_id`: 0 for a repair paid by the player (the guild's id for a
      guild repair);
    * `item_guid`: the item to repair, 0 to repair everything;
    * `price`: a number the client computes (its meaning isn't settled; the
      sender reads a currency cap and the item's missing durability); the
      server charges its own price and only logs this.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct guild_id: 0, item_guid: 0, price: 0

  @impl true
  def opcode, do: :client_repair_items

  @impl true
  def read(reader) do
    with {:ok, guild_id, reader} <- PacketReader.read_uint64(reader),
         {:ok, item_guid, reader} <- PacketReader.read_uint64(reader),
         {:ok, price, reader} <- PacketReader.read_uint64(reader) do
      {:ok, %__MODULE__{guild_id: guild_id, item_guid: item_guid, price: price}, reader}
    end
  end
end
