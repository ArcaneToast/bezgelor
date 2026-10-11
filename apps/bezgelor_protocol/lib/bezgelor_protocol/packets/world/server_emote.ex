defmodule BezgelorProtocol.Packets.World.ServerEmote do
  @moduledoc """
  ServerEmote (0x037F): a unit plays an emote (NexusForever model).
  `emotes_id` 14 bits, `seed` uint32, `source_unit_id` uint32,
  `target_unit_id` uint32, `targeted` 1 bit, `silent` 1 bit.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct emotes_id: 0, seed: 0, source_unit_id: 0, target_unit_id: 0, targeted: false, silent: false

  @impl true
  def opcode, do: :server_emote

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.emotes_id, 14)
     |> PacketWriter.write_uint32(p.seed)
     |> PacketWriter.write_uint32(p.source_unit_id)
     |> PacketWriter.write_uint32(p.target_unit_id)
     |> PacketWriter.write_bits(if(p.targeted, do: 1, else: 0), 1)
     |> PacketWriter.write_bits(if(p.silent, do: 1, else: 0), 1)}
  end
end
