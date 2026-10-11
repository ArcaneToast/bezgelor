defmodule BezgelorWorld.KillLoot do
  @moduledoc """
  What a killed creature drops. Neither NexusForever (no loot tables; its loot
  packets are never sent) nor the client tables say, so this is designed from
  what the tables do have:

    * **Credits**, always: `2 + level^1.6 x 2 x difficulty weight` copper
      (Creature2Difficulty.clusterContributionValueDifficulty, as for kill
      experience): about 11 copper for a standard level 3 creature.
    * **Junk**, half the time, for creatures with a family: the client's
      junk items (Item2 family 25, category 94, quality Junk) are named after
      the creatures that drop them ("Tuft of Yeti Fur", "Chipped Yeti Claw",
      power level 2 and 3; "Putrid Yeti Claw" at 55), so a creature drops one
      named after its model's family (Creature2ModelInfo asset folder, see
      `Store.get_creature_auto_attack/1`) with the power level nearest its own.
      Creatures without one (humanoids, unmatched families) drop credits only.

  Loot goes straight to the killer's bag and purse (WildStar's loot explodes
  onto the ground to be picked up; that isn't modelled).
  """

  alias BezgelorData.Store

  @junk_family 25
  @junk_category 94
  @junk_chance 0.5

  @type drop :: %{credits: non_neg_integer(), items: [{non_neg_integer(), pos_integer()}]}

  @doc "The loot of a creature (`creature_id` at `level`). `random` returns a float in [0, 1)."
  @spec roll(non_neg_integer() | nil, pos_integer(), (-> float())) :: drop()
  def roll(creature_id, level, random \\ &:rand.uniform/0)
  def roll(nil, _level, _random), do: %{credits: 0, items: []}

  def roll(creature_id, level, random) do
    weight = difficulty_weight(creature_id)
    credits = if weight > 0, do: round(2 + :math.pow(level, 1.6) * 2 * weight), else: 0

    items =
      with true <- random.() < @junk_chance,
           item_id when is_integer(item_id) <- junk_for(creature_id, level) do
        [{item_id, 1}]
      else
        _ -> []
      end

    %{credits: credits, items: items}
  end

  @doc "The family junk item a creature at `level` drops, or nil."
  @spec junk_for(non_neg_integer(), pos_integer()) :: non_neg_integer() | nil
  def junk_for(creature_id, level) do
    with family when is_binary(family) <- family(creature_id),
         candidates when candidates != [] <-
           Enum.filter(junk_index(), fn {_id, name, _pl} -> String.contains?(name, family) end) do
      candidates
      |> Enum.min_by(fn {id, _name, power_level} -> {abs(power_level - level), id} end)
      |> elem(0)
    else
      _ -> nil
    end
  end

  defp family(creature_id) do
    with {:ok, %{model_info_id: model}} when is_integer(model) <- Store.get(:creatures, creature_id),
         {:ok, %{family: family, matched: true}} <- Store.get(:creature_auto_attacks, model) do
      String.downcase(family)
    else
      _ -> nil
    end
  end

  # [{item_id, lowercase name, power level}] of junk items; built once.
  defp junk_index do
    case :persistent_term.get({__MODULE__, :junk}, nil) do
      nil ->
        index =
          for item <- Store.list(:items),
              item.family_id == @junk_family and item.category_id == @junk_category,
              {:ok, name} <- [BezgelorData.get_text(item.name_text_id || 0)],
              do: {item.id, String.downcase(name), item.power_level || 0}

        :persistent_term.put({__MODULE__, :junk}, index)
        index

      index ->
        index
    end
  end

  defp difficulty_weight(creature_id) do
    with {:ok, creature} <- Store.get(:creatures, creature_id),
         {:ok, difficulty} <- Store.get(:creature_difficulties, Map.get(creature, :difficulty_id)) do
      Map.get(difficulty, :clusterContributionValueDifficulty) || 0.0
    else
      _ -> 0.0
    end
  end
end
