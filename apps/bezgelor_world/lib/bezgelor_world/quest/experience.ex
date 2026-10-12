defmodule BezgelorWorld.Quest.Experience do
  @moduledoc """
  Granting experience, ported from NexusForever `XpManager.GrantXp`.

  The player gets `ServerExperienceGained`; when the new total reaches the next
  level's XpPerLevel.MinXpForLevel the level goes up (repeatedly, up to 50).
  NexusForever's `GrantLevel` sets Stat Level (a `ServerEntityStatUpdateInteger`
  to everyone who sees the player), recalculates the player's properties and
  grants the new level's spells; the caller does the first two (see
  `BezgelorWorld.Zone.PlayerQuests`). Granting spells on level up isn't ported
  yet (it needs the Ability inventory).

  Signature (subscriber) bonus experience is never given (no subscriptions).
  Rest experience: NexusForever's 50% bonus on creature kills, but only out of
  the character's rested pool (`rest_pool`; NexusForever gives it always),
  which it uses up (see `BezgelorProtocol.RestedXp` for how it fills). Quest
  experience takes it too: the fan wiki says rested experience "boosts
  experience gains on quests and kills", and the Flask of Rest XP's text
  promises "an extra 50% experience as you adventure on Nexus" (client string
  719977).
  """

  alias BezgelorData.Store
  alias BezgelorProtocol.Packets.World.ServerExperienceGained

  @max_level 50
  @reason_kill_creature 2
  @reason_quest 3

  @type result :: %{
          packet: ServerExperienceGained.t() | nil,
          level: pos_integer(),
          total_xp: non_neg_integer(),
          levels_gained: [pos_integer()]
        }

  @doc """
  Grant `earned` experience for ExpReason `reason` to a player at `level` with
  `total_xp`. Returns the packet to send (nil when nothing was granted), the new
  level and total, and each level reached.
  """
  @spec grant(pos_integer(), non_neg_integer(), non_neg_integer(), non_neg_integer(), non_neg_integer()) ::
          result()
  def grant(level, total_xp, earned, reason, rest_pool \\ 0) do
    if earned < 1 or level >= @max_level do
      %{packet: nil, level: level, total_xp: total_xp, levels_gained: [], rest_used: 0}
    else
      signature_xp = 0

      rest_xp =
        if reason in [@reason_kill_creature, @reason_quest],
          do: min(trunc(earned * 0.5), max(rest_pool, 0)),
          else: 0

      gained = earned + signature_xp + rest_xp
      new_total = total_xp + gained

      {new_level, levels} = level_up(level, new_total, [])

      %{
        packet: %ServerExperienceGained{
          total_xp_gained: gained,
          rest_xp_amount: rest_xp,
          signature_xp_amount: signature_xp,
          reason: reason
        },
        level: new_level,
        total_xp: new_total,
        levels_gained: Enum.reverse(levels),
        rest_used: rest_xp
      }
    end
  end

  defp level_up(level, total, levels) when level < @max_level do
    case min_xp_for_level(level + 1) do
      min when is_integer(min) and total >= min ->
        level_up(level + 1, total, [level + 1 | levels])

      _ ->
        {level, levels}
    end
  end

  defp level_up(level, _total, levels), do: {level, levels}

  @doc "XpPerLevel.MinXpForLevel for a level (nil if the table has no entry)."
  def min_xp_for_level(level) do
    case Store.get_xp_per_level(level) do
      {:ok, entry} -> entry.minXpForLevel
      :error -> nil
    end
  end
end
