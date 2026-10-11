defmodule BezgelorProtocol.Packets.World.ServerEntityTargetUnit do
  @moduledoc """
  ServerEntityTargetUnit (0x0908): a unit's target changed (NexusForever
  `UnitEntity.SetTarget`, to everyone who sees the unit). 0 clears it.

  `unit_id` uint32, `new_target_id` uint32, `threat_level` uint32.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, new_target_id: 0, threat_level: 0

  @impl true
  def opcode, do: :server_entity_target_unit

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.unit_id)
     |> PacketWriter.write_uint32(p.new_target_id)
     |> PacketWriter.write_uint32(p.threat_level)}
  end
end
