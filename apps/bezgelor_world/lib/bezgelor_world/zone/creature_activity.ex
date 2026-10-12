defmodule BezgelorWorld.Zone.CreatureActivity do
  @moduledoc """
  Which idle creatures a zone tick has to look at (issue #93).

  A continent has tens of thousands of creatures (Alizar: 22,905 spawns) and
  most are far from every player. Their aggro scan and idle AI (wandering,
  patrols) can't be seen or felt, so the tick leaves them alone until a player
  comes near: they **sleep**. Creatures in combat or evading are never put to
  sleep (their fight, leash and reset must finish wherever they are).

  A creature is awake when it is within the **activity range** of a player:
  the players' view range (200 units, what `Zone.Instance` introduces creatures
  at) so nothing a player can see freezes, and so more than any aggro range.
  The test is a grid lookup, not a distance per player: the world is cut into
  square cells of `range / 2`; a creature is awake when its cell is within 2
  cells of a player's cell, which covers the range from anywhere in the cell
  (it is conservative: up to 2.5 cells = 250 units on a side, never less than
  the range).

  A sleeping creature keeps its state. A wanderer or patroller mid-leg stands
  where the leg ended (positions are computed from the leg's start, so a leg
  that finished while it slept just ends there); it moves on when someone comes
  near. Respawn, corpse and aura timers don't depend on the tick's idle step.
  """

  # The players' view range, `Zone.Instance` `@view_range`.
  @default_range 200.0
  @cells_per_range 2

  @type cells :: MapSet.t({integer(), integer()})

  @doc "The activity range, in units (`config :bezgelor_world, :creature_activity_range`)."
  @spec default_range() :: float()
  def default_range, do: Application.get_env(:bezgelor_world, :creature_activity_range, @default_range)

  @doc """
  The cells to keep awake for `players` (a map of guid to a map with a
  `:position`).
  """
  @spec awake_cells(%{optional(term()) => map()}, number()) :: cells()
  def awake_cells(players, range \\ default_range()) do
    size = range / @cells_per_range

    for {_guid, %{position: position}} <- players,
        {cx, cz} = cell(position, size),
        dx <- -@cells_per_range..@cells_per_range,
        dz <- -@cells_per_range..@cells_per_range,
        into: MapSet.new(),
        do: {cx + dx, cz + dz}
  end

  @doc "Is a creature at `position` awake, given `awake_cells/2` for the same range?"
  @spec awake?(cells(), {number(), number(), number()}, number()) :: boolean()
  def awake?(cells, position, range \\ default_range()),
    do: MapSet.member?(cells, cell(position, range / @cells_per_range))

  defp cell({x, _y, z}, size), do: {floor(x / size), floor(z / size)}
end
