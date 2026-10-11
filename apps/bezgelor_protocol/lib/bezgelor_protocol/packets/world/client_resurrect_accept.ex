defmodule BezgelorProtocol.Packets.World.ClientResurrectAccept do
  @moduledoc """
  ClientResurrectAccept (0x015A): the dead player picked a resurrection option
  (NexusForever `ClientResurrectAccept`).

  `unit_id` uint32, `rez_type` 32 bits (ResurrectionType, e.g. WakeHere 0x01).
  """
  @behaviour BezgelorProtocol.Packet.Readable

  alias BezgelorProtocol.PacketReader

  defstruct unit_id: 0, rez_type: 0

  @impl true
  def opcode, do: :client_resurrect_accept

  @impl true
  def read(reader) do
    with {:ok, unit_id, reader} <- PacketReader.read_uint32(reader),
         {:ok, rez_type, reader} <- PacketReader.read_bits(reader, 32) do
      {:ok, %__MODULE__{unit_id: unit_id, rez_type: rez_type}, reader}
    end
  end
end
