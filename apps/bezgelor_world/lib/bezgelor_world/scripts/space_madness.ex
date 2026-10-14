defmodule BezgelorWorld.Scripts.SpaceMadness do
  @moduledoc """
  Space Madness (world 2149, a shiphand for level 31 and up): NexusForever `SpaceMadnessMapScript`, an `EventBaseContentMapScript`
  for public event 390, with the rest as designed in `docs/research/2026-10-13-shiphands.md`.

  The mission: Venture Labs' research station has gone mad. Talk to Captain Tero and Major Lee Barmy, pass the airlock, save the
  panicked workers from the nightmares, enter the lab, put on a hazmat suit and fight down through the stages of madness (fire,
  electric, shadow, then Exact Change 3.0, a vending machine: each stage ends with its boss); kill the hallucinating livestock,
  start the air scrubbers and hold out through their waves, and report the lab safe at the engineering computer. The optional
  objectives (helms for six workers, six crew datapads, the 35 minute timer) make the medal.

  The map script chains the stages: the death of a stage's boss brings the next stage into the lab (event phases 3 to 5).
  """
  use BezgelorWorld.Scripts.Shiphand, world: 2149, event: 390, name: "Space Madness"
end

defmodule BezgelorWorld.Scripts.SpaceMadness.Event do
  @moduledoc """
  Space Madness's public event 390: each phase's creatures come in as its step begins, and the instance document's `shiphand` block
  does the rest (`BezgelorWorld.Scripts.Shiphand.phase/3`).
  """
  use BezgelorWorld.Scripts.Shiphand.Phases, world: 2149, event: 390
end
