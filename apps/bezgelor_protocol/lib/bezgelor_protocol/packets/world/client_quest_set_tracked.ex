defmodule BezgelorProtocol.Packets.World.ClientQuestSetTracked do
  @moduledoc """
  ClientQuestSetTracked (0x0364): show or hide an active quest in the tracker.

  Layout (NexusForever `ClientQuestSetTracked`): `quest_id` 15 bits, `tracked` 1 bit.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  @type t :: %__MODULE__{quest_id: non_neg_integer(), tracked: boolean()}

  defstruct quest_id: 0, tracked: false

  @impl true
  def opcode, do: :client_quest_set_tracked

  @impl true
  def read(reader) do
    with {:ok, quest_id, reader} <- PacketReader.read_bits(reader, 15),
         {:ok, tracked, reader} <- PacketReader.read_bit(reader) do
      {:ok, %__MODULE__{quest_id: quest_id, tracked: tracked == 1}, reader}
    end
  end
end
