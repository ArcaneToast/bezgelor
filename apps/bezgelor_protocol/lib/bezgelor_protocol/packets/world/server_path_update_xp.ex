defmodule BezgelorProtocol.Packets.World.ServerPathUpdateXp do
  @moduledoc """
  ServerPathUpdateXP (0x01AA): the active path's new total XP (NexusForever
  `ServerPathUpdateXP`).

  There is no path level-up message: the client (handler `0x14056e610`) stores
  the total for the active path, works out the level from PathLevel.tbl and,
  when it went up, fires `PathLevelUp` (level-up sound and toast). It always
  fires `UpdatePathXp` with the XP gained.

  Layout: `total_xp` 32 bits.
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct total_xp: 0

  @type t :: %__MODULE__{total_xp: non_neg_integer()}

  @impl true
  def opcode, do: :server_path_update_xp

  @impl true
  def write(%__MODULE__{} = packet, writer),
    do: {:ok, PacketWriter.write_bits(writer, packet.total_xp, 32)}
end
