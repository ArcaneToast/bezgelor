defmodule BezgelorData.Paths do
  @moduledoc """
  Static path data (client tables PathLevel, PathEpisode, PathMission,
  PathReward and the mission target tables), as the server uses it.

  Paths: 0 Soldier, 1 Settler, 2 Scientist, 3 Explorer.
  PathMission.pathMissionFactionEnum: 0 both factions, 1 Exile, 2 Dominion.
  PathReward.pathRewardTypeEnum: 0 level reward (objectId = PathLevel id),
  2 episode reward (objectId = PathEpisode id); 1 is unknown (mixed objects).
  """

  alias BezgelorData.Store

  @max_level 30

  # Faction2 ids of the player factions
  @faction_exile 167
  @faction_dominion 166

  @reward_level 0
  @reward_episode 2

  @doc "Highest path level (NexusForever MaxPathLevel)."
  def max_level, do: @max_level

  @doc "PathLevel rows of a path, by level."
  @spec levels(0..3) :: [map()]
  def levels(path) do
    cached({:levels, path}, fn ->
      :path_levels
      |> Store.list()
      |> Enum.filter(&(&1.pathTypeEnum == path))
      |> Enum.sort_by(& &1.pathLevel)
    end)
  end

  @doc "The path level reached with `total_xp` (1 without data)."
  @spec level_for_xp(0..3, non_neg_integer()) :: pos_integer()
  def level_for_xp(path, total_xp) do
    path
    |> levels()
    |> Enum.filter(&(&1.pathXP <= total_xp))
    |> List.last()
    |> case do
      nil -> 1
      row -> row.pathLevel
    end
  end

  @doc "Total XP needed for `level` (nil past the last level)."
  @spec xp_for_level(0..3, pos_integer()) :: non_neg_integer() | nil
  def xp_for_level(path, level) do
    case Enum.find(levels(path), &(&1.pathLevel == level)) do
      nil -> nil
      row -> row.pathXP
    end
  end

  @doc """
  PathReward rows for reaching `level` on `path` (type 0 whose objectId is the
  PathLevel row's id), with flags 0 as NexusForever grants them.
  """
  @spec level_rewards(0..3, pos_integer()) :: [map()]
  def level_rewards(path, level) do
    case Enum.find(levels(path), &(&1.pathLevel == level)) do
      nil -> []
      row -> rewards(@reward_level, row.id)
    end
  end

  @doc "PathReward rows for completing an episode (type 2, objectId = episode id)."
  @spec episode_rewards(non_neg_integer()) :: [map()]
  def episode_rewards(episode_id), do: rewards(@reward_episode, episode_id)

  defp rewards(type, object_id) do
    cached({:rewards, type, object_id}, fn ->
      :path_rewards
      |> Store.list()
      |> Enum.filter(
        &(&1.pathRewardTypeEnum == type and &1.objectId == object_id and &1.pathRewardFlags == 0)
      )
      |> Enum.sort_by(& &1.id)
    end)
  end

  @doc """
  The Spell4 ids a path grants up to `level` (its path abilities: level reward
  spells without a prerequisite).
  """
  @spec ability_spells(0..3, pos_integer()) :: [non_neg_integer()]
  def ability_spells(path, level) do
    for l <- 1..max(level, 1),
        reward <- level_rewards(path, l),
        reward.spell4Id > 0,
        reward.prerequisiteId == 0,
        do: reward.spell4Id
  end

  @doc "A PathMission row."
  @spec mission(non_neg_integer()) :: map() | nil
  def mission(id) do
    case Store.get(:path_missions, id) do
      {:ok, row} -> row
      :error -> nil
    end
  end

  @doc "A PathEpisode row."
  @spec episode(non_neg_integer()) :: map() | nil
  def episode(id) do
    case Store.get(:path_episodes, id) do
      {:ok, row} -> row
      :error -> nil
    end
  end

  @doc """
  The episode of `path` for a WorldZone: the zone's own, else its parent's
  (subzones such as Northern Wilds' 647 belong to the top zone's episode).
  """
  @spec episode_for_zone(0..3, non_neg_integer() | nil) :: map() | nil
  def episode_for_zone(_path, zone_id) when zone_id in [nil, 0], do: nil

  def episode_for_zone(path, zone_id) do
    by_zone = cached({:episodes_by_zone, path}, fn ->
      :path_episodes
      |> Store.list()
      |> Enum.filter(&(&1.pathTypeEnum == path))
      |> Enum.sort_by(& &1.id)
      |> Enum.reduce(%{}, fn ep, acc -> Map.put_new(acc, ep.worldZoneId, ep) end)
    end)

    find_up(by_zone, zone_id, 0)
  end

  defp find_up(_by_zone, _zone_id, depth) when depth > 16, do: nil

  defp find_up(by_zone, zone_id, depth) do
    case Map.get(by_zone, zone_id) do
      nil ->
        case Store.get(:zones, zone_id) do
          {:ok, %{parent_zone_id: parent}} when is_integer(parent) and parent > 0 ->
            find_up(by_zone, parent, depth + 1)

          _ ->
            nil
        end

      episode ->
        episode
    end
  end

  @doc "The missions of an episode a player of `faction_id` (Faction2 id) can do, by id."
  @spec episode_missions(non_neg_integer(), non_neg_integer() | nil) :: [map()]
  def episode_missions(episode_id, faction_id) do
    allowed = [0 | List.wrap(faction_enum(faction_id))]

    episode_id
    |> Store.get_path_missions_for_episode()
    |> Enum.filter(&(&1.pathMissionFactionEnum in allowed))
    |> Enum.sort_by(& &1.id)
  end

  @doc "PathMission faction enum for a Faction2 id (nil: unknown, only both-faction missions)."
  def faction_enum(@faction_exile), do: 1
  def faction_enum(@faction_dominion), do: 2
  def faction_enum(_), do: nil

  @doc """
  The target row of a kill/activate mission (by PathMission type), or nil:
  4 Assassinate -> PathSoldierAssassinate, 7 SWAT -> PathSoldierSWAT,
  5 Demolition / 6 Rescue -> PathSoldierActivate, 17 ActivateChecklist ->
  PathExplorerActivate (client PathMission GetNumNeeded `0x14056d330`).
  """
  @spec target(map()) :: map() | nil
  def target(%{pathMissionTypeEnum: type, objectId: object_id}) do
    table =
      case type do
        4 -> :path_soldier_assassinates
        7 -> :path_soldier_swats
        t when t in [5, 6] -> :path_soldier_activates
        17 -> :path_explorer_activates
        _ -> nil
      end

    with table when not is_nil(table) <- table,
         {:ok, row} <- Store.get(table, object_id) do
      row
    else
      _ -> nil
    end
  end

  def target(_), do: nil

  @doc "Creature2 ids of a TargetGroup (type 1: creature ids in data0..data6), in order."
  @spec target_group_creatures(non_neg_integer()) :: [non_neg_integer()]
  def target_group_creatures(0), do: []

  def target_group_creatures(id) do
    case Store.get(:target_groups, id) do
      {:ok, %{type: 1} = group} -> for i <- 0..6, c = Map.get(group, :"data#{i}", 0), c > 0, do: c
      _ -> []
    end
  end

  @doc "Drop the caches (after reloading static data)."
  def reset do
    for {{__MODULE__, _} = key, _} <- :persistent_term.get(), do: :persistent_term.erase(key)
    :ok
  end

  defp cached(key, build) do
    case :persistent_term.get({__MODULE__, key}, :none) do
      :none ->
        value = build.()
        # Static data not loaded yet: don't cache an empty answer.
        if value not in [[], %{}], do: :persistent_term.put({__MODULE__, key}, value)
        value

      value ->
        value
    end
  end
end
