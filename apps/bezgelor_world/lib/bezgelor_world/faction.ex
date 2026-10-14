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

  ## The client's rule, and fights between a player and a creature

  The client computes a disposition differently (`client_level/2`): only the
  unit's own side counts. `CFactionTable::GetFactionLevel` (client 0x140787760,
  vtable 0x140b77da0 + 0x28) looks for a relationship row *of the unit's own
  faction or an ancestor* towards the other faction or one of its ancestors
  (outer loop over the other faction's ancestors). A CFactionData only takes
  rows whose `factionId0` is its own and keys them by `factionId1` (0x1407171f0).
  With no row the level is Beloved (10) for the unit's own faction and Neutral
  (5) for any other; 0 to 2 is hostile, 3 to 7 neutral, 8 to 10 friendly
  (0x140787830). `Unit::GetDispositionTo` (0x14045a950) asks the unit's faction
  table this about the other unit's faction, and the Lua `Unit:GetDispositionTo`
  (0x140654830) turns the question around whenever the other unit is the
  player, so what the client shows and lets the player target is always the
  player's own view.

  Players' factions have rows towards very few factions (the other side and its
  NPCs, their own side's NPCs), so a player sees a "Friendly To All" (219) unit
  as neutral: attackable. That is how the New Player Experience's Sim-Turret
  (73494/74862) and Virtual Eldan Defense Construct (73499), and the other 219
  kill targets in Quest2 (the "Exact Change 4.0", the Silverscale Dreadnaught,
  Firewalker Jarrok), could be fought, while their own view (219 is Beloved with
  165 and 164) keeps them from attacking anyone first.

  `units_hostile?/2` uses that player's view for any hit between a player (or a
  player's pet) and a creature, in both directions. Between creatures, and for
  a creature's own aggression (`Zone.CreatureCombat`), the NexusForever rule
  above stays (designed: docs/design/designed-values.md, Combat).
  """

  alias BezgelorData.Store

  @type disposition :: :hostile | :neutral | :friendly

  # FactionLevel: Reviled 0 .. Disliked 3, Wary 4, Neutral 5 .. Popular 8 .. Beloved 10
  @level_disliked 3
  @level_neutral 5
  @level_popular 8
  @level_beloved 10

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

  @doc """
  The client's faction level (0..10) of a unit of faction `own` towards
  faction `target` (`CFactionTable::GetFactionLevel`, see the module doc): the
  first relationship row of `own` or an ancestor towards `target` or an
  ancestor (the target's ancestors outermost), else 10 when both are the same
  faction and 5 otherwise. (A player's reputation, which the client asks
  first, is not modelled.)
  """
  @spec client_level(non_neg_integer(), non_neg_integer()) :: non_neg_integer()
  def client_level(own, target) do
    own_chain = ancestors(own)

    Enum.find_value(ancestors(target), fn t -> Enum.find_value(own_chain, &own_row_level(&1, t)) end) ||
      if(own == target, do: @level_beloved, else: @level_neutral)
  end

  @doc "The client's disposition of a unit of faction `own` towards faction `target` (`client_level/2`)."
  @spec client_disposition(non_neg_integer(), non_neg_integer()) :: disposition()
  def client_disposition(own, target), do: level_disposition(client_level(own, target))

  @doc """
  Can `attacker` hurt `victim` as far as factions go? Both are spell units
  (`:faction`, `:type`, and `:owner_guid` for a pet).

  Between a player (or a player's pet) and a creature, in either direction: the
  player's view of the creature's faction is not friendly (the client's rule,
  `client_disposition/2`). Between two creatures: NexusForever's
  `target.CanAttack(caster)`, `can_attack?(victim, attacker)`. Players against
  players are the duel and PvP rules' business.
  """
  @spec units_hostile?(map(), map()) :: boolean()
  def units_hostile?(attacker, victim) do
    # (166 for a unit without one, as the spell code always defaulted.)
    a = Map.get(attacker, :faction) || 166
    v = Map.get(victim, :faction) || 166

    case {player_side?(attacker), player_side?(victim)} do
      {true, false} -> client_disposition(a, v) != :friendly
      {false, true} -> client_disposition(v, a) != :friendly
      _ -> can_attack?(v, a)
    end
  end

  defp player_side?(unit), do: Map.get(unit, :type) == :player or Map.get(unit, :owner_guid) != nil

  # The faction and its ancestors, nearest first.
  defp ancestors(faction_id, acc \\ []) do
    if faction_id in [0, nil] or faction_id in acc do
      Enum.reverse(acc)
    else
      parent =
        case Store.get_faction2(faction_id) do
          {:ok, node} -> Map.get(node, :faction2IdParent, 0)
          :error -> 0
        end

      ancestors(parent, [faction_id | acc])
    end
  end

  # The level of `own`'s row towards exactly `target` (the first in table order).
  defp own_row_level(own, target) do
    own
    |> Store.get_faction2_relationships()
    |> Enum.find_value(fn rel -> if rel.factionId1 == target, do: Map.get(rel, :factionLevel, 0) end)
  end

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
