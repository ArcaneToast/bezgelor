defmodule BezgelorWorld.Scripts.SiegeOfTempestRefuge.Troops do
  @moduledoc """
  The troopers of the Siege of Tempest Refuge: five Tempest Refuge Grunts that the players deploy to the flags and level up between the rounds
  (the Regroup event). Pure: the tiers and their numbers are the `troops` block of the adventure data (`tools/research/siege.py`).

  The tree is the one the client's training spells make (Spell4 34332-34342, 34372-34395, derived; [ML] names the same classes):

      Grunt -> Vanguard (melee)    -> Engineer | Shock Troop
            -> Commando (ranged)   -> Sniper | Demolitionist
            -> Grenadier (technical) -> Pyro | Medic

  A trooper's health is the Grunt's times the tier's multiplier (the spells' property 42: 1.15 at level 2, 1.6 at level 3); its damage a second the
  base times the tier's multiplier. Both are designed (guess); the labels are in the data.
  """

  @doc "The block."
  def config(adv), do: adv["troops"] || %{}

  @doc "A tier's numbers (`level`, `mult`, `hp`, `range`, `class_`, `parent`, ...), or nil."
  def tier(adv, name), do: get_in(config(adv), ["tiers", to_string(name)])

  @doc "The tiers one level up from `tier`, in the data's order."
  def children(adv, tier) do
    for {name, t} <- config(adv)["tiers"] || %{}, t["parent"] == to_string(tier), do: name
  end

  @doc "Maximum health of a trooper of `tier`."
  def health(adv, tier) do
    t = tier(adv, tier) || %{}
    round(config(adv)["base_health"] * (t["hp"] || 1.0))
  end

  @doc "Damage a trooper of `tier` deals in `tick_ms`, times `scale`."
  def damage(adv, tier, tick_ms, scale \\ 1.0) do
    t = tier(adv, tier) || %{}
    cfg = config(adv)
    round(cfg["base_dps"] * (t["mult"] || 1.0) * tick_ms / 1000 * scale)
  end

  @doc "How far a trooper of `tier` reaches."
  def range(adv, tier), do: (tier(adv, tier) || %{})["range"] || 20.0

  @doc """
  The tier a trooper of `tier` becomes when levelled up. `choice` is a tier name (a training spell the player cast), or nil: the default path
  (`default_next`: Vanguard, then Engineer; Commando then Sniper; Grenadier then Pyro).
  """
  def next(adv, tier, choice \\ nil) do
    kids = children(adv, tier)
    choice = choice && to_string(choice)

    cond do
      choice in kids -> choice
      kids == [] -> nil
      true -> default(adv, tier, kids)
    end
  end

  defp default(adv, tier, kids), do: get_in(config(adv), ["default_next", to_string(tier)]) || hd(kids)

  @doc "The tier a training spell the player casts leads to (`nil` for any other spell)."
  def training_choice(adv, spell_id) do
    Enum.find_value(config(adv)["training"] || %{}, fn {name, id} -> if id == spell_id, do: name end)
  end

  @doc "The Spell4 the troop is given when it becomes `tier`, for the defenders (`\"exile\"` / `\"dominion\"`), or nil."
  def result_spell(adv, defenders, tier), do: get_in(config(adv), ["spells", to_string(defenders), to_string(tier)])

  @doc "True when `tier` has nothing above it."
  def max?(adv, tier), do: children(adv, tier) == []

  @doc "How much a Medic of `tier` heals every tick (a fraction of the maximum health of the others), or 0."
  def heal(adv, tier), do: (tier(adv, tier) || %{})["heal"] || 0.0
end
