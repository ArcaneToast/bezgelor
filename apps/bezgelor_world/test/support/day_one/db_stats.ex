defmodule BezgelorWorld.DayOne.DbStats do
  @moduledoc """
  What the database cost a day-one run, from the repo's telemetry (`[:bezgelor_db, :repo, :query]`):
  queries, the time they took and the time they waited for a connection (`queue_time`). Parallel runs
  share one Ecto sandbox owner, so every bot's queries go through one connection; a queue time that
  grows with the number of bots shows that this single connection is the bottleneck.

  `attach/0` starts counting, `snapshot/0` reads the totals (milliseconds), `detach/0` stops.
  The memory sampler adds the snapshot to each line as `db`.
  """

  @table :day_one_db_stats
  @handler "day-one-db-stats"
  @event [:bezgelor_db, :repo, :query]

  def attach do
    detach()
    :ets.new(@table, [:named_table, :public, :set])
    :ets.insert(@table, {:totals, 0, 0, 0, 0})
    :telemetry.attach(@handler, @event, &__MODULE__.handle/4, nil)
    :ok
  end

  def detach do
    :telemetry.detach(@handler)
    if :ets.whereis(@table) != :undefined, do: :ets.delete(@table)
    :ok
  end

  @doc false
  def handle(_event, m, _meta, _config) do
    us = fn key -> System.convert_time_unit(Map.get(m, key) || 0, :native, :microsecond) end
    queue = us.(:queue_time)
    # {:totals, queries, total_us, queue_us, max_queue_us}
    :ets.update_counter(@table, :totals, [{2, 1}, {3, us.(:total_time)}, {4, queue}])
    [{:totals, _, _, _, max}] = :ets.lookup(@table, :totals)
    if queue > max, do: :ets.update_element(@table, :totals, {5, queue})
    :ok
  rescue
    _ -> :ok
  end

  @doc "`%{queries, total_ms, queue_ms, max_queue_ms}`, or nil when not attached."
  def snapshot do
    case :ets.lookup(@table, :totals) do
      [{:totals, n, total, queue, max}] ->
        %{queries: n, total_ms: round(total / 1000), queue_ms: round(queue / 1000), max_queue_ms: round(max / 1000)}

      _ ->
        nil
    end
  rescue
    _ -> nil
  end
end
