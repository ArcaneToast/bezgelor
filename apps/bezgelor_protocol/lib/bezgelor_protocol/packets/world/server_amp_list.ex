defmodule BezgelorProtocol.Packets.World.ServerAmpList do
  @moduledoc """
  ServerAmpList (0x01A3): AMPs (EldanAugmentation ids) slotted in one spec.

  ```
  spec_index : 3 bits
  count      : 7 bits
  amps       : uint16 * count
  ```
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @type t :: %__MODULE__{spec_index: non_neg_integer(), amps: [non_neg_integer()]}

  defstruct spec_index: 0, amps: []

  @impl true
  def opcode, do: :server_amp_list

  @impl true
  def write(%__MODULE__{} = packet, writer) do
    writer =
      writer
      |> PacketWriter.write_bits(packet.spec_index, 3)
      |> PacketWriter.write_bits(length(packet.amps), 7)

    {:ok, Enum.reduce(packet.amps, writer, &PacketWriter.write_uint16(&2, &1))}
  end
end
