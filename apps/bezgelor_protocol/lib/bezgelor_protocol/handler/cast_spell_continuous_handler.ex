defmodule BezgelorProtocol.Handler.CastSpellContinuousHandler do
  @moduledoc "Handles ClientCastSpellContinuous (0x04DB); see `BezgelorProtocol.Handler.CastSpellHandler`."

  @behaviour BezgelorProtocol.Handler

  alias BezgelorProtocol.Handler.CastSpellHandler

  @impl true
  def handle(payload, state),
    do: CastSpellHandler.handle_cast_packet(:client_cast_spell_continuous, payload, state)
end
