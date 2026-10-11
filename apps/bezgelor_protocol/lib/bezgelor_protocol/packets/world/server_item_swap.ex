defmodule BezgelorProtocol.Packets.World.ServerItemSwap do
  @moduledoc """
  ServerItemSwap (0x0568): two items exchanged locations.

  NexusForever layout: `To ItemDragDrop, From ItemDragDrop`; `to` is the moved
  item at its new location, `from` the displaced item at its new location.
  Each side is `%{guid, location, bag_index}`.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.Packets.World.NetworkItem

  defstruct [:to, :from]

  @impl true
  def opcode, do: :server_item_swap

  @impl true
  def write(%__MODULE__{to: to, from: from}, writer) do
    writer =
      writer
      |> NetworkItem.write_drag_drop(to.guid, to.location, to.bag_index)
      |> NetworkItem.write_drag_drop(from.guid, from.location, from.bag_index)

    {:ok, writer}
  end
end
