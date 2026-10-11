defmodule BezgelorProtocol.Packets.World.ClientRespecAmps do
  @moduledoc """
  ClientRespecAmps (0x0151): take AMPs back out of an action set for a price
  (`AbilityBook.RespecEldanAugmentations`).

  ```
  spec_index   : 3 bits
  respec_type  : 3 bits   0 Full, 1 Section (value: category), 2 Single (value: AMP id)
  value        : 32 bits
  ```

  The client sends it only when the respec costs something (a free one just
  clears its own unsaved picks, `FUN_1403d1610`).
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct spec_index: 0, respec_type: 0, value: 0

  @impl true
  def opcode, do: :client_respec_amps

  @impl true
  def read(reader) do
    with {:ok, spec, reader} <- PacketReader.read_bits(reader, 3),
         {:ok, type, reader} <- PacketReader.read_bits(reader, 3),
         {:ok, value, reader} <- PacketReader.read_uint32(reader) do
      {:ok, %__MODULE__{spec_index: spec, respec_type: type, value: value}, reader}
    end
  end
end
