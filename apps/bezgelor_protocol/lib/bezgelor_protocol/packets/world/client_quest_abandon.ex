defmodule BezgelorProtocol.Packets.World.ClientQuestAbandon do
  @moduledoc """
  ClientQuestAbandon (0x035A): abandon a quest.

  Layout (NexusForever `ClientQuestAbandon`): `quest_id` 15 bits.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  @type t :: %__MODULE__{quest_id: non_neg_integer()}

  defstruct quest_id: 0

  @impl true
  def opcode, do: :client_quest_abandon

  @impl true
  def read(reader) do
    with {:ok, quest_id, reader} <- PacketReader.read_bits(reader, 15) do
      {:ok, %__MODULE__{quest_id: quest_id}, reader}
    end
  end
end
