defmodule BezgelorProtocol.Packets.World.ClientNonSpellActionSetChanges do
  @moduledoc """
  ClientNonSpellActionSetChanges (0x016A): the player put an item, macro or
  game command on one of the action bars, or took one off (an `object_id` of
  0, shortcut type 0).

  ```
  action_bar_index : 6 bits   slot of the 48 (12 to 47 for the bars)
  shortcut_type    : 4 bits   0 None, 1 BagItem, 2 Macro, 3 GameCommand, 4 SpellbookItem
  object_id        : 32 bits
  spec_index       : 3 bits   (NexusForever reads 4; the client packs 3)
  ```
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct action_bar_index: 0, shortcut_type: 0, object_id: 0, spec_index: 0

  @impl true
  def opcode, do: :client_non_spell_action_set_changes

  @impl true
  def read(reader) do
    with {:ok, index, reader} <- PacketReader.read_bits(reader, 6),
         {:ok, type, reader} <- PacketReader.read_bits(reader, 4),
         {:ok, object_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, spec, reader} <- PacketReader.read_bits(reader, 3) do
      {:ok,
       %__MODULE__{action_bar_index: index, shortcut_type: type, object_id: object_id, spec_index: spec},
       reader}
    end
  end
end
