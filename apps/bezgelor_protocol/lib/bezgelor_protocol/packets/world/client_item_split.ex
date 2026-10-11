defmodule BezgelorProtocol.Packets.World.ClientItemSplit do
  @moduledoc """
  ClientItemSplit (0x017D): split `count` off a stack into an empty location.

  NexusForever layout: `Guid u64, Location ItemLocation, Count u32`.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.ClientItemMove

  defstruct [:guid, :location, :count]

  @impl true
  def opcode, do: :client_item_split

  @impl true
  def read(reader) do
    with {:ok, guid, reader} <- PacketReader.read_uint64(reader),
         {:ok, location, reader} <- ClientItemMove.read_location(reader),
         {:ok, count, reader} <- PacketReader.read_uint32(reader) do
      {:ok, %__MODULE__{guid: guid, location: location, count: count}, reader}
    end
  end
end
