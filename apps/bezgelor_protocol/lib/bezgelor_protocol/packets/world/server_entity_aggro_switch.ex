defmodule BezgelorProtocol.Packets.World.ServerEntityAggroSwitch do
  @moduledoc """
  ServerEntityAggroSwitch (0x0876): a creature targeted this player
  (NexusForever `CreatureEntity.SetTarget`, sent to that player only; "plays
  aggro sound at client").

  `unit_id` uint32, `target_id` uint32.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, target_id: 0

  @impl true
  def opcode, do: :server_entity_aggro_switch

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.unit_id)
     |> PacketWriter.write_uint32(p.target_id)}
  end
end
