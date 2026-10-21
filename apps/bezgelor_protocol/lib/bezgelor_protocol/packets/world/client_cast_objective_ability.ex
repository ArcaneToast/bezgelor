defmodule BezgelorProtocol.Packets.World.ClientCastObjectiveAbility do
  @moduledoc """
  ClientCastObjectiveAbility (0x009D): the player pressed the quest ability
  button (the `CastObjectiveAbility` key) for a quest spell the server put on
  the tracker with ServerQuestSpellShortcut.

  Layout (client pack at 0x140093f80, NexusForever `ClientCastObjectiveAbility`;
  NexusForever has no handler), 178 bits (23 bytes):

  ```
  client_cast_id : uint32
  spell4_id      : 18 bits
  target_unit_id : uint32
  position       : 3 x float32 (0x1400a89e0: X, Y, Z, each written by 0x14006bd80)
  ```

  The client fills it in 0x14039b6fc: `client_cast_id` is the id of the spell
  object it made for the press (0x1403988d0, as for ClientCastSpell), and
  `position` is the targeted unit's position (unit +0x11E0) when a unit is
  targeted, otherwise the point the player placed on the ground (+0x6D10, the
  reticle a ground-targeted spell shows).
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  @type t :: %__MODULE__{
          client_cast_id: non_neg_integer(),
          spell4_id: non_neg_integer(),
          target_unit_id: non_neg_integer(),
          position: {float(), float(), float()}
        }

  defstruct client_cast_id: 0, spell4_id: 0, target_unit_id: 0, position: {0.0, 0.0, 0.0}

  @impl true
  def opcode, do: :client_cast_objective_ability

  @impl true
  def read(reader) do
    with {:ok, client_cast_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, spell4_id, reader} <- PacketReader.read_bits(reader, 18),
         {:ok, target_unit_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, x, reader} <- PacketReader.read_float32(reader),
         {:ok, y, reader} <- PacketReader.read_float32(reader),
         {:ok, z, reader} <- PacketReader.read_float32(reader) do
      {:ok,
       %__MODULE__{
         client_cast_id: client_cast_id,
         spell4_id: spell4_id,
         target_unit_id: target_unit_id,
         position: {x, y, z}
       }, reader}
    end
  end
end
