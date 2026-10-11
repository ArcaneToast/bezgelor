defmodule BezgelorProtocol.Packets.World.ServerBindPoint do
  @moduledoc """
  ServerBindPoint (0x016D): the player is now bound to a bind point. NexusForever
  has no name for it; the layout and meaning are from the client (unpack
  WildStar64 `0x14008ed80`, handler `0x1403cbb10`): a
  16-bit BindPoint.tbl id. The handler stores it as the player's bind point id
  (the same field ServerPlayerCreate's `BindPoint` sets at login), which is what
  `GameLib.HasBindPoint()` tests (a BindPoint row with that id exists): the
  Recall button and the Stuck window's "Bind" button show once it is set.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct bind_point_id: 0

  @impl true
  def opcode, do: :server_bind_point

  @impl true
  def write(%__MODULE__{bind_point_id: id}, writer),
    do: {:ok, PacketWriter.write_bits(writer, id, 16)}
end
