defmodule BezgelorProtocol.Packets.World.ServerUnlockedAmps do
  @moduledoc """
  ServerUnlockedAmps (0x019C): the "inlaid" AMPs the character has unlocked
  (AMPs whose EldanAugmentation row has an unlock item). Not named by
  NexusForever.

  ```
  count : 7 bits
  amps  : uint16 * count   EldanAugmentation ids
  ```

  The client keeps at most 54 and fires `CharacterUnlockedInlaidEldanAugmentation`
  (handler at 0x1403d1c00); the AMP window shows the others locked.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct amps: []

  @impl true
  def opcode, do: :server_unlocked_amps

  @impl true
  def write(%__MODULE__{amps: amps}, writer) do
    writer = PacketWriter.write_bits(writer, length(amps), 7)
    {:ok, Enum.reduce(amps, writer, &PacketWriter.write_uint16(&2, &1))}
  end
end
