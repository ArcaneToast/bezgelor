defmodule BezgelorProtocol.Packets.World.ServerFlightPathClear do
  @moduledoc """
  Server message 0x0187 (not named by NexusForever; named here for what the
  client does with it): empty the client's unlocked taxi node set, then fire
  `FlightPathUpdate`. No fields (WildStar64 unpack 0x14007d8e0; the handler
  clears taxi manager +0x108).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  defstruct []

  @impl true
  def opcode, do: :server_flight_path_clear

  @impl true
  def write(%__MODULE__{}, writer), do: {:ok, writer}
end
