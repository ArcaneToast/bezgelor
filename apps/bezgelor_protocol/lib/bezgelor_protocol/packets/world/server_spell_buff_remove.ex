defmodule BezgelorProtocol.Packets.World.ServerSpellBuffRemove do
  @moduledoc """
  ServerSpellBuffRemove (0x0811): a cast's lasting effects ended on some
  targets (NexusForever model). `server_unique_id` uint32 (the cast), a count
  (32 bits), then each target unit id uint32.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct server_unique_id: 0, targets: []

  @impl true
  def opcode, do: :server_spell_buff_remove

  @impl true
  def write(%__MODULE__{} = p, writer) do
    writer =
      writer
      |> PacketWriter.write_uint32(p.server_unique_id)
      |> PacketWriter.write_uint32(length(p.targets))

    {:ok, Enum.reduce(p.targets, writer, &PacketWriter.write_uint32(&2, &1))}
  end
end
