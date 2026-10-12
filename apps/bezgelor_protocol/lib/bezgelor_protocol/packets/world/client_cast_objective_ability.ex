defmodule BezgelorProtocol.Packets.World.ClientCastObjectiveAbility do
  @moduledoc """
  ClientCastObjectiveAbility (0x009D): the player pressed the quest ability
  button (the `CastObjectiveAbility` key) for a quest spell the server put on
  the tracker with ServerQuestSpellShortcut.

  Layout (client pack at 0x140093f80, NexusForever `ClientCastObjectiveAbility`;
  NexusForever has no handler):

  ```
  client_cast_id : uint32
  spell4_id      : 18 bits
  target_unit_id : uint32
  position       : 96 bits (the cast's ground position; not read)
  ```
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  @type t :: %__MODULE__{
          client_cast_id: non_neg_integer(),
          spell4_id: non_neg_integer(),
          target_unit_id: non_neg_integer()
        }

  defstruct client_cast_id: 0, spell4_id: 0, target_unit_id: 0

  @impl true
  def opcode, do: :client_cast_objective_ability

  @impl true
  def read(reader) do
    with {:ok, client_cast_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, spell4_id, reader} <- PacketReader.read_bits(reader, 18),
         {:ok, target_unit_id, reader} <- PacketReader.read_uint32(reader) do
      {:ok, %__MODULE__{client_cast_id: client_cast_id, spell4_id: spell4_id, target_unit_id: target_unit_id}, reader}
    end
  end
end
