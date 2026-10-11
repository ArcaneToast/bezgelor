defmodule BezgelorProtocol.Packets.World.ServerEntityCCStateRemove do
  @moduledoc """
  ServerEntityCCStateRemove (0x0880): a crowd-control state ended (NexusForever
  model). `unit_id` uint32, `cc_type` 5 bits, `spell_cast_unique_id` uint32 and
  `spell_effect_unique_id` uint32 (as sent in ServerSpellGo), `removed` 1 bit.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, cc_type: 0, spell_cast_unique_id: 0, spell_effect_unique_id: 0, removed: true

  @impl true
  def opcode, do: :server_entity_cc_state_remove

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.unit_id)
     |> PacketWriter.write_bits(p.cc_type, 5)
     |> PacketWriter.write_uint32(p.spell_cast_unique_id)
     |> PacketWriter.write_uint32(p.spell_effect_unique_id)
     |> PacketWriter.write_bits(if(p.removed, do: 1, else: 0), 1)}
  end
end
