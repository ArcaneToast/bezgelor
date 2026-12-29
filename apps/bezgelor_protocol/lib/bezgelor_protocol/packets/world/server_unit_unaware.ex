defmodule BezgelorProtocol.Packets.World.ServerUnitUnaware do
  @moduledoc """
  ServerUnitUnaware (0x0902): the stand-down for `ServerUnitAware` (0x0879). The client runs the creature's OnUnaware
  action set (Creature2Action event 5, else 6): it burrows again, goes back to sleep or leaves its alert pose. Handler
  0x1403dc650; layout from the openstar client specification (spec/protocol/0x0902-UnitUnaware.md).

  `unit_id` uint32.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0

  @impl true
  def opcode, do: :server_unit_unaware

  @impl true
  def write(%__MODULE__{} = p, writer), do: {:ok, PacketWriter.write_uint32(writer, p.unit_id)}
end
