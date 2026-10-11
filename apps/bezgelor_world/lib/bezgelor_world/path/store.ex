defmodule BezgelorWorld.Path.Store do
  @moduledoc """
  Persistence for a player's paths and path missions, used by the zone
  instance that owns the player (`BezgelorWorld.Zone.PlayerPaths`). Writes are
  made as changes happen, like `BezgelorWorld.Quest.Store`.

  The implementation is `Application.get_env(:bezgelor_world, :path_store)`,
  default `BezgelorWorld.Path.DbStore`. Tests use `BezgelorWorld.Path.MemoryStore`.
  """

  @type entry :: BezgelorDb.Paths.entry()
  @type mission :: BezgelorDb.Paths.mission()

  @doc "Path entries (`%{path => entry}`), missions (`%{id => mission}`) and the last path change."
  @callback load(character_id :: integer(), active_path :: 0..3) :: %{
              entries: %{(0..3) => entry()},
              missions: %{non_neg_integer() => mission()},
              activated_at: DateTime.t() | nil
            }
  @callback save_entry(character_id :: integer(), entry()) :: :ok
  @callback save_mission(character_id :: integer(), mission()) :: :ok
  @callback set_active_path(character_id :: integer(), path :: 0..3, at :: DateTime.t()) :: :ok

  @doc "The configured implementation."
  @spec impl() :: module()
  def impl, do: Application.get_env(:bezgelor_world, :path_store, BezgelorWorld.Path.DbStore)
end

defmodule BezgelorWorld.Path.DbStore do
  @moduledoc "`BezgelorWorld.Path.Store` on the database (`BezgelorDb.Paths`)."
  @behaviour BezgelorWorld.Path.Store

  require Logger

  alias BezgelorDb.Paths

  @impl true
  def load(character_id, active_path) do
    %{
      entries: Paths.entries(character_id, active_path),
      missions: Paths.missions(character_id),
      activated_at: Paths.path_activated_at(character_id)
    }
  end

  @impl true
  def save_entry(character_id, entry), do: logged(Paths.save_entry(character_id, entry), :entry)

  @impl true
  def save_mission(character_id, mission),
    do: logged(Paths.save_mission(character_id, mission), :mission)

  @impl true
  def set_active_path(character_id, path, at),
    do: logged(Paths.set_active_path(character_id, path, at), :active_path)

  defp logged(:ok, _what), do: :ok

  defp logged({:error, reason}, what) do
    Logger.warning("[Path] saving #{what} failed: #{inspect(reason)}")
    :ok
  end
end

defmodule BezgelorWorld.Path.MemoryStore do
  @moduledoc """
  In-memory `BezgelorWorld.Path.Store` (an ETS table), for tests and running
  without a database. `dump/1` returns what was stored for a character.
  """
  @behaviour BezgelorWorld.Path.Store

  @table __MODULE__

  @impl true
  def load(character_id, active_path) do
    data = dump(character_id)

    entries =
      Map.new(0..3, fn path ->
        entry =
          Map.get(data.entries, path, %{
            path: path,
            unlocked: false,
            total_xp: 0,
            level_rewarded: 0
          })

        {path, if(path == active_path, do: %{entry | unlocked: true}, else: entry)}
      end)

    %{entries: entries, missions: data.missions, activated_at: data.activated_at}
  end

  @impl true
  def save_entry(character_id, entry),
    do: update(character_id, &put_in(&1, [:entries, entry.path], entry))

  @impl true
  def save_mission(character_id, mission),
    do: update(character_id, &put_in(&1, [:missions, mission.mission_id], mission))

  @impl true
  def set_active_path(character_id, path, at),
    do: update(character_id, &Map.merge(&1, %{active_path: path, activated_at: at}))

  @doc "Everything stored for a character."
  def dump(character_id) do
    ensure_table()

    case :ets.lookup(@table, character_id) do
      [{_, data}] -> data
      [] -> %{entries: %{}, missions: %{}, activated_at: nil, active_path: nil}
    end
  end

  @doc "Forget a character."
  def reset(character_id) do
    ensure_table()
    :ets.delete(@table, character_id)
    :ok
  end

  defp update(character_id, fun) do
    :ets.insert(@table, {character_id, fun.(dump(character_id))})
    :ok
  end

  defp ensure_table do
    if :ets.whereis(@table) == :undefined do
      # Owned by a process of its own so it outlives the caller.
      caller = self()

      spawn(fn ->
        try do
          :ets.new(@table, [:named_table, :public, :set])
        rescue
          ArgumentError -> :already_created
        end

        send(caller, {@table, :ready})
        Process.sleep(:infinity)
      end)

      receive do
        {@table, :ready} -> :ok
      after
        1_000 -> :ok
      end
    end

    :ok
  end
end
