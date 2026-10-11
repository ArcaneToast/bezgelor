defmodule Bezgelor.Events.Sink.Postgres do
  @moduledoc """
  The Postgres sink: `insert_all` into `game_events` (partitioned by month,
  `Bezgelor.Events.Partitions`), `game_events_debug` and `event_rollups`
  (an upsert per minute key).
  """

  @behaviour Bezgelor.Events.Sink

  import Ecto.Query

  alias BezgelorDb.Repo
  alias Bezgelor.Events.Schema.{DebugEvent, GameEvent, Rollup}

  # Postgres takes at most 65 535 parameters per statement; 19 columns x 1000 is well under.
  @chunk 1000

  @impl true
  def write_events(rows), do: insert(GameEvent, rows)

  @impl true
  def write_debug(rows), do: insert(DebugEvent, rows)

  @impl true
  def write_rollups(rows) do
    on_conflict =
      from(r in Rollup,
        update: [
          set: [
            count: fragment("? + EXCLUDED.count", r.count),
            sum: fragment("? + EXCLUDED.sum", r.sum),
            min: fragment("LEAST(?, EXCLUDED.min)", r.min),
            max: fragment("GREATEST(?, EXCLUDED.max)", r.max)
          ]
        ]
      )

    rows
    |> Enum.chunk_every(@chunk)
    |> Enum.each(fn chunk ->
      Repo.insert_all(Rollup, chunk,
        on_conflict: on_conflict,
        conflict_target: [:minute, :type, :scope, :scope_key, :field]
      )
    end)
  end

  defp insert(schema, rows) do
    rows |> Enum.chunk_every(@chunk) |> Enum.each(&Repo.insert_all(schema, &1))
  end
end
