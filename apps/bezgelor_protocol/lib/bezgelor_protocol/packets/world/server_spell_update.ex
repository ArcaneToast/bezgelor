defmodule BezgelorProtocol.Packets.World.ServerSpellUpdate do
  @moduledoc """
  ServerSpellUpdate (0x017B): a spell was added or its tier changed
  (NexusForever `SpellManager.AddSpell` / `UpdateSpell`).

  `spell4_base_id` 18 bits, `tier_index` 4 bits, `spec_index` 3 bits,
  `activated` 1 bit.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct spell4_base_id: 0, tier_index: 1, spec_index: 0, activated: true

  @impl true
  def opcode, do: :server_spell_update

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.spell4_base_id, 18)
     |> PacketWriter.write_bits(p.tier_index, 4)
     |> PacketWriter.write_bits(p.spec_index, 3)
     |> PacketWriter.write_bits(if(p.activated, do: 1, else: 0), 1)}
  end
end
