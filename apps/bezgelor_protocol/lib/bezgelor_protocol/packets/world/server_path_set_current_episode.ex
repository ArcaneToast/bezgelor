defmodule BezgelorProtocol.Packets.World.ServerPathSetCurrentEpisode do
  @moduledoc """
  ServerPathSetCurrentEpisode (0x06BF): the episode the path tracker and path
  log show as current (NexusForever `ServerPathSetCurrentEpisode`).

  The client (handler `0x14056ea80`) makes the episode current - using the one
  `ServerPathEpisodeProgress` created, or an empty one - registers its missions
  for tracking and fires `PlayerPathRefresh`. Episode 0 clears the current
  episode. `ServerPathMissionActivate` only accepts missions of the current
  episode.

  Layout (client unpack `0x14008d850`):

  ```
  unused     : 15 bits (NexusForever: "shows values in sniffs but client does not use")
  episode_id : 14 bits
  ```
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unused: 0, episode_id: 0

  @type t :: %__MODULE__{unused: non_neg_integer(), episode_id: non_neg_integer()}

  @impl true
  def opcode, do: :server_path_set_current_episode

  @impl true
  def write(%__MODULE__{} = packet, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(packet.unused, 15)
     |> PacketWriter.write_bits(packet.episode_id, 14)}
  end
end
