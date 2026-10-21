defmodule BezgelorProtocol.Packets.World.ClientEntityInteract do
  @moduledoc """
  ClientEntityInteract (0x07EA): the player interacted with a unit (right click
  or the interact key).

  Layout (NexusForever `ClientEntityInteract`, bit-packed):

  ```
  unit_id : uint32 - the unit interacted with
  type    : 7 bits - InteractionType (0x25 TalkTo, 0x31 Vendor, ...)
  ```
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  @type t :: %__MODULE__{unit_id: non_neg_integer(), type: non_neg_integer()}

  defstruct unit_id: 0, type: 0

  # NexusForever InteractionType values used by the server.
  @talk_to 0x25
  @vendor 0x31
  @mail 0x44
  @bank 0x42

  @doc "InteractionType TalkTo (quest NPCs and dialog)."
  def talk_to, do: @talk_to

  @doc "InteractionType Vendor."
  def vendor, do: @vendor

  @doc "InteractionType Bank (a banker or Depositron; the client opens the window itself)."
  def bank, do: @bank

  @doc "InteractionType Mail (a mailbox; the client opens the window itself)."
  def mail, do: @mail

  # InteractionType None (0x65), sent with unit 0.
  @closed 0x65

  @doc """
  InteractionType None (0x65) with unit 0: the client closed an interaction window. The
  vendor window sends it on close (Vendor.lua `OnWindowClosed` -> `Event_CancelVending`,
  "deselects [the interact target] and fires the CloseVendorWindow event"), and so do the
  taxi map, the bank and the other windows. Nothing is to be answered.
  """
  def closed, do: @closed

  @impl true
  def opcode, do: :client_entity_interact

  @impl true
  def read(reader) do
    with {:ok, unit_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, type, reader} <- PacketReader.read_bits(reader, 7) do
      {:ok, %__MODULE__{unit_id: unit_id, type: type}, reader}
    end
  end
end
