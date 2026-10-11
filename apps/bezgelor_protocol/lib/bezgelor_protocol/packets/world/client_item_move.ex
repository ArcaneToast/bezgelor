defmodule BezgelorProtocol.Packets.World.ClientItemMove do
  @moduledoc """
  ClientItemMove (0x0182): drag an item to another location (equip, unequip,
  move, swap or stack).

  NexusForever layout: `From ItemLocation, To ItemLocation`, each
  `Location 9 bits (InventoryLocation), BagIndex u32`.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct [:from, :to]

  @type location :: %{location: non_neg_integer(), bag_index: non_neg_integer()}
  @type t :: %__MODULE__{from: location(), to: location()}

  @impl true
  def opcode, do: :client_item_move

  @impl true
  def read(reader) do
    with {:ok, from, reader} <- read_location(reader),
         {:ok, to, reader} <- read_location(reader) do
      {:ok, %__MODULE__{from: from, to: to}, reader}
    end
  end

  @doc "Read an `ItemLocation` (shared with the other item messages)."
  @spec read_location(PacketReader.t()) :: {:ok, location(), PacketReader.t()} | {:error, term()}
  def read_location(reader) do
    with {:ok, location, reader} <- PacketReader.read_bits(reader, 9),
         {:ok, bag_index, reader} <- PacketReader.read_uint32(reader) do
      {:ok, %{location: location, bag_index: bag_index}, reader}
    end
  end
end
