defmodule BezgelorWorld.Scripts.SiegeOfTempestRefuge.Morale do
  @moduledoc """
  The group's morale in the Siege of Tempest Refuge (pure). It starts at 100, drains with time and faster with every death of a player; at 60, 30
  and 0 the group is Weary, Haggard and Exhausted (-5 / -10 / -15 percent output and -20 / -30 / -40 percent dash regeneration: reference [ML];
  Spell4 44645 / 44657 / 44667 with the effects 53269-53271 (normal) and 53261-53263 (veteran): derived). The drain and the cost of a death are
  designed (guess); the block is `morale` of the adventure data.
  """

  @names ~w(weary haggard exhausted)

  @doc "Morale after `dt_s` seconds."
  def drain(morale, cfg, dt_s), do: max(morale - cfg["drain_per_s"] * dt_s, 0.0)

  @doc "Morale after a death."
  def death(morale, cfg), do: max(morale - cfg["death_cost"], 0.0)

  @doc "The tier of a morale value: 0 (fine), 1 Weary (at or under the first threshold), 2 Haggard, 3 Exhausted."
  def tier(morale, cfg) do
    cfg["tiers"] |> Enum.count(fn threshold -> morale <= threshold end)
  end

  @doc "The aura (Spell4) of a tier at a difficulty (`\"normal\"` / `\"veteran\"`), or nil for tier 0."
  def aura(_cfg, 0, _difficulty), do: nil
  def aura(cfg, tier, difficulty), do: get_in(cfg, [Enum.at(@names, tier - 1), difficulty])

  @doc "The name of a tier."
  def name(0), do: "fine"
  def name(tier), do: Enum.at(@names, tier - 1)
end
