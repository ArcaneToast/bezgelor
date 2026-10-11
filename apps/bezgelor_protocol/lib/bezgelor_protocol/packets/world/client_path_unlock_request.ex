defmodule BezgelorProtocol.Packets.World.ClientPathUnlockRequest do
  @moduledoc """
  ClientPathUnlockRequest (0x06BD): the player asks to unlock another path for
  service tokens (NexusForever `ClientPathUnlockRequest`).

  Layout (client pack `0x14007edf0`): `path` 3 bits.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct path: 0

  @type t :: %__MODULE__{path: 0..7}

  @impl true
  def opcode, do: :client_path_unlock_request

  @impl true
  def read(reader) do
    with {:ok, path, reader} <- PacketReader.read_bits(reader, 3) do
      {:ok, %__MODULE__{path: path}, reader}
    end
  end
end
