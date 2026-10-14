defmodule BezgelorWorld.Progress.ReputationCache do
  @moduledoc """
  Each online character's reputation amounts (`Faction2 id -> amount`), for the
  zone's faction checks (`BezgelorWorld.Faction.units_hostile?/2`): the client
  asks the player's reputation with a faction before the faction rows
  (`CFactionTable::GetFactionLevel`), so a spell's target check needs it too.

  The character's `Progress.Tracker` owns the amounts and writes them here when
  it starts and whenever they change, and removes them when it stops; a zone
  reads them with one ETS lookup (no message to the tracker in the cast path).
  """

  @table __MODULE__

  @doc "Create the table (once, at application start)."
  @spec init() :: :ok
  def init do
    if :ets.whereis(@table) == :undefined,
      do: :ets.new(@table, [:named_table, :public, :set, read_concurrency: true])

    :ok
  end

  @doc "Store a character's amounts."
  @spec put(integer(), map()) :: :ok
  def put(character_id, amounts) when is_integer(character_id) and is_map(amounts) do
    :ets.insert(@table, {character_id, amounts})
    :ok
  rescue
    ArgumentError -> :ok
  end

  def put(_character_id, _amounts), do: :ok

  @doc "Forget a character (its tracker stopped)."
  @spec delete(integer()) :: :ok
  def delete(character_id) do
    :ets.delete(@table, character_id)
    :ok
  rescue
    ArgumentError -> :ok
  end

  @doc "A character's amounts; `%{}` when it has none or isn't online."
  @spec get(integer() | nil) :: map()
  def get(character_id) when is_integer(character_id) do
    case :ets.lookup(@table, character_id) do
      [{_, amounts}] -> amounts
      [] -> %{}
    end
  rescue
    ArgumentError -> %{}
  end

  def get(_character_id), do: %{}
end
