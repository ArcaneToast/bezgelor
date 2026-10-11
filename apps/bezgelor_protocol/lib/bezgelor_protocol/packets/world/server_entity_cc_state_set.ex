defmodule BezgelorProtocol.Packets.World.ServerEntityCCStateSet do
  @moduledoc """
  ServerEntityCCStateSet (0x087F): a unit is under a crowd-control state
  (NexusForever model). `unit_id` uint32, `cc_type` 5 bits (CCState: 0 Stun,
  1 Sleep, 2 Root, ... 8 Knockdown ...), `spell_effect_unique_id` uint32 (the
  effect's id from ServerSpellGo).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0, cc_type: 0, spell_effect_unique_id: 0

  @impl true
  def opcode, do: :server_entity_cc_state_set

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.unit_id)
     |> PacketWriter.write_bits(p.cc_type, 5)
     |> PacketWriter.write_uint32(p.spell_effect_unique_id)}
  end
end
