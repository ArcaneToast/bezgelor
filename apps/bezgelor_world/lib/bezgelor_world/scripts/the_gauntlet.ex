defmodule BezgelorWorld.Scripts.TheGauntlet do
  @moduledoc """
  The Gauntlet (world 2183, a shiphand for level 41 and up): NexusForever `GauntletMapScript`, an `EventBaseContentMapScript` for
  public event 446, with the rest as designed in `docs/research/2026-10-13-shiphands.md`.

  The mission: a suspicious shuttle carries the group to a game show's arena station. Talk to Pilot Taboro, wake in the Proving
  Ground, beat the Bash Brothers, escape the electrified room, beat the Handler and his pets, survive the Swarm Pit, choose a
  sponsor in the Chamber of Choices, beat the opposing faction's team in Faction Friction, win the Main Event in three rounds
  (the Goon Squad, Slice and Dice, the Shock King) and talk to the judges in the Safe Zone. The optional objectives (saved
  contestants, ten golden skulls, an endorsement, the 20 minute timer) make the medal.
  """
  use BezgelorWorld.Scripts.Shiphand, world: 2183, event: 446, name: "The Gauntlet"
end

defmodule BezgelorWorld.Scripts.TheGauntlet.Event do
  @moduledoc """
  The Gauntlet's public event 446: each phase's creatures come in as its step begins, and the instance document's `shiphand` block
  does the rest (`BezgelorWorld.Scripts.Shiphand.phase/3`).
  """
  use BezgelorWorld.Scripts.Shiphand.Phases, world: 2183, event: 446
end
