defmodule BezgelorWorld.Stuck.Cooldowns do
  @moduledoc """
  When each character may use `/c stuck` again (docs/design/player-commands.md).

  A cooldown must outlive a zone change (the move itself can change the zone instance) and a
  relog should not reset it, so it is not kept in a zone process. It is one ETS row per
  character, `{character_id, ready_at_ms}` in wall-clock milliseconds, written only when a
  move happens (`start/1`) and swept every ten minutes of rows that have ended. Nothing is
  persisted: a server restart clears the cooldowns, which costs nothing worth a column.
  """
  use GenServer

  @table :bezgelor_stuck_cooldowns
  @sweep_ms 600_000

  def start_link(opts \\ []), do: GenServer.start_link(__MODULE__, opts, name: __MODULE__)

  @doc "Start the cooldown of `character_id` now (`ms` long, default `BezgelorWorld.Stuck.cooldown_ms/0`)."
  @spec start(integer() | nil, pos_integer()) :: :ok
  def start(character_id, ms \\ BezgelorWorld.Stuck.cooldown_ms())

  def start(character_id, ms) when is_integer(character_id) do
    :ets.insert(@table, {character_id, now_ms() + ms})
    :ok
  rescue
    ArgumentError -> :ok
  end

  def start(_character_id, _ms), do: :ok

  @doc "Milliseconds left (0 when over or never started)."
  @spec left_ms(integer() | nil) :: non_neg_integer()
  def left_ms(character_id) when is_integer(character_id) do
    case :ets.lookup(@table, character_id) do
      [{_, ready_at}] -> max(ready_at - now_ms(), 0)
      [] -> 0
    end
  rescue
    ArgumentError -> 0
  end

  def left_ms(_), do: 0

  @doc "Forget a character's cooldown (tests, and staff who reset it)."
  @spec clear(integer()) :: :ok
  def clear(character_id) do
    :ets.delete(@table, character_id)
    :ok
  rescue
    ArgumentError -> :ok
  end

  defp now_ms, do: System.system_time(:millisecond)

  @impl true
  def init(_opts) do
    :ets.new(@table, [:named_table, :public, :set, read_concurrency: true])
    Process.send_after(self(), :sweep, @sweep_ms)
    {:ok, %{}}
  end

  @impl true
  def handle_info(:sweep, state) do
    now = now_ms()
    :ets.select_delete(@table, [{{:_, :"$1"}, [{:<, :"$1", now}], [true]}])
    Process.send_after(self(), :sweep, @sweep_ms)
    {:noreply, state}
  end

  def handle_info(_msg, state), do: {:noreply, state}
end
