defmodule BezgelorWorld.Zone.VisibilityGates do
  @moduledoc """
  Creature2 `prerequisiteIdVisibility`: a unit that only players in a quest state see.

  Quest NPCs come in copies, one for each step of a story, at the same place: Artemis Zin
  of the Levian Bay Exo-Lab is 26072 until "The Elder Cube" (8826), and 50949 ("Post
  Q8826") from then on, whose visibility prerequisite 19189 is 8826 achieved, completed, or
  its objective done. Report 52: the owner, with 8826 not yet taken, saw both (and three
  more copies, `tools/designed_spawns/generate.py`), so the client does not hide such a
  unit by itself; the server does not send it to a player who does not meet the gate.

  Only gates the server reads from the quest log alone are applied: every condition is
  QuestState (6), QuestObjective (68), IsObjectiveActive (43), the objective progress
  types (22, 23, 33-36), or another prerequisite (11) made of those
  (`BezgelorWorld.Spell.Prerequisite`). A gate with any other condition (a level, a
  faction, a public event) is not applied and the unit stays in view, as before. Derived
  (docs/design/designed-values.md, Quests: "Quest-state copies of an NPC").

  The zone indexes its creatures' gates when it loads (`index/1`, the creature ids that
  have one) and works out, for a player's quest log, which of its units that player does
  not see (`hidden/3`).
  """

  alias BezgelorData.Store
  alias BezgelorWorld.Spell.Prerequisite

  @quest_types [6, 68, 43, 22, 23, 33, 34, 35, 36]
  @nested 11
  @max_depth 4

  @doc "The gate of each creature id of `zone_creatures` that has one the server applies: `%{creature_id => prerequisite_id}`."
  @spec index(map()) :: %{non_neg_integer() => non_neg_integer()}
  def index(%{creatures: creatures}) do
    creatures
    |> Map.values()
    |> Enum.map(&creature_id/1)
    |> Enum.uniq()
    |> Enum.flat_map(fn id ->
      case gate(id) do
        nil -> []
        prerequisite -> [{id, prerequisite}]
      end
    end)
    |> Map.new()
  end

  def index(_zone_creatures), do: %{}

  @doc "The visibility prerequisite of Creature2 `creature_id` when the server applies it (see the moduledoc), else nil."
  @spec gate(non_neg_integer() | nil) :: non_neg_integer() | nil
  def gate(creature_id) when is_integer(creature_id) do
    with {:ok, row} <- Store.get_creature_full(creature_id),
         id when is_integer(id) and id > 0 <- Map.get(row, :prerequisiteIdVisibility),
         true <- quest_only?(id, @max_depth) do
      id
    else
      _ -> nil
    end
  rescue
    ArgumentError -> nil
  end

  def gate(_creature_id), do: nil

  @doc "Does a player with quest log `log` see units of a creature whose gate is `prerequisite`?"
  @spec shown?(non_neg_integer(), struct()) :: boolean()
  def shown?(prerequisite, log), do: Prerequisite.met?(prerequisite, %{quests: log})

  @doc """
  The units of `zone_creatures` a player with quest log `log` does not see: those of a
  creature in `gates` (`index/1`) whose gate the log does not meet.
  """
  @spec hidden(map(), map(), struct()) :: MapSet.t()
  def hidden(_zone_creatures, gates, _log) when map_size(gates) == 0, do: MapSet.new()

  def hidden(%{creatures: creatures}, gates, log) do
    shown = for {id, prerequisite} <- gates, into: %{}, do: {id, shown?(prerequisite, log)}

    for {unit_id, creature} <- creatures,
        Map.get(shown, creature_id(creature), true) == false,
        into: MapSet.new(),
        do: unit_id
  end

  defp quest_only?(_id, 0), do: false

  defp quest_only?(id, depth) do
    case Store.get_prerequisite(id) do
      {:ok, entry} ->
        conditions =
          for i <- 0..2,
              type = Map.get(entry, :"prerequisiteTypeId#{i}", 0),
              type != 0,
              do: {type, Map.get(entry, :"objectId#{i}", 0)}

        conditions != [] and
          Enum.all?(conditions, fn
            {type, _object} when type in @quest_types -> true
            {@nested, nested} -> quest_only?(nested, depth - 1)
            _ -> false
          end)

      :error ->
        false
    end
  end

  defp creature_id(%{entity: %{creature_id: id}}) when is_integer(id), do: id
  defp creature_id(_creature), do: nil
end
