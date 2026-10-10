defmodule BezgelorProtocol.Packets.World.ServerSpellStart do
  @moduledoc """
  ServerSpellStart (0x07FF): a unit started casting (NexusForever `ServerSpellStart`).

  ```
  server_unique_id          : uint32 (casting id, echoed by ServerSpellGo/Finish)
  spell4_id                 : 18 bits
  root_spell4_id            : 18 bits
  parent_spell4_id          : 18 bits
  caster_id                 : uint32
  unused                    : uint16
  primary_target_id         : uint32
  field_position            : Position
  yaw                       : float32
  initial_positions         : count(8) + InitialPosition
  telegraph_positions       : count(8) + TelegraphPosition
  user_initiated_spell_cast : bit
  use_creature_overrides    : bit
  ```

  The client takes the cast time from its own Spell4 table.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.SpellPositions

  defstruct server_unique_id: 0,
            spell4_id: 0,
            root_spell4_id: 0,
            parent_spell4_id: 0,
            caster_id: 0,
            primary_target_id: 0,
            field_position: {0.0, 0.0, 0.0},
            yaw: 0.0,
            initial_positions: [],
            telegraph_positions: [],
            user_initiated_spell_cast: true,
            use_creature_overrides: false

  @impl true
  def opcode, do: :server_spell_start

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.server_unique_id)
     |> PacketWriter.write_bits(p.spell4_id, 18)
     |> PacketWriter.write_bits(p.root_spell4_id, 18)
     |> PacketWriter.write_bits(p.parent_spell4_id, 18)
     |> PacketWriter.write_uint32(p.caster_id)
     |> PacketWriter.write_uint16(0)
     |> PacketWriter.write_uint32(p.primary_target_id)
     |> SpellPositions.write_position(p.field_position)
     |> PacketWriter.write_float32(p.yaw / 1)
     |> SpellPositions.write_initial_positions(p.initial_positions)
     |> SpellPositions.write_telegraph_positions(p.telegraph_positions)
     |> PacketWriter.write_bits(bit(p.user_initiated_spell_cast), 1)
     |> PacketWriter.write_bits(bit(p.use_creature_overrides), 1)}
  end

  defp bit(true), do: 1
  defp bit(_), do: 0
end
