defmodule BezgelorWorld.Quest.ChecklistIndex do
  @moduledoc """
  The QuestChecklistIdx of a world's spawns, where the spawn data has none to give.

  A checklist objective's progress is a bitmask with one bit per unit, the unit's
  QuestChecklistIdx (ServerEntityCreate); the client shows the unit as done when its bit
  is set (`BezgelorWorld.Quest.Info.checklist?/1`). Captured spawns carry their index:
  the 15 Eldan Data Cubes of one objective are 0 to 14, the 24 units of another 0 to 23.
  Some imported zones have no index column at all, so every spawn reads 0: the twelve
  Signal Flares (26016) of "Lighting the Way" (6780, objective 10601, count 5) in Levian
  Bay all share bit 0, and lighting one shows all twelve lit, done and unusable.

  `assign/1` gives such spawns distinct indices: for each checklist objective whose target
  units in the world number two or more and all read 0, the spawns get 0, 1, 2, ... in
  spawn id order (a spawn already numbered for another objective keeps its index; an
  objective with more than 32 units gives the rest 255, "none"). Which unit had which bit
  in retail is not known; any distinct numbering behaves the same (one bit per unit, the
  count is the number of bits). A derived value (docs/design/designed-values.md, Quests).
  """

  import Bitwise

  alias BezgelorData.Store
  alias BezgelorWorld.Quest.{Info, Relations}

  # QuestObjectiveType: Unknown10, ActivateTargetGroupChecklist, TalkToTargetGroup.
  # (13, SpellSuccess2, names a spell, not units.)
  @unknown10 10
  @group_checklists [14, 18]
  @none 255

  @doc "The spawn definitions with distinct checklist indices where the data has none (see the moduledoc)."
  @spec assign([map()]) :: [map()]
  def assign(defs) when is_list(defs) do
    index = objective_keys()

    if map_size(index) == 0 do
      defs
    else
      indexed = Enum.with_index(defs)

      # objective id -> the positions (in `defs`) of the spawns it targets
      targets =
        Enum.reduce(indexed, %{}, fn {d, pos}, acc ->
          d
          |> creature_keys()
          |> Enum.flat_map(&Map.get(index, &1, []))
          |> Enum.uniq()
          |> Enum.reduce(acc, fn objective_id, acc ->
            Map.update(acc, objective_id, [pos], &[pos | &1])
          end)
        end)

      by_pos = Map.new(indexed, fn {d, pos} -> {pos, d} end)

      assigned =
        targets
        |> Enum.sort_by(fn {objective_id, _} -> objective_id end)
        |> Enum.reduce(%{}, fn {_objective_id, positions}, assigned ->
          positions = Enum.sort_by(positions, &sort_key(by_pos[&1], &1))

          uncaptured? =
            Enum.all?(positions, &(Map.get(by_pos[&1], :quest_checklist_idx, 0) in [0, nil]))

          if length(positions) >= 2 and uncaptured?,
            do: number(positions, assigned),
            else: assigned
        end)

      if assigned == %{},
        do: defs,
        else: Enum.map(indexed, fn {d, pos} -> maybe_put(d, Map.get(assigned, pos)) end)
    end
  end

  defp maybe_put(d, nil), do: d
  defp maybe_put(d, idx), do: Map.put(d, :quest_checklist_idx, idx)

  # The spawns of one objective: those numbered for an earlier objective keep their bit,
  # the rest take the lowest free ones.
  defp number(positions, assigned) do
    taken =
      positions
      |> Enum.map(&Map.get(assigned, &1))
      |> Enum.filter(&(is_integer(&1) and &1 < 32))
      |> Enum.reduce(0, &(&2 ||| 1 <<< &1))

    {assigned, _} =
      Enum.reduce(positions, {assigned, taken}, fn pos, {assigned, taken} ->
        if Map.has_key?(assigned, pos) do
          {assigned, taken}
        else
          bit = free_bit(taken, 0)
          idx = if bit < 32, do: bit, else: @none
          taken = if bit < 32, do: taken ||| 1 <<< bit, else: taken
          {Map.put(assigned, pos, idx), taken}
        end
      end)

    assigned
  end

  defp free_bit(_taken, 32), do: 32

  defp free_bit(taken, bit),
    do: if((taken &&& 1 <<< bit) == 0, do: bit, else: free_bit(taken, bit + 1))

  defp sort_key(d, pos), do: {Map.get(d, :id) || 0, pos}

  defp creature_keys(%{creature_id: creature_id})
       when is_integer(creature_id) and creature_id > 0,
       do: [
         {:creature, creature_id} | Enum.map(Relations.target_groups(creature_id), &{:group, &1})
       ]

  defp creature_keys(_), do: []

  @doc false
  # {:creature, id} | {:group, id} -> the checklist objectives that name it, built once.
  def objective_keys do
    case :persistent_term.get({__MODULE__, :keys}, nil) do
      nil ->
        keys = build_keys()
        if map_size(keys) > 0, do: :persistent_term.put({__MODULE__, :keys}, keys)
        keys

      keys ->
        keys
    end
  end

  @doc "Drop the cached objective index (after reloading static data)."
  def reset, do: :persistent_term.erase({__MODULE__, :keys})

  defp build_keys do
    :quest_objectives
    |> Store.list()
    |> Enum.filter(&(Map.get(&1, :type) in Info.checklist_types()))
    |> Enum.reduce(%{}, fn o, acc ->
      o
      |> keys_of()
      |> Enum.reduce(acc, fn key, acc -> Map.update(acc, key, [o.id], &[o.id | &1]) end)
    end)
  rescue
    _ -> %{}
  end

  # What a checklist objective's units are (ObjectiveRules.matches?/3 for these types).
  defp keys_of(%{type: type, data: data}) when type in @group_checklists and data > 0,
    do: [{:group, data}]

  defp keys_of(%{type: @unknown10} = o) do
    data = Map.get(o, :data, 0)
    tg = Map.get(o, :targetGroupIdRewardPane, 0)

    cond do
      data > 0 -> [{:creature, data}, {:group, data}]
      tg > 0 -> [{:group, tg}]
      true -> []
    end
  end

  defp keys_of(_), do: []
end
