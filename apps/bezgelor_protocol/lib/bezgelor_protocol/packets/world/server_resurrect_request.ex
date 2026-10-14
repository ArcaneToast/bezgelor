defmodule BezgelorProtocol.Packets.World.ServerResurrectRequest do
  @moduledoc """
  ServerResurrectRequest (0x015B): another player resurrected this dead
  player (NexusForever `ResurrectionManager.ResurrectRequest`, sent when a
  Resurrect spell effect lands on the corpse). The client's Death dialog then
  shows "Accept resurrection" (`bAcceptCasterRez and bHasCasterRezRequest`,
  Death.lua) and fires `CasterResurrectedPlayer`.

  Layout (client unpack 0x14008e090, the same as NexusForever's model):
  `unit_id` uint32 (the caster), `spell_id` 18 bits, `time_until_rez` uint32,
  `health_fraction` float, `energy_fraction` float, the position as three
  floats, `spell_cast_on_dead` 1 bit. NexusForever notes that the client only
  reads the unit id; the rest is filled in for completeness.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @type t :: %__MODULE__{}

  defstruct unit_id: 0,
            spell_id: 0,
            time_until_rez: 0,
            health_fraction: 0.0,
            energy_fraction: 0.0,
            position: {0.0, 0.0, 0.0},
            spell_cast_on_dead: false

  @impl true
  def opcode, do: :server_resurrect_request

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {x, y, z} = p.position

    {:ok,
     writer
     |> PacketWriter.write_bits(p.unit_id, 32)
     |> PacketWriter.write_bits(p.spell_id, 18)
     |> PacketWriter.write_bits(p.time_until_rez, 32)
     |> PacketWriter.write_float32_bits(p.health_fraction / 1)
     |> PacketWriter.write_float32_bits(p.energy_fraction / 1)
     |> PacketWriter.write_float32_bits(x / 1)
     |> PacketWriter.write_float32_bits(y / 1)
     |> PacketWriter.write_float32_bits(z / 1)
     |> PacketWriter.write_bits(if(p.spell_cast_on_dead, do: 1, else: 0), 1)}
  end
end
