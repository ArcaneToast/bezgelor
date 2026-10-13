defmodule BezgelorWorld.BugReport.Activity do
  @moduledoc """
  The little the bug report needs to remember about what a player just did: their last casts
  and their current target (docs/design/bug-reports.md).

  The cast handler and the target handler each make one call (`cast/3`, `target/2`); a call is
  one ETS insert and nothing else, written only by the connection process of that character.
  The table holds ten casts per character and is swept every ten minutes of entries nobody has
  touched for an hour, so it cannot grow without bound. Nothing is persisted: a report carries
  what was recorded here at the time it was filed.
  """
  use GenServer

  @table :bezgelor_bug_activity
  @keep 10
  @sweep_ms 600_000
  @idle_ms 3_600_000

  # -- writes (connection processes) --------------------------------------------------------

  @doc "Remember a cast by `character_id` (Spell4Base id, target GUID or 0)."
  @spec cast(integer() | nil, integer(), integer() | nil) :: :ok
  def cast(character_id, spell4_base_id, target_guid) when is_integer(character_id) do
    update(character_id, fn entry ->
      cast = %{at: now_ms(), ability_id: spell4_base_id, target_guid: target_guid}
      %{entry | casts: Enum.take([cast | entry.casts], @keep)}
    end)
  end

  def cast(_character_id, _spell4_base_id, _target_guid), do: :ok

  @doc "Remember the player's current target GUID (0 clears it)."
  @spec target(integer() | nil, integer()) :: :ok
  def target(character_id, guid) when is_integer(character_id) do
    update(character_id, fn entry -> %{entry | target_guid: if(guid == 0, do: nil, else: guid)} end)
  end

  def target(_character_id, _guid), do: :ok

  defp update(character_id, fun) do
    entry =
      case :ets.lookup(@table, character_id) do
        [{_, entry}] -> entry
        [] -> %{casts: [], target_guid: nil, at: 0}
      end

    :ets.insert(@table, {character_id, Map.put(fun.(entry), :at, now_ms())})
    :ok
  rescue
    # The table is gone only while the app is starting or stopping.
    ArgumentError -> :ok
  end

  # -- reads ------------------------------------------------------------------------------

  @doc "`%{casts: [newest first], target_guid: guid | nil}` for a character."
  @spec get(integer() | nil) :: %{casts: list(), target_guid: integer() | nil}
  def get(character_id) when is_integer(character_id) do
    case :ets.lookup(@table, character_id) do
      [{_, entry}] -> Map.take(entry, [:casts, :target_guid])
      [] -> %{casts: [], target_guid: nil}
    end
  rescue
    ArgumentError -> %{casts: [], target_guid: nil}
  end

  def get(_), do: %{casts: [], target_guid: nil}

  @doc "Forget a character (logout)."
  @spec forget(integer()) :: :ok
  def forget(character_id) do
    :ets.delete(@table, character_id)
    :ok
  rescue
    ArgumentError -> :ok
  end

  @doc "Drop entries untouched for an hour; returns how many."
  @spec sweep() :: non_neg_integer()
  def sweep do
    cutoff = now_ms() - @idle_ms
    :ets.select_delete(@table, [{{:_, %{at: :"$1"}}, [{:<, :"$1", cutoff}], [true]}])
  end

  defp now_ms, do: System.system_time(:millisecond)

  # -- table owner ------------------------------------------------------------------------

  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, opts, name: __MODULE__)

  @impl true
  def init(_opts) do
    :ets.new(@table, [:named_table, :public, :set, write_concurrency: true, read_concurrency: true])
    Process.send_after(self(), :sweep, @sweep_ms)
    {:ok, %{}}
  end

  @impl true
  def handle_info(:sweep, state) do
    sweep()
    Process.send_after(self(), :sweep, @sweep_ms)
    {:noreply, state}
  end

  def handle_info(_msg, state), do: {:noreply, state}
end
