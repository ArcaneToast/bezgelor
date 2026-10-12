defmodule BezgelorWorld.DayOne.Clock do
  @moduledoc """
  Where a day-one run's wall-clock time goes (#129): every stretch of the run
  is charged to the innermost category the bot is in (`within/2`):

    * `:travel` - walking, teleports, zone changes, approaching a target
    * `:combat` - fighting a creature (not walking to it)
    * `:loot` - waiting for and vacuuming loot after a kill
    * `:using` - activating or talking to a unit, with its cast time
    * `:dialog` - accepting and turning in quests
    * `:recover` - resting after a fight, resurrecting
    * `:side` - public events and path missions
    * `:housekeeping` - ability set, equipment, bags
    * `:overhead` - everything else (deciding what to do next, reading the quest log)

  `pump_ms` is the part of all this spent waiting on purpose (the bot's
  `pump/2`), whichever category it is in. `stuck_ms` is the time of objective
  attempts that made no progress; those minutes also sit in the categories
  above.

  State is kept in the process dictionary (one run per process).
  """

  @key :day_one_clock

  @doc "Start a run's clock."
  def reset do
    Process.put(@key, %{stack: [], mark: now(), totals: %{}, pump_ms: 0, stuck_ms: 0})
    :ok
  end

  @doc "Charge the time of `fun` to `category` (nested calls charge to the innermost)."
  def within(category, fun) do
    enter(category)

    try do
      fun.()
    after
      leave()
    end
  end

  def enter(category) do
    st = charge(state())
    put(%{st | stack: [category | st.stack]})
  end

  def leave do
    st = charge(state())
    put(%{st | stack: Enum.drop(st.stack, 1)})
  end

  @doc "Time spent waiting on purpose (a pump of `ms`)."
  def pumped(ms), do: put(Map.update!(state(), :pump_ms, &(&1 + ms)))

  @doc "An objective attempt without progress took `ms`."
  def stuck(ms), do: put(Map.update!(state(), :stuck_ms, &(&1 + ms)))

  @doc "Seconds per category, plus `:pump` and `:stuck`."
  def snapshot do
    st = charge(state())
    put(st)

    st.totals
    |> Map.new(fn {k, ms} -> {k, round(ms / 1000)} end)
    |> Map.put(:pump, round(st.pump_ms / 1000))
    |> Map.put(:stuck, round(st.stuck_ms / 1000))
  end

  defp charge(st) do
    t = now()
    category = List.first(st.stack) || :overhead
    %{st | mark: t, totals: Map.update(st.totals, category, t - st.mark, &(&1 + t - st.mark))}
  end

  defp state, do: Process.get(@key) || (reset() && Process.get(@key))
  defp put(st) do
    Process.put(@key, st)
    st
  end
  defp now, do: System.monotonic_time(:millisecond)
end
