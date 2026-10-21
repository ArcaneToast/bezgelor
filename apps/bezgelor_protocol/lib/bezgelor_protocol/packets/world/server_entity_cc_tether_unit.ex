defmodule BezgelorProtocol.Packets.World.ServerEntityCCTetherUnit do
  @moduledoc """
  ServerEntityCCTetherUnit (0x0881): the unit the player's Tether (CCState 20) is measured from.

  One uint32, `unit_id` (NexusForever model; the client unpacks it with 0x14007ab50, a 32-bit read
  into a 4-byte struct). The client's handler (0x1403ed870) stores it on its own player unit
  (`[game + 0x6490] + 0x50c`), whichever unit the Tether landed on; the player's movement update
  (0x3a5583) then keeps the player within the Tether's length (`+0x508`, set when the CCState lands:
  CCStateAdditionalData `dataFloat00`, else GameFormula 988) of that unit's position. So it goes to
  the tethered player only (`BezgelorWorld.Spell.Tether`).
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter

  defstruct unit_id: 0

  @impl true
  def opcode, do: :server_entity_cc_tether_unit

  @impl true
  def write(%__MODULE__{} = p, writer), do: {:ok, PacketWriter.write_uint32(writer, p.unit_id)}
end
