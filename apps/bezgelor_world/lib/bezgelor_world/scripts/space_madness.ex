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

  alias BezgelorWorld.Scripts.Shiphand

  # Inferno Intensity -> the electric stage (phase 3); Thunder Surger -> the shadow stage (4); Decrepit Atrocity -> Exact Change 3.0 (5);
  # the veteran rows bring the same stages.
  @next_stage %{46_889 => 3, 69_153 => 3, 48_107 => 4, 69_162 => 4, 48_353 => 5, 69_170 => 5}

  @impl true
  def on_unit_death(%{type: :player}, _killer, ctx), do: Shiphand.player_died(ctx)
  def on_unit_death(%{creature_id: id}, _killer, _ctx) when is_map_key(@next_stage, id), do: [{:public_event, :phase, 390, Map.fetch!(@next_stage, id)}]
  def on_unit_death(_unit, _killer, _ctx), do: :ok
end

defmodule BezgelorWorld.Scripts.SpaceMadness.Event do
  @moduledoc "Space Madness's public event 390: each phase's creatures come in as its step begins (the stages come in one after the other)."
  use BezgelorWorld.Script, public_event: 390

  alias BezgelorWorld.Scripts.Shiphand

  @impl true
  def on_public_event_phase(phase, ctx), do: Shiphand.phase(2149, phase, ctx)
end
