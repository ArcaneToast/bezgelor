defmodule BezgelorProtocol.Packets.World.ServerResurrectionUpdate do
  @moduledoc """
  ServerResurrectionUpdate (0x01AB): the dead player's resurrection options
  changed while the dialog is open (NexusForever `ResurrectionManager`'s
  `ResurrectionType` setter): another player's resurrection arrived, or Wake
  Here came off cooldown.

  `show_rez_flags` 8 bits (ResurrectionType, as in ServerResurrectionShow),
  `has_caster_rez_request` 1 bit. The client's unpack (0x14008dfd0) reads the
  same 9 bits.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  @type t :: %__MODULE__{show_rez_flags: non_neg_integer(), has_caster_rez_request: boolean()}

  defstruct show_rez_flags: 0, has_caster_rez_request: false

  @impl true
  def opcode, do: :server_resurrection_update

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_bits(p.show_rez_flags, 8)
     |> PacketWriter.write_bits(if(p.has_caster_rez_request, do: 1, else: 0), 1)}
  end
end
