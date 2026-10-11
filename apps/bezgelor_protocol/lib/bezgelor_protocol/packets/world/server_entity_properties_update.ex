defmodule BezgelorProtocol.Packets.World.ServerEntityPropertiesUpdate do
  @moduledoc """
  ServerEntityPropertiesUpdate (0x093A): a unit's properties changed
  (NexusForever `WorldEntity.BuildPropertyUpdates`).

  `unit_id` uint32, a count (8 bits), then each PropertyValue: `property` 8
  bits, `base_value` float32, `value` float32. `properties` is a list of
  `{property, base_value, value}`.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, properties: []

  @impl true
  def opcode, do: :server_entity_properties_update

  @impl true
  def write(%__MODULE__{} = p, writer) do
    writer =
      writer
      |> PacketWriter.write_uint32(p.unit_id)
      |> PacketWriter.write_bits(length(p.properties), 8)

    {:ok,
     Enum.reduce(p.properties, writer, fn {property, base_value, value}, w ->
       w
       |> PacketWriter.write_bits(property, 8)
       |> PacketWriter.write_float32(base_value / 1)
       |> PacketWriter.write_float32(value / 1)
     end)}
  end
end
