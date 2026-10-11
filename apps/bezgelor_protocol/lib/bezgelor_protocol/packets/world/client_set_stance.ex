defmodule BezgelorProtocol.Packets.World.ClientSetStance do
  @moduledoc """
  ClientSetStance (0x016F): the player chose a stance (innate ability) in the
  action bar's stance popout (`GameLib.SetCurrentClassInnateAbilityIndex`).

  ```
  innate_index : 8 bits
  ```
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct innate_index: 0

  @impl true
  def opcode, do: :client_set_stance

  @impl true
  def read(reader) do
    with {:ok, index, reader} <- PacketReader.read_bits(reader, 8),
         do: {:ok, %__MODULE__{innate_index: index}, reader}
  end
end
