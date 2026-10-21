defmodule BezgelorWorld.Quest.Chain do
  @moduledoc """
  The quests that must be done before a quest can be taken: its chain, for the tester command
  `/c quest prep` (`BezgelorWorld.QuestShortcuts`).

  A quest names earlier quests in two places, and both are followed, recursively:

    * the Quest2 `preq_quest0`..`preq_quest02` fields (`Info.prerequisite_quests`): all of them, or one of
      them when the quest's `preq_flags` has the "any" bit (`QuestLog.meets_prerequisites?/3` reads the same);
    * its Prerequisite.tbl entry (`prerequisiteId`): a condition that needs another quest done (QuestState
      6 "Equal Completed" or "NotEqual 0", QuestObjective 68 "Equal", the QuestObjective0-5 progress types
      22, 23, 33-36 asking for progress) and a nested entry (OtherPrerequisite 11); a condition that
      needs a quest *not* taken (QuestState "Equal 0", the Exile/Dominion pairs that shut each other
      out) is left alone, and so is everything that is not about a quest (level, race, items...).

  A third place is the units the quest itself needs: its givers (while it can be taken), its receivers
  (once it is achieved) and the creatures each objective names (while the objective is open). Where
  every unit of one of those has a quest-state visibility prerequisite
  (`BezgelorWorld.Zone.VisibilityGates`) that the chain so far does not meet at that moment, the
  quests one of those prerequisites asks for are followed like the entry's: the first unit whose
  prerequisite they then meet (Arwick Redleaf, the only giver of "Arwick's Revenge" 6310, is shown
  once "Everything You Ever Wanted to Know" 8784 is achieved or completed). Givers are left out for
  a quest a communicator call offers or a task the zone's list shows, and receivers for one the
  communicator takes in, as the quest needs none. The quests of the chain are marked done by
  `/c quest prep`, not played, so only the quest's own units are read, not theirs.

  Only that chain is returned: the quest itself, quests it excludes (`questIdExclusionPreq0-2`) and
  quests of the other faction are never in it. Where an entry offers alternatives (an "any" list, an
  OR entry) the first one that leads to a quest is used. The order is the order to do them in:
  earlier quests first. `required/2` stops after `@limit` quests and says so.
  """

  import Bitwise

  alias BezgelorData.{Paths, Store}
  alias BezgelorWorld.Quest.{Communicator, Info, QuestLog, Relations}
  alias BezgelorWorld.Spell.Prerequisite
  alias BezgelorWorld.Zone.VisibilityGates

  @limit 400
  # Quest2 type 11: a task, shown by the zone's own list.
  @task 11
  # QuestObjectiveType values whose `data` or TargetGroup names units (kill, talk, activate, collect
  # from, CSI; `BezgelorWorld.Quest.ObjectiveRules`).
  @unit_objective_types [2, 3, 5, 8, 9, 10, 12, 14, 15, 16, 18, 21, 23, 28, 32, 46]
  @exclusion_keys ~w(questIdExclusionPreq0 questIdExclusionPreq1 questIdExclusionPreq2)a

  @equal 1
  @not_equal 2
  @greater 3
  @greater_or_equal 4

  @type_quest_state 6
  @type_other_prerequisite 11
  @type_quest_objective 68
  @type_quest_objective_progress [22, 23, 33, 34, 35, 36]

  @accepted 1
  @achieved 2
  @completed 3

  @doc """
  The earlier quests of `quest_id`, in the order to do them: `{:ok, ids, truncated?}`, or `:error` for a
  quest the game does not know.
  """
  @spec required(non_neg_integer()) :: {:ok, [non_neg_integer()], boolean()} | :error
  def required(quest_id) do
    with {:ok, info} <- Info.get(quest_id) do
      banned = MapSet.new([quest_id | exclusions(info)])
      faction = Info.field(info, :questPlayerFactionEnum)

      acc = %{
        order: [],
        seen: MapSet.new([quest_id]),
        banned: banned,
        faction: faction,
        truncated?: false
      }

      acc = visit_requirements(info, acc)
      acc = visit_units(info, acc)
      {:ok, Enum.reverse(acc.order), acc.truncated?}
    end
  end

  @doc "The quests `info` needs done directly, from its quest fields and its Prerequisite entry."
  @spec direct(Info.t()) :: [non_neg_integer()]
  def direct(%Info{} = info) do
    from_fields(info) ++ from_entry(Info.field(info, :prerequisiteId), 0)
  end

  # -- walking ---------------------------------------------------------------------------

  defp visit_requirements(info, acc) do
    Enum.reduce(direct(info), acc, &visit/2)
  end

  defp visit(id, acc) do
    cond do
      acc.truncated? ->
        acc

      MapSet.member?(acc.seen, id) or MapSet.member?(acc.banned, id) ->
        acc

      true ->
        case Info.get(id) do
          {:ok, info} ->
            if other_faction?(info, acc.faction) do
              acc
            else
              acc = %{acc | seen: MapSet.put(acc.seen, id)}
              acc = visit_requirements(info, acc)

              if length(acc.order) >= @limit,
                do: %{acc | truncated?: true},
                else: %{acc | order: [id | acc.order]}
            end

          :error ->
            acc
        end
    end
  end

  # 0 Exile, 1 Dominion (Quest2 questPlayerFactionEnum); anything else is for both.
  defp other_faction?(info, faction) when faction in [0, 1] do
    case Info.field(info, :questPlayerFactionEnum) do
      other when other in [0, 1] -> other != faction
      _ -> false
    end
  end

  defp other_faction?(_info, _faction), do: false

  defp exclusions(info) do
    for key <- @exclusion_keys, id = Info.field(info, key), id != 0, do: id
  end

  # -- the quest fields --------------------------------------------------------------------

  defp from_fields(%Info{prerequisite_quests: []}), do: []

  defp from_fields(info) do
    if (Info.field(info, :preq_flags) &&& 1) != 0,
      do: usable(info.prerequisite_quests) |> Enum.take(1),
      else: info.prerequisite_quests
  end

  # The alternatives the game has data for.
  defp usable(ids), do: Enum.filter(ids, &match?({:ok, _}, Info.get(&1)))

  # -- the Prerequisite entry ----------------------------------------------------------------

  defp from_entry(id, depth) when id in [0, nil] or depth > 3, do: []

  defp from_entry(id, depth) do
    case Prerequisite.trace(id, %{}) do
      {:ok, flags, conditions} ->
        lists = for {condition, _verdict} <- conditions, do: from_condition(condition, depth)

        if (flags &&& 1) != 0,
          do: lists |> Enum.find([], &(&1 != [])),
          else: Enum.concat(lists)

      :error ->
        []
    end
  end

  defp from_condition({@type_quest_state, @equal, quest_id, @completed}, _depth), do: [quest_id]
  defp from_condition({@type_quest_state, @not_equal, quest_id, 0}, _depth), do: [quest_id]
  defp from_condition({@type_quest_objective, @equal, quest_id, _index}, _depth), do: [quest_id]

  defp from_condition({type, comparison, quest_id, value}, _depth)
       when type in @type_quest_objective_progress and
              comparison in [@equal, @greater, @greater_or_equal] and
              value > 0,
       do: [quest_id]

  defp from_condition({@type_other_prerequisite, @equal, id, _value}, depth),
    do: from_entry(id, depth + 1)

  defp from_condition(_condition, _depth), do: []

  # -- the units the quest needs ---------------------------------------------------------------

  defp visit_units(info, acc) do
    Enum.reduce(unit_roles(info), acc, fn {ids, moment}, acc ->
      gates = Enum.map(ids, &VisibilityGates.gate/1)

      cond do
        ids == [] or not Enum.all?(gates, &is_integer/1) ->
          acc

        Enum.any?(gates, &shown_at?(&1, moment, info, acc)) ->
          acc

        true ->
          # The first unit whose prerequisite the quests it asks for then meet.
          gates
          |> Enum.uniq()
          |> Enum.find_value(acc, fn gate ->
            case from_entry(gate, 0) do
              [] ->
                nil

              quests ->
                tried = Enum.reduce(quests, acc, &visit/2)
                if shown_at?(gate, moment, info, tried), do: tried
            end
          end)
      end
    end)
  end

  # [{creature ids, moment}]: the givers while the quest can be taken, the receivers once it is
  # achieved, each objective's creatures while it is open.
  defp unit_roles(info) do
    givers = if offered_without_giver?(info), do: [], else: Relations.givers(info.id)
    receivers = if Info.communicator_received?(info), do: [], else: Relations.receivers(info.id)

    objectives =
      for {o, i} <- Enum.with_index(info.objectives),
          do: {objective_creatures(o), {:objective, i}}

    [{givers, :giver}, {receivers, :receiver} | objectives]
  end

  defp shown_at?(gate, moment, info, acc) do
    done =
      for id <- acc.order, do: %{id: id, state: @completed, flags: 0, objectives: [], reset: nil}

    Enum.any?(moment_logs(moment, info, done), &VisibilityGates.shown?(gate, &1))
  end

  defp moment_logs(:giver, _info, done), do: [QuestLog.new(done)]

  defp moment_logs(:receiver, info, done),
    do: [QuestLog.new(done ++ [own(info, @achieved, goals(info))])]

  # The objectives before it done in their order, or every other one done (objectives that are not
  # sequential are done in any order).
  defp moment_logs({:objective, index}, info, done) do
    goals = goals(info)
    in_order = Enum.take(goals, index) ++ List.duplicate(0, length(goals) - index)

    [in_order, List.replace_at(goals, index, 0)]
    |> Enum.uniq()
    |> Enum.map(&QuestLog.new(done ++ [own(info, @accepted, &1)]))
  end

  defp goals(info), do: Enum.map(info.objectives, &Info.max_progress/1)

  defp own(info, state, progress),
    do: %{id: info.id, state: state, flags: 0, objectives: progress, reset: nil}

  defp offered_without_giver?(info) do
    Communicator.delivered?(info.id) or
      (Info.field(info, :type) == @task and Info.starter_items(info) == [])
  end

  # The creatures an objective of a unit type names: `data` (a creature, or a TargetGroup when it is
  # not one) and its TargetGroup's members.
  defp objective_creatures(%{type: type, data: data} = objective)
       when type in @unit_objective_types do
    named =
      cond do
        data in [0, nil] -> []
        match?({:ok, _}, Store.get_creature_full(data)) -> [data]
        true -> Paths.target_group_creatures(data)
      end

    Enum.uniq(named ++ Paths.target_group_creatures(Map.get(objective, :target_group, 0)))
  end

  defp objective_creatures(_objective), do: []
end
