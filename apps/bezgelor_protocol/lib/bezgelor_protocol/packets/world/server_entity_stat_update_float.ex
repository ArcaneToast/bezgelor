defmodule BezgelorProtocol.Packets.World.ServerEntityStatUpdateFloat do
  @moduledoc """
  ServerEntityStatUpdateFloat (0x0935): a unit's float stat changed
  (NexusForever `ServerEntityStatUpdateFloat` with a `StatValueUpdate`), e.g. a
  Warrior's Kinetic Energy (Stat Resource1 = 3).

  `unit_id` uint32, `stat` 5 bits, `value` float32.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, stat: 0, value: 0.0

  @impl true
  def opcode, do: :server_entity_stat_update_float

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.unit_id)
     |> PacketWriter.write_bits(p.stat, 5)
     |> PacketWriter.write_float32(p.value / 1)}
  end
end
