defmodule BezgelorProtocol.Packets.World.ServerSpellAbilityCharges do
  @moduledoc """
  ServerSpellAbilityCharges (0x0914): how many charges an ability has left
  (NexusForever `ServerSpellAbilityCharges`, sent by `CharacterSpell` when a
  charge is used or recharged and when the ability is learned).

  `spell_id` 18 bits (the ability's Spell4Base id, NexusForever's ability item
  id), `ability_charge_count` uint32. The client (WildStar64.exe 0x1405a6c90)
  caps the count at the spell's abilityChargeCount and, while below it, runs
  its own recharge timer of abilityRechargeTime for the display.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct spell_id: 0, ability_charge_count: 0

  @impl true
  def opcode, do: :server_spell_ability_charges

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.spell_id, 18)
     |> PacketWriter.write_uint32(p.ability_charge_count)}
  end
end
