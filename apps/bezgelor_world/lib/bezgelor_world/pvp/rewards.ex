defmodule BezgelorWorld.Pvp.Rewards do
  @moduledoc """
  A finished battleground's reward as the zone's reward actions
  (`BezgelorWorld.Zone.PlayerQuests.reward/2` format). The amounts are
  `Pvp.Rules.rewards/1` (designed: the client tables name the reward rotation
  content of the maps, 38 to 40, but give no figures); experience and credits
  use the public events' quest-like formula
  (`BezgelorWorld.PublicEvent.Rewards.quest_like/2`).
  """

  alias BezgelorWorld.PublicEvent.Rewards, as: EventRewards
  alias BezgelorWorld.Pvp.Rules

  @credits 1

  @doc "Actions for `reward` (`Rules.rewards/1` plus `:result`) at the player's `level`."
  @spec actions(map(), pos_integer()) :: [tuple()]
  def actions(%{prestige: prestige, xp_difficulty: difficulty}, level) do
    {xp, credits} = EventRewards.quest_like(difficulty, level || 1)

    if(prestige > 0, do: [{:currency, Rules.prestige_currency(), prestige}], else: []) ++
      if(xp > 0, do: [{:xp, xp, EventRewards.exp_reason()}], else: []) ++
      if(credits > 0, do: [{:currency, @credits, credits}], else: [])
  end
end
