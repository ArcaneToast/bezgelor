defmodule BezgelorProtocol.Packets.World.ServerEntityHealthUpdate do
  @moduledoc """
  ServerEntityHealthUpdate (0x0937): another unit's health changed; refreshes
  its health bar (NexusForever `ServerEntityHealthUpdate`).

  `unit_id` uint32, `health` uint32, `unknown0` bit.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, health: 0, unknown0: false

  @impl true
  def opcode, do: :server_entity_health_update

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.unit_id)
     |> PacketWriter.write_uint32(p.health)
     |> PacketWriter.write_bits(if(p.unknown0, do: 1, else: 0), 1)}
  end
end
