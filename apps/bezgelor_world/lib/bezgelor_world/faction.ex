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

  ## The client's rule, and fights between a player and a creature

  The client computes a disposition differently (`client_level/3`): only the
  unit's own side counts. For the player, its reputation comes first: the
  faction table's callback (0x1403cac00) looks the target faction up in the
  reputation overrides (ServerReputationOverrideAdd) and then in the reputation
  list the server sent (ServerPlayerCreate, ServerReputationUpdate); the first
  of the target and its ancestors with an amount gives the level on the
  reputation ladder (0x1407a2a00). There is no default standing table: a
  faction the player has no amount with falls through to the rows below (and a
  new reputation entry starts from that row level, 0x140787690). `CFactionTable::GetFactionLevel` (client 0x140787760,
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

  The same holds for the "X Friendly" local factions (Lopp Friendly 363,
  Protostar 255, ...): their rows are friendly towards players, the players'
  rows don't name them, so without reputation the client sees their quest
  givers and vendors as neutral too.

  `units_hostile?/2` uses that player's view (with the player's reputation,
  `Progress.ReputationCache`) for any hit between a player (or a player's pet)
  and a creature, in both directions, with one designed addition: a *neutral*
  service NPC (a quest giver or receiver, or a vendor) can't be fought, so
  quest givers and shopkeepers of neutral factions aren't killed by accident.
  Between creatures, and for a creature's own aggression
  (`Zone.CreatureCombat`), the NexusForever rule above stays (designed:
  docs/design/designed-values.md, Combat: creatures).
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
  faction `target` (`CFactionTable::GetFactionLevel`, see the module doc).

  For a player, `reputation` (`Faction2 id -> amount`, what the server sent
  it) comes first: its amount with `target` or the nearest ancestor that has
  one, as a level on the client's ladder (`Progress.Reputation.level/1`; the
  client's callback 0x1403cac00 reads the reputation overrides, then the
  reputation list). Then the first relationship row of `own` or an ancestor
  towards `target` or an ancestor (the target's ancestors outermost), else 10
  when both are the same faction and 5 otherwise.
  """
  @spec client_level(non_neg_integer(), non_neg_integer(), map()) :: non_neg_integer()
  def client_level(own, target, reputation \\ %{}) do
    target_chain = ancestors(target)

    reputation_level(target_chain, reputation) ||
      Enum.find_value(target_chain, fn t -> Enum.find_value(ancestors(own), &own_row_level(&1, t)) end) ||
      if(own == target, do: @level_beloved, else: @level_neutral)
  end

  @doc "The client's disposition of a unit of faction `own` towards faction `target` (`client_level/3`)."
  @spec client_disposition(non_neg_integer(), non_neg_integer(), map()) :: disposition()
  def client_disposition(own, target, reputation \\ %{}), do: level_disposition(client_level(own, target, reputation))

  @doc """
  Can `attacker` hurt `victim` as far as factions go? Both are spell units
  (`:faction`, `:type`, `:reputation` for a player, `:owner_guid` for a pet,
  `:creature_id` and `:vendor?` for a creature).

  Between a player (or a player's pet) and a creature, in either direction, the
  player's view of the creature's faction (the client's rule,
  `client_disposition/3`, with the player's reputation) decides: hostile, yes;
  friendly, no; neutral, yes unless the creature is a service NPC
  (`service_npc?/1`, designed: see the module doc). Between two creatures:
  NexusForever's `target.CanAttack(caster)`, `can_attack?(victim, attacker)`.
  Players against players are the duel and PvP rules' business.
  """
  @spec units_hostile?(map(), map()) :: boolean()
  def units_hostile?(attacker, victim) do
    # (166 for a unit without one, as the spell code always defaulted.)
    a = Map.get(attacker, :faction) || 166
    v = Map.get(victim, :faction) || 166

    case {player_side?(attacker), player_side?(victim)} do
      {true, false} -> player_may_fight?(client_disposition(a, v, Map.get(attacker, :reputation) || %{}), victim)
      {false, true} -> player_may_fight?(client_disposition(v, a, Map.get(victim, :reputation) || %{}), attacker)
      _ -> can_attack?(v, a)
    end
  end

  defp player_may_fight?(:hostile, _creature), do: true
  defp player_may_fight?(:neutral, creature), do: not service_npc?(creature)
  defp player_may_fight?(:friendly, _creature), do: false

  @doc """
  A creature players deal with rather than fight: it gives or receives quests
  (Creature2 `questIdGiven00..24` / `questIdReceive00..24`) or is a vendor.
  Designed: one the player sees as neutral can't be hurt by players, nor hurt
  them (see the module doc).
  """
  @spec service_npc?(map()) :: boolean()
  def service_npc?(%{vendor?: true}), do: true

  def service_npc?(%{creature_id: id}) when is_integer(id) and id > 0 do
    Store.get_quests_for_creature_giver(id) != [] or Store.get_quests_for_creature_receiver(id) != [] or
      match?({:ok, _}, Store.get_vendor_by_creature(id))
  end

  def service_npc?(_unit), do: false

  # The player's reputation with the target or its nearest ancestor that has one.
  defp reputation_level(_chain, reputation) when map_size(reputation) == 0, do: nil

  defp reputation_level(chain, reputation) do
    Enum.find_value(chain, fn t ->
      case Map.fetch(reputation, t) do
        {:ok, amount} when is_number(amount) -> BezgelorWorld.Progress.Reputation.level(amount)
        _ -> nil
      end
    end)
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
