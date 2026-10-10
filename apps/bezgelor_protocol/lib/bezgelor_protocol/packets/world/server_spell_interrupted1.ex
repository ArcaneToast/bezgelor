defmodule BezgelorProtocol.Packets.World.ServerSpellInterrupted1 do
  @moduledoc """
  ServerSpellInterrupted1 (0x07F9): the caster's cast was interrupted or
  cancelled (NexusForever `ServerSpellInterrupted1`, sent by `Spell.CancelCast`).

  `server_unique_id` uint32, `cast_result` 9 bits, `caster_unit_id` uint32,
  `cancel_cast` bit.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct server_unique_id: 0, cast_result: 0, caster_unit_id: 0, cancel_cast: true

  @impl true
  def opcode, do: :server_spell_interrupted1

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.server_unique_id)
     |> PacketWriter.write_bits(p.cast_result, 9)
     |> PacketWriter.write_uint32(p.caster_unit_id)
     |> PacketWriter.write_bits(if(p.cancel_cast, do: 1, else: 0), 1)}
  end
end
