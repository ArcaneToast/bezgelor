defmodule BezgelorWorld.Progress.Store do
  @moduledoc """
  Persistence for a character's achievements, titles and reputation, used by
  the player's `BezgelorWorld.Progress.Tracker`. Writes happen as changes
  happen (one statement per event), so a crash loses nothing but the event
  being handled, and a teleport or relog reads what was written.

  The implementation is `Application.get_env(:bezgelor_world, :progress_store)`,
  default `BezgelorWorld.Progress.DbStore`; tests without a database use
  `BezgelorWorld.Progress.MemoryStore`. Rows are the shapes
  `Progress.Achievements.rows/1`, `Progress.Titles.rows/1` and
  `BezgelorDb.Reputations` use.
  """

  @type loaded :: %{
          achievements: [map()],
          titles: [map()],
          active_title: non_neg_integer(),
          reputations: %{non_neg_integer() => float()}
        }

  @callback load(character_id :: integer()) :: loaded()
  @callback save_achievements(character_id :: integer(), rows :: [map()]) :: :ok
  @callback delete_achievement(character_id :: integer(), achievement_id :: integer()) :: :ok
  @callback save_titles(character_id :: integer(), rows :: [map()]) :: :ok
  @callback save_active_title(character_id :: integer(), title_id :: integer()) :: :ok
  @callback save_reputation(character_id :: integer(), faction_id :: integer(), amount :: float()) :: :ok
  @callback delete_reputation(character_id :: integer(), faction_id :: integer()) :: :ok
  @callback completed_by_others?(character_id :: integer(), achievement_id :: integer()) :: boolean()

  @doc "The configured implementation."
  @spec impl() :: module()
  def impl, do: Application.get_env(:bezgelor_world, :progress_store, BezgelorWorld.Progress.DbStore)
end

defmodule BezgelorWorld.Progress.DbStore do
  @moduledoc """
  `BezgelorWorld.Progress.Store` on the database (`BezgelorDb.Achievements`,
  `Titles`, `Reputations`). Database errors are logged, not raised: they must
  not take the tracker (or anything calling it) down.
  """
  @behaviour BezgelorWorld.Progress.Store

  alias BezgelorDb.{Achievements, Reputations, Titles}

  require Logger

  @impl true
  def load(character_id) do
    %{
      achievements:
        for a <- Achievements.list(character_id) do
          %{achievement_id: a.achievement_id, data0: a.data0, data1: a.data1, date_completed: a.date_completed}
        end,
      titles:
        for t <- Titles.list(character_id) do
          %{title_id: t.title_id, time_remaining: t.time_remaining, revoked: t.revoked}
        end,
      active_title: Titles.active(character_id),
      reputations: Reputations.amounts(character_id)
    }
  rescue
    error ->
      Logger.error("[Progress] Could not load character #{character_id}: #{Exception.message(error)}")
      %{achievements: [], titles: [], active_title: 0, reputations: %{}}
  end

  @impl true
  def save_achievements(character_id, rows),
    do: safely("save achievements", fn -> Achievements.save_all(character_id, rows) end)

  @impl true
  def delete_achievement(character_id, id),
    do: safely("delete achievement #{id}", fn -> Achievements.delete(character_id, id) end)

  @impl true
  def save_titles(character_id, rows),
    do: safely("save titles", fn -> Titles.save_all(character_id, rows) end)

  @impl true
  def save_active_title(character_id, title_id),
    do: safely("save active title", fn -> Titles.set_active(character_id, title_id) end)

  @impl true
  def save_reputation(character_id, faction_id, amount),
    do: safely("save reputation", fn -> Reputations.save(character_id, faction_id, amount) end)

  @impl true
  def delete_reputation(character_id, faction_id),
    do: safely("delete reputation", fn -> Reputations.delete(character_id, faction_id) end)

  @impl true
  def completed_by_others?(character_id, achievement_id) do
    Achievements.completed_by_others?(character_id, achievement_id)
  rescue
    _ -> true
  end

  defp safely(what, fun) do
    fun.()
    :ok
  rescue
    error ->
      Logger.error("[Progress] Could not #{what}: #{Exception.message(error)}")
      :ok
  end
end

defmodule BezgelorWorld.Progress.MemoryStore do
  @moduledoc """
  In-memory `BezgelorWorld.Progress.Store` (an ETS table), for tests and
  running without a database.
  """
  @behaviour BezgelorWorld.Progress.Store

  @table __MODULE__

  defp empty, do: %{achievements: %{}, titles: %{}, active_title: 0, reputations: %{}}

  @doc "Forget a character."
  def reset(character_id) do
    ensure_table()
    :ets.delete(@table, character_id)
    :ok
  end

  @impl true
  def load(character_id) do
    data = data(character_id)

    %{
      achievements: data.achievements |> Enum.sort() |> Enum.map(&elem(&1, 1)),
      titles: data.titles |> Enum.sort() |> Enum.map(&elem(&1, 1)),
      active_title: data.active_title,
      reputations: data.reputations
    }
  end

  @impl true
  def save_achievements(character_id, rows) do
    update(character_id, fn d ->
      %{d | achievements: Enum.reduce(rows, d.achievements, &Map.put(&2, &1.achievement_id, &1))}
    end)
  end

  @impl true
  def delete_achievement(character_id, id),
    do: update(character_id, fn d -> %{d | achievements: Map.delete(d.achievements, id)} end)

  @impl true
  def save_titles(character_id, rows) do
    update(character_id, fn d ->
      %{d | titles: Enum.reduce(rows, d.titles, &Map.put(&2, &1.title_id, &1))}
    end)
  end

  @impl true
  def save_active_title(character_id, title_id),
    do: update(character_id, fn d -> %{d | active_title: title_id} end)

  @impl true
  def save_reputation(character_id, faction_id, amount),
    do: update(character_id, fn d -> %{d | reputations: Map.put(d.reputations, faction_id, amount * 1.0)} end)

  @impl true
  def delete_reputation(character_id, faction_id),
    do: update(character_id, fn d -> %{d | reputations: Map.delete(d.reputations, faction_id)} end)

  @impl true
  def completed_by_others?(character_id, achievement_id) do
    ensure_table()

    @table
    |> :ets.tab2list()
    |> Enum.any?(fn {id, d} ->
      id != character_id and match?(%{date_completed: %DateTime{}}, Map.get(d.achievements, achievement_id))
    end)
  end

  defp data(character_id) do
    ensure_table()

    case :ets.lookup(@table, character_id) do
      [{_, data}] -> data
      [] -> empty()
    end
  end

  defp update(character_id, fun) do
    :ets.insert(@table, {character_id, fun.(data(character_id))})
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
