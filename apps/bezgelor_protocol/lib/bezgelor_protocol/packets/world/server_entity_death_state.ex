defmodule BezgelorProtocol.Packets.World.ServerEntityDeathState do
  @moduledoc """
  ServerEntityDeathState (0x088C): a unit died or came back to life
  (NexusForever `ServerEntityDeathState`).

  `unit_id` uint32, `dead` bit, `reason` 5 bits (unused by the client),
  `rez_health` uint32 (health when alive, 0 when dead).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, dead: true, reason: 0, rez_health: 0

  @impl true
  def opcode, do: :server_entity_death_state

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.unit_id)
     |> PacketWriter.write_bits(if(p.dead, do: 1, else: 0), 1)
     |> PacketWriter.write_bits(p.reason, 5)
     |> PacketWriter.write_uint32(p.rez_health)}
  end
end
