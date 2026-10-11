defmodule BezgelorProtocol.Packets.World.ServerMovementControlRemove do
  @moduledoc """
  ServerMovementControlRemove (0x0639): the player no longer controls a unit
  (NexusForever `Player.SetControl(null)`, sent when a teleport starts). No
  fields.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  defstruct []

  @impl true
  def opcode, do: :server_movement_control_remove

  @impl true
  def write(%__MODULE__{}, writer), do: {:ok, writer}
end
