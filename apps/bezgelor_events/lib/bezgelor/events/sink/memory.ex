defmodule Bezgelor.Events.Sink.Memory do
  @moduledoc """
  A sink that keeps the last `limit` (default 20 000) rows of each tier in
  ETS. The test environment uses it (so the many zone tests never need a
  database connection in the buffer), and `events/1`, `debug/0` and
  `rollups/0` let a test read what was written after `Bezgelor.Events.flush/0`.
  """

  @behaviour Bezgelor.Events.Sink

  @table :bezgelor_events_memory_sink

  @impl true
  def write_events(rows), do: store(:events, rows)

  @impl true
  def write_debug(rows), do: store(:debug, rows)

  @impl true
  def write_rollups(rows), do: store(:rollups, rows)

  @doc "Tier-1 rows written, oldest first; `filter` keeps rows whose fields match (`%{character_id: 1}`)."
  @spec events(map() | keyword()) :: [map()]
  def events(filter \\ %{}), do: read(:events, filter)

  @doc "Debug rows written, oldest first."
  @spec debug(map() | keyword()) :: [map()]
  def debug(filter \\ %{}), do: read(:debug, filter)

  @doc "Rollup rows written, oldest first."
  @spec rollups(map() | keyword()) :: [map()]
  def rollups(filter \\ %{}), do: read(:rollups, filter)

  @doc "Forget everything."
  @spec clear() :: :ok
  def clear do
    if :ets.whereis(@table) != :undefined, do: :ets.delete_all_objects(@table)
    :ok
  end

  defp store(kind, rows) do
    ensure()
    limit = Application.get_env(:bezgelor_events, :memory_sink_limit, 20_000)

    for row <- rows do
      :ets.insert(@table, {{kind, System.unique_integer([:monotonic])}, row})
    end

    trim(kind, limit)
    :ok
  end

  defp trim(kind, limit) do
    keys = :ets.select(@table, [{{{kind, :"$1"}, :_}, [], [:"$1"]}])
    excess = length(keys) - limit
    if excess > 0, do: keys |> Enum.sort() |> Enum.take(excess) |> Enum.each(&:ets.delete(@table, {kind, &1}))
  end

  defp read(kind, filter) do
    ensure()
    filter = Map.new(filter)

    :ets.select(@table, [{{{kind, :"$1"}, :"$2"}, [], [{{:"$1", :"$2"}}]}])
    |> Enum.sort_by(&elem(&1, 0))
    |> Enum.map(&elem(&1, 1))
    |> Enum.filter(fn row -> Enum.all?(filter, fn {k, v} -> Map.get(row, k) == v end) end)
  end

  # The table is created by the application (heir-less, owned by a long-lived
  # process), or on first use.
  @doc false
  def ensure do
    if :ets.whereis(@table) == :undefined do
      try do
        :ets.new(@table, [:ordered_set, :public, :named_table, write_concurrency: true])
      rescue
        ArgumentError -> :ok
      end
    end

    :ok
  end
end
