defmodule BezgelorProtocol.Packets.World.ServerRepairCompleted do
  @moduledoc """
  ServerRepairCompleted (0x014D): a repair finished. NexusForever has no name
  for it; it has no payload (the client's unpack, WildStar64 `0x14007d8e0`,
  reads nothing) and its handler fires the Lua event `RepairItemCompleted`
  (`0x1403ed28c`). Sent after the ServerItemDurabilityUpdate of each repaired
  item.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  defstruct []

  @impl true
  def opcode, do: :server_repair_completed

  @impl true
  def write(%__MODULE__{}, writer), do: {:ok, writer}
end
