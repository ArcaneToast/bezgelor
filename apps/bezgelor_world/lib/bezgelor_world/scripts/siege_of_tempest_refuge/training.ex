defmodule BezgelorWorld.Scripts.SiegeOfTempestRefuge.Training do
  @moduledoc """
  The level-up spells of the Siege of Tempest Refuge: Spell4 34332-34342 "L2 / L3 ... Minion Training" are what a player casts (from the action bars
  34343-34346, Basic and Melee / Ranged / Technical) to turn a trooper into a Vanguard, Commando, Grenadier, Engineer, Shock Trooper, Pyro, Medic,
  Sniper or Demolitionist (derived). The script only tells the adventure's map script (`Scripts.SiegeOfTempestRefuge`), which owns the troopers.
  """
  use BezgelorWorld.Script, spell: [34_332, 34_333, 34_334, 34_335, 34_336, 34_337, 34_338, 34_340, 34_342]

  @impl true
  def on_cast(caster_guid, spell4_id, target_guids, _ctx),
    do: [{:signal, :map, "train", %{caster: caster_guid, spell: spell4_id, targets: target_guids}}]
end
