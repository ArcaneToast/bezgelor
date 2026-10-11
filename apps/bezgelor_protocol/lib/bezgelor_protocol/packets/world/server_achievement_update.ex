defmodule BezgelorProtocol.Packets.World.ServerAchievementUpdate do
  @moduledoc """
  ServerAchievementUpdate (0x00AF): achievements whose progress changed
  (NexusForever `ServerAchievementUpdate`). The client stores each one and
  fires AchievementUpdated (and AlertAchievement / AchievementGranted when one
  completed).

  ```
  deleted      : 1 bit - the client forgets these achievements
  count        : uint32
  achievements : Achievement * count   (see ServerAchievementList)
  ```
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ServerAchievementList

  defstruct deleted: false, achievements: []

  @impl true
  def opcode, do: :server_achievement_update

  @impl true
  def write(%__MODULE__{deleted: deleted, achievements: achievements}, writer) do
    writer =
      writer
      |> PacketWriter.write_bits(if(deleted, do: 1, else: 0), 1)
      |> PacketWriter.write_bits(length(achievements), 32)

    {:ok, Enum.reduce(achievements, writer, &ServerAchievementList.write_achievement(&2, &1))}
  end
end
