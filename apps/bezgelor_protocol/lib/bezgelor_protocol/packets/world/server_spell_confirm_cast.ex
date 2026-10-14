defmodule BezgelorProtocol.Packets.World.ServerSpellConfirmCast do
  @moduledoc """
  ServerSpellConfirmCast (0x07FD): the server accepted a cast the player's own client
  started, and names it (NexusForever `ServerSpellConfirmCast`: "After a client
  initialises a spell cast, the server confirms the cast with this message. Not used when
  spell casts are initiated by other sources.").

  ```
  client_spell_cast_unique_id : uint32 (ClientCastSpell's first field)
  server_unique_id            : uint32 (the cast id ServerSpellGo/Finish carry)
  primary_target_id           : uint32
  position                    : Position
  yaw                         : float32
  initial_positions           : count(8) + InitialPosition
  telegraph_positions         : count(8) + TelegraphPosition
  ```

  The client (unpack 0x140094e10, handler 0x1405a4e60) looks the cast up among the spells
  it created itself when the player pressed the ability (0x1403988d0 -> 0x140561780, server
  id 0, kept in the list at spell manager +0x7c8, keyed by the local counter the client sends
  as ClientCastSpell's first field), binds it to `server_unique_id` (0x14055de80) and starts
  it (0x14053dd00) as ServerSpellStart's handler starts a new one. A client id it doesn't
  hold is logged and ignored: nothing plays. The third field is stored as the spell's primary
  target (spell +0x158, ServerSpellStart's PrimaryTargetId); NexusForever names it CasterId.
  """
  @behaviour BezgelorProtocol.Packet.Writable

  alias BezgelorProtocol.PacketWriter
  alias BezgelorProtocol.Packets.World.SpellPositions

  defstruct client_spell_cast_unique_id: 0,
            server_unique_id: 0,
            primary_target_id: 0,
            position: {0.0, 0.0, 0.0},
            yaw: 0.0,
            initial_positions: [],
            telegraph_positions: []

  @impl true
  def opcode, do: :server_spell_confirm_cast

  @impl true
  def write(%__MODULE__{} = p, writer) do
    {:ok,
     writer
     |> PacketWriter.write_uint32(p.client_spell_cast_unique_id)
     |> PacketWriter.write_uint32(p.server_unique_id)
     |> PacketWriter.write_uint32(p.primary_target_id)
     |> SpellPositions.write_position(p.position)
     |> PacketWriter.write_float32(p.yaw / 1)
     |> SpellPositions.write_initial_positions(p.initial_positions)
     |> SpellPositions.write_telegraph_positions(p.telegraph_positions)}
  end
end
