defmodule BezgelorWorld.Scripts.Infestation do
  @moduledoc """
  Infestation (world 1232, a shiphand for level 19 and up): NexusForever `InfestationMapScript`, an `EventBaseContentMapScript` for
  public event 95, with the rest as designed in `docs/research/2026-10-13-shiphands.md`.

  The mission: the Blue Sparrow docks with the X-82 cargo ship, whose cargo is infested with Dracus parasites. Close the vents on
  the Blue Sparrow and board; seal six hull breaches (and rescue the shiphands trapped by them); kill the Lumbering Parasites
  of the cargo bay; find medical supplies; find the medical bay and defend it; kill the Cyclopean Parasite. The optional objectives
  (the rescue, healing the contaminated shiphands, six tagged cargo containers, the 18 minute timer) make the medal.
  """
  use BezgelorWorld.Scripts.Shiphand, world: 1232, event: 95, name: "Infestation"
end

defmodule BezgelorWorld.Scripts.Infestation.Event do
  @moduledoc """
  Infestation's public event 95: each phase's creatures come in as its step begins, and the instance document's `shiphand` block
  does the rest (`BezgelorWorld.Scripts.Shiphand.phase/3`).
  """
  use BezgelorWorld.Scripts.Shiphand.Phases, world: 1232, event: 95
end
