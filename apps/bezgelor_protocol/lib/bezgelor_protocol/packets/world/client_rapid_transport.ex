defmodule BezgelorProtocol.Packets.World.ClientRapidTransport do
  @moduledoc """
  ClientRapidTransport (0x0141): the player confirmed a Rapid Transport
  destination on the taxi map (NexusForever `ClientRapidTransport`).

  `taxi_node` 14 bits (TaxiNode id), `time` uint32 ("not sure about the name -
  some increment", NexusForever). The client's pack function writes exactly
  these 46 bits (WildStar64 0x14007ab80).
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct taxi_node: 0, time: 0

  @impl true
  def opcode, do: :client_rapid_transport

  @impl true
  def read(reader) do
    with {:ok, taxi_node, reader} <- PacketReader.read_bits(reader, 14),
         {:ok, time, reader} <- PacketReader.read_bits(reader, 32) do
      {:ok, %__MODULE__{taxi_node: taxi_node, time: time}, reader}
    end
  end
end
