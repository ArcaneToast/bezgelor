defmodule BezgelorProtocol.Packets.World.ServerPathMissionAdvanced do
  @moduledoc """
  ServerPathMissionAdvanced (0x00F4): a step of a multi-step (PowerMap) path
  mission (NexusForever `ServerPathMissionAdvanced`). The client (handler
  `0x140572430`) bumps the PowerMap step counter of the mission and fires
  `PlayerPathMissionAdvanced`.

  Layout: `path_mission_id` 14 bits.
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct path_mission_id: 0

  @type t :: %__MODULE__{path_mission_id: non_neg_integer()}

  @impl true
  def opcode, do: :server_path_mission_advanced

  @impl true
  def write(%__MODULE__{} = packet, writer),
    do: {:ok, PacketWriter.write_bits(writer, packet.path_mission_id, 14)}
end
