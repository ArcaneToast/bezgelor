defmodule BezgelorProtocol.Packets.World.ServerStanceChanged do
  @moduledoc """
  ServerStanceChanged (0x019F): the character's innate ability (stance) index,
  sent on world entry and as the answer to ClientSetStance (NexusForever
  sends it in both places).

  ```
  innate_index : 2 bits
  ```

  The client ignores an index with no innate ability behind it (handler at
  0x1403b9530) and otherwise makes it current and fires `StanceChanged`.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct innate_index: 0

  @impl true
  def opcode, do: :server_stance_changed

  @impl true
  def write(%__MODULE__{innate_index: index}, writer),
    do: {:ok, PacketWriter.write_bits(writer, index, 2)}
end
