defmodule BezgelorProtocol.RestedXp do
  @moduledoc """
  Rested experience accumulates while a character is logged out (GitHub issue
  #28). WildStar's exact rates aren't in the client tables or NexusForever,
  so this is designed: every hour offline (after the first 15 minutes) adds
  5% of the current level's experience span (a full level in 20 hours), up
  to 1.5 levels' worth. Kills spend it (`BezgelorWorld.Quest.Experience`:
  the 50% kill bonus comes out of the pool). Rest areas (cities, housing)
  aren't distinguished.
  """

  alias BezgelorData.Store

  @grace_seconds 15 * 60
  @per_hour 0.05
  @cap_levels 1.5

  @doc "The character's rested pool after `offline_seconds` offline at `level`."
  @spec accrue(non_neg_integer(), pos_integer(), non_neg_integer()) :: non_neg_integer()
  def accrue(pool, level, offline_seconds) when offline_seconds > @grace_seconds do
    span = level_span(level)
    earned = trunc(span * @per_hour * (offline_seconds / 3600))
    min(pool + earned, trunc(span * @cap_levels))
  end

  def accrue(pool, _level, _offline_seconds), do: pool

  @doc "Seconds since the character was last saved (its logout), or 0."
  @spec offline_seconds(map(), DateTime.t()) :: non_neg_integer()
  def offline_seconds(character, now \\ DateTime.utc_now()) do
    last =
      [Map.get(character, :last_online), Map.get(character, :updated_at)]
      |> Enum.reject(&is_nil/1)
      |> Enum.map(&to_datetime/1)
      |> Enum.max(DateTime, fn -> nil end)

    if last, do: max(DateTime.diff(now, last), 0), else: 0
  end

  defp to_datetime(%DateTime{} = dt), do: dt
  defp to_datetime(%NaiveDateTime{} = n), do: DateTime.from_naive!(n, "Etc/UTC")

  # XpPerLevel: experience from this level to the next.
  defp level_span(level) do
    with {:ok, this} <- Store.get_xp_per_level(level),
         {:ok, next} <- Store.get_xp_per_level(level + 1) do
      max(next.minXpForLevel - this.minXpForLevel, 0)
    else
      _ -> 0
    end
  end
end
