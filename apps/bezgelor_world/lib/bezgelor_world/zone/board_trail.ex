defmodule BezgelorWorld.Zone.BoardTrail do
  @moduledoc """
  The flame trail of a hoverboard's free sprint: pure decisions on a rider's
  info; the instance fires the proc and removes the auras.

  Hoverboard Sprint - Tier 2 (80531) has no visual of its own. It carries a
  proc on trigger 11 that casts Hoverboard Sprint Visual 82298 (the visual of
  the combat sprint 56621: the HoverBoard_Trail model) when the rider is not
  already under it, and 82298 lasts while prerequisite 9185 (type 87) holds.
  Read from names, not from client code: trigger 11 is "started moving" and
  type 87 "is moving" (docs/research/2026-10-13-sprint-and-dash.md).

  Designed: the server reports a rider moving on each change of position, and
  stopped after `stop_ms/0` without one; the trail goes with the sprint that
  made it. The proc on trigger 214, which casts 82299 to remove the trail, is
  not fired: the persistence prerequisite removes it.
  """

  alias BezgelorWorld.Zone.Mobility

  @trail 82_298
  @stop_ms 500

  @doc "Hoverboard Sprint Visual."
  def trail_spell, do: @trail

  @doc "No movement for this long and the rider has stopped."
  def stop_ms, do: @stop_ms

  @doc "The sprint whose proc starts the trail (the board's free sprint)."
  def sprint_spell, do: List.last(Mobility.board_sprint_spells())

  @doc "`spells` to remove, with the trail when the sprint that makes it is among them."
  def with_trail(spells), do: if(sprint_spell() in spells, do: [@trail | spells], else: spells)

  @doc "The rider changed position at `now`."
  def moved(info, now), do: Map.merge(info, %{board_moving?: true, board_moved_at: now})

  @doc "Is the rider under the free sprint and not yet trailing?"
  def wants_trail?(info) do
    held = info |> Map.get(:auras, %{}) |> Map.values() |> MapSet.new(& &1.spell4_id)
    sprint_spell() in held and @trail not in held
  end

  @doc "The rider's info, marked as stopped if it has not moved for `stop_ms/0`."
  def settle(%{board_moving?: true, board_moved_at: at} = info, now) when now - at >= @stop_ms,
    do: %{info | board_moving?: false}

  def settle(info, _now), do: info

  @doc "Off the board."
  def clear(info), do: Map.drop(info, [:board_moving?, :board_moved_at])
end
