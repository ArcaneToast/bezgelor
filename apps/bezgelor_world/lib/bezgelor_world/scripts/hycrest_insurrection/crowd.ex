defmodule BezgelorWorld.Scripts.HycrestInsurrection.Crowd do
  @moduledoc """
  "Hide in Crowds": the citizens of Hycrest (Creature2 17733-17738 and 18131-18135, tagged "Hide in Crowds" in the
  client). A player standing within 10 m of one gets the spell "Hide Players - Hycrest Citizen" (27231: "Standing near
  this crowd of citizens will hide you from guards", the client's tooltip), the retail disguise being the six "Hidden in
  Plain Sight" spells (26778, 27024-27028: a Disguise and a temporary faction change, 6 s). The client's Disguise and
  faction-change effects are not modelled, so the hiding is the adventure's: the map script
  (`Scripts.HycrestInsurrection`) hears who is in a crowd and, while every living player is, the Dominion guards that
  are tagged "Hide in Crowds" (Hycrest Watchman, Shatterforce Vanguard, Shatterforce Trooper and Enforcer) do not
  notice anyone (guess: whether a single hidden player could be hidden alone is not known).
  """
  use BezgelorWorld.Script,
    creature: [17_733, 17_734, 17_735, 17_736, 17_737, 17_738, 18_131, 18_132, 18_133, 18_134, 18_135],
    range: 10.0

  @hide_spell 27_231

  @impl true
  def on_enter_range(%{guid: guid}, ctx),
    do: [{:apply_aura, guid, @hide_spell}, {:signal, :map, "crowd_hide", %{guid: guid, on: true, crowd: ctx.owner}}]

  @impl true
  def on_exit_range(%{guid: guid}, ctx),
    do: [{:remove_aura, guid, @hide_spell}, {:signal, :map, "crowd_hide", %{guid: guid, on: false, crowd: ctx.owner}}]
end
