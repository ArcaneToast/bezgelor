defmodule BezgelorProtocol.Packets.World.ServerPathUnlockResult do
  @moduledoc """
  ServerPathUnlockResult (0x06BE): the answer to ClientPathUnlockRequest, with
  the paths now unlocked (NexusForever `ServerPathUnlockResult`).

  Layout (client unpack `0x14008d500`):

  ```
  result             : 8 bits (GenericError: 0x00 Ok, 0xA2 PathAlreadyUnlocked,
                               0xA3 PathInsufficientFunds)
  unlocked_path_mask : 4 bits
  ```

  NexusForever writes the mask as a full 32-bit value; the client reads 4 bits.
  """

  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct result: 0, unlocked_path_mask: 0

  @type t :: %__MODULE__{result: non_neg_integer(), unlocked_path_mask: non_neg_integer()}

  @impl true
  def opcode, do: :server_path_unlock_result

  @impl true
  def write(%__MODULE__{} = packet, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(packet.result, 8)
     |> PacketWriter.write_bits(packet.unlocked_path_mask, 4)}
  end
end
