defmodule BezgelorWorld.Social.RateLimit do
  @moduledoc """
  A fixed-window rate limit per key, kept in ETS (`Social.Tables`, table
  `:rate_limits`), for whispers, channel lines, /who and the mute reminder.
  Callable from any process; a race between two processes of the same key
  can let an extra request through, which doesn't matter here.
  """

  alias BezgelorWorld.Social.Tables

  @doc """
  Count one use of `key` and say whether it is within `limit` uses per
  `window_seconds`. Pass `now_ms` in tests.
  """
  @spec allow?(term(), {pos_integer(), pos_integer()}, integer()) :: boolean()
  def allow?(key, {limit, window_seconds}, now_ms \\ System.monotonic_time(:millisecond)) do
    table = Tables.table(:rate_limits)
    window = window_seconds * 1000

    case :ets.lookup(table, key) do
      [{_, started, count}] when now_ms - started < window ->
        :ets.insert(table, {key, started, count + 1})
        count < limit

      _ ->
        :ets.insert(table, {key, now_ms, 1})
        limit >= 1
    end
  rescue
    ArgumentError -> true
  end

  @doc "Forget a key (a player logged out)."
  def reset(key) do
    :ets.delete(Tables.table(:rate_limits), key)
    :ok
  rescue
    ArgumentError -> :ok
  end

  @doc "Drop windows that ended long ago (housekeeping)."
  def sweep(max_age_seconds \\ 600) do
    cutoff = System.monotonic_time(:millisecond) - max_age_seconds * 1000
    :ets.select_delete(Tables.table(:rate_limits), [{{:_, :"$1", :_}, [{:<, :"$1", cutoff}], [true]}])
  rescue
    ArgumentError -> 0
  end
end
