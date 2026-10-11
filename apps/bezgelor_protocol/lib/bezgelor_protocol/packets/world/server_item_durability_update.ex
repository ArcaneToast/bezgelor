defmodule BezgelorProtocol.Packets.World.ServerItemDurabilityUpdate do
  @moduledoc """
  ServerItemDurabilityUpdate (0x01A7): an item's durability changed. NexusForever
  has no name for it; the layout and meaning are from the client's unpack and
  handler (WildStar64 `0x1403b9690`): the item's guid (uint64) and its new
  durability as a float, the fraction (0.0-1.0) of the item's maximum.

  The handler stores the float in the item, remembers the old one and fires the
  Lua event `ItemDurabilityUpdate(item, nOldValue)`: the Vendor window's repair
  confirmation, the character sheet's durability meter and the HUD's
  "damaged / broken" alert listen to it.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct item_guid: 0, durability: 1.0

  @impl true
  def opcode, do: :server_item_durability_update

  @impl true
  def write(%__MODULE__{item_guid: guid, durability: durability}, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint64(guid)
     |> PacketWriter.write_float32(durability * 1.0)}
  end
end
