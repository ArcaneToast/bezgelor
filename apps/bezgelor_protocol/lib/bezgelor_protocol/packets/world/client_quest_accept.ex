defmodule BezgelorProtocol.Packets.World.ClientQuestAccept do
  @moduledoc """
  ClientQuestAccept (0x035B): accept a quest from a quest giver, the
  communicator, or an item.

  Layout (NexusForever `ClientQuestAccept`, bit-packed):

  ```
  item_location : ItemLocation { location 9 bits (InventoryLocation), bag_index uint32 }
  quest_id      : 15 bits
  ```

  `location` 300 means no item (NexusForever `ClientQuestAcceptHandler`).
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  @type t :: %__MODULE__{
          location: non_neg_integer(),
          bag_index: non_neg_integer(),
          quest_id: non_neg_integer()
        }

  defstruct location: 300, bag_index: 0, quest_id: 0

  @no_item 300

  @doc "InventoryLocation value meaning the quest wasn't started from an item."
  def no_item, do: @no_item

  @impl true
  def opcode, do: :client_quest_accept

  @impl true
  def read(reader) do
    with {:ok, location, reader} <- PacketReader.read_bits(reader, 9),
         {:ok, bag_index, reader} <- PacketReader.read_uint32(reader),
         {:ok, quest_id, reader} <- PacketReader.read_bits(reader, 15) do
      {:ok, %__MODULE__{location: location, bag_index: bag_index, quest_id: quest_id}, reader}
    end
  end
end
