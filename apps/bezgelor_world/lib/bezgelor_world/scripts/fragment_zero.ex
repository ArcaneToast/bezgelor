defmodule BezgelorWorld.Scripts.FragmentZero do
  @moduledoc """
  They Came from Fragment Zero! (world 3180, a shiphand for level 6 and up): NexusForever `FragmentZeroMapScript`, an
  `EventBaseContentMapScript` for public event 680, with the rest as designed in `docs/research/2026-10-13-shiphands.md`.

  The mission: look for Freight Supervisor Lola's missing crew on an asteroid the Skeech infest; follow the friendly Skeech
  into an ambush; follow the Life-Overseer's projections through three wings in turn (the Incubation Complex with its three
  Xenobyte prototypes, the Biomatics Chamber with Project "Matron", the Life-Overseer's Creche with the Life-Overseer) to find
  Captain Hugo, and go back to the ship with him. The optional objectives (the Skeech hordes, ten cargo crates, the two lost
  recordings, thirty Xenobite eggs, the defence panels, the 30 minute timer) make the medal.

  The data does the work: `fragment-zero.json` (phases, encounters), event 680's definition (order, credit).
  """
  use BezgelorWorld.Scripts.Shiphand, world: 3180, event: 680, name: "Fragment Zero"
end

defmodule BezgelorWorld.Scripts.FragmentZero.Event do
  @moduledoc """
  Fragment Zero's public event 680: each phase's creatures come in as its step begins, and the instance document's `shiphand` block
  does the rest (`BezgelorWorld.Scripts.Shiphand.phase/3`).
  """
  use BezgelorWorld.Scripts.Shiphand.Phases, world: 3180, event: 680
end
