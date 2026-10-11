defmodule BezgelorProtocol.Packets.World.ServerPathChangeResult do
  @moduledoc """
  ServerPathChangeResult (0x06B3): the answer to ClientPathChangeRequest
  (NexusForever `ServerPathChangeResult`); the UI shows it (`PathChangeResult`).

  Layout: `result` 8 bits (GenericError: 0x00 Ok, 0xA4 PathChangeInsufficientFunds,
  0xA5 PathChangeNotUnlocked, 0xA6 PathChangeOnCooldown, 0xA7 PathChangeRequested).
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct result: 0

  @type t :: %__MODULE__{result: non_neg_integer()}

  @impl true
  def opcode, do: :server_path_change_result

  @impl true
  def write(%__MODULE__{} = packet, writer),
    do: {:ok, PacketWriter.write_bits(writer, packet.result, 8)}
end
