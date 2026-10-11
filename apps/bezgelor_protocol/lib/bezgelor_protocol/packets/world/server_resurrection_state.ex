defmodule BezgelorProtocol.Packets.World.ServerResurrectionState do
  @moduledoc """
  ServerResurrectionState (0x0100): whether the player may resurrect others
  (NexusForever `ResurrectionManager.SendResurrectionState`, at login).

  `forbidden` 1 bit, `rez_type` 8 bits (ResurrectionType). NexusForever writes
  the enum without a width (GamePacketWriter's 64-bit default), but the
  client's parser reads 8 bits, as in ServerResurrectionShow: 9 bits in all
  (oracle test).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct forbidden: false, rez_type: 0

  @impl true
  def opcode, do: :server_resurrection_state

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(if(p.forbidden, do: 1, else: 0), 1)
     |> PacketWriter.write_bits(p.rez_type, 8)}
  end
end
