defmodule BezgelorProtocol.Packets.World.ServerItemMove do
  @moduledoc """
  ServerItemMove (0x0569): an item moved to an empty location.

  NexusForever layout: `To ItemDragDrop` (Guid u64, DragDrop u64 =
  location << 8 | bag index), with the item's new location.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.Packets.World.NetworkItem

  defstruct [:guid, :location, :bag_index]

  @impl true
  def opcode, do: :server_item_move

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok, NetworkItem.write_drag_drop(writer, p.guid, p.location, p.bag_index)}
  end
end
