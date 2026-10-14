defmodule BezgelorWorld.EncounterSim.Strategies.RedmoonTerror do
  @moduledoc """
  How a simulated raid (20 bots, `EncounterSim.Raid.composition(20, healers: 5)`) plays the Redmoon Terror,
  following RaidCore (`docs/raids/redmoon-terror.md`). Only the encounters that have been simulated have
  their own rules; the rest play the plain tank-and-spank default.

    * **Mordechai Redmoon**: when the airlock opens (the boss script's `airlock` state) every bot goes to one
      of the four Airlock Anchors, five to an anchor (bot k to anchor k mod 4, 1 m from it), and holds
      there until it closes; the rest of the fight is the default (tank in front, melee behind, ranged on
      the back half, every telegraph dodged).
  """
  use BezgelorWorld.EncounterSim.Strategy

  alias BezgelorWorld.EncounterSim.Strategy
  alias BezgelorWorld.Scripts.RedmoonTerror.Mordechai

  @impl true
  def position(bot, %{encounter: "mordechai_redmoon", boss: %{script_state: %{airlock: airlock}}}) when airlock != nil do
    {x, y, z} = Enum.at(Mordechai.anchors(), rem(bot.index, 4))
    {x + 1.0, y, z}
  end

  def position(bot, snap), do: Strategy.default_position(bot, snap)

  @impl true
  def must_position?(_bot, %{encounter: "mordechai_redmoon", boss: %{script_state: %{airlock: airlock}}}) when airlock != nil, do: true
  def must_position?(_bot, _snap), do: false
end
