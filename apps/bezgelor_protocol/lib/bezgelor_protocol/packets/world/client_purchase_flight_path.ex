defmodule BezgelorProtocol.Packets.World.ClientPurchaseFlightPath do
  @moduledoc """
  Client message 0x00FF (not named by NexusForever; named here for what sends
  it): the player picked a destination on a taxi vendor's map.

  Sent by the Lua binding `Unit:PurchaseFlightPath(idNode)` (WildStar64
  0x14065e6c0 -> 0x1404acfa0). The client finds the cheapest route from the
  vendor's taxi node (Creature2.taxiNodeId) to `idNode` over TaxiRoute rows
  whose nodes are unlocked and of the player's faction (0x1404ad310), then
  sends the route's TaxiRoute ids in travel order. The vendor unit isn't in
  the message: the server knows it from the ClientEntityInteract (FlightPath)
  that opened the map.

  Layout (pack function 0x140089490), bit-packed with no alignment:

  ```
  count  : uint32
  routes : uint32[count] - TaxiRoute ids, origin first
  ```
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  # A route through every taxi node of a world is far shorter than this.
  @max_routes 64

  defstruct routes: []

  @type t :: %__MODULE__{routes: [non_neg_integer()]}

  @impl true
  def opcode, do: :client_purchase_flight_path

  @impl true
  def read(reader) do
    with {:ok, count, reader} <- PacketReader.read_bits(reader, 32),
         :ok <- if(count <= @max_routes, do: :ok, else: {:error, {:too_many_routes, count}}),
         {:ok, routes, reader} <- read_routes(reader, count, []) do
      {:ok, %__MODULE__{routes: routes}, reader}
    end
  end

  defp read_routes(reader, 0, acc), do: {:ok, Enum.reverse(acc), reader}

  defp read_routes(reader, n, acc) do
    with {:ok, id, reader} <- PacketReader.read_bits(reader, 32),
         do: read_routes(reader, n - 1, [id | acc])
  end
end
