defmodule BezgelorWorld.Faction do
  @moduledoc """
  Faction dispositions, ported from NexusForever `FactionManager`, `FactionNode`
  and `WorldEntity.GetDispositionTo` (non-player side).

  Factions form a tree (Faction2.faction2IdParent). A Faction2Relationship row
  gives a faction a friendship level towards another faction and all of that
  faction's descendants. A unit's disposition to a faction is found by walking
  the target faction and its ancestors for a friendship towards the unit's own
  faction, then the unit's faction and its ancestors for a friendship towards
  the target; with neither, it is neutral.

  Player reputation (NexusForever `Player.GetDispositionTo`) is not modelled yet.
  """

  alias BezgelorData.Store

  @type disposition :: :hostile | :neutral | :friendly

  # FactionLevel: Reviled 0 .. Disliked 3, Wary 4, Neutral 5 .. Popular 8 .. Beloved 10
  @level_disliked 3
  @level_popular 8

  @doc "Disposition of a unit of faction `own` towards faction `target`."
  @spec disposition(non_neg_integer(), non_neg_integer()) :: disposition()
  def disposition(own, target) do
    with :error <- friendship_up(target, own),
         :error <- friendship_up(own, target) do
      :neutral
    else
      {:ok, level} -> level_disposition(level)
    end
  end

  @doc """
  Can a unit of faction `attacker` attack a unit of faction `victim`?
  NexusForever `UnitEntity.CanAttack`: anything not friendly.
  """
  @spec can_attack?(non_neg_integer(), non_neg_integer()) :: boolean()
  def can_attack?(attacker, victim), do: disposition(attacker, victim) != :friendly

  @doc "NexusForever FactionNode.GetDisposition."
  @spec level_disposition(non_neg_integer()) :: disposition()
  def level_disposition(level) when level >= @level_popular, do: :friendly
  def level_disposition(level) when level >= @level_disliked, do: :neutral
  def level_disposition(_level), do: :hostile

  # GetDispositionFromFactionFriendship: this node, then its ancestors.
  defp friendship_up(faction_id, towards) do
    case Store.get_faction2(faction_id) do
      {:ok, node} ->
        case friendship_level(faction_id, towards) do
          {:ok, level} -> {:ok, level}
          :error -> friendship_up(Map.get(node, :faction2IdParent, 0), towards)
        end

      :error ->
        :error
    end
  end

  # FactionNode.GetFriendshipFactionLevel: the first relationship (per related
  # faction, in table order) whose faction is `towards` or one of its ancestors.
  defp friendship_level(faction_id, towards) do
    faction_id
    |> Store.get_faction2_relationships()
    |> Enum.uniq_by(& &1.factionId1)
    |> Enum.find_value(:error, fn rel ->
      related = rel.factionId1

      if related == towards or descendant?(related, towards),
        do: {:ok, Map.get(rel, :factionLevel, 0)}
    end)
  end

  defp descendant?(ancestor, faction_id) do
    Store.get_faction2_children(ancestor)
    |> Enum.any?(fn child -> child.id == faction_id or descendant?(child.id, faction_id) end)
  end
end
