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
           x level difference (creature level minus player level, the
             client's `GetLevelDifferential`): +10% per level above, up to
             +4 (the client's last band, "Superior"); -20% per level below
             (-3 is 40%, the client's "Minimal"); nothing at -4 or lower:
             the target frame's "Trivial" con, "No XP" (TargetFrame.lua
             `karConInfo`; LevelDifferentialAttribute.tbl has the nine bands
             -4..+4, -4 is "XP Award: None")

  A standard level 3 creature is worth 24 to a level 3 player (36 while the
  character has rested experience, applied by `Quest.Experience`).
  """

  alias BezgelorData.Store

  @kill_fraction 0.2
  # The client's nine bands (LevelDifferentialAttribute.tbl): -4 and below give no XP.
  @grey_diff -4
  @max_diff 4

  @doc "Experience a player at `player_level` earns for killing `creature_id` at `creature_level`."
  @spec for_kill(non_neg_integer() | nil, pos_integer(), pos_integer()) :: non_neg_integer()
  def for_kill(nil, _creature_level, _player_level), do: 0

  def for_kill(creature_id, creature_level, player_level) do
    diff = creature_level - player_level

    with true <- diff > @grey_diff,
         {:ok, %{baseQuestXpPerLevel: base}} <- Store.get_xp_per_level(creature_level),
         weight when weight > 0 <- difficulty_weight(creature_id) do
      round(base * @kill_fraction * weight * level_modifier(diff))
    else
      _ -> 0
    end
  end

  @doc false
  # +10% per level above (to the client's last band, +4), -20% per level below.
  def level_modifier(diff) when diff >= 0, do: 1.0 + 0.1 * min(diff, @max_diff)
  def level_modifier(diff), do: max(1.0 + 0.2 * diff, 0.0)

  @doc "Does a kill at this level difference (creature minus player) give no XP (the client's grey con)?"
  @spec grey?(integer()) :: boolean()
  def grey?(diff), do: diff <= @grey_diff

  defp difficulty_weight(creature_id) do
    with {:ok, creature} <- Store.get(:creatures, creature_id),
         {:ok, difficulty} <- Store.get(:creature_difficulties, Map.get(creature, :difficulty_id)) do
      Map.get(difficulty, :clusterContributionValueDifficulty) || 0.0
    else
      _ -> 0.0
    end
  end
end
