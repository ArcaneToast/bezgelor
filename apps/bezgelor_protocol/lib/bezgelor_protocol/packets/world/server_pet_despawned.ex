defmodule BezgelorProtocol.Packets.World.ServerPetDespawned do
  @moduledoc """
  ServerPetDespawned (0x077F): a class pet of the player went (NexusForever
  model: PetUnitId uint32).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct pet_unit_id: 0

  @impl true
  def opcode, do: :server_pet_despawned

  @impl true
  def write(%__MODULE__{} = p, writer), do: {:ok, PacketWriter.write_uint32(writer, p.pet_unit_id)}
end
