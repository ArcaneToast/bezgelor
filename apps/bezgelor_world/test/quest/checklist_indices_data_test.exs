defmodule BezgelorWorld.Quest.ChecklistIndicesDataTest do
  @moduledoc """
  The QuestChecklistIdx of every unit a checklist objective of the levels 1 to 15 counts, as the
  zone spawns them (bez-dkc2). A checklist objective's progress is a bitmask with one bit per
  unit (`BezgelorWorld.Quest.Info.checklist?/1`): two units of one objective with one index show
  done together after the first. For each such objective (QuestObjectiveType 10, 14, 18 of a
  quest of level 1 to 15) and each world or instance its units spawn in, no two units share an
  index below 32 unless the data says so: both captured, in an objective the capture numbers
  (some unit's index is not 0). The spawns are the world's (`Zone.Creatures.world_spawn_defs/1`:
  captured, object and designed spawns) and an instance's own (`Zone.InstanceHooks.spawn_defs/2`),
  numbered as the zone loads them (`BezgelorWorld.Quest.ChecklistIndex`).
  """
  use ExUnit.Case, async: true

  alias BezgelorData.Store
  alias BezgelorWorld.Quest.{ChecklistIndex, Info, Relations}
  alias BezgelorWorld.Zone.{Creatures, InstanceHooks}

  # QuestObjectiveTypes whose units ChecklistIndex numbers (13 names a spell, not units).
  @unit_checklists [10, 14, 18]

  defp objectives do
    for q <- Store.list(:quests),
        {:ok, info} <- [Info.get(q.id)],
        Info.field(info, :conLevel) in 1..15,
        o <- info.objectives,
        o.type in @unit_checklists,
        uniq: true,
        do: {q.id, o}
  end

  # Objective id -> the unit keys ({:creature, id} | {:group, id}) it counts.
  defp keys_by_objective do
    for {key, ids} <- ChecklistIndex.objective_keys(), id <- ids, reduce: %{} do
      acc -> Map.update(acc, id, [key], &[key | &1])
    end
  end

  defp spawn_sets do
    worlds =
      Enum.uniq(
        for(z <- Store.get_all_spawn_zones(), do: z.world_id) ++
          Map.keys(BezgelorWorld.DesignedSpawns.all())
      )

    open =
      for w <- worlds do
        case Creatures.world_spawn_defs(w) do
          {:ok, defs, _designed} ->
            {"world #{w}", defs}

          :error ->
            {"world #{w}", ChecklistIndex.assign(BezgelorWorld.DesignedSpawns.for_world(w))}
        end
      end

    instances =
      for doc <- BezgelorData.Instances.all(),
          not BezgelorData.Instances.world_spawns?(doc),
          BezgelorData.Instances.spawns(doc, :normal) != [],
          do:
            {"instance #{doc["slug"]}",
             ChecklistIndex.assign(InstanceHooks.spawn_defs(doc, :normal))}

    open ++ instances
  end

  defp unit_keys(%{creature_id: c}) when is_integer(c) and c > 0,
    do: [{:creature, c} | Enum.map(Relations.target_groups(c), &{:group, &1})]

  defp unit_keys(_), do: []

  test "no checklist objective of levels 1 to 15 has two units with one index, unless the capture gives it" do
    objectives = objectives()

    assert length(objectives) > 100,
           "only #{length(objectives)} checklist objectives: client data missing?"

    keys = keys_by_objective()
    sets = spawn_sets()

    shared =
      for {where, defs} <- sets, {quest_id, o} <- objectives, reduce: [] do
        acc ->
          wanted = Map.get(keys, o.id, [])
          units = Enum.filter(defs, fn d -> Enum.any?(unit_keys(d), &(&1 in wanted)) end)
          captured? = &(not Map.get(&1, :designed, false))

          captured_numbering? =
            Enum.any?(units, &(captured?.(&1) and (&1[:quest_checklist_idx] || 0) != 0))

          found =
            for {idx, sharing} <- Enum.group_by(units, &(&1[:quest_checklist_idx] || 0)),
                idx < 32,
                length(sharing) >= 2,
                not (captured_numbering? and Enum.all?(sharing, captured?)) do
              "quest #{quest_id} objective #{o.id} (type #{o.type}) in #{where}: index #{idx} on " <>
                Enum.map_join(
                  sharing,
                  ", ",
                  &"#{&1.creature_id}#{if &1[:designed], do: " (designed)", else: ""}"
                )
            end

          acc ++ found
      end

    assert shared == [], "units sharing a checklist index:\n" <> Enum.join(shared, "\n")
  end
end
