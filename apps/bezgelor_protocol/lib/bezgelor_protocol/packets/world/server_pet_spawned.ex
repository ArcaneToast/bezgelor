defmodule BezgelorProtocol.Packets.World.ServerPetSpawned do
  @moduledoc """
  ServerPetSpawned (0x0068): a class pet of the player was summoned, so the
  client's pet frame (Lua GameLib.GetPlayerPets, PetFrame) shows it.
  NexusForever model: PetUnitId uint32, SummoningSpell4Id 18 bits,
  ValidStances 5 bits, Stance 5 bits (60 bits, the client's fixed size).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct pet_unit_id: 0, summoning_spell4_id: 0, valid_stances: 0, stance: 0

  @impl true
  def opcode, do: :server_pet_spawned

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.pet_unit_id, 32)
     |> PacketWriter.write_bits(p.summoning_spell4_id, 18)
     |> PacketWriter.write_bits(p.valid_stances, 5)
     |> PacketWriter.write_bits(p.stance, 5)}
  end
end
