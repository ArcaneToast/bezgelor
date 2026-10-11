defmodule BezgelorProtocol.Packets.World.ClientPathChangeRequest do
  @moduledoc """
  ClientPathChangeRequest (0x06B2): the player asks to make another unlocked
  path active (NexusForever `ClientPathChangeRequest`).

  Layout (client pack `0x14008bc60`): `path` 3 bits, `use_tokens` 1 bit (the
  player agreed to pay service tokens to skip the change cooldown; NexusForever
  calls it `OnCooldown`).
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct path: 0, use_tokens: false

  @type t :: %__MODULE__{path: 0..7, use_tokens: boolean()}

  @impl true
  def opcode, do: :client_path_change_request

  @impl true
  def read(reader) do
    with {:ok, path, reader} <- PacketReader.read_bits(reader, 3),
         {:ok, use_tokens, reader} <- PacketReader.read_bits(reader, 1) do
      {:ok, %__MODULE__{path: path, use_tokens: use_tokens == 1}, reader}
    end
  end
end
