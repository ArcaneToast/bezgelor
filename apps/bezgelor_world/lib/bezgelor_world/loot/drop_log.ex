defmodule BezgelorWorld.Loot.DropLog do
  @moduledoc """
  The most recent loot handed out, realm-wide, for the admin portal: who got
  what from which creature, and how (picked up, won a roll, assigned by the
  master looter, mailed because the bags were full).

  A public ETS `ordered_set` the zones write to directly (no message to this
  process, so a busy zone never waits); this process owns the table and trims
  it to `Config.drop_log_size` every few seconds. Not persisted: it is a
  window on live play, not an economy ledger.
  """
  use GenServer

  @table __MODULE__
  @trim_ms 5_000

  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, opts, name: __MODULE__)

  @doc """
  Record a hand-out: `%{character_id, character_name, item_id, count, quality,
  credits, creature_id, zone_id, how}`. A no-op when the log isn't running.
  """
  @spec record(map()) :: :ok
  def record(entry) do
    key = {System.os_time(:microsecond), System.unique_integer([:monotonic])}
    :ets.insert(@table, {key, Map.put(entry, :at, DateTime.utc_now())})
    :ok
  rescue
    ArgumentError -> :ok
  end

  @doc "The latest `limit` entries, newest first."
  @spec recent(pos_integer()) :: [map()]
  def recent(limit \\ 100) do
    case :ets.whereis(@table) do
      :undefined -> []
      _ -> take(:ets.last(@table), limit, [])
    end
  end

  defp take(:"$end_of_table", _n, acc), do: Enum.reverse(acc)
  defp take(_key, 0, acc), do: Enum.reverse(acc)

  defp take(key, n, acc) do
    acc =
      case :ets.lookup(@table, key) do
        [{_, entry}] -> [entry | acc]
        [] -> acc
      end

    take(:ets.prev(@table, key), n - 1, acc)
  end

  @doc "Empty the log (tests)."
  def clear, do: if(:ets.whereis(@table) != :undefined, do: :ets.delete_all_objects(@table))

  @impl true
  def init(_opts) do
    :ets.new(@table, [:named_table, :public, :ordered_set, write_concurrency: true])
    Process.send_after(self(), :trim, @trim_ms)
    {:ok, %{}}
  end

  @impl true
  def handle_info(:trim, state) do
    keep = BezgelorWorld.Loot.Config.defaults().drop_log_size
    excess = :ets.info(@table, :size) - keep
    if excess > 0, do: drop_oldest(:ets.first(@table), excess)
    Process.send_after(self(), :trim, @trim_ms)
    {:noreply, state}
  end

  defp drop_oldest(:"$end_of_table", _n), do: :ok
  defp drop_oldest(_key, 0), do: :ok

  defp drop_oldest(key, n) do
    next = :ets.next(@table, key)
    :ets.delete(@table, key)
    drop_oldest(next, n - 1)
  end
end
