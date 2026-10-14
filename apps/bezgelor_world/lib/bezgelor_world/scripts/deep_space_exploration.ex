defmodule BezgelorWorld.Scripts.DeepSpaceExploration do
  @moduledoc """
  Deep Space Exploration (world 2188, a shiphand for level 33 and up; Jabbithole calls its event "Deep Space Disappearance"):
  NexusForever `DeepSpaceExplorationMapScript`, an `EventBaseContentMapScript` for public event 447, with the rest as designed
  in `docs/research/2026-10-13-shiphands.md`.

  The mission: the Galactic Observer is abducted by the Steelfin's ship, the Steel Serpent. Restore life support while the ship
  stands on end, go through the airlock hatch into the Steel Serpent, stop its lasers, free the specimens, fight through the
  Steelfin, infiltrate Captain Rotfin's quarters and kill him, rescue the crew, sabotage the cortex and reach the escape hatch;
  back aboard the Galactic Observer (now upside down) open the engine valves, kill Riptide the Stone Serpent, and re-stabilise
  the ship; the crew thank you at the Starlab. The optional objectives (Engineer Clamp's parts and workbench, clogging the
  engines, freezing eight Terramaws, Irontide the Venom Snake, the 50 minute timer) make the medal.
  """
  use BezgelorWorld.Scripts.Shiphand, world: 2188, event: 447, name: "Deep Space Exploration"
end

defmodule BezgelorWorld.Scripts.DeepSpaceExploration.Event do
  @moduledoc """
  Deep Space Exploration's public event 447: each phase's creatures come in as its step begins, and the group is taken to the
  place of the step: the ship on end (phase 1), the Steel Serpent (2), the upside-down ship (8), the Starlab, right side up again (11).
  """
  use BezgelorWorld.Script, public_event: 447

  alias BezgelorWorld.Scripts.Shiphand

  # WorldLocation2 (derived): the Starlab of the ship on end; the Specimen Observation Chamber's top; the upside-down ship's airlock; the Starlab right side up.
  @on_end 39_183
  @serpent 39_172
  @upside_down 39_178
  @righted 39_512

  @impl true
  def on_public_event_phase(phase, ctx), do: Shiphand.phase(2188, phase, ctx) ++ special(phase)

  defp special(1), do: [{:teleport, :players, {:world_location, @on_end}}]
  defp special(2), do: [{:teleport, :players, {:world_location, @serpent}}]
  defp special(8), do: [{:teleport, :players, {:world_location, @upside_down}}]
  defp special(11), do: [{:teleport, :players, {:world_location, @righted}}]
  defp special(_), do: []
end
