defmodule BezgelorProtocol.Packets.World.ClientStuck do
  @moduledoc """
  ClientStuck (0x0831): sent by `GameLib.SupportStuck(eAction)` from the Stuck
  window (actions RecallBind, RecallDeath, RecallHouse). No NexusForever
  handler.

  Layout from the client's pack function (WildStar64 0x14007c7c0): `action`
  3 bits, then a uint32 (`value`, meaning unknown). The action numbering isn't
  confirmed; the Lua binding accepts 1..3.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct action: 0, value: 0

  @impl true
  def opcode, do: :client_stuck

  @impl true
  def read(reader) do
    with {:ok, action, reader} <- PacketReader.read_bits(reader, 3),
         {:ok, value, reader} <- PacketReader.read_bits(reader, 32) do
      {:ok, %__MODULE__{action: action, value: value}, reader}
    end
  end
end
