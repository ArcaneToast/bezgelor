defmodule BezgelorWorld.Quest.Relations do
  @moduledoc """
  Reverse lookups over the client tables, built once and cached in
  `:persistent_term`:

    * quest givers and receivers, from Creature2 questIdGiven00-24 and
      questIdReceive00-24 (NexusForever `GlobalQuestManager.InitialiseQuestRelations`);
    * the target groups a creature belongs to, from TargetGroup entries of type
      CreatureIdGroup (1) (NexusForever `AssetManager.CacheCreatureTargetGroups`)
      and type 9 (creature lists too), and of types 10 (OtherTargetGroup) and
      11, groups of groups (e.g. 3980 = groups 3981, 9109, ...), which
      NexusForever doesn't expand.
  """

  alias BezgelorData.Store

  # TargetGroup types listing creatures: CreatureIdGroup (1) and type 9
  # (NexusForever "Unknown9"), whose members are Creature2 ids too (790 of its
  # 1,223 members are; the rest name deleted creatures). 51 objectives use a
  # type 9 group, e.g. "Rescue Trapped Aurin" (11515: 3665 = Frazzle 30923).
  @creature_id_groups [1, 9]
  # Types listing other groups: OtherTargetGroup (10) and 11.
  @group_id_groups [10, 11]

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

  @doc "Quest ids that `creature_id` gives."
  @spec given_by(non_neg_integer()) :: [non_neg_integer()]
  def given_by(creature_id) do
    case Store.get_creature_full(creature_id) do
      {:ok, creature} ->
        for key <- @giver_keys, (id = Map.get(creature, key)) not in [nil, 0], do: id

      _ ->
        []
    end
  end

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

  # A creature's groups: the CreatureIdGroup (1) entries listing it, and the
  # TargetGroupIdGroup (11) entries listing one of those (recursively). Kill
  # objectives such as KillTargetGroups name groups of groups.
  defp creature_target_groups do
    cached(:target_groups, fn ->
      groups = Store.list(:target_groups)
      by_id = Map.new(groups, &{&1.id, &1})

      Enum.reduce(groups, %{}, fn group, acc ->
        group.id
        |> creatures_of(by_id, MapSet.new())
        |> Enum.reduce(acc, fn creature_id, acc ->
          Map.update(acc, creature_id, [group.id], &[group.id | &1])
        end)
      end)
      |> sort_values()
    end)
  end

  defp creatures_of(id, by_id, seen) do
    case Map.get(by_id, id) do
      nil ->
        []

      group ->
        members = for i <- 0..6, m = Map.get(group, :"data#{i}", 0), m != 0, do: m

        case Map.get(group, :type) do
          type when type in @creature_id_groups ->
            members

          type when type in @group_id_groups ->
            if MapSet.member?(seen, id),
              do: [],
              else: Enum.flat_map(members, &creatures_of(&1, by_id, MapSet.put(seen, id)))

          _ ->
            []
        end
    end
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
