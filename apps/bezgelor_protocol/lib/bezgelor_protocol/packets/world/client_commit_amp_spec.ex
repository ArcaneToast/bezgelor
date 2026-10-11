defmodule BezgelorProtocol.Packets.World.ClientCommitAmpSpec do
  @moduledoc """
  ClientCommitAmpSpec (0x01A2): the whole AMP list the player wants for its
  active action set (`AbilityBook.CommitEldanAugmentationSpec`; the ability
  vendor's "Respec AMPs" sends it with an empty list).

  ```
  count : 7 bits
  amps  : uint16 * count
  ```
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct amps: []

  @impl true
  def opcode, do: :client_commit_amp_spec

  @impl true
  def read(reader) do
    with {:ok, count, reader} <- PacketReader.read_bits(reader, 7),
         {:ok, amps, reader} <- repeat(reader, count, []) do
      {:ok, %__MODULE__{amps: amps}, reader}
    end
  end

  defp repeat(reader, 0, acc), do: {:ok, Enum.reverse(acc), reader}

  defp repeat(reader, n, acc) do
    with {:ok, amp, reader} <- PacketReader.read_uint16(reader), do: repeat(reader, n - 1, [amp | acc])
  end
end
