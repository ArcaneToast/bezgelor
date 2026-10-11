defmodule BezgelorProtocol.Packets.World.ServerFlightPathUpdate do
  @moduledoc """
  ServerFlightPathUpdate (0x0188): the taxi nodes the server has unlocked for
  the player. Replaces the client's set, then fires the UI event
  `FlightPathUpdate` (the open taxi map repopulates).

  NexusForever only names the opcode. Layout from the client (WildStar64
  unpack 0x14008eaa0, handler 0x1404accf0), bit-packed:

  ```
  count : uint32
  nodes : uint32[count] - TaxiNode ids
  ```

  The client clears its unlocked set (taxi manager +0x108) and adds every id
  that is a TaxiNode of the player's faction (taxiNodeFactionEnum 0, or 1 for
  Exile / 2 for Dominion); others are skipped.

  This set is only one way a node counts as unlocked (client
  `IsTaxiNodeUnlocked` 0x1404ad9b0): a node is also unlocked when its
  taxiNodeTypeEnum is 0/1 and flags has 0x1, or when its autoUnlockLevel is
  non-zero and the player's level reaches it - see `BezgelorWorld.Taxi`.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct nodes: []

  @type t :: %__MODULE__{nodes: [non_neg_integer()]}

  @impl true
  def opcode, do: :server_flight_path_update

  @impl true
  def write(%__MODULE__{nodes: nodes}, writer) do
    writer = PacketWriter.write_bits(writer, length(nodes), 32)
    {:ok, Enum.reduce(nodes, writer, &PacketWriter.write_bits(&2, &1, 32))}
  end
end
