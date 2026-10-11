defmodule BezgelorProtocol.Packets.World.ServerPathInitialise do
  @moduledoc """
  ServerPathInitialise (0x06BC): the player's path log - active path, total XP
  of each path, which paths are unlocked and the path change cooldown
  (NexusForever `ServerPathInitialise`, sent by `PathManager.SendInitialPackets`).

  The client (handler `0x1404927d0`) replaces its whole path manager with a new
  one on this message, dropping every episode and mission it knew, so episodes
  and missions are sent after it (`ServerPathEpisodeProgress`, ...). It then
  fires the `SetPlayerPath` UI event.

  Layout (client unpack `0x14008d480`, bit-packed, no alignment):

  ```
  active_path              : 3 bits   (0 Soldier, 1 Settler, 2 Scientist, 3 Explorer)
  path_progress[4]         : 4 x 32 bits - total path XP, indexed by path
  path_unlocked_mask       : 4 bits   (bit n = path n unlocked)
  time_since_last_activate : float32  - days; negative while the change cooldown runs
  ```
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct active_path: 0,
            path_progress: [0, 0, 0, 0],
            path_unlocked_mask: 0,
            time_since_last_activate: 0.0

  @type t :: %__MODULE__{
          active_path: 0..3,
          path_progress: [non_neg_integer()],
          path_unlocked_mask: non_neg_integer(),
          time_since_last_activate: float()
        }

  @impl true
  def opcode, do: :server_path_initialise

  @impl true
  @spec write(t(), PacketWriter.t()) :: {:ok, PacketWriter.t()}
  def write(%__MODULE__{} = packet, writer) do
    progress = Enum.take(packet.path_progress ++ [0, 0, 0, 0], 4)

    writer = PacketWriter.write_bits(writer, packet.active_path, 3)
    writer = Enum.reduce(progress, writer, &PacketWriter.write_bits(&2, &1, 32))

    {:ok,
     writer
     |> PacketWriter.write_bits(packet.path_unlocked_mask, 4)
     |> PacketWriter.write_float32(packet.time_since_last_activate / 1)}
  end
end
