defmodule BezgelorProtocol.Packets.World.ServerSpellCooldownStart do
  @moduledoc """
  ServerSpellCooldownStart (0x0804): a spell went on cooldown.

  `Cooldown`: Type(3), SpellId(18), TypeId uint32, TimeRemaining uint32 (ms).
  NexusForever sends Type 1 with TypeId = SpellId (Spell4 id).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct spell4_id: 0, time_remaining_ms: 0

  @impl true
  def opcode, do: :server_spell_cooldown_start

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(1, 3)
     |> PacketWriter.write_bits(p.spell4_id, 18)
     |> PacketWriter.write_uint32(p.spell4_id)
     |> PacketWriter.write_uint32(p.time_remaining_ms)}
  end
end
