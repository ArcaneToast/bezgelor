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
  The Gauntlet's public event 446: each phase's creatures come in as its step begins; speaking to Pilot Taboro takes the group
  from the shuttle to the Proving Ground (phase 1).
  """
  use BezgelorWorld.Script, public_event: 446

  alias BezgelorWorld.Scripts.Shiphand

  # WorldLocation2 (derived): The Proving Ground, where the contestants wake.
  @proving_ground 38_910

  @impl true
  def on_public_event_phase(phase, ctx), do: Shiphand.phase(2183, phase, ctx) ++ special(phase)

  defp special(1), do: [{:teleport, :players, {:world_location, @proving_ground}}]
  defp special(_), do: []
end
