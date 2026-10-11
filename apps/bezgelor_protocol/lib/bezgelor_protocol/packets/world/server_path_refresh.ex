defmodule BezgelorProtocol.Packets.World.ServerPathRefresh do
  @moduledoc """
  ServerPathRefresh (0x06B4): no fields (NexusForever `ServerPathRefresh`).
  The client (handler `0x14056e380`) drops every episode and mission it knows
  and fires `PlayerPathRefresh` - used before re-sending the episodes, e.g.
  after a path change.
  """

  @behaviour BezgelorProtocol.Packet.Writable

  defstruct []

  @type t :: %__MODULE__{}

  @impl true
  def opcode, do: :server_path_refresh

  @impl true
  def write(%__MODULE__{}, writer), do: {:ok, writer}
end
