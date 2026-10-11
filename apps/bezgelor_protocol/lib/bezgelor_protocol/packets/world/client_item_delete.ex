defmodule BezgelorProtocol.Packets.World.ClientItemDelete do
  @moduledoc """
  ClientItemDelete (0x0149): destroy the item at a location.

  NexusForever layout: `From ItemLocation`.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.Packets.World.ClientItemMove

  defstruct [:from]

  @impl true
  def opcode, do: :client_item_delete

  @impl true
  def read(reader) do
    with {:ok, from, reader} <- ClientItemMove.read_location(reader) do
      {:ok, %__MODULE__{from: from}, reader}
    end
  end
end
