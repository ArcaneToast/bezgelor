defmodule BezgelorWorld.Matching.Rewards do
  @moduledoc """
  What finishing a matched run pays, besides what its public event pays
  (experience, credits and gear by medal: `BezgelorWorld.PublicEvent.Rewards`).

  The client's MatchingRandomReward table has one row per match type: the
  bonus for completing content through the **random** queue (an item, credits,
  experience; veteran rows for veteran runs). Its `...LevelScale` columns are
  the values for characters below the level cap (50) - the table doesn't say
  so; the smaller figures fit that reading (a level 25 gets half). Designed:
  the bonus is paid on every completed random run (the real game limited it to
  a daily first; the reward rotations that did so are not built).

  Actions are in the format of `BezgelorWorld.Zone.PlayerQuests.reward/2`.
  """

  alias BezgelorWorld.Matching.Data

  @level_cap 50
  # ExpReason: the public event reason (the client's combat floater order).
  @exp_reason_matching 17
  @credits 1

  @doc "Reward actions for finishing a run of `match` through the random queue."
  @spec random_bonus(map(), boolean(), pos_integer()) :: [tuple()]
  def random_bonus(match, random?, level) do
    with true <- random?,
         %{} = row <- Data.random_reward(match.match_type, match.difficulty) do
      scaled? = level < @level_cap

      xp = pick(row, :xpEarned, :xpEarnedLevelScale, scaled?)
      credits = pick(row, :currencyValue, :currencyValueLevelScale, scaled?)
      currency = if scaled? and Map.get(row, :currencyTypeIdLevelScale, 0) != 0, do: row.currencyTypeIdLevelScale, else: Map.get(row, :currencyTypeId, @credits)
      item = if scaled? and Map.get(row, :item2IdLevelScale, 0) != 0, do: row.item2IdLevelScale, else: Map.get(row, :item2Id, 0)
      item_count = max(if(scaled? and Map.get(row, :itemCountLevelScale, 0) != 0, do: row.itemCountLevelScale, else: Map.get(row, :itemCount, 1)), 1)

      if(xp > 0, do: [{:xp, xp, @exp_reason_matching}], else: []) ++
        if(credits > 0 and currency > 0, do: [{:currency, currency, credits}], else: []) ++
        if(item > 0 and item_exists?(item), do: [{:item, item, item_count}], else: [])
    else
      _ -> []
    end
  end

  defp pick(row, base, scaled, scaled?) do
    scaled_value = Map.get(row, scaled, 0)
    if scaled? and scaled_value > 0, do: scaled_value, else: Map.get(row, base, 0)
  end

  defp item_exists?(item_id) do
    match?({:ok, _}, BezgelorData.Store.get(:items, item_id))
  rescue
    _ -> false
  end
end
