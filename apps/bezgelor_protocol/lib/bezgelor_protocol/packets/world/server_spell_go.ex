defmodule BezgelorProtocol.Packets.World.ServerSpellGo do
  @moduledoc """
  ServerSpellGo (0x07F4): a cast executed (NexusForever `ServerSpellGo`).

  ```
  server_unique_id    : uint32
  ignore_cooldown     : bit
  primary_destination : Position
  target_infos        : count(8) + TargetInfo   (hit units and their effects)
  initial_positions   : count(8) + InitialPosition
  telegraph_positions : count(8) + TelegraphPosition
  missile_infos       : count(8) + MissileInfo  (not used yet)
  phase               : int8
  ```
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.{SpellPositions, SpellTargetInfo}

  defstruct server_unique_id: 0,
            ignore_cooldown: false,
            primary_destination: {0.0, 0.0, 0.0},
            target_infos: [],
            initial_positions: [],
            telegraph_positions: [],
            phase: -1

  @impl true
  def opcode, do: :server_spell_go

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.server_unique_id)
     |> PacketWriter.write_bits(if(p.ignore_cooldown, do: 1, else: 0), 1)
     |> SpellPositions.write_position(p.primary_destination)
     |> SpellTargetInfo.write_target_infos(p.target_infos)
     |> SpellPositions.write_initial_positions(p.initial_positions)
     |> SpellPositions.write_telegraph_positions(p.telegraph_positions)
     |> PacketWriter.write_bits(0, 8)
     |> PacketWriter.write_bits(Bitwise.band(p.phase, 0xFF), 8)}
  end
end
