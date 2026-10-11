defmodule BezgelorProtocol.Packets.World.ServerEntitlement do
  @moduledoc """
  ServerEntitlement (0x0918): one character entitlement and its count
  (`Entitlement` 14 bits, `Count` 32; NexusForever `ServerEntitlement`). The
  client fires `CharacterEntitlementUpdate`; the bank window reacts to
  ExtraBankSlots (27) by rebuilding its bag slots and showing "new bag
  purchased".
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct entitlement: 0, count: 0

  @impl true
  def opcode, do: :server_entitlement

  @impl true
  def write(%__MODULE__{entitlement: entitlement, count: count}, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(entitlement, 14)
     |> PacketWriter.write_bits(count, 32)}
  end
end
