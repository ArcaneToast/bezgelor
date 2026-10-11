defmodule BezgelorProtocol.Packets.World.ServerPlayerHealthUpdate do
  @moduledoc """
  ServerPlayerHealthUpdate (0x092F): the player's own health changed
  (NexusForever `Player.ModifyHealth`, sent to that player; everyone who sees
  it gets ServerEntityHealthUpdate).

  `unit_id` uint32, `health` uint32, `mask` 18 bits (UpdateHealthMask: 0 None,
  fall and suffocation damage have their own bits).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, health: 0, mask: 0

  @impl true
  def opcode, do: :server_player_health_update

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.unit_id)
     |> PacketWriter.write_uint32(p.health)
     |> PacketWriter.write_bits(p.mask, 18)}
  end
end
