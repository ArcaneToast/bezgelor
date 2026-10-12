defmodule Bezgelor.Events.Sink do
  @moduledoc """
  Where the stream's rows go (requirement 3: Postgres now, behind an
  abstract layer). The buffer and the rollup flusher call a sink with
  batches of plain row maps (`Bezgelor.Events.Event.to_row/4`,
  `to_debug_row/3`, `Bezgelor.Events.Rollups.rows/1`).

  - `Bezgelor.Events.Sink.Postgres`: the default, `game_events`,
    `game_events_debug`, `event_rollups`.
  - `Bezgelor.Events.Sink.Memory`: an ETS ring for tests and a server run
    without a database.

  Another sink (files, DuckDB/Parquet export) implements these three
  callbacks. Sinks are called from one process each (the buffer, the rollup
  flusher), never from a zone or connection.
  """

  @doc "Write tier-1 rows."
  @callback write_events([map()]) :: :ok | {:error, term()}

  @doc "Write tier-3 (debug) rows."
  @callback write_debug([map()]) :: :ok | {:error, term()}

  @doc """
  Write tier-2 rows, adding to any existing row of the same minute, type,
  scope, key and field (counts and sums added, min and max kept).
  """
  @callback write_rollups([map()]) :: :ok | {:error, term()}
end
