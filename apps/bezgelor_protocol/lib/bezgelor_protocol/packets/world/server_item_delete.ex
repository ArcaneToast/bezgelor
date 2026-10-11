defmodule BezgelorProtocol.Packets.World.ServerItemDelete do
  @moduledoc """
  ServerItemDelete (0x0148): an item left the inventory.

  NexusForever layout: `Guid u64, Reason 6 (ItemUpdateReason, default Loot)`.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.NetworkItem

  defstruct [:guid, reason: :loot]

  @impl true
  def opcode, do: :server_item_delete

  @impl true
  def write(%__MODULE__{} = p, writer) do
    writer =
      writer
      |> PacketWriter.write_uint64(p.guid)
      |> PacketWriter.write_bits(NetworkItem.reason(p.reason), 6)

    {:ok, writer}
  end
end
