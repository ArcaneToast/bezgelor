defmodule BezgelorProtocol.Packets.World.ServerPathMissionActivate do
  @moduledoc """
  ServerPathMissionActivate (0x06BA): missions newly unlocked for the player
  (NexusForever `ServerPathMissionActivate`).

  The client (handler `0x14056ed20`) adds each mission to its episode, but only
  missions of the current episode (`ServerPathSetCurrentEpisode`) - one from
  another episode ends the whole message - and only missions it doesn't know
  yet (progress for a known mission goes in `ServerPathMissionUpdate`). For
  each new, not completed mission it fires `PlayerPathMissionUnlocked` (plus a
  path-specific unlock sound once per message). `state` 1 or 6 also plays the
  mission's unlock (1) or communicator (6) text as a communicator message when
  the PathMission row has one; `giver_unit_id` non-zero instead queues the
  mission behind that unit.

  Layout (client unpack `0x14008d6b0`, element `0x14008d600`):

  ```
  count    : 32 bits
  missions : count x
    path_mission_id            : 15 bits
    completed                  : 1 bit
    objective_completion_flags : 32 bits
    state_flags                : 32 bits
    state                      : 3 bits
    giver_unit_id              : 32 bits
  ```
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.ServerPathMissionUpdate

  defstruct missions: []

  @type mission :: %{
          required(:path_mission_id) => non_neg_integer(),
          required(:completed) => boolean(),
          required(:objective_completion_flags) => non_neg_integer(),
          required(:state_flags) => non_neg_integer(),
          optional(:state) => non_neg_integer(),
          optional(:giver_unit_id) => non_neg_integer()
        }

  @type t :: %__MODULE__{missions: [mission()]}

  @impl true
  def opcode, do: :server_path_mission_activate

  @impl true
  def write(%__MODULE__{} = packet, writer) do
    writer = PacketWriter.write_bits(writer, length(packet.missions), 32)

    {:ok,
     Enum.reduce(packet.missions, writer, fn mission, w ->
       w
       |> ServerPathMissionUpdate.write_progress(mission)
       |> PacketWriter.write_bits(Map.get(mission, :state, 0), 3)
       |> PacketWriter.write_bits(Map.get(mission, :giver_unit_id, 0), 32)
     end)}
  end
end
