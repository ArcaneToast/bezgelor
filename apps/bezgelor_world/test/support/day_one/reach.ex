defmodule BezgelorWorld.DayOne.Reach do
  @moduledoc """
  Whether the bot stands where the server lets it use a unit's service (a vendor's shop, a repair). The server
  checks the player's own position against the unit's (`BezgelorWorld.Interaction.within_reach?/2`), not the
  place the bot meant to walk to, so a bot that was killed or blocked on the way must not send the request
  as if it had arrived (the server answers "vendor too far", `:server_generic_error`).
  """

  alias BezgelorWorld.Interaction

  # A margin under the server's range, for the movement between the check and the request.
  @margin 3.0

  @doc "Is a bot at `bot` close enough to a unit at `unit` to use it (3-D, the server's range less a margin)?"
  @spec in_reach?({number(), number(), number()}, {number(), number(), number()}) :: boolean()
  def in_reach?(bot, unit), do: Interaction.distance(bot, unit) <= Interaction.range() - @margin
end
