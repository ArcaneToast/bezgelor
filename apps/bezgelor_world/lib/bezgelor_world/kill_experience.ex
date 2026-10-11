defmodule BezgelorWorld.KillExperience do
  @moduledoc """
  Experience for killing a creature.

  Neither NexusForever ("TODO: Reward XP" in `UnitEntity.OnDeath`) nor the
  client tables say how much a kill is worth, so this is designed from the
  tables that do exist, scaled to quest experience:

      xp = XpPerLevel[creature level].baseQuestXpPerLevel
           x #{0.2} (a kill is worth a fifth of a quest at that level)
           x Creature2Difficulty.clusterContributionValueDifficulty
             (0.2 minion ... 0.8 standard ... 1.8 prime; group ranks more)
           x level difference: +10% per level the creature is above the
             player, -10% per level below, within 50%..150%; nothing for
             creatures 6 or more levels below

  A standard level 3 creature is worth 24 to a level 3 player (36 with
  NexusForever's flat 50% rest bonus on kills, applied by `Quest.Experience`).
  """

  alias BezgelorData.Store

  @kill_fraction 0.2
  @grey_levels 6

  @doc "Experience a player at `player_level` earns for killing `creature_id` at `creature_level`."
  @spec for_kill(non_neg_integer() | nil, pos_integer(), pos_integer()) :: non_neg_integer()
  def for_kill(nil, _creature_level, _player_level), do: 0

  def for_kill(creature_id, creature_level, player_level) do
    diff = creature_level - player_level

    with true <- diff > -@grey_levels,
         {:ok, %{baseQuestXpPerLevel: base}} <- Store.get_xp_per_level(creature_level),
         weight when weight > 0 <- difficulty_weight(creature_id) do
      round(base * @kill_fraction * weight * level_modifier(diff))
    else
      _ -> 0
    end
  end

  defp level_modifier(diff), do: (1.0 + 0.1 * diff) |> max(0.5) |> min(1.5)

  defp difficulty_weight(creature_id) do
    with {:ok, creature} <- Store.get(:creatures, creature_id),
         {:ok, difficulty} <- Store.get(:creature_difficulties, Map.get(creature, :difficulty_id)) do
      Map.get(difficulty, :clusterContributionValueDifficulty) || 0.0
    else
      _ -> 0.0
    end
  end
end
