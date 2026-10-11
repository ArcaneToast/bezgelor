defmodule BezgelorProtocol.Packets.World.ClientCommunicatorAction do
  @moduledoc """
  ClientCommunicatorAction (0x0360): the client showed a communicator call
  offering a quest (`engaged` true: the quest is now Mentioned on the client),
  or withdrew a Mentioned quest's offer (`engaged` false).

  Layout (NexusForever `ClientCommunicatorAction`; client pack at 0x140084ba0):
  `quest_id` 15 bits, `engaged` 1 bit.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  @type t :: %__MODULE__{quest_id: non_neg_integer(), engaged: boolean()}

  defstruct quest_id: 0, engaged: false

  @impl true
  def opcode, do: :client_communicator_action

  @impl true
  def read(reader) do
    with {:ok, quest_id, reader} <- PacketReader.read_bits(reader, 15),
         {:ok, engaged, reader} <- PacketReader.read_bit(reader) do
      {:ok, %__MODULE__{quest_id: quest_id, engaged: engaged == 1}, reader}
    end
  end
end
