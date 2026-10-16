defmodule BezgelorProtocol.Packets.World.ClientItemUse do
  @moduledoc """
  ClientItemUse (0x0943): the player uses an item.

  NexusForever layout, bit-packed (242 bits, the size the client's parser reads):

  ```
  CastingId uint32, Location ItemLocation (9 bits, uint32), TargetUnitId uint32,
  TargetLocation ItemLocation, Position (3 x float32)
  ```

  `CastingId` is the id the client gave its own spell object for the use (as
  ClientCastSpell's ClientSpellCastUniqueId); NexusForever ignores it.
  `TargetLocation` is the item aimed at, for items used on another item.
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader
  alias BezgelorProtocol.Packets.World.ClientItemMove

  defstruct [:casting_id, :location, :target_unit_id, :target_location, :position]

  @impl true
  def opcode, do: :client_item_use

  @impl true
  def read(reader) do
    with {:ok, casting_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, location, reader} <- ClientItemMove.read_location(reader),
         {:ok, target_unit_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, target_location, reader} <- ClientItemMove.read_location(reader),
         {:ok, x, reader} <- PacketReader.read_float32(reader),
         {:ok, y, reader} <- PacketReader.read_float32(reader),
         {:ok, z, reader} <- PacketReader.read_float32(reader) do
      {:ok,
       %__MODULE__{
         casting_id: casting_id,
         location: location,
         target_unit_id: target_unit_id,
         target_location: target_location,
         position: {x, y, z}
       }, reader}
    end
  end
end
