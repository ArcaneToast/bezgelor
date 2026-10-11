defmodule Bezgelor.Events.Retention do
  @moduledoc """
  The retention jobs (user decisions 3 and 4):

  - `purge_debug/1`: delete `game_events_debug` rows older than
    `debug_retention_days` (default 14);
  - `scrub_ips/1`: clear the raw `ip` of `game_events` rows older than
    `raw_ip_days` (default 30); the salted `ip_hash` stays forever;
  - `purge_debug_targets/0`: delete expired debug toggles.

  Tiers 1 and 2 are never deleted. Both jobs work in batches (`batch`,
  default 10 000 rows per statement) so a backlog never holds a long lock.
  `Bezgelor.Events.Maintenance` runs them every hour.
  """

  alias BezgelorDb.Repo

  @doc "Days of debug rows kept."
  @spec debug_days() :: pos_integer()
  def debug_days, do: Application.get_env(:bezgelor_events, :debug_retention_days, 14)

  @doc "Days a raw IP is kept."
  @spec raw_ip_days() :: pos_integer()
  def raw_ip_days, do: Application.get_env(:bezgelor_events, :raw_ip_days, 30)

  @doc "Delete debug rows older than `days`; returns the number deleted."
  @spec purge_debug(pos_integer(), pos_integer()) :: non_neg_integer()
  def purge_debug(days \\ debug_days(), batch \\ 10_000) do
    cutoff = cutoff(days)

    batched(fn ->
      Repo.query!(
        "DELETE FROM game_events_debug WHERE id IN (SELECT id FROM game_events_debug WHERE occurred_at < $1 LIMIT $2)",
        [cutoff, batch]
      )
    end)
  end

  @doc "Clear raw IPs older than `days`; returns the number of rows scrubbed."
  @spec scrub_ips(pos_integer(), pos_integer()) :: non_neg_integer()
  def scrub_ips(days \\ raw_ip_days(), batch \\ 10_000) do
    cutoff = cutoff(days)

    batched(fn ->
      Repo.query!(
        """
        UPDATE game_events SET ip = NULL
        WHERE (id, occurred_at) IN (
          SELECT id, occurred_at FROM game_events
          WHERE ip IS NOT NULL AND occurred_at < $1 LIMIT $2)
        """,
        [cutoff, batch]
      )
    end)
  end

  @doc "Delete expired debug toggles."
  @spec purge_debug_targets() :: non_neg_integer()
  def purge_debug_targets do
    %{num_rows: n} = Repo.query!("DELETE FROM event_debug_targets WHERE expires_at IS NOT NULL AND expires_at < now()")
    n
  end

  defp cutoff(days), do: DateTime.utc_now() |> DateTime.add(-days * 86_400, :second)

  defp batched(fun, total \\ 0) do
    case fun.() do
      %{num_rows: 0} -> total
      %{num_rows: n} -> batched(fun, total + n)
    end
  end
end
