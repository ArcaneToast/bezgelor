defmodule BezgelorProtocol.Packets.World.ServerUnitEnteredCombat do
  @moduledoc """
  ServerUnitEnteredCombat (0x089A): a unit entered or left combat (NexusForever
  `UnitEntity.InCombat`, sent to everyone who sees the unit, itself included).

  `unit_id` uint32, `in_combat` 1 bit.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, in_combat: false

  @impl true
  def opcode, do: :server_unit_entered_combat

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.unit_id)
     |> PacketWriter.write_bits(if(p.in_combat, do: 1, else: 0), 1)}
  end
end
