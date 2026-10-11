defmodule BezgelorProtocol.Packets.World.ClientQuestComplete do
  @moduledoc """
  ClientQuestComplete (0x035D): turn in an achieved quest.

  Layout (NexusForever `ClientQuestComplete`, bit-packed):

  ```
  quest_id         : 15 bits
  reward_selection : 15 bits - Quest2Reward id of the chosen reward, 0 for none
  communicator     : 1 bit   - completed from the communicator, not a receiver NPC
  ```
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  @type t :: %__MODULE__{
          quest_id: non_neg_integer(),
          reward_selection: non_neg_integer(),
          communicator: boolean()
        }

  defstruct quest_id: 0, reward_selection: 0, communicator: false

  @impl true
  def opcode, do: :client_quest_complete

  @impl true
  def read(reader) do
    with {:ok, quest_id, reader} <- PacketReader.read_bits(reader, 15),
         {:ok, reward, reader} <- PacketReader.read_bits(reader, 15),
         {:ok, communicator, reader} <- PacketReader.read_bit(reader) do
      {:ok,
       %__MODULE__{quest_id: quest_id, reward_selection: reward, communicator: communicator == 1},
       reader}
    end
  end
end
