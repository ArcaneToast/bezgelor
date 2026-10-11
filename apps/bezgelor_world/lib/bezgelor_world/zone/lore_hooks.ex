defmodule BezgelorWorld.Zone.LoreHooks do
  @moduledoc """
  The zone's two lore hooks (datacubes and the zone map; the rules are in
  `BezgelorWorld.Lore.Events`, run by the player's progress tracker).

    * `activated/4`: a player used a unit (ClientActivateUnit, or
      ClientActivateUnitCast). If the unit is a creature within reach, the
      tracker is told `{:activate, creature_id, checklist_idx, mode}`: it
      unlocks the datacube or journal entry the object holds, and counts the
      interaction for achievements (lockboxes, lore journals, Secret Stashes).
    * `moved/3`: a player moved. Every `@step` units the tracker is told
      `{:position, position}` so the zone map can reveal what it walks past.

  Both only publish (`BezgelorWorld.Progress.publish/2`, a message): nothing
  here waits, and a player without a tracker (a test) costs nothing.
  """

  alias BezgelorWorld.Progress
  alias BezgelorWorld.Zone.Creatures

  # How far from a datacube a pickup is accepted (the activate spell's range is
  # 5; the player may have moved on while the request travelled, and the
  # server's idea of the position lags). Designed.
  @pickup_range 40.0

  # NexusForever rate-limits zone map checks to 10 units of movement.
  @step 10.0

  @doc "A player used unit `unit_id` (`mode` :cast with an activate spell, :plain without)."
  @spec activated(map(), non_neg_integer(), non_neg_integer(), :cast | :plain) :: map()
  def activated(state, guid, unit_id, mode) do
    with %{character: %{id: character_id}} <- state.player_info[guid],
         %{position: position} <- state.entities[guid],
         %{entity: %{position: where, creature_id: creature_id}} = creature <-
           Creatures.get(state.zone_creatures, unit_id, System.monotonic_time(:millisecond)),
         true <- is_integer(creature_id) and creature_id > 0,
         true <- distance(where, position) <= @pickup_range do
      idx = get_in(creature, [:spawn_def, :quest_checklist_idx]) || 0
      Progress.publish(character_id, {:activate, creature_id, idx, mode})
    else
      _ -> :ok
    end

    state
  end

  @doc "A player moved to `position`."
  @spec moved(map(), non_neg_integer(), {number(), number(), number()}) :: map()
  def moved(state, guid, position) do
    case state.player_info[guid] do
      %{character: %{id: character_id}} = info ->
        last = Map.get(info, :lore_position)

        if last == nil or distance(last, position) >= @step do
          Progress.publish(character_id, {:position, position})
          put_in(state.player_info[guid], Map.put(info, :lore_position, position))
        else
          state
        end

      _ ->
        state
    end
  end

  defp distance({x1, y1, z1}, {x2, y2, z2}),
    do: :math.sqrt((x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2) + (z1 - z2) * (z1 - z2))
end
