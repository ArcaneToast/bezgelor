defmodule BezgelorProtocol.Packets.World.ServerFlightPathAdd do
  @moduledoc """
  Server message 0x0186 (not named by NexusForever; named here for what the
  client does with it): unlock one taxi node, then fire `FlightPathUpdate`.

  Layout from the client (WildStar64 unpack 0x14007a530, handler 0x1404aceb0):
  `taxi_node` 14 bits. The node is added to the client's unlocked set when it
  is a TaxiNode of the player's faction (see `ServerFlightPathUpdate`).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct taxi_node: 0

  @impl true
  def opcode, do: :server_flight_path_add

  @impl true
  def write(%__MODULE__{taxi_node: node}, writer),
    do: {:ok, PacketWriter.write_bits(writer, node, 14)}
end
