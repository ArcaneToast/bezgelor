defmodule BezgelorProtocol.Packets.World.SpellPositions do
  @moduledoc """
  Shared spell packet structures (NexusForever `Shared/InitialPosition`,
  `Shared/TelegraphPosition`, `Position`).

  ```
  Position:          X, Y, Z float32
  InitialPosition:   UnitId uint32, TargetFlags uint8, Position, Yaw float32, Pitch float32
  TelegraphPosition: TelegraphId uint16, AttachedUnitId uint32, TargetFlags uint8,
                     Position, Yaw float32, Pitch float32
  ```
  """

  alias BezgelorProtocol.PacketWriter

  @type vec3 :: {float(), float(), float()}
  @type initial_position :: %{unit_id: non_neg_integer(), position: vec3(), yaw: float()}
  @type telegraph_position :: %{
          telegraph_id: non_neg_integer(),
          attached_unit_id: non_neg_integer(),
          position: vec3(),
          yaw: float()
        }

  # NexusForever always sends TargetFlags 3 for caster/telegraph positions.
  @target_flags 3

  def write_position(writer, {x, y, z}) do
    writer
    |> PacketWriter.write_float32(x / 1)
    |> PacketWriter.write_float32(y / 1)
    |> PacketWriter.write_float32(z / 1)
  end

  @doc "Count (8 bits) followed by each InitialPosition."
  def write_initial_positions(writer, positions) do
    writer = PacketWriter.write_bits(writer, length(positions), 8)

    Enum.reduce(positions, writer, fn p, w ->
      w
      |> PacketWriter.write_uint32(p.unit_id)
      |> PacketWriter.write_byte(Map.get(p, :target_flags, @target_flags))
      |> write_position(p.position)
      |> PacketWriter.write_float32(Map.get(p, :yaw, 0.0) / 1)
      |> PacketWriter.write_float32(Map.get(p, :pitch, 0.0) / 1)
    end)
  end

  @doc "Count (8 bits) followed by each TelegraphPosition."
  def write_telegraph_positions(writer, telegraphs) do
    writer = PacketWriter.write_bits(writer, length(telegraphs), 8)

    Enum.reduce(telegraphs, writer, fn t, w ->
      w
      |> PacketWriter.write_uint16(t.telegraph_id)
      |> PacketWriter.write_uint32(t.attached_unit_id)
      |> PacketWriter.write_byte(Map.get(t, :target_flags, @target_flags))
      |> write_position(t.position)
      |> PacketWriter.write_float32(Map.get(t, :yaw, 0.0) / 1)
      |> PacketWriter.write_float32(Map.get(t, :pitch, 0.0) / 1)
    end)
  end
end
