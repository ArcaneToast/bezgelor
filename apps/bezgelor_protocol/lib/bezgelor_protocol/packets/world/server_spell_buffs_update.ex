defmodule BezgelorProtocol.Packets.World.ServerSpellBuffsUpdate do
  @moduledoc """
  ServerSpellBuffsUpdate (0x0810): set the stack count of a cast's buff on a
  unit. A count (uint32), then per buff: ServerUniqueId (the cast), the
  target unit id and the stack count, uint32 each (NexusForever model).

  The client's handler (WildStar64.exe 0x1405a5980) finds the active spell by
  ServerUniqueId, its entry for the target unit, and sets the entry's stack
  count (0x1407188d0), which the unit's buff icon shows.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct buffs: []

  @type buff :: %{server_unique_id: non_neg_integer(), target_id: non_neg_integer(), count: non_neg_integer()}
  @type t :: %__MODULE__{buffs: [buff()]}

  @impl true
  def opcode, do: :server_spell_buffs_update

  @impl true
  def write(%__MODULE__{buffs: buffs}, writer) do
    writer = PacketWriter.write_uint32(writer, length(buffs))

    {:ok,
     Enum.reduce(buffs, writer, fn b, w ->
       w
       |> PacketWriter.write_uint32(b.server_unique_id)
       |> PacketWriter.write_uint32(b.target_id)
       |> PacketWriter.write_uint32(b.count)
     end)}
  end
end
