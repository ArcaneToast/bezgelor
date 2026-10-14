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
  use BezgelorWorld.Scripts.Shiphand, world: 1627, event: 214, name: "Rage Logic"
end

defmodule BezgelorWorld.Scripts.RageLogic.Event do
  @moduledoc """
  Rage Logic's public event 214: each phase's creatures come in as its step begins, and the instance document's `shiphand` block
  does the rest (`BezgelorWorld.Scripts.Shiphand.phase/3`).
  """
  use BezgelorWorld.Scripts.Shiphand.Phases, world: 1627, event: 214
end
