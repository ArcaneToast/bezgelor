defmodule Bezgelor.Events.Partitions do
  @moduledoc """
  Monthly partitions of the forever tables, `game_events` (on
  `occurred_at`) and `event_rollups` (on `minute`).

  `ensure/2` creates the partitions for the current month and the next
  `months_ahead` (default 2), named `<table>_pYYYY_MM`.
  `Bezgelor.Events.Maintenance` runs it at start and every hour, so a month's
  partition exists weeks before its first row.

  Each table also has a `<table>_default` partition, a safety net for a row
  outside every monthly range (a clock far off, or a server that was down
  over the turn of two months). When a monthly partition is created and the
  default already holds rows of that month, they are moved into it in the
  same transaction (Postgres refuses to create the partition otherwise).

  Old partitions are never dropped: tiers 1 and 2 are kept forever.
  """

  alias BezgelorDb.Repo

  require Logger

  @tables [game_events: "occurred_at", event_rollups: "minute"]

  @doc "The partitioned tables and their time columns."
  @spec tables() :: keyword()
  def tables, do: @tables

  @doc "Ensure this month's and the next `months_ahead` months' partitions for every table. Returns the created names."
  @spec ensure_all(non_neg_integer(), Date.t()) :: [String.t()]
  def ensure_all(months_ahead \\ 2, today \\ Date.utc_today()) do
    Enum.flat_map(@tables, fn {table, _col} -> ensure(table, months_ahead, today) end)
  end

  @doc "Ensure the partitions of one table; returns the names created now."
  @spec ensure(atom(), non_neg_integer(), Date.t()) :: [String.t()]
  def ensure(table, months_ahead \\ 2, today \\ Date.utc_today()) do
    first = Date.beginning_of_month(today)

    for offset <- 0..months_ahead,
        from = Date.shift(first, month: offset),
        name = partition_name(table, from),
        not exists?(name),
        create(table, name, from) == :created,
        do: name
  end

  @doc "`game_events_p2026_10` for October 2026."
  @spec partition_name(atom(), Date.t()) :: String.t()
  def partition_name(table, %Date{year: y, month: m}),
    do: "#{table}_p#{y}_#{String.pad_leading(Integer.to_string(m), 2, "0")}"

  @doc "The partitions of a table (names, sorted), excluding the default."
  @spec list(atom()) :: [String.t()]
  def list(table) do
    %{rows: rows} =
      Repo.query!(
        """
        SELECT c.relname FROM pg_inherits i
        JOIN pg_class c ON c.oid = i.inhrelid
        JOIN pg_class p ON p.oid = i.inhparent
        WHERE p.relname = $1 ORDER BY c.relname
        """,
        [Atom.to_string(table)]
      )

    for [name] <- rows, name != "#{table}_default", do: name
  end

  defp exists?(name) do
    %{rows: [[n]]} = Repo.query!("SELECT count(*) FROM pg_class WHERE relname = $1", [name])
    n > 0
  end

  defp create(table, name, from) do
    to = Date.shift(from, month: 1)
    col = Keyword.fetch!(@tables, table)
    range = "FROM ('#{from} 00:00:00+00') TO ('#{to} 00:00:00+00')"

    result =
      Repo.transaction(fn ->
        %{rows: [[stray]]} =
          Repo.query!(
            "SELECT count(*) FROM #{table}_default WHERE #{col} >= $1 AND #{col} < $2",
            [DateTime.new!(from, ~T[00:00:00]), DateTime.new!(to, ~T[00:00:00])]
          )

        if stray == 0 do
          Repo.query!("CREATE TABLE IF NOT EXISTS #{name} PARTITION OF #{table} FOR VALUES #{range}")
        else
          # Move the default partition's rows of this month into the new partition first.
          Repo.query!("CREATE TABLE #{name} (LIKE #{table} INCLUDING DEFAULTS INCLUDING CONSTRAINTS)")

          Repo.query!(
            "WITH moved AS (DELETE FROM #{table}_default WHERE #{col} >= $1 AND #{col} < $2 RETURNING *) " <>
              "INSERT INTO #{name} SELECT * FROM moved",
            [DateTime.new!(from, ~T[00:00:00]), DateTime.new!(to, ~T[00:00:00])]
          )

          Repo.query!("ALTER TABLE #{table} ATTACH PARTITION #{name} FOR VALUES #{range}")
          Logger.warning("[Events] moved #{stray} rows from #{table}_default into #{name}")
        end
      end)

    case result do
      {:ok, _} ->
        Logger.info("[Events] created partition #{name}")
        :created

      {:error, reason} ->
        Logger.error("[Events] could not create partition #{name}: #{inspect(reason)}")
        :error
    end
  end
end
