defmodule BezgelorWorld.Scripts.RageLogic do
  @moduledoc """
  Rage Logic (world 1627, a shiphand for level 27 and up): NexusForever `RageLogicMapScript` (an `EventBaseContentMapScript` for
  public event 213), with the rest as designed in `docs/research/2026-10-13-shiphands.md`.

  The mission has two public events in one world. Event 213 is on the bridge of the Positron, the group's ship: choose a speeder.
  Event 214 is the assault on asteroid DU-23: obliterate the Ragebots, destroy the three thrusters, enter the Ragebot factory,
  disable it (six machines), kill its defenders and restore the infected Freebots, hack the signal relay, take the teleporter
  to the server room and destroy Axiom. The optional objectives (the scanners, three hacked Rage Drillers, the Overseerbots,
  the 25 minute timer) make the medal.

  When 213 ends the map script starts 214 and takes the group down to the asteroid (designed: no source says how the retail
  mission moved from one to the other). The end of 214 ends the match.
  """
  use BezgelorWorld.Scripts.Shiphand, world: 1627, event: 214, name: "Rage Logic", start: 213

  alias BezgelorWorld.Scripts.Shiphand

  @lobby 213
  @asteroid 24_756

  @impl true
  def on_public_event_finish(@lobby, :success, _ctx),
    do: [{:public_event, :start, 214}, {:teleport, :players, {:world_location, @asteroid}}, {:log, :info, "[Shiphand] Rage Logic: the vehicles are chosen, the assault begins"}]

  def on_public_event_finish(214, result, ctx), do: Shiphand.finish(ctx, 1627, 214, "Rage Logic", result)
  def on_public_event_finish(_event, _result, _ctx), do: :ok
end

defmodule BezgelorWorld.Scripts.RageLogic.Event do
  @moduledoc """
  Rage Logic's public event 214: the asteroid's Ragebots come in when it starts, the factory when the group is at its door,
  Axiom's control room when the teleporter is used (the group is taken there).
  """
  use BezgelorWorld.Script, public_event: 214

  alias BezgelorWorld.Scripts.Shiphand

  @arrival 49_650

  @impl true
  def on_public_event_phase(phase, ctx), do: Shiphand.phase(1627, phase, ctx) ++ special(phase)

  defp special(3), do: [{:teleport, :players, {:world_location, @arrival}}]
  defp special(_), do: []
end
