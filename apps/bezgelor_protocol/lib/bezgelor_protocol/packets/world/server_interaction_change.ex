defmodule BezgelorProtocol.Packets.World.ServerInteractionChange do
  @moduledoc """
  ServerInteractionChange (0x0237): end the player's interaction with a unit
  from the server side.

  NexusForever only names the opcode ("opens or closes different UI
  windows"). Client (WildStar64 HandleGameMessage case 0x0237, unpack
  0x14007ab50): `unit_id` uint32. When it is the unit the player is
  interacting with, the client clears the interaction (event 0x65, without
  telling the server) and fires the window's close event - `TaxiWindowClose`
  for a taxi vendor, `Dialog_Close`, `MailBoxDeactivate`, ... (0x1403a71f0).
  Any other unit id is ignored.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0

  @impl true
  def opcode, do: :server_interaction_change

  @impl true
  def write(%__MODULE__{unit_id: unit_id}, writer),
    do: {:ok, PacketWriter.write_bits(writer, unit_id, 32)}
end
