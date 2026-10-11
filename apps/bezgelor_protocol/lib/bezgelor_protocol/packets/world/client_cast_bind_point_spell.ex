defmodule BezgelorProtocol.Packets.World.ClientCastBindPointSpell do
  @moduledoc """
  ClientCastBindPointSpell (0x0098): presumably the Recall (bind point)
  action. No NexusForever handler.

  Layout from the client's pack function (WildStar64 0x14007ec70): two uint32
  (`value0`, `value1`; meaning unknown). Logged until it's known what to cast
  and where a bind point is (BindPoint.tbl has no location).
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct value0: 0, value1: 0

  @impl true
  def opcode, do: :client_cast_bind_point_spell

  @impl true
  def read(reader) do
    with {:ok, value0, reader} <- PacketReader.read_bits(reader, 32),
         {:ok, value1, reader} <- PacketReader.read_bits(reader, 32) do
      {:ok, %__MODULE__{value0: value0, value1: value1}, reader}
    end
  end
end
