defmodule BezgelorProtocol.Handler.MovementControlAckHandler do
  @moduledoc """
  Opcode 0x0635 from the client (named Server0635 in NexusForever, which ignores it): the
  client's acknowledgement of a ServerMovementControl. Its handler (WildStar64.exe
  0x14057a630, the ServerMovementControl case of the message switch at 0x1403ec7c9) sends
  0x0635 with the message's ticket (uint32) before it hands the unit to the player.

  So the client's movement up to this message was sent before it took the control back:
  after an in-world teleport (`BezgelorProtocol.Teleport` `relocate/2`) the ClientEntityCommands
  still on the way are from where the player stood before it. They are ignored until this
  acknowledgement (`:relocating` in the session, see
  `BezgelorProtocol.Handler.EntityCommandHandler`); before, they put the player back on the pad
  it had just left and the pad fired again (report 45).
  """

  @behaviour BezgelorProtocol.Handler

  require Logger

  @impl true
  def handle(payload, state) do
    ticket =
      case payload do
        <<ticket::little-32, _::binary>> -> ticket
        _ -> nil
      end

    if Map.has_key?(state.session_data, :relocating) do
      Logger.debug(
        "[MovementControl] control acknowledged (ticket #{inspect(ticket)}) after a teleport"
      )
    end

    {:ok, %{state | session_data: Map.delete(state.session_data, :relocating)}}
  end
end
