defmodule BezgelorProtocol.Handler.MoveToCastHandler do
  @moduledoc """
  Handles ClientMoveToCast (0x009B), the press of a ground-targeted ability (Spell4TargetMechanics
  targetType 4) with the point the player placed; see `BezgelorProtocol.Handler.CastSpellHandler`.
  """

  @behaviour BezgelorProtocol.Handler

  alias BezgelorProtocol.Handler.CastSpellHandler

  @impl true
  def handle(payload, state),
    do: CastSpellHandler.handle_cast_packet(:client_move_to_cast, payload, state)
end
