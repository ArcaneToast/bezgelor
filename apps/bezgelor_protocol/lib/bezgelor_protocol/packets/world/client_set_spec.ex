defmodule BezgelorProtocol.Packets.World.ClientSetSpec do
  @moduledoc """
  ClientSetSpec (0x0174): switch to another action set (`AbilityBook.SetCurrentSpec`,
  `NextSpec`, `PrevSpec`).

  ```
  spec_index : 3 bits
  ```
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct spec_index: 0

  @impl true
  def opcode, do: :client_set_spec

  @impl true
  def read(reader) do
    with {:ok, index, reader} <- PacketReader.read_bits(reader, 3),
         do: {:ok, %__MODULE__{spec_index: index}, reader}
  end
end
