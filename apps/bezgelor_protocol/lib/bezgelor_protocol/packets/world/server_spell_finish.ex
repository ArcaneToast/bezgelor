defmodule BezgelorProtocol.Packets.World.ServerSpellFinish do
  @moduledoc """
  ServerSpellFinish (0x07FE): a cast's effects have finished.

  ```
  server_unique_id : uint32
  ```
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct server_unique_id: 0

  @impl true
  def opcode, do: :server_spell_finish

  @impl true
  def write(%__MODULE__{} = p, writer),
    do: {:ok, PacketWriter.write_uint32(writer, p.server_unique_id)}
end
