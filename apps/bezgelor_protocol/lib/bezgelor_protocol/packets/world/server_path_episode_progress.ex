defmodule BezgelorProtocol.Packets.World.ServerPathEpisodeProgress do
  @moduledoc """
  ServerPathEpisodeProgress (0x06B5): an episode and the player's missions in it
  (NexusForever `ServerPathEpisodeProgress`).

  The client (handler `0x14056e520`) builds a new episode object holding
  exactly the missions listed (replacing any it had for that episode) and
  fires `PlayerPathRefresh`. The client only knows the missions the server
  lists - a mission that isn't listed is locked (not shown). Missions whose
  PathMission row is missing, or that duplicate another mission's
  (type, object), stop the list there.

  Layout (client unpack `0x14008d770`):

  ```
  episode_id : 14 bits
  count      : 16 bits
  missions   : count x (path_mission_id 15, completed 1, objective_completion_flags 32,
                        state_flags 32)   (see ServerPathMissionUpdate)
  ```
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ServerPathMissionUpdate

  defstruct episode_id: 0, missions: []

  @type t :: %__MODULE__{episode_id: non_neg_integer(), missions: [map()]}

  @impl true
  def opcode, do: :server_path_episode_progress

  @impl true
  def write(%__MODULE__{} = packet, writer) do
    writer =
      writer
      |> PacketWriter.write_bits(packet.episode_id, 14)
      |> PacketWriter.write_bits(length(packet.missions), 16)

    {:ok, Enum.reduce(packet.missions, writer, &ServerPathMissionUpdate.write_progress(&2, &1))}
  end
end
