defmodule BezgelorWorld.Quest.Relations do
  @moduledoc """
  Reverse lookups over the client tables, built once and cached in
  `:persistent_term`:

    * quest givers and receivers, from Creature2 questIdGiven00-24 and
      questIdReceive00-24 (NexusForever `GlobalQuestManager.InitialiseQuestRelations`);
    * the target groups a creature belongs to, from TargetGroup entries of type
      CreatureIdGroup (1) (NexusForever `AssetManager.CacheCreatureTargetGroups`).
  """

  alias BezgelorData.Store

  @creature_id_group 1

  @doc "Creature ids that give `quest_id`."
  @spec givers(non_neg_integer()) :: [non_neg_integer()]
  def givers(quest_id), do: Map.get(quest_relations().givers, quest_id, [])

  @doc "Creature ids that receive (turn in) `quest_id`."
  @spec receivers(non_neg_integer()) :: [non_neg_integer()]
  def receivers(quest_id), do: Map.get(quest_relations().receivers, quest_id, [])

  @doc "TargetGroup ids (type CreatureIdGroup) that contain `creature_id`."
  @spec target_groups(non_neg_integer()) :: [non_neg_integer()]
  def target_groups(creature_id), do: Map.get(creature_target_groups(), creature_id, [])

  @doc "Build the caches (if static data is loaded)."
  def warm do
    quest_relations()
    creature_target_groups()
    :ok
  end

  @doc "Drop the caches (after reloading static data)."
  def reset do
    :persistent_term.erase({__MODULE__, :quests})
    :persistent_term.erase({__MODULE__, :target_groups})
    :ok
  end

  @giver_keys for i <- 0..24,
                  do: :"questIdGiven#{String.pad_leading(Integer.to_string(i), 2, "0")}"
  @receiver_keys for i <- 0..24,
                     do: :"questIdReceive#{String.pad_leading(Integer.to_string(i), 2, "0")}"

  defp quest_relations do
    cached(:quests, fn ->
      {givers, receivers} =
        Enum.reduce(Store.list(:creatures_full), {%{}, %{}}, fn creature, {g, r} ->
          {add_quests(g, creature, @giver_keys), add_quests(r, creature, @receiver_keys)}
        end)

      %{givers: sort_values(givers), receivers: sort_values(receivers)}
    end)
  end

  # Full Creature2 records keep the client's `ID` key.
  defp add_quests(acc, creature, keys) do
    creature_id = Map.get(creature, :ID) || Map.get(creature, :id)

    Enum.reduce(keys, acc, fn key, acc ->
      case Map.get(creature, key, 0) do
        0 -> acc
        nil -> acc
        quest_id -> Map.update(acc, quest_id, [creature_id], &[creature_id | &1])
      end
    end)
  end

  defp creature_target_groups do
    cached(:target_groups, fn ->
      :target_groups
      |> Store.list()
      |> Enum.filter(&(Map.get(&1, :type) == @creature_id_group))
      |> Enum.reduce(%{}, fn group, acc ->
        Enum.reduce(0..6, acc, fn i, acc ->
          case Map.get(group, :"data#{i}", 0) do
            0 -> acc
            creature_id -> Map.update(acc, creature_id, [group.id], &[group.id | &1])
          end
        end)
      end)
      |> sort_values()
    end)
  end

  defp sort_values(map), do: Map.new(map, fn {k, v} -> {k, v |> Enum.uniq() |> Enum.sort()} end)

  defp cached(key, build) do
    case :persistent_term.get({__MODULE__, key}, nil) do
      nil ->
        value = build.()
        # Static data not loaded yet (e.g. a test without the Store): don't cache.
        if value != %{} and value != %{givers: %{}, receivers: %{}},
          do: :persistent_term.put({__MODULE__, key}, value)

        value

      value ->
        value
    end
  end
end
