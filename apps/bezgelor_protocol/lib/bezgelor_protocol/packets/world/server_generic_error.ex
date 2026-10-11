defmodule BezgelorProtocol.Packets.World.ServerGenericError do
  @moduledoc """
  ServerGenericError (0x0106): a GenericError code the client shows as an
  error message (NexusForever `Player.SendGenericError`). `error` 8 bits.

  Codes (NexusForever `GenericError`) used so far:
  `instance_transfer_pending/0` (0x7F), `instance_invalid_destination/0` (0x80).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct error: 0

  @impl true
  def opcode, do: :server_generic_error

  @impl true
  def write(%__MODULE__{error: error}, writer),
    do: {:ok, PacketWriter.write_bits(writer, error, 8)}

  @doc "GenericError.InstanceTransferPending: a teleport is already under way."
  def instance_transfer_pending, do: 0x7F

  @doc "GenericError.InstanceInvalidDestination: the destination is off the map grid."
  def instance_invalid_destination, do: 0x80
end
