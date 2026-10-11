defmodule BezgelorProtocol.Packets.World.ServerItemStackCountUpdate do
  @moduledoc """
  ServerItemStackCountUpdate (0x017F): an item's stack count changed.

  NexusForever layout: `Guid u64, StackCount u32, Reason 6 (ItemUpdateReason)`.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.NetworkItem

  defstruct [:guid, :stack_count, reason: :no_reason]

  @impl true
  def opcode, do: :server_item_stack_count_update

  @impl true
  def write(%__MODULE__{} = p, writer) do
    writer =
      writer
      |> PacketWriter.write_uint64(p.guid)
      |> PacketWriter.write_uint32(p.stack_count)
      |> PacketWriter.write_bits(NetworkItem.reason(p.reason), 6)

    {:ok, writer}
  end
end
